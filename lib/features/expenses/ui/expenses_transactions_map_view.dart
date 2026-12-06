// Phase 111 — UI-16. Map view widget (transactions/{id} → lat/lng → tile layer).
//
// `flutter_map` is not in pubspec and Phase 111 forbids adding heavy map deps.
// We render a 3×3 tile preview using the backend tile proxy + an overlay list of
// `TransactionMapPoint` markers. Each marker is tappable (opens external OSM).

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/expenses_repository.dart';
import '../data/transactions_map_controller.dart';
import '../models/expenses_models.dart';
import '../models/expenses_money.dart';
import 'widgets/transaction_list_row.dart'
    show transactionAmountColor, transactionAmountSign;

typedef MapLatLng = ({double lat, double lng});

/// Loads one map tile (backend tile proxy) as bytes.
typedef MapTileFetcher =
    Future<List<int>> Function(String provider, int z, int x, int y);

/// `dart:math` 3.11 lacks a top-level `asinh` on some Flutter SDK shims;
/// compute via log-sqrt identity so the call site stays one line.
double _asinh(double x) => math.log(x + math.sqrt(x * x + 1));

/// `dart:math` 3.11 lacks a top-level `sinh` on some Flutter SDK shims;
/// compute via the (e^x - e^-x)/2 identity.
double _sinh(double x) => (math.exp(x) - math.exp(-x)) / 2.0;

/// Inverse Web Mercator — y pixel → latitude. Caller passes `n = 1 << zoom`.
double _latFromY(double y, double centreLat, double height, int n) {
  final tileSize = height / 3.0;
  final latRad = centreLat * math.pi / 180.0;
  final cyt = (1.0 - _asinh(math.tan(latRad)) / math.pi) / 2.0 * n;
  final yt = cyt + (y - height / 2) / tileSize;
  final clampedYt = yt.clamp(0.0, n.toDouble() - 0.0001);
  final inv = math.atan(_sinh(math.pi * (1.0 - 2.0 * clampedYt / n)));
  return inv * 180.0 / math.pi;
}

/// Inverse Web Mercator — x pixel → longitude. Caller passes `n = 1 << zoom`.
double _lngFromX(double x, double centreLng, double width, int n) {
  final tileSize = width / 3.0;
  final cxt = (centreLng + 180.0) / 360.0 * n;
  final xt = cxt + (x - width / 2) / tileSize;
  final clampedXt = xt.clamp(0.0, n.toDouble() - 0.0001);
  return clampedXt / n * 360.0 - 180.0;
}

/// Display mode for [ExpensesTransactionsMapView].
enum MapTileDisplayProvider { osm, maptiler, stamen }

extension on MapTileDisplayProvider {
  String get wireValue => switch (this) {
    MapTileDisplayProvider.osm => 'osm',
    MapTileDisplayProvider.maptiler => 'maptiler',
    MapTileDisplayProvider.stamen => 'stamen',
  };
}

class ExpensesTransactionsMapView extends ConsumerWidget {
  const ExpensesTransactionsMapView({
    super.key,
    this.accountId,
    this.tileProvider = MapTileDisplayProvider.osm,
    this.zoom = 13,
    this.initialCentre,
    this.onTapPosition,
    this.pendingLatLng,
    this.pickMode = false,
  });

  final String? accountId;
  final MapTileDisplayProvider tileProvider;
  final int zoom;
  final MapLatLng? initialCentre;
  final void Function(MapLatLng)? onTapPosition;
  final MapLatLng? pendingLatLng;
  final bool pickMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final query = <String, dynamic>{
      if (accountId != null) 'accountId': accountId,
    };
    final queryKey = encodeTransactionsMapQuery(query);
    final state = ref.watch(transactionsMapControllerProvider(queryKey));
    final controller = ref.read(
      transactionsMapControllerProvider(queryKey).notifier,
    );

    // The map sits in a glass card; the points list below is a glass list.
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 16),
      // The points list takes at most half the height, so a short body
      // (landscape, the picker's action card at large text) keeps the map.
      child: LayoutBuilder(
        builder: (context, c) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: GlassCard(
                padding: EdgeInsets.zero,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(g.radius),
                  child: _mapArea(context, state, controller, g, l10n),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _PointsList(
              state: state,
              l10n: l10n,
              onOpenExternal: (p) => _openInOsm(p),
              maxHeight: math.min(220, math.max(0, (c.maxHeight - 12) / 2)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mapArea(
    BuildContext context,
    TransactionsMapState state,
    TransactionsMapController controller,
    HoomiGlass g,
    AppLocalizations l10n,
  ) {
    Widget content;
    if (state.status == TransactionsMapStatus.loading && state.points.isEmpty) {
      content = const LoadingView();
    } else if (state.points.isEmpty &&
        state.status == TransactionsMapStatus.error &&
        !pickMode) {
      content = ErrorView(
        message: l10n.expensesMapLoadError,
        onRetry: controller.load,
        retryLabel: l10n.commonRetry,
      );
    } else if (state.points.isEmpty &&
        state.status == TransactionsMapStatus.loaded &&
        !pickMode) {
      content = EmptyStateView(
        icon: Icons.map_outlined,
        title: l10n.expensesMapPointsEmpty,
      );
    } else {
      final centre = _centreOf(state.points);
      content = _TilePreview(
        centreLat: centre.$1,
        centreLng: centre.$2,
        zoom: zoom,
        provider: tileProvider.wireValue,
        fetchTile: controller.fetchTile,
        points: state.points,
        markerColor: g.accent,
        pickMode: pickMode,
        onTapPosition: onTapPosition,
        pendingLatLng: pendingLatLng,
      );
    }
    if (!pickMode) return content;
    return LayoutBuilder(
      builder: (ctx, constraints) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) {
            final size = constraints.biggest;
            final centre = _centreOf(state.points);
            final n = 1 << zoom;
            final lat = _latFromY(
              details.localPosition.dy,
              centre.$1,
              size.height,
              n,
            );
            final lng = _lngFromX(
              details.localPosition.dx,
              centre.$2,
              size.width,
              n,
            );
            onTapPosition?.call((lat: lat, lng: lng));
          },
          child: content,
        );
      },
    );
  }

  (double, double) _centreOf(List<TransactionMapPoint> pts) {
    if (initialCentre != null) {
      return (initialCentre!.lat, initialCentre!.lng);
    }
    if (pts.isEmpty) return (0, 0);
    final lat =
        pts.map((p) => p.geoLatitude).reduce((a, b) => a + b) / pts.length;
    final lng =
        pts.map((p) => p.geoLongitude).reduce((a, b) => a + b) / pts.length;
    return (lat, lng);
  }

  Future<void> _openInOsm(TransactionMapPoint p) async {
    final uri = Uri.parse(
      'https://www.openstreetmap.org/?mlat=${p.geoLatitude}'
      '&mlon=${p.geoLongitude}#map=15/${p.geoLatitude}/${p.geoLongitude}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

/// `/expenses/map` page: shell top bar (back, or menu at a branch root)
/// over the map view. The route has no shell chrome of its own.
class ExpensesMapScreen extends StatelessWidget {
  const ExpensesMapScreen({super.key, this.accountId});

  final String? accountId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(context, title: l10n.expensesMapTitle),
      body: ExpensesTransactionsMapView(accountId: accountId),
    );
  }
}

/// Static map preview of one location (the map view's 3×3 tile mosaic at
/// zoom 13 with an accent dot), in a glass card [height] high. For
/// geotagged transactions, e.g. the transaction detail.
class TransactionLocationPreview extends ConsumerStatefulWidget {
  const TransactionLocationPreview({
    super.key,
    required this.lat,
    required this.lng,
    this.height = 180,
  });

  final double lat;
  final double lng;
  final double height;

  @override
  ConsumerState<TransactionLocationPreview> createState() =>
      _TransactionLocationPreviewState();
}

class _TransactionLocationPreviewState
    extends ConsumerState<TransactionLocationPreview> {
  final _cancelToken = CancelToken();

  @override
  void dispose() {
    _cancelToken.cancel();
    super.dispose();
  }

  Future<List<int>> _fetchTile(String provider, int z, int x, int y) => ref
      .read(expensesRepositoryProvider)
      .fetchMapTile(provider, z, x, y, cancelToken: _cancelToken);

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final coords =
        '${widget.lat.toStringAsFixed(5)}, ${widget.lng.toStringAsFixed(5)}';
    return Semantics(
      image: true,
      label: '${l10n.expensesFormLocationSet}: $coords',
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(g.radius),
          child: SizedBox(
            height: widget.height,
            child: _TilePreview(
              centreLat: widget.lat,
              centreLng: widget.lng,
              zoom: 13,
              provider: MapTileDisplayProvider.osm.wireValue,
              fetchTile: _fetchTile,
              points: [
                TransactionMapPoint(
                  id: '',
                  geoLatitude: widget.lat,
                  geoLongitude: widget.lng,
                ),
              ],
              markerColor: g.accent,
            ),
          ),
        ),
      ),
    );
  }
}

class _TilePreview extends StatefulWidget {
  const _TilePreview({
    required this.centreLat,
    required this.centreLng,
    required this.zoom,
    required this.provider,
    required this.fetchTile,
    required this.points,
    required this.markerColor,
    this.pickMode = false,
    this.onTapPosition,
    this.pendingLatLng,
  });

  final double centreLat;
  final double centreLng;
  final int zoom;
  final String provider;
  final MapTileFetcher fetchTile;
  final List<TransactionMapPoint> points;
  final Color markerColor;
  final bool pickMode;
  final void Function(MapLatLng)? onTapPosition;
  final MapLatLng? pendingLatLng;

  @override
  State<_TilePreview> createState() => _TilePreviewState();
}

class _TilePreviewState extends State<_TilePreview> {
  Future<List<List<ImageProvider?>>>? _tilesFuture;

  @override
  void initState() {
    super.initState();
    _tilesFuture = _loadTiles();
  }

  @override
  void didUpdateWidget(covariant _TilePreview old) {
    super.didUpdateWidget(old);
    if (old.centreLat != widget.centreLat ||
        old.centreLng != widget.centreLng ||
        old.zoom != widget.zoom ||
        old.provider != widget.provider) {
      _tilesFuture = _loadTiles();
    }
  }

  int _tileX(double lng, int n) {
    return ((lng + 180.0) / 360.0 * n).floor().clamp(0, n - 1);
  }

  int _tileY(double lat, int n) {
    final latRad = lat * math.pi / 180.0;
    final yt = (1.0 - _asinh(math.tan(latRad)) / math.pi) / 2.0 * n;
    return yt.floor().clamp(0, n - 1);
  }

  Future<List<List<ImageProvider?>>> _loadTiles() async {
    final n = 1 << widget.zoom;
    final xt = _tileX(widget.centreLng, n);
    final yt = _tileY(widget.centreLat, n);
    final grid = <List<ImageProvider?>>[];
    for (var dy = -1; dy <= 1; dy++) {
      final row = <ImageProvider?>[];
      for (var dx = -1; dx <= 1; dx++) {
        final x = xt + dx;
        final y = yt + dy;
        if (x < 0 || x >= n || y < 0 || y >= n) {
          row.add(null);
          continue;
        }
        try {
          final bytes = await widget.fetchTile(
            widget.provider,
            widget.zoom,
            x,
            y,
          );
          if (!mounted) {
            return <List<ImageProvider?>>[];
          }
          row.add(
            bytes.isEmpty ? null : MemoryImage(Uint8List.fromList(bytes)),
          );
        } catch (_) {
          row.add(null);
        }
      }
      grid.add(row);
    }
    return grid;
  }

  @override
  Widget build(BuildContext context) {
    final surfaceColor = context.glass.field;
    return Stack(
      children: [
        Positioned.fill(child: Container(color: surfaceColor)),
        Positioned.fill(
          child: FutureBuilder<List<List<ImageProvider?>>>(
            future: _tilesFuture,
            builder: (context, snap) {
              if (!snap.hasData) {
                return const LoadingView();
              }
              final grid = snap.data!;
              return Column(
                children: List.generate(3, (i) {
                  return Expanded(
                    child: Row(
                      children: List.generate(3, (j) {
                        final img = grid[i][j];
                        return Expanded(
                          child: img == null
                              ? Container(color: surfaceColor)
                              : Image(image: img, fit: BoxFit.cover),
                        );
                      }),
                    ),
                  );
                }),
              );
            },
          ),
        ),
        Positioned.fill(
          child: CustomPaint(
            painter: _MarkerPainter(
              points: widget.points,
              centreLat: widget.centreLat,
              centreLng: widget.centreLng,
              zoom: widget.zoom,
              markerColor: widget.markerColor,
              pickMode: widget.pickMode,
              pendingLatLng: widget.pendingLatLng,
            ),
          ),
        ),
      ],
    );
  }
}

class _MarkerPainter extends CustomPainter {
  _MarkerPainter({
    required this.points,
    required this.centreLat,
    required this.centreLng,
    required this.zoom,
    required this.markerColor,
    this.pickMode = false,
    this.pendingLatLng,
  });

  final List<TransactionMapPoint> points;
  final double centreLat;
  final double centreLng;
  final int zoom;
  final Color markerColor;
  final bool pickMode;
  final MapLatLng? pendingLatLng;

  @override
  void paint(Canvas canvas, Size size) {
    final n = 1 << zoom;
    double xFor(double lng) {
      final xt = (lng + 180.0) / 360.0 * n;
      final cxt = (centreLng + 180.0) / 360.0 * n;
      final tileSize = size.width / 3.0;
      return size.width / 2 + (xt - cxt) * tileSize;
    }

    double yFor(double lat) {
      final latRad = lat * math.pi / 180.0;
      final yt = (1.0 - _asinh(math.tan(latRad)) / math.pi) / 2.0 * n;
      final clatRad = centreLat * math.pi / 180.0;
      final cyt = (1.0 - _asinh(math.tan(clatRad)) / math.pi) / 2.0 * n;
      final tileSize = size.height / 3.0;
      return size.height / 2 + (yt - cyt) * tileSize;
    }

    final paint = Paint()..color = markerColor;
    final outline = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (final p in points) {
      final pos = Offset(xFor(p.geoLongitude), yFor(p.geoLatitude));
      if (!pos.dx.isFinite || !pos.dy.isFinite) continue;
      canvas.drawCircle(pos, 8, paint);
      canvas.drawCircle(pos, 8, outline);
    }
    if (pickMode && pendingLatLng != null) {
      final p = pendingLatLng!;
      final pos = Offset(xFor(p.lng), yFor(p.lat));
      if (pos.dx.isFinite && pos.dy.isFinite) {
        canvas.drawCircle(pos, 10, paint);
        canvas.drawCircle(pos, 10, outline);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MarkerPainter old) =>
      old.points != points ||
      old.centreLat != centreLat ||
      old.centreLng != centreLng ||
      old.zoom != zoom ||
      old.pickMode != pickMode ||
      old.pendingLatLng != pendingLatLng;
}

class _PointsList extends StatelessWidget {
  const _PointsList({
    required this.state,
    required this.l10n,
    required this.onOpenExternal,
    this.maxHeight = 220,
  });

  final TransactionsMapState state;
  final AppLocalizations l10n;
  final Future<void> Function(TransactionMapPoint) onOpenExternal;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    if (state.points.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(4),
        child: Text(
          l10n.expensesMapPointsEmpty,
          style: hText(context, 14, color: g.inkSoft),
        ),
      );
    }
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: GlassCard(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 2, 6, 2),
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: state.points.length,
          separatorBuilder: (_, _) => Divider(height: 1, color: g.hair),
          itemBuilder: (context, index) {
            final p = state.points[index];
            final title = p.locationName.isNotEmpty
                ? p.locationName
                : p.comment.isNotEmpty
                ? p.comment
                : p.categoryName;
            // Map point amounts are Int64String cents. The map payload has
            // no wallet currency or hide flag, so the amount is a plain
            // signed number.
            final amount =
                '${transactionAmountSign(p.type)}'
                '${formatExpensesMoney(context, expensesMinorToMajor(p.amount))}';
            return HRow(
              leading: HThumb(icon: Icons.place_rounded, hue: g.hue, size: 40),
              title: Text(
                [
                  if (title.isNotEmpty) title,
                  if (p.categoryName.isNotEmpty && p.categoryName != title)
                    p.categoryName,
                ].join(' · '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                '${p.geoLatitude.toStringAsFixed(5)}, '
                '${p.geoLongitude.toStringAsFixed(5)}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 120),
                    child: Text(
                      amount,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(
                        context,
                        15,
                        weight: FontWeight.w800,
                        color: transactionAmountColor(context, p.type),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  HIconButton(
                    icon: Icons.open_in_new_rounded,
                    label: l10n.expensesMapOpenExternal,
                    onPressed: () => onOpenExternal(p),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// Item cover photos for the Wardrobe home tiles/rows, today's outfit and the
// look pieces. GET /items has no photo field, so the covers come from one
// unfiltered POST /search (its hits carry `cover_url`) instead of a photos
// request per item — see WardrobeItemsRepository.fetchCoverUrls.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/websocket/websocket_event.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_items_repository.dart';
import 'wardrobe_ws_reload.dart';

/// Item id → cover photo path (relative `/api/v1/items/…/attachments/…`) for
/// the active collection; items without photos are absent. Rebuilds on a
/// collection switch, on another device's item change (`item.mutation`) and
/// after a photo upload/patch/delete on the item detail screen.
final wardrobeItemCoversProvider =
    FutureProvider.autoDispose<Map<String, String>>((ref) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      wardrobeReloadOnEvents(
        ref,
        (e) => e is WsEventItemUpdated,
        ref.invalidateSelf,
      );
      return ref
          .watch(wardrobeItemsRepositoryProvider)
          .fetchCoverUrls(cancelToken: cancelToken);
    });

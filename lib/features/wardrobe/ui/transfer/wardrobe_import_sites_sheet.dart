// Shop import rules (WI2) — lists the backend's built-in shops (s.Oliver,
// Zara, ...) and the group's custom ones, and edits custom CSS-selector
// rules for shops whose URL import misses data. Shown only when the host
// reports the `site_rules` import capability.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_transfer_repository.dart';
import '../../models/wardrobe_transfer_models.dart';

/// Bare shop host for [url] (`www.` stripped), or null when it has none.
String? wardrobeImportSiteDomain(String url) {
  final host = Uri.tryParse(url.trim())?.host.toLowerCase() ?? '';
  if (host.isEmpty) return null;
  return host.startsWith('www.') ? host.substring(4) : host;
}

final _domainPattern = RegExp(r'^([a-z0-9-]+\.)+[a-z]{2,}$');

/// Opens the shop list; with [addDomain] it jumps straight to a new rule
/// for that shop (the "this import missed data" path).
Future<void> showWardrobeImportSitesSheet(
  BuildContext context, {
  String? addDomain,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _SitesSheet(addDomain: addDomain),
  );
}

class _SitesSheet extends ConsumerStatefulWidget {
  const _SitesSheet({this.addDomain});

  final String? addDomain;

  @override
  ConsumerState<_SitesSheet> createState() => _SitesSheetState();
}

class _SitesSheetState extends ConsumerState<_SitesSheet> {
  List<WardrobeImportSite>? _sites;
  bool _loadFailed = false;

  WardrobeTransferRepository get _repository =>
      ref.read(wardrobeTransferRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _load();
    final domain = widget.addDomain;
    if (domain != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _edit(WardrobeImportSite(domain: domain));
      });
    }
  }

  Future<void> _load() async {
    setState(() => _loadFailed = false);
    try {
      final sites = await _repository.listSites();
      if (mounted) setState(() => _sites = sites);
    } on Object {
      if (mounted) setState(() => _loadFailed = true);
    }
  }

  Future<void> _edit(WardrobeImportSite site) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _SiteRulesDialog(site: site, repository: _repository),
    );
    if (saved == true) await _load();
  }

  Future<void> _delete(WardrobeImportSite site) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l10n.wardrobeImportSiteDeleteConfirm(site.domain)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await _repository.deleteSite(site.id);
      await _load();
    } on Object {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.wardrobeImportSiteDeleteError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final sites = _sites;
    final custom = sites?.where((s) => !s.builtIn).toList() ?? const [];
    final builtIn = sites?.where((s) => s.builtIn).toList() ?? const [];

    Widget header(String text) => Padding(
      padding: const EdgeInsets.only(
        top: HoomiSpacing.md,
        bottom: HoomiSpacing.xs,
      ),
      child: Text(text, style: theme.textTheme.titleSmall),
    );

    final Widget content;
    if (_loadFailed) {
      content = Column(
        children: [
          Text(l10n.wardrobeImportSitesLoadError),
          TextButton(onPressed: _load, child: Text(l10n.retry)),
        ],
      );
    } else if (sites == null) {
      content = const SizedBox(height: 160, child: LoadingView());
    } else {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header(l10n.wardrobeImportSitesCustom),
          if (custom.isEmpty) Text(l10n.wardrobeImportSitesEmpty),
          for (final site in custom)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(site.label.isEmpty ? site.domain : site.label),
              subtitle: site.label.isEmpty ? null : Text(site.domain),
              onTap: () => _edit(site),
              trailing: IconButton(
                tooltip: l10n.delete,
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _delete(site),
              ),
            ),
          if (builtIn.isNotEmpty) header(l10n.wardrobeImportSitesBuiltIn),
          for (final site in builtIn)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.verified_outlined),
              title: Text(site.label.isEmpty ? site.domain : site.label),
              subtitle: Text(site.domain),
              // A custom copy for the same domain overrides the built-in.
              trailing: TextButton(
                onPressed: () => _edit(site.copyWith(id: '', builtIn: false)),
                child: Text(l10n.wardrobeImportSiteCustomize),
              ),
            ),
        ],
      );
    }

    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.lg,
      ),
      children: [
        Text(l10n.wardrobeImportSitesTitle, style: theme.textTheme.titleLarge),
        const SizedBox(height: HoomiSpacing.xs),
        Text(
          l10n.wardrobeImportSitesHint,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilledButton.tonalIcon(
            onPressed: sites == null
                ? null
                : () => _edit(const WardrobeImportSite(domain: '')),
            icon: const Icon(Icons.add),
            label: Text(l10n.wardrobeImportSitesAdd),
          ),
        ),
        content,
      ],
    );
  }
}

class _SiteRulesDialog extends StatefulWidget {
  const _SiteRulesDialog({required this.site, required this.repository});

  final WardrobeImportSite site;
  final WardrobeTransferRepository repository;

  @override
  State<_SiteRulesDialog> createState() => _SiteRulesDialogState();
}

class _SiteRulesDialogState extends State<_SiteRulesDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _domain = TextEditingController(text: widget.site.domain);
  late final _label = TextEditingController(text: widget.site.label);
  late final _name = TextEditingController(text: widget.site.rules.name);
  late final _brand = TextEditingController(text: widget.site.rules.brand);
  late final _price = TextEditingController(text: widget.site.rules.price);
  late final _color = TextEditingController(text: widget.site.rules.color);
  late final _description = TextEditingController(
    text: widget.site.rules.description,
  );
  late final _images = TextEditingController(text: widget.site.rules.images);
  late final _imageAttr = TextEditingController(
    text: widget.site.rules.imageAttr,
  );
  bool _saving = false;
  String? _error;

  List<TextEditingController> get _controllers => [
    _domain,
    _label,
    _name,
    _brand,
    _price,
    _color,
    _description,
    _images,
    _imageAttr,
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    final rules = WardrobeImportSiteRules(
      name: _name.text.trim(),
      brand: _brand.text.trim(),
      price: _price.text.trim(),
      color: _color.text.trim(),
      description: _description.text.trim(),
      images: _images.text.trim(),
      imageAttr: _imageAttr.text.trim(),
    );
    // The image attribute alone extracts nothing.
    if (rules.copyWith(imageAttr: '') == const WardrobeImportSiteRules()) {
      setState(() => _error = l10n.wardrobeImportSiteNeedsRule);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final domain =
          wardrobeImportSiteDomain('https://${_domain.text.trim()}') ?? '';
      await widget.repository.saveSite(
        widget.site.copyWith(
          domain: domain,
          label: _label.text.trim(),
          rules: rules,
        ),
      );
      if (mounted) Navigator.of(context).pop(true);
    } on Object {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = l10n.wardrobeImportSiteSaveError;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    Widget selector(TextEditingController c, String label) => Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
      child: TextFormField(
        controller: c,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(labelText: label, isDense: true),
      ),
    );

    return AlertDialog(
      title: Text(l10n.wardrobeImportSiteEditTitle),
      scrollable: true,
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _domain,
              // The domain is the rule's identity; editing it would be a
              // different shop.
              enabled: widget.site.id.isEmpty,
              keyboardType: TextInputType.url,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: l10n.wardrobeImportSiteDomain,
                hintText: l10n.wardrobeImportSiteDomainHint,
              ),
              validator: (value) {
                final domain = wardrobeImportSiteDomain(
                  'https://${value?.trim() ?? ''}',
                );
                return domain != null && _domainPattern.hasMatch(domain)
                    ? null
                    : l10n.wardrobeImportSiteDomainInvalid;
              },
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _label,
              decoration: InputDecoration(
                labelText: l10n.wardrobeImportSiteLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.wardrobeImportSiteSelectorsHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            selector(_name, l10n.wardrobeImportSiteRuleName),
            selector(_brand, l10n.wardrobeImportSiteRuleBrand),
            selector(_price, l10n.wardrobeImportSiteRulePrice),
            selector(_color, l10n.wardrobeImportSiteRuleColor),
            selector(_description, l10n.wardrobeImportSiteRuleDescription),
            selector(_images, l10n.wardrobeImportSiteRuleImages),
            selector(_imageAttr, l10n.wardrobeImportSiteRuleImageAttr),
            if (_error != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _saving ? null : _save, child: Text(l10n.save)),
      ],
    );
  }
}

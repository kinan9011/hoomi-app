import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart' as geo;

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/routing/app_router.dart';
import '../data/account_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/expenses_repository.dart';
import '../data/location_service.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../data/templates_list_controller.dart';
import '../data/templates_match_controller.dart';
import '../data/transaction_detail_controller.dart';
import '../data/transaction_form_controller.dart';
import '../data/transaction_list_controller.dart';
import '../data/transaction_pictures_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_transaction_pictures.dart';
import 'expenses_transactions_map_view.dart';

const _kNoCategory = '__none__';
const _kNoTemplate = '__none__';
const _kMaxPictures = 10;
const _kCommentMaxLength = 1000;
const _kMatchDebounce = Duration(milliseconds: 500);
const _kOrphanGroupId = '__orphan__';

/// Pure filter — exposed for tests.
List<CategoryOut> filterCategoriesForType(
  List<CategoryOut> all,
  TransactionType type,
) {
  return all
      .where((c) {
        final t = c.categoryType;
        if (type == TransactionType.income) {
          return t == null || t == 'income' || t == 'both';
        }
        if (type == TransactionType.expense) {
          return t == null || t == 'expense' || t == 'both';
        }
        return false; // transfer / modifyBalance
      })
      .toList(growable: false);
}

class _SplitLine {
  const _SplitLine({this.categoryId, this.amount = ''});
  final String? categoryId;
  final String amount;

  _SplitLine copyWith({
    String? categoryId,
    String? amount,
    bool clearCategory = false,
  }) {
    return _SplitLine(
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      amount: amount ?? this.amount,
    );
  }
}

/// S3 — Transaction create / edit form (V2 — port of Vue `TransactionFormV2`).
///
/// Supports: 4-way type (modify balance / income / expense / transfer),
/// leaf-account dropdown, grouped category dropdown, destination account + amount
/// (cross-currency), datetime picker, tags (searchable), location (lat/lng/name),
/// template prefill + autocomplete, comment, split-transaction editor,
/// receipt scan, picture gallery (edit) + queue (create), save-and-add-another.
class ExpensesTransactionFormScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionFormScreen({
    super.key,
    this.accountId,
    this.transactionId,
    this.showAppBar = false,
  });

  final String? accountId;
  final String? transactionId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTransactionFormScreen> createState() =>
      _ExpensesTransactionFormScreenState();
}

class _ExpensesTransactionFormScreenState
    extends ConsumerState<ExpensesTransactionFormScreen> {
  final _amountController = TextEditingController();
  final _destAmountController = TextEditingController();
  final _commentController = TextEditingController();
  final _locationNameController = TextEditingController();
  final _geoLatController = TextEditingController();
  final _geoLngController = TextEditingController();
  Timer? _matchDebounce;
  String _matchKeyword = '';

  TransactionType _type = TransactionType.expense;
  String? _accountId;
  String? _destAccountId;
  String? _categoryId;
  DateTime? _date;
  List<String> _tagIds = const [];

  bool _splitEnabled = false;
  List<_SplitLine> _splitLines = const [];

  bool _submitting = false;
  bool _scanning = false;
  String _templateSelectValue = _kNoTemplate;
  final List<XFile> _queuedPictures = [];

  String? _amountError;
  String? _accountError;
  String? _destAccountError;
  String? _destAmountError;
  String? _dateError;

  bool get _isEdit => widget.transactionId != null;

  // ── Type-derived visibility (mirrors Vue showCategory / showDestAccount / showTags) ──

  bool get _showCategory =>
      _type == TransactionType.income || _type == TransactionType.expense;
  bool get _showDestAccount => _type == TransactionType.transfer;
  bool get _showTags => _showCategory;
  bool get _showSplit => _showCategory;

  // ── Account / category helpers ──────────────────────────────────────────────

  /// Leaf accounts only: an account that is not a parent of any other account.
  List<AccountOut> _leafAccounts(List<AccountOut> all) {
    final parentIds = <String>{};
    for (final a in all) {
      final pid = a.parentAccountId;
      if (pid != null && pid.isNotEmpty) parentIds.add(pid);
    }
    return all.where((a) => !parentIds.contains(a.id)).toList(growable: false);
  }

  List<AccountOut> _destAccounts(List<AccountOut> leafs) =>
      leafs.where((a) => a.id != _accountId).toList(growable: false);

  /// Filter categories by transaction type, then group by parent.
  List<CategoryOut> _filteredCategories(List<CategoryOut> all) =>
      filterCategoriesForType(all, _type);

  // ── Lifecycle ───────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _accountId = widget.accountId;
    _date = DateTime.now();
    _commentController.addListener(_onCommentChanged);
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => _seedDefaults());
    }
  }

  @override
  void dispose() {
    _matchDebounce?.cancel();
    _amountController.dispose();
    _destAmountController.dispose();
    _commentController.removeListener(_onCommentChanged);
    _commentController.dispose();
    _locationNameController.dispose();
    _geoLatController.dispose();
    _geoLngController.dispose();
    super.dispose();
  }

  void _seedDefaults() {
    final accounts = ref.read(accountListControllerProvider).accounts;
    final leafs = _leafAccounts(accounts);
    if (leafs.isNotEmpty && (_accountId == null || _accountId!.isEmpty)) {
      _accountId = leafs.first.id;
    }
    if (_type == TransactionType.transfer && _destAccountId == null) {
      final dests = _destAccounts(leafs);
      if (dests.length == 1) _destAccountId = dests.first.id;
    }
    if (mounted) setState(() {});
  }

  Future<void> _prefill() async {
    final tx = ref
        .read(transactionDetailControllerProvider(widget.transactionId!))
        .valueOrNull;
    if (tx == null || !mounted) return;
    _amountController.text = (double.tryParse(tx.amount) ?? 0).toStringAsFixed(
      2,
    );
    if (tx.destAmount != '0') {
      _destAmountController.text = (double.tryParse(tx.destAmount) ?? 0)
          .toStringAsFixed(2);
    }
    _type = tx.type;
    _accountId = tx.accountId;
    _destAccountId = tx.destAccountId;
    _categoryId = tx.categoryId;
    _commentController.text = tx.comment;
    _locationNameController.text = tx.locationName ?? '';
    _geoLatController.text = tx.geoLatitude?.toStringAsFixed(6) ?? '';
    _geoLngController.text = tx.geoLongitude?.toStringAsFixed(6) ?? '';
    _date = tx.date;
    _tagIds = const [];
    setState(() {});
    // Pictures loaded async by their controllers.
    ref
        .read(
          transactionPicturesControllerProvider(widget.transactionId!).notifier,
        )
        .load();
    // Load transaction tags asynchronously; safe-fail to empty.
    try {
      final tags = await ref
          .read(expensesRepositoryProvider)
          .getTransactionTags(widget.transactionId!);
      if (!mounted) return;
      setState(() {
        _tagIds = tags.map((t) => t.id).toList(growable: false);
      });
    } catch (_) {
      // Leave _tagIds empty; user can re-assign.
    }
  }

  // ── Template prefill + autocomplete ────────────────────────────────────────

  void _applyTemplate(TemplateOut t) {
    setState(() {
      _type = t.transactionType;
      if (t.accountId != null && t.accountId!.isNotEmpty) {
        _accountId = t.accountId;
      }
      if (t.categoryId != null && t.categoryId!.isNotEmpty) {
        _categoryId = t.categoryId;
      }
      _amountController.text = (double.tryParse(t.amount) ?? 0).toStringAsFixed(
        2,
      );
      if (t.relatedAccountId != null && t.relatedAccountId!.isNotEmpty) {
        _destAccountId = t.relatedAccountId;
      }
      if (t.relatedAccountAmount != '0') {
        _destAmountController.text =
            (double.tryParse(t.relatedAccountAmount) ?? 0).toStringAsFixed(2);
      }
      if (t.tagIds.isNotEmpty) _tagIds = List<String>.from(t.tagIds);
      _commentController.text = t.comment;
      _templateSelectValue = t.id;
    });
    _clearFieldErrors();
  }

  void _onCommentChanged() {
    final text = _commentController.text;
    _matchKeyword = text;
    _matchDebounce?.cancel();
    if (text.trim().length < 2) return;
    _matchDebounce = Timer(_kMatchDebounce, () {
      if (!mounted || _matchKeyword != text) return;
      // Side effect: triggers the family provider to fetch.
      ref.read(templatesMatchControllerProvider(text.trim()));
    });
  }

  void _clearFieldErrors() {
    if (_amountError != null ||
        _accountError != null ||
        _destAccountError != null ||
        _destAmountError != null ||
        _dateError != null) {
      setState(() {
        _amountError = null;
        _accountError = null;
        _destAccountError = null;
        _destAmountError = null;
        _dateError = null;
      });
    }
  }

  // ── Validation (mirrors Vue validateForm) ──────────────────────────────────

  bool _validate(AppLocalizations l10n, List<AccountOut> leafs) {
    String? amountErr;
    String? accountErr;
    String? destAccountErr;
    String? destAmountErr;
    String? dateErr;

    final amountNum = _parseAmount(_amountController.text);
    if (amountNum == null || amountNum <= 0) {
      amountErr = l10n.expensesTransactionAmountInvalid;
    }
    if (_accountId == null || _accountId!.isEmpty) {
      accountErr = l10n.expensesTransactionWalletRequired;
    } else if (!leafs.any((a) => a.id == _accountId)) {
      accountErr = l10n.expensesFormErrorAccountInvalid;
    }
    if (_date == null) {
      dateErr = l10n.expensesFormErrorDateInvalid;
    }

    if (_showDestAccount) {
      if (_destAccountId == null || _destAccountId!.isEmpty) {
        destAccountErr = l10n.expensesTransactionDestWalletRequired;
      } else if (_destAccountId == _accountId) {
        destAccountErr = l10n.expensesFormErrorDestAccountSame;
      }
      if (_isCrossCurrency(leafs)) {
        final d = _parseAmount(_destAmountController.text);
        if (d == null || d <= 0) {
          destAmountErr = l10n.expensesFormErrorDestAmountInvalid;
        }
      }
    }

    if (_splitEnabled) {
      final sum = _splitLines.fold<double>(
        0,
        (acc, l) => acc + (_parseAmount(l.amount) ?? 0),
      );
      if (amountNum != null && (sum - amountNum).abs() >= 0.001) {
        destAmountErr ??= l10n.expensesFormSplitInvalidSum;
      }
    }

    setState(() {
      _amountError = amountErr;
      _accountError = accountErr;
      _destAccountError = destAccountErr;
      _destAmountError = destAmountErr;
      _dateError = dateErr;
    });

    return amountErr == null &&
        accountErr == null &&
        destAccountErr == null &&
        destAmountErr == null &&
        dateErr == null;
  }

  bool _isCrossCurrency(List<AccountOut> leafs) {
    if (!_showDestAccount) return false;
    final src = leafs.where((a) => a.id == _accountId).firstOrNull;
    final dst = leafs.where((a) => a.id == _destAccountId).firstOrNull;
    if (src == null || dst == null) return false;
    return src.currency.toLowerCase() != dst.currency.toLowerCase();
  }

  /// Convert a major-unit decimal (e.g. `10.0`) to integer minor units (e.g.
  /// `1000`) as a digit string. Backend's `TransactionCreateV2.Amount` is
  /// `int64` with `,string` JSON tag — `strconv.ParseInt("10.0")` fails, so we
  /// must send cents.
  static String _toMinorUnits(double major) =>
      (major * 100).round().toString();

  /// Mirrors Vue parseAmountInput: handles comma/dot, mixed separators, whitespace.
  static double? _parseAmount(String value) {
    final compact = value.trim().replaceAll(RegExp(r'\s+'), '');
    if (compact.isEmpty) return null;
    final lastComma = compact.lastIndexOf(',');
    final lastDot = compact.lastIndexOf('.');
    String normalized;
    if (lastComma >= 0 && lastDot >= 0) {
      normalized = lastComma > lastDot
          ? compact.replaceAll('.', '').replaceFirst(',', '.')
          : compact.replaceAll(',', '');
    } else if (lastComma >= 0) {
      normalized = compact.replaceAll(',', '.');
    } else {
      normalized = compact;
    }
    final parsed = double.tryParse(normalized);
    return parsed != null && parsed.isFinite ? parsed : null;
  }

  // ── Calculator modal (preserved from prior implementation) ────────────────

  void _openCalculator() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => _CalculatorModal(
        initialValue: _parseAmount(_amountController.text) ?? 0,
        onConfirm: (result) {
          _amountController.text = result.toStringAsFixed(2);
          Navigator.pop(context);
        },
      ),
    );
  }

  // ── Receipt scanning (preserved) ──────────────────────────────────────────

  Future<void> _scanReceipt(AppLocalizations l10n) async {
    final xFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (xFile == null || !mounted) return;

    setState(() => _scanning = true);
    try {
      final result = await ref
          .read(
            transactionFormControllerProvider(widget.transactionId).notifier,
          )
          .recognizeReceipt(xFile.path, filename: xFile.name);
      if (!mounted) return;
      setState(() {
        _scanning = false;
        final amount = double.tryParse(result.amount);
        if (amount != null && amount > 0) {
          _amountController.text = amount.toStringAsFixed(2);
        }
        if (result.merchant.isNotEmpty && _commentController.text.isEmpty) {
          _commentController.text = result.merchant;
        }
        final parsedDate = DateTime.tryParse(result.date);
        if (parsedDate != null) _date = parsedDate;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesReceiptScanned)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _scanning = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesReceiptScanError)));
    }
  }

  // ── Picture queue / pick (create mode) ─────────────────────────────────────

  Future<void> _pickImageForQueue(ImageSource source) async {
    final xFile = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
    );
    if (xFile == null || !mounted) return;
    setState(() {
      if (_queuedPictures.length < _kMaxPictures) {
        _queuedPictures.add(xFile);
      }
    });
  }

  // ── Submit ────────────────────────────────────────────────────────────────

  Future<void> _submit({required bool andAddAnother}) async {
    final l10n = AppLocalizations.of(context)!;
    final accounts = ref.read(accountListControllerProvider).accounts;
    final leafs = _leafAccounts(accounts);
    if (!_validate(l10n, leafs)) return;

    setState(() => _submitting = true);

    // Backend expects integer minor units (cents) as a digit string
    // (`TransactionCreateV2.Amount int64` with `,string` JSON tag). The form
    // shows the major-unit decimal; convert before sending.
    final amount = _toMinorUnits(_parseAmount(_amountController.text)!);
    final destAmount = _showDestAccount && _isCrossCurrency(leafs)
        ? _toMinorUnits(_parseAmount(_destAmountController.text) ?? 0)
        : '0';
    final dateMs = _date!.millisecondsSinceEpoch.toString();
    final tz = DateTime.now().timeZoneOffset.inMinutes;

    final geoLat = double.tryParse(_geoLatController.text.trim());
    final geoLng = double.tryParse(_geoLngController.text.trim());

    final sharedBody = TransactionCreate(
      type: _type,
      accountId: _accountId!,
      destAccountId: _showDestAccount ? _destAccountId : null,
      categoryId: _showCategory ? _categoryId : null,
      amount: amount,
      destAmount: destAmount,
      transactionTime: dateMs,
      timezoneUtcOffset: tz,
      comment: _commentController.text.trim(),
      hideAmount: false,
      scheduledCreated: false,
      geoLatitude: geoLat,
      geoLongitude: geoLng,
      locationName: _locationNameController.text.trim().isEmpty
          ? null
          : _locationNameController.text.trim(),
      merchant: '',
    );

    final repo = ref.read(expensesRepositoryProvider);
    final controller = ref.read(
      transactionFormControllerProvider(widget.transactionId).notifier,
    );

    try {
      TransactionOut tx;
      if (!_isEdit) {
        if (_splitEnabled && _splitLines.isNotEmpty) {
          final splits = _splitLines
              .map(
                (l) => TransactionSplitLine(
                  categoryId: l.categoryId,
                  amount: _toMinorUnits(_parseAmount(l.amount) ?? 0),
                ),
              )
              .toList(growable: false);
          tx = await repo.createTransactionWithSplits(
            TransactionCreateWithSplits(
              type: sharedBody.type,
              accountId: sharedBody.accountId,
              destAccountId: sharedBody.destAccountId,
              categoryId: sharedBody.categoryId,
              amount: sharedBody.amount,
              destAmount: sharedBody.destAmount,
              transactionTime: sharedBody.transactionTime,
              timezoneUtcOffset: sharedBody.timezoneUtcOffset,
              comment: sharedBody.comment,
              hideAmount: sharedBody.hideAmount,
              scheduledCreated: sharedBody.scheduledCreated,
              geoLatitude: sharedBody.geoLatitude,
              geoLongitude: sharedBody.geoLongitude,
              locationName: sharedBody.locationName,
              splits: splits,
            ),
          );
        } else {
          tx = await controller.saveCreate(sharedBody);
        }
      } else {
        tx = await controller.saveEdit(
          widget.transactionId!,
          TransactionUpdate(
            accountId: sharedBody.accountId,
            destAccountId: sharedBody.destAccountId,
            categoryId: sharedBody.categoryId,
            amount: sharedBody.amount,
            destAmount: sharedBody.destAmount,
            transactionTime: sharedBody.transactionTime,
            timezoneUtcOffset: sharedBody.timezoneUtcOffset,
            comment: sharedBody.comment,
            geoLatitude: sharedBody.geoLatitude,
            geoLongitude: sharedBody.geoLongitude,
            locationName: sharedBody.locationName,
          ),
        );
      }

      // Tag assignment (income / expense only).
      if (_showTags && _tagIds.isNotEmpty) {
        await repo.assignTransactionTags(
          tx.id,
          AssignTagsRequest(tagIds: _tagIds),
        );
      }

      // Picture uploads — create mode uploads queued files in order; edit
      // mode would use the gallery widget's own controller.
      int failed = 0;
      if (!_isEdit) {
        for (final xf in _queuedPictures) {
          try {
            await repo.uploadPicture(tx.id, xf.path, filename: xf.name);
          } catch (_) {
            failed++;
          }
        }
      }

      if (!mounted) return;
      ref.invalidate(transactionListControllerProvider(tx.accountId));
      if (!mounted) return;

      if (failed > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.expensesFormPicturesQueueUploadError(failed)),
          ),
        );
      }

      if (andAddAnother) {
        _resetForNextEntry();
      } else {
        context.pop(true);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionSaveError)),
      );
    }
  }

  void _resetForNextEntry() {
    _amountController.clear();
    _destAmountController.clear();
    _commentController.clear();
    _locationNameController.clear();
    _geoLatController.clear();
    _geoLngController.clear();
    _categoryId = null;
    _destAccountId = null;
    _tagIds = const [];
    _splitEnabled = false;
    _splitLines = const [];
    _templateSelectValue = _kNoTemplate;
    _queuedPictures.clear();
    _clearFieldErrors();
    setState(() {
      _submitting = false;
      _date = DateTime.now();
    });
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final screenTitle = _isEdit
        ? l10n.expensesTransactionEditTitle
        : l10n.expensesTransactionAddTitle;

    final accountsState = ref.watch(accountListControllerProvider);
    final categoriesState = ref.watch(categoryListControllerProvider);
    final tagGroupsState = ref.watch(tagGroupsListControllerProvider);
    final templatesState = ref.watch(templatesListControllerProvider);
    final matchKeyword = _commentController.text.trim();
    final matchState = matchKeyword.length >= 2
        ? ref.watch(templatesMatchControllerProvider(matchKeyword))
        : null;

    final allAccounts = accountsState.accounts;
    final leafAccounts = _leafAccounts(allAccounts);
    final destAccounts = _destAccounts(leafAccounts);
    final sourceAccount = leafAccounts
        .where((a) => a.id == _accountId)
        .firstOrNull;
    final destAccount = leafAccounts
        .where((a) => a.id == _destAccountId)
        .firstOrNull;
    final filteredCategories = _filteredCategories(categoriesState.categories);

    return Scaffold(
      appBar: widget.showAppBar ? AppBar(title: Text(screenTitle)) : null,
      bottomNavigationBar: _buildSubmitBar(l10n),
      body: SafeArea(
        child: SingleChildScrollView(
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.formMaxContentWidth,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(
                    horizontal: HoomiOneUi.minimumSideMargin,
                  ).copyWith(
                    top: widget.showAppBar ? HoomiOneUi.sectionSpacing : 0,
                    bottom: HoomiOneUi.largeSectionSpacing,
                  ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!widget.showAppBar)
                    HoomiOneUiViewingHeader(title: screenTitle, subtitle: ''),

                  // ── Template selector (create only) ──────────────────
                  if (!_isEdit) _templateSection(l10n, templatesState),

                  // ── Type toggle + Amount + Calculator + Scan ────────
                  _amountSection(l10n, colors),

                  // ── Account + Category + Dest ─────────────────────────
                  _detailsSection(
                    l10n,
                    leafAccounts,
                    destAccounts,
                    filteredCategories,
                    sourceAccount,
                    destAccount,
                  ),

                  // ── Date / Time ───────────────────────────────────────
                  _dateTimeSection(l10n),

                  // ── Tags (income/expense only) ────────────────────────
                  if (_showTags) _tagsSection(l10n, tagGroupsState),

                  // ── Location ──────────────────────────────────────────
                  _locationSection(l10n),

                  // ── Comment + template autocomplete ──────────────────
                  _commentSection(l10n, matchState),

                  // ── Split (income/expense only) ───────────────────────
                  if (_showSplit) _splitSection(l10n, filteredCategories),

                  // ── Pictures ──────────────────────────────────────────
                  _picturesSection(l10n),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Section: Template ──────────────────────────────────────────────────────

  Widget _templateSection(AppLocalizations l10n, TemplatesListState state) {
    if (state.status == TemplatesListStatus.loaded && state.templates.isEmpty) {
      return const SizedBox.shrink();
    }
    return HoomiOneUiFormSection(
      title: l10n.expensesFormTemplateSelector,
      description: '',
      child: DropdownButtonFormField<String>(
        initialValue: _templateSelectValue,
        decoration: const InputDecoration(border: OutlineInputBorder()),
        items: [
          DropdownMenuItem(
            value: _kNoTemplate,
            child: Text(l10n.expensesFormTemplateNone),
          ),
          ...state.templates.map(
            (t) => DropdownMenuItem(
              value: t.id,
              child: Text(t.name, overflow: TextOverflow.ellipsis),
            ),
          ),
        ],
        onChanged: state.status == TemplatesListStatus.loading
            ? null
            : (v) {
                if (v == null || v == _kNoTemplate) return;
                final t = state.templates.where((x) => x.id == v).firstOrNull;
                if (t != null) _applyTemplate(t);
              },
      ),
    );
  }

  // ── Section: Amount + Calculator + Scan ───────────────────────────────────

  Widget _amountSection(AppLocalizations l10n, HoomiColors colors) {
    return HoomiOneUiFormSection(
      title: l10n.expensesTransactionAmountLabel,
      description: '',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _typeToggle(l10n),
          const SizedBox(height: HoomiSpacing.md),
          HoomiOneUiFocusBlock(
            padding: const EdgeInsets.symmetric(
              vertical: HoomiSpacing.lg,
              horizontal: HoomiSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textAlign: TextAlign.center,
                    style: HoomiOneUi.expandedTitle(
                      context,
                    )?.copyWith(color: colors.ink),
                    enabled: !_submitting,
                    onChanged: (_) => _clearFieldErrors(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      errorText: _amountError,
                      hintText: '0.00',
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.calculate_outlined, size: 28),
                  color: colors.accent,
                  onPressed: _submitting ? null : _openCalculator,
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          OutlinedButton.icon(
            onPressed: (_submitting || _scanning)
                ? null
                : () => _scanReceipt(l10n),
            icon: _scanning
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.document_scanner_outlined, size: 18),
            label: Text(
              _scanning
                  ? l10n.expensesReceiptScanning
                  : l10n.expensesReceiptScan,
            ),
          ),
        ],
      ),
    );
  }

  Widget _typeToggle(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.expensesTransactionTypeLabel,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            if (_isEdit)
              Text(
                l10n.expensesTransactionTypeLockedHint,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).extension<HoomiColors>()!.inkMuted,
                ),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        SegmentedButton<TransactionType>(
          segments: [
            ButtonSegment(
              value: TransactionType.modifyBalance,
              label: Text(l10n.expensesTransactionTypeModifyBalance),
              icon: const Icon(Icons.tune),
            ),
            ButtonSegment(
              value: TransactionType.income,
              label: Text(l10n.expensesTransactionTypeIncome),
              icon: const Icon(Icons.arrow_downward),
            ),
            ButtonSegment(
              value: TransactionType.expense,
              label: Text(l10n.expensesTransactionTypeExpense),
              icon: const Icon(Icons.arrow_upward),
            ),
            ButtonSegment(
              value: TransactionType.transfer,
              label: Text(l10n.expensesTransactionTypeTransfer),
              icon: const Icon(Icons.swap_horiz),
            ),
          ],
          selected: {_type},
          showSelectedIcon: false,
          onSelectionChanged: _isEdit
              ? null
              : (s) => setState(() {
                  _type = s.first;
                  // Drop state that's type-incompatible.
                  if (!_showCategory) _categoryId = null;
                  if (!_showTags) _tagIds = const [];
                  if (!_showDestAccount) _destAccountId = null;
                }),
        ),
      ],
    );
  }

  // ── Section: Account / Category / Dest ─────────────────────────────────────

  Widget _detailsSection(
    AppLocalizations l10n,
    List<AccountOut> leafAccounts,
    List<AccountOut> destAccounts,
    List<CategoryOut> filteredCategories,
    AccountOut? sourceAccount,
    AccountOut? destAccount,
  ) {
    return HoomiOneUiFormSection(
      title: 'Details',
      description: '',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _accountDropdown(l10n, leafAccounts, sourceAccount, isDest: false),
          if (_showCategory) ...[
            const SizedBox(height: HoomiSpacing.md),
            _categoryDropdown(l10n, filteredCategories),
          ],
          if (_showDestAccount) ...[
            const SizedBox(height: HoomiSpacing.md),
            _accountDropdown(l10n, destAccounts, destAccount, isDest: true),
          ],
          if (_showDestAccount && _isCrossCurrency(leafAccounts)) ...[
            const SizedBox(height: HoomiSpacing.md),
            _destAmountField(l10n, destAccount),
          ],
        ],
      ),
    );
  }

  Widget _accountDropdown(
    AppLocalizations l10n,
    List<AccountOut> accounts,
    AccountOut? selected, {
    required bool isDest,
  }) {
    final labelText = isDest
        ? l10n.expensesFormDestAccountLabel
        : l10n.expensesTransactionWalletLabel;
    final errorText = isDest ? _destAccountError : _accountError;
    if (accounts.isEmpty) {
      return InputDecorator(
        decoration: InputDecoration(
          labelText: labelText,
          border: const OutlineInputBorder(),
          helperText: isDest ? l10n.expensesFormAccountNone : null,
          errorText: errorText,
        ),
        child: Text(
          isDest
              ? 'No other account available for a transfer.'
              : 'No usable accounts available.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      );
    }
    return DropdownButtonFormField<String>(
      initialValue: selected?.id,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        errorText: errorText,
      ),
      items: accounts
          .map(
            (a) => DropdownMenuItem(
              value: a.id,
              child: Text(
                '${a.name} (${a.currency.toUpperCase()})',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
          .toList(growable: false),
      onChanged: _submitting
          ? null
          : (v) {
              setState(() {
                if (isDest) {
                  _destAccountId = (v == null || v.isEmpty) ? null : v;
                  if (_destAccountId == _accountId) _destAccountId = null;
                } else {
                  _accountId = (v == null || v.isEmpty) ? null : v;
                }
              });
              _clearFieldErrors();
            },
    );
  }

  Widget _categoryDropdown(
    AppLocalizations l10n,
    List<CategoryOut> categories,
  ) {
    final grouped = _groupCategories(categories);
    return DropdownButtonFormField<String>(
      initialValue: _categoryId ?? _kNoCategory,
      decoration: InputDecoration(
        labelText: l10n.expensesTransactionCategoryLabel,
        hintText: l10n.expensesTransactionCategoryOptional,
        border: const OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem(
          value: _kNoCategory,
          child: Text(l10n.expensesFormCategoryNone),
        ),
        for (final group in grouped) ...[
          if (group.parent != null && group.children.isNotEmpty)
            DropdownMenuItem(
              enabled: false,
              value: '__group_${group.parent!.id}',
              child: Text(
                group.parent!.name,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Theme.of(context).extension<HoomiColors>()!.inkMuted,
                ),
              ),
            ),
          for (final c in group.children)
            DropdownMenuItem(
              value: c.id,
              child: Padding(
                padding: EdgeInsets.only(
                  left: group.children.isNotEmpty ? HoomiSpacing.md : 0,
                ),
                child: Text(c.name, overflow: TextOverflow.ellipsis),
              ),
            ),
          if (group.parent != null && group.children.isEmpty)
            DropdownMenuItem(
              value: group.parent!.id,
              child: Text(group.parent!.name, overflow: TextOverflow.ellipsis),
            ),
        ],
      ],
      onChanged: _submitting
          ? null
          : (v) => setState(() {
              _categoryId =
                  (v == null || v == _kNoCategory || v.startsWith('__group_'))
                  ? null
                  : v;
            }),
    );
  }

  List<_CategoryGroup> _groupCategories(List<CategoryOut> all) {
    final byId = {for (final c in all) c.id: c};
    final childrenOf = <String, List<CategoryOut>>{};
    final roots = <CategoryOut>[];
    for (final c in all) {
      final pid = c.parentId;
      if (pid != null && pid.isNotEmpty && byId.containsKey(pid)) {
        childrenOf.putIfAbsent(pid, () => []).add(c);
      } else {
        roots.add(c);
      }
    }
    return [
      for (final r in roots)
        _CategoryGroup(parent: r, children: childrenOf[r.id] ?? const []),
    ];
  }

  Widget _destAmountField(AppLocalizations l10n, AccountOut? destAccount) {
    return TextFormField(
      controller: _destAmountController,
      enabled: !_submitting,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: (_) => _clearFieldErrors(),
      decoration: InputDecoration(
        labelText: l10n.expensesFormDestAmountLabel,
        border: const OutlineInputBorder(),
        errorText: _destAmountError,
        suffixText: destAccount?.currency.toUpperCase(),
      ),
    );
  }

  // ── Section: Date/Time ────────────────────────────────────────────────────

  Widget _dateTimeSection(AppLocalizations l10n) {
    return HoomiOneUiFormSection(
      title: l10n.expensesFormDateTimeLabel,
      description: '',
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.event_outlined),
        title: Text(_formatSelectedDateTime(l10n)),
        trailing: const Icon(Icons.chevron_right),
        onTap: _submitting ? null : _pickDateTime,
      ),
    );
  }

  Future<void> _pickDateTime() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate == null || !mounted) return;
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_date ?? now),
    );
    if (!mounted) return;
    setState(() {
      _date = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime?.hour ?? 12,
        pickedTime?.minute ?? 0,
      );
      _dateError = null;
    });
  }

  String _formatSelectedDateTime(AppLocalizations l10n) {
    final d = _date ?? DateTime.now();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final datePart = DateFormat.yMMMd().format(d);
    final timePart = DateFormat.Hm().format(d);
    final target = DateTime(d.year, d.month, d.day);
    final prefix = target == today
        ? l10n.expensesTransactionToday
        : target == yesterday
        ? l10n.expensesTransactionYesterday
        : datePart;
    return '$prefix  $timePart';
  }

  // ── Section: Tags ──────────────────────────────────────────────────────────

  Widget _tagsSection(AppLocalizations l10n, TagGroupsListState state) {
    final selectedTags = state.tags
        .where((t) => _tagIds.contains(t.id))
        .toList(growable: false);
    return HoomiOneUiFormSection(
      title: l10n.expensesFormTagsLabel,
      description: '',
      child: Wrap(
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (selectedTags.isEmpty)
            Text(
              l10n.expensesFormTagsEmpty,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          for (final t in selectedTags)
            InputChip(
              label: Text(t.name),
              onDeleted: () => setState(() {
                _tagIds = _tagIds
                    .where((id) => id != t.id)
                    .toList(growable: false);
              }),
            ),
          ActionChip(
            avatar: const Icon(Icons.add, size: 18),
            label: Text(l10n.expensesFormTagsAddAction),
            onPressed: _submitting ? null : () => _openTagPicker(l10n, state),
          ),
        ],
      ),
    );
  }

  Future<void> _openTagPicker(
    AppLocalizations l10n,
    TagGroupsListState state,
  ) async {
    final selected = await showModalBottomSheet<Set<String>>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _TagPickerSheet(initial: _tagIds.toSet()),
    );
    if (selected != null && mounted) {
      setState(() => _tagIds = selected.toList(growable: false));
    }
  }

  // ── Section: Location ──────────────────────────────────────────────────────

  Widget _locationSection(AppLocalizations l10n) {
    final hasCoords =
        _geoLatController.text.isNotEmpty && _geoLngController.text.isNotEmpty;
    return HoomiOneUiFormSection(
      title: l10n.expensesFormLocationTitle,
      description: '',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _locationNameController,
            enabled: !_submitting,
            decoration: InputDecoration(
              labelText: l10n.expensesFormLocationNameLabel,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _submitting ? null : _pickOnMap,
                  icon: const Icon(Icons.map_outlined, size: 16),
                  label: Text(l10n.expensesFormLocationPickOnMap),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _submitting ? null : _useGps,
                  icon: const Icon(Icons.my_location, size: 16),
                  label: Text(l10n.expensesFormLocationUseGps),
                ),
              ),
            ],
          ),
          if (hasCoords) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: Theme.of(context).extension<HoomiColors>()!.accent,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    '${l10n.expensesFormLocationSet}: '
                    '${_geoLatController.text}, ${_geoLngController.text}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                IconButton(
                  tooltip: l10n.expensesFormLocationClear,
                  icon: const Icon(Icons.close, size: 16),
                  onPressed: _submitting
                      ? null
                      : () => setState(() {
                          _geoLatController.clear();
                          _geoLngController.clear();
                        }),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickOnMap() async {
    final initialLat = double.tryParse(_geoLatController.text.trim());
    final initialLng = double.tryParse(_geoLngController.text.trim());
    final queryParams = <String, String>{};
    if (initialLat != null) queryParams['lat'] = '$initialLat';
    if (initialLng != null) queryParams['lng'] = '$initialLng';
    final uri = Uri(
      path: Routes.expensesTransactionMapPicker_,
      queryParameters: queryParams.isEmpty ? null : queryParams,
    );
    final picked = await context.push<MapLatLng>(uri.toString());
    if (picked == null || !mounted) return;
    setState(() {
      _geoLatController.text = picked.lat.toStringAsFixed(6);
      _geoLngController.text = picked.lng.toStringAsFixed(6);
    });
  }

  Future<void> _useGps() async {
    final l10n = AppLocalizations.of(context)!;
    final svc = ref.read(locationServiceProvider);
    final status = await svc.ensurePermission();
    if (!mounted) return;
    switch (status) {
      case LocationPermissionStatus.serviceOff:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.expensesFormLocationGpsServiceOff)),
        );
        return;
      case LocationPermissionStatus.denied:
      case LocationPermissionStatus.deniedForever:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.expensesFormLocationPermissionDenied),
            action: SnackBarAction(
              label: l10n.expensesFormLocationPermissionOpenSettings,
              onPressed: () => geo.Geolocator.openLocationSettings(),
            ),
          ),
        );
        return;
      case LocationPermissionStatus.granted:
        break;
    }
    try {
      final pos = await svc.getCurrentPosition();
      if (!mounted || pos == null) return;
      setState(() {
        _geoLatController.text = pos.lat.toStringAsFixed(6);
        _geoLngController.text = pos.lng.toStringAsFixed(6);
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesFormLocationGpsError)),
      );
    }
  }

  // ── Section: Comment + template autocomplete ──────────────────────────────

  Widget _commentSection(
    AppLocalizations l10n,
    TemplatesMatchState? matchState,
  ) {
    final suggestions =
        matchState?.matches
            .where((m) => m.id != _templateSelectValue)
            .toList() ??
        const [];
    final showSuggestions =
        suggestions.isNotEmpty && _commentController.text.trim().length >= 2;
    return HoomiOneUiFormSection(
      title: l10n.expensesTransactionNotesLabel,
      description: '',
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _commentController,
                maxLines: 3,
                maxLength: _kCommentMaxLength,
                enabled: !_submitting,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  l10n.expensesFormCommentCounter(
                    _commentController.text.characters.length,
                  ),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
          if (showSuggestions)
            Positioned(
              left: 0,
              right: 0,
              bottom: 56,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 192),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: suggestions.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final t = suggestions[i];
                      return ListTile(
                        dense: true,
                        title: Text(t.name, overflow: TextOverflow.ellipsis),
                        subtitle: Text(
                          (double.tryParse(t.amount) ?? 0).toStringAsFixed(2),
                        ),
                        onTap: () => _applyTemplate(t),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ── Section: Split ─────────────────────────────────────────────────────────

  Widget _splitSection(AppLocalizations l10n, List<CategoryOut> categories) {
    final parentAmount = _parseAmount(_amountController.text) ?? 0;
    final sum = _splitLines.fold<double>(
      0,
      (acc, l) => acc + (_parseAmount(l.amount) ?? 0),
    );
    final remaining = parentAmount - sum;
    final valid =
        (remaining).abs() < 0.001 || !_splitEnabled || _splitLines.isEmpty;
    return HoomiOneUiFormSection(
      title: l10n.expensesFormSplitToggle,
      description: '',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            value: _splitEnabled,
            onChanged: _submitting
                ? null
                : (v) => setState(() {
                    _splitEnabled = v;
                    if (v && _splitLines.isEmpty) {
                      _splitLines = [_SplitLine()];
                    }
                  }),
            title: Text(l10n.expensesFormSplitToggle),
          ),
          if (_splitEnabled) ...[
            const SizedBox(height: HoomiSpacing.sm),
            for (int i = 0; i < _splitLines.length; i++)
              _splitLineRow(l10n, categories, i),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: _submitting
                    ? null
                    : () => setState(
                        () => _splitLines = [..._splitLines, _SplitLine()],
                      ),
                icon: const Icon(Icons.add, size: 16),
                label: Text(l10n.expensesFormSplitAddLine),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${l10n.expensesFormSplitRemaining}: ${remaining.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (!valid)
                  Text(
                    l10n.expensesFormSplitInvalidSum,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).extension<HoomiColors>()!.danger,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _splitLineRow(
    AppLocalizations l10n,
    List<CategoryOut> categories,
    int i,
  ) {
    final line = _splitLines[i];
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: DropdownButtonFormField<String>(
              initialValue: line.categoryId ?? _kNoCategory,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                isDense: true,
              ),
              items: [
                DropdownMenuItem(
                  value: _kNoCategory,
                  child: Text(l10n.expensesFormCategoryNone),
                ),
                for (final c in categories)
                  DropdownMenuItem(value: c.id, child: Text(c.name)),
              ],
              onChanged: _submitting
                  ? null
                  : (v) => setState(() {
                      _splitLines = List.of(_splitLines);
                      _splitLines[i] = line.copyWith(
                        categoryId: v == _kNoCategory ? null : v,
                        clearCategory: v == _kNoCategory,
                      );
                    }),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            flex: 2,
            child: TextFormField(
              initialValue: line.amount,
              enabled: !_submitting,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(border: OutlineInputBorder()),
              onChanged: (v) => setState(() {
                _splitLines = List.of(_splitLines);
                _splitLines[i] = line.copyWith(amount: v);
              }),
            ),
          ),
          IconButton(
            tooltip: l10n.expensesFormSplitRemove,
            icon: const Icon(Icons.delete_outline, size: 18),
            onPressed: _submitting
                ? null
                : () => setState(() {
                    _splitLines = List.of(_splitLines)..removeAt(i);
                  }),
          ),
        ],
      ),
    );
  }

  // ── Section: Pictures ──────────────────────────────────────────────────────

  Widget _picturesSection(AppLocalizations l10n) {
    return HoomiOneUiFormSection(
      title: l10n.expensesTransactionAttachmentLabel,
      description: '',
      child: _isEdit
          ? TransactionPicturesGallery(transactionId: widget.transactionId!)
          : _queuedPicturesView(l10n),
    );
  }

  Widget _queuedPicturesView(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_queuedPictures.isNotEmpty)
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (int i = 0; i < _queuedPictures.length; i++)
                Chip(
                  label: Text(
                    _queuedPictures[i].name,
                    overflow: TextOverflow.ellipsis,
                  ),
                  deleteIcon: const Icon(Icons.close, size: 14),
                  onDeleted: () => setState(() => _queuedPictures.removeAt(i)),
                ),
            ],
          ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed:
                    _submitting || _queuedPictures.length >= _kMaxPictures
                    ? null
                    : () => _pickImageForQueue(ImageSource.gallery),
                icon: const Icon(Icons.photo_library_outlined, size: 16),
                label: Text(l10n.expensesTransactionAttachmentPickImage),
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: OutlinedButton.icon(
                onPressed:
                    _submitting || _queuedPictures.length >= _kMaxPictures
                    ? null
                    : () => _pickImageForQueue(ImageSource.camera),
                icon: const Icon(Icons.camera_alt_outlined, size: 16),
                label: Text(l10n.expensesTransactionAttachmentPickCamera),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── Submit bar ─────────────────────────────────────────────────────────────

  Widget _buildSubmitBar(AppLocalizations l10n) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _submitting ? null : () => context.pop(),
                    child: Text(l10n.commonCancel),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: FilledButton(
                    onPressed: _submitting
                        ? null
                        : () => _submit(andAddAnother: false),
                    child: _submitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            _isEdit
                                ? l10n.expensesTransactionSaveChanges
                                : l10n.expensesTransactionSave,
                          ),
                  ),
                ),
              ],
            ),
            if (!_isEdit) ...[
              const SizedBox(height: HoomiSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: _submitting
                      ? null
                      : () => _submit(andAddAnother: true),
                  icon: const Icon(Icons.add_circle_outline, size: 16),
                  label: Text(l10n.expensesFormSaveAndAddAnother),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─── Category Group helper ──────────────────────────────────────────────────

class _CategoryGroup {
  const _CategoryGroup({required this.parent, required this.children});
  final CategoryOut? parent;
  final List<CategoryOut> children;
}

// ─── Tag picker bottom sheet ────────────────────────────────────────────────

class _TagPickerSheet extends ConsumerStatefulWidget {
  const _TagPickerSheet({required this.initial});

  final Set<String> initial;

  @override
  ConsumerState<_TagPickerSheet> createState() => _TagPickerSheetState();
}

class _TagPickerSheetState extends ConsumerState<_TagPickerSheet> {
  late Set<String> _selected;
  String _filter = '';
  final Map<String, TextEditingController> _draftControllers = {};
  final Set<String> _creatingGroups = {};

  String _draftKeyFor(String? groupId) => 'g:${groupId ?? _kOrphanGroupId}';

  TextEditingController _controllerFor(String key) =>
      _draftControllers.putIfAbsent(key, () => TextEditingController());

  @override
  void dispose() {
    for (final c in _draftControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _createTag({String? groupId}) async {
    final key = _draftKeyFor(groupId);
    final creatingKey = groupId ?? _kOrphanGroupId;
    final name = _controllerFor(key).text.trim();
    if (name.isEmpty) return;
    try {
      final created = await ref
          .read(tagsListControllerProvider(groupId).notifier)
          .create(name: name, color: '#9E9E9E');
      if (!mounted) return;
      setState(() {
        _creatingGroups.remove(creatingKey);
        _selected.add(created.id);
      });
      _controllerFor(key).clear();
      ref.invalidate(tagGroupsListControllerProvider);
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesFormTagsCreateError)));
    }
  }

  @override
  void initState() {
    super.initState();
    _selected = widget.initial.toSet();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(tagGroupsListControllerProvider);
    final tags = state.tags;
    final groups = state.groups;
    final filterLower = _filter.trim().toLowerCase();
    final visibleOrphan = tags
        .where((t) => t.tagGroupId == null)
        .where(
          (t) =>
              filterLower.isEmpty || t.name.toLowerCase().contains(filterLower),
        )
        .toList(growable: false);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.expensesFormTagsAddAction,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              autofocus: true,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.actionSearch,
                border: const OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _filter = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final g in groups)
                    if (tags
                        .where((t) => t.tagGroupId == g.id)
                        .any(
                          (t) =>
                              filterLower.isEmpty ||
                              t.name.toLowerCase().contains(filterLower),
                        ))
                      _groupSection(context, g, colors, filterLower, tags),
                  const SizedBox(height: HoomiSpacing.sm),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                    ),
                    child: Text(
                      l10n.expensesTagsTitle,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                  for (final t in visibleOrphan)
                    CheckboxListTile(
                      dense: true,
                      value: _selected.contains(t.id),
                      onChanged: (v) => setState(() {
                        if (v ?? false) {
                          _selected.add(t.id);
                        } else {
                          _selected.remove(t.id);
                        }
                      }),
                      title: Text(t.name),
                    ),
                  if (_creatingGroups.contains(_kOrphanGroupId))
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              autofocus: true,
                              controller: _controllerFor(_draftKeyFor(null)),
                              decoration: InputDecoration(
                                hintText: l10n.expensesFormTagsNewTagHint,
                                border: const OutlineInputBorder(),
                                isDense: true,
                              ),
                              onSubmitted: (_) => _createTag(groupId: null),
                            ),
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                          TextButton(
                            onPressed: () => _createTag(groupId: null),
                            child: Text(l10n.apply),
                          ),
                        ],
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => setState(
                            () => _creatingGroups.add(_kOrphanGroupId),
                          ),
                          icon: const Icon(Icons.add, size: 16),
                          label: Text(l10n.expensesFormTagsAddNew),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context, _selected),
                child: Text(l10n.apply),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _groupSection(
    BuildContext context,
    TagGroupOut group,
    HoomiColors colors,
    String filterLower,
    List<TagOut> allTags,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final tags = allTags
        .where((t) => t.tagGroupId == group.id)
        .where(
          (t) =>
              filterLower.isEmpty || t.name.toLowerCase().contains(filterLower),
        )
        .toList(growable: false);
    if (tags.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: HoomiSpacing.sm),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
          child: Text(
            group.name,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: colors.inkMuted),
          ),
        ),
        for (final t in tags)
          CheckboxListTile(
            dense: true,
            value: _selected.contains(t.id),
            onChanged: (v) => setState(() {
              if (v ?? false) {
                _selected.add(t.id);
              } else {
                _selected.remove(t.id);
              }
            }),
            title: Text(t.name),
          ),
        if (_creatingGroups.contains(group.id))
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    autofocus: true,
                    controller: _controllerFor(_draftKeyFor(group.id)),
                    decoration: InputDecoration(
                      hintText: l10n.expensesFormTagsNewTagHint,
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                    onSubmitted: (v) => _createTag(groupId: group.id),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                TextButton(
                  onPressed: () => _createTag(groupId: group.id),
                  child: Text(l10n.apply),
                ),
              ],
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => setState(() => _creatingGroups.add(group.id)),
                icon: const Icon(Icons.add, size: 16),
                label: Text(l10n.expensesFormTagsAddNew),
              ),
            ),
          ),
      ],
    );
  }
}

// ─── Calculator modal (preserved) ───────────────────────────────────────────

class _CalculatorModal extends StatefulWidget {
  const _CalculatorModal({required this.initialValue, required this.onConfirm});

  final double initialValue;
  final void Function(double) onConfirm;

  @override
  State<_CalculatorModal> createState() => _CalculatorModalState();
}

class _CalculatorModalState extends State<_CalculatorModal> {
  late String _expression;

  static const _operators = {'+', '−', '×', '÷'};

  @override
  void initState() {
    super.initState();
    _expression = widget.initialValue > 0
        ? widget.initialValue.toStringAsFixed(2)
        : '';
  }

  void _onButton(String label) {
    setState(() {
      switch (label) {
        case 'C':
          _expression = '';
          break;
        case '⌫':
          if (_expression.isNotEmpty) {
            _expression = _expression.substring(0, _expression.length - 1);
          }
          break;
        case '=':
          _expression = _evaluate().toStringAsFixed(2);
          break;
        default:
          _expression += label;
      }
    });
  }

  double _evaluate() {
    if (_expression.isEmpty) return 0;
    final expr = _expression
        .replaceAll('−', '-')
        .replaceAll('×', '*')
        .replaceAll('÷', '/');

    final parts = <String>[];
    final ops = <String>[];
    final buf = StringBuffer();

    for (int i = 0; i < expr.length; i++) {
      final ch = expr[i];
      if (ch == '+' || ch == '-' || ch == '*' || ch == '/') {
        if (ch == '-' && buf.isEmpty) {
          buf.write(ch);
        } else {
          parts.add(buf.toString());
          buf.clear();
          ops.add(ch);
        }
      } else {
        buf.write(ch);
      }
    }
    parts.add(buf.toString());

    if (parts.isEmpty) return 0;
    double result = double.tryParse(parts.first) ?? 0;

    for (int i = 0; i < ops.length; i++) {
      final operand = double.tryParse(parts[i + 1]) ?? 0;
      switch (ops[i]) {
        case '+':
          result += operand;
          break;
        case '-':
          result -= operand;
          break;
        case '*':
          result *= operand;
          break;
        case '/':
          if (operand != 0) result /= operand;
          break;
      }
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final display = _expression.isEmpty ? '0' : _expression;

    const buttons = [
      '7',
      '8',
      '9',
      '÷',
      '4',
      '5',
      '6',
      '×',
      '1',
      '2',
      '3',
      '−',
      'C',
      '.',
      '0',
      '+',
      '⌫',
      '=',
      '',
      '',
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.lg,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.lg,
              ),
              decoration: BoxDecoration(
                color: colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Text(
                display,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: HoomiSpacing.xs,
              crossAxisSpacing: HoomiSpacing.xs,
              childAspectRatio: 1.5,
              children: buttons.map((label) {
                if (label.isEmpty) return const SizedBox.shrink();
                final isOperator = _operators.contains(label);
                final isAction = label == 'C' || label == '⌫' || label == '=';
                return TextButton(
                  onPressed: () => _onButton(label),
                  style: TextButton.styleFrom(
                    backgroundColor: isOperator
                        ? colors.accent.withValues(alpha: 0.15)
                        : isAction
                        ? colors.surfaceAlt
                        : null,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusXs,
                      ),
                    ),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: isOperator ? colors.accent : colors.ink,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: HoomiSpacing.md),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => widget.onConfirm(_evaluate()),
                child: Text(l10n.expensesCalculatorConfirm),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

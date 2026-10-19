import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart' as geo;
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/expenses_repository.dart';
import '../data/location_service.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../data/templates_list_controller.dart';
import '../data/templates_match_controller.dart';
import '../data/transaction_form_controller.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';
import '../models/expenses_money.dart';
import 'expenses_transaction_pictures.dart';
import 'expenses_transactions_map_view.dart';

const _kNoCategory = '__none__';
const _kNoTemplate = '__none__';
const _kMaxPictures = 10;
// Backend `TransactionCreateV2.Comment` is validated with `max=255`.
const _kCommentMaxLength = 255;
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
  _SplitLine({this.categoryId, this.amount = '', int? id})
    : id = id ?? _nextId++;

  static int _nextId = 0;

  /// Stable identity so removing a line keeps each row's text field state.
  final int id;
  final String? categoryId;
  final String amount;

  _SplitLine copyWith({
    String? categoryId,
    String? amount,
    bool clearCategory = false,
  }) {
    return _SplitLine(
      id: id,
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      amount: amount ?? this.amount,
    );
  }
}

/// S3 — Transaction create / edit form (V2 — port of Vue `TransactionFormV2`).
class ExpensesTransactionFormScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionFormScreen({
    super.key,
    this.accountId,
    this.transactionId,
    this.initialAmount,
    this.initialComment,
    this.initialDate,
    // this.showAppBar = false,
  });

  final String? accountId;
  final String? transactionId;

  /// Prefill values for cross-module "log as expense" entry points (Wave 4:
  /// shopping completion, subscription renewals, utility payments). Ignored
  /// when editing an existing transaction ([transactionId] set).
  final double? initialAmount;
  final String? initialComment;
  final DateTime? initialDate;
  // Optional app bar integration placeholder:
  // final bool showAppBar;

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
  final _amountFocus = FocusNode();
  Timer? _matchDebounce;
  String _matchKeyword = '';

  TransactionType _type = TransactionType.expense;
  String? _accountId;
  String? _destAccountId;
  String? _categoryId;
  DateTime? _date;
  List<String> _tagIds = const [];

  bool _splitEnabled = false;
  bool _hideAmount = false;
  List<_SplitLine> _splitLines = const [];

  bool _submitting = false;
  bool _scanning = false;

  /// Edit mode: true until the transaction has been fetched and applied.
  bool _prefilling = false;
  bool _prefillFailed = false;

  /// Edit mode: tag ids on the server, to detect removals on save.
  List<String> _originalTagIds = const [];

  /// Edit mode: accounts of the transaction before editing (list refresh).
  String? _originalAccountId;
  String? _originalDestAccountId;
  ProviderSubscription<AccountListState>? _accountsSub;
  String _templateSelectValue = _kNoTemplate;
  final List<XFile> _queuedPictures = [];

  String? _amountError;
  String? _accountError;
  String? _destAccountError;
  String? _destAmountError;
  String? _dateError;

  bool get _isEdit => widget.transactionId != null;

  // ── Type-derived visibility ────────────────────────────────────────────────

  bool get _showCategory =>
      _type == TransactionType.income || _type == TransactionType.expense;
  bool get _showDestAccount => _type == TransactionType.transfer;
  bool get _showTags => _showCategory;
  // Splits can only be created; the update endpoint does not accept them.
  bool get _showSplit => _showCategory && !_isEdit;

  /// Modify-balance sends the *target* balance, which may be 0 or negative.
  bool get _isModifyBalance => _type == TransactionType.modifyBalance;

  // ── Account / category helpers ──────────────────────────────────────────────

  /// Wallets a transaction can be booked on: leaf accounts that are active,
  /// plus (when editing) the wallets the transaction already uses.
  List<AccountOut> _leafAccounts(List<AccountOut> all) {
    final parentIds = <String>{};
    for (final a in all) {
      final pid = a.parentAccountId;
      if (pid != null && pid.isNotEmpty) parentIds.add(pid);
    }
    return all
        .where(
          (a) =>
              !parentIds.contains(a.id) &&
              (a.status == AccountStatus.active ||
                  a.id == _originalAccountId ||
                  a.id == _originalDestAccountId),
        )
        .toList(growable: false);
  }

  String get _decimalSeparator => expensesDecimalSeparator(context);

  double? _parseAmount(String value) =>
      parseExpensesAmount(value, decimalSeparator: _decimalSeparator);

  /// Formats a major-unit amount for an input field using the locale's
  /// decimal separator (`12,50` in German) without grouping.
  String _formatAmountInput(double value) {
    final text = value.toStringAsFixed(2);
    final sep = _decimalSeparator;
    return sep == '.' ? text : text.replaceAll('.', sep);
  }

  List<AccountOut> _destAccounts(List<AccountOut> leafs) =>
      leafs.where((a) => a.id != _accountId).toList(growable: false);

  List<CategoryOut> _filteredCategories(List<CategoryOut> all) =>
      filterCategoriesForType(all, _type);

  // ── Lifecycle ───────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _accountId = (widget.accountId?.isEmpty ?? true) ? null : widget.accountId;
    _date = widget.initialDate ?? DateTime.now();
    if (!_isEdit && widget.initialComment != null) {
      _commentController.text = widget.initialComment!;
    }
    _commentController.addListener(_onCommentChanged);
    if (_isEdit) {
      _prefilling = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (widget.initialAmount != null) {
          _amountController.text = _formatAmountInput(widget.initialAmount!);
        }
        _seedDefaults();
        // Wallets may still be loading on a cold start: seed once they land.
        _accountsSub = ref.listenManual<AccountListState>(
          accountListControllerProvider,
          (_, next) {
            if (_accountId == null && next.accounts.isNotEmpty) {
              _seedDefaults();
            }
          },
        );
      });
    }
  }

  @override
  void dispose() {
    _accountsSub?.close();
    _matchDebounce?.cancel();
    _amountFocus.dispose();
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
    if (!mounted) return;
    final accounts = ref.read(accountListControllerProvider).accounts;
    final leafs = _leafAccounts(accounts);
    if (_accountId != null && !leafs.any((a) => a.id == _accountId)) {
      // Deep link / stale wallet id that is not bookable: fall back.
      if (leafs.isNotEmpty) _accountId = null;
    }
    if (leafs.isNotEmpty && _accountId == null) {
      _accountId = leafs.first.id;
    }
    _seedDestAccount(leafs);
    setState(() {});
  }

  /// Transfers: pre-select the destination when only one wallet is left.
  void _seedDestAccount(List<AccountOut> leafs) {
    if (_type != TransactionType.transfer || _destAccountId != null) return;
    final dests = _destAccounts(leafs);
    if (dests.length == 1) _destAccountId = dests.first.id;
  }

  Future<void> _prefill() async {
    if (!mounted) return;
    setState(() {
      _prefilling = true;
      _prefillFailed = false;
    });
    final repo = ref.read(expensesRepositoryProvider);
    final TransactionOut tx;
    try {
      // Always fetch fresh: the cached detail may predate an earlier edit.
      tx = await repo.fetchTransaction(widget.transactionId!);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _prefilling = false;
        _prefillFailed = true;
      });
      return;
    }
    if (!mounted) return;
    setState(() {
      _amountController.text = _formatAmountInput(tx.displayAmount);
      if (tx.destAmount != '0') {
        _destAmountController.text = _formatAmountInput(tx.displayDestAmount);
      }
      _type = tx.type;
      _accountId = tx.accountId;
      _destAccountId = tx.destAccountId;
      _originalAccountId = tx.accountId;
      _originalDestAccountId = tx.destAccountId;
      _categoryId = tx.categoryId;
      _commentController.text = tx.comment;
      _hideAmount = tx.hideAmount;
      _locationNameController.text = tx.locationName ?? '';
      _geoLatController.text = tx.geoLatitude?.toStringAsFixed(6) ?? '';
      _geoLngController.text = tx.geoLongitude?.toStringAsFixed(6) ?? '';
      _date = tx.date ?? DateTime.now();
      _tagIds = tx.tags.map((t) => t.id).toList(growable: false);
      _originalTagIds = _tagIds;
      _prefilling = false;
    });
    try {
      final tags = await repo.getTransactionTags(widget.transactionId!);
      if (!mounted) return;
      setState(() {
        _tagIds = tags.map((t) => t.id).toList(growable: false);
        _originalTagIds = _tagIds;
      });
    } catch (_) {
      // Keep the tags embedded in the transaction payload.
    }
  }

  void _applyTemplate(TemplateOut t) {
    _matchDebounce?.cancel();
    setState(() {
      _type = t.transactionType;
      if (t.accountId != null && t.accountId!.isNotEmpty) {
        _accountId = t.accountId;
      }
      _categoryId = _showCategory && (t.categoryId?.isNotEmpty ?? false)
          ? t.categoryId
          : null;
      // Template amounts are Int64String cents, like transactions.
      _amountController.text = _formatAmountInput(
        expensesMinorToMajor(t.amount),
      );
      _destAccountId =
          _showDestAccount && (t.relatedAccountId?.isNotEmpty ?? false)
          ? t.relatedAccountId
          : null;
      if (t.relatedAccountAmount != '0') {
        _destAmountController.text = _formatAmountInput(
          expensesMinorToMajor(t.relatedAccountAmount),
        );
      }
      if (_showTags && t.tagIds.isNotEmpty) {
        _tagIds = List<String>.from(t.tagIds);
      }
      if (!_showSplit) {
        _splitEnabled = false;
        _splitLines = const [];
      }
      _commentController.text = t.comment;
      _templateSelectValue = t.id;
      // Hide the suggestion list once a template has been applied.
      _matchKeyword = '';
    });
    // Setting the comment above re-armed the suggestion debounce.
    _matchDebounce?.cancel();
    _clearFieldErrors();
  }

  /// Debounces template suggestions: only the settled keyword is watched,
  /// so typing does not fire one match request per keystroke.
  void _onCommentChanged() {
    final text = _commentController.text.trim();
    _matchDebounce?.cancel();
    if (text.length < 2) {
      if (_matchKeyword.isNotEmpty && mounted) {
        setState(() => _matchKeyword = '');
      }
      return;
    }
    if (text == _matchKeyword) return;
    _matchDebounce = Timer(_kMatchDebounce, () {
      if (!mounted || _commentController.text.trim() != text) return;
      setState(() => _matchKeyword = text);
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

  bool _validate(AppLocalizations l10n, List<AccountOut> leafs) {
    String? amountErr;
    String? accountErr;
    String? destAccountErr;
    String? destAmountErr;
    String? dateErr;

    final amountNum = _parseAmount(_amountController.text);
    if (amountNum == null) {
      amountErr = _amountController.text.trim().isEmpty
          ? l10n.expensesTransactionAmountRequired
          : l10n.expensesTransactionAmountInvalid;
    } else if (amountNum <= 0 && !_isModifyBalance) {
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

  static String _toMinorUnits(double major) => expensesMajorToMinor(major);

  void _openCalculator() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (sheetContext) => _CalculatorModal(
        initialValue: _parseAmount(_amountController.text) ?? 0,
        onConfirm: (result) {
          _amountController.text = _formatAmountInput(result);
          _clearFieldErrors();
          Navigator.pop(sheetContext);
        },
      ),
    );
  }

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
        // Receipt amounts are Int64String cents.
        final amount = expensesMinorToMajor(result.amount);
        if (amount > 0) {
          _amountController.text = _formatAmountInput(amount);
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

  Future<void> _submit({required bool andAddAnother}) async {
    // Re-entrancy guard: two taps in the same frame must not create twice.
    if (_submitting || _prefilling) return;
    final l10n = AppLocalizations.of(context)!;
    final accounts = ref.read(accountListControllerProvider).accounts;
    final leafs = _leafAccounts(accounts);
    if (!_validate(l10n, leafs)) return;
    FocusScope.of(context).unfocus();

    setState(() => _submitting = true);

    final amount = _toMinorUnits(_parseAmount(_amountController.text)!);
    final destAmount = _showDestAccount && _isCrossCurrency(leafs)
        ? _toMinorUnits(_parseAmount(_destAmountController.text) ?? 0)
        : '0';
    final dateMs = _date!.millisecondsSinceEpoch.toString();
    // Offset at the transaction's own date (DST may differ from today).
    final tz = _date!.timeZoneOffset.inMinutes;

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
      hideAmount: _hideAmount,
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

    final TransactionOut tx;
    try {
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
            hideAmount: sharedBody.hideAmount,
            geoLatitude: sharedBody.geoLatitude,
            geoLongitude: sharedBody.geoLongitude,
            locationName: sharedBody.locationName,
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionSaveError)),
      );
      return;
    }

    // The transaction exists from here on: follow-up failures are reported
    // but must not leave the form re-submittable (that would duplicate it).
    var tagsFailed = false;
    final tagsChanged = _isEdit
        ? !_sameIds(_tagIds, _originalTagIds)
        : _tagIds.isNotEmpty;
    if (_showTags && tagsChanged) {
      try {
        await repo.assignTransactionTags(
          tx.id,
          AssignTagsRequest(tagIds: _tagIds),
        );
      } catch (_) {
        tagsFailed = true;
      }
    }

    var failed = 0;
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
    refreshTransactionViews(
      ref,
      accountIds: {
        tx.accountId,
        tx.destAccountId,
        _originalAccountId,
        _originalDestAccountId,
      },
      transactionId: _isEdit ? tx.id : null,
    );

    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          tagsFailed
              ? l10n.expensesTransactionTagsSaveError
              : failed > 0
              ? l10n.expensesFormPicturesQueueUploadError(failed)
              : _isEdit
              ? l10n.expensesTransactionUpdatedSuccess
              : l10n.expensesTransactionSavedSuccess,
        ),
      ),
    );

    if (andAddAnother) {
      _resetForNextEntry();
    } else {
      context.pop(true);
    }
  }

  static bool _sameIds(List<String> a, List<String> b) =>
      a.length == b.length && a.toSet().containsAll(b);

  /// Keeps wallet, type and date (the usual batch-entry context) and clears
  /// everything that is specific to the previous entry.
  void _resetForNextEntry() {
    _matchDebounce?.cancel();
    _amountController.clear();
    _destAmountController.clear();
    _commentController.clear();
    _locationNameController.clear();
    _geoLatController.clear();
    _geoLngController.clear();
    _categoryId = null;
    _tagIds = const [];
    _splitEnabled = false;
    _splitLines = const [];
    _templateSelectValue = _kNoTemplate;
    _matchKeyword = '';
    _queuedPictures.clear();
    _clearFieldErrors();
    setState(() {
      _submitting = false;
    });
    _amountFocus.requestFocus();
  }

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
    final matchState = !_isEdit && _matchKeyword.length >= 2
        ? ref.watch(templatesMatchControllerProvider(_matchKeyword))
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

    if (_isEdit && (_prefilling || _prefillFailed)) {
      return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: SafeArea(
          child: _prefillFailed
              ? ErrorView(
                  message: l10n.expensesTransactionLoadError,
                  onRetry: _prefill,
                  retryLabel: l10n.commonRetry,
                )
              : const LoadingView(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      // Optional app bar placeholder:
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _submitting,
        submitLabel: _isEdit
            ? l10n.expensesTransactionSaveChanges
            : l10n.expensesTransactionSave,
        cancelLabel: l10n.commonCancel,
        onCancel: _submitting ? null : () => context.pop(),
        onSubmit: _submitting ? null : () => _submit(andAddAnother: false),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.formMaxContentWidth,
            child: Padding(
              padding:
                  const EdgeInsetsDirectional.symmetric(
                    horizontal: HoomiOneUi.minimumSideMargin,
                  ).copyWith(
                    top: HoomiOneUi.sectionSpacing,
                    bottom: HoomiOneUi.largeSectionSpacing,
                  ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // When optional app bar support is enabled, hide this page header so the
                  // title and navigation action remain single-source.
                  HoomiOneUiViewingHeader(title: screenTitle, subtitle: ''),

                  // Template selector (create only)
                  if (!_isEdit) _templateSection(l10n, templatesState),

                  // Type toggle + Amount + Calculator + Scan
                  _amountSection(l10n, colors),

                  // Account + Category + Dest
                  _detailsSection(
                    l10n,
                    leafAccounts,
                    destAccounts,
                    filteredCategories,
                    sourceAccount,
                    destAccount,
                  ),

                  // Date / Time
                  _dateTimeSection(l10n),

                  // Tags (income/expense only)
                  if (_showTags) _tagsSection(l10n, tagGroupsState),

                  // Location
                  _locationSection(l10n),

                  // Comment + template autocomplete
                  _commentSection(l10n, matchState),

                  // Split (income/expense only)
                  if (_showSplit) _splitSection(l10n, filteredCategories),

                  // Pictures
                  _picturesSection(l10n),

                  if (!_isEdit) ...[
                    const SizedBox(height: HoomiSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton.icon(
                        onPressed: _submitting
                            ? null
                            : () => _submit(andAddAnother: true),
                        icon: const Icon(Icons.add_circle_outline, size: 18),
                        label: Text(l10n.expensesFormSaveAndAddAnother),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Optional app bar builder placeholder.
  /// Un-comment when optional app bar support is enabled across the shell.
  /*
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      title: Text(_isEdit ? l10n.expensesTransactionEditTitle : l10n.expensesTransactionAddTitle),
    );
  }
  */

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
                    focusNode: _amountFocus,
                    // Fast entry: open the keypad right away for new entries.
                    autofocus: !_isEdit && widget.initialAmount == null,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                      signed: _isModifyBalance,
                    ),
                    textInputAction: TextInputAction.done,
                    textAlign: TextAlign.center,
                    style: HoomiOneUi.expandedTitle(
                      context,
                    )?.copyWith(color: colors.ink, fontWeight: FontWeight.w600),
                    enabled: !_submitting,
                    onChanged: (_) => _clearFieldErrors(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      filled: false,
                      errorText: _amountError,
                      errorMaxLines: 2,
                      hintText: _formatAmountInput(0),
                      helperText: _isModifyBalance
                          ? l10n.expensesFormModifyBalanceHint
                          : null,
                      helperMaxLines: 2,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.calculate_outlined, size: 28),
                  color: colors.accent,
                  tooltip: l10n.expensesFormCalculatorTooltip,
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
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            value: _hideAmount,
            onChanged: _submitting
                ? null
                : (v) => setState(() => _hideAmount = v),
            title: Text(
              l10n.expensesFormHideAmount,
              style: HoomiOneUi.mainList(context),
            ),
            subtitle: Text(l10n.expensesFormHideAmountHint),
          ),
        ],
      ),
    );
  }

  Widget _typeToggle(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: HoomiSpacing.sm,
          children: [
            Text(
              l10n.expensesTransactionTypeLabel,
              style: HoomiOneUi.title(context),
            ),
            if (_isEdit)
              Text(
                l10n.expensesTransactionTypeLockedHint,
                style: HoomiOneUi.subList(context)?.copyWith(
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
              : (s) {
                  setState(() {
                    _type = s.first;
                    if (!_showCategory) _categoryId = null;
                    if (!_showTags) _tagIds = const [];
                    if (!_showDestAccount) _destAccountId = null;
                    if (!_showSplit) {
                      _splitEnabled = false;
                      _splitLines = const [];
                    }
                    _seedDestAccount(
                      _leafAccounts(
                        ref.read(accountListControllerProvider).accounts,
                      ),
                    );
                    // A category picked for expense may not exist for income.
                    final cats = _filteredCategories(
                      ref.read(categoryListControllerProvider).categories,
                    );
                    if (_categoryId != null &&
                        !cats.any((c) => c.id == _categoryId)) {
                      _categoryId = null;
                    }
                  });
                  _clearFieldErrors();
                },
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
      title: l10n.expensesFormDetailsSection,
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
              ? l10n.expensesFormAccountNone
              : l10n.expensesTransactionWalletRequired,
          style: HoomiOneUi.subList(context),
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
                  if (_destAccountId == _accountId) _destAccountId = null;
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
      // A value missing from the items (categories still loading, or the
      // transaction's category is hidden / of another type) would throw.
      initialValue: categories.any((c) => c.id == _categoryId)
          ? _categoryId
          : _kNoCategory,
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
          // Parents stay selectable (a transaction may be booked on the
          // parent itself); children are indented beneath it.
          if (group.parent != null && group.children.isNotEmpty)
            DropdownMenuItem(
              value: group.parent!.id,
              child: Text(
                group.parent!.name,
                overflow: TextOverflow.ellipsis,
                style: HoomiOneUi.mainList(
                  context,
                )?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          for (final c in group.children)
            DropdownMenuItem(
              value: c.id,
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: group.children.isNotEmpty ? HoomiSpacing.md : 0,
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
      textInputAction: TextInputAction.done,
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
        title: Text(
          _formatSelectedDateTime(l10n),
          style: HoomiOneUi.mainList(context),
        ),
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
    // Dismissing the time picker keeps the previously chosen time.
    final keepTime = _date ?? now;
    setState(() {
      _date = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime?.hour ?? keepTime.hour,
        pickedTime?.minute ?? keepTime.minute,
      );
      _dateError = null;
    });
  }

  String _formatSelectedDateTime(AppLocalizations l10n) {
    final d = _date ?? DateTime.now();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final locale = Localizations.localeOf(context).toString();
    final datePart = DateFormat.yMMMd(locale).format(d);
    final timePart = DateFormat.Hm(locale).format(d);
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
              style: HoomiOneUi.subList(context),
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
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => _TagPickerSheet(initial: _tagIds.toSet()),
    );
    if (selected != null && mounted) {
      setState(() => _tagIds = selected.toList(growable: false));
    }
  }

  // ── Section: Location ──────────────────────────────────────────────────────

  Widget _locationSection(AppLocalizations l10n) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
                  icon: const Icon(Icons.map_outlined, size: 18),
                  label: Text(l10n.expensesFormLocationPickOnMap),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _submitting ? null : _useGps,
                  icon: const Icon(Icons.my_location, size: 18),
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
                  size: 18,
                  color: colors.accent,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    '${l10n.expensesFormLocationSet}: ${_geoLatController.text}, ${_geoLngController.text}',
                    style: HoomiOneUi.subList(context),
                  ),
                ),
                IconButton(
                  tooltip: l10n.expensesFormLocationClear,
                  icon: const Icon(Icons.close, size: 18),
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
          SnackBar(
            content: Text(l10n.expensesFormLocationGpsServiceOff),
            action: SnackBarAction(
              label: l10n.expensesFormLocationPermissionOpenSettings,
              onPressed: () => geo.Geolocator.openLocationSettings(),
            ),
          ),
        );
        return;
      case LocationPermissionStatus.denied:
      case LocationPermissionStatus.deniedForever:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.expensesFormLocationPermissionDenied),
            action: SnackBarAction(
              label: l10n.expensesFormLocationPermissionOpenSettings,
              // The permission lives in the app settings, not the
              // system location switch.
              onPressed: () => geo.Geolocator.openAppSettings(),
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
            .take(5)
            .toList() ??
        const <TemplateOut>[];
    final showSuggestions = suggestions.isNotEmpty && _matchKeyword.isNotEmpty;
    return HoomiOneUiFormSection(
      title: l10n.expensesTransactionNotesLabel,
      description: '',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _commentController,
            maxLines: 3,
            minLines: 1,
            maxLength: _kCommentMaxLength,
            enabled: !_submitting,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: l10n.expensesTransactionNotesHint,
              border: const OutlineInputBorder(),
            ),
          ),
          // Template suggestions render inline (not as an overlay) so they
          // are never clipped by the section and stay reachable by scroll.
          if (showSuggestions)
            Material(
              color: Theme.of(context).colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (final t in suggestions)
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.bolt_outlined, size: 20),
                      title: Text(t.name, overflow: TextOverflow.ellipsis),
                      subtitle: Text(
                        _formatAmountInput(expensesMinorToMajor(t.amount)),
                      ),
                      onTap: _submitting ? null : () => _applyTemplate(t),
                    ),
                ],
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
            title: Text(
              l10n.expensesFormSplitToggle,
              style: HoomiOneUi.mainList(context),
            ),
          ),
          if (_splitEnabled) ...[
            const SizedBox(height: HoomiSpacing.sm),
            for (int i = 0; i < _splitLines.length; i++)
              _splitLineRow(l10n, categories, i),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: _submitting
                    ? null
                    : () => setState(
                        () => _splitLines = [..._splitLines, _SplitLine()],
                      ),
                icon: const Icon(Icons.add, size: 18),
                label: Text(l10n.expensesFormSplitAddLine),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${l10n.expensesFormSplitRemaining}: ${_formatAmountInput(remaining)}',
                  style: HoomiOneUi.subList(context),
                ),
                if (!valid)
                  Text(
                    l10n.expensesFormSplitInvalidSum,
                    style: HoomiOneUi.subList(context)?.copyWith(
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
      key: ValueKey('split-line-${line.id}'),
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: DropdownButtonFormField<String>(
              initialValue: categories.any((c) => c.id == line.categoryId)
                  ? line.categoryId
                  : _kNoCategory,
              isExpanded: true,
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
                  DropdownMenuItem(
                    value: c.id,
                    child: Text(c.name, overflow: TextOverflow.ellipsis),
                  ),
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
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                isDense: true,
                hintText: _formatAmountInput(0),
              ),
              onChanged: (v) => setState(() {
                _splitLines = List.of(_splitLines);
                _splitLines[i] = line.copyWith(amount: v);
              }),
            ),
          ),
          IconButton(
            tooltip: l10n.expensesFormSplitRemove,
            icon: const Icon(Icons.delete_outline, size: 20),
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
                icon: const Icon(Icons.photo_library_outlined, size: 18),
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
                icon: const Icon(Icons.camera_alt_outlined, size: 18),
                label: Text(l10n.expensesTransactionAttachmentPickCamera),
              ),
            ),
          ],
        ),
      ],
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
        padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.expensesFormTagsAddAction,
              style: HoomiOneUi.title(context),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              autofocus: true,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.actionSearch,
                border: const OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _filter = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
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
                      style: HoomiOneUi.subheader(context),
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
                      title: Text(t.name, style: HoomiOneUi.body(context)),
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
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          onPressed: () => setState(
                            () => _creatingGroups.add(_kOrphanGroupId),
                          ),
                          icon: const Icon(Icons.add, size: 18),
                          label: Text(l10n.expensesFormTagsAddNew),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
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
            style: HoomiOneUi.subheader(
              context,
            )?.copyWith(color: colors.inkMuted),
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
            title: Text(t.name, style: HoomiOneUi.body(context)),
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
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => setState(() => _creatingGroups.add(group.id)),
                icon: const Icon(Icons.add, size: 18),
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
          HoomiOneUi.minimumSideMargin,
          HoomiSpacing.lg,
          HoomiOneUi.minimumSideMargin,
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
                borderRadius: BorderRadius.circular(
                  HoomiOneUi.mediumGridRadius,
                ),
              ),
              child: Text(
                display,
                textAlign: TextAlign.end,
                style: HoomiOneUi.expandedTitle(
                  context,
                )?.copyWith(fontWeight: FontWeight.w600, color: colors.ink),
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
                    style: HoomiOneUi.title(context)?.copyWith(
                      color: isOperator ? colors.accent : colors.ink,
                      fontWeight: FontWeight.w500,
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

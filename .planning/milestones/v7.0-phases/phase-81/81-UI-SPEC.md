---
phase: 81
name: Expenses Foundation
status: draft
date: 2026-06-20
tool: none
design_system: HoomiColors ThemeExtension + HoomiSpacing + HoomiDensity
consistency_baseline: Phase 79 UI-SPEC (approved)
---

# UI-SPEC: Phase 81 — Expenses Foundation

## 1. Screen Inventory

| ID | Screen / Widget | Route | Widget Type | Entry |
|----|----------------|-------|-------------|-------|
| S1 | ExpensesWalletListScreen | `/expenses/wallets` | ConsumerWidget | Expenses section nav |
| S2 | ExpensesWalletDetailScreen | `/expenses/wallets/:id` | ConsumerWidget | Card tap on S1 |
| S3 | ExpensesWalletFormScreen | `/expenses/wallets/create` and `/expenses/wallets/:id/edit` | ConsumerStatefulWidget | FAB on S1 (create) / edit action in S2 (edit) |
| S4 | ExpensesCategoryListScreen | `/expenses/categories` | ConsumerWidget | Expenses section nav |
| S5 | ExpensesCategoryFormScreen | `/expenses/categories/create` and `/expenses/categories/:id/edit` | ConsumerStatefulWidget | FAB on S4 (create) / row tap on S4 (edit) |

---

## 2. Design System

**No shadcn.** Flutter project — design system is `HoomiColors` ThemeExtension + `HoomiSpacing` static constants.

Mandatory access pattern on every screen (identical to all prior phases):

```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

Font family: Plus Jakarta Sans (via `google_fonts`). No custom font additions.

---

## 3. Spacing Scale

Inherited from Phase 78/79. No overrides for Phase 81.

| Token | Value | Phase 81 uses |
|-------|-------|---------------|
| `HoomiSpacing.xs` | 4dp | Icon-to-label gaps, color swatch grid gaps, badge padding, label-to-value gap in `_DetailRow` |
| `HoomiSpacing.sm` | 8dp | Between list items, between form fields in tight groups |
| `HoomiSpacing.md` | 16dp | Screen horizontal padding, form field vertical gap, card padding |
| `HoomiSpacing.lg` | 24dp | Section padding, bottom sheet padding, dialog content padding |
| `HoomiSpacing.xl` | 32dp | Above Save button in forms |
| `HoomiSpacing.xl2` | 48dp | Bottom of form scroll (FAB clearance) |
| `HoomiSpacing.xl3` | 64dp | Empty state top/bottom insets |
| `HoomiSpacing.radiusXs` | 4dp | Color swatch chips, icon picker cells |
| `HoomiSpacing.radiusMd` | 8dp | Wallet cards, category rows, badge chips |
| `HoomiSpacing.radiusLg` | 12dp | Bottom sheet corner, delete confirmation sheet |

**Category sub-item indentation:** 16dp left padding offset for child categories (in addition to horizontal screen padding). Implemented as `Padding(left: HoomiSpacing.md)` wrapping the child `ListTile`.

Touch targets: minimum 44dp height on all tappable rows. `ListTile` satisfies this by default.

---

## 4. Typography

Identical to Phase 78/79 — no new type styles.

| Role | Size | Weight | Color token | Use in Phase 81 |
|------|------|--------|-------------|-----------------|
| Screen title | 28sp | w600 | `colors.ink` | AppBar uses Material default |
| Section / card label | 16sp | w600 | `colors.ink` | Wallet name, category name, wallet detail section headers |
| Balance figure | 16sp | w600 | `colors.ink` | Wallet balance in card and balance card |
| Secondary / metadata | 14sp | w400 | `colors.inkMuted` | Currency code, archived badge text, category parent label |
| Form label | 14sp | w600 | `colors.inkSoft` | TextField `labelText` in all forms |
| Form input | 16sp | w400 | `colors.ink` | TextField input text |
| CTA button | 16sp | w600 | `colors.accentInk` | FilledButton text on all save buttons |
| Empty state title | 20sp | w600 | `colors.ink` | Empty state heading |
| Empty state body | 14sp | w400 | `colors.inkMuted` | Empty state subtitle |
| Tab label | 14sp | w600 | active: `colors.accent` / inactive: `colors.inkMuted` | Active / Archived tabs in S1 |

**2 weights: w400 and w600. 4 sizes: 14sp, 16sp, 20sp, 28sp.**

---

## 5. Color Contract

Inherited from Phase 78/79. No new semantic colors.

**60% dominant:** `colors.bg` — Scaffold background on all screens.

**30% secondary:** `colors.surface` — Wallet cards, category list item background. `colors.surfaceAlt` — tab bar background, archive badge background tint.

**10% accent — reserved for:**
- FAB background: `colors.accent` / FAB icon: `colors.accentInk`
- FilledButton (Save Wallet, Save Category): `colors.accent` bg, `colors.accentInk` text
- TabBar active indicator: `colors.accent`
- Selected color swatch border in color picker: `colors.accent` 2dp border
- Selected icon cell border in icon picker: `colors.accent` 2dp border

**Semantic colors:**
- `colors.danger` — Delete confirmation icon, destructive FilledButton background, archive warning icon
- `colors.danger.withValues(alpha: 0.12)` — Delete sheet icon background tint
- `colors.warning` — Archived wallet badge background tint (`colors.warning.withValues(alpha: 0.12)`), archive action icon color
- `colors.inkMuted` — Archived badge text, disabled state text
- `colors.success` — SnackBar success feedback tint (same pattern as prior phases)

**Category color dot:** Category-defined HEX color (`category.color`) rendered as a 24dp filled `CircleAvatar` or `Container` with `BorderRadius.circular(HoomiSpacing.radiusFull)`. Never overrides HoomiColors tokens — it is user-assigned content color.

---

## 6. Screen Layouts

### S1 — ExpensesWalletListScreen

**Widget type:** `ConsumerWidget`

**File:** `lib/features/expenses/ui/expenses_wallet_list_screen.dart`

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(
    title: Text(l10n.expensesWalletsTitle),
    bottom: TabBar(
      tabs: [Tab(l10n.expensesWalletsTabActive), Tab(l10n.expensesWalletsTabArchived)],
      labelColor: colors.accent,
      unselectedLabelColor: colors.inkMuted,
      indicatorColor: colors.accent,
    )
  )
  floatingActionButton: FAB (add wallet)
  body: TabBarView
    children: [_ActiveWalletList, _ArchivedWalletList]
```

Wrap Scaffold with `DefaultTabController(length: 2)`.

**FAB:**

```dart
FloatingActionButton(
  tooltip: l10n.expensesAddWalletTooltip,
  backgroundColor: colors.accent,
  foregroundColor: colors.accentInk,
  onPressed: () => context.push(AppRoutes.expensesWalletCreate),
  child: const Icon(Icons.add),
)
```

**Active wallet list — `_ActiveWalletList`:**

```
ref.watch(walletListControllerProvider).when(
  loading: () => LoadingView(),
  error: (e, _) => ErrorView(message: l10n.expensesWalletsLoadError, onRetry: ...),
  data: (state) =>
    if state.activeWallets.isEmpty → _WalletEmptyState
    else → ListView.separated(
      padding: EdgeInsets.only(top: HoomiSpacing.sm, bottom: HoomiSpacing.xl2),
      itemCount: state.activeWallets.length,
      separatorBuilder: (_, __) => Divider(color: colors.hairlineSoft),
      itemBuilder: (_, i) => _WalletCard(wallet: state.activeWallets[i]),
    )
)
```

**Archived wallet list — `_ArchivedWalletList`:**

Same structure as active, using `state.archivedWallets`. Empty state copy differs (see copywriting).

**Wallet card — `_WalletCard`:**

```
InkWell(
  onTap: () => context.push(AppRoutes.expensesWalletDetail(wallet.id)),
  child: Padding(
    EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm)
    Row(crossAxisAlignment: center)
      // Left: wallet icon + info
      Icon(Icons.account_balance_wallet_outlined, color: colors.inkSoft, size: 24)
      SizedBox(width: HoomiSpacing.md)
      Expanded
        Column(crossAxisAxisAlignment: start)
          Row [
            Text(wallet.name, 16sp w600 colors.ink)
            if wallet.isArchived:
              SizedBox(width: HoomiSpacing.xs)
              _ArchivedBadge()
          ]
          SizedBox(height: HoomiSpacing.xs)
          Text(wallet.currency, 14sp w400 colors.inkMuted)
      // Right: balance
      Column(crossAxisAxisAlignment: end)
        Text(wallet.balance.toStringAsFixed(2), 16sp w600 colors.ink)
        Icon(Icons.chevron_right, color: colors.inkMuted, size: 20)
  )
)
```

**Archived badge — `_ArchivedBadge`:**

```dart
Container(
  padding: EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
  decoration: BoxDecoration(
    color: colors.warning.withValues(alpha: 0.12),
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
  ),
  child: Text(
    l10n.expensesArchivedBadge,  // "Archived"
    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: colors.warning),
  ),
)
```

**Empty state — `_WalletEmptyState`:**

```
Center
  Padding(horizontal: HoomiSpacing.xl)
    Column(mainAxisSize: min)
      Icon(Icons.account_balance_wallet_outlined, size: 64, color: colors.inkMuted)
      SizedBox(height: HoomiSpacing.lg)
      Text(l10n.expensesWalletsEmpty, 20sp w600 colors.ink, textAlign: center)
      SizedBox(height: HoomiSpacing.sm)
      Text(l10n.expensesWalletsEmptyBody, 14sp w400 colors.inkMuted, textAlign: center)
      SizedBox(height: HoomiSpacing.xl)
      FilledButton(
        onPressed: () => context.push(AppRoutes.expensesWalletCreate),
        child: Text(l10n.expensesAddWalletCta),
      )
```

Archived tab empty state: same structure, different copy (`l10n.expensesWalletsArchivedEmpty` + `l10n.expensesWalletsArchivedEmptyBody`). No CTA button.

---

### S2 — ExpensesWalletDetailScreen

**Widget type:** `ConsumerWidget`

**File:** `lib/features/expenses/ui/expenses_wallet_detail_screen.dart`

**Constructor:** `ExpensesWalletDetailScreen({required String walletId})`

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(
    title: Text(wallet.name),  // dynamic from loaded wallet
    actions: [
      IconButton(
        icon: Icon(Icons.edit_outlined),
        tooltip: l10n.expensesEditWalletTooltip,
        onPressed: () => context.push(AppRoutes.expensesWalletEdit(walletId)),
      ),
      if wallet.isArchived:
        IconButton(
          icon: Icon(Icons.unarchive_outlined),
          tooltip: l10n.expensesUnarchiveWalletTooltip,
          onPressed: _confirmUnarchive,
        )
      else:
        IconButton(
          icon: Icon(Icons.archive_outlined, color: colors.warning),
          tooltip: l10n.expensesArchiveWalletTooltip,
          onPressed: _confirmArchive,
        ),
      IconButton(
        icon: Icon(Icons.delete_outline, color: colors.danger),
        tooltip: l10n.expensesDeleteWalletTooltip,
        onPressed: _confirmDelete,
      ),
    ]
  )
  body: SafeArea
    ref.watch(walletDetailControllerProvider(walletId)).when(
      loading: () => LoadingView(),
      error: (e, _) => ErrorView(message: l10n.expensesWalletLoadError, onRetry: ...),
      data: (wallet) => _WalletDetailBody(wallet: wallet),
    )
```

**Detail body — `_WalletDetailBody`:**

```
SingleChildScrollView
  Padding(horizontal: HoomiSpacing.md, top: HoomiSpacing.lg)
    Column(crossAxisAxisAlignment: start)
      // ── Balance card ──
      Container(
        width: double.infinity,
        padding: EdgeInsets.all(HoomiSpacing.lg),
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        ),
        child: Column(crossAxisAxisAlignment: start) [
          Text(l10n.expensesWalletBalanceLabel, 14sp w400 colors.inkMuted),
          SizedBox(height: HoomiSpacing.xs),
          Text(
            "${wallet.balance.toStringAsFixed(2)} ${wallet.currency}",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: colors.ink),
          ),
        ]
      )
      SizedBox(height: HoomiSpacing.lg)
      // ── Detail rows ──
      _DetailRow(icon: Icons.label_outline, label: l10n.expensesWalletNameLabel, value: wallet.name)
      Divider(color: colors.hairlineSoft)
      _DetailRow(icon: Icons.currency_exchange_outlined, label: l10n.expensesWalletCurrencyLabel, value: wallet.currency)
      if wallet.notes != null && wallet.notes!.isNotEmpty:
        Divider(color: colors.hairlineSoft)
        _DetailRow(icon: Icons.notes_outlined, label: l10n.expensesWalletNotesLabel, value: wallet.notes!)
      if wallet.isArchived:
        Divider(color: colors.hairlineSoft)
        _DetailRow(
          icon: Icons.archive_outlined,
          iconColor: colors.warning,
          label: l10n.expensesWalletStatusLabel,
          value: l10n.expensesArchivedBadge,
          valueColor: colors.warning,
        )
```

**Detail row — `_DetailRow`:**

```dart
Padding(
  padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
  child: Row(crossAxisAlignment: CrossAxisAlignment.start) [
    Icon(icon, color: iconColor ?? colors.inkSoft, size: 20),
    SizedBox(width: HoomiSpacing.md),
    Expanded(
      child: Column(crossAxisAxisAlignment: start) [
        Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: colors.inkMuted)),
        SizedBox(height: HoomiSpacing.xs),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: valueColor ?? colors.ink)),
      ]
    ),
  ]
)
```

**Archive confirmation sheet** (opened by archive action):

```
showModalBottomSheet(
  isScrollControlled: false,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusLg))),
  builder: (_) =>
    Padding(all: HoomiSpacing.lg)
      Column(mainAxisSize: min)
        Icon(Icons.archive_outlined, size: 48, color: colors.warning)
        SizedBox(HoomiSpacing.md)
        Text(l10n.expensesArchiveWalletTitle, 20sp w600 colors.ink, center)
        SizedBox(HoomiSpacing.sm)
        Text(l10n.expensesArchiveWalletBody, 14sp w400 colors.inkMuted, center)
        SizedBox(HoomiSpacing.xl)
        SizedBox(double.infinity width)
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: colors.warning),
            onPressed: _archive,
            child: Text(l10n.expensesArchiveWalletConfirm)
          )
        SizedBox(HoomiSpacing.sm)
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.expensesArchiveWalletCancel))
        SizedBox(HoomiSpacing.lg)
)
```

**Delete confirmation sheet** (opened by delete action):

Same pattern as archive sheet, using `colors.danger`, `l10n.expensesDeleteWalletTitle`, `l10n.expensesDeleteWalletBody`, `l10n.expensesDeleteWalletConfirm`. On confirm: delete wallet → pop detail screen → SnackBar on parent.

---

### S3 — ExpensesWalletFormScreen

**Widget type:** `ConsumerStatefulWidget`

**File:** `lib/features/expenses/ui/expenses_wallet_form_screen.dart`

**Constructor:** `ExpensesWalletFormScreen({String? walletId})`
- `walletId == null` → create mode; `walletId != null` → edit mode

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(
    title: _isEdit ? l10n.expensesEditWalletTitle : l10n.expensesAddWalletTitle
  )
  body: SafeArea
    SingleChildScrollView
      Padding(horizontal: HoomiSpacing.md, top: HoomiSpacing.lg)
        Column(crossAxisAxisAlignment: stretch)
          // ── Name ──
          TextFormField(
            controller: _nameController,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: l10n.expensesWalletNameLabel,
              hintText: l10n.expensesWalletNameHint,
              errorText: _nameError,
            ),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Currency ──
          TextFormField(
            controller: _currencyController,
            textCapitalization: TextCapitalization.characters,
            maxLength: 3,
            decoration: InputDecoration(
              labelText: l10n.expensesWalletCurrencyLabel,
              hintText: l10n.expensesWalletCurrencyHint,  // "USD, EUR, SYP …"
              counterText: '',  // hide character count
              errorText: _currencyError,
            ),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Notes (optional) ──
          TextFormField(
            controller: _notesController,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: l10n.expensesWalletNotesLabel,
              hintText: l10n.expensesWalletNotesHint,
              alignLabelWithHint: true,
            ),
          )
          SizedBox(height: HoomiSpacing.xl)
          // ── Save Button ──
          FilledButton(
            onPressed: _submitting ? null : _submit,
            child: _submitting
              ? SizedBox(width: 20, height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: colors.accentInk))
              : Text(_isEdit ? l10n.expensesWalletSaveChanges : l10n.expensesWalletSave)
          )
          SizedBox(height: HoomiSpacing.xl2)
```

**Validation rules:**

| Field | Rule | Error key |
|-------|------|-----------|
| name | Required, non-empty after trim | `expensesWalletNameRequired` |
| currency | Required, exactly 3 uppercase letters matching ISO 4217 pattern `[A-Z]{3}` | `expensesWalletCurrencyInvalid` |
| notes | Optional, no constraint | — |

Validation fires on submit. Fields show `errorText` on `InputDecoration`. All fields re-enabled on API error.

---

### S4 — ExpensesCategoryListScreen

**Widget type:** `ConsumerWidget`

**File:** `lib/features/expenses/ui/expenses_category_list_screen.dart`

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(title: Text(l10n.expensesCategoriesTitle))
  floatingActionButton: FAB (add category)
  body: SafeArea
    ref.watch(categoryListControllerProvider).when(
      loading: () => LoadingView(),
      error: (e, _) => ErrorView(message: l10n.expensesCategoriesLoadError, onRetry: ...),
      data: (state) =>
        if state.categories.isEmpty → _CategoryEmptyState
        else → _CategoryList(categories: state.categories)
    )
```

**FAB:**

```dart
FloatingActionButton(
  tooltip: l10n.expensesAddCategoryTooltip,
  backgroundColor: colors.accent,
  foregroundColor: colors.accentInk,
  onPressed: () => context.push(AppRoutes.expensesCategoryCreate),
  child: const Icon(Icons.add),
)
```

**Category list — `_CategoryList`:**

Renders a flat list. Parent categories first; each parent is followed immediately by its children (indented). Sort: alphabetical within each group.

```
ListView.separated(
  padding: EdgeInsets.only(top: HoomiSpacing.sm, bottom: HoomiSpacing.xl2),
  separatorBuilder: (_, __) => Divider(color: colors.hairlineSoft),
  itemBuilder: (_, i) {
    final item = _flattenedItems[i];  // pre-flattened list of (category, isChild)
    return _CategoryRow(category: item.category, isChild: item.isChild);
  }
)
```

**Category row — `_CategoryRow`:**

```
Dismissible(
  key: ValueKey(category.id),
  direction: DismissDirection.endToStart,
  background: _SwipeDeleteBackground(),
  confirmDismiss: (_) async => await _showDeleteSheet(context, ref, category, l10n),
  onDismissed: (_) => ref.read(categoryListControllerProvider.notifier).delete(category.id),
  child: Padding(
    left: isChild ? HoomiSpacing.md : 0,  // 16dp indent for children
    child: ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      leading: Row(mainAxisSize: min) [
        // Color dot
        Container(
          width: 24, height: 24,
          decoration: BoxDecoration(
            color: _hexToColor(category.color),
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: HoomiSpacing.sm),
        // Icon
        Icon(
          _materialIconFromName(category.icon),
          color: colors.inkSoft,
          size: 20,
        ),
      ],
      title: Text(category.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colors.ink)),
      subtitle: isChild
          ? null
          : (hasChildren
              ? Text(l10n.expensesCategoryChildCount(childCount), 14sp w400 colors.inkMuted)
              : null),
      trailing: Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
      onTap: () => context.push(AppRoutes.expensesCategoryEdit(category.id)),
    ),
  ),
)
```

**Swipe delete background — `_SwipeDeleteBackground`:**

```dart
Container(
  color: colors.danger.withValues(alpha: 0.12),
  alignment: Alignment.centerRight,
  padding: EdgeInsets.only(right: HoomiSpacing.lg),
  child: Icon(Icons.delete_outline, color: colors.danger, size: 24),
)
```

**Delete confirmation sheet** (used for both categories with and without transactions):

```
showModalBottomSheet(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusLg))),
  builder: (_) =>
    Padding(all: HoomiSpacing.lg)
      Column(mainAxisSize: min)
        Icon(Icons.delete_outline, size: 48, color: colors.danger)
        SizedBox(HoomiSpacing.md)
        Text(l10n.expensesDeleteCategoryTitle, 20sp w600 colors.ink, center)
        SizedBox(HoomiSpacing.sm)
        Text(
          hasTransactions
            ? l10n.expensesDeleteCategoryBodyWithTransactions  // "Transactions will become uncategorized."
            : l10n.expensesDeleteCategoryBody,
          14sp w400 colors.inkMuted, center
        )
        SizedBox(HoomiSpacing.xl)
        Semantics(button: true, label: l10n.expensesDeleteCategoryConfirm)
          SizedBox(double.infinity width)
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: colors.danger),
              onPressed: () { Navigator.pop(context, true); },
              child: Text(l10n.expensesDeleteCategoryConfirm)
            )
        SizedBox(HoomiSpacing.sm)
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.expensesDeleteCategoryCancel)
        )
        SizedBox(HoomiSpacing.lg)
)
```

Returns `bool?` — `true` if confirmed, `false`/`null` if cancelled.

**Empty state — `_CategoryEmptyState`:**

```
Center
  Padding(horizontal: HoomiSpacing.xl)
    Column(mainAxisSize: min)
      Icon(Icons.label_outlined, size: 64, color: colors.inkMuted)
      SizedBox(height: HoomiSpacing.lg)
      Text(l10n.expensesCategoriesEmpty, 20sp w600 colors.ink, textAlign: center)
      SizedBox(height: HoomiSpacing.sm)
      Text(l10n.expensesCategoriesEmptyBody, 14sp w400 colors.inkMuted, textAlign: center)
      SizedBox(height: HoomiSpacing.xl)
      FilledButton(
        onPressed: () => context.push(AppRoutes.expensesCategoryCreate),
        child: Text(l10n.expensesAddCategoryCta),
      )
```

---

### S5 — ExpensesCategoryFormScreen

**Widget type:** `ConsumerStatefulWidget`

**File:** `lib/features/expenses/ui/expenses_category_form_screen.dart`

**Constructor:** `ExpensesCategoryFormScreen({String? categoryId})`
- `categoryId == null` → create mode; `categoryId != null` → edit mode

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(
    title: _isEdit ? l10n.expensesEditCategoryTitle : l10n.expensesAddCategoryTitle
  )
  body: SafeArea
    SingleChildScrollView
      Padding(horizontal: HoomiSpacing.md, top: HoomiSpacing.lg)
        Column(crossAxisAxisAlignment: stretch)
          // ── Name ──
          TextFormField(
            controller: _nameController,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l10n.expensesCategoryNameLabel,
              hintText: l10n.expensesCategoryNameHint,
              errorText: _nameError,
            ),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Parent category (optional) ──
          DropdownButtonFormField<String?>(
            decoration: InputDecoration(labelText: l10n.expensesCategoryParentLabel),
            value: _parentId,
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.expensesCategoryNoParent)),
              // one item per root category (cannot select self or own children)
              ...parentCandidates.map((c) => DropdownMenuItem(value: c.id, child: Text(c.name))),
            ],
            onChanged: (v) => setState(() => _parentId = v),
          )
          SizedBox(height: HoomiSpacing.lg)
          // ── Color picker ──
          Text(l10n.expensesCategoryColorLabel, 14sp w600 colors.inkSoft)
          SizedBox(height: HoomiSpacing.sm)
          _ColorSwatchGrid(selected: _color, onSelected: (c) => setState(() => _color = c))
          SizedBox(height: HoomiSpacing.lg)
          // ── Icon picker ──
          Text(l10n.expensesCategoryIconLabel, 14sp w600 colors.inkSoft)
          SizedBox(height: HoomiSpacing.sm)
          _IconPickerGrid(selected: _icon, onSelected: (name) => setState(() => _icon = name))
          SizedBox(height: HoomiSpacing.xl)
          // ── Save Button ──
          FilledButton(
            onPressed: _submitting ? null : _submit,
            child: _submitting
              ? SizedBox(width: 20, height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: colors.accentInk))
              : Text(_isEdit ? l10n.expensesCategorySaveChanges : l10n.expensesCategorySave)
          )
          SizedBox(height: HoomiSpacing.xl2)
```

**Color swatch grid — `_ColorSwatchGrid`:**

16 curated Material-palette HEX colors arranged in a 4-column `Wrap` or `GridView.count(crossAxisCount: 4)`.

Curated palette (16 swatches):

```dart
static const List<String> kCategoryColors = [
  '#F44336', // Red
  '#E91E63', // Pink
  '#9C27B0', // Purple
  '#673AB7', // Deep Purple
  '#3F51B5', // Indigo
  '#2196F3', // Blue
  '#03A9F4', // Light Blue
  '#00BCD4', // Cyan
  '#009688', // Teal
  '#4CAF50', // Green
  '#8BC34A', // Light Green
  '#CDDC39', // Lime
  '#FFC107', // Amber
  '#FF9800', // Orange
  '#FF5722', // Deep Orange
  '#795548', // Brown
];
```

Each swatch cell:

```dart
GestureDetector(
  onTap: () => onSelected(hexColor),
  child: Container(
    width: 44, height: 44,
    margin: EdgeInsets.all(HoomiSpacing.xs),
    decoration: BoxDecoration(
      color: _hexToColor(hexColor),
      shape: BoxShape.circle,
      border: Border.all(
        color: isSelected ? colors.accent : Colors.transparent,
        width: 2.5,
      ),
      boxShadow: isSelected ? [BoxShadow(color: colors.accent.withValues(alpha: 0.3), blurRadius: 4)] : [],
    ),
    child: isSelected
        ? Icon(Icons.check, color: Colors.white, size: 20)
        : null,
  ),
)
```

Default selected color: `kCategoryColors[0]` (`'#F44336'`).

**Icon picker grid — `_IconPickerGrid`:**

~30 Material icons grouped by expense type. Grid: `GridView.count(crossAxisCount: 5, crossAxisSpacing: HoomiSpacing.sm, mainAxisSpacing: HoomiSpacing.sm)`.

Icon set (30 icons, grouped):

```dart
// Food & Dining
Icons.restaurant_outlined, Icons.local_cafe_outlined, Icons.local_grocery_store_outlined,
Icons.fastfood_outlined, Icons.liquor_outlined,
// Transport
Icons.directions_car_outlined, Icons.directions_bus_outlined, Icons.local_taxi_outlined,
Icons.flight_outlined, Icons.train_outlined,
// Home
Icons.home_outlined, Icons.electrical_services_outlined, Icons.water_drop_outlined,
Icons.wifi_outlined, Icons.weekend_outlined,
// Health
Icons.medical_services_outlined, Icons.fitness_center_outlined, Icons.local_pharmacy_outlined,
// Shopping
Icons.shopping_bag_outlined, Icons.checkroom_outlined, Icons.devices_outlined,
// Entertainment
Icons.movie_outlined, Icons.music_note_outlined, Icons.sports_esports_outlined,
Icons.book_outlined,
// Finance
Icons.account_balance_outlined, Icons.credit_card_outlined, Icons.savings_outlined,
// Other
Icons.category_outlined, Icons.more_horiz_outlined,
```

Each icon cell:

```dart
GestureDetector(
  onTap: () => onSelected(iconName),
  child: Container(
    width: 52, height: 52,
    decoration: BoxDecoration(
      color: isSelected ? colors.accentSoft : colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      border: Border.all(
        color: isSelected ? colors.accent : Colors.transparent,
        width: 1.5,
      ),
    ),
    child: Icon(
      _materialIconFromName(iconName),
      color: isSelected ? colors.accent : colors.inkSoft,
      size: 24,
    ),
  ),
)
```

Default selected icon: `'category_outlined'` (last in list).

**Validation rules:**

| Field | Rule | Error key |
|-------|------|-----------|
| name | Required, non-empty after trim | `expensesCategoryNameRequired` |
| parentId | Optional; if set, must not be self or own child | `expensesCategoryInvalidParent` (guard in UI — disable self from dropdown) |
| color | Always set (defaults to first swatch) | — |
| icon | Always set (defaults to `category_outlined`) | — |

---

## 7. Interaction States

### S1 — ExpensesWalletListScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading | initial fetch | `LoadingView()` full-body |
| Error | fetch failed | `ErrorView(message: expensesWalletsLoadError, onRetry: controller.load)` |
| Empty (active tab) | `activeWallets.isEmpty` | `_WalletEmptyState` with FilledButton CTA |
| Empty (archived tab) | `archivedWallets.isEmpty` | `_WalletEmptyState` with archived copy, no CTA |
| Data | wallets loaded | `ListView.separated` with `_WalletCard` |

### S2 — ExpensesWalletDetailScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading | initial fetch | `LoadingView()` |
| Error | fetch failed | `ErrorView` with retry |
| Data | wallet loaded | `_WalletDetailBody` |
| Archiving | confirm sheet shown | bottom sheet blocks interaction |
| Archive success | API 200 | pop screen; parent S1 SnackBar `expensesWalletArchivedSuccess` |
| Archive error | API fail | SnackBar `expensesWalletArchiveError` |
| Deleting | confirm sheet shown | bottom sheet blocks interaction |
| Delete success | API 200 | pop screen; parent S1 SnackBar `expensesWalletDeletedSuccess` |
| Delete error | API fail | SnackBar `expensesWalletDeleteError` |

### S3 — ExpensesWalletFormScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading prefill (edit) | fetching existing wallet | `LoadingView()` in body |
| Idle | form ready | all fields enabled, Save active |
| Validation error | required field empty on submit | `errorText` on field |
| Submitting | `_submitting == true` | Save button shows 20×20 spinner; fields disabled |
| Success | API 201/200 | pop screen; parent SnackBar `expensesWalletSavedSuccess` or `expensesWalletUpdatedSuccess` |
| Error | API error | fields re-enabled; SnackBar `expensesWalletSaveError` |

### S4 — ExpensesCategoryListScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading | initial fetch | `LoadingView()` |
| Error | fetch failed | `ErrorView` with retry |
| Empty | `categories.isEmpty` | `_CategoryEmptyState` with FilledButton CTA |
| Data | categories loaded | `ListView.separated` with `_CategoryRow` |
| Deleting (optimistic) | after sheet confirm | row removed immediately |
| Delete error | API fail | SnackBar `expensesDeleteCategoryError`; row reinserted |

### S5 — ExpensesCategoryFormScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading prefill (edit) | fetching existing category | `LoadingView()` in body |
| Idle | form ready | all fields enabled, Save active |
| Validation error | name empty on submit | `errorText` on name field |
| Submitting | `_submitting == true` | Save button shows spinner; fields disabled |
| Success | API 201/200 | pop screen; parent S4 SnackBar `expensesCategorySavedSuccess` or `expensesCategoryUpdatedSuccess` |
| Error | API error | fields re-enabled; SnackBar `expensesCategorySaveError` |

---

## 8. Navigation Flows

```
Expenses Section
  ├── Wallets nav entry → ExpensesWalletListScreen (S1)
  │     ├── FAB → ExpensesWalletFormScreen (create, S3)
  │     │     └── Save → pop → S1 SnackBar
  │     └── card tap → ExpensesWalletDetailScreen (S2)
  │           ├── edit action → ExpensesWalletFormScreen (edit, S3)
  │           │     └── Save → pop → S2 reloads
  │           ├── archive action → bottom sheet → archive → pop to S1
  │           └── delete action → bottom sheet → delete → pop to S1
  └── Categories nav entry → ExpensesCategoryListScreen (S4)
        ├── FAB → ExpensesCategoryFormScreen (create, S5)
        │     └── Save → pop → S4 SnackBar
        └── row tap → ExpensesCategoryFormScreen (edit, S5)
              └── Save → pop → S4 SnackBar
```

Back navigation: system back / AppBar back on every push screen. No custom back behavior.

---

## 9. Copywriting Contract

All keys use `expenses` prefix. Add to both `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`.

### Wallets

| Key | English |
|-----|---------|
| `expensesWalletsTitle` | Wallets |
| `expensesWalletsTabActive` | Active |
| `expensesWalletsTabArchived` | Archived |
| `expensesWalletsEmpty` | No wallets yet |
| `expensesWalletsEmptyBody` | Add a wallet to start tracking your money. |
| `expensesWalletsArchivedEmpty` | No archived wallets |
| `expensesWalletsArchivedEmptyBody` | Archived wallets will appear here. |
| `expensesAddWalletCta` | Add Wallet |
| `expensesAddWalletTooltip` | Add wallet |
| `expensesAddWalletTitle` | Add Wallet |
| `expensesEditWalletTitle` | Edit Wallet |
| `expensesEditWalletTooltip` | Edit wallet |
| `expensesWalletNameLabel` | Name |
| `expensesWalletNameHint` | e.g. Main Account |
| `expensesWalletNameRequired` | Name is required |
| `expensesWalletCurrencyLabel` | Currency |
| `expensesWalletCurrencyHint` | USD, EUR, SYP … |
| `expensesWalletCurrencyInvalid` | Enter a valid 3-letter currency code |
| `expensesWalletNotesLabel` | Notes |
| `expensesWalletNotesHint` | Optional notes |
| `expensesWalletBalanceLabel` | Balance |
| `expensesWalletStatusLabel` | Status |
| `expensesWalletSave` | Save Wallet |
| `expensesWalletSaveChanges` | Save Changes |
| `expensesWalletSavedSuccess` | Wallet saved |
| `expensesWalletUpdatedSuccess` | Changes saved |
| `expensesWalletSaveError` | Could not save wallet. Try again. |
| `expensesWalletLoadError` | Could not load wallet. Try again. |
| `expensesWalletsLoadError` | Could not load wallets. Try again. |
| `expensesArchivedBadge` | Archived |
| `expensesArchiveWalletTooltip` | Archive wallet |
| `expensesArchiveWalletTitle` | Archive wallet? |
| `expensesArchiveWalletBody` | Archived wallets are hidden from active views. You can unarchive at any time. |
| `expensesArchiveWalletConfirm` | Archive Wallet |
| `expensesArchiveWalletCancel` | Keep Wallet |
| `expensesArchiveWalletError` | Could not archive wallet. Try again. |
| `expensesWalletArchivedSuccess` | Wallet archived |
| `expensesUnarchiveWalletTooltip` | Unarchive wallet |
| `expensesWalletUnarchivedSuccess` | Wallet unarchived |
| `expensesDeleteWalletTooltip` | Delete wallet |
| `expensesDeleteWalletTitle` | Delete wallet? |
| `expensesDeleteWalletBody` | This cannot be undone. All wallet data will be removed. |
| `expensesDeleteWalletConfirm` | Delete Wallet |
| `expensesDeleteWalletCancel` | Keep Wallet |
| `expensesWalletDeletedSuccess` | Wallet deleted |
| `expensesWalletDeleteError` | Could not delete wallet. Try again. |

### Categories

| Key | English |
|-----|---------|
| `expensesCategoriesTitle` | Categories |
| `expensesCategoriesEmpty` | No categories yet |
| `expensesCategoriesEmptyBody` | Add categories to organize your expenses. |
| `expensesAddCategoryCta` | Add Category |
| `expensesAddCategoryTooltip` | Add category |
| `expensesAddCategoryTitle` | Add Category |
| `expensesEditCategoryTitle` | Edit Category |
| `expensesCategoryNameLabel` | Name |
| `expensesCategoryNameHint` | e.g. Groceries |
| `expensesCategoryNameRequired` | Name is required |
| `expensesCategoryParentLabel` | Parent category |
| `expensesCategoryNoParent` | None (top-level) |
| `expensesCategoryInvalidParent` | Cannot set this category as its own parent |
| `expensesCategoryColorLabel` | Color |
| `expensesCategoryIconLabel` | Icon |
| `expensesCategoryChildCount` | {count} subcategories |
| `expensesCategorySave` | Save Category |
| `expensesCategorySaveChanges` | Save Changes |
| `expensesCategorySavedSuccess` | Category saved |
| `expensesCategoryUpdatedSuccess` | Changes saved |
| `expensesCategorySaveError` | Could not save category. Try again. |
| `expensesCategoriesLoadError` | Could not load categories. Try again. |
| `expensesDeleteCategoryTitle` | Delete category? |
| `expensesDeleteCategoryBody` | This cannot be undone. |
| `expensesDeleteCategoryBodyWithTransactions` | This cannot be undone. Existing transactions will become uncategorized. |
| `expensesDeleteCategoryConfirm` | Delete Category |
| `expensesDeleteCategoryCancel` | Keep Category |
| `expensesDeleteCategorySuccess` | Category deleted |
| `expensesDeleteCategoryError` | Could not delete category. Try again. |

---

## 10. Component Reuse

| Component | Source | Usage in Phase 81 |
|-----------|--------|-------------------|
| `LoadingView` | `lib/core/widgets/loading_view.dart` | All screens: loading state |
| `ErrorView` | `lib/core/widgets/error_view.dart` | All screens: error state with retry |
| `showModalBottomSheet` pattern | Phase 78/79 `_showDeleteSheet` | Wallet archive/delete, category delete |
| `_SwipeDeleteBackground` | Phase 79 pattern | S4 categories |
| `Dismissible` + `confirmDismiss` | Phase 79 pattern | S4 categories |
| `FilledButton` submitting pattern | Phase 78/79 form screens | S3, S5 |
| `DefaultTabController` + `TabBar` | Flutter standard | S1 wallet list |
| `DropdownButtonFormField` | Flutter standard | S5 parent category |
| `_ColorSwatchGrid` | New in S5 (private widget) | Category form |
| `_IconPickerGrid` | New in S5 (private widget) | Category form |

---

## 11. Accessibility

### Semantic Labels

**Wallet cards:**
```dart
Semantics(
  label: "${wallet.name}, ${wallet.currency}, ${wallet.balance.toStringAsFixed(2)}${wallet.isArchived ? ', archived' : ''}",
  button: true,
  child: _WalletCard(...),
)
```

**Category rows:**
```dart
Semantics(
  label: "${category.name}${isChild ? ', subcategory' : ''}",
  button: true,
  child: ListTile(...),
)
```

**Color swatch cells:**
```dart
Semantics(
  label: hexColor,  // e.g. "#F44336"
  selected: isSelected,
  button: true,
  child: GestureDetector(...),
)
```

**Icon picker cells:**
```dart
Semantics(
  label: iconName,  // e.g. "restaurant_outlined"
  selected: isSelected,
  button: true,
  child: GestureDetector(...),
)
```

**All FABs:** `tooltip:` parameter provides semantic label (Flutter standard).

**Delete/archive confirmation buttons:** `Semantics(button: true, label: ...)` wrapper on `FilledButton` inside sheets.

### RTL Layout

- All `Row` / `ListTile` use Flutter's natural RTL mirroring. No `fromLTRB` paddings.
- `Dismissible` direction: `DismissDirection.endToStart` — correct for both LTR and RTL.
- Sub-category indent: `Padding(left: HoomiSpacing.md)` — use `EdgeInsetsDirectional.only(start: HoomiSpacing.md)` for proper RTL flip.
- `TabBar` tabs flip order in RTL automatically.
- Color swatch grid and icon grid: `Wrap` / `GridView` flow direction respects RTL.

### Focus Order

- **S3 WalletFormScreen:** Name (autofocus) → Currency → Notes → Save
- **S5 CategoryFormScreen:** Name (autofocus) → Parent dropdown → Color (non-focusable grid) → Icon (non-focusable grid) → Save
- Natural widget tree order; no explicit `FocusTraversalGroup` needed.

---

## 12. AppRoutes Constants

Add to `AppRoutes` class in `lib/core/routing/app_router.dart`:

```dart
// Wallets
static const String expensesWallets = '/expenses/wallets';
static const String expensesWalletCreate = '/expenses/wallets/create';
static String expensesWalletDetail(String id) => '/expenses/wallets/$id';
static String expensesWalletEdit(String id) => '/expenses/wallets/$id/edit';

// Categories
static const String expensesCategories = '/expenses/categories';
static const String expensesCategoryCreate = '/expenses/categories/create';
static String expensesCategoryEdit(String id) => '/expenses/categories/$id/edit';
```

All 7 patterns must be added to the router's GoRoute tree under the expenses shell route.

---

## 13. File Locations

| File | Path |
|------|------|
| Wallet list screen | `lib/features/expenses/ui/expenses_wallet_list_screen.dart` |
| Wallet detail screen | `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` |
| Wallet form screen | `lib/features/expenses/ui/expenses_wallet_form_screen.dart` |
| Category list screen | `lib/features/expenses/ui/expenses_category_list_screen.dart` |
| Category form screen | `lib/features/expenses/ui/expenses_category_form_screen.dart` |
| Wallet list controller | `lib/features/expenses/data/wallet_list_controller.dart` |
| Wallet detail controller | `lib/features/expenses/data/wallet_detail_controller.dart` |
| Wallet form controller | `lib/features/expenses/data/wallet_form_controller.dart` |
| Category list controller | `lib/features/expenses/data/category_list_controller.dart` |
| Category form controller | `lib/features/expenses/data/category_form_controller.dart` |
| Expenses models | `lib/features/expenses/models/expenses_models.dart` |
| API paths | `lib/core/api/expenses_api_paths.dart` (extend existing) |

---

## 14. Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| shadcn official | none — Flutter project | not applicable |
| Third-party | none | not applicable |

No third-party component registries. All UI built from Flutter SDK + HoomiColors/HoomiSpacing tokens.

---

## 15. Out of Scope (Phase 81)

Do NOT implement any of the following — they belong to later phases:

- Transaction entry, list, or detail screens (Phase 82)
- Cross-currency transfer (Phase 82)
- Budget screens (Phase 83)
- Recurring rules (Phase 83)
- Debt tracking (Phase 83)
- Finance events (Phase 83)
- CSV import/export for transactions (Phase 84)
- Dashboard expenses widget (Phase 84)
- Receipt/file attachment (Phase 82)
- In-app calculator (Phase 82)

---

## Checker Sign-Off

- [ ] Dimension 1 Copywriting: PASS
- [ ] Dimension 2 Visuals: PASS
- [ ] Dimension 3 Color: PASS
- [ ] Dimension 4 Typography: PASS
- [ ] Dimension 5 Spacing: PASS
- [ ] Dimension 6 Registry Safety: PASS

**Approval:** pending

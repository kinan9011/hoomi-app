// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get expensesFormHideAmount => 'Hide amount';

  @override
  String get expensesFormHideAmountHint =>
      'Shows •••• in lists until you tap it';

  @override
  String get amountHiddenLabel => 'Amount hidden';

  @override
  String get amountRevealHint => 'show amount';

  @override
  String get syncBannerOffline => 'Offline — showing saved data';

  @override
  String syncBannerOfflinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Offline — $count changes waiting',
      one: 'Offline — 1 change waiting',
    );
    return '$_temp0';
  }

  @override
  String syncBannerSyncing(int completed, int total) {
    return 'Syncing $completed of $total';
  }

  @override
  String get syncBannerError => 'Sync paused — tap to review';

  @override
  String get syncBannerReview => 'Review';

  @override
  String get syncBannerRetry => 'Retry sync';

  @override
  String get forceUpdateTitle => 'Update required';

  @override
  String forceUpdateBody(String version) {
    return 'Version $version or later is required. Please update Hoomi to continue.';
  }

  @override
  String get forceUpdateAppStore => 'Update on the App Store';

  @override
  String get forceUpdatePlayStore => 'Update on Google Play';

  @override
  String get aboutTitle => 'About';

  @override
  String get actions => 'Actions';

  @override
  String get actionSearch => 'Search...';

  @override
  String get activeShoppingListEmpty => 'No active shopping list';

  @override
  String get activeShoppingListTitle => 'Shopping List';

  @override
  String get activityAllLoaded => 'All activity loaded.';

  @override
  String get activityEmptyBody =>
      'Actions on this item will appear here over time.';

  @override
  String get activityEmptyTitle => 'No activity yet';

  @override
  String get activityFilterAll => 'All';

  @override
  String get activityFilterConditionChanges => 'Condition Changes';

  @override
  String get activityFilterFieldChanges => 'Field Changes';

  @override
  String get activityFilterMoves => 'Moves';

  @override
  String get activityLoadError =>
      'Hoomi could not load activity. Check the connection and try again.';

  @override
  String get activityLoadingMore => 'Loading more activity...';

  @override
  String get activityLoadMoreAction => 'Load More Activity';

  @override
  String get activityReloadAction => 'Reload Activity';

  @override
  String get addCategory => 'Add category';

  @override
  String get addFoodItemTooltip => 'Add food item';

  @override
  String get addItemAttachmentTooltip => 'Add attachment';

  @override
  String get addItemPhoto => 'Add Item Photo';

  @override
  String get addItemPhotoTooltip => 'Add photo';

  @override
  String get addSupplyCategory => 'Add category';

  @override
  String get addSupplyCategoryTooltip => 'Add supply category';

  @override
  String get addSupplyItemTooltip => 'Add supply item';

  @override
  String get adminAddTier => 'Add Tier';

  @override
  String get adminAiLoadError => 'Failed to load AI config.';

  @override
  String get adminAiTitle => 'AI / MCP';

  @override
  String get adminApply => 'Apply';

  @override
  String get adminAppName => 'App name';

  @override
  String get adminApprove => 'Approve';

  @override
  String get adminAssign => 'Assign';

  @override
  String get adminAssignRoleTitle => 'Assign role';

  @override
  String get adminAssignTier => 'Assign tier';

  @override
  String get adminAuthAddProvider => 'Add Provider';

  @override
  String get adminAuthDeleteBody =>
      'This will remove the OIDC provider. Users who signed in via this provider will not be able to log in.';

  @override
  String get adminAuthDeleteTitle => 'Delete provider?';

  @override
  String get adminAuthEditProvider => 'Edit Provider';

  @override
  String get adminAuthEmptyBody => 'Add an OIDC provider to enable SSO login.';

  @override
  String get adminAuthEmptyHeading => 'No auth providers';

  @override
  String get adminAuthEnabled => 'Enabled';

  @override
  String get adminAuthLoadError => 'Failed to load auth providers.';

  @override
  String get adminAuthTitle => 'Auth Providers';

  @override
  String get adminBackupAddSchedule => 'Add Schedule';

  @override
  String get adminBackupDeleteBody =>
      'This backup file will be permanently deleted.';

  @override
  String get adminBackupDeleteScheduleBody =>
      'This scheduled backup will be removed.';

  @override
  String get adminBackupDeleteScheduleTitle => 'Delete schedule?';

  @override
  String get adminBackupDeleteTitle => 'Delete backup?';

  @override
  String get adminBackupDownload => 'Download';

  @override
  String get adminBackupEditSchedule => 'Edit Schedule';

  @override
  String get adminBackupEmptyBody =>
      'Export a backup to create your first snapshot.';

  @override
  String get adminBackupEmptyHeading => 'No backups yet';

  @override
  String get adminBackupExport => 'Export Backup';

  @override
  String get adminBackupExporting => 'Exporting…';

  @override
  String get adminBackupFilesTab => 'Files';

  @override
  String get adminBackupImport => 'Import Backup';

  @override
  String get adminBackupImportBody =>
      'Select a backup file and choose a restore strategy.';

  @override
  String get adminBackupImportTitle => 'Import Backup';

  @override
  String get adminBackupSchedulesTab => 'Schedules';

  @override
  String get adminBackupSelectFile => 'Select file…';

  @override
  String get adminBackupStartImport => 'Start Import';

  @override
  String get adminBackupStrategy => 'Restore strategy';

  @override
  String get adminBackupTitle => 'Backup';

  @override
  String get adminBlock => 'Block';

  @override
  String get adminBlockUserBody => 'They will lose access until unblocked.';

  @override
  String get adminBlockUserTitle => 'Block this user?';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBulkAssign => 'Bulk assign';

  @override
  String get adminCollectionsEmptyBody =>
      'Collections created by users will appear here.';

  @override
  String get adminCollectionsEmptyHeading => 'No collections';

  @override
  String get adminCollectionsTitle => 'Collections';

  @override
  String get adminDelete => 'Delete';

  @override
  String get adminDeleteCollection => 'Delete collection';

  @override
  String get adminDeleteCollectionConfirm =>
      'This collection and all its data will be permanently removed.';

  @override
  String get adminDeleteLogo => 'Delete logo';

  @override
  String get adminDeleteTier => 'Delete tier';

  @override
  String get adminDeleteTierConfirm => 'This tier will be permanently removed.';

  @override
  String get adminDeleteUserBody => 'This action cannot be undone.';

  @override
  String get adminDeleteUserTitle => 'Delete this user?';

  @override
  String get adminDeny => 'Deny';

  @override
  String get adminDenyTitle => 'Deny unblock request';

  @override
  String get adminDiscard => 'Discard';

  @override
  String get adminDrawerLabel => 'Admin';

  @override
  String get adminEditTier => 'Edit Tier';

  @override
  String get adminLandingPageHtmlHelper =>
      'Enter HTML for the public landing page. Preview on the web frontend.';

  @override
  String get adminLandingPageHtmlLabel => 'HTML Content';

  @override
  String get adminLandingPageLoadError =>
      'Failed to load landing page. Pull to retry.';

  @override
  String get adminLandingPageTitle => 'Landing Page';

  @override
  String get adminModulesEmptyBody => 'No configurable modules are available.';

  @override
  String get adminModulesEmptyHeading => 'No modules';

  @override
  String get adminModulesLoadError => 'Failed to load modules.';

  @override
  String get adminModulesTitle => 'Modules';

  @override
  String get adminPanelTitle => 'Admin Panel';

  @override
  String get adminShellGroupPeople => 'People and billing';

  @override
  String get adminShellGroupContent => 'Content';

  @override
  String get adminShellGroupInstance => 'Instance';

  @override
  String get adminPrivacyUrl => 'Privacy URL';

  @override
  String get adminSave => 'Save';

  @override
  String get adminSaveChanges => 'Save changes';

  @override
  String get adminSubscriptionsTitle => 'Subscriptions';

  @override
  String get adminSupportUrl => 'Support URL';

  @override
  String get adminTierLimits => 'Limits (JSON)';

  @override
  String get adminTierName => 'Name';

  @override
  String get adminTierPrice => 'Price';

  @override
  String get adminTiersEmptyBody => 'Add a tier to get started.';

  @override
  String get adminTiersEmptyHeading => 'No subscription tiers';

  @override
  String get adminTiersTab => 'Tiers';

  @override
  String get adminTierStripeLink => 'Stripe Link';

  @override
  String get adminUnblock => 'Unblock';

  @override
  String get adminUnblockEmptyBody => 'All unblock requests have been handled.';

  @override
  String get adminUnblockEmptyHeading => 'No pending requests';

  @override
  String get adminUnblockLoadError => 'Failed to load requests. Pull to retry.';

  @override
  String get adminUnblockTitle => 'Unblock Requests';

  @override
  String get adminUnsavedBody =>
      'You have unsaved changes. Leave without saving?';

  @override
  String get adminUnsavedTitle => 'Unsaved changes';

  @override
  String get adminUploadLogo => 'Upload logo';

  @override
  String get adminUsersEmptyBody => 'Try a different search term.';

  @override
  String get adminUsersEmptyHeading => 'No users found';

  @override
  String get adminUsersLoadError => 'Failed to load users. Pull to retry.';

  @override
  String get adminUsersSearch => 'Search users...';

  @override
  String get adminUsersTab => 'Users';

  @override
  String get adminUsersTabEmptyBody => 'No subscriptions have been assigned.';

  @override
  String get adminUsersTabEmptyHeading => 'No user subscriptions';

  @override
  String get adminUsersTitle => 'Users';

  @override
  String get all => 'All';

  @override
  String get allFood => 'All food';

  @override
  String get allModules => 'All Modules';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get alreadyHaveAccountPrompt => 'Already have an account?';

  @override
  String get analytics => 'Analytics';

  @override
  String get analyticsCategoryEmpty => 'No data available';

  @override
  String get analyticsCategoryValueTitle => 'Value by Category';

  @override
  String get analyticsLentItemsTitle => 'Lent Items';

  @override
  String get analyticsLocationEmpty => 'No data available';

  @override
  String get analyticsLocationValueTitle => 'Value by Location';

  @override
  String get analyticsMaintenanceCostsEmpty => 'No maintenance costs recorded';

  @override
  String get analyticsMaintenanceCostsTitle => 'Maintenance Costs';

  @override
  String get analyticsPeriod1M => '1M';

  @override
  String get analyticsPeriod1Y => '1Y';

  @override
  String get analyticsPeriod3M => '3M';

  @override
  String get analyticsPeriod6M => '6M';

  @override
  String get analyticsPeriodAll => 'All';

  @override
  String get analyticsPlaceholderBody =>
      'Charts and inventory insights will appear here after the analytics work is ready.';

  @override
  String get analyticsPlaceholderTitle => 'Analytics Coming Next';

  @override
  String get analyticsRefreshing => 'Refreshing analytics';

  @override
  String get analyticsSectionError => 'Couldn\'t load this section';

  @override
  String get analyticsSectionRetry => 'Try again';

  @override
  String get analyticsTitle => 'Analytics';

  @override
  String get analyticsTopItemsEmpty => 'No items found';

  @override
  String get analyticsTopItemsTitle => 'Most Expensive Items';

  @override
  String get analyticsTotalLabel => 'Total';

  @override
  String get analyticsTotalValueOverTimeTitle => 'Total Value Over Time';

  @override
  String get analyticsValueOverTimeEmpty => 'No data for this period';

  @override
  String get analyticsViewAllLent => 'View all';

  @override
  String get analyticsWarrantyExpiringEmpty => 'No warranties expiring soon';

  @override
  String get analyticsWarrantyExpiringSubtitle => 'Expiring within 30 days';

  @override
  String get analyticsWarrantyExpiringTitle => 'Upcoming Warranties';

  @override
  String get apiKeyCopiedHint =>
      'Keep this key secret — treat it like a password.';

  @override
  String get apiKeyCopyAndClose => 'Copy and Close';

  @override
  String get apiKeyCreate => 'Create API Key';

  @override
  String get apiKeyCreatedBody =>
      'Copy this key now — it will not be shown again.';

  @override
  String get apiKeyCreatedTitle => 'API Key Created';

  @override
  String get apiKeyCreateError => 'Could not create API key. Try again.';

  @override
  String get apiKeyCreateTitle => 'New API Key';

  @override
  String get apiKeyDeleteBody =>
      'This key will stop working immediately. This cannot be undone.';

  @override
  String get apiKeyDeleteConfirm => 'Delete';

  @override
  String get apiKeyDeleteError => 'Could not delete this key. Try again.';

  @override
  String get apiKeyDeleteTitle => 'Delete API Key?';

  @override
  String get apiKeyEmptyBody =>
      'Create an API key to integrate with external services.';

  @override
  String get apiKeyEmptyTitle => 'No API keys yet';

  @override
  String apiKeyLastUsed(String date) {
    return 'Last used $date';
  }

  @override
  String get apiKeyLastUsedNever => 'Never used';

  @override
  String get apiKeyLoadError => 'Could not load API keys. Try again.';

  @override
  String get apiKeyNameHint => 'e.g. My App Integration';

  @override
  String get apiKeyNameLabel => 'Key Name';

  @override
  String get apiKeyNameRequired => 'Key name is required';

  @override
  String get apiKeyScreenTitle => 'API Keys';

  @override
  String get apiKeySettingsTile => 'API Keys';

  @override
  String get apiKeySettingsTileSubtitle =>
      'Manage API keys for external integrations';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceAccentPalette => 'Accent Color';

  @override
  String get appearanceCardElevated => 'Elevated';

  @override
  String get appearanceCardFlat => 'Flat';

  @override
  String get appearanceCardOutlined => 'Outlined';

  @override
  String get appearanceCardStyle => 'Card Style';

  @override
  String get appearanceBottomBarStyle => 'Bottom Bar Style';

  @override
  String get appearanceBottomBarNotched => 'Notched';

  @override
  String get appearanceBottomBarFlat => 'Flat';

  @override
  String get appearanceBottomBarLiquidGlass => 'Liquid Glass';

  @override
  String get appearanceCustomAccentDefault => 'Default palette';

  @override
  String get appearanceCustomAccentReset => 'Reset';

  @override
  String get appearanceCustomAccentTitle => 'Custom accent color';

  @override
  String get appearanceDensity => 'Density';

  @override
  String get appearanceDensityComfortable => 'Comfortable';

  @override
  String get appearanceDensityCompact => 'Compact';

  @override
  String get appearanceDensityCozy => 'Cozy';

  @override
  String get appearancePaletteForest => 'Forest';

  @override
  String get appearancePaletteGraphite => 'Graphite';

  @override
  String get appearancePaletteIndigo => 'Indigo';

  @override
  String get appearancePaletteTan => 'Tan';

  @override
  String get appearancePaletteTerracotta => 'Terracotta';

  @override
  String get appearanceHuePink => 'Pink';

  @override
  String get appearanceHueCoral => 'Coral';

  @override
  String get appearanceHueAmber => 'Amber';

  @override
  String get appearanceHueGreen => 'Green';

  @override
  String get appearanceHueTeal => 'Teal';

  @override
  String get appearanceHueBlue => 'Blue';

  @override
  String get appearanceHueViolet => 'Violet';

  @override
  String get appearanceCardGlass => 'Glass';

  @override
  String get appearanceCardSolid => 'Solid';

  @override
  String get appearanceCardOutline => 'Outline';

  @override
  String get appearanceBarFloating => 'Floating';

  @override
  String get appearanceBarDocked => 'Docked';

  @override
  String get appearanceTextSize => 'Text size';

  @override
  String get appearanceTextSizeStandard => 'Standard';

  @override
  String get appearanceTextSizeLarge => 'Large';

  @override
  String get appearanceTextSizeLargest => 'Largest';

  @override
  String get appearanceSubtitle => 'Changes show up right away.';

  @override
  String get appearanceStartFromStyle => 'Start from a style';

  @override
  String get appearancePresetFrost => 'Frost';

  @override
  String get appearancePresetAurora => 'Aurora';

  @override
  String get appearancePresetDaylight => 'Daylight';

  @override
  String get appearanceColours => 'Colours';

  @override
  String get appearanceMainColour => 'Main colour';

  @override
  String get appearanceFineTuneColour => 'Fine-tune colour';

  @override
  String get appearanceCustomColour => 'Custom colour…';

  @override
  String get appearanceBackground => 'Background';

  @override
  String get appearanceBgBlobs => 'Blobs';

  @override
  String get appearanceBgGradient => 'Gradient';

  @override
  String get appearanceBgPlain => 'Plain';

  @override
  String get appearanceGlassCards => 'Glass & cards';

  @override
  String get appearanceBlur => 'Blur';

  @override
  String get appearanceBlurOff => 'Off';

  @override
  String get appearanceCardCover => 'Card cover';

  @override
  String get appearanceGlassColour => 'Glass colour';

  @override
  String get appearanceTintNeutral => 'Neutral';

  @override
  String get appearanceTintTinted => 'Tinted';

  @override
  String get appearanceCornerRoundness => 'Corner roundness';

  @override
  String get appearanceCornerSharp => 'Sharp';

  @override
  String get appearanceCornerSoft => 'Soft';

  @override
  String get appearanceCornerRound => 'Round';

  @override
  String get appearanceTextSample => 'This is how text will look across Hoomi.';

  @override
  String get appearanceSpacing => 'Spacing';

  @override
  String get appearanceHomeScreen => 'Home screen';

  @override
  String get appearanceHomeHint =>
      'Mix app icons and widgets any way you like. Start from a layout, then edit.';

  @override
  String get appearanceHomeSetIcons => 'Home set to icons';

  @override
  String get appearanceHomeSetWidgets => 'Home set to widgets';

  @override
  String get appearanceHomeSetMix => 'Home set to mix';

  @override
  String get appearanceGoToHomeEdit => 'Go to Home and tap Edit';

  @override
  String get appearanceBottomBar => 'Bottom bar';

  @override
  String get appearanceShortcuts => 'Shortcuts (up to 3)';

  @override
  String get appearanceShortcutsNote =>
      'Home, Scan and More are always in the bar.';

  @override
  String appearanceShortcutMoveEarlier(String name) {
    return 'Move $name earlier';
  }

  @override
  String appearanceShortcutRemove(String name) {
    return 'Remove $name';
  }

  @override
  String get appearanceAddShortcut => 'Add a shortcut';

  @override
  String get appearanceMenuSidebar => 'Menu & sidebar';

  @override
  String get appearanceResetTitle => 'Reset to default?';

  @override
  String get appearanceResetBody =>
      'This brings back the Frost style and the default Home, bottom bar and menu.';

  @override
  String get appearanceResetConfirm => 'Reset';

  @override
  String get appearanceResetDone => 'Back to default look';

  @override
  String get apply => 'Apply';

  @override
  String get appTitle => 'Hoomi';

  @override
  String get appVersionLabel => 'Version';

  @override
  String get attachmentCategoryAttachment => 'Attachment';

  @override
  String get attachmentCategoryManual => 'Manual';

  @override
  String get attachmentCategoryPhoto => 'Photo';

  @override
  String get attachmentCategoryReceipt => 'Receipt';

  @override
  String get attachmentCategorySheetTitle => 'Choose category';

  @override
  String get attachmentCategoryWarranty => 'Warranty';

  @override
  String get attachmentDeleteError => 'Couldn\'t delete attachment. Try again.';

  @override
  String get attachmentDeleteTooltip => 'Delete attachment';

  @override
  String get attachmentPendingBadge => 'Pending';

  @override
  String get attachmentRemovedSnackbar => 'Attachment removed.';

  @override
  String get attachmentRemovedUndo => 'Undo';

  @override
  String get attachmentRenameError => 'Couldn\'t rename attachment. Try again.';

  @override
  String get attachmentRenameHint => 'File name';

  @override
  String get attachmentReorderTooltip => 'Reorder';

  @override
  String get attachmentSectionManuals => 'Manuals';

  @override
  String get attachmentSectionOther => 'Other';

  @override
  String get attachmentSectionPhotos => 'Photos';

  @override
  String get attachmentSectionReceipts => 'Receipts';

  @override
  String get attachmentSectionWarranty => 'Warranty';

  @override
  String get attachmentsEmptyBody =>
      'Add Attachment from the item form or detail media actions.';

  @override
  String get attachmentsEmptySection =>
      'No attachments yet. Tap \"Add attachment\" to upload photos, receipts, or documents.';

  @override
  String get attachmentSourceCamera => 'Take a photo';

  @override
  String get attachmentSourceFile => 'Pick a file';

  @override
  String get attachmentSourceGallery => 'Choose from gallery';

  @override
  String attachmentSourceSheetTitle(String categoryName) {
    return 'Add $categoryName';
  }

  @override
  String get attachmentsSection => 'Attachments';

  @override
  String get attachmentsTitle => 'Attachments';

  @override
  String attachmentUploadError(String filename) {
    return 'Couldn\'t upload $filename. Tap to retry.';
  }

  @override
  String get attachmentUploadFailedHint => 'Upload failed — tap to retry';

  @override
  String get auditLog => 'Audit log';

  @override
  String get authenticatedBody =>
      'Your Hoomi account is connected. Inventory screens will arrive in the next phase.';

  @override
  String get authenticatedHeading => 'You\'re signed in';

  @override
  String authRetryInSeconds(int seconds) {
    return 'Try again in ${seconds}s';
  }

  @override
  String get authErrorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authErrorInvalidCode =>
      'That code didn\'t work. Check it and try again.';

  @override
  String get authErrorLocalLoginDisabled =>
      'Password sign-in is turned off on this server.';

  @override
  String get authErrorRegistrationDisabled =>
      'This server isn\'t accepting new sign-ups. Ask an administrator for an invite token.';

  @override
  String get authErrorAccessDenied =>
      'This account can\'t sign in right now. Contact your administrator.';

  @override
  String get authErrorRateLimited =>
      'Too many attempts. Wait a moment and try again.';

  @override
  String get authErrorNetwork =>
      'Can\'t reach the server. Check the server URL and your connection.';

  @override
  String get authBackToSignIn => 'Back to sign in';

  @override
  String get authTwoFactorUseRecovery => 'Use a recovery code instead';

  @override
  String get authTwoFactorUseAuthenticator =>
      'Use your authenticator app instead';

  @override
  String get authTwoFactorRecoverySubtitle =>
      'Enter one of the recovery codes you saved when you turned on two-factor authentication.';

  @override
  String get authBlockedCheckStatus => 'Check status';

  @override
  String get authBlockedDeniedNoReason =>
      'Your request was denied. You may submit a new request below.';

  @override
  String get authBlockedApprovedTitle => 'Request approved';

  @override
  String get authBlockedApprovedBody =>
      'An administrator approved your request. Tap Check status to continue.';

  @override
  String get authGroupTokenHelper =>
      'Optional. Paste an invite token to join an existing collection.';

  @override
  String get backupsModule => 'Backups';

  @override
  String get blockedBody =>
      'Your account has been blocked. Submit a request to the administrator to restore access.';

  @override
  String blockedDeniedBody(String reason) {
    return 'Your request was denied: $reason\n\nYou may submit a new request below.';
  }

  @override
  String get blockedDeniedTitle => 'Request denied';

  @override
  String get blockedError =>
      'Hoomi could not submit your request. Check your connection and try again.';

  @override
  String get blockedHeading => 'Account Blocked';

  @override
  String get blockedPendingBody =>
      'Your unblock request is under review. We\'ll notify you once a decision has been made.';

  @override
  String get blockedPendingTitle => 'Request submitted';

  @override
  String get blockedReasonLabel => 'Reason for unblock request';

  @override
  String get blockedReasonRequired => 'Enter a reason before submitting.';

  @override
  String get blockedSubmit => 'Submit Request';

  @override
  String get blockedSubmitting => 'Submitting…';

  @override
  String get blockedSuccessBody =>
      'Your unblock request has been sent. The administrator will review it.';

  @override
  String get blockedSuccessTitle => 'Request submitted';

  @override
  String cachedDataAsOf(String timestamp) {
    return 'Showing cached data — as of $timestamp';
  }

  @override
  String get calendarEmptyBody => 'No events are scheduled for this month';

  @override
  String get calendarEmptyTitle => 'Nothing scheduled';

  @override
  String get calendarEventCompleted => 'Completed';

  @override
  String get calendarEventScheduled => 'Scheduled';

  @override
  String calendarEventsForDay(String date) {
    return 'Events for $date';
  }

  @override
  String get calendarLoadError => 'Couldn\'t load calendar events';

  @override
  String get calendarLoading => 'Loading events';

  @override
  String get calendarModule => 'Calendar';

  @override
  String get calendarSwitchToListView => 'Switch to list view';

  @override
  String get calendarGoToToday => 'Go to today';

  @override
  String get calendarPreviousMonth => 'Previous month';

  @override
  String get calendarNextMonth => 'Next month';

  @override
  String get calendarFilterAll => 'All';

  @override
  String get calendarFilterMaintenance => 'Maintenance';

  @override
  String get calendarFilterSubscriptions => 'Subscriptions';

  @override
  String get calendarFilterWardrobe => 'Wardrobe';

  @override
  String get calendarEventOverdue => 'Overdue';

  @override
  String get calendarEventPlanned => 'Planned';

  @override
  String get calendarWardrobePlanUntitled => 'Planned outfit';

  @override
  String calendarRepeatsEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Repeats every $count days',
      one: 'Repeats daily',
    );
    return '$_temp0';
  }

  @override
  String calendarMonthLoadError(String month) {
    return 'Couldn\'t load events for $month';
  }

  @override
  String calendarEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events',
      one: '1 event',
    );
    return '$_temp0';
  }

  @override
  String calendarNoDayEvents(String date) {
    return 'No events on $date';
  }

  @override
  String get calendarRetry => 'Try again';

  @override
  String get calendarSwitchToMonthView => 'Switch to month view';

  @override
  String get calendarGlassSubtitle => 'Everything that\'s due, from every app';

  @override
  String get calendarDayToday => 'Today';

  @override
  String get calendarDayTomorrow => 'Tomorrow';

  @override
  String calendarMoreEvents(int count) {
    return '+$count';
  }

  @override
  String get cameraPermissionBody =>
      'Hoomi needs camera access to scan codes. Grant permission in Settings.';

  @override
  String get cameraPermissionCta => 'Open Settings';

  @override
  String get cameraPermissionTitle => 'Camera Access Required';

  @override
  String get cancel => 'Cancel';

  @override
  String get categories => 'Categories';

  @override
  String get category => 'Category';

  @override
  String get changeItemPhoto => 'Change Item Photo';

  @override
  String get changePasswordAction => 'Change Password';

  @override
  String get changePasswordError =>
      'Hoomi could not change your password. Check your current password and try again.';

  @override
  String get changePasswordTileLabel => 'Change Password';

  @override
  String get changePasswordTitle => 'Change Password';

  @override
  String get checkServerConnection => 'Check Server Connection';

  @override
  String get choresModule => 'Chores';

  @override
  String get closeAttachments => 'Close Attachments';

  @override
  String get closeScannerSemantic => 'Close scanner';

  @override
  String get collectionCurrencyLabel => 'Currency';

  @override
  String get collectionCurrencyRequired => 'Select a currency.';

  @override
  String get collectionLoadError =>
      'Collection settings could not be loaded. Pull down to retry.';

  @override
  String get collectionNameLabel => 'Collection Name';

  @override
  String get collectionNameRequired => 'Enter a collection name.';

  @override
  String get collectionSaveButton => 'Save';

  @override
  String get collectionSaveSuccess => 'Collection settings saved.';

  @override
  String get collectionSettingsTile => 'Collection';

  @override
  String get collectionSettingsTitle => 'Collection Settings';

  @override
  String get collectionWarrantyDaysRange => 'Enter a number from 0 to 365.';

  @override
  String get collectionsModule => 'Collections';

  @override
  String get currencyAed => 'AED — UAE dirham';

  @override
  String get currencyCny => 'CNY — Chinese yuan';

  @override
  String get currencyEgp => 'EGP — Egyptian pound';

  @override
  String get currencyEur => 'EUR — Euro';

  @override
  String get currencyGbp => 'GBP — British pound';

  @override
  String get currencyInr => 'INR — Indian rupee';

  @override
  String get currencyJpy => 'JPY — Japanese yen';

  @override
  String get currencySar => 'SAR — Saudi riyal';

  @override
  String get currencyTry => 'TRY — Turkish lira';

  @override
  String get currencyUsd => 'USD — US dollar';

  @override
  String get columns => 'Columns';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonBack => 'Back';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonClose => 'Close';

  @override
  String get commonCopied => 'Copied';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonMore => 'More';

  @override
  String get commonOptional => 'optional';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonActionFailed => 'Something went wrong. Try again.';

  @override
  String get commonSave => 'Save';

  @override
  String get conditionFair => 'Fair';

  @override
  String get conditionGood => 'Good';

  @override
  String get conditionHistoryEmptyBody =>
      'Condition changes for this item will appear here when recorded.';

  @override
  String get conditionHistoryEmptyTitle => 'No condition history yet';

  @override
  String get conditionHistoryLoadError =>
      'Hoomi could not load condition history. Check the connection and try again.';

  @override
  String get conditionHistoryReloadAction => 'Reload Condition History';

  @override
  String get conditionNew => 'New';

  @override
  String get conditionPoor => 'Poor';

  @override
  String get confirmNewPasswordLabel => 'Confirm New Password';

  @override
  String get confirmPasswordLabel => 'Confirm Password';

  @override
  String get conflictKindAdditiveMerge => 'Additive merge';

  @override
  String get conflictKindIdempotencyConflict => 'Sync recorded differently';

  @override
  String get conflictKindLocalDeletedServerEdited =>
      'Local deleted, server edited';

  @override
  String get conflictKindLwwLocalNewer => 'Local was newer';

  @override
  String get conflictKindLwwServerNewer => 'Server was newer';

  @override
  String get conflictKindServerDeletedLocalEdited =>
      'Server deleted, local edited';

  @override
  String get conflictResolvedBadge => 'Conflict resolved';

  @override
  String get conflictReviewLocalLabel => 'Local';

  @override
  String get conflictReviewMarkReviewed => 'Mark reviewed';

  @override
  String get conflictReviewOutboxKeyLabel => 'Outbox key';

  @override
  String get conflictReviewResolvedLabel => 'Resolved';

  @override
  String get conflictReviewServerLabel => 'Server';

  @override
  String get conflictReviewSheetEmptyBody =>
      'Sync is up to date. You\'re all caught up.';

  @override
  String get conflictReviewSheetEmptyTitle => 'No unreviewed conflicts';

  @override
  String get conflictReviewSheetError =>
      'Could not load conflicts. Reopen to retry.';

  @override
  String get conflictReviewSheetTitle => 'Conflict review';

  @override
  String get conflictReviewShowMore => 'Show more';

  @override
  String get conflictReviewSnapshotDialogTitle => 'Conflict trace';

  @override
  String get conflictReviewWinnerLabel => 'Winner';

  @override
  String get connected => 'Connected';

  @override
  String get connectionChecking => 'Checking server connection...';

  @override
  String get copyItemLinkTooltip => 'Copy item link';

  @override
  String get couldNotLoadCalendarEvents =>
      'Could not load calendar events. Pull to refresh.';

  @override
  String get couldNotLoadLocation =>
      'Could not load location. Pull to refresh.';

  @override
  String get couldNotLoadTags => 'Could not load tags. Pull to refresh.';

  @override
  String get createAccount => 'Create Account';

  @override
  String get createAccountCta => 'Create Account';

  @override
  String get createdAt => 'Created';

  @override
  String get createSubItemMenuLabel => 'Create Sub-Item';

  @override
  String get currenciesBootstrapErrorBody =>
      'We need to load the currency list before you continue. Check your connection and try again.';

  @override
  String get currenciesBootstrapErrorTitle => 'Could not load currencies';

  @override
  String get currenciesBootstrapLoading => 'Loading currencies...';

  @override
  String get currentPasswordLabel => 'Current Password';

  @override
  String get customFieldsSection => 'Custom Fields';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get dashboard3dPrinting => '3D Printing';

  @override
  String get dashboardComingSoon => 'Coming Soon';

  @override
  String get dashboardError =>
      'Hoomi could not load your dashboard. Check the connection and try again.';

  @override
  String get dashboardGreetingWithoutUser => 'Good morning';

  @override
  String dashboardGreetingWithUser(String firstName) {
    return 'Good morning, $firstName';
  }

  @override
  String get dashboardHomeInventory => 'Home inventory';

  @override
  String get dashboardHomePulse => 'Home Pulse';

  @override
  String get dashboardHeroTotalValue => 'Total value';

  @override
  String dashboardHeroValueCaption(String currency) {
    return 'Sum of purchase prices · $currency';
  }

  @override
  String get dashboardTagsStat => 'Tags';

  @override
  String get dashboardInventorySnapshot => 'Inventory Snapshot';

  @override
  String get dashboardLoading => 'Loading your dashboard...';

  @override
  String get dashboardLocations => 'Locations';

  @override
  String dashboardMaintenanceAlertSemantics(String itemName, String status) {
    return 'Maintenance alert for $itemName. Status: $status.';
  }

  @override
  String get dashboardMaintenanceCostsLabel => 'Maintenance Costs';

  @override
  String get dashboardMaintenanceDue => 'Maintenance Due';

  @override
  String get dashboardMaintenanceEmptyBody =>
      'Items with upcoming maintenance will appear here when they need attention.';

  @override
  String get dashboardMaintenanceEmptyTitle => 'No maintenance due';

  @override
  String get dashboardMaintenanceError =>
      'Maintenance alerts could not load. Try refreshing this section.';

  @override
  String get dashboardMaintenanceRetry => 'Reload Maintenance Alerts';

  @override
  String get dashboardMaintenanceStatusOverdue => 'Overdue';

  @override
  String get dashboardMaintenanceStatusUpcoming => 'Upcoming';

  @override
  String get dashboardMaintenanceTitle => 'Maintenance Alerts';

  @override
  String get dashboardMoreActions => 'More actions';

  @override
  String get dashboardNoActiveShoppingList => 'No active shopping list';

  @override
  String get dashboardPantryExpiryEmpty => 'Nothing expires in the next 7 days';

  @override
  String dashboardShoppingProgress(int checked, int total) {
    return '$checked of $total items checked';
  }

  @override
  String get dashboardShoppingQuickAddHint => 'Add an item…';

  @override
  String dashboardUtilitiesLastReading(String date) {
    return 'Last reading: $date';
  }

  @override
  String get dashboardPantryExpiryTitle => 'Pantry Expiry';

  @override
  String get dashboardPantrySnapshot => 'Pantry Snapshot';

  @override
  String get dashboardPlaceholderBody =>
      'Your home inventory overview will appear here after the dashboard phase.';

  @override
  String get dashboardPlaceholderTitle => 'Dashboard Coming Next';

  @override
  String get dashboardRecentEmptyBody =>
      'New inventory items will appear here after they are added.';

  @override
  String get dashboardRecentEmptyTitle => 'No recent inventory yet';

  @override
  String get dashboardRecentError =>
      'Recent items could not load. Try refreshing this section.';

  @override
  String get dashboardRecentItems => 'Recent Items';

  @override
  String get dashboardRecentRetry => 'Reload Recent Items';

  @override
  String get dashboardRefresh => 'Refresh Dashboard';

  @override
  String get dashboardRefreshing => 'Refreshing dashboard data';

  @override
  String get dashboardSeeAll => 'See all';

  @override
  String get dashboardExpensesLoadError => 'Couldn\'t load your expenses.';

  @override
  String dashboardBudgetUsedSemantics(String name, String percent) {
    return '$name: $percent of budget used';
  }

  @override
  String get dashboardBudgetOverLimit => 'Over budget';

  @override
  String get dashboardBudgetNoProgress => 'Progress unavailable';

  @override
  String dashboardTransactionSemantics(
    String payee,
    String amount,
    String date,
  ) {
    return '$payee, $amount, $date';
  }

  @override
  String dashboardDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String dashboardLowBalanceSemantics(String account, String amount) {
    return '$account: balance $amount';
  }

  @override
  String dashboardWarrantyDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
      zero: 'Expires today',
    );
    return '$_temp0';
  }

  @override
  String get dashboardWarrantyExpired => 'Expired';

  @override
  String get dashboardChartOther => 'Other';

  @override
  String dashboardChartMoreValues(int count) {
    return 'and $count more';
  }

  @override
  String dashboardLentCountSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items lent out',
      one: '1 item lent out',
      zero: 'No items lent out',
    );
    return '$_temp0';
  }

  @override
  String dashboardLentDueBack(String date) {
    return 'Due back $date';
  }

  @override
  String get dashboardMaintenanceNoDate => 'No date';

  @override
  String get dashboardRetry => 'Reload Dashboard';

  @override
  String dashboardShoppingListItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get dashboardStatsError =>
      'Inventory stats could not load. Try refreshing the dashboard.';

  @override
  String get dashboardStatsRetry => 'Reload Dashboard Stats';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardTopValueAssets => 'Top Value Assets';

  @override
  String get dashboardTotalItems => 'Total Items';

  @override
  String get dashboardTotalValue => 'Total Value';

  @override
  String get dashboardUpcomingMaintenanceLabel => 'Upcoming Maintenance';

  @override
  String get dashboardWarrantyPulse => 'Warranty Pulse';

  @override
  String get dashboardWelcomeBack => 'Welcome back';

  @override
  String get days => 'days';

  @override
  String get decreaseQuantityTooltip => 'Decrease quantity';

  @override
  String get delete => 'Delete';

  @override
  String get deleteAttachment => 'Delete Attachment';

  @override
  String get deleteItemAction => 'Delete Item';

  @override
  String get deleteItemBody =>
      'Delete this item from your inventory? This action cannot be undone.';

  @override
  String get deleteItemError => 'Could not delete item';

  @override
  String get deleteItemSuccess => 'Item deleted';

  @override
  String deleteItemTitle(String itemName) {
    return 'Delete $itemName';
  }

  @override
  String get description => 'Description';

  @override
  String get desktopLookupButton => 'Look Up';

  @override
  String get desktopLookupEmptyValidation =>
      'Enter a barcode or QR value to continue.';

  @override
  String get desktopLookupNoMatch => 'No item matched that code.';

  @override
  String get desktopScannerBody =>
      'Use manual lookup on desktop by entering a barcode or QR value.';

  @override
  String get desktopScannerTitle =>
      'Camera scanning is available on mobile devices';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get displayNameLabel => 'Display Name';

  @override
  String get downloadAttachment => 'Download Attachment';

  @override
  String get drawerSubAccounts => 'Accounts';

  @override
  String get drawerSubBudgets => 'Budgets';

  @override
  String get drawerSubCategories => 'Categories';

  @override
  String get drawerSubExpensesSub => 'Expenses';

  @override
  String get drawerSubFormat => 'Format';

  @override
  String get drawerSubLocations => 'Locations';

  @override
  String get drawerSubManufacturers => 'Manufacturers';

  @override
  String get drawerSubMap => 'Map';

  @override
  String get drawerSubMaterials => 'Materials';

  @override
  String get drawerSubOverview => 'Overview';

  @override
  String get drawerSubPrinters => 'Printers';

  @override
  String get drawerSubSettings => 'Settings';

  @override
  String get drawerSubSpools => 'Spools / Bottles';

  @override
  String get drawerSubStatistics => 'Statistics';

  @override
  String get drawerSubSubscriptions => 'Subscriptions';

  @override
  String get drawerSubTags => 'Tags';

  @override
  String get drawerSubTemplates => 'Templates';

  @override
  String get drawerSubTransactions => 'Transactions';

  @override
  String get duplicateItemConfirm => 'Duplicate';

  @override
  String get duplicateItemCopyAttachments => 'Copy attachments';

  @override
  String get duplicateItemCopyChildren => 'Copy sub-items';

  @override
  String get duplicateItemCopyCustomFields => 'Copy custom fields';

  @override
  String get duplicateItemCopyMaintenance => 'Copy maintenance records';

  @override
  String get duplicateItemDialogBody => 'Choose what to copy to the new item.';

  @override
  String get duplicateItemDialogTitle => 'Duplicate Item';

  @override
  String get duplicateItemKeepOriginal => 'Keep original';

  @override
  String get duplicateItemMenuLabel => 'Duplicate Item';

  @override
  String get duplicateItemNameSuffix => 'Name suffix';

  @override
  String get duplicateItemQuantityBehavior => 'Quantity behavior';

  @override
  String get duplicateItemQuantityKeep => 'Keep original quantity';

  @override
  String get duplicateItemQuantityReset => 'Set to 1';

  @override
  String get edit => 'Edit';

  @override
  String get editProfileAction => 'Edit';

  @override
  String get editProfileError =>
      'Hoomi could not update your profile. Check the connection and try again.';

  @override
  String get editProfileTitle => 'Edit Profile';

  @override
  String get email => 'Email';

  @override
  String get emailAddressLabel => 'Email Address';

  @override
  String get emailInvalidFormat => 'Enter a valid email address';

  @override
  String get emptyInventoryScreensBody =>
      'The foundation is ready. Feature screens will appear in the next phases.';

  @override
  String get emptyInventoryScreensTitle => 'No inventory screens yet';

  @override
  String get equipmentModule => 'Equipment';

  @override
  String get error => 'Error';

  @override
  String get expensesAddCategoryCta => 'Add Category';

  @override
  String get expensesAddCategoryTitle => 'Add Category';

  @override
  String get expensesAddCategoryTooltip => 'Add category';

  @override
  String get expensesAddExplorerCta => 'New explorer';

  @override
  String get expensesAddTagCta => 'Add Tag';

  @override
  String get expensesAddTagGroupCta => 'Add Group';

  @override
  String get expensesAddTemplateCta => 'Add Template';

  @override
  String get expensesAddWalletCta => 'Add Wallet';

  @override
  String get expensesAddWalletTitle => 'Add Wallet';

  @override
  String get expensesAddWalletTooltip => 'Add wallet';

  @override
  String get expensesArchivedBadge => 'Archived';

  @override
  String get expensesArchiveWalletBody =>
      'Archived wallets are hidden from active views. You can unarchive at any time.';

  @override
  String get expensesArchiveWalletCancel => 'Keep Wallet';

  @override
  String get expensesArchiveWalletConfirm => 'Archive Wallet';

  @override
  String get expensesArchiveWalletError =>
      'Could not archive wallet. Try again.';

  @override
  String get expensesArchiveWalletTitle => 'Archive wallet?';

  @override
  String get expensesArchiveWalletTooltip => 'Archive wallet';

  @override
  String get expensesBudgetAddTitle => 'New Budget';

  @override
  String get expensesBudgetAlertThresholdHint => 'e.g. 0.75 for 75%';

  @override
  String get expensesBudgetAlertThresholdLabel => 'Alert at';

  @override
  String get expensesBudgetAmountInvalid => 'Enter a valid positive amount';

  @override
  String get expensesBudgetAmountLabel => 'Amount';

  @override
  String get expensesBudgetCategoryLabel => 'Category';

  @override
  String get expensesBudgetCategoryRequired => 'Select a category';

  @override
  String get expensesBudgetCurrencyLabel => 'Currency';

  @override
  String get expensesBudgetDeleteBody =>
      'This will permanently remove the budget.';

  @override
  String get expensesBudgetDeleteCancel => 'Keep';

  @override
  String get expensesBudgetDeleteConfirm => 'Delete';

  @override
  String get expensesBudgetDeletedSuccess => 'Budget deleted';

  @override
  String get expensesBudgetDeleteError => 'Could not delete budget. Try again.';

  @override
  String get expensesBudgetDeleteTitle => 'Delete Budget';

  @override
  String get expensesBudgetEditTitle => 'Edit Budget';

  @override
  String get expensesBudgetEndDateLabel => 'End Date';

  @override
  String get expensesBudgetLimitInvalid => 'Enter a valid positive amount';

  @override
  String get expensesBudgetLimitLabel => 'Spending Limit';

  @override
  String get expensesBudgetLimitRequired => 'Spending limit is required';

  @override
  String get expensesBudgetListEmpty => 'No budgets yet';

  @override
  String get expensesBudgetListEmptyBody =>
      'Create a budget to start tracking your spending.';

  @override
  String get expensesBudgetListLoadError =>
      'Could not load budgets. Try again.';

  @override
  String get expensesBudgetNameLabel => 'Budget Name';

  @override
  String get expensesBudgetNameRequired => 'Name is required';

  @override
  String get expensesBudgetPeriodCustom => 'Custom';

  @override
  String get expensesBudgetPeriodEndLabel => 'Period End (YYYY-MM-DD)';

  @override
  String get expensesBudgetPeriodLabel => 'Period';

  @override
  String get expensesBudgetPeriodMonthly => 'Monthly';

  @override
  String get expensesBudgetPeriodStartLabel => 'Period Start (YYYY-MM-DD)';

  @override
  String get expensesBudgetPeriodWeekly => 'Weekly';

  @override
  String expensesBudgetProgressLabel(String percent) {
    return '$percent% used';
  }

  @override
  String expensesBudgetProgressOf(String current, String limit) {
    return '$current of $limit';
  }

  @override
  String get expensesBudgetRepeatCycleLabel => 'Repeat';

  @override
  String get expensesBudgetRolloverLabel => 'Roll over unused budget';

  @override
  String get expensesBudgetSave => 'Save Budget';

  @override
  String get expensesBudgetSavedSuccess => 'Budget saved';

  @override
  String get expensesBudgetSaveError => 'Could not save budget. Try again.';

  @override
  String get expensesBudgetsEmpty => 'No active budgets.';

  @override
  String get expensesBudgetsManage => 'Manage';

  @override
  String get expensesBudgetStartDateLabel => 'Start Date';

  @override
  String get expensesBudgetsTitle => 'Budgets';

  @override
  String get expensesBudgetTitle => 'Budgets';

  @override
  String get expensesBudgetUpdatedSuccess => 'Budget updated';

  @override
  String get expensesCalculatorConfirm => 'Use Result';

  @override
  String get expensesCalculatorTitle => 'Calculator';

  @override
  String get expensesCategoriesEmpty => 'No categories yet';

  @override
  String get expensesCategoriesEmptyBody =>
      'Add categories to organize your expenses.';

  @override
  String get expensesCategoriesLoadError =>
      'Could not load categories. Try again.';

  @override
  String get expensesCategoriesTitle => 'Categories';

  @override
  String expensesCategoryChildCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subcategories',
      one: '1 subcategory',
    );
    return '$_temp0';
  }

  @override
  String get expensesCategoryColorLabel => 'Color';

  @override
  String get expensesCategoryIconLabel => 'Icon';

  @override
  String get expensesCategoryInvalidParent =>
      'Cannot set this category as its own parent';

  @override
  String get expensesCategoryNameHint => 'e.g. Groceries';

  @override
  String get expensesCategoryNameLabel => 'Name';

  @override
  String get expensesCategoryNameRequired => 'Name is required';

  @override
  String get expensesCategoryNoParent => 'None (top-level)';

  @override
  String get expensesCategoryParentLabel => 'Parent category';

  @override
  String get expensesCategoryReorderEmpty => 'No categories to reorder';

  @override
  String get expensesCategoryReorderTitle => 'Reorder Categories';

  @override
  String get expensesCategoryResetDefaults => 'Reset to defaults';

  @override
  String get expensesCategoryResetDefaultsConfirm =>
      'This will replace all categories with the default set. Continue?';

  @override
  String get expensesCategorySave => 'Save Category';

  @override
  String get expensesCategorySaveChanges => 'Save Changes';

  @override
  String get expensesCategorySavedSuccess => 'Category saved';

  @override
  String get expensesCategorySaveError => 'Could not save category. Try again.';

  @override
  String get expensesCategoryUpdatedSuccess => 'Changes saved';

  @override
  String get expensesDashboardActiveBudgets => 'Budgets';

  @override
  String get expensesDashboardEmpty =>
      'No expenses yet — tap + to add a transaction.';

  @override
  String get expensesDashboardLowestBalance => 'Lowest balance';

  @override
  String get expensesDashboardNetThisMonth => 'This month';

  @override
  String get expensesDashboardRetry => 'Retry';

  @override
  String get expensesDashboardSeeAll => 'See all';

  @override
  String get expensesDashboardTitle => 'Expenses';

  @override
  String get expensesDebtAddTitle => 'New Debt';

  @override
  String get expensesDebtAmountInvalid => 'Enter a valid positive amount';

  @override
  String get expensesDebtAmountLabel => 'Amount';

  @override
  String get expensesDebtAmountRequired => 'Amount is required';

  @override
  String get expensesDebtCounterpartyHint => 'Name of person or organisation';

  @override
  String get expensesDebtCounterpartyLabel => 'Counterparty';

  @override
  String get expensesDebtCounterpartyRequired =>
      'Counterparty name is required';

  @override
  String get expensesDebtCurrencyLabel => 'Currency';

  @override
  String get expensesDebtCurrencyRequired => 'Currency is required';

  @override
  String get expensesDebtDeleteBody =>
      'This will permanently remove the debt record.';

  @override
  String get expensesDebtDeleteConfirm => 'Delete';

  @override
  String get expensesDebtDeletedSuccess => 'Debt deleted';

  @override
  String get expensesDebtDeleteError => 'Could not delete debt. Try again.';

  @override
  String get expensesDebtDeleteTitle => 'Delete Debt';

  @override
  String get expensesDebtDirectionIOwe => 'I Owe';

  @override
  String get expensesDebtDirectionLabel => 'Direction';

  @override
  String get expensesDebtDirectionOwedToMe => 'Owed to Me';

  @override
  String get expensesDebtDueDateLabel => 'Due Date';

  @override
  String get expensesDebtEditTitle => 'Edit Debt';

  @override
  String get expensesDebtListEmpty => 'No debts recorded';

  @override
  String get expensesDebtListEmptyBody => 'Track money you owe or are owed.';

  @override
  String get expensesDebtListLoadError => 'Could not load debts. Try again.';

  @override
  String get expensesDebtNotesLabel => 'Notes';

  @override
  String get expensesDebtSave => 'Save Debt';

  @override
  String get expensesDebtSavedSuccess => 'Debt saved';

  @override
  String get expensesDebtSaveError => 'Could not save debt. Try again.';

  @override
  String get expensesDebtSettleBody =>
      'Confirm that this debt has been settled.';

  @override
  String get expensesDebtSettleCancel => 'Cancel';

  @override
  String get expensesDebtSettleConfirm => 'Settle';

  @override
  String get expensesDebtSettledSuccess => 'Debt marked as settled';

  @override
  String get expensesDebtSettleError => 'Could not settle debt. Try again.';

  @override
  String get expensesDebtSettleTitle => 'Mark as Settled';

  @override
  String get expensesDebtStatusOutstanding => 'Outstanding';

  @override
  String get expensesDebtStatusSettled => 'Settled';

  @override
  String get expensesDebtTitle => 'Debts';

  @override
  String get expensesDebtUpdatedSuccess => 'Debt updated';

  @override
  String get expensesDeleteCategoryBody => 'This cannot be undone.';

  @override
  String get expensesDeleteCategoryBodyWithTransactions =>
      'This cannot be undone. Existing transactions will become uncategorized.';

  @override
  String get expensesDeleteCategoryCancel => 'Keep Category';

  @override
  String get expensesDeleteCategoryConfirm => 'Delete Category';

  @override
  String get expensesDeleteCategoryError =>
      'Could not delete category. Try again.';

  @override
  String get expensesDeleteCategorySuccess => 'Category deleted';

  @override
  String get expensesDeleteCategoryTitle => 'Delete category?';

  @override
  String get expensesDeleteTagCancel => 'Keep Tag';

  @override
  String get expensesDeleteTagConfirm => 'Delete Tag';

  @override
  String get expensesDeleteTagGroupBody =>
      'Tags inside the group will be preserved but orphaned.';

  @override
  String get expensesDeleteTagGroupCancel => 'Keep Group';

  @override
  String get expensesDeleteTagGroupConfirm => 'Delete Group';

  @override
  String get expensesDeleteTagGroupTitle => 'Delete tag group?';

  @override
  String get expensesDeleteTagTitle => 'Delete tag?';

  @override
  String get expensesDeleteWalletBody =>
      'This cannot be undone. All wallet data will be removed.';

  @override
  String get expensesDeleteWalletCancel => 'Keep Wallet';

  @override
  String get expensesDeleteWalletConfirm => 'Delete Wallet';

  @override
  String get expensesDeleteWalletTitle => 'Delete wallet?';

  @override
  String get expensesDeleteWalletTooltip => 'Delete wallet';

  @override
  String get expensesEditCategoryTitle => 'Edit Category';

  @override
  String get expensesEditTemplateCta => 'Edit Template';

  @override
  String get expensesEditWalletTitle => 'Edit Wallet';

  @override
  String get expensesEditWalletTooltip => 'Edit wallet';

  @override
  String get expensesEventAddTitle => 'New Event';

  @override
  String get expensesEventDeleteBody =>
      'This will remove the event. Linked transactions are not deleted.';

  @override
  String get expensesEventDeleteConfirm => 'Delete';

  @override
  String get expensesEventDeletedSuccess => 'Event deleted';

  @override
  String get expensesEventDeleteError => 'Could not delete event. Try again.';

  @override
  String get expensesEventDeleteTitle => 'Delete Event';

  @override
  String get expensesEventDescriptionLabel => 'Description';

  @override
  String get expensesEventEditTitle => 'Edit Event';

  @override
  String get expensesEventEndDateLabel => 'End Date';

  @override
  String get expensesEventLinkedTransactionsEmpty =>
      'No transactions linked yet';

  @override
  String get expensesEventLinkedTransactionsLabel => 'Linked Transactions';

  @override
  String get expensesEventLinkError => 'Could not link transaction. Try again.';

  @override
  String get expensesEventLinkSuccess => 'Transaction linked';

  @override
  String get expensesEventLinkTransactionsDone => 'Done';

  @override
  String get expensesEventLinkTransactionsTitle => 'Link Transactions';

  @override
  String get expensesEventListEmpty => 'No events yet';

  @override
  String get expensesEventListEmptyBody =>
      'Create an event to group related transactions.';

  @override
  String get expensesEventListLoadError => 'Could not load events. Try again.';

  @override
  String get expensesEventNameLabel => 'Event Name';

  @override
  String get expensesEventNameRequired => 'Event name is required';

  @override
  String get expensesEventSave => 'Save Event';

  @override
  String get expensesEventSavedSuccess => 'Event saved';

  @override
  String get expensesEventSaveError => 'Could not save event. Try again.';

  @override
  String get expensesEventStartDateLabel => 'Start Date';

  @override
  String get expensesEventTitle => 'Finance Events';

  @override
  String get expensesEventTotalSpendLabel => 'Total Spend';

  @override
  String get expensesEventUnlinkError =>
      'Could not unlink transaction. Try again.';

  @override
  String get expensesEventUnlinkSuccess => 'Transaction unlinked';

  @override
  String get expensesEventUpdatedSuccess => 'Event updated';

  @override
  String get expensesExchangeRateHistoryCta => 'History';

  @override
  String get expensesExchangeRateHistoryEmpty => 'No history yet';

  @override
  String get expensesExchangeRateHistoryTitle => 'Rate history';

  @override
  String get expensesExchangeRateLoadError => 'Could not load exchange rates.';

  @override
  String get expensesExchangeRateRangeChip1Y => '1Y';

  @override
  String get expensesExchangeRateRangeChip24H => '24H';

  @override
  String get expensesExchangeRateRangeChip30D => '30D';

  @override
  String get expensesExchangeRateRangeChip7D => '7D';

  @override
  String get expensesExchangeRateRangeChip90D => '90D';

  @override
  String get expensesExchangeRateRefreshCta => 'Refresh';

  @override
  String get expensesExchangeRateRefreshError =>
      'Could not refresh from the central-bank feed. Try again later.';

  @override
  String expensesExchangeRateRefreshSuccess(int count, String s) {
    return 'Refreshed from $count source$s';
  }

  @override
  String get expensesExchangeRatesEmpty => 'No exchange rates yet';

  @override
  String get expensesExchangeRatesEmptyBody =>
      'Pull to refresh once you\'ve added accounts in multiple currencies.';

  @override
  String get expensesExchangeRateSetCancel => 'Cancel';

  @override
  String get expensesExchangeRateSetCta => 'Set custom';

  @override
  String get expensesExchangeRateSetDialogTitle => 'Set custom rate';

  @override
  String get expensesExchangeRateSetFromLabel => 'From';

  @override
  String get expensesExchangeRateSetRateHint => 'e.g. 1.10';

  @override
  String get expensesExchangeRateSetRateLabel => 'Rate';

  @override
  String get expensesExchangeRateSetRequired =>
      'From, to, and rate are required.';

  @override
  String get expensesExchangeRateSetSave => 'Save';

  @override
  String get expensesExchangeRateSetSaved => 'Custom rate saved';

  @override
  String get expensesExchangeRateSetSaveError =>
      'Could not save the custom rate.';

  @override
  String get expensesExchangeRateSetToLabel => 'To';

  @override
  String get expensesExchangeRateSourceCustom => 'Custom';

  @override
  String get expensesExchangeRatesTitle => 'Exchange Rates';

  @override
  String get expensesExplorerCancel => 'Cancel';

  @override
  String get expensesExplorerChartTypeAsset => 'Asset trends';

  @override
  String get expensesExplorerChartTypeCategory => 'Category breakdown';

  @override
  String get expensesExplorerChartTypeHeatmap => 'Activity heatmap';

  @override
  String get expensesExplorerChartTypeLabel => 'Chart type';

  @override
  String get expensesExplorerChartTypeSankey => 'Income → expense flow';

  @override
  String get expensesExplorerChartTypeTrend => 'Monthly trend';

  @override
  String get expensesExplorerDeleteConfirmBody =>
      'This will permanently remove the explorer and its results.';

  @override
  String get expensesExplorerDeleteConfirmTitle => 'Delete explorer?';

  @override
  String get expensesExplorerDeleteCta => 'Delete';

  @override
  String get expensesExplorerDescriptionLabel => 'Description (optional)';

  @override
  String get expensesExplorerDisplayOrderLabel => 'Display order';

  @override
  String get expensesExplorerEndTimeLabel => 'End date';

  @override
  String get expensesExplorerFavoriteLabel => 'Mark as favorite';

  @override
  String get expensesExplorerFormCreateTitle => 'New explorer';

  @override
  String get expensesExplorerFormEditTitle => 'Edit explorer';

  @override
  String get expensesExplorerNameLabel => 'Name';

  @override
  String get expensesExplorerPinnedLabel => 'Pin to top';

  @override
  String get expensesExplorerResultsColumnCount => 'Count';

  @override
  String get expensesExplorerResultsColumnDimension => 'Dimension';

  @override
  String get expensesExplorerResultsColumnExpense => 'Expense';

  @override
  String get expensesExplorerResultsColumnIncome => 'Income';

  @override
  String get expensesExplorerResultsColumnNet => 'Net';

  @override
  String get expensesExplorerResultsEmpty => 'No results yet';

  @override
  String get expensesExplorerResultsEmptyBody =>
      'Re-run this explorer to populate rows.';

  @override
  String get expensesExplorerResultsLoadError => 'Could not load results.';

  @override
  String get expensesExplorerResultsRerun => 'Re-run';

  @override
  String get expensesExplorerResultsTitle => 'Explorer results';

  @override
  String get expensesExplorerSave => 'Save';

  @override
  String get expensesExplorerSaveError => 'Could not save the explorer.';

  @override
  String get expensesExplorersEmpty => 'No explorers yet';

  @override
  String get expensesExplorersEmptyBody =>
      'Save a statistics query as an explorer and re-run it any time from here.';

  @override
  String get expensesExplorersLoadError => 'Could not load explorers.';

  @override
  String get expensesExplorerStartTimeLabel => 'Start date';

  @override
  String get expensesExplorersTitle => 'Explorers';

  @override
  String get expensesExplorerTypeLabel => 'Transaction type';

  @override
  String get expensesFormatCalendarGregorian => 'Gregorian';

  @override
  String get expensesFormatCalendarJalali => 'Jalali';

  @override
  String get expensesFormatCalendarLabel => 'Calendar system';

  @override
  String get expensesFormatCalendarLunar => 'Lunar annotation';

  @override
  String get expensesFormatDateFormatHelper => 'e.g. yyyy-MM-dd, dd/MM/yyyy';

  @override
  String get expensesFormatDateFormatLabel => 'Date format';

  @override
  String get expensesFormatDateSection => 'Date & time';

  @override
  String get expensesFormatDecimalPrecisionLabel => 'Decimal precision';

  @override
  String get expensesFormatFirstDayLabel => 'First day of the week';

  @override
  String get expensesFormatFirstDayMonday => 'Monday';

  @override
  String get expensesFormatFirstDaySunday => 'Sunday';

  @override
  String get expensesFormatFiscalYearNone => 'Not set';

  @override
  String get expensesFormatFiscalYearSection => 'Fiscal year';

  @override
  String get expensesFormatFiscalYearStartLabel => 'Fiscal year start month';

  @override
  String get expensesFormatFiscalYearLabel => 'Fiscal';

  @override
  String get expensesClustersTitle => 'Merchant clusters';

  @override
  String get expensesClustersEmpty => 'No clusters awaiting review.';

  @override
  String get expensesClustersStatusFilter => 'Status';

  @override
  String get expensesClusterAcceptTitle => 'Accept cluster';

  @override
  String get expensesClusterAcceptCanonicalNameLabel => 'Canonical name';

  @override
  String get expensesClusterAcceptCanonicalNameRequired =>
      'Canonical name is required';

  @override
  String get expensesClusterAcceptCategoryOptional => 'Category id (optional)';

  @override
  String expensesClusterMembers(int memberCount, int transactionCount) {
    return '$memberCount members · $transactionCount transactions';
  }

  @override
  String get expensesClusterAlreadyProcessed =>
      'This cluster has already been processed.';

  @override
  String get expensesClusterNotFound => 'Cluster not found.';

  @override
  String get expensesNormalizationRulesTitle => 'Normalization rules';

  @override
  String get expensesNormalizationRulesEmpty => 'No normalization rules yet.';

  @override
  String get expensesNormalizationRulesActiveToggle => 'Active';

  @override
  String get expensesNormalizationRulesColPattern => 'Source pattern';

  @override
  String get expensesNormalizationRulesColReplacement => 'Replacement';

  @override
  String get expensesNormalizationRulesColTarget => 'Target field';

  @override
  String get expensesEnvelopesTitle => 'Envelopes';

  @override
  String moneyCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
      zero: 'No categories',
    );
    return '$_temp0';
  }

  @override
  String moneyEnvelopesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count envelopes',
      one: '1 envelope',
      zero: 'No envelopes',
    );
    return '$_temp0';
  }

  @override
  String moneyTagsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '1 group',
      zero: 'No groups',
    );
    return '$_temp0';
  }

  @override
  String get expensesEnvelopesEmpty =>
      'No envelopes yet. Create one to start budgeting.';

  @override
  String get expensesEnvelopesAdd => 'New envelope';

  @override
  String get expensesEnvelopeStatusFilter => 'Status';

  @override
  String get expensesEnvelopeShowArchived => 'View archived';

  @override
  String get expensesEnvelopeKindGoal => 'Goal';

  @override
  String get expensesEnvelopeKindExpense => 'Expense';

  @override
  String get expensesEnvelopeCadenceMonthly => 'Monthly';

  @override
  String get expensesEnvelopeCadenceBiweekly => 'Bi-weekly';

  @override
  String get expensesEnvelopeCadenceWeekly => 'Weekly';

  @override
  String get expensesEnvelopeFormNameLabel => 'Name';

  @override
  String get expensesEnvelopeFormTargetLabel => 'Target amount (cents)';

  @override
  String get expensesEnvelopeFormCurrencyLabel => 'Currency (ISO 4217)';

  @override
  String get expensesEnvelopeFormFundingAccountLabel => 'Funding account id';

  @override
  String get expensesEnvelopeFormDueDateLabel => 'Due date';

  @override
  String get expensesEnvelopeFormRolloverLabel => 'Roll over surplus';

  @override
  String get expensesEnvelopeFormNotesLabel => 'Notes';

  @override
  String get expensesEnvelopeFormValidationRequired => 'Required';

  @override
  String get expensesEnvelopeForecastTitle => 'Forecast';

  @override
  String get expensesEnvelopeForecastBehind => 'Behind';

  @override
  String get expensesEnvelopeForecastOnTrack => 'On track';

  @override
  String get expensesEnvelopeForecastAhead => 'Ahead';

  @override
  String get expensesEnvelopeFundingEventsTitle => 'Funding events';

  @override
  String get expensesEnvelopeFundingEventApplied => 'Applied';

  @override
  String get expensesEnvelopeFundingEventSkipped => 'Skipped';

  @override
  String get expensesEnvelopeFundingEventPending => 'Pending';

  @override
  String get expensesEnvelopeArchiveTitle => 'Archive envelope';

  @override
  String get expensesEnvelopeArchiveBody =>
      'This is a one-way soft archive. The envelope will be hidden from the default list.';

  @override
  String get expensesEnvelopeCurrentBalance => 'Current balance';

  @override
  String get expensesEnvelopeTargetAmount => 'Target';

  @override
  String get expensesEnvelopeSavedSuccess => 'Envelope saved';

  @override
  String get expensesEnvelopeArchivedSuccess => 'Envelope archived';

  @override
  String get expensesFormatLoadError => 'Could not load format preferences.';

  @override
  String get expensesFormatNegativeFormatLabel => 'Negative format';

  @override
  String get expensesFormatNegativeMinus => '-10';

  @override
  String get expensesFormatNegativeNone => '10';

  @override
  String get expensesFormatNegativeParens => '(10)';

  @override
  String get expensesFormatNumberFormatHelper => 'e.g. 1,234.56 or 1.234,56';

  @override
  String get expensesFormatNumberFormatLabel => 'Number format';

  @override
  String get expensesFormatNumberSection => 'Numbers';

  @override
  String get expensesFormatSavedSuccess => 'Format preferences saved';

  @override
  String get expensesFormatSaveError => 'Could not save format preferences.';

  @override
  String get expensesFormatTime12h => '12-hour';

  @override
  String get expensesFormatTime24h => '24-hour';

  @override
  String get expensesFormatTimeFormatLabel => 'Time format';

  @override
  String get expensesFormatTitle => 'Format preferences';

  @override
  String get expensesFormatSubtitle =>
      'Customize date, time, number, and fiscal year formatting for your group.';

  @override
  String get expensesFormatPreviewSection => 'Live format preview';

  @override
  String get expensesFormatPreviewSubtitle =>
      'Sample display of your current formatting preferences';

  @override
  String get expensesFormatPreviewDate => 'Sample date';

  @override
  String get expensesFormatPreviewTime => 'Sample time';

  @override
  String get expensesFormatPreviewNumber => 'Sample number';

  @override
  String get expensesFormatPreviewNegative => 'Sample negative';

  @override
  String get expensesFormatReset => 'Reset draft';

  @override
  String get expensesFormatPresetsLabel => 'Common presets';

  @override
  String get expensesFormatRetry => 'Retry';

  @override
  String get expensesFormatMonthJan => 'January (1)';

  @override
  String get expensesFormatMonthFeb => 'February (2)';

  @override
  String get expensesFormatMonthMar => 'March (3)';

  @override
  String get expensesFormatMonthApr => 'April (4)';

  @override
  String get expensesFormatMonthMay => 'May (5)';

  @override
  String get expensesFormatMonthJun => 'June (6)';

  @override
  String get expensesFormatMonthJul => 'July (7)';

  @override
  String get expensesFormatMonthAug => 'August (8)';

  @override
  String get expensesFormatMonthSep => 'September (9)';

  @override
  String get expensesFormatMonthOct => 'October (10)';

  @override
  String get expensesFormatMonthNov => 'November (11)';

  @override
  String get expensesFormatMonthDec => 'December (12)';

  @override
  String get expensesSettingsTitle => 'Settings';

  @override
  String get expensesSettingsTabTags => 'Tags';

  @override
  String get expensesSettingsTabTemplates => 'Templates';

  @override
  String get expensesSettingsTabExchangeRates => 'Exchange rates';

  @override
  String get expensesSettingsTabExplorer => 'Explorer';

  @override
  String get expensesSettingsTabImport => 'Import';

  @override
  String get expensesSettingsTabPreferences => 'Preferences';

  @override
  String get expensesSettingsSaveCta => 'Save';

  @override
  String get expensesImportAccountIdLabel => 'Account id';

  @override
  String get expensesImportBatchesEmpty => 'No import batches yet.';

  @override
  String get expensesImportBatchesLoadError => 'Could not load import batches.';

  @override
  String get expensesImportConfirmError => 'Could not commit the import.';

  @override
  String get expensesImportEmptyPreview =>
      'No preview yet. Pick a file and tap Preview.';

  @override
  String get expensesImportFormatLabel => 'Format';

  @override
  String get expensesImportPickFile => 'Choose file';

  @override
  String get expensesImportPickFileHint =>
      'Pick a CSV / OFX / QIF file from your device.';

  @override
  String get expensesImportPreviewError => 'Could not preview the file.';

  @override
  String expensesImportResultSummary(
    Object failed,
    Object inserted,
    Object skipped,
  ) {
    return 'Imported $inserted, skipped $skipped, failed $failed';
  }

  @override
  String get expensesImportJobQueued => 'Import queued';

  @override
  String get expensesImportJobProcessing => 'Processing…';

  @override
  String get expensesImportJobCompleted => 'Import complete';

  @override
  String get expensesImportJobFailed => 'Import failed';

  @override
  String get expensesImportJobCancelled => 'Import cancelled';

  @override
  String get expensesImportJobStalled =>
      'Import stalled — server not making progress. Try retry.';

  @override
  String get expensesImportJobRetry => 'Retry';

  @override
  String expensesImportJobProgress(
    int rowsProcessed,
    int totalRows,
    int inserted,
    int skipped,
    int failed,
  ) {
    return 'Processed $rowsProcessed/$totalRows · inserted $inserted, skipped $skipped, failed $failed';
  }

  @override
  String get expensesImportRollback => 'Rollback';

  @override
  String get expensesImportRollbackConfirm => 'Rollback this import batch?';

  @override
  String expensesImportRollbackDone(Object count) {
    return 'Rolled back $count transaction(s).';
  }

  @override
  String get expensesImportRuleCancel => 'Cancel';

  @override
  String get expensesImportRuleCategoryLabel => 'Category id (optional)';

  @override
  String get expensesImportRuleDelete => 'Delete';

  @override
  String get expensesImportRuleDeleted => 'Rule deleted';

  @override
  String get expensesImportRuleEdit => 'Edit rule';

  @override
  String get expensesImportRuleNew => 'New rule';

  @override
  String get expensesImportRulePatternHint => 'e.g. *amazon*';

  @override
  String get expensesImportRulePatternLabel => 'Payee pattern';

  @override
  String get expensesImportRulePriorityLabel => 'Priority';

  @override
  String get expensesImportRuleSave => 'Save';

  @override
  String get expensesImportRuleSaved => 'Rule saved';

  @override
  String get expensesImportRuleSaveError => 'Could not save the rule.';

  @override
  String get expensesImportRulesEmpty => 'No import rules yet.';

  @override
  String get expensesImportRulesLoadError => 'Could not load import rules.';

  @override
  String get expensesImportRunConfirm => 'Confirm import';

  @override
  String get expensesImportRunPreview => 'Preview';

  @override
  String get expensesImportTabBatches => 'Batches';

  @override
  String get expensesImportTabPreview => 'Preview';

  @override
  String get expensesImportTabRules => 'Rules';

  @override
  String get expensesImportTabClusters => 'Clusters';

  @override
  String get expensesImportClustersHeading => 'Pending merchant clusters';

  @override
  String get expensesImportClustersDescription =>
      'Each summary groups similar merchant descriptions. Accept to promote one to a normalization rule, or reject to keep the originals as-is.';

  @override
  String get expensesImportClustersStatusPending => 'Pending';

  @override
  String get expensesImportClustersStatusAccepted => 'Accepted';

  @override
  String get expensesImportClustersStatusRejected => 'Rejected';

  @override
  String get expensesImportClustersAccept => 'Accept';

  @override
  String get expensesImportClustersReject => 'Reject';

  @override
  String get expensesImportClustersNoCanonical => '(no canonical suggestion)';

  @override
  String get expensesImportClustersMembers => 'members';

  @override
  String get expensesImportNormalizationRulesHeading =>
      'Active normalization rules';

  @override
  String get expensesImportNormalizationRulesDescription =>
      'Rules promoted from accepted clusters. Each one rewrites the merchant column for every retained member of the originating batch.';

  @override
  String get expensesImportNormalizationRulesEmpty =>
      'No normalization rules yet. Accept a cluster to create one.';

  @override
  String get expensesImportClusterAcceptSuccess =>
      'Cluster accepted — normalization rule created.';

  @override
  String get expensesImportClusterRejectSuccess =>
      'Cluster rejected — no normalization rule was created.';

  @override
  String get expensesImportTemplateDownload => 'Download CSV template';

  @override
  String get expensesImportTitle => 'Import';

  @override
  String get expensesImportSubtitle =>
      'Import transactions from CSV, OFX, or QIF files, manage batches, and configure payee rules.';

  @override
  String expensesImportPreviewSummary(int totalRows, int showingRows) {
    return 'Total: $totalRows · Showing $showingRows';
  }

  @override
  String get expensesImportColumnDate => 'Date';

  @override
  String get expensesImportColumnAmount => 'Amount';

  @override
  String get expensesImportColumnCurrency => 'Cur';

  @override
  String get expensesImportColumnDescription => 'Description';

  @override
  String get expensesImportColumnType => 'Type';

  @override
  String get expensesImportColumnCategory => 'Category';

  @override
  String get expensesImportBatchStatusCompleted => 'Completed';

  @override
  String expensesImportBatchDetails(
    String format,
    int rowCount,
    String importedAt,
  ) {
    return '$format · $rowCount rows · $importedAt';
  }

  @override
  String get expensesImportRuleDeleteConfirmTitle => 'Delete this rule?';

  @override
  String get expensesImportRuleDeleteConfirmBody =>
      'This rule will be permanently deleted and will no longer apply to future imports.';

  @override
  String expensesImportRuleDetails(String category, int priority) {
    return 'Category: $category · Priority $priority';
  }

  @override
  String expensesImportTemplateReady(int length) {
    return 'Template ready ($length chars)';
  }

  @override
  String get expensesImportTemplateEmpty => 'Empty template';

  @override
  String get expensesImportRollbackSuccess => 'Import batch rolled back';

  @override
  String get expensesImportDismiss => 'Dismiss';

  @override
  String get expensesImportRetry => 'Retry';

  @override
  String get expensesSettingsSubtitle =>
      'Configure expense tags, templates, exchange rates, explorers, and import options.';

  @override
  String get expensesLowBalanceTitle => 'Low balance';

  @override
  String get expensesMapLoadError => 'Could not load map points.';

  @override
  String get expensesMapOpenExternal => 'Open in OpenStreetMap';

  @override
  String get expensesMapPointsEmpty => 'No geolocated transactions yet.';

  @override
  String get expensesMapTitle => 'Map view';

  @override
  String get expensesMcpCapabilitiesSection => 'Capabilities';

  @override
  String get expensesMcpConnectHelpBody =>
      'Send JSON-RPC 2.0 POST requests to the endpoint below with your bearer token in the Authorization header. Use method \'tools/list\' to discover available tools, then \'tools/call\' to invoke one.';

  @override
  String get expensesMcpCopyEndpoint => 'Copy endpoint';

  @override
  String get expensesMcpEndpointSection => 'Endpoint';

  @override
  String get expensesMcpHowToConnectSection => 'How to connect';

  @override
  String get expensesMcpNoTools => 'No tools reported by the server.';

  @override
  String get expensesMcpProtocolSection => 'Protocol';

  @override
  String get expensesMcpProtocolVersion => 'JSON-RPC version';

  @override
  String get expensesMcpSampleRequest => 'Sample request';

  @override
  String get expensesMcpTitle => 'MCP (AI assistants)';

  @override
  String get expensesModule => 'Expenses';

  @override
  String get expensesPictureDeleteBody =>
      'This picture will be permanently deleted.';

  @override
  String get expensesPictureDeleteCancel => 'Cancel';

  @override
  String get expensesPictureDeleteConfirm => 'Delete';

  @override
  String get expensesPictureDeleteError =>
      'Could not delete picture. Try again.';

  @override
  String get expensesPictureDeleteTitle => 'Remove Picture';

  @override
  String get expensesPicturesAddCamera => 'Take Photo';

  @override
  String get expensesPicturesAddGallery => 'Add from Gallery';

  @override
  String get expensesPicturesEmpty => 'No pictures yet';

  @override
  String get expensesPicturesLoadError => 'Could not load pictures. Try again.';

  @override
  String get expensesPicturesTitle => 'Pictures';

  @override
  String get expensesPictureUploadError =>
      'Could not upload picture. Try again.';

  @override
  String get expensesReceiptScan => 'Scan Receipt';

  @override
  String get expensesReceiptScanError => 'Could not read receipt. Try again.';

  @override
  String get expensesReceiptScanned => 'Receipt fields prefilled';

  @override
  String get expensesReceiptScanning => 'Reading receipt…';

  @override
  String get expensesRecentEmpty => 'No transactions yet.';

  @override
  String get expensesRecentTitle => 'Recent';

  @override
  String get expensesRecurringAddTitle => 'New Rule';

  @override
  String get expensesRecurringAmountInvalid => 'Enter a valid positive amount';

  @override
  String get expensesRecurringAmountLabel => 'Amount';

  @override
  String get expensesRecurringAmountRequired => 'Amount is required';

  @override
  String get expensesRecurringCategoryLabel => 'Category';

  @override
  String get expensesRecurringDeleteBody =>
      'This will remove the recurring rule permanently.';

  @override
  String get expensesRecurringDeleteConfirm => 'Delete';

  @override
  String get expensesRecurringDeletedSuccess => 'Rule deleted';

  @override
  String get expensesRecurringDeleteError =>
      'Could not delete rule. Try again.';

  @override
  String get expensesRecurringDeleteTitle => 'Delete Rule';

  @override
  String get expensesRecurringEditTitle => 'Edit Rule';

  @override
  String get expensesRecurringListEmpty => 'No recurring rules yet';

  @override
  String get expensesRecurringListEmptyBody =>
      'Set up a rule to auto-post transactions on a schedule.';

  @override
  String get expensesRecurringListLoadError =>
      'Could not load recurring rules. Try again.';

  @override
  String get expensesRecurringNextRunLabel => 'Next Run';

  @override
  String get expensesRecurringNotesLabel => 'Notes';

  @override
  String get expensesRecurringPause => 'Pause';

  @override
  String get expensesRecurringPausedSuccess => 'Rule paused';

  @override
  String get expensesRecurringPauseError =>
      'Could not update rule status. Try again.';

  @override
  String get expensesRecurringPayeeLabel => 'Payee';

  @override
  String get expensesRecurringResume => 'Resume';

  @override
  String get expensesRecurringResumedSuccess => 'Rule resumed';

  @override
  String get expensesRecurringSave => 'Save Rule';

  @override
  String get expensesRecurringSavedSuccess => 'Rule saved';

  @override
  String get expensesRecurringSaveError => 'Could not save rule. Try again.';

  @override
  String get expensesRecurringScheduleDaily => 'Daily';

  @override
  String get expensesRecurringScheduleLabel => 'Schedule';

  @override
  String get expensesRecurringScheduleMonthly => 'Monthly';

  @override
  String get expensesRecurringScheduleWeekly => 'Weekly';

  @override
  String get expensesRecurringScheduleYearly => 'Yearly';

  @override
  String get expensesRecurringStatusActive => 'Active';

  @override
  String get expensesRecurringStatusPaused => 'Paused';

  @override
  String get expensesRecurringTitle => 'Recurring Rules';

  @override
  String get expensesRecurringTypeLabel => 'Transaction Type';

  @override
  String get expensesRecurringUpdatedSuccess => 'Rule updated';

  @override
  String get expensesRecurringWalletLabel => 'Wallet';

  @override
  String get expensesRecurringWalletRequired => 'Select a wallet';

  @override
  String get expensesStatisticsAmountsEmpty =>
      'No amount data for this filter.';

  @override
  String get expensesStatisticsAmountsTitle => 'Amounts';

  @override
  String get expensesStatisticsAssetTrendsEmpty =>
      'No asset-trend data for this filter.';

  @override
  String get expensesStatisticsAssetTrendsTitle => 'Asset trends';

  @override
  String get expensesStatisticsCategoriesEmpty =>
      'No category data for this filter.';

  @override
  String get expensesStatisticsCategoriesTitle => 'By category';

  @override
  String get expensesStatisticsGroupByAccount => 'By account';

  @override
  String get expensesStatisticsGroupByCategory => 'By category';

  @override
  String get expensesStatisticsGroupByTag => 'By tag';

  @override
  String get expensesStatisticsHeatmapEmpty =>
      'No activity data for this filter.';

  @override
  String get expensesStatisticsHeatmapTitle => 'Activity heatmap';

  @override
  String get expensesStatisticsLoadError => 'Could not load statistics.';

  @override
  String get expensesStatisticsMonthlyEmpty =>
      'No monthly data for this filter.';

  @override
  String get expensesStatisticsMonthlyLegendExpense => 'Expense';

  @override
  String get expensesStatisticsMonthlyLegendIncome => 'Income';

  @override
  String get expensesStatisticsMonthlyTitle => 'Monthly trend';

  @override
  String get expensesStatisticsSankeyEmpty => 'No flow data for this filter.';

  @override
  String get expensesStatisticsSankeyTitle => 'Income → expense flow';

  @override
  String get expensesStatisticsTitle => 'Statistics';

  @override
  String get expensesStatisticsTypeAll => 'All types';

  @override
  String get expensesStatisticsTypeExpense => 'Expenses';

  @override
  String get expensesStatisticsTypeIncome => 'Income';

  @override
  String get expensesStatisticsTypeTransfer => 'Transfers';

  @override
  String get expensesTagColorLabel => 'Color';

  @override
  String expensesTagCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tags',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String get expensesTagGroupNameLabel => 'Group name';

  @override
  String get expensesTagGroupNameRequired => 'Group name is required';

  @override
  String get expensesTagGroupSaved => 'Tag group saved';

  @override
  String get expensesTagGroupSaveError =>
      'Could not save tag group. Try again.';

  @override
  String get expensesTagGroupsEmpty => 'No tag groups yet';

  @override
  String get expensesTagGroupsEmptyBody =>
      'Group related tags together for easier filtering.';

  @override
  String get expensesTagGroupsLoadError =>
      'Could not load tag groups. Try again.';

  @override
  String get expensesTagGroupsTitle => 'Tag Groups';

  @override
  String get expensesTagNameLabel => 'Tag name';

  @override
  String get expensesTagNameRequired => 'Tag name is required';

  @override
  String get expensesTagSaved => 'Tag saved';

  @override
  String get expensesTagSaveError => 'Could not save tag. Try again.';

  @override
  String get expensesTagsEmpty => 'No tags yet';

  @override
  String get expensesTagsEmptyBody =>
      'Add tags to organize and filter your transactions.';

  @override
  String get expensesTagsLoadError => 'Could not load tags. Try again.';

  @override
  String get expensesTagsTitle => 'Tags';

  @override
  String get expensesTemplateAmountLabel => 'Amount';

  @override
  String get expensesTemplateCommentLabel => 'Comment';

  @override
  String get expensesTemplateDeleteCancel => 'Cancel';

  @override
  String get expensesTemplateDeleteConfirm => 'Delete';

  @override
  String get expensesTemplateDeleteTitle => 'Delete template?';

  @override
  String expensesTemplateIntervalLabel(String unit) {
    return 'Every N $unit';
  }

  @override
  String get expensesTemplateLoadError =>
      'Could not load templates. Try again.';

  @override
  String get expensesTemplateMatchEmpty => 'No templates match';

  @override
  String get expensesTemplateMatchHint => 'Paste a payee or description';

  @override
  String get expensesTemplateMatchLoadError => 'Could not search templates.';

  @override
  String get expensesTemplateMatchTitle => 'Match Template';

  @override
  String get expensesTemplateNameLabel => 'Template name';

  @override
  String get expensesTemplateNameRequired => 'Template name is required';

  @override
  String get expensesTemplateSave => 'Save Template';

  @override
  String get expensesTemplateSaved => 'Template saved';

  @override
  String get expensesTemplateSaveError => 'Could not save template. Try again.';

  @override
  String get expensesTemplateScheduleLabel => 'Schedule';

  @override
  String get expensesTemplatesEmpty => 'No templates yet';

  @override
  String get expensesTemplatesEmptyBody =>
      'Templates autofill transactions for recurring payees like rent or salary.';

  @override
  String get expensesTemplatesTitle => 'Templates';

  @override
  String get expensesTransactionAddTitle => 'Add Transaction';

  @override
  String get expensesTransactionAmountInvalid =>
      'Enter a valid positive amount';

  @override
  String get expensesTransactionAmountLabel => 'Amount';

  @override
  String get expensesTransactionAmountRequired => 'Amount is required';

  @override
  String get expensesTransactionAttachmentDeleteConfirm => 'Remove Attachment';

  @override
  String get expensesTransactionAttachmentLabel => 'Attachment';

  @override
  String get expensesTransactionAttachmentPickCamera => 'Take Photo';

  @override
  String get expensesTransactionAttachmentPickFile => 'Pick Document';

  @override
  String get expensesTransactionAttachmentPickImage => 'Pick from Gallery';

  @override
  String get expensesTransactionAttachmentUploadError =>
      'Could not upload attachment. Try again.';

  @override
  String get expensesTransactionAttachmentUploading => 'Uploading receipt…';

  @override
  String get expensesTransactionCategoryLabel => 'Category';

  @override
  String get expensesTransactionCategoryOptional => 'Category (optional)';

  @override
  String get expensesTransactionDateLabel => 'Date';

  @override
  String get expensesTransactionDeleteBody =>
      'This will permanently remove the transaction.';

  @override
  String get expensesTransactionDeleteCancel => 'Keep';

  @override
  String get expensesTransactionDeleteConfirm => 'Delete';

  @override
  String get expensesTransactionDeletedSuccess => 'Transaction deleted';

  @override
  String get expensesTransactionDeleteError =>
      'Could not delete transaction. Try again.';

  @override
  String get expensesTransactionDeleteTitle => 'Delete Transaction';

  @override
  String get expensesTransactionDestWalletLabel => 'Destination Wallet';

  @override
  String get expensesTransactionDestWalletRequired =>
      'Select a destination wallet';

  @override
  String get expensesTransactionDetailTitle => 'Transaction Detail';

  @override
  String get txDetailDetails => 'Details';

  @override
  String get txDetailPaidFrom => 'Paid from';

  @override
  String get txDetailPaidInto => 'Paid into';

  @override
  String get txDetailBudget => 'Budget';

  @override
  String get txDetailReceipt => 'Receipt';

  @override
  String get txDetailReceiptEmpty =>
      'Photograph a receipt or add one from your gallery';

  @override
  String get txDetailNote => 'Note';

  @override
  String get txDetailNoteSave => 'Save note';

  @override
  String get txDetailNoteSaved => 'Note saved';

  @override
  String get txDetailNoteTooLong => 'Keep the note to 255 characters or fewer.';

  @override
  String get expensesTransactionEditTitle => 'Edit Transaction';

  @override
  String get expensesTransactionFxAddTitle => 'Cross-Currency Transfer';

  @override
  String get expensesTransactionFxDestAmount => 'Destination Amount';

  @override
  String expensesTransactionFxRateDisplay(
    String source,
    String rate,
    String dest,
  ) {
    return '1 $source = $rate $dest';
  }

  @override
  String get expensesTransactionFxRateHint => 'e.g. 3.67';

  @override
  String get expensesTransactionFxRateInvalid => 'Enter a valid positive rate';

  @override
  String get expensesTransactionFxRateLabel => 'FX Rate';

  @override
  String get expensesTransactionFxRateRequired => 'FX rate is required';

  @override
  String get expensesTransactionFxSave => 'Create FX Transfer';

  @override
  String get expensesTransactionFxSavedSuccess => 'FX transfer created';

  @override
  String get expensesTransactionFxSaveError =>
      'Could not create FX transfer. Try again.';

  @override
  String get expensesTransactionFxSourceAmount => 'Source Amount';

  @override
  String get expensesTransactionListEmpty => 'No transactions yet';

  @override
  String get expensesTransactionListEmptyBody =>
      'Record your first transaction to get started.';

  @override
  String get expensesTransactionListLoadError =>
      'Could not load transactions. Try again.';

  @override
  String get expensesTransactionLoadError =>
      'Could not load transaction. Try again.';

  @override
  String get expensesTransactionNotesHint => 'Optional notes';

  @override
  String get expensesTransactionNotesLabel => 'Notes';

  @override
  String get expensesTransactionPayeeHint => 'Who paid or received?';

  @override
  String get expensesTransactionPayeeLabel => 'Payee';

  @override
  String get expensesTransactionSave => 'Save Transaction';

  @override
  String get expensesTransactionSaveChanges => 'Save Changes';

  @override
  String get expensesTransactionSavedSuccess => 'Transaction saved';

  @override
  String get expensesTransactionSaveError =>
      'Could not save transaction. Try again.';

  @override
  String get expensesTransactionsTitle => 'All Transactions';

  @override
  String get expensesTransactionTitle => 'Transactions';

  @override
  String get expensesTransactionToday => 'Today';

  @override
  String get expensesTransactionTypeExpense => 'Expense';

  @override
  String get expensesTransactionTypeFxTransfer => 'FX Transfer';

  @override
  String get expensesTransactionTypeIncome => 'Income';

  @override
  String get expensesTransactionTypeLabel => 'Type';

  @override
  String get expensesTransactionTypeModifyBalance => 'Modify balance';

  @override
  String get expensesTransactionTypeLockedHint => 'Locked while editing';

  @override
  String get expensesTransactionTypeTransfer => 'Transfer';

  @override
  String get expensesTransactionUpdatedSuccess => 'Changes saved';

  @override
  String get expensesTransactionViewTransactions => 'View Transactions';

  @override
  String get expensesTransactionWalletLabel => 'Wallet';

  @override
  String get expensesTransactionWalletRequired => 'Select a wallet';

  @override
  String get expensesTransactionYesterday => 'Yesterday';

  @override
  String get expensesUnarchiveWalletTooltip => 'Unarchive wallet';

  @override
  String get expensesWalletArchivedSuccess => 'Wallet archived';

  @override
  String get expensesWalletAccountTypeSingle => 'Single account';

  @override
  String get expensesWalletAccountTypeMulti => 'Account with sub-accounts';

  @override
  String get expensesWalletBalanceLabel => 'Balance';

  @override
  String get expensesWalletCurrencyHint => 'USD, EUR, SYP …';

  @override
  String get expensesWalletCurrencyInvalid =>
      'Enter a valid 3-letter currency code';

  @override
  String get expensesWalletCurrencyLabel => 'Currency';

  @override
  String get expensesWalletColorLabel => 'Color';

  @override
  String get expensesWalletDeletedSuccess => 'Wallet deleted';

  @override
  String get expensesWalletDeleteError => 'Could not delete wallet. Try again.';

  @override
  String get expensesWalletLoadError => 'Could not load wallet. Try again.';

  @override
  String get expensesWalletNameHint => 'e.g. Main Account';

  @override
  String get expensesWalletNameLabel => 'Name';

  @override
  String get expensesWalletInitialBalanceLabel => 'Initial balance';

  @override
  String get expensesWalletInitialBalanceHint => 'e.g. 0.00';

  @override
  String get expensesWalletParentLabel => 'Parent wallet';

  @override
  String get expensesWalletParentNone => 'No parent';

  @override
  String get expensesWalletNameRequired => 'Name is required';

  @override
  String get expensesWalletNotesHint => 'Optional notes';

  @override
  String get expensesWalletNotesLabel => 'Notes';

  @override
  String get expensesWalletsArchivedEmpty => 'No archived wallets';

  @override
  String get expensesWalletsArchivedEmptyBody =>
      'Archived wallets will appear here.';

  @override
  String get expensesWalletSave => 'Save Wallet';

  @override
  String get expensesWalletSaveChanges => 'Save Changes';

  @override
  String get expensesWalletSavedSuccess => 'Wallet saved';

  @override
  String get expensesWalletSaveError => 'Could not save wallet. Try again.';

  @override
  String get expensesWalletsEmpty => 'No wallets yet';

  @override
  String get expensesWalletsEmptyBody =>
      'Add a wallet to start tracking your money.';

  @override
  String get expensesWalletsLoadError => 'Could not load wallets. Try again.';

  @override
  String get expensesWalletsTabActive => 'Active';

  @override
  String get expensesWalletsTabArchived => 'Archived';

  @override
  String get expensesWalletStatusLabel => 'Status';

  @override
  String get expensesWalletStatusActive => 'Active';

  @override
  String get expensesWalletStatusArchived => 'Archived';

  @override
  String get expensesWalletStatusClosed => 'Closed';

  @override
  String get expensesWalletTypeLabel => 'Type';

  @override
  String get expensesWalletsTitle => 'Wallets';

  @override
  String get expensesWalletsFilterAll => 'All';

  @override
  String get expensesWalletsSearchHint => 'Search wallets…';

  @override
  String get expensesWalletsSearchTooltip => 'Search wallets';

  @override
  String get expensesWalletsSummaryTotal => 'Total Balance';

  @override
  String expensesWalletsSummaryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Active Wallets',
      one: '1 Active Wallet',
    );
    return '$_temp0';
  }

  @override
  String get expensesWalletDetailsSection => 'Wallet Details';

  @override
  String get expensesWalletQuickActions => 'Quick Actions';

  @override
  String get expensesWalletNoSearchResults => 'No wallets match your search';

  @override
  String get expensesWalletUnarchivedSuccess => 'Wallet unarchived';

  @override
  String get expensesWalletUpdatedSuccess => 'Changes saved';

  @override
  String get expiry => 'Expiry';

  @override
  String get featureComingNext => 'Feature Coming Next';

  @override
  String get fileTooLargeAttachment =>
      'Attachment is too large. Try a smaller file.';

  @override
  String get fileTooLargeCsv =>
      'CSV file is too large. Try splitting it into smaller files.';

  @override
  String get filter => 'Filter';

  @override
  String foodActiveFiltersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active filters',
      one: '1 active filter',
    );
    return '$_temp0';
  }

  @override
  String get foodAddBatch => 'Add Batch';

  @override
  String get foodAddItem => 'Add Food Item';

  @override
  String get foodAuditActionColumn => 'Action';

  @override
  String get foodAuditActionConsumed => 'Consumed';

  @override
  String get foodAuditActionCreated => 'Created';

  @override
  String get foodAuditActionDeleted => 'Deleted';

  @override
  String get foodAuditActionMoved => 'Moved';

  @override
  String get foodAuditActionRestocked => 'Restocked';

  @override
  String get foodAuditActionUpdated => 'Updated';

  @override
  String get foodAuditByLocation => 'By location';

  @override
  String get foodAuditClearFilters => 'Clear search and filters';

  @override
  String get foodAuditClearSearch => 'Clear audit search';

  @override
  String get foodAuditDateColumn => 'Date and time';

  @override
  String get foodAuditEmpty => 'No audit entries yet.';

  @override
  String foodAuditEntrySemantics(
    String item,
    String action,
    String quantity,
    String date,
  ) {
    return '$item, $action, $quantity, $date';
  }

  @override
  String get foodAuditFilterAction => 'Action';

  @override
  String get foodAuditFilterAllActions => 'All actions';

  @override
  String get foodAuditFilteredEmptyBody =>
      'Change the search, action, or time period to see more entries.';

  @override
  String get foodAuditFilteredEmptyTitle => 'No matching audit entries';

  @override
  String get foodAuditFilterPeriod => 'Time period';

  @override
  String get foodAuditGlobal => 'Audit log';

  @override
  String get foodAuditHideFilters => 'Hide filters';

  @override
  String get foodAuditItemColumn => 'Item';

  @override
  String get foodAuditItemTitle => 'Item audit log';

  @override
  String get foodAuditLoadError =>
      'Could not load the audit log. Check your connection and try again.';

  @override
  String get foodAuditLoading => 'Loading audit log…';

  @override
  String get foodAuditLoadMore => 'Load more';

  @override
  String get foodAuditNotAvailable => 'Not available';

  @override
  String get foodAuditPeriodAll => 'All time';

  @override
  String get foodAuditPeriodLastSevenDays => 'Last 7 days';

  @override
  String get foodAuditPeriodLastThirtyDays => 'Last 30 days';

  @override
  String get foodAuditPeriodToday => 'Today';

  @override
  String get foodAuditRefreshError =>
      'The audit log could not be refreshed. Previously loaded entries are still shown.';

  @override
  String get foodAuditRefreshTooltip => 'Refresh audit log';

  @override
  String foodAuditResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visible entries',
      one: '1 visible entry',
      zero: 'No visible entries',
    );
    return '$_temp0';
  }

  @override
  String get foodAuditSearchHint =>
      'Search items, actions, categories, or locations…';

  @override
  String get foodAuditSearchLabel => 'Search audit log';

  @override
  String get foodAuditShowFilters => 'Show filters';

  @override
  String get foodAuditSortAction => 'Action';

  @override
  String get foodAuditSortItem => 'Item name';

  @override
  String get foodAuditSortNewest => 'Newest first';

  @override
  String get foodAuditSortOldest => 'Oldest first';

  @override
  String get foodAuditSortTooltip => 'Sort audit entries';

  @override
  String get foodAuditTitle => 'Food audit log';

  @override
  String get foodAuditUnknownAction => 'Other change';

  @override
  String get foodAuditViewGridTooltip => 'Grid view';

  @override
  String get foodAuditViewListTooltip => 'List view';

  @override
  String get foodAuditViewTableTooltip => 'Table view';

  @override
  String get foodBarcodeFilled => 'Item details filled from barcode';

  @override
  String get foodBarcodeHint => 'Scan or enter barcode';

  @override
  String get foodBarcodeManualEntry => 'Enter manually';

  @override
  String get foodBarcodeScannerCameraErrorBody =>
      'The camera could not be started. Check whether another app is using it, then try again.';

  @override
  String get foodBarcodeScannerCameraErrorTitle => 'Camera unavailable';

  @override
  String get foodBarcodeScannerHelp =>
      'Center one barcode inside the frame. Scanning happens automatically.';

  @override
  String get foodBarcodeScannerManualBody =>
      'Type or paste the value printed below the barcode.';

  @override
  String get foodBarcodeScannerManualTitle => 'Enter barcode';

  @override
  String get foodBarcodeScannerPermissionBody =>
      'Allow camera access to scan, or enter the barcode manually.';

  @override
  String get foodBarcodeScannerProcessing => 'Barcode detected';

  @override
  String get foodBarcodeScannerSwitchCamera => 'Switch camera';

  @override
  String get foodBarcodeScanning => 'Point camera at barcode';

  @override
  String get foodBatchConsumed => 'Consumed';

  @override
  String get foodBatchesTitle => 'Batches';

  @override
  String get foodBatchExpired => 'Expired';

  @override
  String foodBatchExpiresInDays(int count) {
    return 'Expires in $count days';
  }

  @override
  String foodBatchExpiresOn(String date) {
    return 'Expires $date';
  }

  @override
  String get foodBatchExpiresToday => 'Expires today';

  @override
  String get foodBatchExpiresTomorrow => 'Expires tomorrow';

  @override
  String get foodBatchExpiryLabel => 'Expiry date';

  @override
  String get foodBatchFormAddTitle => 'Add food batch';

  @override
  String get foodBatchFormEditTitle => 'Edit food batch';

  @override
  String get foodBatchLotLabel => 'Lot number';

  @override
  String get foodBatchManufacturerLabel => 'Manufacturer';

  @override
  String get foodBatchNotesLabel => 'Batch notes';

  @override
  String get foodBatchNumberLabel => 'Batch number';

  @override
  String get foodBatchPriceInvalid => 'Enter a price of 0 or more';

  @override
  String get foodBatchPriceLabel => 'Price';

  @override
  String get foodBatchPurchaseDateLabel => 'Purchase date';

  @override
  String foodBatchPurchasedOn(String date) {
    return 'Purchased $date';
  }

  @override
  String get foodBatchQuantityInvalid => 'Enter a quantity greater than 0';

  @override
  String get foodBatchQuantityLabel => 'Quantity';

  @override
  String get foodBatchUnnamed => 'Unnamed batch';

  @override
  String get foodByLocationClearSearch => 'Clear location search';

  @override
  String get foodByLocationEmpty => 'No locations in use yet.';

  @override
  String get foodByLocationError => 'Could not load locations.';

  @override
  String get foodByLocationFilterAll => 'All locations';

  @override
  String get foodByLocationFilterAssigned => 'With location';

  @override
  String get foodByLocationFilterUnassigned => 'Without location';

  @override
  String foodByLocationItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get foodByLocationItemsHeader => 'Items';

  @override
  String get foodByLocationLoading => 'Loading locations…';

  @override
  String foodByLocationLocationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count locations',
      one: '1 location',
      zero: 'No locations',
    );
    return '$_temp0';
  }

  @override
  String get foodByLocationNoLocation => 'No Location';

  @override
  String get foodByLocationNoResultsBody =>
      'Change the search or filters to see more locations.';

  @override
  String get foodByLocationNoResultsTitle => 'No matching locations';

  @override
  String get foodByLocationOpen => 'Open location';

  @override
  String get foodByLocationRefreshTooltip => 'Refresh locations';

  @override
  String foodByLocationResultsCount(int shown, int total) {
    return 'Showing $shown of $total locations';
  }

  @override
  String get foodByLocationRetry => 'Try again';

  @override
  String get foodByLocationSearchHint => 'Search locations';

  @override
  String get foodByLocationSortAscending => 'Sort ascending';

  @override
  String get foodByLocationSortDescending => 'Sort descending';

  @override
  String get foodByLocationSortItemCount => 'Item count';

  @override
  String get foodByLocationSortName => 'Name';

  @override
  String get foodByLocationSortTooltip => 'Sort locations';

  @override
  String get foodByLocationSubtitle =>
      'Browse your pantry by storage location.';

  @override
  String get foodByLocationTitle => 'Items by location';

  @override
  String get foodCategoriesClearSearch => 'Clear search';

  @override
  String foodCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
      zero: 'No categories',
    );
    return '$_temp0';
  }

  @override
  String get foodCategoriesEmpty => 'No categories yet';

  @override
  String get foodCategoriesEmptyBody =>
      'Add categories to organize your food items.';

  @override
  String get foodCategoriesError => 'Could not load categories.';

  @override
  String get foodCategoriesFilterAll => 'All';

  @override
  String get foodCategoriesFilteredEmpty => 'No categories match these filters';

  @override
  String get foodCategoriesFilteredEmptyBody =>
      'Try another search or change the description filter.';

  @override
  String get foodCategoriesFiltersTooltip => 'Filter categories';

  @override
  String get foodCategoriesFilterWithDescription => 'With description';

  @override
  String get foodCategoriesFilterWithoutDescription => 'Without description';

  @override
  String get foodCategoriesLoading => 'Loading categories...';

  @override
  String get foodCategoriesManage => 'Manage categories';

  @override
  String foodCategoriesNoResults(String query) {
    return 'No categories match \"$query\"';
  }

  @override
  String get foodCategoriesRefresh => 'Refresh categories';

  @override
  String get foodCategoriesSearchHint => 'Search categories';

  @override
  String get foodCategoriesSortAscending => 'Sort A to Z';

  @override
  String get foodCategoriesSortByName => 'Sort by name';

  @override
  String get foodCategoriesSortDescending => 'Sort Z to A';

  @override
  String get foodCategoriesTitle => 'Food Categories';

  @override
  String get foodCategoriesViewTooltip => 'Change category view';

  @override
  String get foodCategoryCreateSuccess => 'Category added';

  @override
  String get foodCategoryDelete => 'Delete category';

  @override
  String get foodCategoryDeleteCancel => 'Keep category';

  @override
  String foodCategoryDeleteDescription(String name) {
    return 'Delete \"$name\"? Items in this category will become uncategorized.';
  }

  @override
  String get foodCategoryDeleteError => 'Could not delete category. Try again.';

  @override
  String get foodCategoryDeleteSuccess => 'Category deleted';

  @override
  String get foodCategoryDeleteTitle => 'Delete category';

  @override
  String get foodCategoryEdit => 'Edit';

  @override
  String get foodCategoryNameRequired => 'Enter a category name.';

  @override
  String get foodCategoryNoDescription => 'No description';

  @override
  String get foodCategoryNone => 'No category';

  @override
  String get foodCategorySaveError => 'Could not save category. Try again.';

  @override
  String get foodCategoryUpdateSuccess => 'Category updated';

  @override
  String get foodClearDate => 'Clear date';

  @override
  String get foodClearFilters => 'Clear search and filters';

  @override
  String get foodClearIcon => 'Remove icon';

  @override
  String get foodColumnsDescription =>
      'Choose the information shown in the table.';

  @override
  String get foodColumnsNameRequired => 'The item name is always shown.';

  @override
  String get foodColumnsTitle => 'Table columns';

  @override
  String get foodConsumeAction => 'Consume';

  @override
  String get foodConsumeCancel => 'Keep batch';

  @override
  String get foodConsumeCta => 'Confirm Consumption';

  @override
  String get foodConsumeError => 'Could not record consumption. Try again.';

  @override
  String get foodConsumeQuantityLabel => 'Quantity to consume';

  @override
  String get foodConsumeSuccess => 'Batch consumed';

  @override
  String get foodConsumeTitle => 'Consume Batch';

  @override
  String foodConsumeValidationError(num available) {
    return 'Enter a quantity between 1 and $available.';
  }

  @override
  String get foodCreateBatchSection => 'First Batch (optional)';

  @override
  String get foodCreateBatchSectionBody =>
      'Record the first quantity, price, and dates now, or add a batch later.';

  @override
  String get foodCreateCta => 'Add Food Item';

  @override
  String get foodCreateError => 'Could not add item. Please try again.';

  @override
  String get foodCreateNotesSectionBody =>
      'Add any details that help identify or use this item.';

  @override
  String get foodCreateNotesSectionTitle => 'Notes';

  @override
  String get foodCreateProductSectionBody =>
      'Add the name, barcode, image, and description.';

  @override
  String get foodCreateProductSectionTitle => 'Item details';

  @override
  String get foodCreateStorageSectionBody =>
      'Choose where the item belongs and when low-stock alerts should appear.';

  @override
  String get foodCreateStorageSectionTitle => 'Storage and stock';

  @override
  String get foodCreateSuccess => 'Food item added';

  @override
  String foodCreateSuccessWithWarnings(int count) {
    return 'Item added — $count safety warning(s)';
  }

  @override
  String get foodCreateTitle => 'Add Food Item';

  @override
  String get foodDashboardEmpty => 'Your pantry is empty';

  @override
  String get foodDashboardEmptyBody =>
      'Start tracking food items to see expiry alerts and stock levels.';

  @override
  String get foodDashboardEmptyCta => 'Add food item';

  @override
  String get foodDashboardError => 'Could not load pantry. Try again.';

  @override
  String get foodDashboardLoading => 'Loading pantry...';

  @override
  String get foodDashboardRefreshing => 'Refreshing pantry';

  @override
  String get foodDashboardSubtitle =>
      'Track stock, expiry dates, locations, and food safety in one place.';

  @override
  String get foodDashboardTitle => 'Pantry';

  @override
  String get foodDateNotSet => 'Not set';

  @override
  String get foodDeleteError => 'The item could not be deleted. Try again.';

  @override
  String get foodDeleteItemDescription =>
      'Delete this food item and all its batches? This cannot be undone.';

  @override
  String get foodDeleteItemMenu => 'Delete item';

  @override
  String get foodDeleteItemTitle => 'Delete food item';

  @override
  String get foodDeleteSuccess => 'Food item deleted';

  @override
  String get foodDescriptionLabel => 'Description';

  @override
  String get foodDetailAddBatch => 'Add batch';

  @override
  String get foodDetailAddBatchSuccess => 'Batch added';

  @override
  String get foodDetailAddQuantityLabel => 'Batch quantity';

  @override
  String get foodDetailAddStock => 'Add stock';

  @override
  String get foodDetailBatchDeleteError => 'Could not delete batch. Try again.';

  @override
  String get foodDetailBatchesSection => 'Batches';

  @override
  String get foodDetailBatchSaveError => 'Could not save batch. Try again.';

  @override
  String get foodDetailConsumeQuantityLabel => 'Quantity to consume';

  @override
  String get foodDetailConsumeStock => 'Consume';

  @override
  String get foodDetailDeleteBatchSuccess => 'Batch deleted';

  @override
  String get foodDetailDeleteError => 'Could not delete item. Try again.';

  @override
  String get foodDetailDeleteItem => 'Delete item';

  @override
  String get foodDetailEditItem => 'Edit item';

  @override
  String get foodDetailError => 'Could not load item.';

  @override
  String get foodDetailGoBack => 'Go back';

  @override
  String get foodDetailLoading => 'Loading item...';

  @override
  String get foodDetailLowStock => 'Low stock';

  @override
  String get foodDetailNoBatches => 'No batches recorded yet.';

  @override
  String get foodDetailNoLocation => 'No location';

  @override
  String get foodDetailNoPriceHistory => 'No price history yet.';

  @override
  String get foodDetailNoStockToConsume =>
      'Add a batch before consuming stock.';

  @override
  String get foodDetailNotFound => 'Item not found';

  @override
  String get foodDetailNotFoundBody => 'This food item may have been deleted.';

  @override
  String get foodDetailPriceHistory => 'Price History';

  @override
  String get foodDetailQuantityLabel => 'Quantity';

  @override
  String get foodDetailQuantityRequired => 'Enter a valid quantity';

  @override
  String get foodDetailQuantityTooLarge => 'Quantity exceeds available stock';

  @override
  String get foodDetailRefreshError =>
      'Could not refresh item. Pull to try again.';

  @override
  String get foodDetailStockActionsSection => 'Stock actions';

  @override
  String foodDetailStockThreshold(int threshold, String unit) {
    return 'Alert below $threshold $unit';
  }

  @override
  String foodDetailTotalBatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count batches',
      one: '1 batch',
      zero: 'No batches',
    );
    return '$_temp0';
  }

  @override
  String get foodDetailTotalStock => 'Total stock';

  @override
  String get foodDetailUpdateBatchSuccess => 'Batch updated';

  @override
  String get foodDetailViewHistory => 'View history';

  @override
  String get foodDetailUsedIt => 'Used it';

  @override
  String get foodDetailBuyMore => 'Buy more';

  @override
  String get foodDetailMove => 'Move';

  @override
  String get foodDetailThrowAway => 'Throw away';

  @override
  String get foodDetailHowMuchLeft => 'How much is left';

  @override
  String get foodDetailDetailsSection => 'Details';

  @override
  String get foodDetailBestBefore => 'Best before';

  @override
  String get foodDetailKeptIn => 'Kept in';

  @override
  String get foodDetailBought => 'Bought';

  @override
  String get foodDetailRunningLowAt => 'Running low at';

  @override
  String get foodDetailPacks => 'Packs';

  @override
  String get foodDetailCookIt => 'Cook it';

  @override
  String get foodDetailExpiredTitle => 'This has expired';

  @override
  String get foodDetailExpiredBody => 'Check it before eating';

  @override
  String get foodDetailUseItToday => 'Use it today';

  @override
  String get foodDetailUseItTomorrow => 'Use it tomorrow';

  @override
  String foodDetailUseItInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use it in $count days',
      one: 'Use it in 1 day',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count days',
      one: 'In 1 day',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count weeks',
      one: 'In 1 week',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count months',
      one: 'In 1 month',
    );
    return '$_temp0';
  }

  @override
  String foodDetailUsedUp(String name) {
    return '$name used up';
  }

  @override
  String foodDetailThrownAway(String name) {
    return '$name thrown away';
  }

  @override
  String get foodDetailAddToShopping => 'Add to shopping';

  @override
  String get foodDetailThrowAwayTitle => 'Throw away what\'s left?';

  @override
  String foodDetailThrowAwayBody(String quantity) {
    return 'This takes the remaining $quantity out of stock. The item stays, so you can restock it later.';
  }

  @override
  String foodDetailMovedTo(String location) {
    return 'Moved to $location';
  }

  @override
  String get foodFormWhatIsIt => 'What is it?';

  @override
  String get foodFormWhereKept => 'Where is it kept?';

  @override
  String get foodFormAnythingElse => 'Anything else?';

  @override
  String get foodEditTitle => 'Edit Food Item';

  @override
  String get foodExpiredWarning => 'Expired';

  @override
  String get pantryExpiryToday => 'Today';

  @override
  String get pantryExpiryTomorrow => 'Tomorrow';

  @override
  String pantryExpiryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String pantryExpiryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String pantryExpiryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get foodExpiringSoon => 'Expiring Soon';

  @override
  String get foodExpiringWarning => 'Expiring soon';

  @override
  String get foodExpiryLabel => 'Expiry date';

  @override
  String foodExpiryStatsExpired(int count) {
    return 'Expired: $count';
  }

  @override
  String foodExpiryStatsSoon(int count) {
    return 'Soon: $count';
  }

  @override
  String get foodFilterAllCategories => 'All categories';

  @override
  String get foodFilterAllLocations => 'All locations';

  @override
  String get foodFilterAllStatuses => 'All statuses';

  @override
  String get foodFilterApply => 'Apply Filters';

  @override
  String get foodFilterApplyError => 'Filters could not be applied. Try again.';

  @override
  String get foodFilterCategory => 'Category';

  @override
  String get foodFilterClearError =>
      'Search was cleared, but filters could not be reset.';

  @override
  String get foodFilterExpired => 'Expired';

  @override
  String get foodFilterExpiringSoon => 'Expiring Soon';

  @override
  String get foodFilterFresh => 'Fresh';

  @override
  String get foodFilterItemsTooltip => 'Filter food items';

  @override
  String get foodFilterLocation => 'Location';

  @override
  String get foodFilterLocationsError => 'Could not load locations.';

  @override
  String get foodFilterLocationsLoading => 'Loading locations...';

  @override
  String get foodFilterLowStock => 'Low Stock';

  @override
  String get foodFilterNoCategories => 'No categories available.';

  @override
  String get foodFilterReset => 'Reset Filters';

  @override
  String get foodFilterStatus => 'Status';

  @override
  String get foodFilterTitle => 'Filter Items';

  @override
  String get foodIconPickerTitle => 'Choose an icon';

  @override
  String get foodImageRemoveTooltip => 'Remove product image';

  @override
  String get foodItemOptions => 'Item options';

  @override
  String get foodInventorySubtitle =>
      'Search, filter, sort, and switch views without leaving the dashboard.';

  @override
  String get foodInventoryTitle => 'Pantry inventory';

  @override
  String get foodItemsEmpty => 'No food items yet';

  @override
  String get foodItemsEmptyBody => 'Tap + to add your first food item.';

  @override
  String get foodItemsError =>
      'Could not load food items. Check your connection and try again.';

  @override
  String get foodItemsFilteredEmpty => 'No items match your filters';

  @override
  String get foodItemsFilteredEmptyBody =>
      'Try adjusting or clearing your filters.';

  @override
  String get foodItemsLoading => 'Loading food items...';

  @override
  String get foodItemsSearchHint => 'Search food items...';

  @override
  String get foodItemsSearchLabel => 'Search food items';

  @override
  String foodItemsShowingCount(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get foodItemsSubtitle =>
      'Find, filter, and manage your pantry inventory.';

  @override
  String get foodItemsTitle => 'Food Items';

  @override
  String suppliesCatItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String foodListSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods at home',
      one: '1 food at home',
      zero: 'No foods at home',
    );
    return '$_temp0';
  }

  @override
  String foodItemsVisibleCount(int count) {
    return '$count visible';
  }

  @override
  String get foodLocationNone => 'No location';

  @override
  String get foodLocationSearchHint => 'Search locations';

  @override
  String get foodLocationsEmpty => 'No locations match your search.';

  @override
  String get foodLowStockThresholdInvalid =>
      'Enter a whole number of 0 or more';

  @override
  String get foodLowStockThresholdLabel => 'Low stock threshold';

  @override
  String get foodLowStockWarning => 'Low stock';

  @override
  String get foodMarkConsumedError =>
      'The item could not be marked as consumed. Try again.';

  @override
  String get foodMarkConsumedNothingLeft =>
      'Nothing left to consume: every batch is already used up.';

  @override
  String get pantryBatchNumberTaken =>
      'This item already has a batch with this number.';

  @override
  String get foodMarkConsumedSuccess => 'Item marked as consumed.';

  @override
  String get foodModule => 'Food';

  @override
  String get foodModuleDescription =>
      'Track your food inventory, expiry dates, and consumption';

  @override
  String get foodNameLabel => 'Name';

  @override
  String get foodNameRequired => 'Enter a name';

  @override
  String get foodNoCategory => 'No category';

  @override
  String get foodNoExpiry => 'No expiry date';

  @override
  String get foodNoExpiryDate => 'No expiry date';

  @override
  String get foodNoExpiryItems => 'No food items with an expiry date.';

  @override
  String get foodNoPrice => 'No price';

  @override
  String get foodNotesLabel => 'Notes';

  @override
  String get foodQuickAll => 'All items';

  @override
  String get foodRecentItems => 'Recent Items';

  @override
  String get foodRefreshError =>
      'Food items could not be refreshed. Try again.';

  @override
  String get foodRefreshTooltip => 'Refresh food items';

  @override
  String get foodRefreshWarnings => 'Re-check warnings';

  @override
  String get foodRefreshWarningsFailed => 'Could not refresh warnings.';

  @override
  String get foodSaveChanges => 'Save Changes';

  @override
  String get foodScannedProduct => 'Scanned product';

  @override
  String get foodSearchClearTooltip => 'Clear search';

  @override
  String get foodSeeAll => 'See all';

  @override
  String get foodSelectCategory => 'Select category';

  @override
  String get foodSelectIcon => 'Select food icon';

  @override
  String get foodSelectLocation => 'Select location';

  @override
  String get foodSortAscending => 'Ascending';

  @override
  String get foodSortBy => 'Sort food items';

  @override
  String get foodSortDescending => 'Descending';

  @override
  String get foodSortTitle => 'Sort items';

  @override
  String get foodStatsExpiringSoon => 'Expiring Soon';

  @override
  String get foodStatsHealthScore => 'Health Score';

  @override
  String get foodStatsStockValue => 'Stock Value';

  @override
  String get foodStatsTotalItems => 'Total Items';

  @override
  String get foodUnitLabel => 'Unit';

  @override
  String foodUnitName(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'piece': 'pc',
      'gram': 'g',
      'kilogram': 'kg',
      'milligram': 'mg',
      'ounce': 'oz',
      'pound': 'lb',
      'liter': 'L',
      'milliliter': 'ml',
      'cup': 'cup',
      'tablespoon': 'tbsp',
      'teaspoon': 'tsp',
      'fluidOunce': 'fl oz',
      'can': 'can',
      'package': 'pkg',
      'bunch': 'bunch',
      'pinch': 'pinch',
      'dash': 'dash',
      'slice': 'slice',
      'clove': 'clove',
      'stick': 'stick',
      'handful': 'handful',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String get foodUpdateError => 'Could not update the item. Please try again.';

  @override
  String get foodUpdateSuccess => 'Food item updated';

  @override
  String get foodViewGrid => 'Grid';

  @override
  String get foodViewHistory => 'View history';

  @override
  String get foodViewList => 'List';

  @override
  String get foodViewTable => 'Table';

  @override
  String get foodWarningRecheck => 'Re-check warnings';

  @override
  String get foodWarningSafetyTitle => 'Safety Warning';

  @override
  String get foodWarningsRefreshError => 'Could not refresh food warnings.';

  @override
  String foodWarningViewAll(int count) {
    return 'View all ($count)';
  }

  @override
  String get forceOfflineTileLabel => 'Force offline mode';

  @override
  String get forceOfflineTileSubtitle =>
      'Developer override: behave as if offline even when connected. Use to test offline flows.';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get forgotPasswordBody =>
      'Enter your email address and we\'\'ll send you a reset link.';

  @override
  String get forgotPasswordEmailInvalid => 'Enter a valid email address';

  @override
  String get forgotPasswordEmailRequired => 'Email is required';

  @override
  String get forgotPasswordError =>
      'Hoomi could not send the reset link. Check your connection and try again.';

  @override
  String get forgotPasswordHeading => 'Forgot your password?';

  @override
  String get forgotPasswordUnavailable =>
      'Password reset is not available yet. Contact an administrator to reset your password.';

  @override
  String get forgotPasswordSendAgain => 'Send again';

  @override
  String get forgotPasswordSubmit => 'Send Reset Link';

  @override
  String get forgotPasswordSubmitting => 'Sending…';

  @override
  String get forgotPasswordSuccessBody =>
      'If an account exists for that address, a reset link has been sent.';

  @override
  String get forgotPasswordSuccessTitle => 'Check your email';

  @override
  String get generateQrLabel => 'Generate QR Label';

  @override
  String get globalSearchClearRecent => 'Clear recent';

  @override
  String get globalSearchError => 'Could not load results. Try again.';

  @override
  String get globalSearchHint => 'Search everything';

  @override
  String get globalSearchHintBody =>
      'Find items, pantry, shopping, expenses, screens and more';

  @override
  String get globalSearchNoResults => 'No results';

  @override
  String get globalSearchNoResultsBody => 'Try a different search term';

  @override
  String get globalSearchPlaceholder => 'Search…';

  @override
  String get globalSearchRecent => 'Recent';

  @override
  String get globalSearchScreensSection => 'Screens';

  @override
  String get globalSearchTooltip => 'Search';

  @override
  String searchMinCharsHint(int count) {
    return 'Type at least $count characters to search';
  }

  @override
  String searchShortcutTip(String shortcut) {
    return 'Tip: press $shortcut anywhere to open search';
  }

  @override
  String get searchOfflineError =>
      'You\'re offline. Connect to the internet to search.';

  @override
  String get searchPartialError => 'Some results couldn\'t be loaded.';

  @override
  String get groupLoadError => 'Could not load collections. Try again.';

  @override
  String get groupNoOthers => 'No other collections';

  @override
  String groupSwitchedSuccess(String name) {
    return 'Switched to $name';
  }

  @override
  String get groupSwitcherTitle => 'Switch Collection';

  @override
  String get groupTokenHelper =>
      'Optional invitation token from your household.';

  @override
  String get groupTokenLabel => 'Group Token';

  @override
  String get hideEmptyFieldsTooltip => 'Hide empty fields';

  @override
  String get hidePassword => 'Hide Password';

  @override
  String get home => 'Home';

  @override
  String get homeSettings => 'Home Settings';

  @override
  String get imageViewerCloseTooltip => 'Close';

  @override
  String get imageViewerDownloaded => 'Saved to gallery';

  @override
  String get imageViewerDownloadFailed => 'Couldn’t save image';

  @override
  String get imageViewerDownloadTooltip => 'Save to device';

  @override
  String get imageViewerEditConfirm => 'Done';

  @override
  String get imageViewerEditFailed => 'Couldn’t open editor';

  @override
  String get imageViewerEditSynced => 'Image updated';

  @override
  String get imageViewerEditSyncFailed => 'Couldn\'t sync edits';

  @override
  String get imageViewerEditTooltip => 'Crop / rotate';

  @override
  String imageViewerPageLabel(int index, int total) {
    return 'Image $index of $total';
  }

  @override
  String get importsExportAction => 'Export CSV';

  @override
  String get importsExportDescription =>
      'Download your items as a CSV spreadsheet.';

  @override
  String get importsExportError => 'Export failed. Try again.';

  @override
  String get importsExportSuccess => 'Items exported.';

  @override
  String get importsExportTitle => 'Export items';

  @override
  String get importsHint => 'Imports use the same CSV format as exports.';

  @override
  String get importsImportAction => 'Choose CSV file';

  @override
  String get importsImportDescription =>
      'Upload a CSV file to add or merge items.';

  @override
  String get importsImportError =>
      'Import failed. Check the file and try again.';

  @override
  String importsImportSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count items.',
      one: 'Imported 1 item.',
      zero: 'No items imported.',
    );
    return '$_temp0';
  }

  @override
  String get importsImportTitle => 'Import items';

  @override
  String get importsTile => 'Imports / Exports';

  @override
  String get importsTitle => 'Imports / Exports';

  @override
  String get increaseQuantityTooltip => 'Increase quantity';

  @override
  String get insecureHttpWarning =>
      'This server uses HTTP. Use it only for local or trusted development servers.';

  @override
  String get insuranceCoverageEndLabel => 'Coverage End';

  @override
  String get insuranceCoverageStartLabel => 'Coverage Start';

  @override
  String get insuranceNotesLabel => 'Insurance notes';

  @override
  String get insurancePolicyNumberLabel => 'Policy number';

  @override
  String get insuranceSection => 'Insurance';

  @override
  String get invalidServerUrlError =>
      'Enter a valid server URL starting with http:// or https://.';

  @override
  String get inventoryModule => 'Inventory';

  @override
  String get inviteCreate => 'Create Invitation';

  @override
  String get inviteCreateDiscard => 'Discard';

  @override
  String get inviteCreateTitle => 'New Invitation';

  @override
  String get inviteExpired => 'Expired';

  @override
  String inviteExpiresIn(int days) {
    return 'Expires in $days days';
  }

  @override
  String get inviteLinkCopied => 'Invitation link copied.';

  @override
  String get inviteRole => 'Role (optional)';

  @override
  String get invitesEmpty => 'No active invitations.';

  @override
  String get invitesTile => 'Invitations';

  @override
  String get invitesTitle => 'Invitations';

  @override
  String itemAssetId(String assetId) {
    return 'Asset ID: $assetId';
  }

  @override
  String get itemBackToInventory => 'Back to Inventory';

  @override
  String get itemConditionFair => 'Fair';

  @override
  String get itemConditionGood => 'Good';

  @override
  String get itemConditionNew => 'New';

  @override
  String get itemConditionPoor => 'Poor';

  @override
  String itemCreatedAt(String dateTime) {
    return 'Created $dateTime';
  }

  @override
  String get itemDeleteTooltip => 'Delete Item';

  @override
  String get itemDetailLoadError => 'Hoomi could not load this item.';

  @override
  String get itemDetailLoading => 'Loading item details...';

  @override
  String get itemDetailNotFoundBody => 'This item is no longer available.';

  @override
  String get itemDetailNotFoundTitle => 'Item not found';

  @override
  String get itemDetailRetry => 'Reload Item Details';

  @override
  String get itemDetailsNoLocation => 'No location';

  @override
  String get itemDetailsNoValue => 'No value';

  @override
  String get itemDetailStaleWarning =>
      'Item details may be out of date. Pull to refresh again.';

  @override
  String get itemEditTooltip => 'Edit Item';

  @override
  String get itemForm409Conflict =>
      'An item with this asset ID already exists.';

  @override
  String get itemForm409ViewItem => 'View Item';

  @override
  String get itemFormAddAttachment => 'Add attachment';

  @override
  String get itemFormAddField => 'Add field';

  @override
  String get itemFormArchivedLabel => 'Archived';

  @override
  String get itemFormArchivedSubtitle => 'Hide this item from active inventory';

  @override
  String get itemFormAssetIdHint => 'e.g. SN-00123';

  @override
  String get itemFormAssetIdLabel => 'Asset ID';

  @override
  String get itemFormAttachmentsHelp =>
      'Attachments open from the detail media sheet.';

  @override
  String get itemFormBarcodeLabel => 'Barcode';

  @override
  String get itemFormConditionLabel => 'Condition';

  @override
  String get itemFormCoverageEndHint => 'Pick a date';

  @override
  String get itemFormCoverageEndLabel => 'Coverage End';

  @override
  String get itemFormCoverageStartHint => 'Pick a date';

  @override
  String get itemFormCoverageStartLabel => 'Coverage Start';

  @override
  String get itemFormCustomFieldEditingSoon =>
      'Custom field editing will appear here.';

  @override
  String get itemFormCustomFieldRemoved => 'Custom field removed.';

  @override
  String get itemFormCustomFieldsEmpty => 'No custom fields yet.';

  @override
  String get itemFormCustomFieldsSection => 'Custom Fields';

  @override
  String get itemFormCustomFieldUndo => 'Undo';

  @override
  String get itemFormDateClearTooltip => 'Clear date';

  @override
  String get itemFormDescriptionLabel => 'Description';

  @override
  String get itemFormFieldDone => 'Done';

  @override
  String get itemFormFieldNameHint => 'e.g. Serial Number';

  @override
  String get itemFormFieldNameLabel => 'Field name';

  @override
  String get itemFormFieldTypeLabel => 'Type';

  @override
  String get itemFormFieldTypeNumber => 'Number';

  @override
  String get itemFormFieldTypeText => 'Text';

  @override
  String get itemFormFieldValueHintNumber => '0';

  @override
  String get itemFormFieldValueHintText => 'Enter value';

  @override
  String get itemFormFieldValueLabel => 'Value';

  @override
  String get itemFormInsuranceNotesLabel => 'Insurance Notes';

  @override
  String get itemFormInsuranceProviderLabel => 'Insurance Provider';

  @override
  String get itemFormInsuranceValueLabel => 'Insurance Value';

  @override
  String get itemFormInsuredLabel => 'Insured';

  @override
  String get itemFormLifetimeWarrantyLabel => 'Lifetime Warranty';

  @override
  String get itemFormLoadError => 'Hoomi could not load this item form.';

  @override
  String get itemFormLoading => 'Loading item form...';

  @override
  String get itemFormLocationLabel => 'Location';

  @override
  String itemFormLockedParentBanner(String parentItemName) {
    return 'Sub-item of: $parentItemName';
  }

  @override
  String get itemFormLowStockThresholdLabel => 'Low-Stock Threshold';

  @override
  String get itemFormManufacturerLabel => 'Manufacturer';

  @override
  String get itemFormModelNumberLabel => 'Model Number';

  @override
  String get itemFormNoLocationSelected => 'No location selected';

  @override
  String get itemFormNoTagsSelected => 'No tags selected';

  @override
  String get itemFormNotesLabel => 'Notes';

  @override
  String get itemFormParentItemClearTooltip => 'Remove parent';

  @override
  String get itemFormParentItemHint => 'No parent item';

  @override
  String get itemFormParentItemLabel => 'Parent Item';

  @override
  String get itemFormParentItemTapHint => 'tap to choose';

  @override
  String get itemFormParentSearchEmpty => 'No items found.';

  @override
  String get itemFormParentSearchEmptyBody => 'Try a different search term.';

  @override
  String get itemFormParentSearchHint => 'Search items…';

  @override
  String get itemFormPolicyNumberLabel => 'Policy Number';

  @override
  String get itemFormPurchaseDateHint => 'Pick a date';

  @override
  String get itemFormPurchaseDateLabel => 'Purchase Date';

  @override
  String get itemFormPurchaseFromLabel => 'Purchase From';

  @override
  String get itemFormQuantityLabel => 'Quantity';

  @override
  String get itemFormSaveError => 'Hoomi could not save this item. Try again.';

  @override
  String get itemFormSaveRetry => 'Retry';

  @override
  String get itemFormSelectParentTitle => 'Select Parent Item';

  @override
  String get itemFormSerialNumberLabel => 'Serial Number';

  @override
  String get itemFormSoldDateHint => 'Pick a date';

  @override
  String get itemFormSoldDateLabel => 'Sold Date';

  @override
  String get itemFormSoldDetailsSection => 'Sold Details';

  @override
  String get itemFormSoldNotesHint => 'Any notes about the sale';

  @override
  String get itemFormSoldNotesLabel => 'Sold Notes';

  @override
  String get itemFormSoldPriceHint => '0.00';

  @override
  String get itemFormSoldPriceLabel => 'Sold Price';

  @override
  String get itemFormSoldToHint => 'Buyer name or entity';

  @override
  String get itemFormSoldToLabel => 'Sold To';

  @override
  String get itemFormStatusSection => 'Status';

  @override
  String get itemFormSyncChildLocationsLabel => 'Sync child item locations';

  @override
  String get itemFormSyncChildLocationsSubtitle =>
      'Update child items when this item\'s location changes';

  @override
  String get itemFormTagsLabel => 'Tags';

  @override
  String get itemFormTitleCreate => 'Create Item';

  @override
  String get itemFormTitleEdit => 'Edit Item';

  @override
  String get itemFormTypeConsumable => 'Consumable';

  @override
  String get itemFormTypeDurable => 'Durable';

  @override
  String get itemFormTypeLabel => 'Item Type';

  @override
  String get itemFormTypeNone => 'None';

  @override
  String get itemFormValueLabel => 'Value';

  @override
  String get itemFormWarrantyDetailsLabel => 'Warranty Details';

  @override
  String get itemFormWarrantyExpiresHint => 'Select expiry date';

  @override
  String get itemFormWarrantyExpiresLabel => 'Warranty Expires';

  @override
  String get itemInformationSection => 'Item Information';

  @override
  String itemInsuranceCoverageLabel(String value) {
    return 'Coverage: $value';
  }

  @override
  String itemInsuranceProviderLabel(String value) {
    return 'Provider: $value';
  }

  @override
  String get itemLocationSection => 'Item Location';

  @override
  String itemManufacturerLabel(String value) {
    return 'Manufacturer: $value';
  }

  @override
  String get itemMediaMutationFailure =>
      'Media changes failed. The saved item details are still visible.';

  @override
  String itemModelLabel(String value) {
    return 'Model: $value';
  }

  @override
  String get itemNameLabel => 'Item Name';

  @override
  String get itemPartialMediaFailure =>
      'The item was saved, but some media still needs attention.';

  @override
  String itemPhotosQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos queued',
      one: '1 photo queued',
    );
    return '$_temp0';
  }

  @override
  String get itemPhotosSection => 'Item Photos';

  @override
  String itemPurchaseFromLabel(String value) {
    return 'From: $value';
  }

  @override
  String get itemQrCardPrintButton => 'Print';

  @override
  String itemQuantityChip(int count) {
    return 'Qty $count';
  }

  @override
  String get items => 'Items';

  @override
  String get itemsAddCustomFieldFilter => 'Add field filter';

  @override
  String get itemsAddFilterValue => 'Add';

  @override
  String get itemsAllShown => 'All matching inventory items are shown';

  @override
  String get itemsAppendError =>
      'More inventory items could not load. The current results are still available.';

  @override
  String get itemsApplyFilters => 'Apply Item Filters';

  @override
  String itemsAssetIdNotFound(String id) {
    return 'No item found with asset ID #$id';
  }

  @override
  String get itemSaveFailure =>
      'The item could not be saved. Your changes are still here.';

  @override
  String get itemsBulkActionTitle => 'Bulk Edit Items';

  @override
  String get itemsBulkAddTags => 'Add Tags to Items';

  @override
  String get itemsBulkApply => 'Apply Bulk Edit';

  @override
  String get itemsBulkChooseAction => 'Choose Bulk Edit Action';

  @override
  String get itemsBulkExportSelected => 'Export selected';

  @override
  String get itemsBulkFailure => 'Bulk edit could not be completed.';

  @override
  String itemsBulkPartialSuccess(int updatedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      updatedCount,
      locale: localeName,
      other: '$updatedCount items updated with some errors',
      one: '1 item updated with some errors',
      zero: 'Bulk edit completed with errors',
    );
    return '$_temp0';
  }

  @override
  String get itemsBulkRemoveTags => 'Remove Tags from Items';

  @override
  String get itemsBulkSetField => 'Set Custom Field';

  @override
  String get itemsBulkSetLocation => 'Set Item Location';

  @override
  String get itemsBulkSubmitting => 'Applying bulk edit...';

  @override
  String itemsBulkSuccess(int updatedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      updatedCount,
      locale: localeName,
      other: '$updatedCount items updated successfully',
      one: '1 item updated successfully',
      zero: 'No items were updated',
    );
    return '$_temp0';
  }

  @override
  String get itemsClearAllFilters => 'Clear All';

  @override
  String get itemsClearSearch => 'Clear Item Search';

  @override
  String get itemsClearSelection => 'Clear Item Selection';

  @override
  String get itemsCustomFieldName => 'Custom field';

  @override
  String get itemsCustomFieldValue => 'Value';

  @override
  String get itemsEmptyBody =>
      'Inventory items will appear here after they are added.';

  @override
  String get itemsEmptyTitle => 'No inventory yet';

  @override
  String itemSerialLabel(String value) {
    return 'Serial: $value';
  }

  @override
  String get itemsError =>
      'Hoomi could not load your inventory. Check the connection and try again.';

  @override
  String get itemsExcludeSelectedTags => 'Exclude selected tags';

  @override
  String get itemsExportCsv => 'Export CSV';

  @override
  String get itemsExportError =>
      'Export failed. Check your connection and try again.';

  @override
  String get itemsFilterAssignedModulesLabel => 'Modules';

  @override
  String get itemsFilterItemTypesLabel => 'Item types';

  @override
  String get itemsFilterTitle => 'Apply Item Filters';

  @override
  String get itemsFilterTooltip => 'Open Item Filters';

  @override
  String get itemShareTooltip => 'Share Item';

  @override
  String itemStatusLentTo(String name) {
    return 'Lent to $name';
  }

  @override
  String get itemStatusServiceDue => 'Service due';

  @override
  String get itemStatusWarrantySoon => 'Warranty ends soon';

  @override
  String get itemsHasPhotos => 'Has Photos';

  @override
  String get itemsImportCsv => 'Import CSV';

  @override
  String get itemsImportError =>
      'Import failed. Check CSV format and try again.';

  @override
  String get itemsImporting => 'Importing…';

  @override
  String itemsImportSuccess(int count) {
    return 'Import complete — $count items added';
  }

  @override
  String get itemsIncludeArchived => 'Include Archived Items';

  @override
  String get itemsInvalidId => 'Enter a valid ID before adding this filter.';

  @override
  String get itemsInventoryTitle => 'Inventory';

  @override
  String get itemsLoading => 'Loading your inventory...';

  @override
  String get itemsLoadingMore => 'Loading more inventory items...';

  @override
  String get itemsLoadMore => 'Load More Items';

  @override
  String get itemsLocationChipPrefix => 'Location';

  @override
  String get itemsLocationIdsLabel => 'Locations';

  @override
  String get itemsNoLocation => 'No location';

  @override
  String get itemsNoLocations => 'No locations selected';

  @override
  String get itemsNoResultsBody =>
      'Try changing the search, filters, or sorting to see more inventory.';

  @override
  String get itemsNoResultsTitle => 'No matching inventory items';

  @override
  String get itemsNoTags => 'No tags';

  @override
  String get itemsNoValue => 'No value';

  @override
  String get itemsPerPageLabel => 'Items Per Page';

  @override
  String itemsPerPageValue(int count) {
    return '$count per page';
  }

  @override
  String get itemsPhotoFilterAny => 'Any';

  @override
  String get itemsPhotoFilterLabel => 'Has Photos';

  @override
  String get itemsPlaceholderBody =>
      'Search, filters, and inventory lists will appear here after the items phase.';

  @override
  String get itemsPlaceholderTitle => 'Items Coming Next';

  @override
  String get itemsQuantityFieldHelper =>
      'Set Custom Field only supports quantity in Phase 5.';

  @override
  String get itemsQuantityFieldLabel => 'Quantity';

  @override
  String itemsQuantityValue(int count) {
    return 'Quantity: $count';
  }

  @override
  String get itemsQueryError =>
      'Inventory results could not refresh. The current results are still available.';

  @override
  String get itemsRefreshing => 'Refreshing inventory';

  @override
  String get itemsRetry => 'Reload Inventory';

  @override
  String get itemsRetryLoadMore => 'Retry Loading More Items';

  @override
  String get itemsSearchHint => 'Search items, tags, locations';

  @override
  String get itemsSearchTipsAssetId =>
      'Start with # to jump directly to an item by asset ID — e.g. #ABC-001';

  @override
  String get itemsSearchTipsFilter =>
      'Tap the filter icon to narrow by location, category, or tag';

  @override
  String get itemsSearchTipsKeyword =>
      'Type any word to search by name, notes, or description';

  @override
  String get itemsSearchTipsTitle => 'Search Tips';

  @override
  String itemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items selected',
      one: '1 item selected',
      zero: 'No items selected',
    );
    return '$_temp0';
  }

  @override
  String itemsShownCount(int shownCount, int totalCount) {
    return '$shownCount of $totalCount items shown';
  }

  @override
  String get itemsSortName => 'Name';

  @override
  String get itemsSortNewest => 'Newest Items';

  @override
  String get itemsSortTooltip => 'Sort Inventory Results';

  @override
  String get itemsSortUpdated => 'Recently Updated';

  @override
  String get itemsSortValueHigh => 'Price: High to Low';

  @override
  String get itemsSortValueLow => 'Price: Low to High';

  @override
  String get itemsTableColCategory => 'Category';

  @override
  String get itemsTableColCondition => 'Condition';

  @override
  String get itemsTableColLocation => 'Location';

  @override
  String get itemsTableColName => 'Name';

  @override
  String get itemsTableColValue => 'Price';

  @override
  String get itemsTagChipPrefix => 'Tag';

  @override
  String get itemsTagIdsLabel => 'Tags';

  @override
  String get itemsTaxonomyFiltersUpdated =>
      'Some saved taxonomy filters were removed because they no longer exist.';

  @override
  String get itemsViewToggleGrid => 'Grid view';

  @override
  String get itemsViewToggleTable => 'Table view';

  @override
  String get itemsWithoutPhotos => 'Without Photos';

  @override
  String get itemTagsSection => 'Item Tags';

  @override
  String itemUpdatedAt(String dateTime) {
    return 'Updated $dateTime';
  }

  @override
  String get itemValidationLocationRequired =>
      'Choose a location before saving this item.';

  @override
  String get itemValidationNameRequired => 'Enter an item name before saving.';

  @override
  String get itemValidationQuantityRequired =>
      'Enter a quantity before saving this item.';

  @override
  String get itemValidationValueRequired =>
      'Enter a value before saving this item.';

  @override
  String itemValueLabel(String value) {
    return 'Value: $value';
  }

  @override
  String get keepMeSignedIn => 'Keep me signed in';

  @override
  String get labelMakerDialogDescription =>
      'Preview the label, then download or print.';

  @override
  String get labelMakerDialogTitle => 'Print label';

  @override
  String get labelMakerDownloadAction => 'Download PNG';

  @override
  String get labelMakerDownloadError => 'Could not save label.';

  @override
  String get labelMakerDownloadSuccess => 'Label saved.';

  @override
  String get labelMakerLoadError => 'Could not load label.';

  @override
  String get labelMakerLoading => 'Loading label…';

  @override
  String get labelMakerPrintAction => 'Print';

  @override
  String get labelMakerServerPrintAction => 'Send to printer';

  @override
  String get labelMakerServerPrintError => 'Could not send to printer.';

  @override
  String get labelMakerServerPrintSuccess => 'Sent to printer.';

  @override
  String get labelTabLabel => 'Label';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageLabel => 'Language';

  @override
  String get lendingBorrowerNameLabel => 'Borrower Name';

  @override
  String get lendingBorrowerNameRequired =>
      'Enter a borrower name before saving.';

  @override
  String get lendingDeleteAction => 'Delete Lending Record';

  @override
  String get lendingDeleteConfirmAction => 'Delete Lending Record';

  @override
  String lendingDeleteDialogBody(String borrowerName) {
    return 'Delete the lending record for $borrowerName? This cannot be undone.';
  }

  @override
  String get lendingDeleteDialogTitle => 'Delete Lending Record';

  @override
  String get lendingDeleteError =>
      'Hoomi could not delete this lending record. Try again.';

  @override
  String get lendingEmptyBody =>
      'Track who has borrowed this item. Tap Lend Item to record a loan.';

  @override
  String get lendingEmptyTitle => 'No lending records yet';

  @override
  String get lendingExpectedReturnLabel => 'Expected Return Date';

  @override
  String get lendingLendAction => 'Lend Item';

  @override
  String get lendingLentDateLabel => 'Lend Date';

  @override
  String get lendingLentDateRequired => 'Enter a lend date before saving.';

  @override
  String get lendingLoadError =>
      'Hoomi could not load lending records. Check the connection and try again.';

  @override
  String get lendingMarkReturnedAction => 'Mark as Returned';

  @override
  String get lendingNoActiveLoans => 'No active loans';

  @override
  String get lendingNoHistory => 'No lending history';

  @override
  String get lendingNotesLabel => 'Notes';

  @override
  String get lendingReloadAction => 'Reload Lending';

  @override
  String get lendingReturnError =>
      'Hoomi could not mark this item as returned. Try again.';

  @override
  String get lendingReturnSuccess => 'Marked as returned.';

  @override
  String get lendingSaveAction => 'Save Lending';

  @override
  String get lendingSaveError =>
      'Hoomi could not save this lending record. Review the fields and try again.';

  @override
  String get lendingSectionActive => 'Active';

  @override
  String get lendingSectionHistory => 'History';

  @override
  String get lendingSheetTitle => 'Lend This Item';

  @override
  String get lendingStatusActive => 'Active';

  @override
  String get lendingStatusReturned => 'Returned';

  @override
  String get lifetimeWarrantyLabel => 'Lifetime Warranty ✓';

  @override
  String get location => 'Location';

  @override
  String get locationBreadcrumbLabel => 'Path';

  @override
  String get locationBulkCancel => 'Cancel';

  @override
  String locationBulkDeleteConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count items?',
      one: 'Delete 1 item?',
    );
    return '$_temp0';
  }

  @override
  String get locationBulkDeleteDescription =>
      'This permanently removes the selected items.';

  @override
  String locationBulkDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items processed',
      one: '1 item processed',
    );
    return '$_temp0';
  }

  @override
  String locationBulkDuplicateApply(int count) {
    return 'Duplicate $count items';
  }

  @override
  String get locationBulkDuplicateCountLabel => 'How many copies per item?';

  @override
  String get locationBulkDuplicateDefaultSuffix => ' (Copy)';

  @override
  String get locationBulkDuplicateSuffixLabel => 'Name suffix (optional)';

  @override
  String get locationBulkDuplicateTitle => 'Duplicate items';

  @override
  String get locationBulkFailed => 'Bulk action could not be completed.';

  @override
  String locationBulkMaintenanceApply(int count) {
    return 'Apply to $count items';
  }

  @override
  String get locationBulkMaintenanceCost => 'Cost';

  @override
  String get locationBulkMaintenanceName => 'Task name';

  @override
  String get locationBulkMaintenanceNotes => 'Notes';

  @override
  String get locationBulkMaintenanceScheduled => 'Scheduled date';

  @override
  String get locationBulkMaintenanceTitle => 'Create maintenance entry';

  @override
  String locationBulkPartial(int done, int failed) {
    return '$done succeeded, $failed failed';
  }

  @override
  String locationBulkProgressLabel(int done, int total) {
    return '$done of $total';
  }

  @override
  String get locationFilterTooltip => 'Filter';

  @override
  String locationItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get locationLabelAction => 'Print location label';

  @override
  String get locationLabelDialogTitle => 'Location label';

  @override
  String get locationLabelPrintAction => 'Print';

  @override
  String get locationLabelShareAction => 'Share';

  @override
  String get locations => 'Locations';

  @override
  String get locationsAddMarker => 'Add Marker';

  @override
  String get locationsAddTooltip => 'Add Location';

  @override
  String get locationsCatalogEmptyHint => 'Catalog unavailable';

  @override
  String get locationsCatalogFilterAllLabel => 'All';

  @override
  String get locationsCatalogFilterItemTypesLabel => 'Filter by item type';

  @override
  String get locationsCatalogFilterModulesLabel => 'Filter by module';

  @override
  String get locationsCatalogStoresLabel => 'What this location stores';

  @override
  String get locationsCatalogTypeFoodHeader => 'Food';

  @override
  String get locationsCatalogTypeOtherHeader => 'Other';

  @override
  String get locationsCatalogTypeSuppliesHeader => 'Supplies';

  @override
  String get locationsCatalogUsedByLabel => 'Used by modules';

  @override
  String get locationsCollapseAll => 'Collapse All';

  @override
  String get locationsDeleteFloorPlan => 'Delete Floor Plan';

  @override
  String get locationsDeleteFloorPlanBody =>
      'This will permanently delete the floor plan image and all markers.';

  @override
  String get locationsDeleteFloorPlanConfirm => 'Delete';

  @override
  String get locationsDeleteFloorPlanDismiss => 'Keep Floor Plan';

  @override
  String get locationsDeleteFloorPlanTitle => 'Delete floor plan?';

  @override
  String get locationSearchHint => 'Search items at this location';

  @override
  String get locationsExpandAll => 'Expand All';

  @override
  String get locationsFloorPlan => 'Floor Plan';

  @override
  String get locationsFloorPlanEmpty => 'No floor plan yet';

  @override
  String get locationsFloorPlanEmptyBody =>
      'Upload an image to map where items live in this location.';

  @override
  String get locationsFloorPlanFallbackTitle => 'Floor Plan';

  @override
  String get locationsFloorPlanLoadError =>
      'Hoomi could not load the floor plan. Check the connection and try again.';

  @override
  String get locationsFloorPlanSaveError =>
      'Hoomi could not save marker changes. Try again.';

  @override
  String locationsFloorPlanTitle(String locationName) {
    return '$locationName — Floor Plan';
  }

  @override
  String get locationsFloorPlanUploadError =>
      'Hoomi could not upload the floor plan. Check the connection and try again.';

  @override
  String get locationsItemSearchEmpty =>
      'No items match your search — try a different term.';

  @override
  String get locationsItemSearchHint => 'Search items...';

  @override
  String get locationsItemSearchTitle => 'Select Item';

  @override
  String get locationsLoadError =>
      'Hoomi could not load locations. Check the connection and try again.';

  @override
  String get locationsLoading => 'Loading locations...';

  @override
  String get locationsMarkerPlacementHint =>
      'Tap anywhere on the floor plan to place a marker.';

  @override
  String get locationsModule => 'Locations';

  @override
  String get locationsMoreOptions => 'More options';

  @override
  String get locationSortTooltip => 'Sort';

  @override
  String get locationsRefreshError =>
      'Failed to refresh locations. Check your connection.';

  @override
  String get locationsReloadAction => 'Reload Locations';

  @override
  String locationsRemoveMarkerBody(String itemName) {
    return 'This will remove the \"$itemName\" marker from the floor plan.';
  }

  @override
  String get locationsRemoveMarkerConfirm => 'Remove';

  @override
  String get locationsRemoveMarkerDismiss => 'Keep Marker';

  @override
  String get locationsRemoveMarkerTitle => 'Remove marker?';

  @override
  String get locationsShowItems => 'Show Items';

  @override
  String get locationsUploadFloorPlan => 'Upload Floor Plan';

  @override
  String get locationViewToggleGrid => 'Grid view';

  @override
  String get locationViewToggleTable => 'Table view';

  @override
  String get loginBackendError =>
      'Hoomi could not sign you in. Check your details and try again.';

  @override
  String get loginBody =>
      'Sign in to your Hoomi server. Your data stays where you host it.';

  @override
  String get loginEmailInvalid => 'Enter a valid email address';

  @override
  String get loginEmailRequired => 'Email is required';

  @override
  String get loginHeading => 'Welcome back';

  @override
  String get loginPasswordRequired => 'Password is required';

  @override
  String loginServerRow(String host) {
    return 'Server: $host';
  }

  @override
  String get loginServerChange => 'Change';

  @override
  String get maintenanceAddAction => 'Add Maintenance';

  @override
  String get maintenanceCompletedToggleLabel => 'Mark as Completed';

  @override
  String get maintenanceCostLabel => 'Cost';

  @override
  String get maintenanceDeleteAction => 'Delete Maintenance';

  @override
  String get maintenanceDeleteConfirmAction => 'Delete Maintenance';

  @override
  String maintenanceDeleteConfirmBody(String name) {
    return '$name will be permanently removed.';
  }

  @override
  String get maintenanceDeleteConfirmCancel => 'Keep Entry';

  @override
  String get maintenanceDeleteConfirmTitle => 'Delete maintenance entry?';

  @override
  String maintenanceDeleteDialogBody(String maintenanceName) {
    return 'Delete $maintenanceName? This record will be permanently removed.';
  }

  @override
  String get maintenanceDeleteDialogTitle => 'Delete Maintenance';

  @override
  String get maintenanceDeletedSnackbar => 'Entry deleted';

  @override
  String get maintenanceDeleteError =>
      'Hoomi could not delete this maintenance record. Try again.';

  @override
  String get maintenanceDeleteErrorSnackbar =>
      'Could not delete entry. Try again.';

  @override
  String get maintenanceEditAction => 'Edit Maintenance';

  @override
  String get maintenanceEmptyBody =>
      'Schedule and track maintenance for this item. Tap Add Maintenance to get started.';

  @override
  String get maintenanceEmptyCompletedBody =>
      'Entries marked complete will appear here.';

  @override
  String get maintenanceEmptyCompletedTitle => 'No completed maintenance';

  @override
  String get maintenanceEmptyScheduledBody =>
      'Tap + to schedule maintenance for one of your items.';

  @override
  String get maintenanceEmptyScheduledTitle => 'No scheduled maintenance';

  @override
  String get maintenanceEmptyTitle => 'No maintenance records yet';

  @override
  String get maintenanceHistoryTitle => 'Maintenance History';

  @override
  String get maintenanceLoadError =>
      'Hoomi could not load maintenance records. Check the connection and try again.';

  @override
  String get maintenanceMarkCompleteAction => 'Mark as Completed';

  @override
  String get maintenanceMarkCompleteError =>
      'Hoomi could not update this record. Try again.';

  @override
  String get maintenanceMarkCompleteErrorSnackbar =>
      'Could not mark complete. Try again.';

  @override
  String get maintenanceMarkCompleteSuccess => 'Marked as completed.';

  @override
  String get maintenanceMarkedCompleteSnackbar => 'Marked as complete';

  @override
  String get maintenanceUndoCompleteAction => 'Undo';

  @override
  String get maintenanceCompletionUndoneSnackbar => 'Marked as not done';

  @override
  String get maintenanceUndoCompleteErrorSnackbar =>
      'Could not undo. Try again.';

  @override
  String get maintenanceModule => 'Maintenance';

  @override
  String get maintenanceNameLabel => 'Maintenance Name';

  @override
  String get maintenanceNameRequired =>
      'Enter a maintenance name before saving.';

  @override
  String get maintenanceNotesLabel => 'Notes';

  @override
  String get maintenanceReloadAction => 'Reload Maintenance';

  @override
  String get maintenanceSaveAction => 'Save Maintenance';

  @override
  String get maintenanceSaveError =>
      'Hoomi could not save this maintenance record. Review the fields and try again.';

  @override
  String get maintenanceScheduledDateLabel => 'Scheduled Date';

  @override
  String get maintenanceSheetTitleCreate => 'Add Maintenance Record';

  @override
  String get maintenanceSheetTitleEdit => 'Edit Maintenance Record';

  @override
  String get maintenanceStatusCompleted => 'Completed';

  @override
  String get maintenanceStatusPending => 'Pending';

  @override
  String get maintenanceStatusScheduled => 'Scheduled';

  @override
  String get maintenanceTabCompleted => 'Completed';

  @override
  String get maintenanceTabScheduled => 'Scheduled';

  @override
  String get markConsumed => 'Mark Consumed';

  @override
  String get mcpConfigAccessAdmin => 'Admin';

  @override
  String get mcpConfigAccessLevel => 'Access Level';

  @override
  String get mcpConfigAccessRead => 'Read';

  @override
  String get mcpConfigAccessWrite => 'Write';

  @override
  String get mcpConfigAdminOperations => 'Allow Admin Operations';

  @override
  String get mcpConfigEnabled => 'Enable MCP';

  @override
  String get mcpConfigLoadError => 'Could not load MCP configuration.';

  @override
  String get mcpConfigSaved => 'MCP configuration saved';

  @override
  String get mcpConfigTitle => 'MCP Configuration';

  @override
  String mealPlanAddToShoppingButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count recipes to shopping list',
      one: 'Add 1 recipe to shopping list',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanAssignFailure => 'Couldn\'t add the meal. Try again.';

  @override
  String get mealPlanAssignSuccess => 'Meal added to the plan.';

  @override
  String get mealPlanBulkBody =>
      'Choose a date range. Each recipe is added once.';

  @override
  String mealPlanBulkDone(int count, int created, int skipped) {
    return 'Added $count recipe(s) ($created items, $skipped skipped)';
  }

  @override
  String mealPlanBulkFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes could not be added.',
      one: '1 recipe could not be added.',
    );
    return '$_temp0';
  }

  @override
  String mealPlanBulkProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get mealPlanBulkTitle => 'Add planned recipes to a list';

  @override
  String get mealPlanDaySheetAddMeal => 'Add Meal';

  @override
  String get mealPlanDaySheetAssign => 'Assign';

  @override
  String get mealPlanDaySheetRouteName => 'Meal plan day';

  @override
  String get mealPlanDaySheetSubtitle =>
      'Review the day or assign another recipe.';

  @override
  String get mealPlanEmptyInRange => 'No meals in range.';

  @override
  String get mealPlanLegendTitle => 'Meal types';

  @override
  String get mealPlanLoadErrorBody =>
      'The calendar is still available. Check your connection and try again.';

  @override
  String get mealPlanLoadErrorTitle => 'Couldn\'t load this month';

  @override
  String get mealPlanLoading => 'Loading meal plan';

  @override
  String mealPlanMealsForDate(String date) {
    return 'Meals for $date';
  }

  @override
  String get mealPlanMealTypeLabel => 'Meal type';

  @override
  String mealPlanMoreMealsShort(int count) {
    return '+$count';
  }

  @override
  String get mealPlanNextMonth => 'Next month';

  @override
  String get mealPlanNoActiveList => 'Create a shopping list first.';

  @override
  String get mealPlanNoMealsForDay => 'No meals are planned for this day.';

  @override
  String get mealPlanNoMealsThisMonth => 'No meals planned this month';

  @override
  String get mealPlanNoMealsThisMonthBody =>
      'Select a day in the calendar to add your first meal.';

  @override
  String get mealPlanNoRecipes =>
      'Create a recipe before adding it to the meal plan.';

  @override
  String get mealPlanNotesLabel => 'Notes (optional)';

  @override
  String get mealPlanPickEndDate => 'Choose end date';

  @override
  String get mealPlanPickStartDate => 'Choose start date';

  @override
  String get mealPlanPlannedMeals => 'Planned meals';

  @override
  String get mealPlanPreviousMonth => 'Previous month';

  @override
  String get mealPlanRangeFrom => 'From';

  @override
  String get mealPlanRangeTo => 'To';

  @override
  String get mealPlanRecipeLabel => 'Recipe';

  @override
  String get mealPlanRecipeRequired => 'Select a recipe.';

  @override
  String mealPlanRecipesInRange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes in this range',
      one: '1 recipe in this range',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanRecipesLoadFailure =>
      'Couldn\'t load recipes. Check your connection and try again.';

  @override
  String get mealPlanRecipesLoading => 'Loading recipes…';

  @override
  String get mealPlanRemoveAction => 'Remove meal';

  @override
  String mealPlanRemoveBody(String recipeName) {
    return 'Remove $recipeName from this day?';
  }

  @override
  String get mealPlanRemoveFailure => 'Couldn\'t remove the meal. Try again.';

  @override
  String get mealPlanRemoveSuccess => 'Meal removed from the plan.';

  @override
  String get mealPlanRemoveTitle => 'Remove planned meal?';

  @override
  String mealPlanRemoveTooltip(String recipeName) {
    return 'Remove $recipeName';
  }

  @override
  String get mealPlanRetry => 'Try again';

  @override
  String get mealPlanSubtitle =>
      'Plan meals by day, then move the recipes you need to a shopping list.';

  @override
  String get mealPlanTitle => 'Meal Plan';

  @override
  String get mealPlanToday => 'Today';

  @override
  String get mealSlotBreakfast => 'Breakfast';

  @override
  String get mealSlotDinner => 'Dinner';

  @override
  String get mealSlotLunch => 'Lunch';

  @override
  String get mealSlotSnack => 'Snack';

  @override
  String get mealPlanPreviousWeek => 'Previous week';

  @override
  String get mealPlanNextWeek => 'Next week';

  @override
  String get mealPlanShowWeek => 'Show week';

  @override
  String get mealPlanShowMonth => 'Show month';

  @override
  String get mealPlanAddMeal => 'Plan a meal';

  @override
  String get mealPlanNoMealsThisWeek => 'No meals planned this week';

  @override
  String get mealPlanLoadErrorPeriod => 'Couldn\'t load your meal plan';

  @override
  String mealPlanDayMealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals planned',
      one: '1 meal planned',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanOpenRecipe => 'Open recipe';

  @override
  String mealPlanEntryActions(String recipeName) {
    return 'More actions for $recipeName';
  }

  @override
  String get mealPlanEditEntry => 'Edit meal';

  @override
  String get mealPlanDateLabel => 'Date';

  @override
  String get mealPlanEditSuccess => 'Meal updated.';

  @override
  String get mealPlanEditFailure => 'Couldn\'t update the meal. Try again.';

  @override
  String mealPlanRemovedUndo(String recipeName) {
    return '$recipeName removed.';
  }

  @override
  String get mealPlanUndo => 'Undo';

  @override
  String get mealPlanUndoFailure => 'Couldn\'t restore the meal.';

  @override
  String get mealPlanDuplicateEntry =>
      'This recipe is already planned for this meal.';

  @override
  String mealPlanBulkSummary(int count, int created, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes added: $created items added, $skipped skipped.',
      one: '1 recipe added: $created items added, $skipped skipped.',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanBulkBodyScaled =>
      'Pick a date range. Ingredients are scaled to how often each recipe is planned.';

  @override
  String get mealPlanRangeLabel => 'Date range';

  @override
  String get mealPlanPickRange => 'Choose date range';

  @override
  String get mealPlanBulkAllFailed => 'Couldn\'t add the recipes. Try again.';

  @override
  String get memberRemove => 'Remove Member';

  @override
  String get memberRemoveBody =>
      'This member will lose access to the collection.';

  @override
  String get memberRemoveCancel => 'Discard';

  @override
  String get memberRemoveConfirm => 'Remove Member';

  @override
  String memberRemoveTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get membersEmpty => 'No members yet.';

  @override
  String get membersEmptyHint => 'Invite someone using the Invitations screen.';

  @override
  String get membersLoadError =>
      'Members could not be loaded. Pull down to retry.';

  @override
  String get membersSearchHint => 'Search members…';

  @override
  String get membersTile => 'Members';

  @override
  String get membersTitle => 'Members';

  @override
  String get modulePlaceholderBody =>
      'This module route is ready now. Its full workflow will arrive in a later phase.';

  @override
  String get modulePlaceholderTitle => 'Module Coming Next';

  @override
  String get more => 'More';

  @override
  String moreProfileRole(String collection, String role) {
    return '$collection · $role';
  }

  @override
  String get moreHousehold => 'Household';

  @override
  String get moreInviteSomeone => 'Invite someone';

  @override
  String get moreInviteSomeoneSub => 'Send a link or code';

  @override
  String get moreSwitchHousehold => 'Switch household';

  @override
  String get moreCollectionSettings => 'Collection settings';

  @override
  String get moreMakeItYours => 'Make it yours';

  @override
  String get moreLookAndFeelSub => 'Colours, glass, text size';

  @override
  String get moreYourAppsSub => 'Turn apps on or off';

  @override
  String get moreAllAppsSub => 'Open any of your apps';

  @override
  String get moreAccessData => 'Access & data';

  @override
  String moreNotificationsNew(int count) {
    return '$count new';
  }

  @override
  String get moreNotificationsNone => 'Nothing new';

  @override
  String get moreSecurity => 'Security & sign-in';

  @override
  String get moreSecuritySub => 'Two-step sign-in, passkeys, sessions';

  @override
  String get moreSyncBackup => 'Sync & backup';

  @override
  String get moreHelp => 'Help';

  @override
  String get moreHelpTips => 'Help & tips';

  @override
  String get moreHelpTipsSub => 'Guides and support links';

  @override
  String get moreHelpDocs => 'Documentation';

  @override
  String get moreHelpReportBug => 'Report a bug';

  @override
  String get moreHelpRequestFeature => 'Request a feature';

  @override
  String get moreShowWelcome => 'Show welcome again';

  @override
  String get moreShowWelcomeSub => 'Replay the first steps';

  @override
  String get moreAdvanced => 'Advanced';

  @override
  String get moreAdvancedSub => 'Server address and developer options';

  @override
  String get name => 'Name';

  @override
  String get nameLabel => 'Name';

  @override
  String get navTags => 'Tags';

  @override
  String get newPasswordLabel => 'New Password';

  @override
  String get newToHoomi => 'New to Hoomi?';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get noAttachments => 'No attachments';

  @override
  String get noCustomFields => 'No custom fields';

  @override
  String get noDate => 'No date';

  @override
  String get noItemPhotosYet => 'No item photos yet';

  @override
  String get noMaintenanceHistoryBody =>
      'Maintenance records for this item will appear here.';

  @override
  String get noMaintenanceHistoryTitle => 'No maintenance history yet';

  @override
  String get noResults => 'No Results';

  @override
  String get noSubItems => 'No sub-items';

  @override
  String get notesAttachmentsSection => 'Notes & Attachments';

  @override
  String get notifBell => 'Notifications';

  @override
  String get notifDeleteError => 'Could not delete notification. Try again.';

  @override
  String get notifEmptyBody => 'No notifications yet. Check back later.';

  @override
  String get notifEmptyTitle => 'All caught up';

  @override
  String get notificationChannelsEmailDigest => 'Email Digest';

  @override
  String get notificationChannelsLoadError =>
      'Could not load channel settings.';

  @override
  String get notificationChannelsPushEnabled => 'Push Notifications';

  @override
  String get notificationChannelsQuietHours => 'Quiet Hours';

  @override
  String get notificationChannelsQuietHoursEnd => 'End';

  @override
  String get notificationChannelsQuietHoursOff => 'Off';

  @override
  String get notificationChannelsQuietHoursStart => 'Start';

  @override
  String get notificationChannelsSaved => 'Channel settings saved';

  @override
  String get notificationChannelsTitle => 'Notification Channels';

  @override
  String get notificationLogExportCsv => 'Export CSV';

  @override
  String notificationLogRetried(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retried $count notifications.',
      one: 'Retried 1 notification.',
      zero: 'No failed notifications to retry.',
    );
    return '$_temp0';
  }

  @override
  String get notificationLogRetryFailed => 'Retry Failed';

  @override
  String get notificationsModule => 'Notifications';

  @override
  String get notificationsToggleDescription =>
      'Show a banner when a notification arrives while Hoomi is open.';

  @override
  String get notificationsToggleLabel => 'In-app alerts';

  @override
  String get notifierCreate => 'Add';

  @override
  String get notifierCreateTitle => 'New Notifier';

  @override
  String get notifierDelete => 'Delete';

  @override
  String get notifierEditTitle => 'Edit Notifier';

  @override
  String get notifierIsActive => 'Active';

  @override
  String get notifierName => 'Name';

  @override
  String get notifierSave => 'Save';

  @override
  String get notifiersEmpty => 'No webhook notifiers yet.';

  @override
  String get notifiersEmptyHint =>
      'Add one to send alerts to Discord, Slack, Telegram and more.';

  @override
  String get notifiersLoadError =>
      'Webhook notifiers could not be loaded. Pull down to retry.';

  @override
  String get notifiersTile => 'Webhook Notifiers';

  @override
  String get notifiersTitle => 'Webhook Notifiers';

  @override
  String get notifierTestFailed => 'Test failed.';

  @override
  String get notifierTestSuccess => 'Test notification sent.';

  @override
  String get notifierUrl => 'Shoutrrr URL';

  @override
  String get notifierUrlHint => 'e.g. ntfy://topic';

  @override
  String get notifLoadError => 'Could not load notifications. Pull to refresh.';

  @override
  String get notifMarkAllRead => 'Mark all read';

  @override
  String get notifMarkAllReadError => 'Could not mark all as read. Try again.';

  @override
  String get notifPrefEmailLabel => 'Email notifications';

  @override
  String get notifPreferencesTitle => 'Notification Preferences';

  @override
  String get notifPrefInAppLabel => 'In-app notifications';

  @override
  String get notifPrefPushLabel => 'Push notifications';

  @override
  String get notifScreenTitle => 'Notifications';

  @override
  String notifNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new',
      one: '1 new',
      zero: 'Nothing new',
    );
    return '$_temp0';
  }

  @override
  String get notifNothingToOpen => 'Nothing to open for this notification';

  @override
  String get notifPrefOtherGroup => 'Other';

  @override
  String get nullFieldPlaceholder => '—';

  @override
  String get ocrFailureSnackbar =>
      'Couldn\'t read receipt — fill fields manually.';

  @override
  String get ocrSuccessBannerDismiss => 'Dismiss';

  @override
  String get ocrSuccessBannerText => 'Receipt scanned — fields pre-filled.';

  @override
  String get ocrSuccessBannerUndo => 'Undo';

  @override
  String get onboardingCommonBack => 'Back';

  @override
  String get onboardingCommonFinish => 'Finish';

  @override
  String get onboardingCommonNext => 'Next';

  @override
  String get onboardingStepCurrencySubtitle => 'Used for prices and reports.';

  @override
  String get onboardingStepCurrencyTitle => 'Choose your currency';

  @override
  String get onboardingStepDashboardBody =>
      'We\'ll pick widgets based on what you chose.';

  @override
  String get onboardingStepDashboardCta => 'Use defaults';

  @override
  String get onboardingStepDashboardSkip => 'Skip';

  @override
  String get onboardingStepDashboardTitle => 'Your dashboard';

  @override
  String get onboardingStepDashboardWhereToFind =>
      'Find them in the menu or in More › Modules.';

  @override
  String get onboardingStepLanguageSubtitle =>
      'We\'ll translate the whole app.';

  @override
  String get onboardingStepLanguageTitle => 'Choose your language';

  @override
  String get onboardingStepModulesClear => 'Clear optional';

  @override
  String get onboardingStepModulesCoreLocked => 'Always on';

  @override
  String onboardingStepModulesCount(int n, int total) {
    return '$n of $total picked';
  }

  @override
  String get onboardingStepModulesSelectAll => 'Select optional';

  @override
  String get onboardingStepModulesSubtitle =>
      'Turn off anything you don\'t need — change anytime.';

  @override
  String get onboardingStepModulesTitle => 'Pick what you\'ll track';

  @override
  String get onboardingWelcomeBody => 'Your home, organized your way.';

  @override
  String get onboardingWelcomeCta => 'Get started';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Hoomi';

  @override
  String get onboardingWelcomeLead =>
      'Keep track of everything at home: your things, food, bills and more. All in one place, shared with your family.';

  @override
  String get onboardingLangCurrencyTitle => 'Language & currency';

  @override
  String get onboardingLangCurrencySubtitle =>
      'Choose how Hoomi talks to you and shows prices.';

  @override
  String get onboardingLanguage => 'Language';

  @override
  String get onboardingCurrency => 'Currency';

  @override
  String get onboardingAppsTitle => 'What do you want to keep track of?';

  @override
  String onboardingAppsSubtitle(String items, String rooms) {
    return 'Pick as many as you like. $items and $rooms are always included.';
  }

  @override
  String get onboardingLookTitle => 'Pick a look';

  @override
  String get onboardingLookSubtitle =>
      'You can change colours, glass and text size later in Look & feel.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingContinueToSignIn => 'Continue to sign in';

  @override
  String get onboardingDone => 'Done';

  @override
  String get onboardingFinishError =>
      'Couldn\'t finish setup. Please try again.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String onboardingStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get splashWordmark => 'hoomi';

  @override
  String get splashTagline => 'your home, organised.';

  @override
  String get openModuleDrawer => 'Open Module Drawer';

  @override
  String get openSourceLicensesLabel => 'Open Source Licenses';

  @override
  String get orContinueWith => 'Or continue with';

  @override
  String get pantryAddToShoppingListAction => 'Add to list';

  @override
  String get pantryAddToShoppingListSuccess => 'Added to shopping list';

  @override
  String get pantryAddToShoppingListTitle => 'Add to a shopping list';

  @override
  String pantryFoodCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods at home',
      one: '1 food at home',
    );
    return '$_temp0';
  }

  @override
  String get pantryUseSoon => 'Use these soon';

  @override
  String pantryGoodFor(String duration) {
    return 'Good for $duration';
  }

  @override
  String get pantryGoodForToday => 'Good for today';

  @override
  String get pantryGoodForTomorrow => 'Good for tomorrow';

  @override
  String pantryUseOne(String name) {
    return 'Use one $name';
  }

  @override
  String pantryAddOne(String name) {
    return 'Add one $name';
  }

  @override
  String pantryUsedUp(String name) {
    return '$name used up';
  }

  @override
  String pantryRunningLow(String amount) {
    return 'Running low · $amount left';
  }

  @override
  String pantryAmountLeft(String amount) {
    return '$amount left';
  }

  @override
  String get pantryBuy => 'Buy';

  @override
  String get pantryAtAGlance => 'At a glance';

  @override
  String get pantryStockLevel => 'Stock level';

  @override
  String get pantryBatchDeleteAction => 'Delete';

  @override
  String get pantryBatchDeleteDescription =>
      'This stock batch will be removed permanently.';

  @override
  String get pantryBatchDeleteSuccess => 'Batch deleted';

  @override
  String get pantryBatchDeleteTitle => 'Delete batch?';

  @override
  String get pantryBatchEditAction => 'Edit';

  @override
  String get pantryBatchesClearFilters => 'Clear filters';

  @override
  String get pantryBatchesEmptyBody => 'Add a batch to track stock and expiry.';

  @override
  String get pantryBatchesEmptyCta => 'Add first batch';

  @override
  String get pantryBatchesEmptyTitle => 'No batches yet';

  @override
  String get pantryBatchesError => 'Could not load batches.';

  @override
  String get pantryBatchesFilterActive => 'Active';

  @override
  String get pantryBatchesFilterAll => 'All';

  @override
  String get pantryBatchesFilterConsumed => 'Consumed';

  @override
  String get pantryBatchesFilterExpired => 'Expired';

  @override
  String get pantryBatchesFilterExpiringSoon => 'Expiring soon';

  @override
  String get pantryBatchesLoading => 'Loading batches...';

  @override
  String get pantryBatchesNoResultsBody =>
      'Change the search or filters to see more batches.';

  @override
  String get pantryBatchesNoResultsTitle => 'No matching batches';

  @override
  String pantryBatchesQuantityValue(String quantity) {
    return 'Quantity: $quantity';
  }

  @override
  String get pantryBatchesSearchHint =>
      'Search batches, lots, manufacturers, or notes';

  @override
  String pantryBatchesShowingCount(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get pantryBatchesSortApply => 'Apply sort';

  @override
  String get pantryBatchesSortAscending => 'Ascending';

  @override
  String get pantryBatchesSortButton => 'Sort';

  @override
  String get pantryBatchesSortBy => 'Sort batches by';

  @override
  String get pantryBatchesSortDescending => 'Descending';

  @override
  String get pantryBatchesSummaryActive => 'Active batches';

  @override
  String get pantryBatchesSummaryExpired => 'Expired batches';

  @override
  String get pantryBatchesSummaryExpiring => 'Expiring soon';

  @override
  String get pantryBatchesSummaryTotal => 'Total batches';

  @override
  String get pantryBatchesTitle => 'Batches';

  @override
  String get pantryBatchesViewGrid => 'Grid';

  @override
  String get pantryBatchesViewList => 'List';

  @override
  String get pantryBatchesViewTable => 'Table';

  @override
  String get pantryBatchExpiryDateLabel => 'Expiry date (optional)';

  @override
  String get pantryBatchExpiryDateNotSet => 'Not set';

  @override
  String get pantryBatchFormAddTitle => 'Add restock';

  @override
  String get pantryBatchFormEditTitle => 'Edit stock batch';

  @override
  String get pantryBatchLotLabel => 'Lot';

  @override
  String get pantryBatchManufacturerLabel => 'Manufacturer';

  @override
  String get pantryBatchNotesLabel => 'Notes';

  @override
  String get pantryBatchNumberLabel => 'Batch number';

  @override
  String get pantryBatchPriceInvalid => 'Enter a valid price';

  @override
  String get pantryBatchPriceLabel => 'Price';

  @override
  String get pantryBatchPurchaseDateLabel => 'Purchase date (optional)';

  @override
  String get pantryBatchPurchaseDateNotSet => 'Not set';

  @override
  String pantryBatchPurchasedOn(String date) {
    return 'Purchased on $date';
  }

  @override
  String get pantryBatchQtyLabel => 'Quantity';

  @override
  String get pantryBatchQtyMustBePositive =>
      'Quantity must be greater than zero';

  @override
  String get pantryBatchQtyRequired => 'Quantity is required';

  @override
  String get pantryBatchUpdated => 'Batch updated';

  @override
  String get pantryCategoriesClearSearch => 'Clear search';

  @override
  String get pantryCategoriesEmpty => 'No categories yet';

  @override
  String get pantryCategoriesEmptyBody =>
      'Create a category to organise your supplies.';

  @override
  String get pantryCategoriesError =>
      'Could not load categories. Please try again.';

  @override
  String get pantryCategoriesLoading => 'Loading categories…';

  @override
  String pantryCategoriesNoResults(String query) {
    return 'No categories match \"$query\"';
  }

  @override
  String get pantryCategoriesSearchHint => 'Search categories';

  @override
  String get pantryCategoriesSortByName => 'Sort by name';

  @override
  String get pantryCategoriesTitle => 'Supply categories';

  @override
  String pantryCategoryDeleteDescription(String name) {
    return '\"$name\" will be removed. Items in this category will become uncategorised.';
  }

  @override
  String get pantryCategoryDeleteSuccess => 'Category deleted';

  @override
  String get pantryCategoryDeleteTitle => 'Delete category?';

  @override
  String get pantryCategoryEdit => 'Edit category';

  @override
  String get pantryExpiryEmpty => 'No items expiring soon';

  @override
  String get pantryExpiryWidgetTitle => 'Expiring Soon';

  @override
  String get pantryModule => 'Pantry';

  @override
  String get pantrySnapshotTitle => 'Pantry Snapshot';

  @override
  String pantrySuppliesActiveFilters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active filters',
      one: '1 active filter',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesBatchesEmptyBody =>
      'Add a batch to track quantities, prices, lots, and manufacturers.';

  @override
  String get pantrySuppliesBatchesEmptyTitle => 'No supply batches yet';

  @override
  String get pantrySuppliesBatchesFilterAll => 'All';

  @override
  String get pantrySuppliesBatchesFilterPriced => 'With price';

  @override
  String get pantrySuppliesBatchesFilterUnpriced => 'Without price';

  @override
  String get pantrySuppliesBatchesFilterWithLot => 'With lot number';

  @override
  String get pantrySuppliesBatchesFilterWithManufacturer => 'With manufacturer';

  @override
  String get pantrySuppliesBatchesSummaryPriced => 'Priced batches';

  @override
  String get pantrySuppliesBatchesSummaryTotal => 'Total batches';

  @override
  String get pantrySuppliesBatchesSummaryWithLot => 'With lot number';

  @override
  String get pantrySuppliesBatchesSummaryWithManufacturer =>
      'With manufacturer';

  @override
  String pantrySuppliesBatchSemantics(String name, String quantity) {
    return '$name, quantity $quantity';
  }

  @override
  String get pantrySuppliesBatchUnnamed => 'Unnamed batch';

  @override
  String get pantrySuppliesCategoriesAction => 'Categories';

  @override
  String pantrySuppliesCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
      zero: 'No categories',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesCategoriesFilterAll => 'All';

  @override
  String get pantrySuppliesCategoriesFilteredEmpty =>
      'No categories match these filters';

  @override
  String get pantrySuppliesCategoriesFilteredEmptyBody =>
      'Try another search or change the description filter.';

  @override
  String get pantrySuppliesCategoriesFiltersTooltip => 'Filter categories';

  @override
  String get pantrySuppliesCategoriesFilterWithDescription =>
      'With description';

  @override
  String get pantrySuppliesCategoriesFilterWithoutDescription =>
      'Without description';

  @override
  String get pantrySuppliesCategoriesRefresh => 'Refresh categories';

  @override
  String get pantrySuppliesCategoriesSortAscending => 'Sort A to Z';

  @override
  String get pantrySuppliesCategoriesSortDescending => 'Sort Z to A';

  @override
  String get pantrySuppliesCategoriesViewTooltip => 'Change category view';

  @override
  String get pantrySuppliesCategoryCreateSuccess => 'Category added';

  @override
  String get pantrySuppliesCategoryDeleteError =>
      'Could not delete the category. Try again.';

  @override
  String get pantrySuppliesCategoryLabel => 'Category';

  @override
  String get pantrySuppliesCategoryNameRequired => 'Enter a category name.';

  @override
  String get pantrySuppliesCategoryNoDescription => 'No description';

  @override
  String get pantrySuppliesCategorySaveError =>
      'Could not save the category. Try again.';

  @override
  String get pantrySuppliesCategoryUpdateSuccess => 'Category updated';

  @override
  String get pantrySuppliesClearFilters => 'Clear search and filters';

  @override
  String get pantrySuppliesClearSearch => 'Clear supply search';

  @override
  String get pantrySuppliesConsumeCta => 'Consume';

  @override
  String get pantrySuppliesConsumeError => 'Could not consume stock';

  @override
  String get pantrySuppliesConsumeQtyLabel => 'Quantity';

  @override
  String get pantrySuppliesConsumeQtyRequired => 'Enter a valid quantity';

  @override
  String get pantrySuppliesConsumeQtyTooLarge =>
      'Quantity exceeds available stock';

  @override
  String get pantrySuppliesConsumeSuccess => 'Stock consumed';

  @override
  String get pantrySuppliesCreateBatchSection => 'Add initial stock (optional)';

  @override
  String get pantrySuppliesCreateCta => 'Add supply';

  @override
  String get pantrySuppliesCreateError =>
      'Could not save supply. Please try again.';

  @override
  String get pantrySuppliesCreateItemSectionBody =>
      'Name the item and add the details that help identify it.';

  @override
  String get pantrySuppliesCreateItemSectionTitle => 'Supply details';

  @override
  String get pantrySuppliesCreateNotesSectionBody =>
      'Add purchasing, usage, or storage details for your household.';

  @override
  String get pantrySuppliesCreateNotesSectionTitle => 'Notes';

  @override
  String get pantrySuppliesCreateStockHint =>
      'Stock is added from the item detail screen after you create it.';

  @override
  String get pantrySuppliesCreateStockSectionTitle => 'Opening stock';

  @override
  String get pantrySuppliesCreateStorageSectionBody =>
      'Choose where the item belongs and when low-stock warnings should appear.';

  @override
  String get pantrySuppliesCreateStorageSectionTitle => 'Storage and tracking';

  @override
  String get pantrySuppliesCreateSuccess => 'Supply item added';

  @override
  String get pantrySuppliesCreateTitle => 'New supply';

  @override
  String get pantrySuppliesDeleteError =>
      'Could not delete the supply item. Try again.';

  @override
  String get pantrySuppliesDeleteItemDescription =>
      'This will remove the item and all its stock history. This cannot be undone.';

  @override
  String get pantrySuppliesDeleteItemMenu => 'Delete item';

  @override
  String get pantrySuppliesDeleteItemTitle => 'Delete supply item?';

  @override
  String get pantrySuppliesDeleteSuccess => 'Supply item deleted';

  @override
  String get pantrySuppliesDescriptionLabel => 'Description';

  @override
  String get pantrySuppliesDetailAddBatch => 'Add batch';

  @override
  String get pantrySuppliesDetailBatchesSection => 'Stock batches';

  @override
  String get pantrySuppliesDetailError =>
      'Could not load this supply. Please try again.';

  @override
  String get pantrySuppliesDetailGoBack => 'Go back';

  @override
  String get pantrySuppliesDetailLastConsumed => 'Last consumed';

  @override
  String get pantrySuppliesDetailLastRestocked => 'Last restocked';

  @override
  String get pantrySuppliesDetailLoading => 'Loading supply details…';

  @override
  String get pantrySuppliesDetailNever => 'Never';

  @override
  String get pantrySuppliesDetailNoBatches => 'No stock batches recorded.';

  @override
  String get pantrySuppliesDetailNoLocation => 'No location';

  @override
  String get supplyDetailHowMuchLeft => 'How much is left';

  @override
  String get supplyDetailDetails => 'Details';

  @override
  String get supplyDetailKeptIn => 'Kept in';

  @override
  String get supplyDetailRunningLowAt => 'Running low at';

  @override
  String get supplyDetailNextExpiry => 'Next expiry';

  @override
  String get supplyDetailStockLevel => 'Stock level';

  @override
  String supplyDetailUsedUp(String name) {
    return '$name is used up';
  }

  @override
  String get pantrySuppliesDetailNoNotes => 'No notes';

  @override
  String get pantrySuppliesDetailNotFound => 'Supply not found';

  @override
  String get pantrySuppliesDetailNotFoundBody =>
      'This item may have been deleted.';

  @override
  String get pantrySuppliesDetailRefresh => 'Refreshing supply details';

  @override
  String get pantrySuppliesDetailStockActionsSection => 'Stock actions';

  @override
  String pantrySuppliesDetailStockThreshold(int threshold, String unit) {
    return 'Alert below $threshold $unit';
  }

  @override
  String pantrySuppliesDetailTotalBatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count batches',
      one: '1 batch',
      zero: 'No batches',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesEditItemMenu => 'Edit item';

  @override
  String get pantrySuppliesEditItemTitle => 'Edit supply';

  @override
  String get pantrySuppliesEditSuccess => 'Supply item updated';

  @override
  String get pantrySuppliesEmpty => 'No supplies yet';

  @override
  String get pantrySuppliesEmptyBody =>
      'Add your first supply item to start tracking stock.';

  @override
  String get pantrySuppliesError =>
      'Could not load supplies. Please try again.';

  @override
  String get pantrySuppliesExpiryLabel => 'Expiry';

  @override
  String get pantrySuppliesFilterApply => 'Apply filters';

  @override
  String get pantrySuppliesFilterApplyError =>
      'Filters could not be applied. Try again.';

  @override
  String get pantrySuppliesFilterCategory => 'Category';

  @override
  String get pantrySuppliesFilterClearError =>
      'Search was cleared, but filters could not be reset.';

  @override
  String get pantrySuppliesFilteredEmpty => 'No items match your filters';

  @override
  String get pantrySuppliesFilteredEmptyBody =>
      'Try clearing filters or adjusting your search.';

  @override
  String get pantrySuppliesFilterLocation => 'Location';

  @override
  String get pantrySuppliesFilterLowStockOnly => 'Low stock only';

  @override
  String get pantrySuppliesFilterReset => 'Reset filters';

  @override
  String get pantrySuppliesFilterSortBy => 'Sort by';

  @override
  String get pantrySuppliesFilterSortCategory => 'Category';

  @override
  String get pantrySuppliesFilterSortExpiry => 'Expiry';

  @override
  String get pantrySuppliesFilterSortLastRestocked => 'Last restocked';

  @override
  String get pantrySuppliesFilterSortName => 'Name';

  @override
  String get pantrySuppliesFilterSortPrice => 'Price';

  @override
  String get pantrySuppliesFilterSortQuantity => 'Quantity';

  @override
  String get pantrySuppliesFilterTitle => 'Filters';

  @override
  String get pantrySuppliesFilterTooltip => 'Filter supplies';

  @override
  String pantrySuppliesIconOption(int index) {
    return 'Icon option $index';
  }

  @override
  String get pantrySuppliesLoading => 'Loading supplies…';

  @override
  String get pantrySuppliesLocationLabel => 'Location';

  @override
  String get pantrySuppliesLocationsError =>
      'Could not load locations. Try again.';

  @override
  String get pantrySuppliesLocationsLoading => 'Loading locations…';

  @override
  String get pantrySuppliesLowStockChip => 'Low stock';

  @override
  String get pantrySuppliesLowStockThresholdInvalid =>
      'Threshold must be zero or higher';

  @override
  String get pantrySuppliesLowStockThresholdLabel => 'Low stock threshold';

  @override
  String get pantrySuppliesNameLabel => 'Name';

  @override
  String get pantrySuppliesNameRequired => 'Name is required';

  @override
  String get pantrySuppliesNoIcon => 'No icon selected';

  @override
  String get pantrySuppliesNoLocations => 'No locations available';

  @override
  String get pantrySuppliesNoStockToConsume =>
      'There is no stock available to consume.';

  @override
  String get pantrySuppliesNotesLabel => 'Notes';

  @override
  String get pantrySuppliesPriceLabel => 'Price';

  @override
  String get pantrySuppliesQuantityLabel => 'Quantity';

  @override
  String pantrySuppliesQuantityWithUnit(String quantity, String unit) {
    return '$quantity $unit';
  }

  @override
  String get pantrySuppliesQuickFilterAll => 'All';

  @override
  String get pantrySuppliesRefreshError =>
      'Supplies could not be refreshed. Try again.';

  @override
  String get pantrySuppliesRestockDialogTitle => 'Add stock';

  @override
  String get pantrySuppliesRestockError =>
      'Could not add stock. Please try again.';

  @override
  String get pantrySuppliesRestockSuccess => 'Stock added';

  @override
  String get pantrySuppliesSaveChanges => 'Save changes';

  @override
  String get pantrySuppliesSearchHint => 'Search supplies…';

  @override
  String get pantrySuppliesSearchLabel => 'Search supplies';

  @override
  String get pantrySuppliesSelectIcon => 'Select supply icon';

  @override
  String pantrySuppliesStatsLowStockLabel(int count) {
    return '$count low';
  }

  @override
  String pantrySuppliesStatsTotalLabel(int count) {
    return '$count items';
  }

  @override
  String get pantrySuppliesSubtitle =>
      'Find, filter, and manage household supplies.';

  @override
  String get pantrySuppliesTitle => 'Supplies';

  @override
  String get pantrySuppliesBatchAdded => 'Batch added';

  @override
  String get pantrySuppliesBatchDeleteError =>
      'Could not delete the batch. Try again.';

  @override
  String get pantrySuppliesNameTaken =>
      'A supply with this name already exists.';

  @override
  String get pantrySuppliesCategoryNameTaken =>
      'A category with this name already exists.';

  @override
  String get pantrySuppliesInitialQuantityLabel =>
      'Starting quantity (optional)';

  @override
  String get pantrySuppliesInitialQuantityHelper =>
      'Creates a first batch. Add prices, expiry dates and more batches on the item page.';

  @override
  String get pantrySuppliesEditStockHint =>
      'Stock changes on the item page: restock, consume, or edit a batch.';

  @override
  String get pantrySuppliesTotalCategoryNone => 'None';

  @override
  String get pantrySuppliesTotalStock => 'Total Stock';

  @override
  String get pantrySuppliesUnitLabel => 'Unit';

  @override
  String get pantrySuppliesViewGrid => 'Grid view';

  @override
  String get pantrySuppliesViewList => 'List view';

  @override
  String get pantrySuppliesViewTable => 'Table view';

  @override
  String pantrySuppliesVisibleCount(int count) {
    return '$count visible';
  }

  @override
  String get password => 'Password';

  @override
  String get passwordMismatchError =>
      'New password and confirmation do not match.';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get passwordUpdatedNote => 'Password changed successfully.';

  @override
  String get payActivating => 'Activating your subscription…';

  @override
  String get payChoosePlan => 'Choose Your Plan';

  @override
  String payDeepLinkSuccessToast(String tier) {
    return 'Purchase successful. Welcome to $tier!';
  }

  @override
  String get payFeatureCustomServer => 'Custom server connection';

  @override
  String get payFeatureDashboard => 'Dashboard insights';

  @override
  String get payFeatureIncludedSemantic => 'Included feature';

  @override
  String get payFeatureInventory => 'Inventory management';

  @override
  String get payFeatureModules => 'Modules';

  @override
  String get payFeatureNotIncludedSemantic => 'Not included';

  @override
  String get payFeaturePremiumModules => 'Premium modules';

  @override
  String get payFeatureRestorePurchases => 'Purchase restoration';

  @override
  String get payFeatureServerUrl => 'Custom Server';

  @override
  String get payGuardLockIconSemantic => 'Feature locked';

  @override
  String get payGuardUpgrade => 'Upgrade';

  @override
  String payGuardUpgradeSemantics(String tier, String featureName) {
    return 'Upgrade to $tier to access $featureName';
  }

  @override
  String get payPaywallError => 'Hoomi could not load subscription plans.';

  @override
  String get payPaywallLoading => 'Loading plans...';

  @override
  String get payPaywallRetry => 'Retry';

  @override
  String get payPaywallSubheading =>
      'Pick the subscription that matches how you manage your home inventory.';

  @override
  String get payPurchaseError =>
      'The purchase could not be started. Try again in a moment.';

  @override
  String get payRestoreAction => 'Restore Purchases';

  @override
  String get payRestoreError => 'Hoomi could not restore purchases right now.';

  @override
  String get payRestoreLoading => 'Restoring...';

  @override
  String get payRestoreSuccess => 'Purchases restored.';

  @override
  String get payTierCtaCurrentPlan => 'Current Plan';

  @override
  String get payTierCtaFreeGetStarted => 'Get Started';

  @override
  String get payTierCtaPremiumGet => 'Get Premium';

  @override
  String get payTierCtaSelfHostGet => 'Get Self-Host';

  @override
  String get payTierFree => 'Free';

  @override
  String get payTierPremium => 'Premium';

  @override
  String get payTierPriceFree => 'Free forever';

  @override
  String get payTierPricePremium => '\$4.99 / month';

  @override
  String get payTierPriceSelfHostOnetime => '\$149 one-time';

  @override
  String get payTierRecommended => 'Recommended';

  @override
  String get payTierSelfHost => 'Self-Host';

  @override
  String get payWizardFinishSuccessNote =>
      'Self-host server saved successfully.';

  @override
  String get payWizardStep1CtaDesktop => 'Open Checkout';

  @override
  String get payWizardStep1CtaMobile => 'Purchase Self-Host License';

  @override
  String get payWizardStep1Error =>
      'The self-host purchase could not be started.';

  @override
  String get payWizardStep1Label => 'Purchase your Self-Host license';

  @override
  String get payWizardStep2Cta => 'Continue';

  @override
  String get payWizardStep2ErrorEmpty =>
      'Enter a server URL before continuing.';

  @override
  String get payWizardStep2ErrorFormat =>
      'Enter a full address, like https://hoomi.example.com';

  @override
  String get payWizardStep2FieldHelper =>
      'Use the full address, including http:// or https://';

  @override
  String get payWizardStep2FieldLabel => 'Server URL';

  @override
  String get payWizardStep2Label => 'Enter your server URL';

  @override
  String get payWizardStep3Back => 'Go Back';

  @override
  String get payWizardStep3Checking => 'Checking server health...';

  @override
  String get payWizardStep3FailureMsg => 'Hoomi could not reach that server.';

  @override
  String get payWizardStep3Finish => 'Finish';

  @override
  String get payWizardStep3Label => 'Verify your server';

  @override
  String get payWizardStep3Retry => 'Retry';

  @override
  String get payWizardStep3SuccessMsg =>
      'Your server is reachable. You can finish setup now.';

  @override
  String get payWizardTitle => 'Self-Host Setup';

  @override
  String get peopleAndRoles => 'People & Roles';

  @override
  String get pinnedModules => 'Pinned Modules';

  @override
  String get previewAttachment => 'Preview Attachment';

  @override
  String get price => 'Price';

  @override
  String get primaryPhoto => 'Primary Photo';

  @override
  String get primaryPhotoAlreadySet => 'Already primary photo';

  @override
  String get primaryPhotoTooltip => 'Primary photo';

  @override
  String get printingActiveSpoolsSection => 'Active Spools';

  @override
  String get printingAddJob => 'Add Print Job';

  @override
  String get printingAddJobTooltip => 'Add job';

  @override
  String get printingAddMaterialFabTooltip => 'Add material';

  @override
  String get printingAddMaterialTooltip => 'Add material';

  @override
  String get printingAddSpoolTooltip => 'Add spool';

  @override
  String get printingAdjustWeight => 'Adjust Weight';

  @override
  String get printingAdjustWeightTooltip => 'Adjust weight';

  @override
  String get printingAnalytics => 'Analytics';

  @override
  String get printingAnalyticsMaterialsLabel => 'materials';

  @override
  String get printingAutoArchiveEmpty => 'Auto-archive empty spools';

  @override
  String get printingAutoArchiveExplanation =>
      'When a spool runs out, it is archived automatically. You can still unarchive manually.';

  @override
  String get printingBackupExportButton => 'Export backup';

  @override
  String get printingBackupExportFailed => 'Backup export failed. Try again.';

  @override
  String get printingBackupExporting => 'Exporting backup…';

  @override
  String get printingBackupExportSection => 'Export';

  @override
  String get printingBackupExportSuccess => 'Backup exported';

  @override
  String get printingBackupFileTooLarge => 'File too large (max 25 MB)';

  @override
  String get printingBackupImportButton => 'Import backup';

  @override
  String printingBackupImportConfirmBody(int count) {
    return 'Existing items with the same UUID will be skipped silently. $count items will be merged.';
  }

  @override
  String get printingBackupImportConfirmTitle => 'Import this backup?';

  @override
  String get printingBackupImportCta => 'Import';

  @override
  String printingBackupImportErrors(int count) {
    return '$count errors';
  }

  @override
  String get printingBackupImportFailed => 'Backup import failed. Try again.';

  @override
  String get printingBackupImporting => 'Importing backup…';

  @override
  String get printingBackupImportSection => 'Import';

  @override
  String printingBackupImportSkipped(int skipped) {
    return '$skipped skipped';
  }

  @override
  String printingBackupImportSuccess(int imported) {
    return 'Approximately $imported items merged';
  }

  @override
  String printingBackupPreviewExtraFieldDefs(int count) {
    return 'Extra fields: $count';
  }

  @override
  String printingBackupPreviewFilaments(int count) {
    return 'Filaments: $count';
  }

  @override
  String printingBackupPreviewManufacturers(int count) {
    return 'Manufacturers: $count';
  }

  @override
  String printingBackupPreviewPrintJobs(int count) {
    return 'Print jobs: $count';
  }

  @override
  String get printingBackupPreviewSettings => 'Settings included';

  @override
  String printingBackupPreviewSpools(int count) {
    return 'Spools: $count';
  }

  @override
  String get printingBackupSettingsSheetEntry => 'Backup & Restore';

  @override
  String get printingBackupTitle => 'Backup';

  @override
  String get printingBatchCreateAddRow => 'Add row';

  @override
  String get printingBatchCreateCapReached => 'Maximum 50 rows reached.';

  @override
  String get printingBatchCreateError => 'Could not create spools. Try again.';

  @override
  String get printingBatchCreateRemoveRow => 'Remove row';

  @override
  String printingBatchCreateSubmitCta(int count) {
    return 'Create $count spools';
  }

  @override
  String printingBatchCreateSuccess(int count) {
    return 'Created $count spools';
  }

  @override
  String get printingBatchCreateTitle => 'Batch create spools';

  @override
  String get printingBatchCreateTooltip => 'Batch create';

  @override
  String get printingBatchSpoolFilamentRequired => 'Select a filament';

  @override
  String get printingBatchSpoolWeightRequired => 'Enter initial weight';

  @override
  String get printingBedTempMax => 'Max Bed Temp (C)';

  @override
  String get printingBedTempMin => 'Min Bed Temp (C)';

  @override
  String get printingBottomExposureTime => 'Bottom Exposure (s)';

  @override
  String get printingBulkActionArchive => 'Archive';

  @override
  String get printingBulkActionDelete => 'Delete';

  @override
  String get printingBulkActionPastArchive => 'Archived';

  @override
  String get printingBulkActionPastDelete => 'Removed';

  @override
  String get printingBulkActionPastUnarchive => 'Unarchived';

  @override
  String printingBulkActionResult(String action, int affected, int total) {
    return '$action $affected of $total.';
  }

  @override
  String printingBulkActionResultAll(String action, int affected) {
    return '$action $affected spool(s).';
  }

  @override
  String printingBulkActionsCount(int count) {
    return 'Actions ($count)';
  }

  @override
  String get printingBulkActionUnarchive => 'Unarchive';

  @override
  String printingBulkDeleteAction(int count) {
    return 'Delete ($count)';
  }

  @override
  String get printingBulkDeleteCancel => 'Cancel';

  @override
  String printingBulkDeleteConfirm(int count) {
    return 'Delete $count spools? This cannot be undone.';
  }

  @override
  String printingBulkDeleteDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Permanently delete these $count spools? This action cannot be undone.',
      one: 'Permanently delete this spool? This action cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String printingBulkDeleteSnackbarAll(int count) {
    return 'Removed $count spools';
  }

  @override
  String printingBulkDeleteSnackbarPartial(int affected, int total) {
    return 'Removed $affected of $total';
  }

  @override
  String get printingByMaterialSection => 'By Material';

  @override
  String get printingCatalogBrowseSemantic => 'Browse catalog';

  @override
  String get printingCatalogBulkImport => 'Import selected';

  @override
  String printingCatalogBulkImportFailed(String error) {
    return 'Bulk import failed: $error';
  }

  @override
  String get printingCatalogBulkResultClose => 'Done';

  @override
  String get printingCatalogBulkResultErrors => 'Errors';

  @override
  String get printingCatalogBulkResultImported => 'Imported';

  @override
  String get printingCatalogBulkResults => 'Bulk import results';

  @override
  String get printingCatalogBulkResultSkipped => 'Skipped';

  @override
  String printingCatalogBulkResultTruncate(Object count) {
    return 'Show all ($count)';
  }

  @override
  String get printingCatalogClearSelection => 'Clear selection';

  @override
  String get printingCatalogColumns => 'Columns';

  @override
  String get printingCatalogDiameterAny => 'Any';

  @override
  String get printingCatalogDisabledBody =>
      'Browse SpoolmanDB and import candidate filaments after enabling this in Printing settings.';

  @override
  String get printingCatalogDisabledEnable => 'Open Printing settings';

  @override
  String get printingCatalogDisabledTitle => 'External catalog disabled';

  @override
  String printingCatalogEmptyFilterBody(String q) {
    return '$q returned no catalog entries.';
  }

  @override
  String get printingCatalogEmptyFilterTitle => 'No matches';

  @override
  String get printingCatalogEmptyInitialBody =>
      'The cached external catalog is empty. Pull to refresh, then check back.';

  @override
  String get printingCatalogEmptyInitialTitle => 'No catalog entries yet';

  @override
  String get printingCatalogError =>
      'Couldn\'t load catalog. Pull to refresh or retry.';

  @override
  String get printingCatalogFilterApply => 'Apply Filters';

  @override
  String get printingCatalogFilterClear => 'Clear Filters';

  @override
  String get printingCatalogFilterDiameter => 'Diameter (mm)';

  @override
  String get printingCatalogFilterManufacturer => 'Manufacturer';

  @override
  String get printingCatalogFilterMaterial => 'Material';

  @override
  String get printingCatalogFilterTitle => 'Filter Catalog';

  @override
  String get printingCatalogJsonPreview => 'Import JSON URL';

  @override
  String get printingCatalogJsonPreviewBack => 'Back to official catalog';

  @override
  String get printingCatalogJsonPreviewInvalidUrl =>
      'Enter an HTTPS URL (no credentials, no private hosts).';

  @override
  String printingCatalogJsonPreviewLoadFailed(Object message) {
    return 'Preview failed: $message';
  }

  @override
  String get printingCatalogJsonPreviewSource => 'Preview';

  @override
  String get printingCatalogJsonPreviewSubmit => 'Preview candidates';

  @override
  String get printingCatalogJsonPreviewTitle => 'Import JSON URL';

  @override
  String get printingCatalogJsonPreviewUrlLabel => 'Public JSON URL';

  @override
  String get printingCatalogLoading => 'Loading catalog…';

  @override
  String get printingCatalogNoFilters => 'No filters active';

  @override
  String get printingCatalogOptInBody =>
      'This syncs the SpoolmanDB cache for this group. Browsing and importing from the public catalog requires network access.';

  @override
  String get printingCatalogOptInCancel => 'Cancel';

  @override
  String get printingCatalogOptInEnable => 'Enable and sync';

  @override
  String printingCatalogOptInSyncFailed(Object message) {
    return 'Sync failed: $message. Setting is enabled — try syncing again later.';
  }

  @override
  String get printingCatalogOptInTitle => 'Enable external catalog?';

  @override
  String printingCatalogPageIndicator(int page, int totalPages) {
    return 'Page $page of $totalPages';
  }

  @override
  String get printingCatalogPaginationNext => 'Next page';

  @override
  String get printingCatalogPaginationPrev => 'Previous page';

  @override
  String get printingCatalogRefreshSemantic => 'Refresh catalog';

  @override
  String get printingCatalogSearchClear => 'Clear search';

  @override
  String get printingCatalogSearchHint => 'Search filaments or material';

  @override
  String get printingCatalogSelectAll => 'Select all visible';

  @override
  String printingCatalogSelectedCount(Object count) {
    return 'Selected: $count';
  }

  @override
  String get printingCatalogTitle => 'External catalog';

  @override
  String get printingCatalogViewGrid => 'Grid view';

  @override
  String get printingCatalogViewList => 'List view';

  @override
  String get printingCatalogViewTable => 'Table view';

  @override
  String get printingCompletedJobs => 'Completed';

  @override
  String get printingConsumption => 'Consumption';

  @override
  String get printingConsumptionChartSemantics =>
      'Monthly filament consumption bar chart';

  @override
  String get printingConsumptionChartTitle => 'Monthly Consumption (g)';

  @override
  String get printingConsumptionFirstUsed => 'First used';

  @override
  String get printingConsumptionLastUsed => 'Last used';

  @override
  String get printingConsumptionNotYetUsed => 'Not yet used';

  @override
  String get printingConsumptionSection => 'Consumption';

  @override
  String get printingCreateSpool => 'Add Spool';

  @override
  String get printingDashboard => 'Printing Dashboard';

  @override
  String get printingDashboardConfigError =>
      'Could not load layout. Try again.';

  @override
  String get printingDashboardConfigLoading => 'Loading layout…';

  @override
  String get printingDashboardConfigSaveError =>
      'Could not save layout. Try again.';

  @override
  String get printingDashboardConfigTitle => 'Dashboard widgets';

  @override
  String get printingDashboardOverviewDescription =>
      'Manage spool inventory, monitor material usage, and access printing tools from one place.';

  @override
  String get printingDashboardTitle => '3D Printing';

  @override
  String printingDeleteFilamentConfirm(String name) {
    return 'Delete \"$name\"? This cannot be undone.';
  }

  @override
  String get printingDeleteSpoolConfirm =>
      'Delete this spool? This cannot be undone.';

  @override
  String get printingDeleteSpoolMenu => 'Delete spool';

  @override
  String get printingDetailInitial => 'Initial';

  @override
  String get printingDetailLocation => 'Location';

  @override
  String get printingDetailOpened => 'Opened';

  @override
  String get printingDetailPrice => 'Price';

  @override
  String get printingDetailPurchased => 'Purchased';

  @override
  String get printingDetailRemaining => 'Remaining';

  @override
  String get printingEditLocation => 'Edit Location';

  @override
  String get printingEditSpoolTitle => 'Edit Spool';

  @override
  String get printingEditSpoolTooltip => 'Edit spool';

  @override
  String get printingEmptyBody =>
      'Add your first spool to start tracking filament usage.';

  @override
  String get printingEmptyCta => 'Add spool';

  @override
  String get printingEmptyHeading => 'No spools yet';

  @override
  String get printingEmptyJobs => 'No jobs yet. Tap + to add.';

  @override
  String get printingErrorState =>
      'Could not load printing data. Pull to refresh.';

  @override
  String printingEventSpoolEmptyBody(String name) {
    return '$name is empty';
  }

  @override
  String get printingEventSpoolEmptyTitle => 'Spool empty';

  @override
  String printingEventSpoolLowBody(String name, String percent) {
    return '$name: $percent% remaining';
  }

  @override
  String get printingEventSpoolLowTitle => 'Spool low';

  @override
  String get printingExposureTime => 'Exposure Time (s)';

  @override
  String get printingExternalId => 'External ID';

  @override
  String get printingExternalIdDuplicate => 'Already used in this group';

  @override
  String get printingExternalIdHint => 'Catalog reference (optional)';

  @override
  String get printingExternalIdTooLong => 'Max 255 characters';

  @override
  String get printingExtraFieldsAddAction => 'Add field';

  @override
  String printingExtraFieldsChoicesSuffix(int count) {
    return '$count choices';
  }

  @override
  String printingExtraFieldsCountLabel(int count) {
    return 'Showing $count';
  }

  @override
  String get printingExtraFieldsDeleteAction => 'Delete';

  @override
  String printingExtraFieldsDeleteConfirmBody(String name) {
    return 'Delete \'$name\'? Existing values will remain.';
  }

  @override
  String get printingExtraFieldsDeleteConfirmTitle => 'Delete field';

  @override
  String get printingExtraFieldsDeleteFailed => 'Failed to delete field.';

  @override
  String printingExtraFieldsDeleteSuccess(String name) {
    return 'Field \'$name\' deleted.';
  }

  @override
  String get printingExtraFieldsEditAction => 'Edit';

  @override
  String get printingExtraFieldsEntityFilament => 'Filaments';

  @override
  String get printingExtraFieldsEntityManufacturer => 'Manufacturers';

  @override
  String get printingExtraFieldsEntitySpool => 'Spools';

  @override
  String get printingExtraFieldsError => 'Could not load extra fields.';

  @override
  String get printingExtraFieldsLoading => 'Loading extra fields...';

  @override
  String printingExtraFieldsNoDataSubtitle(String entity) {
    return 'Add custom fields that show up on the $entity form.';
  }

  @override
  String get printingExtraFieldsNoDataTitle => 'No custom fields';

  @override
  String get printingFabTooltip => 'Add spool';

  @override
  String get printingFailedJobs => 'Failed';

  @override
  String get printingFilamentColor => 'Color';

  @override
  String get printingFilamentColorHex => 'Color Hex';

  @override
  String get printingFilamentDeletedSnackbar => 'Material deleted';

  @override
  String get printingFilamentDensity => 'Density (g/cm3)';

  @override
  String get printingFilamentDiameter => 'Diameter (mm)';

  @override
  String get printingFilamentFormCancel => 'Dismiss';

  @override
  String get printingFilamentFormColorLabel => 'Color (optional)';

  @override
  String get printingFilamentFormCtaCreate => 'Create Material';

  @override
  String get printingFilamentFormCtaEdit => 'Save Material';

  @override
  String get printingFilamentFormError => 'Could not save material. Try again.';

  @override
  String get printingFilamentFormManufacturerLabel => 'Manufacturer (optional)';

  @override
  String get printingFilamentFormMaterialLabel =>
      'Material type (e.g. PLA, ABS)';

  @override
  String get printingFilamentFormNameLabel => 'Name';

  @override
  String get printingFilamentFormNotesLabel => 'Notes (optional)';

  @override
  String get printingFilamentFormSuccessCreate => 'Material added';

  @override
  String get printingFilamentFormSuccessEdit => 'Material updated';

  @override
  String get printingFilamentFormTitleCreate => 'New Material';

  @override
  String get printingFilamentFormTitleEdit => 'Edit Material';

  @override
  String get printingFilamentFormTypeFilament => 'Filament';

  @override
  String get printingFilamentFormTypeResin => 'Resin';

  @override
  String get printingFilamentManufacturer => 'Manufacturer';

  @override
  String get printingFilamentMaterial => 'Material Type';

  @override
  String get printingFilamentName => 'Material Name';

  @override
  String get printingFilamentPickerEmpty => 'No materials found';

  @override
  String get printingFilamentPickerSearchHint => 'Search filaments…';

  @override
  String get printingFilamentPickerTitle => 'Select Filament';

  @override
  String get printingFilamentType => 'Type';

  @override
  String get printingFilamentTypeFilament => 'Filament';

  @override
  String get printingFilamentTypeResin => 'Resin';

  @override
  String get printingFinish => 'Finish';

  @override
  String get printingFinishGlossy => 'Glossy';

  @override
  String get printingFinishMatte => 'Matte';

  @override
  String get printingGlow => 'Glow';

  @override
  String get printingImportDuplicateCta => 'View existing material';

  @override
  String get printingImportDuplicateProblem =>
      'This catalog entry is already linked to a filament';

  @override
  String get printingImportDuplicateSolution =>
      'Open the existing material or choose another catalog entry.';

  @override
  String get printingImportFromCatalog => 'Import from catalog';

  @override
  String get printingImportNameConflictBody =>
      'This catalog entry has the same name as an existing filament. Open the existing filament or import this one with a different name.';

  @override
  String get printingImportNameConflictImportAsNew => 'Import as new';

  @override
  String get printingImportNameConflictOpenExisting => 'Open existing';

  @override
  String printingImportNameConflictTitle(String existingName) {
    return '$existingName already exists in this group';
  }

  @override
  String get printingImportSheetCancel => 'Discard import';

  @override
  String get printingImportSheetColorHelper =>
      'Replace the catalog color — leave empty to keep it';

  @override
  String get printingImportSheetOverrideHeader => 'Override defaults';

  @override
  String get printingImportSheetOverrideHelper =>
      'Leave fields empty to keep catalog values';

  @override
  String get printingImportSheetPreviewLabel => 'Catalog preview';

  @override
  String get printingImportSheetSubmit => 'Import filament';

  @override
  String get printingImportSheetSubmitting => 'Importing filament…';

  @override
  String printingImportSheetSubtitle(String manufacturer, String material) {
    return 'From $manufacturer · $material';
  }

  @override
  String get printingImportSheetTitle => 'Import filament';

  @override
  String get printingImportStaleCta => 'Refresh catalog';

  @override
  String get printingImportStaleProblem =>
      'This catalog entry is no longer available';

  @override
  String get printingImportStaleSolution =>
      'Refresh the catalog and pick the entry again before importing.';

  @override
  String printingImportSuccessSnackbar(String name) {
    return 'Imported $name';
  }

  @override
  String get printingInitialWeightLabel => 'Initial weight (g)';

  @override
  String get printingInventoryArchivedEmpty => 'No archived spools.';

  @override
  String printingInventoryArchivedSection(int count) {
    return 'Archived ($count)';
  }

  @override
  String printingInventoryArchiveSnackbarAll(int count) {
    return 'Archived $count spools';
  }

  @override
  String printingInventoryArchiveSnackbarPartial(int affected, int total) {
    return 'Archived $affected of $total';
  }

  @override
  String get printingInventoryChipAll => 'All';

  @override
  String get printingInventoryChipBottles => 'Bottles';

  @override
  String get printingInventoryChipLow => 'Low stock';

  @override
  String get printingInventoryChipSpools => 'Spools';

  @override
  String get printingInventoryClearFilters => 'Clear filters';

  @override
  String printingInventoryCountOf(int visible, int total) {
    return 'Showing $visible of $total';
  }

  @override
  String get printingInventoryEmptyFiltered =>
      'No spools match the current filters.';

  @override
  String get printingInventorySearchHint => 'Search spools, materials, notes…';

  @override
  String get printingInventoryStatActive => 'Active';

  @override
  String get printingInventoryStatLow => 'Low';

  @override
  String get printingInventoryStatTotal => 'Total';

  @override
  String get printingInventoryStatWeight => 'Remaining';

  @override
  String get printingInventoryTitle => 'Spools / Bottles';

  @override
  String printingInventoryUnarchiveSnackbarAll(int count) {
    return 'Unarchived $count spools';
  }

  @override
  String printingInventoryUnarchiveSnackbarPartial(int affected, int total) {
    return 'Unarchived $affected of $total';
  }

  @override
  String printingItemDragLabel(String name) {
    return 'Drag $name to another location';
  }

  @override
  String get printingItemMove => 'Move item';

  @override
  String printingItemMoveTo(String name) {
    return 'Move to $name';
  }

  @override
  String printingItemOpenDetails(String name) {
    return 'Open details for $name';
  }

  @override
  String get printingItemTypeBottle => 'Resin Bottle';

  @override
  String get printingItemTypeFilament => 'Filament Spool';

  @override
  String get printingJobDeleteConfirm =>
      'Delete this job? This cannot be undone.';

  @override
  String get printingJobDeletedSnackbar => 'Job deleted';

  @override
  String get printingJobDeleteMenu => 'Delete job';

  @override
  String get printingJobDuration => 'Duration (min)';

  @override
  String get printingJobEditMenu => 'Edit job';

  @override
  String get printingJobFormCtaCreate => 'Add job';

  @override
  String get printingJobFormCtaEdit => 'Save job';

  @override
  String get printingJobFormDismiss => 'Dismiss';

  @override
  String get printingJobFormDurationLabel => 'Duration (minutes)';

  @override
  String get printingJobFormError => 'Could not save job. Try again.';

  @override
  String get printingJobFormNameLabel => 'Job name';

  @override
  String get printingJobFormNotesLabel => 'Notes (optional)';

  @override
  String get printingJobFormStatusChangeBody =>
      'Changing status to or from completed adjusts the parent spool\'s weightUsed. The spool\'s remaining weight will update to match.';

  @override
  String get printingJobFormStatusChangeTitle => 'Change job status?';

  @override
  String get printingJobFormSuccessCreate => 'Job added';

  @override
  String get printingJobFormSuccessEdit => 'Job updated';

  @override
  String get printingJobFormTitleCreate => 'New Print Job';

  @override
  String get printingJobFormTitleEdit => 'Edit Job';

  @override
  String get printingJobFormWeightLabel => 'Weight used (g)';

  @override
  String get printingJobName => 'Job Name';

  @override
  String get printingJobPrintedAt => 'Printed At';

  @override
  String get printingJobPrinterName => 'Printer Name';

  @override
  String get printingJobs => 'Print Jobs';

  @override
  String get printingJobStatus => 'Status';

  @override
  String get printingJobStatusCancelled => 'Cancelled';

  @override
  String get printingJobStatusCompleted => 'Completed';

  @override
  String get printingJobStatusFailed => 'Failed';

  @override
  String get printingJobStatusInProgress => 'In Progress';

  @override
  String get printingJobWeight => 'Weight Used (g)';

  @override
  String get printingKanbanFilter => 'Filter';

  @override
  String get printingKanbanSearchHint => 'Search locations and items...';

  @override
  String get printingLabelPresetColumns => 'Columns';

  @override
  String get printingLabelPresetCustomDimsRequired =>
      'Both width and height are required for custom paper size.';

  @override
  String get printingLabelPresetDeleteBody =>
      'This preset will be removed for everyone in this group. This can\'t be undone.';

  @override
  String get printingLabelPresetDeleteCta => 'Delete preset';

  @override
  String get printingLabelPresetDeleteTitle => 'Delete preset?';

  @override
  String get printingLabelPresetEdit => 'Edit preset';

  @override
  String get printingLabelPresetHeightMm => 'Height (mm)';

  @override
  String get printingLabelPresetMarginBottom => 'Bottom margin (mm)';

  @override
  String get printingLabelPresetMarginLeft => 'Left margin (mm)';

  @override
  String get printingLabelPresetMarginRequired => 'Margin must be ≥ 0.';

  @override
  String get printingLabelPresetMarginRight => 'Right margin (mm)';

  @override
  String get printingLabelPresetMarginTop => 'Top margin (mm)';

  @override
  String get printingLabelPresetNameLabel => 'Name';

  @override
  String get printingLabelPresetNameRequired => 'Name is required.';

  @override
  String get printingLabelPresetPaperSize62mm => '62 mm';

  @override
  String get printingLabelPresetPaperSizeA4 => 'A4';

  @override
  String get printingLabelPresetPaperSizeCustom => 'Custom';

  @override
  String get printingLabelPresetPaperSizeLabel => 'Paper size';

  @override
  String get printingLabelPresetPaperSizeLetter => 'Letter';

  @override
  String get printingLabelPresetPerItemCopies => 'Copies per item';

  @override
  String get printingLabelPresetQrModeBoth => 'Both';

  @override
  String get printingLabelPresetQrModeLabel => 'QR display mode';

  @override
  String get printingLabelPresetQrModeNone => 'None';

  @override
  String get printingLabelPresetQrModeUrl => 'URL';

  @override
  String get printingLabelPresetQrModeWebscheme => 'Web scheme';

  @override
  String get printingLabelPresetRows => 'Rows';

  @override
  String get printingLabelPresetSaveError => 'Couldn\'t save preset.';

  @override
  String get printingLabelPresetsCreated => 'Preset created.';

  @override
  String printingLabelPresetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count presets',
      one: '1 preset',
    );
    return '$_temp0';
  }

  @override
  String get printingLabelPresetsDeleted => 'Preset deleted.';

  @override
  String get printingLabelPresetsListEmpty =>
      'No presets yet — create one to get started.';

  @override
  String get printingLabelPresetsListError => 'Couldn\'t load label presets.';

  @override
  String get printingLabelPresetsNew => 'New preset';

  @override
  String get printingLabelPresetsSettingsLink => 'Label presets';

  @override
  String get printingLabelPresetsTitle => 'Label presets';

  @override
  String get printingLabelPresetsUpdated => 'Preset updated.';

  @override
  String get printingLabelPresetTemplate => 'Template';

  @override
  String get printingLabelPresetTemplateTooLong =>
      'Template must be 50 characters or fewer.';

  @override
  String get printingLabelPresetWidthMm => 'Width (mm)';

  @override
  String get printingLoadingMaterials => 'Loading materials...';

  @override
  String get printingLoadingSpool => 'Loading spool...';

  @override
  String get printingLoadingSpools => 'Loading spools...';

  @override
  String get printingLocationColor => 'Location Color';

  @override
  String printingLocationColorOption(int index) {
    return 'Color option $index';
  }

  @override
  String printingLocationEditTooltip(String name) {
    return 'Customize $name';
  }

  @override
  String get printingLocationEmptyDescription =>
      'No materials in this location. Move an item here or refresh the page.';

  @override
  String get printingLocationFieldLabel => 'Location (optional)';

  @override
  String get printingLocationIcon => 'Location Icon';

  @override
  String printingLocationIconOption(int index) {
    return 'Icon option $index';
  }

  @override
  String printingLocationItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get printingLocationPickerClear => 'Clear location';

  @override
  String get printingLocationPickerEmpty => 'No locations yet';

  @override
  String get printingLocationPickerTitle => 'Pick a location';

  @override
  String printingLocationReorderTooltip(String name) {
    return 'Reorder $name';
  }

  @override
  String get printingLocationResetCustomization => 'Reset';

  @override
  String get printingLocationsBack => 'Back';

  @override
  String get printingLocationsClearFilters => 'Clear filters';

  @override
  String get printingLocationsClearSearch => 'Clear search';

  @override
  String get printingLocationsEmptyDescription =>
      'Locations will appear here after they are created or synchronized.';

  @override
  String get printingLocationsEmptyTitle => 'No printing locations yet';

  @override
  String printingLocationsFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filters applied',
      one: '1 filter applied',
      zero: 'No filters applied',
    );
    return '$_temp0';
  }

  @override
  String get printingLocationsNoResultsDescription =>
      'Change the search or clear the active filters to see more results.';

  @override
  String get printingLocationsNoResultsTitle =>
      'No matching locations or materials';

  @override
  String get printingLocationsPartialLoadError =>
      'Some location data may be outdated because the latest refresh failed.';

  @override
  String get printingLocationsRefresh => 'Refresh printing locations';

  @override
  String printingLocationsResultsSummary(int locationCount, int itemCount) {
    return '$locationCount locations · $itemCount items';
  }

  @override
  String get printingLocationsSearchHint =>
      'Search by location or material name';

  @override
  String get printingLocationsSearchLabel => 'Search locations and materials';

  @override
  String get printingLocationsSubtitle =>
      'Organize printing materials by location and move them when needed.';

  @override
  String get printingLocationsTitle => 'Locations';

  @override
  String get printingLowStock => 'Low stock';

  @override
  String printingLowStockAmount(String amount) {
    return '${amount}g low';
  }

  @override
  String get printingLowStockSection => 'Low Stock Alerts';

  @override
  String get printingManufacturersAddBtn => 'Add manufacturer';

  @override
  String get printingManufacturersAddTooltip => 'Add manufacturer';

  @override
  String get printingManufacturersDelete => 'Delete';

  @override
  String printingManufacturersDeleteConfirm(String name) {
    return 'Delete \"$name\"? Linked filaments must be removed first.';
  }

  @override
  String get printingManufacturersDeleteErrorGeneric =>
      'Failed to delete manufacturer. Try again.';

  @override
  String get printingManufacturersDeleteErrorLinked =>
      'Cannot delete: filaments still reference this manufacturer.';

  @override
  String printingManufacturersDeleteSuccess(String name) {
    return 'Manufacturer \"$name\" deleted.';
  }

  @override
  String get printingManufacturersDeleteTitle => 'Delete manufacturer';

  @override
  String get printingManufacturersDialogCommentLabel => 'Comment';

  @override
  String get printingManufacturersDialogCreate => 'Create';

  @override
  String get printingManufacturersDialogCreateError =>
      'Failed to create manufacturer. Try again.';

  @override
  String get printingManufacturersDialogCreateSuccess =>
      'Manufacturer created.';

  @override
  String get printingManufacturersDialogCreateTitle => 'Create Manufacturer';

  @override
  String get printingManufacturersDialogDismiss => 'Dismiss';

  @override
  String get printingManufacturersDialogEditTitle => 'Edit Manufacturer';

  @override
  String get printingManufacturersDialogNameLabel => 'Name';

  @override
  String get printingManufacturersDialogNameRequired => 'Name is required';

  @override
  String get printingManufacturersDialogSave => 'Save';

  @override
  String get printingManufacturersDialogUpdateError =>
      'Failed to update manufacturer. Try again.';

  @override
  String get printingManufacturersDialogUpdateSuccess =>
      'Manufacturer updated.';

  @override
  String get printingManufacturersDialogWeightLabel =>
      'Empty spool weight (g, optional)';

  @override
  String get printingManufacturersEdit => 'Edit';

  @override
  String printingManufacturersEmptySearchSubtitle(String query) {
    return 'No manufacturers matching \"$query\" were found.';
  }

  @override
  String get printingManufacturersEmptySearchTitle => 'No results found';

  @override
  String get printingManufacturersEmptyStateSubtitle =>
      'Add your filament/printer manufacturers here. Spools can link back to them.';

  @override
  String get printingManufacturersEmptyStateTitle => 'No manufacturers yet';

  @override
  String get printingManufacturersHeaderActions => 'Actions';

  @override
  String get printingManufacturersHeaderComment => 'Comment';

  @override
  String get printingManufacturersHeaderName => 'Name';

  @override
  String get printingManufacturersLoadError => 'Could not load manufacturers.';

  @override
  String get printingManufacturersLoading => 'Loading manufacturers...';

  @override
  String get printingManufacturersSearchHint => 'Search manufacturers...';

  @override
  String get printingManufacturersTitle => 'Manufacturers';

  @override
  String get printingManufacturersViewGrid => 'Grid view';

  @override
  String get printingManufacturersViewList => 'List view';

  @override
  String get printingManufacturersViewTable => 'Table view';

  @override
  String get printingMaterialBreakdown => 'Material Breakdown';

  @override
  String get printingMaterialDonutGramsTotal => 'g total';

  @override
  String get printingMaterialDonutSemantics =>
      'Usage by material type donut chart';

  @override
  String get printingMaterialFieldLabel => 'Material / Filament';

  @override
  String get printingMaterials => 'Materials';

  @override
  String get printingMaterialsEmptyBody =>
      'Add filaments and resins to use when creating spools.';

  @override
  String get printingMaterialsEmptyCta => 'Add material';

  @override
  String get printingMaterialsEmptyHeading => 'No materials yet';

  @override
  String printingMaterialsEmptySearchSubtitle(String query) {
    return 'No materials match your search \"$query\".';
  }

  @override
  String get printingMaterialsEmptySearchTitle => 'No materials found';

  @override
  String get printingMaterialsErrorState =>
      'Could not load materials. Try again.';

  @override
  String get printingMaterialsFilterClear => 'Clear filters';

  @override
  String get printingMaterialsFilterManufacturer => 'Manufacturer';

  @override
  String get printingMaterialsFilterMaterial => 'Material Type';

  @override
  String get printingMaterialsFilterTitle => 'Filter Materials';

  @override
  String get printingMaterialsFilterType => 'Type';

  @override
  String get printingMaterialsManufacturersTooltip => 'Manufacturers';

  @override
  String get printingMaterialsSearchHint => 'Search materials...';

  @override
  String get printingMaterialsTitle => 'Materials';

  @override
  String get printingMaterialsTooltip => 'Materials';

  @override
  String get printingMaterialsViewGrid => 'Grid view';

  @override
  String get printingMaterialsViewList => 'List view';

  @override
  String get printingMetadataSection => 'Metadata';

  @override
  String get printingMultiColorDirection => 'Multi-Color Direction';

  @override
  String get printingMultiColorDirectionCoaxial => 'Coaxial';

  @override
  String get printingMultiColorDirectionLongitudinal => 'Longitudinal';

  @override
  String get printingMultiColorDirectionTooltip => 'Requires ≥ 2 colors';

  @override
  String get printingNewSpoolTitle => 'New Spool';

  @override
  String get printingNotesFieldLabel => 'Notes (optional)';

  @override
  String get printingOpenedFieldLabel => 'Opened';

  @override
  String get printingPartialErrorMessage =>
      'Some printing data could not be updated. Previously loaded information is still shown.';

  @override
  String get printingPattern => 'Pattern';

  @override
  String get printingPatternMarble => 'Marble';

  @override
  String get printingPatternSparkle => 'Sparkle';

  @override
  String get printingPriceFieldLabel => 'Price (optional)';

  @override
  String get printingPrinterApiKeyClear => 'Clear';

  @override
  String get printingPrinterApiKeyClearConfirm => 'Clear the existing API key?';

  @override
  String get printingPrinterApiKeyKeep => 'Keep existing';

  @override
  String get printingPrinterApiKeyNotSet => 'Not set';

  @override
  String get printingPrinterApiKeySet => 'Set new key';

  @override
  String get printingPrinterApiKeySetHint =>
      'Set a new API key (X-Api-Key header)';

  @override
  String get printingPrinterApiKeyStored => 'Stored';

  @override
  String get printingPrinterCreatedSnackbar => 'Printer added';

  @override
  String printingPrinterDeleteConfirm(String name) {
    return 'Delete \"$name\"? This stops the monitoring goroutine.';
  }

  @override
  String get printingPrinterDeletedSnackbar => 'Printer deleted';

  @override
  String get printingPrinterDeleteTooltip => 'Delete';

  @override
  String get printingPrinterDetailFallbackTitle => 'Printer Detail';

  @override
  String get printingPrinterEditTooltip => 'Edit';

  @override
  String get printingPrinterErrorState => 'Could not load printers. Try again.';

  @override
  String get printingPrinterFieldActiveSpool => 'Active spool';

  @override
  String get printingPrinterFieldApiKey => 'API key';

  @override
  String get printingPrinterFieldName => 'Name';

  @override
  String get printingPrinterFieldUrl => 'Moonraker URL';

  @override
  String get printingPrinterFormCreateTitle => 'Add printer';

  @override
  String get printingPrinterFormEditTitle => 'Edit printer';

  @override
  String get printingPrinterLoading => 'Loading printer...';

  @override
  String get printingPrinterNameRequired => 'Name is required';

  @override
  String get printingPrinterNoActiveSpool => 'No active spool';

  @override
  String get printingPrinterNoSpoolsAvailable => 'No spools available';

  @override
  String get printingPrinterNotFound => 'Printer not found.';

  @override
  String get printingPrinterNotFoundAction => 'Go back';

  @override
  String get printingPrinterPickSpool => 'Choose spool';

  @override
  String get printingPrinterRestartBanner =>
      'Editing will restart the WebSocket connection.';

  @override
  String get printingPrintersAddTooltip => 'Add printer';

  @override
  String get printingPrinterSaveErrorSnackbar =>
      'Could not save printer. Try again.';

  @override
  String get printingPrinterSectionActions => 'Actions';

  @override
  String get printingPrinterSectionActiveSpool => 'Active spool';

  @override
  String get printingPrinterSectionConnection => 'Connection';

  @override
  String get printingPrinterSectionMonitoring => 'Monitoring';

  @override
  String get printingPrintersEmptyBody =>
      'Add a Klipper/Moonraker printer to start tracking jobs.';

  @override
  String get printingPrintersEmptyCta => 'Add printer';

  @override
  String get printingPrintersEmptyHeading => 'No printers yet';

  @override
  String get printingPrintersLoading => 'Loading printers...';

  @override
  String get printingPrinterStatusConnecting => 'Connecting';

  @override
  String get printingPrinterStatusDisconnected => 'Disconnected';

  @override
  String get printingPrinterStatusError => 'Error';

  @override
  String get printingPrinterStatusPaused => 'Paused';

  @override
  String get printingPrinterStatusPrinting => 'Printing';

  @override
  String get printingPrinterStatusReady => 'Ready';

  @override
  String get printingPrintersTitle => 'Printers';

  @override
  String printingPrintersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count printers',
      one: '1 printer',
    );
    return '$_temp0';
  }

  @override
  String printingPrintersPrintingCount(int count) {
    return '$count printing';
  }

  @override
  String printingPrinterLoadedSpool(String name) {
    return 'Loaded: $name';
  }

  @override
  String get printingPrinterMoreActions => 'More actions';

  @override
  String printingMaterialsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count materials',
      one: '1 material',
    );
    return '$_temp0';
  }

  @override
  String get printingMaterialsMoreActions => 'More actions';

  @override
  String printingManufacturersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count manufacturers',
      one: '1 manufacturer',
    );
    return '$_temp0';
  }

  @override
  String printingCatalogCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filaments',
      one: '1 filament',
    );
    return '$_temp0';
  }

  @override
  String get printingPrintersTooltip => 'Printers';

  @override
  String get printingPrinterTestConnectionButton => 'Test connection';

  @override
  String get printingPrinterTestFailure => 'Test failed';

  @override
  String printingPrinterTestSuccess(String version) {
    return 'Connected successfully ($version)';
  }

  @override
  String get printingPrinterTestSuccessNoVersion => 'Connected successfully';

  @override
  String get printingPrinterTestTooltip => 'Test connection';

  @override
  String get printingPrinterToggleFailedSnackbar =>
      'Could not toggle monitoring. Try again.';

  @override
  String get printingPrinterToggleMonitoring => 'Enable monitoring';

  @override
  String get printingPrinterUnassignSpool => 'Unassign spool';

  @override
  String get printingPrinterUnassignSpoolConfirm =>
      'Unassign the active spool?';

  @override
  String get printingPrinterUpdatedSnackbar => 'Printer updated';

  @override
  String get printingPrinterUrlRequired => 'URL is required';

  @override
  String get printingPrintJobsSection => 'Print Jobs';

  @override
  String get printingPrintLabel => 'Print Label';

  @override
  String get printingPrintTempMax => 'Max Print Temp (C)';

  @override
  String get printingPrintTempMin => 'Min Print Temp (C)';

  @override
  String get printingPurchasedFieldLabel => 'Purchased';

  @override
  String get printingQrMissingBaseUrl =>
      'Configure server URL in Settings to render this QR.';

  @override
  String get printingQuickActionsSection => 'Quick actions';

  @override
  String get printingRefreshTooltip => 'Refresh printing dashboard';

  @override
  String printingRemaining(Object percent) {
    return '$percent% Remaining';
  }

  @override
  String get printingRemainingWeightHint => 'Leave empty for a new, full spool';

  @override
  String get printingRemainingWeightLabel => 'Remaining weight (g)';

  @override
  String get printingSaveSpoolAction => 'Save Spool';

  @override
  String get printingScanSpoolCloseSemantic => 'Close scanner';

  @override
  String printingScanSpoolDesktopHelper(Object id) {
    return 'Paste a Hoomi spool QR payload — `WEB+HOOMI:S-$id` or a /printing/spools/$id URL';
  }

  @override
  String get printingScanSpoolDesktopTitle => 'Manual spool lookup';

  @override
  String get printingScanSpoolFabTooltip => 'Scan spool';

  @override
  String get printingScanSpoolFallbackAction => 'Look up a Hoomi spool';

  @override
  String get printingScanSpoolInstruction =>
      'Point your camera at a Hoomi spool label';

  @override
  String get printingScanSpoolInvalidCode =>
      'This code doesn\'t point to a Hoomi spool';

  @override
  String get printingScanSpoolInvalidCta => 'Scan another spool';

  @override
  String get printingScanSpoolManualHint => 'Or paste a spool link';

  @override
  String get printingScanSpoolManualSubmit => 'Look up spool';

  @override
  String get printingScanSpoolTitle => 'Scan spool QR';

  @override
  String get printingSeeAll => 'See all';

  @override
  String printingHomeSubtitle(int count, int low) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spools',
      one: '1 spool',
    );
    return '$_temp0 · $low running low';
  }

  @override
  String get printingHomeRunningLow => 'Running low';

  @override
  String printingHomePercentLeft(String percent) {
    return '$percent% left';
  }

  @override
  String printingHomeGramsLeft(String brand, String grams) {
    return '$brand · $grams g left';
  }

  @override
  String printingHomeGramsLeftNoBrand(String grams) {
    return '$grams g left';
  }

  @override
  String printingHomeLoaded(String spool) {
    return 'Loaded: $spool';
  }

  @override
  String get printingHomeScanLabel => 'Scan a spool label';

  @override
  String get printingHomePrintInProgress => 'Print in progress';

  @override
  String printingSpoolRingOf(String total) {
    return 'of $total g left';
  }

  @override
  String printingSpoolGrams(String grams) {
    return '$grams g';
  }

  @override
  String printingSpoolDiameterValue(String mm) {
    return '$mm mm';
  }

  @override
  String printingSpoolTempRange(String min, String max) {
    return '$min–$max °C';
  }

  @override
  String printingSpoolTemp(String value) {
    return '$value °C';
  }

  @override
  String printingSpoolLowBannerBody(String grams) {
    return '$grams g of filament left';
  }

  @override
  String get printingSpoolBuyMore => 'Buy more';

  @override
  String get printingSpoolPrintLabel => 'Print label';

  @override
  String get printingSpoolLoad => 'Load';

  @override
  String get printingSpoolLoadTitle => 'Load into a printer';

  @override
  String printingSpoolLoaded(String printer) {
    return 'Loaded into $printer';
  }

  @override
  String get printingSpoolLoadError =>
      'Could not load this spool. Check your connection and try again.';

  @override
  String get printingSpoolPrintSettings => 'Print settings';

  @override
  String get printingSpoolNozzle => 'Nozzle';

  @override
  String get printingSpoolBed => 'Bed';

  @override
  String get printingSpoolDiameter => 'Diameter';

  @override
  String get printingSpoolDetailsSection => 'Details';

  @override
  String get printingSpoolUsedFor => 'Used for';

  @override
  String get printingSpoolMoreActions => 'More actions';

  @override
  String get printingWeighTitle => 'Weigh the spool';

  @override
  String printingWeighBody(String grams) {
    return 'Put the spool on a kitchen scale and type what it shows. Hoomi takes off the empty spool weight ($grams g).';
  }

  @override
  String get printingWeighBodyNoTare =>
      'Put the spool on a kitchen scale and type what it shows. No empty spool weight is set, so the whole reading counts as filament.';

  @override
  String get printingWeighHint => 'e.g. 1070';

  @override
  String get printingWeighFieldLabel => 'Scale reading in grams';

  @override
  String printingWeighBelowEmpty(String grams) {
    return 'That\'s less than the empty spool ($grams g).';
  }

  @override
  String get printingWeighInvalid => 'Type the weight in grams.';

  @override
  String printingSelectionModeSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Selection mode. $count spools selected.',
      one: 'Selection mode. 1 spool selected.',
    );
    return '$_temp0';
  }

  @override
  String get printingSettingsBackupNote =>
      'Exports include all spools, filaments, manufacturers, print jobs, custom fields, and settings.';

  @override
  String get printingSettingsCatalogToggleHelper =>
      'When on, the backend may refresh the cached catalog. Browsing and importing still work when off.';

  @override
  String get printingSettingsCatalogToggleLabel =>
      'External catalog synchronization';

  @override
  String get printingSettingsDashboardHint =>
      'Drag items to reorder. Toggle visibility with the switch.';

  @override
  String get printingSettingsError => 'Could not load settings. Try again.';

  @override
  String get printingSettingsExtraFieldsLabel => 'Custom Fields';

  @override
  String get printingSettingsFieldAnalyticsWindow =>
      'Analytics window (months)';

  @override
  String get printingSettingsFieldLowStock => 'Low-stock threshold';

  @override
  String get printingSettingsFieldRetention => 'History retention (months)';

  @override
  String get printingSettingsGeneralSectionAnalytics => 'Analytics & history';

  @override
  String get printingSettingsGeneralSectionIntegrations => 'Integrations';

  @override
  String get printingSettingsGeneralSectionStock => 'Stock management';

  @override
  String get printingSettingsLoading => 'Loading settings…';

  @override
  String get printingSettingsLowStockHelper =>
      'Spools below this remaining percentage are flagged low (drives the printing.spool.low notification).';

  @override
  String get printingSettingsMonthsRange => 'Enter a value between 1 and 120';

  @override
  String get printingSettingsMonthsRequired => 'Enter a number of months';

  @override
  String get printingSettingsQuickLinks => 'Quick links';

  @override
  String get printingSettingsSave => 'Save';

  @override
  String get printingSettingsSavedSnackbar => 'Settings saved';

  @override
  String get printingSettingsSaveError => 'Could not save settings. Try again.';

  @override
  String get printingSettingsSheetDashboardEntry => 'Dashboard widgets';

  @override
  String get printingSettingsSheetSettingsEntry => 'Module settings';

  @override
  String get printingSettingsSheetTitle => 'Printing settings';

  @override
  String get printingSettingsTitle => 'Printing settings';

  @override
  String get printingSettingsTooltip => 'Settings';

  @override
  String get printingSettingsUnsavedBanner => 'You have unsaved changes';

  @override
  String get printingSettingsUnsavedDiscard => 'Discard';

  @override
  String get printingSpendByQuarter => 'Spend by Quarter';

  @override
  String get printingSpendChartSemantics => 'Quarterly spend line chart';

  @override
  String get printingSpendChartTitle => 'Quarterly Spend';

  @override
  String get printingSpendSection => 'Spend';

  @override
  String get printingSpoolAddedSnackbar => 'Spool added';

  @override
  String get printingSpoolArchived => 'Archived';

  @override
  String printingSpoolAutoArchivedSnackbar(String name) {
    return 'Spool \"$name\" auto-archived (empty)';
  }

  @override
  String get printingSpoolCardAutoArchived => 'Auto-archived';

  @override
  String get printingSpoolCardAutoArchivedTooltip =>
      'Spool was archived automatically when empty';

  @override
  String printingSpoolCardSemanticsRemaining(Object name, Object remaining) {
    return '$name, ${remaining}g remaining';
  }

  @override
  String get printingSpoolCardUserArchived => 'Archived';

  @override
  String get printingSpoolCardUserArchivedTooltip =>
      'Spool was archived manually';

  @override
  String get printingSpoolDeletedSnackbar => 'Spool deleted';

  @override
  String get printingSpoolDetail => 'Spool Details';

  @override
  String get printingSpoolDetailFallbackTitle => 'Spool Detail';

  @override
  String get printingSpoolEditMenu => 'Edit Spool';

  @override
  String get printingSpoolEditTooltip => 'Edit this spool';

  @override
  String get printingSpoolLabelLoadError => 'Could not load label';

  @override
  String get printingSpoolLabelLoading => 'Loading label…';

  @override
  String get printingSpoolLabelMenu => 'Spool label';

  @override
  String get printingSpoolLabelPrint => 'Print';

  @override
  String get printingSpoolLabelPrintError => 'Could not send to printer';

  @override
  String get printingSpoolLabelPrintSent => 'Sent to default printer';

  @override
  String get printingSpoolLabelSave => 'Save';

  @override
  String get printingSpoolLabelSaveError => 'Could not save label';

  @override
  String get printingSpoolLabelTitle => 'Spool label';

  @override
  String get printingSpoolLocation => 'Location';

  @override
  String get printingSpoolLotNumber => 'Lot Number';

  @override
  String get printingSpoolLowStock => 'Low Stock';

  @override
  String get printingNotifSpoolLowTitle => 'Spool low';

  @override
  String printingNotifSpoolLowBody(String name, String percent) {
    return '$name: $percent% remaining';
  }

  @override
  String get printingNotifSpoolEmptyTitle => 'Spool empty';

  @override
  String printingNotifSpoolEmptyBody(String name) {
    return '$name is empty';
  }

  @override
  String get printingCatalogImportErrorValidation =>
      'Catalog data is incomplete or invalid';

  @override
  String get printingCatalogImportErrorInvalid => 'Filament data is invalid';

  @override
  String get printingCatalogImportErrorFailed => 'Import failed';

  @override
  String get printingSpoolNotes => 'Notes';

  @override
  String get printingSpoolNotFound => 'Spool not found.';

  @override
  String get printingSpoolNotFoundAction => 'Go back';

  @override
  String get printingSpoolOpenedAt => 'Opened Date';

  @override
  String get printingSpoolPercentRemaining => 'Remaining';

  @override
  String get printingSpoolPrice => 'Price';

  @override
  String get printingSpoolPurchaseDate => 'Purchase Date';

  @override
  String get printingSpools => 'Spools';

  @override
  String get printingSpoolSaveErrorSnackbar =>
      'Could not save spool. Try again.';

  @override
  String get printingSpoolsWidgetEmpty => 'No active spools.';

  @override
  String get printingSpoolsWidgetError =>
      'Failed to load active spools. Tap to try again.';

  @override
  String get printingSpoolsWidgetHeader => '3D Printing';

  @override
  String get printingSpoolsWidgetViewAll => 'View all';

  @override
  String get printingSpoolUnknownFilament => 'Unknown filament';

  @override
  String get printingSpoolUpdatedSnackbar => 'Spool updated';

  @override
  String get printingSpoolVolume => 'Volume (ml)';

  @override
  String get printingSpoolWeight => 'Total Weight (g)';

  @override
  String get printingSpoolWeightRemaining => 'Weight Remaining (g)';

  @override
  String get printingSpoolWeightUsed => 'Weight Used (g)';

  @override
  String get printingStatsActive => 'Active';

  @override
  String get printingStatsSuccessRate => 'Success Rate';

  @override
  String get printingStatsTotalSpend => 'Total Spend';

  @override
  String get printingStatsTotalSpools => 'Total Spools';

  @override
  String get printingStatsWeightUsed => 'Weight Used';

  @override
  String get printingSuccessRate => 'Success Rate';

  @override
  String get printingTotalJobs => 'Total Jobs';

  @override
  String get printingTotalSpend => 'Total Spend';

  @override
  String get printingTranslucent => 'Translucent';

  @override
  String get printingTriStateNotSet => 'Not specified';

  @override
  String get printingUnknownMaterial => 'Unknown Material';

  @override
  String get printingValidationNoMaterial => 'Select a filament';

  @override
  String get printingValidationNoWeight => 'Enter initial weight';

  @override
  String get printingValidationWeightExceeds =>
      'Must not exceed initial weight';

  @override
  String get printingViewKanban => 'Kanban View';

  @override
  String get printingViewList => 'List View';

  @override
  String get printingViscosity => 'Viscosity';

  @override
  String get printingWavelength => 'Wavelength (nm)';

  @override
  String printingWeightAdjustCapacityHint(
    String max,
    String total,
    String used,
  ) {
    return 'Remaining capacity: $max g (of $total g total, $used g used)';
  }

  @override
  String get printingWeightAdjustDismiss => 'Dismiss';

  @override
  String get printingWeightAdjustError => 'Could not update weight. Try again.';

  @override
  String get printingWeightAdjustErrorBelowTare =>
      'Gross weight must exceed empty spool weight';

  @override
  String get printingWeightAdjustErrorChooseOne =>
      'Choose one of: weight or length';

  @override
  String get printingWeightAdjustErrorConflict =>
      'Spool was modified by another operation. Retry?';

  @override
  String get printingWeightAdjustErrorConflictFinal =>
      'Could not apply change. Close the sheet and try again.';

  @override
  String get printingWeightAdjustErrorGeneric =>
      'Invalid value. Check the input and try again.';

  @override
  String get printingWeightAdjustErrorNegative => 'Value must be non-negative';

  @override
  String get printingWeightAdjustFieldGrossWeight => 'Gross weight (g)';

  @override
  String get printingWeightAdjustFieldLabel => 'New weight (g)';

  @override
  String get printingWeightAdjustFieldLengthUsed => 'Length used (mm)';

  @override
  String get printingWeightAdjustFieldWeightUsed => 'Weight used (g)';

  @override
  String printingWeightAdjustHelperDensity(String density, String diameter) {
    return 'Filament density: $density g/cm³, diameter: $diameter mm';
  }

  @override
  String printingWeightAdjustHelperTare(String tare) {
    return 'Empty spool tare: $tare g';
  }

  @override
  String get printingWeightAdjustModeByLength => 'By length';

  @override
  String get printingWeightAdjustModeByWeight => 'By weight (used)';

  @override
  String get printingWeightAdjustModeFromScale => 'From scale';

  @override
  String get printingWeightAdjustNotesLabel => 'Notes (optional)';

  @override
  String printingWeightAdjustOverCapSnackbar(String max) {
    return 'Maximum remaining weight is $max g';
  }

  @override
  String get printingWeightAdjustRetry => 'Retry';

  @override
  String get printingWeightAdjustSave => 'Save weight';

  @override
  String get printingWeightAdjustSubmitRecord => 'Record measurement';

  @override
  String printingWeightAdjustSubmitUse(String mode) {
    return 'Use $mode';
  }

  @override
  String get printingWeightAdjustSuccess => 'Weight updated';

  @override
  String get printingWeightAdjustTitle => 'Adjust Weight';

  @override
  String printingWeightAdjustValidationCap(
    String max,
    String used,
    String total,
  ) {
    return 'Max $max g (used $used of $total)';
  }

  @override
  String get printingWeightAdjustValidationPositive =>
      'Enter a positive number';

  @override
  String get printingWeightAdjustValidationRequired => 'Enter a weight';

  @override
  String printingWeightGaugeSemantics(String remaining, String initial) {
    return 'Weight gauge: ${remaining}g of ${initial}g remaining';
  }

  @override
  String get printingWeightHistoryEmpty =>
      'No weight changes yet for this spool.';

  @override
  String get printingWeightHistoryError => 'Could not load history. Try again.';

  @override
  String get printingWeightHistoryLoading => 'Loading history…';

  @override
  String get printingWeightHistoryLoadMore => 'Load more';

  @override
  String printingWeightHistoryResultingWeight(String g) {
    return '$g g';
  }

  @override
  String get printingWeightHistorySourceAutoTrack => 'Auto-tracked';

  @override
  String get printingWeightHistorySourceManual => 'Manual';

  @override
  String get printingWeightHistorySourcePrintJob => 'Print job';

  @override
  String get printingWeightHistoryTitle => 'Weight history';

  @override
  String get printingWeightHistoryTooltip => 'Weight history';

  @override
  String get printingWeightRemaining => 'Weight remaining';

  @override
  String get printingWidgetConsumptionTitle => 'Monthly consumption';

  @override
  String get printingWidgetCostByMaterialTitle => 'Cost per gram by material';

  @override
  String get printingWidgetSpendTitle => 'Quarterly spend';

  @override
  String get printingWidgetStatCardsTitle => 'Summary stats';

  @override
  String get printingWidgetTimeByMaterialTitle => 'Print time by material';

  @override
  String get printingWidgetTimeByPrinterNoCompleted =>
      'No completed prints yet';

  @override
  String get printingWidgetTimeByPrinterNoPrinters =>
      'No printers registered yet';

  @override
  String get printingWidgetTimeByPrinterTitle => 'Print time by printer';

  @override
  String get printingWidgetUsageByTypeTitle => 'Spools by material';

  @override
  String get printLabelTooltip => 'Print label';

  @override
  String get printQrTooltip => 'Print QR label';

  @override
  String get privacyPolicyLabel => 'Privacy Policy';

  @override
  String get profile => 'Profile';

  @override
  String get profileError =>
      'Hoomi could not load your profile. Check the connection and try again.';

  @override
  String get profileLoading => 'Loading profile...';

  @override
  String get profilePlaceholderBody =>
      'Profile details and account controls will appear here after the profile phase.';

  @override
  String get profilePlaceholderTitle => 'Profile Coming Next';

  @override
  String get profileRetry => 'Reload Profile';

  @override
  String get profileSavedNote => 'Profile updated successfully.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get purchaseDateLabel => 'Purchase Date';

  @override
  String get purchaseSection => 'Purchase';

  @override
  String qrCodeSemantic(String itemName) {
    return 'QR code for $itemName';
  }

  @override
  String get qrLabelSaveError =>
      'Could not save label. Check storage permissions.';

  @override
  String get qrLabelSaveSuccess => 'QR label saved to gallery';

  @override
  String get qrLabelSaveToGallery => 'Save to Gallery';

  @override
  String get qrLabelShare => 'Share';

  @override
  String get qrLabelShareError => 'Could not share label.';

  @override
  String get qrLabelTitle => 'QR Label';

  @override
  String get qrPrintError => 'Could not open print dialog. Try again.';

  @override
  String get quantity => 'Quantity';

  @override
  String get quantityPatchError =>
      'Could not update quantity. Changes reverted.';

  @override
  String get quickActionsTitle => 'Quick actions';

  @override
  String get quickCreateItem => 'New Item';

  @override
  String get quickCreateLocation => 'New Location';

  @override
  String get quickCreateMeterReading => 'New Meter Reading';

  @override
  String get quickCreatePantryFood => 'New Pantry Food';

  @override
  String get quickCreatePantrySupplies => 'New Pantry Supplies';

  @override
  String get quickCreateRecipe => 'New Recipe';

  @override
  String get quickCreateShoppingList => 'New Shopping List';

  @override
  String get quickCreateSpool => 'New Spool';

  @override
  String get quickCreateSubscription => 'New Subscription';

  @override
  String get quickCreateTag => 'New Tag';

  @override
  String get quickCreateTitle => 'Create New';

  @override
  String get quickCreateTransaction => 'New Transaction';

  @override
  String get quickCreateWardrobeItem => 'New Wardrobe Item';

  @override
  String get recipeAddToListAction => 'Add to List';

  @override
  String get recipeAddToListAll => 'All';

  @override
  String get recipeAddToListFailure =>
      'Could not add the ingredients. Review the values and try again.';

  @override
  String get recipeAddToListIngredientsLabel => 'Ingredients';

  @override
  String get recipeAddToListMissing => 'Missing';

  @override
  String get recipeAddToListModeLabel => 'What to add';

  @override
  String get recipeAddToListNoActiveLists =>
      'No active shopping lists. Create one before adding ingredients.';

  @override
  String get recipeAddToListQuantityInvalid =>
      'Enter zero or a positive number.';

  @override
  String get recipeAddToListQuantityLabel => 'Quantity';

  @override
  String get recipeAddToListSelected => 'Selected';

  @override
  String get recipeAddToListServingsInvalid =>
      'Enter a whole number greater than zero.';

  @override
  String get recipeAddToListServingsLabel => 'Servings';

  @override
  String get recipeAddToListShoppingListLabel => 'Shopping list';

  @override
  String recipeAddToListSummary(int created, int skipped) {
    return 'Added $created, skipped $skipped';
  }

  @override
  String get recipeAddToListTitle => 'Add ingredients to a shopping list';

  @override
  String get recipeAddToShoppingList => 'Add to Shopping List';

  @override
  String recipeCardSemantics(
    String name,
    String readiness,
    String coverage,
    String missing,
  ) {
    return '$name. $readiness. $coverage. $missing.';
  }

  @override
  String recipeCardSemanticsWithoutReadiness(String name) {
    return '$name.';
  }

  @override
  String recipeCoverageLabel(int percent) {
    return '$percent% in pantry';
  }

  @override
  String get recipeCreateCancel => 'Cancel';

  @override
  String get recipeCreateCategoryLoadFailed =>
      'Could not load categories. Your current selection will be preserved.';

  @override
  String get recipeCreateCategoryLoading => 'Loading categories…';

  @override
  String get recipeCreateCategoryNone => 'No category';

  @override
  String get recipeCreateCategoryUnavailable => 'Current category';

  @override
  String get recipeCreateDeleteIngredientAction => 'Delete ingredient';

  @override
  String get recipeCreateDeleteIngredientBody =>
      'This ingredient will be removed from the recipe. This cannot be undone.';

  @override
  String get recipeCreateDeleteIngredientTitle => 'Delete ingredient?';

  @override
  String get recipeCreateDeleteIngredientTooltip => 'Delete ingredient';

  @override
  String get recipeCreateDeleteStepAction => 'Delete step';

  @override
  String get recipeCreateDeleteStepBody =>
      'This step will be removed from the recipe. This cannot be undone.';

  @override
  String get recipeCreateDeleteStepTitle => 'Delete step?';

  @override
  String get recipeCreateDeleteStepTooltip => 'Delete step';

  @override
  String get recipeCreateEditIngredientTooltip => 'Edit ingredient';

  @override
  String get recipeCreateEditStepTooltip => 'Edit step';

  @override
  String get recipeCreateEditSubtitle =>
      'Update the recipe details and manage its ingredients, steps, and photos.';

  @override
  String get recipeCreateEditSuccess => 'Recipe updated.';

  @override
  String get recipeCreateFieldCalories => 'Calories (kcal)';

  @override
  String get recipeCreateFieldCaloriesHint => 'e.g. 450';

  @override
  String get recipeCreateFieldCarbs => 'Carbs (g)';

  @override
  String get recipeCreateFieldCategory => 'Category';

  @override
  String get recipeCreateFieldCook => 'Cook time (min)';

  @override
  String get recipeCreateFieldCuisine => 'Cuisine';

  @override
  String get recipeCreateFieldCuisineHint => 'e.g. Italian';

  @override
  String get recipeCreateFieldDescription => 'Description';

  @override
  String get recipeCreateFieldFat => 'Fat (g)';

  @override
  String get recipeCreateFieldFiber => 'Fiber (g)';

  @override
  String get recipeCreateFieldInstructions => 'Instructions';

  @override
  String get recipeCreateFieldInstructionsHint =>
      'Step-by-step cooking instructions...';

  @override
  String get recipeCreateFieldName => 'Name';

  @override
  String get recipeCreateFieldNoCategory => 'No category';

  @override
  String get recipeCreateFieldNotes => 'Notes & Tips';

  @override
  String get recipeCreateFieldNotesHint =>
      'Add notes, substitution tips, or variations…';

  @override
  String get recipeCreateFieldNutrition => 'Nutrition (per serving)';

  @override
  String get recipeCreateFieldPrep => 'Prep time (min)';

  @override
  String get recipeCreateFieldProtein => 'Protein (g)';

  @override
  String get recipeCreateFieldServings => 'Servings';

  @override
  String get recipeCreateFieldSodium => 'Sodium (mg)';

  @override
  String get recipeCreateFieldSugar => 'Sugar (g)';

  @override
  String get recipeCreateImportFailed => 'Import failed. Try again.';

  @override
  String get recipeCreateImporting => 'Importing…';

  @override
  String get recipeCreateImportJsonAction => 'Import';

  @override
  String get recipeCreateImportJsonHint => 'Paste recipe JSON here…';

  @override
  String get recipeCreateImportPreview => 'Preview';

  @override
  String get recipeCreateImportRecipe => 'Import Recipe';

  @override
  String get recipeCreateImportUrl => 'Recipe URL';

  @override
  String get recipeCreateImportUrlHint => 'Paste a recipe URL…';

  @override
  String get recipeCreateImportUrlInvalid => 'Enter a valid HTTP or HTTPS URL.';

  @override
  String get recipeCreateIngredientName => 'Name';

  @override
  String get recipeCreateIngredientQty => 'Qty';

  @override
  String get recipeCreateIngredientUnit => 'Unit';

  @override
  String get recipeCreateInstructionsRequired => 'Instructions are required';

  @override
  String get recipeCreateJsonEmpty => 'Paste recipe JSON before importing.';

  @override
  String get recipeCreateJsonInvalid =>
      'The JSON is invalid or does not match the recipe import format.';

  @override
  String get recipeCreateJsonLabel => 'Recipe JSON';

  @override
  String get recipeCreateJsonSectionBody =>
      'Paste a recipe import object that matches the existing backend contract.';

  @override
  String get recipeCreateJsonSectionTitle => 'Import structured recipe data';

  @override
  String get recipeCreateKeep => 'Keep';

  @override
  String get recipeCreateMoreActions => 'More actions';

  @override
  String get recipeCreatePickIngredient => 'Add ingredient';

  @override
  String get recipeCreatePreviewing => 'Fetching preview…';

  @override
  String get recipeCreatePreviewPartialBody =>
      'We could only pull the title and image automatically. Fill in the ingredients and steps below.';

  @override
  String get recipeCreatePreviewPartialWarning =>
      'Partial extraction — review carefully';

  @override
  String get recipeCreateRemoveIngredient => 'Remove ingredient';

  @override
  String get recipeCreateReorderStepTooltip => 'Drag to reorder step';

  @override
  String get recipeCreateRequired => 'Required';

  @override
  String get recipeCreateRequiredFieldSemantics => 'Required field';

  @override
  String get recipeCreateSave => 'Save Recipe';

  @override
  String get recipeCreateSaveFailed => 'Could not save changes. Try again.';

  @override
  String get recipeCreateSaving => 'Saving…';

  @override
  String get recipeCreateScrapeFailed =>
      'Could not fetch recipe from that URL. Check the URL and try again.';

  @override
  String get recipeCreateSectionBasics => 'Recipe details';

  @override
  String get recipeCreateSectionBasicsBody =>
      'Add the name, description, and cooking instructions.';

  @override
  String get recipeCreateSectionClassification => 'Classification';

  @override
  String get recipeCreateSectionClassificationBody =>
      'Organize the recipe by category and cuisine.';

  @override
  String get recipeCreateSectionDetails => 'Recipe details';

  @override
  String get recipeCreateSectionNotesBody =>
      'Add substitutions, variations, or other useful notes.';

  @override
  String get recipeCreateSectionNutritionBody =>
      'Optional nutrition values per serving.';

  @override
  String get recipeCreateSectionTiming => 'Servings and timing';

  @override
  String get recipeCreateSectionTimingBody =>
      'Set the number of servings and the preparation and cooking times.';

  @override
  String get recipeCreateStepsEmpty => 'No steps yet.';

  @override
  String get recipeCreateSubtitle =>
      'Add the essentials first. You can refine ingredients, steps, and photos as you go.';

  @override
  String get recipeCreateTabImportJson => 'Import JSON';

  @override
  String get recipeCreateTabImportUrl => 'Import URL';

  @override
  String get recipeCreateTabManual => 'Manual';

  @override
  String get recipeCreateTagAdd => 'Add tag…';

  @override
  String get recipeCreateTagAddAction => 'Add tag';

  @override
  String get recipeCreateTagChip => 'Tags';

  @override
  String get recipeCreateTitle => 'New Recipe';

  @override
  String get recipeCreateUpdatedSuccess => 'Recipe updated.';

  @override
  String get recipeCreateUrlInvalid => 'Enter a valid HTTP or HTTPS URL.';

  @override
  String get recipeCreateUrlSectionBody =>
      'Paste a public recipe link, review the extracted details, then import it.';

  @override
  String get recipeCreateUrlSectionTitle => 'Import from a recipe page';

  @override
  String get recipeCreateValidationNonNegative =>
      'Enter zero or a positive number.';

  @override
  String get recipeCreateValidationNonNegativeNumber =>
      'Enter a number of 0 or more.';

  @override
  String get recipeCreateValidationNonNegativeWholeNumber =>
      'Enter a whole number of 0 or more.';

  @override
  String get recipeCreateValidationNumber => 'Enter a valid number.';

  @override
  String get recipeCreateValidationPositive =>
      'Enter a number greater than zero.';

  @override
  String get recipeCreateValidationPositiveWholeNumber =>
      'Enter a whole number greater than 0.';

  @override
  String get recipeCreateValidationWholeNumber => 'Enter a whole number.';

  @override
  String get recipeFormDiscardTitle => 'Discard changes?';

  @override
  String get recipeFormDiscardBody =>
      'You have unsaved changes. If you leave now, they will be lost.';

  @override
  String get recipeFormKeepEditing => 'Keep editing';

  @override
  String get recipeFormDiscard => 'Discard';

  @override
  String get recipeFormSaveChanges => 'Save changes';

  @override
  String recipeFormTooLong(int max) {
    return 'Use $max characters or fewer.';
  }

  @override
  String get recipeFormNameHint => 'e.g. Grandma\'s lasagna';

  @override
  String get recipeFormInstructionsHelp =>
      'Optional. You can also add step-by-step instructions after saving.';

  @override
  String get recipeFormQuantityHint => 'e.g. 1.5 or 1/2';

  @override
  String get recipeFormIngredientNameHint => 'e.g. Flour';

  @override
  String get recipeFormManageInstantSave =>
      'Changes to ingredients, steps and photos are saved right away.';

  @override
  String get recipeFormReorderFailed =>
      'Could not reorder the steps. Try again.';

  @override
  String get recipeFormDeleteFailed => 'Could not delete. Try again.';

  @override
  String get recipeFormFixErrors => 'Check the highlighted fields.';

  @override
  String get recipeScrapeNameLabel => 'Recipe name';

  @override
  String recipeScrapeServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings',
      one: '1 serving',
    );
    return '$_temp0';
  }

  @override
  String recipeScrapePrepTime(int minutes) {
    return 'Prep $minutes min';
  }

  @override
  String recipeScrapeCookTime(int minutes) {
    return 'Cook $minutes min';
  }

  @override
  String recipeScrapeRemoveTag(String tag) {
    return 'Remove tag $tag';
  }

  @override
  String get recipeScrapePaste => 'Paste';

  @override
  String get recipeDetailActions => 'Recipe actions';

  @override
  String get recipeDetailAdd => 'Add';

  @override
  String get recipeDetailAddToPlan => 'Add to plan';

  @override
  String get recipeDetailAddToPlanDialogDesc =>
      'Schedule this recipe for a specific date and meal.';

  @override
  String get recipeDetailAddToPlanDialogTitle => 'Add to Meal Plan';

  @override
  String get recipeDetailAddToPlanError => 'Failed to add to meal plan';

  @override
  String get recipeDetailAddToPlanSuccess => 'Added to meal plan';

  @override
  String get recipeDetailCancel => 'Cancel';

  @override
  String get recipeDetailCarbs => 'Carbs (g)';

  @override
  String get recipeDetailCook => 'Cook';

  @override
  String get recipeDetailCoverPlaceholder => 'No cover photo';

  @override
  String get recipeDetailDelete => 'Delete';

  @override
  String get recipeDetailDeletedSuccess => 'Recipe deleted';

  @override
  String get recipeDetailDeleteFailed =>
      'Could not delete the recipe. Try again.';

  @override
  String recipeDetailDeleteIngredientBody(String name) {
    return '“$name” will be removed from this recipe.';
  }

  @override
  String get recipeDetailDeleteIngredientConfirm => 'Delete ingredient';

  @override
  String recipeDetailDeleteIngredientTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String recipeDetailDeleteIngredientTooltip(String name) {
    return 'Delete $name';
  }

  @override
  String get recipeDetailDeleteRecipe => 'Delete Recipe';

  @override
  String get recipeDetailDeleteRecipeBody =>
      'This will permanently delete the recipe and all its data. This cannot be undone.';

  @override
  String get recipeDetailDeleteRecipeConfirm => 'Delete Recipe';

  @override
  String get recipeDetailDeleteRecipeKeep => 'Keep';

  @override
  String recipeDetailDeleteStepBody(int number) {
    return 'Step $number will be removed from this recipe.';
  }

  @override
  String get recipeDetailDeleteStepConfirm => 'Delete step';

  @override
  String recipeDetailDeleteStepTitle(int number) {
    return 'Delete step $number?';
  }

  @override
  String recipeDetailDeleteStepTooltip(int number) {
    return 'Delete step $number';
  }

  @override
  String recipeDetailDragStep(int number) {
    return 'Reorder step $number';
  }

  @override
  String get recipeDetailEdit => 'Edit';

  @override
  String recipeDetailEditIngredientTooltip(String name) {
    return 'Edit $name';
  }

  @override
  String get recipeDetailEditNotes => 'Edit notes';

  @override
  String recipeDetailEditStepTooltip(int number) {
    return 'Edit step $number';
  }

  @override
  String get recipeDetailError => 'Could not load recipe.';

  @override
  String get recipeDetailFat => 'Fat (g)';

  @override
  String get recipeDetailFavoriteAdd => 'Add to favorites';

  @override
  String get recipeDetailFavoriteRemove => 'Remove from favorites';

  @override
  String get recipeDetailFiber => 'Fiber (g)';

  @override
  String get recipeDetailIngredientAvailable => 'Available';

  @override
  String get recipeDetailIngredientLinkFood => 'Linked to food';

  @override
  String get recipeDetailIngredientLinkSupplies => 'Linked to supplies';

  @override
  String get recipeDetailIngredientMissing => 'Missing';

  @override
  String get recipeDetailIngredientOptional => 'Optional';

  @override
  String get recipeDetailIngredientPartial => 'Partly available';

  @override
  String get recipeDetailIngredients => 'Ingredients';

  @override
  String get recipeDetailIngredientsEmpty => 'No ingredients yet.';

  @override
  String get recipeDetailInstructions => 'Instructions';

  @override
  String get recipeDetailKeep => 'Keep';

  @override
  String get recipeDetailLoading => 'Loading recipe…';

  @override
  String get recipeDetailMealPlanDate => 'Date';

  @override
  String get recipeDetailMealPlanMeal => 'Meal';

  @override
  String get recipeDetailMealPlanNotes => 'Notes (optional)';

  @override
  String get recipeDetailMealPlanNotesHint => 'e.g. use leftover chicken';

  @override
  String get recipeDetailNotes => 'Notes & Tips';

  @override
  String get recipeDetailNotesEmpty => 'No notes added yet.';

  @override
  String get recipeDetailNotesSaveFailed =>
      'Could not save notes. Your changes are still here.';

  @override
  String get recipeDetailNotesSaveSuccess => 'Notes saved';

  @override
  String get recipeDetailNutritionFacts => 'Nutrition Facts';

  @override
  String get recipeDetailOpenCoverPhoto => 'Open cover photo';

  @override
  String recipeDetailOpenRelatedRecipe(String name) {
    return 'Open related recipe $name';
  }

  @override
  String recipeDetailOpenStepPhoto(int number) {
    return 'Open photo for step $number';
  }

  @override
  String get recipeDetailPrep => 'Prep';

  @override
  String get recipeDetailProtein => 'Protein (g)';

  @override
  String get recipeDetailRefreshError =>
      'Some recipe data could not be refreshed. Previously loaded information is still shown.';

  @override
  String get recipeDetailRelatedEmpty => 'No related recipes yet.';

  @override
  String get recipeDetailRelatedRecipes => 'Related Recipes';

  @override
  String get recipeDetailRetry => 'Retry';

  @override
  String get recipeDetailSave => 'Save';

  @override
  String get recipeDetailSaveNotes => 'Save notes';

  @override
  String get recipeDetailServings => 'Servings';

  @override
  String get recipeDetailSodium => 'Sodium (mg)';

  @override
  String get recipeDetailSourceImported => 'Imported';

  @override
  String get recipeDetailSourceManual => 'Manual';

  @override
  String get recipeDetailSourceUrl => 'From URL';

  @override
  String get recipeDetailStatCalories => 'kcal';

  @override
  String get recipeDetailStatCuisine => 'Cuisine';

  @override
  String get recipeDetailStatTotalTime => 'Total Time';

  @override
  String recipeDetailStepNumber(int number) {
    return 'Step $number';
  }

  @override
  String get recipeDetailSteps => 'Steps';

  @override
  String get recipeDetailStepsEmpty => 'No steps yet.';

  @override
  String get recipeDetailSugar => 'Sugar (g)';

  @override
  String get recipeDetailTags => 'Tags';

  @override
  String get recipeDetailIngredientUnitMismatch => 'Unit mismatch';

  @override
  String get recipeDetailIngredientUnlinked => 'Not linked to pantry';

  @override
  String recipeDetailIngredientsInStock(int available, int total) {
    return '$available of $total in stock';
  }

  @override
  String recipeDetailItemActions(String name) {
    return 'Actions for $name';
  }

  @override
  String get recipeDetailServingsDecrease => 'Fewer servings';

  @override
  String get recipeDetailServingsIncrease => 'More servings';

  @override
  String recipeDetailServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings',
      one: '1 serving',
    );
    return '$_temp0';
  }

  @override
  String recipeDetailServingsReset(int count) {
    return 'Reset to $count';
  }

  @override
  String get recipeDetailCookStart => 'Start cooking';

  @override
  String get recipeDetailCookStop => 'Finish cooking';

  @override
  String get recipeDetailCookModeBanner =>
      'Cooking mode: the screen stays on. Tap ingredients and steps to tick them off.';

  @override
  String get recipeDetailCookToggleStepHint =>
      'Marks the step as done or not done';

  @override
  String recipeDetailStepsProgress(int done, int total) {
    return '$done of $total steps done';
  }

  @override
  String recipeDetailTimerStart(int minutes) {
    return 'Start $minutes-minute timer';
  }

  @override
  String get recipeDetailTimerCancel => 'Cancel timer';

  @override
  String recipeDetailTimerDone(int number) {
    return 'Timer for step $number is done';
  }

  @override
  String get recipeDetailShare => 'Share recipe';

  @override
  String recipeDetailOpenSource(String source) {
    return 'Open source: $source';
  }

  @override
  String get recipeDetailNotFoundTitle => 'Recipe not found';

  @override
  String get recipeDetailNotFoundBody =>
      'It may have been deleted or belongs to another collection.';

  @override
  String get recipeDetailBackToRecipes => 'Back to recipes';

  @override
  String get recipeDetailAddToListOpenList => 'Open list';

  @override
  String get recipeDetailAddToListLoadingLists => 'Loading shopping lists…';

  @override
  String get recipeDetailAddToListListsError =>
      'Couldn\'t load your shopping lists.';

  @override
  String recipeDetailAddToListSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients selected',
      one: '1 ingredient selected',
      zero: 'No ingredients selected',
    );
    return '$_temp0';
  }

  @override
  String get recipeDetailAddToListRoundingHint =>
      'Quantities are rounded up to whole units on the shopping list.';

  @override
  String get recipeDetailAddToListUnsupportedUnit =>
      'This unit can\'t be used on shopping lists';

  @override
  String get recipeEditSubtitle =>
      'Update the recipe details and manage its ingredients, steps, and gallery.';

  @override
  String get recipeEditTitle => 'Edit Recipe';

  @override
  String get recipeFavoriteAction => 'Favourite';

  @override
  String get recipeGalleryAdd => 'Add photo';

  @override
  String get recipeGalleryCancel => 'Cancel';

  @override
  String get recipeGalleryCaptionHint => 'Photo caption (optional)';

  @override
  String get recipeGalleryCaptionSaveFailed =>
      'Could not save the photo caption. Try again.';

  @override
  String get recipeGalleryConfirmDeleteBody =>
      'This photo will be removed from the recipe gallery.';

  @override
  String get recipeGalleryConfirmDeleteTitle => 'Delete photo?';

  @override
  String get recipeGalleryCover => 'Cover';

  @override
  String get recipeGalleryDelete => 'Delete photo';

  @override
  String get recipeGalleryDeleteFailed =>
      'Could not delete the photo. Try again.';

  @override
  String get recipeGalleryEditCaption => 'Edit caption';

  @override
  String get recipeGalleryMoveEarlier => 'Move earlier';

  @override
  String get recipeGalleryMoveLater => 'Move later';

  @override
  String get recipeGalleryMoveNext => 'Move photo forward';

  @override
  String get recipeGalleryMovePrevious => 'Move photo backward';

  @override
  String get recipeGalleryPhotoActions => 'Photo actions';

  @override
  String recipeGalleryPhotoLabel(int number) {
    return 'Recipe photo $number';
  }

  @override
  String recipeGalleryPhotoSemantics(int index) {
    return 'Recipe photo $index';
  }

  @override
  String get recipeGalleryReorderHint =>
      'Use each photo menu to reorder or edit it.';

  @override
  String get recipeGalleryReplaceFailed =>
      'Could not replace the photo. Try again.';

  @override
  String get recipeGalleryReplaceImage => 'Replace image';

  @override
  String get recipeGalleryReplaceSuccess => 'Photo replaced';

  @override
  String get recipeGallerySave => 'Save';

  @override
  String get recipeGallerySetCover => 'Set as cover';

  @override
  String get recipeGallerySetCoverFailed => 'Could not set the cover photo.';

  @override
  String get recipeGalleryTitle => 'Gallery';

  @override
  String get recipeGalleryUploadFailed =>
      'Could not upload the photo. Try again.';

  @override
  String get recipeGalleryUploadSuccess => 'Photo uploaded';

  @override
  String get recipeIngredientAdd => 'Add';

  @override
  String get recipeIngredientAddTitle => 'Add ingredient';

  @override
  String get recipeIngredientAvailabilityAvailable => 'Available';

  @override
  String get recipeIngredientAvailabilityMissing => 'Missing';

  @override
  String get recipeIngredientAvailabilityPartial => 'Partially available';

  @override
  String get recipeIngredientChangeLink => 'Change';

  @override
  String get recipeIngredientEditCancel => 'Cancel';

  @override
  String get recipeIngredientEditChange => 'Change';

  @override
  String get recipeIngredientEditClearSearch => 'Clear search';

  @override
  String get recipeIngredientEditFood => 'Food';

  @override
  String get recipeIngredientEditLinkFoodTitle => 'Link food item';

  @override
  String get recipeIngredientEditLinkSuppliesTitle => 'Link supply item';

  @override
  String get recipeIngredientEditLinkTitle => 'Link to pantry';

  @override
  String get recipeIngredientEditName => 'Name';

  @override
  String get recipeIngredientEditNoItemSelected => 'No item selected';

  @override
  String get recipeIngredientEditNoMatches => 'No matching items found.';

  @override
  String get recipeIngredientEditNone => 'None';

  @override
  String get recipeIngredientEditOptional => 'Optional';

  @override
  String get recipeIngredientEditPick => 'Pick';

  @override
  String get recipeIngredientEditQuantity => 'Quantity';

  @override
  String get recipeIngredientEditQuantityInvalid =>
      'Enter a quantity greater than 0.';

  @override
  String get recipeIngredientEditSaveAndAddAnother => 'Save & add another';

  @override
  String get recipeIngredientEditSaveFailed =>
      'Could not save the ingredient. Try again.';

  @override
  String get recipeIngredientEditSearchFailed =>
      'Could not search pantry items.';

  @override
  String get recipeIngredientEditSearchFoodHint => 'Search food items…';

  @override
  String get recipeIngredientEditSearchPrompt =>
      'Enter a name to search pantry items.';

  @override
  String get recipeIngredientEditSearchSuppliesHint => 'Search supplies…';

  @override
  String get recipeIngredientEditSupplies => 'Supplies';

  @override
  String get recipeIngredientEditTitle => 'Edit ingredient';

  @override
  String get recipeIngredientEditTitleAdd => 'Add ingredient';

  @override
  String get recipeIngredientEditTitleEdit => 'Edit ingredient';

  @override
  String get recipeIngredientEditUnit => 'Unit';

  @override
  String get recipeIngredientEditUnlink => 'Unlink';

  @override
  String get recipeIngredientEditUnlinkedHelp =>
      'Not linked. Recipe readiness will indicate that linking is needed.';

  @override
  String get recipeIngredientLinkFoodTitle => 'Link a food item';

  @override
  String get recipeIngredientLinkNoMatches => 'No matching items found.';

  @override
  String get recipeIngredientLinkSearchFailed =>
      'Could not search pantry items. Try again.';

  @override
  String get recipeIngredientLinkSearching => 'Searching items';

  @override
  String get recipeIngredientLinkSearchPrompt => 'Search by item name.';

  @override
  String get recipeIngredientLinkSuppliesTitle => 'Link a supply item';

  @override
  String get recipeIngredientLinkTitle => 'Link to pantry';

  @override
  String get recipeIngredientNameLabel => 'Name';

  @override
  String get recipeIngredientNameRequired => 'Enter an ingredient name.';

  @override
  String get recipeIngredientNoLinkedItem => 'No item selected';

  @override
  String get recipeIngredientPickLink => 'Choose';

  @override
  String get recipeIngredientQuantityInvalid =>
      'Enter zero or a positive number.';

  @override
  String get recipeIngredientQuantityLabel => 'Quantity';

  @override
  String get recipeIngredientSave => 'Save';

  @override
  String get recipeIngredientSaveFailed =>
      'Could not save the ingredient. Try again.';

  @override
  String get recipeIngredientSearchFoodHint => 'Search food items…';

  @override
  String get recipeIngredientSearchSuppliesHint => 'Search supplies…';

  @override
  String recipeIngredientsShort(int n) {
    return '$n items';
  }

  @override
  String get recipeIngredientsTitle => 'Ingredients';

  @override
  String get recipeIngredientUnitLabel => 'Unit';

  @override
  String get recipeIngredientUnlinkedHelp =>
      'This ingredient is not linked to pantry inventory, so readiness may require manual review.';

  @override
  String get recipeLinksAdd => 'Add link';

  @override
  String get recipeLinksClearSearch => 'Clear search';

  @override
  String get recipeLinksEmpty => 'No recipes found';

  @override
  String get recipeLinksLinkError => 'Could not link this recipe. Try again.';

  @override
  String get recipeLinksPickerSearchHint => 'Search recipes…';

  @override
  String get recipeLinksPickerTitle => 'Link to another recipe';

  @override
  String get recipeLinksSearchError => 'Could not search recipes. Try again.';

  @override
  String get recipeLinksSearching => 'Searching recipes';

  @override
  String get recipeLinksSearchPrompt => 'Search by recipe name to add a link.';

  @override
  String get recipeLinksUnlink => 'Unlink';

  @override
  String get recipeListClearSearch => 'Clear search';

  @override
  String get recipeListEmpty => 'No recipes yet';

  @override
  String get recipeListEmptyBody => 'Add your first recipe to get started.';

  @override
  String get recipeListEmptyCta => 'Add recipe';

  @override
  String get recipeListFilterApply => 'Apply';

  @override
  String get recipeListFilterApplyFailed =>
      'Could not apply the filters. Try again.';

  @override
  String get recipeListFilterApplying => 'Applying…';

  @override
  String get recipeListFilterCategoriesFailed => 'Could not load categories.';

  @override
  String get recipeListFilterCategoriesLoading => 'Loading categories…';

  @override
  String get recipeListFilterCategory => 'Category';

  @override
  String get recipeListFilterCategoryAll => 'All categories';

  @override
  String get recipeListFilterClose => 'Close filters';

  @override
  String get recipeListFilteredEmpty => 'No matches';

  @override
  String get recipeListFilteredEmptyBody =>
      'Try changing your search or filters.';

  @override
  String get recipeListFilteredEmptyCta => 'Clear search and filters';

  @override
  String get recipeListFilterFavorites => 'Favorites only';

  @override
  String get recipeListFilterReadiness => 'Readiness';

  @override
  String get recipeListFilterReadinessAll => 'All readiness';

  @override
  String get recipeListFilterReset => 'Reset';

  @override
  String get recipeListFilterSort => 'Sort';

  @override
  String get recipeListFilterSortRecent => 'Most Recent';

  @override
  String get recipeListFilterSortStocked => 'Best Stocked';

  @override
  String get recipeListFilterTagsEmpty => 'No tags available.';

  @override
  String get recipeListFilterTagsFailed => 'Could not load tags.';

  @override
  String get recipeListFilterTagsLoading => 'Loading tags…';

  @override
  String get recipeListFilterTitle => 'Filter recipes';

  @override
  String get recipeListFilterTooltip => 'Filter';

  @override
  String get recipeListLoadFailed =>
      'Could not load recipes. Check your connection and try again.';

  @override
  String get recipeListLoading => 'Loading recipes…';

  @override
  String get recipeListMealPlanTooltip => 'Open meal plan';

  @override
  String get recipeListQueryFailed =>
      'The search or filters could not be updated.';

  @override
  String get recipeListRefreshFailed =>
      'Recipes could not be refreshed. The previous results are still shown.';

  @override
  String get recipeListRefreshing => 'Refreshing recipes…';

  @override
  String recipeListResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes',
      one: '1 recipe',
      zero: 'No recipes',
    );
    return '$_temp0';
  }

  @override
  String get recipeListSearchHint => 'Search recipes…';

  @override
  String get recipeListSubtitle =>
      'Find a recipe, plan ahead, and start cooking.';

  @override
  String get recipeListTagsTooltip => 'Manage recipe tags';

  @override
  String get recipeListTitle => 'Recipes';

  @override
  String get recipeListViewGrid => 'Grid view';

  @override
  String get recipeListViewList => 'List view';

  @override
  String get recipeListFilterAll => 'All';

  @override
  String get recipeListMissingFew => 'Missing a few things';

  @override
  String recipeListMissingCount(int count) {
    return 'Missing $count';
  }

  @override
  String get recipeListAddToList => 'Add to list';

  @override
  String get recipeListFoodPhoto => 'Food photo';

  @override
  String get recipeDetailTickOff => 'Tick off while cooking';

  @override
  String recipeDetailMissingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You\'re missing $count things',
      one: 'You\'re missing 1 thing',
    );
    return '$_temp0';
  }

  @override
  String get recipeDetailHaveEverything => 'You have everything';

  @override
  String get recipeDetailHaveEverythingSub =>
      'All ingredients are in your pantry';

  @override
  String get recipeDetailInPantry => 'In your pantry';

  @override
  String get recipeDetailNotAtHome => 'Not at home';

  @override
  String get recipeDetailCookingFor => 'Cooking for';

  @override
  String recipeDetailPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get cookStop => 'Stop';

  @override
  String get cookNextStep => 'Next step';

  @override
  String get cookFinished => 'Finished';

  @override
  String get cookEnjoyMeal => 'Enjoy your meal';

  @override
  String cookStartTimer(int minutes) {
    return 'Start a $minutes min timer';
  }

  @override
  String cookProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String recipeMinutesShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n min',
      one: '1 min',
      zero: '0 min',
    );
    return '$_temp0';
  }

  @override
  String recipeMissingLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missing',
      one: '1 missing',
      zero: 'None missing',
    );
    return '$_temp0';
  }

  @override
  String get recipePhotosTitle => 'Photos';

  @override
  String recipeReadinessBadgeText(int availableCount, int requiredCount) {
    return 'Readiness: $availableCount of $requiredCount ingredients available';
  }

  @override
  String get recipeReadinessMissing => 'Ingredients missing';

  @override
  String get recipeReadinessNeedsLinking => 'Needs linking';

  @override
  String get recipeReadinessPartial => 'Partially ready';

  @override
  String get recipeReadinessReady => 'Ready to cook';

  @override
  String get recipesCategoriesTitle => 'Recipe Categories';

  @override
  String get recipeScrapePartialWarning => 'Partial scrape — review carefully';

  @override
  String get recipeScrapeSaveButton => 'Save Recipe';

  @override
  String recipeServingsShort(int n) {
    return '$n serv';
  }

  @override
  String get recipesModule => 'Recipes';

  @override
  String get recipesNew => 'New Recipe';

  @override
  String get recipeSourceImport => 'Imported';

  @override
  String get recipeSourceManual => 'Manual';

  @override
  String get recipeSourceUrl => 'From URL';

  @override
  String get recipesTagsTitle => 'Recipe Tags';

  @override
  String get recipeStepAdd => 'Add';

  @override
  String get recipeStepAddSubStep => 'Add sub-step';

  @override
  String get recipeStepAddTitle => 'Add step';

  @override
  String get recipeStepDurationInvalid =>
      'Enter zero or a positive whole number.';

  @override
  String get recipeStepDurationLabel => 'Duration (minutes)';

  @override
  String get recipeStepEditCancel => 'Cancel';

  @override
  String get recipeStepEditDuration => 'Duration (minutes)';

  @override
  String get recipeStepEditInstructions => 'Instructions or sub-steps';

  @override
  String get recipeStepEditNoPhoto => 'No step photo attached.';

  @override
  String get recipeStepEditPhotoAttached => 'Step photo attached.';

  @override
  String get recipeStepEditPhotoUploaded => 'Step photo uploaded.';

  @override
  String get recipeStepEditPhotoUploadFailed =>
      'Could not upload the step photo.';

  @override
  String get recipeStepEditProvideInstructions =>
      'Provide instructions or sub-steps';

  @override
  String get recipeStepEditRemoveSubStep => 'Remove sub-step';

  @override
  String get recipeStepEditSaveAndAddAnother => 'Save & add another';

  @override
  String get recipeStepEditSaveFailed => 'Could not save the step. Try again.';

  @override
  String get recipeStepEditSubSteps => 'Sub-steps';

  @override
  String get recipeStepEditSubStepsEmpty => 'No sub-steps added.';

  @override
  String get recipeStepEditTitle => 'Edit step';

  @override
  String get recipeStepEditTitleAdd => 'Add step';

  @override
  String get recipeStepEditTitleEdit => 'Edit step';

  @override
  String get recipeStepEditTitleOptional => 'Title (optional)';

  @override
  String get recipeStepInstructionsHelp =>
      'Optional when at least one sub-step is provided.';

  @override
  String get recipeStepInstructionsLabel => 'Instructions';

  @override
  String get recipeStepPhotoAttached => 'A photo is attached to this step.';

  @override
  String get recipeStepPhotoUploadFailed =>
      'Could not upload the step photo. Try again.';

  @override
  String get recipeStepPhotoUploadSuccess => 'Step photo uploaded';

  @override
  String recipeStepRemoveSubStep(int number) {
    return 'Remove sub-step $number';
  }

  @override
  String get recipeStepSave => 'Save';

  @override
  String get recipeStepSaveFailed => 'Could not save the step. Try again.';

  @override
  String recipeStepsShort(int n) {
    return '$n steps';
  }

  @override
  String get recipeStepsTitle => 'Steps';

  @override
  String get recipeStepSubStepHint => 'Sub-step text';

  @override
  String recipeStepSubStepNumber(int number) {
    return 'Sub-step $number';
  }

  @override
  String get recipeStepSubStepsTitle => 'Sub-steps';

  @override
  String get recipeStepTitleLabel => 'Title (optional)';

  @override
  String get recipeStepUploadPhoto => 'Upload photo';

  @override
  String get recipesTitle => 'Recipes';

  @override
  String get recipeTagsAdd => 'Add tag';

  @override
  String recipeTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tags',
      one: '1 tag',
      zero: 'No tags',
    );
    return '$_temp0';
  }

  @override
  String get recipeTagsCreateAction => 'Create';

  @override
  String recipeTagsCreated(String name) {
    return '“$name” created.';
  }

  @override
  String get recipeTagsCreateError => 'Could not create the tag. Try again.';

  @override
  String get recipeTagsDelete => 'Delete';

  @override
  String recipeTagsDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This removes the tag from $count recipes. The recipes will not be deleted.',
      one:
          'This removes the tag from 1 recipe. The recipe will not be deleted.',
      zero:
          'This tag is not used by any recipes. Deleting it cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String get recipeTagsDeleteConfirm => 'Delete tag';

  @override
  String recipeTagsDeleted(String name) {
    return '“$name” deleted.';
  }

  @override
  String get recipeTagsDeleteError => 'Could not delete the tag. Try again.';

  @override
  String get recipeTagsDeleteKeep => 'Keep tag';

  @override
  String recipeTagsDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get recipeTagsDescription =>
      'Create and manage tags to organize recipes and find them faster.';

  @override
  String get recipeTagsEditHelper =>
      'Changing the name updates this tag wherever it is used.';

  @override
  String get recipeTagsEditTitle => 'Rename tag';

  @override
  String get recipeTagsEmptyBody =>
      'Add a tag to start organizing your recipes.';

  @override
  String get recipeTagsEmptyTitle => 'No recipe tags';

  @override
  String get recipeTagsListHeading => 'Your tags';

  @override
  String get recipeTagsLoadError => 'Could not load recipe tags. Try again.';

  @override
  String get recipeTagsLoading => 'Loading recipe tags…';

  @override
  String recipeTagsMoreActions(String name) {
    return 'More actions for $name';
  }

  @override
  String get recipeTagsNameHint => 'For example, Weeknight';

  @override
  String get recipeTagsNameLabel => 'Tag name';

  @override
  String get recipeTagsNameRequired => 'Enter a tag name.';

  @override
  String get recipeTagsNewHelper =>
      'Use a short, clear name that will make sense in recipe filters.';

  @override
  String get recipeTagsNewTitle => 'New tag';

  @override
  String recipeTagsRecipeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Used by $count recipes',
      one: 'Used by 1 recipe',
      zero: 'Not used by any recipes',
    );
    return '$_temp0';
  }

  @override
  String get recipeTagsRename => 'Rename';

  @override
  String recipeTagsRenamed(String name) {
    return 'Renamed to “$name”.';
  }

  @override
  String get recipeTagsRenameError => 'Could not rename the tag. Try again.';

  @override
  String get recipeTagsSaveAction => 'Save';

  @override
  String recipeTagsUpdatingSemantics(String name) {
    return 'Updating $name';
  }

  @override
  String get recoveryCodeLabel => 'Recovery Code';

  @override
  String get registerBackendError =>
      'Hoomi could not create the account. Review the highlighted fields and try again.';

  @override
  String get registerBody => 'Set up access to your home inventory server.';

  @override
  String get registerConfirmPasswordRequired => 'Please confirm your password';

  @override
  String get registerEmailInvalid => 'Enter a valid email address';

  @override
  String get registerEmailRequired => 'Email is required';

  @override
  String get registerHeading => 'Create your Hoomi account';

  @override
  String get registerLoading => 'Creating account...';

  @override
  String get registerNameRequired => 'Name is required';

  @override
  String get registerPasswordMismatch => 'Passwords do not match';

  @override
  String get registerPasswordRequired => 'Password is required';

  @override
  String get registerSuccess => 'Account created. Sign in to continue.';

  @override
  String get registerTermsLabel => 'I agree to the Terms of Service';

  @override
  String get registerTermsPrefix => 'I agree to the ';

  @override
  String get registerTermsRequired =>
      'You must accept the Terms of Service to continue';

  @override
  String get replaceLabelBrandingHint =>
      'Replace the existing label to update its branding.';

  @override
  String get reportGenerateRequiresConnection =>
      'Can\'t generate a new report while offline. Reconnect and try again.';

  @override
  String get reportsBomDescription =>
      'Download a CSV of all your items with asset IDs, locations, quantities, prices, serial and model numbers.';

  @override
  String get reportsBomDownload => 'Download CSV';

  @override
  String get reportsBomDownloading => 'Downloading…';

  @override
  String get reportsBomTitle => 'Bill of Materials';

  @override
  String get reportsInsuranceAddFilter => 'Add';

  @override
  String get reportsInsuranceDescription =>
      'Create a PDF of your items and their insured value for your insurer. A location also includes its sub-locations. Leave the filters empty to include everything.';

  @override
  String get reportsInsuranceGenerate => 'Generate Report';

  @override
  String get reportsInsuranceGenerating => 'Generating…';

  @override
  String get reportsInsuranceInsuredOnlyLabel => 'Insured items only';

  @override
  String get reportsInsuranceLocationsLabel => 'Locations';

  @override
  String get reportsInsuranceRetry => 'Try again';

  @override
  String get reportsInsuranceTagsLabel => 'Tags';

  @override
  String get reportsInsuranceTitle => 'Insurance Report';

  @override
  String get reportsLabelColumnsLabel => 'Columns';

  @override
  String get reportsLabelDescription =>
      'Create a print-ready PDF of QR code labels for a range of asset IDs.';

  @override
  String get reportsLabelFromId => 'From ID';

  @override
  String get reportsLabelGenerate => 'Generate Labels';

  @override
  String get reportsLabelGenerating => 'Generating…';

  @override
  String get reportsLabelTitle => 'Label Sheet';

  @override
  String get reportsLabelToId => 'To ID';

  @override
  String reportsLabelValidationMaxRange(int max) {
    return 'Up to $max labels at a time';
  }

  @override
  String get reportsLabelValidationRange => 'Must be ≥ From ID';

  @override
  String get reportsLabelValidationRequired => 'Required';

  @override
  String get reportsModule => 'Reports';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get requiredConfirmPasswordError => 'Confirm your new password.';

  @override
  String get requiredCurrentPasswordError => 'Enter your current password.';

  @override
  String get requiredDisplayNameError => 'Enter a display name before saving.';

  @override
  String get requiredEmailError => 'Enter an email address.';

  @override
  String get requiredNewPasswordError => 'Enter a new password.';

  @override
  String get requiresConnectionBody =>
      'This area needs an internet connection to load fresh data from the server.';

  @override
  String get requiresConnectionRetry => 'Retry';

  @override
  String get requiresConnectionTitle => 'Connection required';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get retry => 'Retry';

  @override
  String get returnToDashboard => 'Return to Dashboard';

  @override
  String get roleCreate => 'Create';

  @override
  String get roleCreateTitle => 'Create Role';

  @override
  String get roleDescription => 'Description';

  @override
  String get roleEditTitle => 'Edit Role';

  @override
  String get roleName => 'Role name';

  @override
  String get rolePermissions => 'Permissions';

  @override
  String get roleSave => 'Save';

  @override
  String get roleNameRequired => 'Enter a role name.';

  @override
  String get rolesEmpty => 'No custom roles yet.';

  @override
  String get rolesEmptyHint =>
      'Create a custom role to choose exactly what members can do.';

  @override
  String get rolesLoadError => 'Roles could not be loaded. Pull down to retry.';

  @override
  String get rolesManagePermissionHint =>
      'Only administrators can manage roles.';

  @override
  String get rolesReadOnlyHint =>
      'System roles are read-only. Create a custom role to choose exactly what members can do.';

  @override
  String get rolesTile => 'Roles';

  @override
  String get rolesTitle => 'Roles';

  @override
  String get routeOpenError => 'Hoomi could not open that route right now.';

  @override
  String get safeAsyncBoundaryErrorSubtitle => 'Pull down to retry.';

  @override
  String get safeAsyncBoundaryErrorTitle => 'Couldn\'t load this section';

  @override
  String get save => 'Save';

  @override
  String get saveAsTemplateError =>
      'Hoomi could not save this template. Try again.';

  @override
  String get saveAsTemplateMenuLabel => 'Save as Template';

  @override
  String get saveAsTemplateRetry => 'Retry';

  @override
  String get saveAsTemplateSuccess => 'Template saved.';

  @override
  String get saveItemChanges => 'Save Item Changes';

  @override
  String get saveItemToUploadMedia => 'Save the item to upload queued media.';

  @override
  String get saveProfileChanges => 'Save Changes';

  @override
  String get scan => 'Scan';

  @override
  String get scanAddItemButton => 'Add Item';

  @override
  String get scanBarcode => 'Scan barcode';

  @override
  String get scanInstruction => 'Point camera at a QR code or barcode';

  @override
  String get scannerManualEntryHint => 'Enter a barcode or QR value';

  @override
  String get scannerManualEntrySubmit => 'Look up';

  @override
  String get scannerPlaceholderBody =>
      'Barcode and QR scanning will appear here after the scanner phase.';

  @override
  String get scannerPlaceholderTitle => 'Scanner Coming Next';

  @override
  String get scanNotFoundBody =>
      'Hoomi could not match this code to an existing item.';

  @override
  String get scanNotFoundScannedCodeLabel => 'Scanned code';

  @override
  String get scanNotFoundTitle => 'Item Not Found';

  @override
  String get scanTitle => 'Scan';

  @override
  String get scanUnknownCode => 'Unknown code - not a Hoomi item';

  @override
  String get search => 'Search';

  @override
  String get securityActiveSessions => 'Active Sessions';

  @override
  String get securityAuthenticatorApp => 'Authenticator App';

  @override
  String get securityStatusOn => 'On';

  @override
  String get securityStatusOff => 'Off';

  @override
  String get securityDangerZone => 'Danger Zone';

  @override
  String securityDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String get securityDeleteAccount => 'Delete Account';

  @override
  String get securityDeleteAccountBody =>
      'Permanently delete your account and all associated data. This action cannot be undone.';

  @override
  String get securityDeleteAccountConfirm => 'Delete Account';

  @override
  String get securityDeleteAccountConfirmHint => 'your@email.com';

  @override
  String get securityDeleteAccountConfirmLabel =>
      'Type your email address to confirm:';

  @override
  String get securityDeleteAccountTitle => 'Delete Account?';

  @override
  String get securityFailedToLoadEvents => 'Failed to load events';

  @override
  String get securityFailedToLoadSessions => 'Failed to load sessions';

  @override
  String securityHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String get securityLinkedAccountsAdd => 'Add Account';

  @override
  String get securityLinkedAccountsNone => 'No linked accounts';

  @override
  String get securityLinkedAccountsSection => 'Linked Accounts';

  @override
  String get securityLinkedAccountsUnlink => 'Unlink';

  @override
  String get securityLinkedAccountsUnlinkBody =>
      'Are you sure you want to unlink this account?';

  @override
  String get securityLinkedAccountsUnlinkTitle => 'Unlink Account';

  @override
  String get securityLoadError => 'Failed to load security settings.';

  @override
  String get securityLoadRetry => 'Retry';

  @override
  String get securityManagePasskeys => 'Manage passkeys';

  @override
  String get securityManagePasskeysComingSoon =>
      'Individual passkey management requires listing credentials — full support coming in a future release.';

  @override
  String securityMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String get securityNoActiveSessions => 'No active sessions found.';

  @override
  String get securityNoPasskeys => 'No passkeys registered.';

  @override
  String get securityNoRecentEvents => 'No recent security events.';

  @override
  String securityPasskeysRegistered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passkeys registered.',
      one: '1 passkey registered.',
      zero: 'No passkeys registered.',
    );
    return '$_temp0';
  }

  @override
  String get securityPasskeyTitle => 'Passkey / WebAuthn';

  @override
  String get securityRecentEvents => 'Recent Security Events';

  @override
  String get securityRegisterPasskey => 'Register passkey';

  @override
  String get securityRegisterPasskeyComingSoon =>
      'Passkey registration requires device biometrics — full support coming in a future release.';

  @override
  String get securityRemoveAuthenticator => 'Remove Authenticator';

  @override
  String get securityRevoke => 'Revoke';

  @override
  String securitySessionExpires(String date) {
    return 'Expires $date';
  }

  @override
  String get securityThisDevice => 'This device';

  @override
  String get securityTitle => 'Security';

  @override
  String get securityTotpCopyAll => 'Copy All';

  @override
  String get securityTotpCopyCode => 'Copy code';

  @override
  String get securityTotpDisable => 'Disable 2FA';

  @override
  String get securityTotpDisabledBody =>
      'Two-factor authentication is not enabled. Add an extra layer of security to your account.';

  @override
  String get securityTotpEnable => 'Enter Code';

  @override
  String get securityTotpEnabled => 'Two-factor authentication is enabled';

  @override
  String get securityTotpEnterCode =>
      'Enter the 6-digit code from your authenticator app to verify setup.';

  @override
  String securityTotpRecoveryCodesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recovery codes left',
      one: '1 recovery code left',
      zero: 'No recovery codes left',
    );
    return '$_temp0';
  }

  @override
  String get securityTotpRecoveryCodesTitle => 'Recovery Codes';

  @override
  String get securityTotpRegenerate => 'Regenerate Recovery Codes';

  @override
  String get securityTotpScan =>
      'Scan this QR code with your authenticator app, or enter the secret key manually.';

  @override
  String get securityTotpSection => 'Two-Factor Authentication';

  @override
  String get securityTotpSetup => 'Enable 2FA';

  @override
  String get securityUnknownDevice => 'Unknown device';

  @override
  String get securityWebAuthnComingSoon => 'WebAuthn registration coming soon';

  @override
  String securityWebAuthnCount(Object count) {
    return '$count registered keys';
  }

  @override
  String get securityWebAuthnSection => 'Security Keys (WebAuthn)';

  @override
  String get semanticsAddSpoolMaterial => 'Add spool material';

  @override
  String get semanticsBarChart => 'Bar chart';

  @override
  String get semanticsDonutChart => 'Donut chart';

  @override
  String get semanticsLineChart => 'Line chart';

  @override
  String get semanticsOpenActiveShoppingList => 'Open active shopping list';

  @override
  String get semanticsOpenCalendarEvent => 'Open calendar event';

  @override
  String get semanticsOpenMaintenanceEntry => 'Open maintenance entry';

  @override
  String get semanticsOpenRecentItem => 'Open recent item';

  @override
  String get semanticsOpenShoppingItem => 'Open shopping item';

  @override
  String get semanticsOpenShoppingTemplate => 'Open shopping template';

  @override
  String get semanticsOpenStatCard => 'Open stat card';

  @override
  String get semanticsOpenSubscription => 'Open subscription';

  @override
  String get semanticsPauseSubscription => 'Pause subscription';

  @override
  String get semanticsSelectTag => 'Select tag';

  @override
  String get semanticsSwitchCollection => 'Switch collection';

  @override
  String get serverNotReachable => 'Server Not Reachable';

  @override
  String get serverUrl => 'Server URL';

  @override
  String get serverUrlHelper =>
      'Use your Hoomi cloud or self-hosted server URL.';

  @override
  String get serverUrlInvalidFormat =>
      'URL must start with http:// or https://';

  @override
  String get serverUrlSaved => 'Server URL saved.';

  @override
  String get serverUrlStubCaption =>
      'Requires self-hosted plan. Upgrade to configure a custom server.';

  @override
  String get sessionLoading => 'Checking your Hoomi session...';

  @override
  String get setPrimaryPhotoTooltip => 'Set as primary photo';

  @override
  String get settings => 'Settings';

  @override
  String get settingsActionError =>
      'The action could not be completed. Try again.';

  @override
  String get settingsMenuModules => 'Modules';

  @override
  String get settingsMenuNotificationChannels => 'Notification Channels';

  @override
  String get settingsMenuNotificationLog => 'Notification Log';

  @override
  String get settingsModulesRetry => 'Retry';

  @override
  String get settingsModulesSaveFailed => 'Couldn\'t save. Pull to retry.';

  @override
  String get settingsModulesSaveSuccess => 'Saved';

  @override
  String get settingsModulesSubtitle =>
      'Turn modules on or off. Core modules are always on.';

  @override
  String get settingsModulesTitle => 'Modules';

  @override
  String get modulesYourAppsTitle => 'Your apps';

  @override
  String get modulesYourAppsSubtitle =>
      'Turn on only what you need. You can change this any time.';

  @override
  String modulesTurnedOn(String name) {
    return '$name turned on';
  }

  @override
  String modulesTurnedOff(String name) {
    return '$name turned off';
  }

  @override
  String get settingsPlaceholderBody =>
      'App settings and account preferences will appear here after the settings phase.';

  @override
  String get settingsPlaceholderTitle => 'Settings Coming Next';

  @override
  String get settingsSectionAccessControl => 'Access Control';

  @override
  String get settingsSectionAccount => 'Account';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionCollection => 'Collection';

  @override
  String get settingsSectionData => 'Data';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsSectionServer => 'Server';

  @override
  String settingsStorageUsed(String used) {
    return 'Storage used: $used MB';
  }

  @override
  String settingsStorageUsage(String used, String limit) {
    return 'Storage: $used MB / $limit MB';
  }

  @override
  String get settingsSubtitle =>
      'Configure your account, collection, and app preferences.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageGerman => 'German';

  @override
  String get settingUpHoomi => 'Setting up Hoomi...';

  @override
  String get setupCompleteBody =>
      'The app foundation is set up. Inventory features will appear as they are added.';

  @override
  String get setupCompleteTitle => 'Hoomi is ready';

  @override
  String get setupScreenError =>
      'Hoomi could not load the setup screen. Try again.';

  @override
  String get setupStatusAction => 'Check Setup Status';

  @override
  String get shareCreate => 'Create';

  @override
  String get shareExpired => 'Expired';

  @override
  String shareExpiresIn(int days) {
    return 'Expires in $days days';
  }

  @override
  String get shareLinkCopied => 'Link copied to clipboard.';

  @override
  String get shareRevoke => 'Revoke';

  @override
  String get sharesEmpty => 'No share links yet.';

  @override
  String get sharesEmptyHint =>
      'Create a link so anyone can browse this collection.';

  @override
  String get sharesTile => 'Shared Links';

  @override
  String get sharesTitle => 'Shared Links';

  @override
  String get shoppingActionCancel => 'Cancel';

  @override
  String get shoppingActionDelete => 'Delete';

  @override
  String get shoppingActionRetry => 'Retry';

  @override
  String shoppingActiveListsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active lists',
      one: '1 active list',
      zero: 'No active lists',
    );
    return '$_temp0';
  }

  @override
  String get shoppingActualPrice => 'Actual price';

  @override
  String get shoppingActualQuantity => 'Actual quantity';

  @override
  String get shoppingActualTotal => 'Actual';

  @override
  String shoppingActualUnitLabel(String unit) {
    return 'Unit: $unit';
  }

  @override
  String get shoppingAdd => 'Add';

  @override
  String get shoppingAddItem => 'Add Item';

  @override
  String get shoppingAddItemTooltip => 'Add item';

  @override
  String get shoppingAddressLabel => 'Address';

  @override
  String get shoppingAddStore => 'Add store';

  @override
  String get shoppingAisleCategoryMapEdit => 'Edit';

  @override
  String get shoppingAisleCategoryMapEmpty =>
      'No categories to map. Add some first.';

  @override
  String get shoppingAisleCategoryMapNone => '(none)';

  @override
  String get shoppingAisleCategoryMapSave => 'Save mapping';

  @override
  String get shoppingAisleCategoryMapTitle => 'Category ↔ Aisle mapping';

  @override
  String get shoppingAisleDeleted => 'Aisle deleted.';

  @override
  String get shoppingAisleDeleteFailed => 'Could not delete aisle. Try again.';

  @override
  String shoppingAisleLabel(int position) {
    return 'Aisle $position';
  }

  @override
  String get shoppingAisleMappingDescription =>
      'Tap a category to assign it to one aisle.';

  @override
  String get shoppingAisleMappingLoadFailed =>
      'Could not load categories. Try again.';

  @override
  String get shoppingAisleMappingTitle => 'Category ↔ Aisle mapping';

  @override
  String shoppingAislePositionLabel(int position) {
    return 'Position $position';
  }

  @override
  String get shoppingAisleReorderFailed =>
      'Could not save the aisle order. Try again.';

  @override
  String shoppingAisleReorderHandle(String aisleName) {
    return 'Reorder $aisleName';
  }

  @override
  String shoppingAislesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aisles',
      one: '1 aisle',
      zero: '0 aisles',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAislesTitle => 'Aisles';

  @override
  String shoppingAnalyticsAverageDays(String days) {
    return 'Every $days days on average';
  }

  @override
  String get shoppingAnalyticsDonutChartLabel => 'Spending by store chart';

  @override
  String shoppingAnalyticsEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'About every $days days',
      one: 'About every day',
      zero: 'Bought the same day',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAnalyticsFrequencyAverageDaysColumn => 'Average days';

  @override
  String get shoppingAnalyticsFrequencyCountColumn => 'Purchases';

  @override
  String get shoppingAnalyticsFrequencyItemColumn => 'Item';

  @override
  String get shoppingAnalyticsFrequencyPredictionColumn => 'Next purchase';

  @override
  String shoppingAnalyticsLastBoughtOn(String date) {
    return 'Last bought $date';
  }

  @override
  String get shoppingAnalyticsLastBoughtUnknown => 'Last purchase unknown';

  @override
  String shoppingAnalyticsLineChartSemantics(String summary) {
    return 'Spending trend chart. $summary';
  }

  @override
  String get shoppingAnalyticsLoading => 'Loading shopping analytics...';

  @override
  String get shoppingAnalyticsNoFrequency =>
      'No repeat-purchase data is available yet.';

  @override
  String get shoppingAnalyticsNoSeasonal =>
      'No seasonal suggestions are available for this month.';

  @override
  String get shoppingAnalyticsNoStoreName => 'No store';

  @override
  String get shoppingAnalyticsNoStores =>
      'No store breakdown is available for this period.';

  @override
  String get shoppingAnalyticsNoTopItems =>
      'No top-item data is available for this period.';

  @override
  String get shoppingAnalyticsNoTotals =>
      'No spending totals are available for this period.';

  @override
  String get shoppingAnalyticsPeriodLabel => 'Analytics period';

  @override
  String get shoppingAnalyticsPeriodMonth => 'Month';

  @override
  String get shoppingAnalyticsPeriodWeek => 'Week';

  @override
  String get shoppingAnalyticsPeriodYear => 'Year';

  @override
  String shoppingAnalyticsPredictionInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days days',
      one: 'In 1 day',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAnalyticsPredictionOverdue => 'Overdue';

  @override
  String get shoppingAnalyticsPredictionToday => 'Today';

  @override
  String get shoppingAnalyticsPredictionUnknown => 'Unknown';

  @override
  String shoppingAnalyticsPredictionWithDate(String status, String date) {
    return '$status · $date';
  }

  @override
  String get shoppingAnalyticsPurchaseFrequencyTitle => 'Purchase frequency';

  @override
  String shoppingAnalyticsPurchasesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count purchases',
      one: '1 purchase',
      zero: 'No purchases',
    );
    return '$_temp0';
  }

  @override
  String shoppingAnalyticsRangeLastMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Last $months months',
      one: 'Last month',
    );
    return '$_temp0';
  }

  @override
  String shoppingAnalyticsRankedItemSemantics(
    String rank,
    String label,
    String amount,
  ) {
    return 'Rank $rank: $label, $amount';
  }

  @override
  String get shoppingAnalyticsRefresh => 'Refresh all';

  @override
  String get shoppingAnalyticsRefreshing => 'Refreshing shopping analytics';

  @override
  String get shoppingAnalyticsRetry => 'Retry';

  @override
  String shoppingAnalyticsSeasonalHistory(
    String lastBought,
    String yearsBought,
  ) {
    return '$lastBought · $yearsBought';
  }

  @override
  String shoppingAnalyticsSeasonalSubtitle(String month) {
    return 'Items you usually buy in $month but haven\'t bought yet this year.';
  }

  @override
  String get shoppingAnalyticsSeasonalTitle => 'Seasonal suggestions';

  @override
  String get shoppingAnalyticsSectionLoadError =>
      'This section could not be loaded. Check the connection and try again.';

  @override
  String get shoppingAnalyticsSemanticSeparator => '; ';

  @override
  String shoppingAnalyticsSemanticValue(String label, String value) {
    return '$label, $value';
  }

  @override
  String get shoppingAnalyticsSpendingSection => 'Spending';

  @override
  String get shoppingAnalyticsStaleDataError =>
      'Latest data could not be loaded. Showing the previous results.';

  @override
  String get shoppingAnalyticsStoreBreakdownTitle => 'By store';

  @override
  String get shoppingAnalyticsSubtitle =>
      'See spending patterns, repeat purchases, and seasonal items at a glance.';

  @override
  String get shoppingAnalyticsTitle => 'Shopping Analytics';

  @override
  String get shoppingAnalyticsTopItemsTitle => 'Top items';

  @override
  String get shoppingAnalyticsTotalSpent => 'Total spent';

  @override
  String get shoppingAnalyticsTotalsTitle => 'Spending trend';

  @override
  String shoppingAnalyticsWeekLabel(String week) {
    return 'W$week';
  }

  @override
  String shoppingAnalyticsYearsBought(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Bought in $years years',
      one: 'Bought in 1 year',
      zero: 'No yearly history',
    );
    return '$_temp0';
  }

  @override
  String get shoppingArchiveAction => 'Archive';

  @override
  String get shoppingBudgetInvalid => 'Enter a valid budget.';

  @override
  String get shoppingBudgetLabel => 'Budget';

  @override
  String get shoppingBudgetNonNegative => 'Budget cannot be negative.';

  @override
  String get shoppingBudgetOptionalLabel => 'Budget (optional)';

  @override
  String shoppingBudgetPrefix(String amount) {
    return 'budget $amount';
  }

  @override
  String shoppingBudgetProgressSemantics(String spent, String budget) {
    return '$spent spent out of $budget';
  }

  @override
  String shoppingBudgetSpentOf(String spent, String budget) {
    return '$spent of $budget';
  }

  @override
  String get shoppingCancel => 'Cancel';

  @override
  String get shoppingCaptureActualsFailure =>
      'Could not save the actual quantity and price. Try again.';

  @override
  String get shoppingCaptureActualsTitle => 'Capture actuals';

  @override
  String get shoppingCaptureSave => 'Save';

  @override
  String get shoppingCaptureSkip => 'Skip';

  @override
  String get shoppingCategoriesLoadFailure =>
      'Could not load categories. Try again.';

  @override
  String get shoppingCategoryFood => 'Food';

  @override
  String get shoppingCategoryMixed => 'Mixed';

  @override
  String get shoppingCategorySupplies => 'Supplies';

  @override
  String get shoppingChooseStoreSubtitle =>
      'Select a store to group items by aisle.';

  @override
  String get shoppingChooseStoreTitle => 'Choose a store';

  @override
  String get shoppingClearFilters => 'Clear filters';

  @override
  String get shoppingClearSearch => 'Clear search';

  @override
  String get shoppingClearSelection => 'Clear selection';

  @override
  String get shoppingColorLabel => 'Color';

  @override
  String get shoppingCompleteAnyway => 'Complete anyway';

  @override
  String get shoppingCompleteListAction => 'Complete list';

  @override
  String get shoppingCompleteListReady =>
      'All items are checked. This list is ready to complete.';

  @override
  String shoppingCompleteListUncheckedWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items are still unchecked. Completing now will leave them unchecked.',
      one: '1 item is still unchecked. Completing now will leave it unchecked.',
    );
    return '$_temp0';
  }

  @override
  String get shoppingCompletionTitle => 'List complete';

  @override
  String get shoppingContinue => 'Continue';

  @override
  String shoppingContinuedListName(String name) {
    return '$name (continued)';
  }

  @override
  String get shoppingCreateListSubtitle =>
      'Name the list, set an optional budget, or start from a template.';

  @override
  String get shoppingCreateListTitle => 'New shopping list';

  @override
  String get shoppingCreateListTooltip => 'Create list';

  @override
  String get shoppingDefaultCategoryLabel => 'Default item category (optional)';

  @override
  String get shoppingDelete => 'Delete';

  @override
  String get shoppingDeleteAisleContent =>
      'Items assigned to this aisle will no longer be grouped here. This cannot be undone.';

  @override
  String shoppingDeleteAisleTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get shoppingDeleteListAction => 'Delete list';

  @override
  String get shoppingDeletePhoto => 'Delete photo';

  @override
  String get shoppingDeletePhotoConfirmBody =>
      'The photo will be removed from this item.';

  @override
  String get shoppingDeletePhotoConfirmTitle => 'Delete photo?';

  @override
  String get shoppingDeleteStore => 'Delete store';

  @override
  String get shoppingDeleteStoreContent => 'This cannot be undone.';

  @override
  String shoppingDeleteStoreTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get shoppingDescriptionHint => 'e.g. Food for the weekend';

  @override
  String get shoppingDescriptionOptionalLabel => 'Description (optional)';

  @override
  String get shoppingDetailShowingCachedData =>
      'Could not refresh this list. Showing the last loaded data.';

  @override
  String get shoppingDiscard => 'Discard';

  @override
  String get shoppingDiscardChangesBody => 'Your changes will be lost.';

  @override
  String get shoppingDiscardChangesTitle => 'Discard changes?';

  @override
  String get shoppingDismiss => 'Dismiss';

  @override
  String get shoppingDone => 'Done';

  @override
  String get shoppingEdit => 'Edit';

  @override
  String get shoppingEditItemTitle => 'Edit item';

  @override
  String get shoppingEditStore => 'Edit store';

  @override
  String get shoppingEditStoreTitle => 'Edit Store';

  @override
  String get shoppingEstimatedPriceLabel => 'Estimated price (optional)';

  @override
  String get shoppingEstimatedTotal => 'Estimated';

  @override
  String get shoppingFilterAllCategories => 'All categories';

  @override
  String get shoppingFilterAllStores => 'All stores';

  @override
  String get shoppingFilterSort => 'Sort';

  @override
  String get shoppingFilterSortCustom => 'Custom Order';

  @override
  String get shoppingFilterSortName => 'Name';

  @override
  String get shoppingFilterSortOrigin => 'Origin';

  @override
  String get shoppingFilterSortQty => 'Quantity';

  @override
  String get shoppingFilterStore => 'Store';

  @override
  String get shoppingGoBack => 'Go back';

  @override
  String shoppingHeaderCheckedCount(int checkedCount, int itemCount) {
    return '$checkedCount / $itemCount checked';
  }

  @override
  String get shoppingInlineAddHint => 'Add to list…';

  @override
  String get shoppingInlineAddTooltip => 'Add';

  @override
  String shopHomeToBuy(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count to buy',
      one: '1 to buy',
    );
    return '$_temp0';
  }

  @override
  String get shopHomeAllDone => 'All done';

  @override
  String shopHomeInCart(int done, int total) {
    return '$done of $total in the cart';
  }

  @override
  String get shopHomeOftenBuy => 'You often buy';

  @override
  String get shopHomeRunningOut => 'Running out at home';

  @override
  String shopHomeExpires(String when) {
    return 'Expires: $when';
  }

  @override
  String shopListToGo(int count) {
    return '$count to go';
  }

  @override
  String shopListInCart(int count) {
    return 'In the cart ($count)';
  }

  @override
  String get shopListHide => 'Hide';

  @override
  String get shopListShow => 'Show';

  @override
  String get shopListFinishTrip => 'Finish shopping trip';

  @override
  String get shopListAllInCart => 'Everything is in the cart';

  @override
  String get shopListOtherGroup => 'Other';

  @override
  String get shoppingItemAdded => 'Item added';

  @override
  String get shoppingItemAddFailure => 'Could not add item. Try again.';

  @override
  String get shoppingItemCategoryLabel => 'Category';

  @override
  String get shoppingItemDeleteConfirmBody =>
      'This removes the item from the list.';

  @override
  String shoppingItemDeleteConfirmTitle(String itemName) {
    return 'Delete \"$itemName\"?';
  }

  @override
  String get shoppingItemDeleted => 'Item deleted';

  @override
  String get shoppingItemDeleteFailure => 'Could not delete item. Try again.';

  @override
  String get shoppingItemLinkSearchFailure =>
      'Could not search pantry items. Try again.';

  @override
  String get shoppingItemMenuDelete => 'Delete';

  @override
  String get shoppingItemMenuEdit => 'Edit';

  @override
  String get shoppingItemMenuMove => 'Move';

  @override
  String get shoppingItemMenuPhoto => 'Photo';

  @override
  String shoppingItemMoreActions(String itemName) {
    return 'More actions for $itemName';
  }

  @override
  String get shoppingItemNameHint => 'e.g. Milk';

  @override
  String get shoppingItemNameLabel => 'Item name';

  @override
  String get shoppingItemNameRequired => 'Enter an item name.';

  @override
  String get shoppingItemPhotoTitle => 'Item photo';

  @override
  String get shoppingCheckAllFailure => 'Could not check all items. Try again.';

  @override
  String get shoppingEditListAction => 'Edit list';

  @override
  String get shoppingItemDuplicateWarning =>
      'This item is already on the list.';

  @override
  String get shoppingItemHasPhotoSemantics => 'Has a photo';

  @override
  String get shoppingItemLinkedSemantics => 'Linked to a pantry item';

  @override
  String get shoppingItemMenuRecordPrice => 'Record price paid';

  @override
  String shoppingItemPriceEstimate(String price) {
    return 'est. $price';
  }

  @override
  String shoppingItemPricePaid(String price) {
    return 'paid $price';
  }

  @override
  String shoppingItemQuantityBumped(String name, int quantity) {
    return '$name is already on the list. Quantity is now $quantity.';
  }

  @override
  String get shoppingItemRestoreFailure =>
      'Could not restore the item. Try again.';

  @override
  String get shoppingItemRestoredWithoutPhoto =>
      'Item restored, but its photo couldn\'t be restored.';

  @override
  String get shoppingListUpdated => 'List updated';

  @override
  String get shoppingListUpdateFailure =>
      'Could not update the list. Try again.';

  @override
  String get shoppingMoveToNewListFailure =>
      'Could not move the items to a new list. Try again.';

  @override
  String get shoppingPhotoLoadFailure => 'Could not load the photo.';

  @override
  String get shoppingQuantityDecrease => 'Decrease quantity';

  @override
  String get shoppingQuantityIncrease => 'Increase quantity';

  @override
  String get shoppingItemToggleFailure =>
      'Could not update item status. Try again.';

  @override
  String get shoppingItemUpdated => 'Item updated';

  @override
  String get shoppingItemUpdateFailure => 'Could not update item. Try again.';

  @override
  String get shoppingKeepEditing => 'Keep editing';

  @override
  String get shoppingLinkItemSubtitle =>
      'Choose an existing pantry item to link.';

  @override
  String get shoppingLinkToFoodItem => 'Link to food item';

  @override
  String get shoppingLinkToSuppliesItem => 'Link to supplies item';

  @override
  String get shoppingListArchived => 'List archived';

  @override
  String get shoppingListArchiveFailure => 'Could not archive. Try again.';

  @override
  String shoppingListCardSemantics(
    String listName,
    String status,
    int checkedCount,
    int itemCount,
  ) {
    return '$listName, $status, $checkedCount of $itemCount checked';
  }

  @override
  String get shoppingListComplete => 'Complete Shopping';

  @override
  String get shoppingListCompleteFailure =>
      'Could not complete list. Try again.';

  @override
  String get shoppingListCreated => 'List created';

  @override
  String get shoppingListCreateFailure => 'Could not create list. Try again.';

  @override
  String get shoppingListDeleteConfirmBody => 'This cannot be undone.';

  @override
  String shoppingListDeleteConfirmTitle(String listName) {
    return 'Delete \"$listName\"?';
  }

  @override
  String get shoppingListDeleted => 'List deleted';

  @override
  String get shoppingListDeleteFailure => 'Could not delete list. Try again.';

  @override
  String get shoppingListEmpty => 'List is empty';

  @override
  String get shoppingListEmptySubtitle => 'Tap + to add your first item.';

  @override
  String shoppingListItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get shoppingListItemsTitle => 'List Items';

  @override
  String get shoppingListMarkedComplete => 'List marked complete';

  @override
  String get shoppingListNameHint => 'e.g. Weekly groceries';

  @override
  String get shoppingListNameFromTemplateHelper =>
      'Leave blank to use the template\'s name.';

  @override
  String get shoppingListNameLabel => 'List name';

  @override
  String get shoppingListNameRequired => 'Enter a list name.';

  @override
  String get shoppingListNew => 'New List';

  @override
  String get shoppingListNotFound =>
      'List not found. It may have been deleted.';

  @override
  String get shoppingListSaveTemplateFailure =>
      'Could not save template. Try again.';

  @override
  String shoppingListSaveTemplateSuccess(String templateName) {
    return 'Saved as \"$templateName\". Open Templates to rename.';
  }

  @override
  String get shoppingListsLoadFailure =>
      'Could not load lists. Check your connection and try again.';

  @override
  String get shoppingListsLoading => 'Loading lists…';

  @override
  String get shoppingListsShowingCachedData =>
      'Could not refresh lists. Showing the last loaded data.';

  @override
  String get shoppingListsTitle => 'Shopping Lists';

  @override
  String get shoppingListSyncFailure => 'Could not load new items. Try again.';

  @override
  String get shoppingListSyncNoNewItems => 'No new items to sync.';

  @override
  String get shoppingListTabActive => 'Active';

  @override
  String get shoppingListTabArchived => 'Archived';

  @override
  String get shoppingListTabCompleted => 'Completed';

  @override
  String get shoppingLoadFailure => 'Could not load list. Pull to refresh.';

  @override
  String get shoppingLoadingList => 'Loading list…';

  @override
  String get shoppingLoadingRecipes => 'Loading recipes…';

  @override
  String get shoppingLoadingStore => 'Loading store...';

  @override
  String get shoppingLoadingStores => 'Loading stores…';

  @override
  String get shoppingLoadingTrip => 'Loading trip…';

  @override
  String get shoppingLogExpenseAction => 'Log as expense';

  @override
  String shoppingMappedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories assigned',
      one: '1 category assigned',
      zero: 'No categories assigned',
    );
    return '$_temp0';
  }

  @override
  String get shoppingMappingSaved => 'Mapping saved.';

  @override
  String get shoppingMappingSaveFailed => 'Could not save mapping.';

  @override
  String get shoppingModule => 'Shopping';

  @override
  String get shoppingMoneyInputHelper =>
      'Enter the amount in major units, for example 12.50.';

  @override
  String get shoppingMoreActions => 'More actions';

  @override
  String get shoppingMoveCurrentList => 'Current';

  @override
  String get shoppingMoveDown => 'Move down';

  @override
  String shoppingMovedToList(String listName) {
    return 'Moved to \"$listName\".';
  }

  @override
  String get shoppingMoveItemFailure => 'Could not move item. Try again.';

  @override
  String get shoppingMoveItemSubtitle =>
      'Choose another active list for this item.';

  @override
  String get shoppingMoveToList => 'Move to list';

  @override
  String get shoppingMoveUp => 'Move up';

  @override
  String get shoppingNewItemsBody =>
      'These items weren\'t on the original template. Sync them back?';

  @override
  String shoppingNewItemsSnackbar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new items since template',
      one: '1 new item since template',
      zero: 'No new items',
    );
    return '$_temp0';
  }

  @override
  String get shoppingNewItemsSync => 'Sync to template';

  @override
  String shoppingNewItemsSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items synced to the template',
      one: '1 item synced to the template',
    );
    return '$_temp0';
  }

  @override
  String get shoppingNewItemsSyncFailure =>
      'Could not sync the selected items. Try again.';

  @override
  String get shoppingNewItemsTitle => 'New items since template';

  @override
  String get shoppingNoActiveListsSubtitle =>
      'Create a shopping list to get started.';

  @override
  String get shoppingNoActiveListsTitle => 'No active lists';

  @override
  String get shoppingNoAislesEditMessage =>
      'No aisles. Tap \"Add\" to create one.';

  @override
  String get shoppingNoAislesMessage =>
      'No aisles yet. Add one to group items by location.';

  @override
  String get shoppingNoAislesToMap => 'No aisles to map. Add some first.';

  @override
  String get shoppingNoArchivedListsSubtitle =>
      'Archived lists will appear here.';

  @override
  String get shoppingNoArchivedListsTitle => 'No archived lists';

  @override
  String get shoppingNoCompletedListsSubtitle =>
      'Completed lists will appear here.';

  @override
  String get shoppingNoCompletedListsTitle => 'No completed lists';

  @override
  String get shoppingNoFoodItemsFound => 'No food items found.';

  @override
  String get shoppingNoItemsMatchFilters => 'No items match these filters';

  @override
  String get shoppingNoItemsMatchFiltersSubtitle =>
      'Clear one or more filters to see the rest of the list.';

  @override
  String get shoppingNoMatchingLists => 'No lists match your search.';

  @override
  String get shoppingNoNewItemsToSync => 'No new items to sync.';

  @override
  String get shoppingNoOtherLists => 'No other lists. Create one first.';

  @override
  String get shoppingNoStoresSaved => 'No stores saved.';

  @override
  String get shoppingNoStoresSubtitle =>
      'Add a store to enable trip mode and aisle grouping.';

  @override
  String get shoppingNoStoresTitle => 'No stores saved';

  @override
  String get shoppingNoSuppliesItemsFound => 'No supplies items found.';

  @override
  String get shoppingNotesLabel => 'Notes';

  @override
  String get shoppingNotesOptionalLabel => 'Notes (optional)';

  @override
  String get shoppingPhotoDeleted => 'Photo deleted';

  @override
  String get shoppingPhotoDeleteFailure => 'Could not delete photo. Try again.';

  @override
  String get shoppingPhotoRequirements =>
      'Choose a JPG, PNG, WebP, or GIF image up to 10 MB.';

  @override
  String get shoppingPhotoTooLarge =>
      'Photo is too large. The maximum size is 10 MB.';

  @override
  String get shoppingPhotoUnsupportedType => 'Choose a supported image file.';

  @override
  String get shoppingPhotoUploaded => 'Photo uploaded';

  @override
  String get shoppingPhotoUploadFailure => 'Could not upload photo. Try again.';

  @override
  String get shoppingPriceInvalid => 'Enter a valid price.';

  @override
  String get shoppingPriceNonNegative => 'Price cannot be negative.';

  @override
  String get shoppingQuantityInvalid => 'Enter a whole number.';

  @override
  String get shoppingQuantityLabel => 'Quantity';

  @override
  String get shoppingQuantityMustBePositive =>
      'Quantity must be greater than zero.';

  @override
  String get shoppingQuantityNonNegative => 'Quantity cannot be negative.';

  @override
  String get shoppingReorderItem => 'Reorder item';

  @override
  String get shoppingReplacePhoto => 'Replace photo';

  @override
  String get shoppingRequiredField => 'Required';

  @override
  String get shoppingResolveAddToFood => 'Add to food';

  @override
  String get shoppingResolveAddToSupplies => 'Add to supplies';

  @override
  String get shoppingResolveLinkExisting => 'Link existing';

  @override
  String shoppingResolveRemainingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resolve $count more items to continue.',
      one: 'Resolve 1 more item to continue.',
    );
    return '$_temp0';
  }

  @override
  String get shoppingResolveSkip => 'Skip';

  @override
  String get shoppingRetry => 'Retry';

  @override
  String get shoppingSave => 'Save';

  @override
  String get shoppingSaveAsTemplate => 'Save as template';

  @override
  String get shoppingSaveMapping => 'Save mapping';

  @override
  String get shoppingSearchFoodItems => 'Search food items…';

  @override
  String get shoppingSearchListsHint => 'Search lists…';

  @override
  String get shoppingSearchSuppliesItems => 'Search supplies items…';

  @override
  String shoppingSeasonalInSeason(String items) {
    return 'In season: $items';
  }

  @override
  String get shoppingSelectAll => 'Select all';

  @override
  String shoppingSelectedItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items selected',
      one: '1 item selected',
      zero: 'No items selected',
    );
    return '$_temp0';
  }

  @override
  String get shoppingSelectTemplate => 'Select template';

  @override
  String get shoppingShareCsv => 'Copy as CSV';

  @override
  String get shoppingShareFailure => 'Could not share this list. Try again.';

  @override
  String get shoppingShareHeading => 'Share…';

  @override
  String get shoppingShareJson => 'Copy as JSON';

  @override
  String shoppingShareReady(String format, int chars) {
    return '$format ready ($chars chars)';
  }

  @override
  String get shoppingShareText => 'Copy as text';

  @override
  String shoppingShopAtStore(String storeName) {
    return 'Shop at $storeName';
  }

  @override
  String get shoppingSseConnecting => 'Connecting';

  @override
  String get shoppingSseLive => 'Live';

  @override
  String shoppingSseOnline(int count) {
    return '$count online';
  }

  @override
  String get shoppingSseStatusConnecting => 'Live updates are connecting';

  @override
  String get shoppingSseStatusLive => 'Live updates are connected';

  @override
  String get shoppingStartFromTemplate => 'Start from a template';

  @override
  String get shoppingStartFromTemplateSubtitle =>
      'Copy the template items into this new list.';

  @override
  String get shoppingStartTripTooltip => 'Start trip';

  @override
  String get shoppingStoreAddAisle => 'Add';

  @override
  String get shoppingStoreAddress => 'Address';

  @override
  String get shoppingStoreAddressHint => 'e.g. 123 Main St';

  @override
  String get shoppingStoreAisleDelete => 'Delete';

  @override
  String shoppingStoreAisleNumber(int number) {
    return 'Aisle $number';
  }

  @override
  String get shoppingStoreAisles => 'Aisles';

  @override
  String shoppingStoreAislesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aisles',
      one: '1 aisle',
      zero: 'No aisles',
    );
    return '$_temp0';
  }

  @override
  String shoppingStoreCardSemantics(String storeName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aisles',
      one: '1 aisle',
      zero: 'no aisles',
    );
    return '$storeName, $_temp0';
  }

  @override
  String get shoppingStoreColor => 'Color';

  @override
  String get shoppingStoreCreated => 'Store created';

  @override
  String get shoppingStoreCreateError => 'Could not save store. Try again.';

  @override
  String get shoppingStoreDeleted => 'Store deleted.';

  @override
  String get shoppingStoreDeleteFailed => 'Could not delete store. Try again.';

  @override
  String get shoppingStoreDismiss => 'Dismiss';

  @override
  String get shoppingStoreManageDescription =>
      'Arrange aisles in the order you walk through the store.';

  @override
  String get shoppingStoreName => 'Store name';

  @override
  String get shoppingStoreNameHint => 'e.g. Carrefour';

  @override
  String get shoppingStoreNameLabel => 'Store name';

  @override
  String get shoppingStoreNew => 'New Store';

  @override
  String get shoppingStoreNoAisles => 'No aisles. Tap \"Add\" to create one.';

  @override
  String get shoppingStoreNotes => 'Notes';

  @override
  String get shoppingStoreNotesHint => 'Optional notes';

  @override
  String get shoppingStoreNotFound => 'Store not found.';

  @override
  String get shoppingStoreRequired => 'Required';

  @override
  String get shoppingStoreSave => 'Save';

  @override
  String get shoppingStoresDescription =>
      'Organize stores, aisles, and category mapping.';

  @override
  String get shoppingStoresLoadFailure =>
      'Could not load stores. Check your connection and try again.';

  @override
  String get shoppingStoresOptionalLabel => 'Stores (optional)';

  @override
  String get shoppingStoresTitle => 'Stores';

  @override
  String get shoppingStoreTitle => 'Store';

  @override
  String get shoppingStoreUpdated => 'Store updated';

  @override
  String get shoppingStoreUpdateFailed => 'Could not update store. Try again.';

  @override
  String get shoppingSyncToTemplate => 'Sync new items to template';

  @override
  String get shoppingTemplateRequired => 'Select a template.';

  @override
  String shoppingTemplatesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count templates',
      one: '1 template',
      zero: 'No templates',
    );
    return '$_temp0';
  }

  @override
  String shoppingTemplatesCreatedSnackbar(String name) {
    return 'Created a new list from “$name”.';
  }

  @override
  String get shoppingTemplatesCreateFailure =>
      'Could not create a list from this template. Try again.';

  @override
  String get shoppingTemplatesCreatingAction => 'Creating list…';

  @override
  String shoppingTemplatesDeleteConfirmBody(String name) {
    return '“$name” will be permanently removed. Lists already created from it will not change.';
  }

  @override
  String get shoppingTemplatesDescription =>
      'Create reusable starter lists, then turn one into a fresh shopping list whenever you need it.';

  @override
  String get shoppingTemplatesEmptyBody =>
      'Open any shopping list and choose “Save as template” to create reusable starter lists.';

  @override
  String get shoppingTemplatesLoadFailure =>
      'Could not load templates. Try again.';

  @override
  String get shoppingTemplatesGoToLists => 'Go to shopping lists';

  @override
  String get shoppingTemplatesLoading => 'Loading templates…';

  @override
  String get shoppingTemplatesMoreActionsTooltip => 'More template actions';

  @override
  String get shoppingTemplatesRefreshFailed =>
      'Templates may be out of date. Pull down to try again.';

  @override
  String get shoppingTemplatesTitle => 'List Templates';

  @override
  String get shoppingTemplatesUseAction => 'Use template';

  @override
  String shoppingTripAisleItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String shoppingTripBudgetProgress(String spent, String budget) {
    return '$spent of $budget';
  }

  @override
  String get shoppingTripChangeStore => 'Change store';

  @override
  String get shoppingTripChooseStoreSubtitle =>
      'Select a store to organize this trip by aisle.';

  @override
  String get shoppingTripChooseStoreTitle => 'Choose a store';

  @override
  String get shoppingTripDefaultListName => 'Shopping list';

  @override
  String get shoppingTripDone => 'Done';

  @override
  String get shoppingTripFinish => 'Finish trip';

  @override
  String get shoppingTripEmptySubtitle =>
      'Add items to this list before starting a shopping trip.';

  @override
  String get shoppingTripEmptyTitle => 'Nothing on your list';

  @override
  String shoppingTripItemQuantity(String quantity, String unit) {
    return '$quantity $unit';
  }

  @override
  String shoppingTripItemSemantic(String name, String quantity) {
    return '$name, $quantity';
  }

  @override
  String get shoppingTripItemUpdating => 'Updating item…';

  @override
  String get shoppingTripLoadFailure =>
      'Could not load the shopping trip. Check your connection and try again.';

  @override
  String get shoppingTripNoStores =>
      'No stores saved. Add a store before starting a trip.';

  @override
  String get shoppingTripNotAtStore => 'Not at this store';

  @override
  String get shoppingTripOtherItems => 'Other items';

  @override
  String get shoppingTripRefreshFailure =>
      'Could not refresh the shopping trip. Check your connection and try again.';

  @override
  String get shoppingTripScanAddFailure =>
      'Could not add the scanned item. Try again.';

  @override
  String get shoppingTripScanBarcode => 'Scan barcode';

  @override
  String get shoppingTripScanInProgress => 'Adding item…';

  @override
  String get shoppingTripStoreLoadFailure =>
      'Could not load the selected store.';

  @override
  String get shoppingTripTitle => 'Shopping Trip';

  @override
  String get shoppingUndo => 'Undo';

  @override
  String get shoppingRestoreListAction => 'Restore';

  @override
  String get shoppingListRestored => 'List restored';

  @override
  String get shoppingListRestoreFailure =>
      'Could not restore the list. Try again.';

  @override
  String shoppingNewItemsSyncPartial(int created, int failed) {
    return '$created synced to the template, $failed could not be synced';
  }

  @override
  String get shoppingListStoreLabel => 'Store (optional)';

  @override
  String get shoppingListNoStore => 'No store';

  @override
  String get shoppingListNoColor => 'No color';

  @override
  String get shoppingStoreListsTitle => 'Lists for this store';

  @override
  String get shoppingStoreListsEmpty => 'No open lists for this store.';

  @override
  String get shoppingTripToggleFailure =>
      'Could not update the item. Try again.';

  @override
  String shoppingTripTotalAmount(String amount) {
    return 'Total: $amount';
  }

  @override
  String get shoppingUncheckedCheckAll => 'Check all';

  @override
  String get shoppingUncheckedCheckAllSubtitle =>
      'Mark every remaining item as checked.';

  @override
  String get shoppingUncheckedIgnore => 'Leave unchecked';

  @override
  String get shoppingUncheckedIgnoreSubtitle =>
      'Complete the list without changing these items.';

  @override
  String shoppingUncheckedItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items are still unchecked',
      one: '1 item is still unchecked',
    );
    return '$_temp0';
  }

  @override
  String get shoppingUncheckedItemsSubtitle =>
      'Choose what should happen before the list is completed.';

  @override
  String get shoppingUncheckedMoveToNew => 'Move to a new list';

  @override
  String get shoppingUncheckedMoveToNewSubtitle =>
      'Create a continuation list with the unchecked items.';

  @override
  String get shoppingUnitLabel => 'Unit';

  @override
  String get shoppingUnitRequired => 'Enter a unit.';

  @override
  String get shoppingUnlinkedItemsBody =>
      'These items weren\'t linked to your pantry. Resolve them now.';

  @override
  String get shoppingUnlinkedItemsSave => 'Save selections';

  @override
  String get shoppingUnlinkedItemsSkipAll => 'Skip all';

  @override
  String get shoppingUnlinkedItemsTitle => 'Unlinked items';

  @override
  String get shoppingUploadPhoto => 'Upload photo';

  @override
  String get shortcutsClose => 'Close';

  @override
  String get shortcutsEscape => 'Close overlay or dialog';

  @override
  String get shortcutsHelp => 'Show keyboard shortcuts';

  @override
  String get shortcutsNew => 'Create new item, location, or tag';

  @override
  String get shortcutsSave => 'Save current form';

  @override
  String get shortcutsSearch => 'Open search';

  @override
  String get shortcutsTitle => 'Keyboard Shortcuts';

  @override
  String get showAllFieldsTooltip => 'Show all fields';

  @override
  String get showPassword => 'Show Password';

  @override
  String get signIn => 'Sign In';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get signInInstead => 'Sign In Instead';

  @override
  String get signInToHoomi => 'Sign In to Hoomi';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signOutOfHoomi => 'Sign Out of Hoomi';

  @override
  String get signUp => 'Sign Up';

  @override
  String get soldDateLabel => 'Sold Date';

  @override
  String get soldDetailsSection => 'Sold Details';

  @override
  String get soldNotesLabel => 'Sold Notes';

  @override
  String get soldPriceLabel => 'Sold Price';

  @override
  String get soldToLabel => 'Sold To';

  @override
  String get sort => 'Sort';

  @override
  String get subItemsSectionLabel => 'Sub-items';

  @override
  String get subscriptionActive => 'Active';

  @override
  String get subscriptionBillingEmpty => 'No billing history.';

  @override
  String get subscriptionBillingSection => 'Billing History';

  @override
  String get subscriptionBillingViewAll => 'View all';

  @override
  String get subscriptionCancelBody =>
      'Are you sure you want to cancel? You will retain access until the end of the billing period.';

  @override
  String get subscriptionCancelConfirm => 'Cancel Subscription';

  @override
  String get subscriptionCancelError =>
      'Could not cancel subscription. Try again.';

  @override
  String get subscriptionCancelledLabel => 'Cancelled';

  @override
  String get subscriptionCancelSuccess => 'Subscription cancelled.';

  @override
  String get subscriptionCancelTitle => 'Cancel Subscription';

  @override
  String get subscriptionCurrentPlan => 'Current Plan';

  @override
  String get subscriptionExpiresLabel => 'Expires';

  @override
  String get subscriptionInactive => 'Inactive';

  @override
  String get subscriptionLoadError => 'Could not load subscription details.';

  @override
  String subscriptionNextBilling(String date) {
    return 'Next: $date';
  }

  @override
  String get subscriptionPlanFree => 'Free';

  @override
  String get subscriptionPlanPremium => 'Premium';

  @override
  String get subscriptionPlanSelfHost => 'Self-Host';

  @override
  String get subscriptionRenewsLabel => 'Renews';

  @override
  String get subscriptionRetry => 'Retry';

  @override
  String get subscriptionsAdd => 'Add subscription';

  @override
  String get subscriptionsAll => 'All subscriptions';

  @override
  String get subscriptionsDashboardSubtitle =>
      'Track recurring payments, renewals, and monthly spending.';

  @override
  String get subscriptionsEmptySubtitle =>
      'Track your recurring payments in one place.';

  @override
  String get subscriptionsEmptyTitle => 'No subscriptions yet';

  @override
  String get subscriptionsErrorRefresh =>
      'Could not load subscriptions. Pull to refresh.';

  @override
  String get subscriptionsExpenses => 'Expenses';

  @override
  String get subscriptionsLoading => 'Loading subscriptions...';

  @override
  String get subscriptionsModule => 'Subscriptions';

  @override
  String get subscriptionsMonthlyTotalsByCurrency =>
      'Monthly totals by currency';

  @override
  String get subscriptionsNoUpcomingSubtitle =>
      'Your upcoming subscription renewals will appear here.';

  @override
  String get subscriptionsNoUpcomingTitle => 'No renewals coming up';

  @override
  String get subscriptionsOverviewSemantics => 'Subscription overview';

  @override
  String get subscriptionsPartialErrorTitle => 'Some data could not be loaded';

  @override
  String get subscriptionsQuickActions => 'Quick actions';

  @override
  String get subscriptionsRefresh => 'Refresh';

  @override
  String get subscriptionsSpendByCategory => 'Spend by Category';

  @override
  String get subscriptionsSpendChartSemantics => 'Spending by category chart';

  @override
  String get subscriptionStatusActive => 'active';

  @override
  String get subscriptionStatusCancelled => 'Cancelled';

  @override
  String get subscriptionStatusPaused => 'paused';

  @override
  String get subscriptionsTitle => 'Subscriptions';

  @override
  String get subscriptionsUpcomingRenewals => 'Upcoming Renewals';

  @override
  String get subscriptionsUpcomingSemantics => 'Upcoming subscription renewals';

  @override
  String get subscriptionsViewAll => 'View all';

  @override
  String get subscriptionTile => 'Subscription';

  @override
  String get subscriptionTitle => 'Subscription';

  @override
  String get subscriptionUpgradeCta => 'Upgrade Plan';

  @override
  String get subscriptionUsageItems => 'Items';

  @override
  String get subscriptionUsageMembers => 'Members';

  @override
  String get subscriptionUsageSection => 'Usage';

  @override
  String get subscriptionUsageStorage => 'Storage';

  @override
  String get subscriptionUsageUnlimited => 'Unlimited';

  @override
  String subscriptionUsageValue(Object used, Object max) {
    return '$used / $max';
  }

  @override
  String get subTrackerActionsHeader => 'Actions';

  @override
  String get subTrackerActiveCount => 'Active';

  @override
  String get subTrackerActivityEmpty => 'No activity yet.';

  @override
  String get subTrackerActivityHeader => 'Activity';

  @override
  String get subTrackerAddDocument => 'Add Document';

  @override
  String get subTrackerAdditionalInfo => 'Additional Information';

  @override
  String get subTrackerAddSubscription => 'Add subscription';

  @override
  String get subTrackerAllSubscriptions => 'All Subscriptions';

  @override
  String get subTrackerAmount => 'Amount';

  @override
  String get subTrackerAnnualProjection => 'Annual projection:';

  @override
  String get subTrackerAutoRenew => 'Auto Renew';

  @override
  String get subTrackerBillingCycle => 'Billing Cycle';

  @override
  String get subTrackerBillingDetails => 'Billing Details';

  @override
  String get subTrackerBudgetAdd => 'Add Budget';

  @override
  String get subTrackerBudgetClearConfirm => 'Clear all budgets?';

  @override
  String get subTrackerBudgetExceeded => 'Budget exceeded';

  @override
  String get subTrackerBudgetLimit => 'Limit';

  @override
  String get subTrackerBudgetMonthlyLimit => 'Monthly limit';

  @override
  String get subTrackerBudgetsEmpty => 'No budgets yet';

  @override
  String get subTrackerBudgetSet => 'Set Budget';

  @override
  String get subTrackerBudgetSpent => 'Spent';

  @override
  String get subTrackerBudgetsTitle => 'Budgets';

  @override
  String get subTrackerBulkReminderApply => 'Stamp reminder';

  @override
  String get subTrackerBulkReminderNote => 'Note (optional)';

  @override
  String get subTrackerBulkReminderTitle => 'Bulk Reminder';

  @override
  String get subTrackerByCurrency => 'By Currency';

  @override
  String get subTrackerCalendarEmpty => 'No renewals this month';

  @override
  String subTrackerCalendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get subTrackerCalendarNext => 'Next Month';

  @override
  String get subTrackerCalendarPrev => 'Previous Month';

  @override
  String get subTrackerCalendarTitle => 'Renewal Calendar';

  @override
  String get subTrackerCancel => 'Cancel Subscription';

  @override
  String get subTrackerCancelBy => 'Cancel By';

  @override
  String get subTrackerCancelConfirmBody =>
      'This marks the subscription as cancelled. You can reactivate it later.';

  @override
  String get subTrackerCancelConfirmCta => 'Cancel subscription';

  @override
  String subTrackerCancelConfirmTitleParam(String name) {
    return 'Cancel \"$name\"?';
  }

  @override
  String get subTrackerCancelledCount => 'Cancelled';

  @override
  String get subTrackerCancelledSuccess => 'Subscription cancelled';

  @override
  String subTrackerCancelReminder(String date) {
    return 'Cancel by $date';
  }

  @override
  String get subTrackerCategory => 'Category';

  @override
  String get subTrackerCategoryFitness => 'Fitness';

  @override
  String get subTrackerCategoryInsurance => 'Insurance';

  @override
  String get subTrackerCategoryOther => 'Other';

  @override
  String get subTrackerCategorySoftware => 'Software';

  @override
  String get subTrackerCategoryStreaming => 'Streaming';

  @override
  String get subTrackerCategoryUtilities => 'Utilities';

  @override
  String get subTrackerClearCustomDaysNote =>
      'Switching off custom cycle — change billing cycle too';

  @override
  String get subTrackerClearFilters => 'Clear filters';

  @override
  String get subTrackerColumnAmount => 'Amount';

  @override
  String get subTrackerColumnCategory => 'Category';

  @override
  String get subTrackerColumnName => 'Name';

  @override
  String get subTrackerColumnNextBilling => 'Next Billing';

  @override
  String get subTrackerColumns => 'Columns';

  @override
  String get subTrackerColumnStatus => 'Status';

  @override
  String get subTrackerConfirmCancel =>
      'Are you sure you want to cancel this subscription?';

  @override
  String get subTrackerConfirmDelete =>
      'Are you sure you want to delete this subscription?';

  @override
  String get subTrackerContract2yr => '2 Years';

  @override
  String get subTrackerContract3yr => '3 Years';

  @override
  String get subTrackerContractDuration => 'Contract Duration';

  @override
  String get subTrackerContractDurationOptional =>
      'Contract duration (optional)';

  @override
  String get subTrackerContractsEndingHeader => 'Contracts Ending';

  @override
  String get subTrackerCreateTitle => 'Add Subscription';

  @override
  String get subTrackerCurrency => 'Currency';

  @override
  String get subTrackerCurrencyAED => 'AED — UAE Dirham';

  @override
  String get subTrackerCurrencyCNY => 'CNY — Chinese Yuan';

  @override
  String get subTrackerCurrencyEGP => 'EGP — Egyptian Pound';

  @override
  String get subTrackerCurrencyEUR => 'EUR — Euro';

  @override
  String get subTrackerCurrencyGBP => 'GBP — British Pound';

  @override
  String get subTrackerCurrencyINR => 'INR — Indian Rupee';

  @override
  String get subTrackerCurrencyJPY => 'JPY — Japanese Yen';

  @override
  String get subTrackerCurrencySAR => 'SAR — Saudi Riyal';

  @override
  String get subTrackerCurrencyTRY => 'TRY — Turkish Lira';

  @override
  String get subTrackerCurrencyUSD => 'USD — US Dollar';

  @override
  String get subTrackerCycleCustom => 'Custom';

  @override
  String get subTrackerCycleMonthly => 'Monthly';

  @override
  String get subTrackerCycleQuarterly => 'Quarterly';

  @override
  String get subTrackerCycleWeekly => 'Weekly';

  @override
  String get subTrackerCycleYearly => 'Yearly';

  @override
  String get subTrackerDashboardTitle => 'Subscriptions';

  @override
  String get subTrackerDelete => 'Delete Subscription';

  @override
  String subTrackerDeleteConfirmTitleParam(String name) {
    return 'Delete \"$name\"? This cannot be undone.';
  }

  @override
  String get subTrackerDeletedSuccess => 'Subscription deleted';

  @override
  String get subTrackerDeleteTooltip => 'Delete';

  @override
  String get subTrackerDetailTitle => 'Subscription Details';

  @override
  String get subTrackerDismiss => 'Dismiss';

  @override
  String get subTrackerDocumentNotes => 'Notes';

  @override
  String subTrackerDocumentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documents',
      one: '1 document',
    );
    return '$_temp0';
  }

  @override
  String get subTrackerDocumentsHeader => 'Documents';

  @override
  String get subTrackerDocumentTitle => 'Title';

  @override
  String get subTrackerDocumentUrl => 'URL';

  @override
  String get subTrackerDue => 'Due';

  @override
  String get subTrackerDue30d => 'Next 30 days';

  @override
  String get subTrackerDue7d => 'Next 7 days';

  @override
  String get subTrackerDueNone => 'Any time';

  @override
  String get subTrackerEditTitle => 'Edit Subscription';

  @override
  String get subTrackerEditTooltip => 'Edit';

  @override
  String get subTrackerEmptyBody =>
      'Track your recurring payments in one place.';

  @override
  String get subTrackerEmptyBodyFiltered => 'Try adjusting your filters.';

  @override
  String get subTrackerEmptyBodyList =>
      'Add your first subscription to get started.';

  @override
  String get subTrackerEmptyExpensesBody =>
      'Add active subscriptions to see your spending history.';

  @override
  String get subTrackerEmptyExpensesTitle => 'No expense data yet';

  @override
  String get subTrackerErrorDashboard =>
      'Could not load subscriptions. Pull to refresh.';

  @override
  String get subTrackerErrorDetail => 'Could not load subscription. Try again.';

  @override
  String get subTrackerErrorExpenses => 'Could not load expenses. Try again.';

  @override
  String get subTrackerErrorInvalidNumber => 'Please enter a valid number';

  @override
  String get subTrackerErrorList => 'Could not load subscriptions. Try again.';

  @override
  String get subTrackerErrorRequired => 'Required field';

  @override
  String get subTrackerExpenses => 'Expenses';

  @override
  String get subTrackerExpensesTooltip => 'Expenses';

  @override
  String get subTrackerExportCsv => 'Export CSV';

  @override
  String get subTrackerExportFormat => 'Format';

  @override
  String get subTrackerExportJson => 'Export JSON';

  @override
  String get subTrackerExportPdf => 'Export PDF';

  @override
  String get subTrackerExportScope => 'Scope';

  @override
  String get subTrackerExportScopeAll => 'All (unbounded)';

  @override
  String get subTrackerExportScopeCurrent => 'Current view';

  @override
  String get subTrackerExportScopeSelected => 'Selected';

  @override
  String get subTrackerExportShare => 'Share file';

  @override
  String get subTrackerExportTitle => 'Export';

  @override
  String get subTrackerExportTooltip => 'Export';

  @override
  String get subTrackerFilterActive => 'Active';

  @override
  String get subTrackerFilterAll => 'All';

  @override
  String get subTrackerFilterByCategory => 'Filter by Category';

  @override
  String get subTrackerFilterByStatus => 'Filter by Status';

  @override
  String get subTrackerFilterCancelled => 'Cancelled';

  @override
  String get subTrackerFilterPaused => 'Paused';

  @override
  String get subTrackerFilterTooltip => 'Filter subscriptions';

  @override
  String get subTrackerGeneralInfo => 'General Information';

  @override
  String get subTrackerImportCommit => 'Commit import';

  @override
  String get subTrackerImportFieldRow => 'Field';

  @override
  String get subTrackerImportFileTooLarge => 'File exceeds 5 MB';

  @override
  String get subTrackerImportHeaderRow => 'CSV column';

  @override
  String get subTrackerImportPickFile => 'Pick CSV file';

  @override
  String get subTrackerImportPreview => 'Preview mapping';

  @override
  String subTrackerImportRowError(int row, String message) {
    return 'Row $row: $message';
  }

  @override
  String get subTrackerImportTitle => 'Import CSV';

  @override
  String get subTrackerInsightsHeader => 'Insights';

  @override
  String get subTrackerInsightsLabel => 'Insights';

  @override
  String get subTrackerLastMonthsChart => 'Last 12 months';

  @override
  String get subTrackerLastMonthTotal => 'Last Month';

  @override
  String get subTrackerListTooltip => 'All subscriptions';

  @override
  String get subTrackerLoadingDetail => 'Loading subscription...';

  @override
  String get subTrackerLoadingExpenses => 'Loading expenses...';

  @override
  String get subTrackerLoadingSubscriptions => 'Loading subscriptions...';

  @override
  String get subTrackerLogExpenseTooltip => 'Log as expense';

  @override
  String get subTrackerModule => 'Subscription Tracker';

  @override
  String get subTrackerMonthlyExpensesHeader => 'Monthly Expenses';

  @override
  String get subTrackerMonthlyHistory => 'Monthly History';

  @override
  String get subTrackerMonthlyTotal => 'Monthly Total';

  @override
  String get subTrackerName => 'Name';

  @override
  String get subTrackerNameHint => 'e.g. Netflix';

  @override
  String get subTrackerNameLabel => 'Subscription name';

  @override
  String get subTrackerNextBilling => 'Next Billing Date';

  @override
  String get subTrackerNextPaymentLabel => 'Next:';

  @override
  String get subTrackerNoMatchesBody => 'Try adjusting your search or filters.';

  @override
  String get subTrackerNoMatchesTitle => 'No subscriptions found';

  @override
  String get subTrackerNoResults => 'No matching subscriptions';

  @override
  String get subTrackerNoSubscriptions => 'No subscriptions found.';

  @override
  String get subTrackerNotes => 'Notes';

  @override
  String get subTrackerNotesOptional => 'Notes (optional)';

  @override
  String get subTrackerNoUpcoming => 'No upcoming renewals';

  @override
  String get subTrackerOpenTooltip => 'Open';

  @override
  String get subTrackerPause => 'Pause Subscription';

  @override
  String get subTrackerPauseCta => 'Pause subscription';

  @override
  String get subTrackerPauseError => 'Could not pause subscription. Try again.';

  @override
  String get subTrackerPauseSubtitle => 'Pausing stops billing reminders.';

  @override
  String get subTrackerPauseSuccess => 'Subscription paused';

  @override
  String get subTrackerPauseUntil => 'Pause Until';

  @override
  String get subTrackerPauseUntilToggle => 'Pause until a date';

  @override
  String get subTrackerPaymentHealthHeader => 'Payment Health';

  @override
  String get subTrackerPaymentMethod => 'Payment Method';

  @override
  String get subTrackerPeriod1y => '1 Year';

  @override
  String get subTrackerPeriod2y => '2 Years';

  @override
  String get subTrackerPeriod6m => '6 Months';

  @override
  String get subTrackerPerMonth => '/mo';

  @override
  String get subTrackerPerMonthFull => '/ month';

  @override
  String subTrackerPriceHistoryCurrency(String cycle, String currency) {
    return '$cycle • $currency';
  }

  @override
  String get subTrackerPriceHistoryHeader => 'Price History';

  @override
  String get subTrackerProvider => 'Provider';

  @override
  String get subTrackerProviderHint => 'e.g. Netflix Inc.';

  @override
  String get subTrackerProviderOptional => 'Provider (optional)';

  @override
  String get subTrackerReactivate => 'Reactivate';

  @override
  String get subTrackerReactivateButton => 'Reactivate Subscription';

  @override
  String get subTrackerReactivatedSuccess => 'Subscription reactivated';

  @override
  String subTrackerRenewalAmount(String amount) {
    return '$amount / month';
  }

  @override
  String subTrackerRenewalInDays(int days) {
    return 'Renewal in $days days';
  }

  @override
  String get subTrackerResume => 'Resume';

  @override
  String get subTrackerResumeButton => 'Resume Subscription';

  @override
  String get subTrackerResumeDate => 'Resume on';

  @override
  String get subTrackerResumedSuccess => 'Subscription resumed';

  @override
  String get subTrackerSavedCreate => 'Subscription added';

  @override
  String get subTrackerSavedEdit => 'Subscription updated';

  @override
  String get subTrackerSavedViewsApply => 'Apply';

  @override
  String get subTrackerSavedViewsSaveAs => 'Save current as…';

  @override
  String get subTrackerSavedViewsTitle => 'Saved Views';

  @override
  String get subTrackerSaveError => 'Could not save subscription. Try again.';

  @override
  String get subTrackerSaveSubscription => 'Save Subscription';

  @override
  String get subTrackerSearchHint => 'Search subscriptions...';

  @override
  String get subTrackerSortAmount => 'Amount';

  @override
  String get subTrackerSortBy => 'Sort by';

  @override
  String get subTrackerSortName => 'Name';

  @override
  String get subTrackerSortNextBilling => 'Next billing';

  @override
  String get subTrackerSpendByCategory => 'Spend by Category';

  @override
  String get subTrackerStartedAt => 'Started Date';

  @override
  String get subTrackerStatusActive => 'Active';

  @override
  String get subTrackerStatusCancelled => 'Cancelled';

  @override
  String get subTrackerStatusPaused => 'Paused';

  @override
  String get subTrackerSubscriptionsHeader => 'Subscriptions';

  @override
  String get subTrackerTagAdd => 'Add tag';

  @override
  String get subTrackerTags => 'Tags';

  @override
  String get subTrackerUpcoming => 'Upcoming Renewals';

  @override
  String get subTrackerUrl => 'Website URL';

  @override
  String get subTrackerUrlInvalid => 'URL must start with http:// or https://';

  @override
  String get subTrackerViewAll => 'View All';

  @override
  String get subTrackerViewMode => 'View Mode';

  @override
  String get subTrackerVisibilityHidden => 'Hidden';

  @override
  String get subTrackerVisibilityHome => 'Home';

  @override
  String get subTrackerVisibilityShared => 'Shared';

  @override
  String get subTrackerWidgetTitle => 'Subscriptions';

  @override
  String get subTrackerYearlyTotal => 'Yearly Total';

  @override
  String get suppliesAddItem => 'Add Supplies Item';

  @override
  String get suppliesCategoriesTitle => 'Supplies Categories';

  @override
  String get suppliesItemsTitle => 'Supplies Items';

  @override
  String get suppliesModule => 'Supplies';

  @override
  String get suppliesModuleDescription =>
      'Manage non-food consumables and household supplies';

  @override
  String get suppliesRestockAction => 'Restock';

  @override
  String get tabActivity => 'Activity';

  @override
  String get tabConditionHistory => 'Condition History';

  @override
  String get tabDetails => 'Details';

  @override
  String get tabLending => 'Lending';

  @override
  String get tabMaintenance => 'Maintenance';

  @override
  String get tagsMenuDelete => 'Delete tag';

  @override
  String get tagsMenuEdit => 'Edit tag';

  @override
  String tagsMoreActions(String name) {
    return 'More actions for $name';
  }

  @override
  String get tagsNewTag => 'New tag';

  @override
  String get templatesBadgeAuto => 'Auto';

  @override
  String get templatesBadgePaused => 'Paused';

  @override
  String templatesCardAccount(String name) {
    return '$name';
  }

  @override
  String templatesCardCategory(String name) {
    return '$name';
  }

  @override
  String templatesCardComment(String comment) {
    return '$comment';
  }

  @override
  String templatesCardRelated(String name) {
    return '→ $name';
  }

  @override
  String get templatesCardScheduleDaily => 'Every day';

  @override
  String templatesCardScheduleEveryN(int n) {
    return 'Every $n days';
  }

  @override
  String get templatesCardScheduleMonthly => 'Monthly';

  @override
  String templatesCardScheduleNext(String date) {
    return 'Next: $date';
  }

  @override
  String get templatesCardScheduleWeekly => 'Weekly';

  @override
  String get templatesCardScheduleYearly => 'Yearly';

  @override
  String get templatesCardTagsEmpty => 'No tags';

  @override
  String get templatesClearFilters => 'Clear filters';

  @override
  String get templatesCreateAction => 'Create template';

  @override
  String get templatesNewTemplate => 'New template';

  @override
  String get templatesUse => 'Use';

  @override
  String get templatesCreatedSnackbar => 'Template created';

  @override
  String get templatesCreateError => 'Could not create template. Try again.';

  @override
  String get templatesCreateItemAction => 'Create item';

  @override
  String get templatesCreateItemError =>
      'Could not create item from template. Try again.';

  @override
  String get templatesCreateTitle => 'Create template';

  @override
  String get templatesDeleteAction => 'Delete template';

  @override
  String get templatesDeleteConfirmAction => 'Delete template';

  @override
  String templatesDeleteConfirmBody(String name) {
    return '\"$name\" will be permanently removed.';
  }

  @override
  String get templatesDeleteConfirmCancel => 'Keep template';

  @override
  String get templatesDeleteConfirmTitle => 'Delete template?';

  @override
  String get templatesDeletedSnackbar => 'Template deleted';

  @override
  String get templatesDeleteError => 'Could not delete template. Try again.';

  @override
  String get templatesDuplicateAction => 'Duplicate template';

  @override
  String get templatesDuplicatedSnackbar => 'Template duplicated';

  @override
  String get templatesDuplicateError =>
      'Could not duplicate template. Try again.';

  @override
  String get templatesEditAction => 'Edit template';

  @override
  String get templatesEditTitle => 'Edit template';

  @override
  String get templatesEmptyBody =>
      'Templates appear here. Create one to reuse item configurations.';

  @override
  String get templatesEmptyTitle => 'No templates';

  @override
  String get templatesExportAction => 'Export';

  @override
  String templatesExportSnackbar(int count) {
    return 'Exported $count templates';
  }

  @override
  String get templatesFieldDescription => 'Description';

  @override
  String get templatesFieldName => 'Template name';

  @override
  String get templatesFieldNameRequired => 'Template name is required.';

  @override
  String get templatesFilterAll => 'All';

  @override
  String get templatesFilterExpense => 'Expense';

  @override
  String get templatesFilterIncome => 'Income';

  @override
  String get templatesFilterLabel => 'Filter';

  @override
  String get templatesFilterModifyBalance => 'Adjust balance';

  @override
  String get templatesFilterTransferIn => 'Transfer in';

  @override
  String get templatesFilterTransferOut => 'Transfer out';

  @override
  String get templatesImportAction => 'Import';

  @override
  String get templatesImportFailed => 'Import failed. Check the JSON format.';

  @override
  String get templatesImportInvalidJson => 'Invalid JSON file.';

  @override
  String templatesImportSuccess(int imported, int failed) {
    return 'Imported $imported templates, $failed failed.';
  }

  @override
  String templatesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get templatesItemCreatedSnackbar => 'Item created from template';

  @override
  String get templatesLoadError =>
      'Could not load templates. Pull down to retry.';

  @override
  String get templatesModule => 'Templates';

  @override
  String get templatesNoMatchBody =>
      'Adjust your search or filters to see more templates.';

  @override
  String get templatesNoMatchTitle => 'No templates match';

  @override
  String get templatesSaveAction => 'Save template';

  @override
  String get templatesSearchHint => 'Search templates';

  @override
  String get templatesSortAmount => 'Amount';

  @override
  String get templatesSortAsc => 'Ascending';

  @override
  String get templatesSortDesc => 'Descending';

  @override
  String get templatesSortLabel => 'Sort';

  @override
  String get templatesSortName => 'Name';

  @override
  String get templatesSortNextRun => 'Next run';

  @override
  String get templatesSortTransactionType => 'Type';

  @override
  String get templatesStatAutoExecute => 'Auto-execute';

  @override
  String get templatesStatNormal => 'Normal';

  @override
  String get templatesStatPaused => 'Paused';

  @override
  String get templatesStatScheduled => 'Scheduled';

  @override
  String get templatesStatTotal => 'Total';

  @override
  String get templatesTabNormal => 'Normal';

  @override
  String get templatesTabScheduled => 'Scheduled';

  @override
  String get templatesUpdatedSnackbar => 'Template updated';

  @override
  String get templatesUpdateError => 'Could not update template. Try again.';

  @override
  String get templatesFieldComment => 'Comment';

  @override
  String get templatesFieldTransactionType => 'Type';

  @override
  String get templatesFieldAmount => 'Amount';

  @override
  String get templatesFieldAmountRequired => 'Amount is required';

  @override
  String get templatesFieldAccount => 'Account';

  @override
  String get templatesFieldCategory => 'Category';

  @override
  String get templatesFieldRelatedAccount => 'Destination account';

  @override
  String get templatesFieldAutoExecute => 'Auto-execute';

  @override
  String get templatesFieldIsActive => 'Active';

  @override
  String get templatesFieldIsScheduled => 'Scheduled';

  @override
  String get templatesFieldScheduleType => 'Schedule type';

  @override
  String get templatesFieldInterval => 'Interval';

  @override
  String get templatesFieldEveryNHelper => 'Repeat every N days';

  @override
  String get templatesFieldDaysOfWeek => 'Days of week';

  @override
  String get templatesFieldDayOfMonth => 'Day of month';

  @override
  String get templatesFieldMonthAnchor => 'Month anchor';

  @override
  String get templatesFieldDayAnchor => 'Day anchor';

  @override
  String get templatesFieldTimezone => 'Timezone';

  @override
  String get templatesFieldStartDate => 'Start date (epoch ms)';

  @override
  String get templatesFieldEndDate => 'End date (epoch ms)';

  @override
  String get templatesFieldOccurrenceCount => 'Occurrence count';

  @override
  String get templatesFieldNextTime => 'Next run (epoch ms)';

  @override
  String get templatesFieldNextTimeRequired => 'Next run date is required';

  @override
  String get templatesFieldTagsTitle => 'Tags';

  @override
  String get templatesFieldTypeIncome => 'Income';

  @override
  String get templatesFieldTypeExpense => 'Expense';

  @override
  String get templatesFieldTypeTransfer => 'Transfer';

  @override
  String get templatesFieldTypeModifyBalance => 'Adjust balance';

  @override
  String get templatesFieldTypeDaily => 'Every day';

  @override
  String get templatesFieldTypeWeekly => 'Weekly';

  @override
  String get templatesFieldTypeMonthly => 'Monthly';

  @override
  String get templatesFieldTypeYearly => 'Yearly';

  @override
  String templatesFieldTypeEveryN(int n) {
    return 'Every $n days';
  }

  @override
  String get templatesErrorAmountMissing => 'Amount is required';

  @override
  String get templatesErrorAmountNumeric => 'Amount must be a number';

  @override
  String get templatesErrorAmountNegative => 'Amount cannot be negative';

  @override
  String get templatesErrorTransferDest => 'Destination account is required';

  @override
  String get templatesErrorTransferSame =>
      'Source and destination must be different';

  @override
  String get templatesErrorInterval => 'Interval must be a positive number';

  @override
  String get templatesFormPreview => 'Schedule preview';

  @override
  String get templatesWeekdayMon => 'Mon';

  @override
  String get templatesWeekdayTue => 'Tue';

  @override
  String get templatesWeekdayWed => 'Wed';

  @override
  String get templatesWeekdayThu => 'Thu';

  @override
  String get templatesWeekdayFri => 'Fri';

  @override
  String get templatesWeekdaySat => 'Sat';

  @override
  String get templatesWeekdaySun => 'Sun';

  @override
  String get templatesTagsUngrouped => 'Other';

  @override
  String templatesTagsSelectedCount(int n) {
    return '$n selected';
  }

  @override
  String get termsOfServiceLabel => 'Terms of Service';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLabel => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSystem => 'System';

  @override
  String get threeDPrintingModule => '3D Printing';

  @override
  String get toastModuleDisabled => 'Module disabled in Settings → Modules';

  @override
  String get toolsBackupExport => 'Export Backup';

  @override
  String get toolsBackupExportError => 'Backup export failed. Try again.';

  @override
  String get toolsBackupExportFailed => 'Backup export failed.';

  @override
  String get toolsBackupExporting => 'Exporting backup…';

  @override
  String get toolsBackupExportSuccess => 'Backup exported.';

  @override
  String get toolsBackupImport => 'Import Backup';

  @override
  String get toolsBackupImportCta => 'Import';

  @override
  String get toolsBackupImportError => 'Backup import failed. Try again.';

  @override
  String get toolsBackupImporting => 'Importing backup…';

  @override
  String get toolsBackupImportStrategy => 'Import strategy';

  @override
  String get toolsBackupImportSuccess => 'Backup imported.';

  @override
  String get toolsBackupSelectAll => 'Select All';

  @override
  String get toolsBackupSelectModules => 'Select modules to export';

  @override
  String get toolsBackupStrategyMerge => 'Merge (add new, keep existing)';

  @override
  String get toolsBackupStrategyReplace => 'Replace (overwrite existing)';

  @override
  String get toolsBackupStrategySkip => 'Skip duplicates';

  @override
  String get toolsContinue => 'Continue';

  @override
  String get toolsCsvImportSuccess => 'CSV file imported.';

  @override
  String get toolsDeselectAll => 'Deselect All';

  @override
  String get toolsExport => 'Export';

  @override
  String get toolsImportFailed => 'Import failed.';

  @override
  String get toolsImportStrategy => 'Import Strategy';

  @override
  String get toolsImportStrategyMerge => 'Merge — add new, keep existing';

  @override
  String get toolsImportStrategyReplace => 'Replace — overwrite all data';

  @override
  String get toolsImportStrategySkip => 'Skip duplicates — only add new';

  @override
  String get toolsOperationDone => 'Done.';

  @override
  String get toolsOperationFailed => 'Operation failed.';

  @override
  String get toolsSectionBackup => 'Backup';

  @override
  String get toolsSectionCsv => 'CSV Import / Export';

  @override
  String get toolsSectionDangerZone => 'Danger Zone';

  @override
  String get toolsSectionUtilities => 'Utilities';

  @override
  String get toolsSelectAll => 'Select All';

  @override
  String get toolsSelectModules => 'Select Modules';

  @override
  String get toolsTile => 'Tools';

  @override
  String get toolsTitle => 'Tools';

  @override
  String get toolsUtilityCreateThumbnails => 'Create Thumbnails';

  @override
  String get toolsUtilityEnsureAssetIds => 'Ensure Asset IDs';

  @override
  String get toolsUtilityError => 'Utility failed. Try again.';

  @override
  String get toolsUtilityRunning => 'Running…';

  @override
  String get toolsUtilitySetPrimaryPhotos => 'Set Primary Photos';

  @override
  String get toolsUtilitySuccess => 'Utility completed.';

  @override
  String get toolsUtilityZeroDatetimes => 'Zero Datetimes';

  @override
  String get toolsWipeBody =>
      'Permanently delete every item in this collection.';

  @override
  String get toolsWipeConfirm => 'Delete all items';

  @override
  String get toolsWipeConfirmLabel => 'Type DELETE to confirm';

  @override
  String get toolsWipeError => 'Wipe failed. Try again.';

  @override
  String get toolsWipeFailed => 'Wipe failed.';

  @override
  String get toolsWipeInventory => 'Inventory wiped.';

  @override
  String get toolsWipeSuccess => 'Inventory wiped.';

  @override
  String get toolsWipeTitle => 'Wipe Inventory';

  @override
  String get torchToggleSemanticOff => 'Turn flashlight off';

  @override
  String get torchToggleSemanticOn => 'Turn flashlight on';

  @override
  String totalItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String totalValue(String value) {
    return 'Total value: $value';
  }

  @override
  String get trashDeleteForever => 'Delete forever';

  @override
  String get trashDeleteForeverConfirm => 'Delete Forever';

  @override
  String get trashDeleteForeverConfirmBody =>
      'This item will be permanently deleted and cannot be recovered.';

  @override
  String get trashDeleteForeverConfirmTitle => 'Delete Forever?';

  @override
  String get trashDeleteForeverError => 'Could not delete item. Try again.';

  @override
  String get trashDeleteForeverSuccess => 'Item permanently deleted.';

  @override
  String get trashEmpty => 'Trash is empty.';

  @override
  String get trashEmptyHint => 'Deleted items appear here and can be restored.';

  @override
  String get trashLoadError => 'Could not load trash.';

  @override
  String get trashRestore => 'Restore';

  @override
  String get trashRestoreAll => 'Restore All';

  @override
  String get trashRestoreAllConfirm => 'Restore All';

  @override
  String get trashRestoreAllConfirmBody =>
      'All items in trash will be restored to inventory.';

  @override
  String get trashRestoreAllConfirmTitle => 'Restore All Items?';

  @override
  String get trashRestoreError => 'Could not restore item. Try again.';

  @override
  String get trashRestoreSuccess => 'Item restored.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String get trashRetry => 'Retry';

  @override
  String get trashTile => 'Trash';

  @override
  String get trashTitle => 'Trash';

  @override
  String get trashViewBin => 'View Trash';

  @override
  String get tryLoadingAgain => 'Try Loading Again';

  @override
  String get twoFactorBackendError =>
      'Hoomi could not verify that code. Check it and try again.';

  @override
  String get twoFactorCodeLabel => 'Authentication Code';

  @override
  String get twoFactorCodeRequired => 'Please enter your verification code';

  @override
  String get twoFactorLoading => 'Verifying code...';

  @override
  String get twoFactorSubtitle =>
      'Enter the 6-digit code from your authenticator app.';

  @override
  String get twoFactorTitle => 'Two-Factor Verification';

  @override
  String unreviewedConflictsBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unreviewed conflicts',
      one: '1 unreviewed conflict',
    );
    return '$_temp0';
  }

  @override
  String get updatedAt => 'Updated';

  @override
  String get updatePassword => 'Update Password';

  @override
  String get upgradeToUnlock => 'Upgrade to unlock';

  @override
  String get useAuthenticatorCode => 'Use Authenticator Code';

  @override
  String get useRecoveryCode => 'Use Recovery Code';

  @override
  String get utilities => 'Utilities';

  @override
  String get utilitiesAddContractCta => 'Add Contract';

  @override
  String get utilitiesAddContractTitle => 'Add Contract';

  @override
  String get utilitiesAddDeviceTooltip => 'Add device';

  @override
  String get utilitiesAddMeterTitle => 'Add Meter';

  @override
  String get utilitiesAddFirstReading => 'Add first reading';

  @override
  String get utilitiesAddFirstContract => 'Add first contract';

  @override
  String get utilitiesOnboardingSkip => 'Skip for now';

  @override
  String get utilitiesViewList => 'List view';

  @override
  String get utilitiesViewGrid => 'Grid view';

  @override
  String get utilitiesViewTable => 'Table view';

  @override
  String get utilitiesDashboardSubtitle =>
      'Monitor usage, costs, and connected meters.';

  @override
  String get utilitiesGlassReading => 'Reading';

  @override
  String utilitiesGlassAddReadingFor(String name) {
    return 'Add a reading for $name';
  }

  @override
  String utilitiesGlassCostSoFar(String cost) {
    return 'About $cost so far';
  }

  @override
  String utilitiesGlassChangeLess(int percent, String period) {
    return '$percent% less than $period';
  }

  @override
  String utilitiesGlassChangeMore(int percent, String period) {
    return '$percent% more than $period';
  }

  @override
  String utilitiesGlassChangeSame(String period) {
    return 'Same as $period';
  }

  @override
  String get utilitiesGlassPreviousPeriod => 'the previous period';

  @override
  String get utilitiesGlassUsedThisPeriod => 'Used this period';

  @override
  String get utilitiesGlassRecentMonths => 'Recent months';

  @override
  String get utilitiesGlassReadingSheetTitle => 'Add a meter reading';

  @override
  String get utilitiesGlassTakePhoto => 'Take a photo of the meter';

  @override
  String get utilitiesGlassOrType => 'Or type the number';

  @override
  String utilitiesGlassFoundInPhoto(String value) {
    return 'Found $value in the photo';
  }

  @override
  String get utilitiesGlassViewAllReadings => 'View all readings';

  @override
  String get utilitiesGlassReadingSaved => 'Reading saved';

  @override
  String get utilitiesGlassYourContract => 'Your contract';

  @override
  String utilitiesGlassPerUnit(String price, String unit) {
    return '$price per $unit';
  }

  @override
  String get utilitiesContractSectionBasicDescription =>
      'Identify the provider and contract.';

  @override
  String get utilitiesContractSectionBillingDescription =>
      'Choose how charges are calculated.';

  @override
  String get utilitiesContractSectionDatesDescription =>
      'Set the billing cycle and contract term.';

  @override
  String get utilitiesContractSectionRatesDescription =>
      'Enter prices, allowances, and standing charges.';

  @override
  String get utilitiesContractSectionOtherDescription =>
      'Add optional notes for this contract.';

  @override
  String get utilitiesPaymentDeleteTitle => 'Remove this payment?';

  @override
  String get utilitiesPaymentDeleteBody =>
      'This manual payment will be permanently removed.';

  @override
  String get utilitiesPrepaymentDeleteTitle => 'Remove this adjustment?';

  @override
  String get utilitiesPrepaymentDeleteBody =>
      'This prepayment adjustment will be permanently removed.';

  @override
  String get utilitiesContractCurrencyCodeHint => 'EUR';

  @override
  String utilitiesMetricSemantics(String label, String value) {
    return '$label: $value';
  }

  @override
  String get utilitiesMeterCreatedTitle => 'Meter created';

  @override
  String get utilitiesMeterCreatedBody =>
      'Add a first reading or contract to continue setup.';

  @override
  String get utilitiesAddMeterTooltip => 'Add meter';

  @override
  String get utilitiesAddReadingTitle => 'Add reading';

  @override
  String get utilitiesAddReadingTooltip => 'Add reading';

  @override
  String get utilitiesBillingModelAllowance => 'Allowance';

  @override
  String get utilitiesBillingModelAllowanceDesc =>
      'Fixed allowance with overage above the included units.';

  @override
  String get utilitiesBillingModelFlatRate => 'Flat rate';

  @override
  String get utilitiesBillingModelFlatRateDesc =>
      'Single flat price for the whole period.';

  @override
  String get utilitiesBillingModelPerUnit => 'Per unit';

  @override
  String get utilitiesBillingModelPerUnitDesc => 'Charge per unit consumed.';

  @override
  String utilitiesCardBalance(String value) {
    return 'Balance $value';
  }

  @override
  String get utilitiesCardBalanceOk => 'On track';

  @override
  String get utilitiesCardBalanceShortfall => 'Shortfall';

  @override
  String get utilitiesCardBalanceUnknown => '—';

  @override
  String get utilitiesCardBalanceWarning => 'Low';

  @override
  String utilitiesCardConsumed(String value, String unit) {
    return '$value $unit';
  }

  @override
  String utilitiesCardCostToDate(String value) {
    return 'Cost $value';
  }

  @override
  String get utilitiesCardLoadingStats => 'Loading stats…';

  @override
  String get utilitiesClearFilters => 'Clear filters';

  @override
  String get utilitiesClearSearchTooltip => 'Clear search';

  @override
  String get utilitiesColorPickerTitle => 'Pick a Color';

  @override
  String utilitiesComparisonDelta(Object percent) {
    return '$percent';
  }

  @override
  String get utilitiesContractActive => 'Active';

  @override
  String utilitiesContractActiveBadgeSemantics(
    String provider,
    String billingModel,
    String cycle,
  ) {
    return '$provider, $billingModel, $cycle, active';
  }

  @override
  String get utilitiesContractAllowanceAmount => 'Allowance';

  @override
  String get utilitiesContractAllowanceAmountRequired =>
      'Enter an allowance amount';

  @override
  String get utilitiesContractAllowanceHint =>
      'Units included in the contract (e.g. kWh, m³)';

  @override
  String get utilitiesContractAllowanceUnit => 'Unit';

  @override
  String utilitiesContractAllowanceWarnDesc(int percent) {
    return 'Warn when $percent% of the allowance is used.';
  }

  @override
  String get utilitiesContractAllowanceWarnPercent => 'Allowance warning %';

  @override
  String get utilitiesContractAutoRenew => 'Auto-renew';

  @override
  String get utilitiesContractAutoRenewHelp =>
      'Whether this contract renews automatically when it expires. Example: Check if it automatically extends for another year.';

  @override
  String get utilitiesContractBasePrice => 'Base price';

  @override
  String get utilitiesContractBasePriceDesc =>
      'Recurring base price for this contract.';

  @override
  String get utilitiesContractBasePriceHelp =>
      'The fixed basic cost applied for the billing cycle regardless of usage. Example: A fixed 10 USD per month base fee.';

  @override
  String get utilitiesContractBillingAnnual => 'Annual';

  @override
  String get utilitiesContractBillingCustom => 'Custom';

  @override
  String get utilitiesContractBillingCycle => 'Billing cycle';

  @override
  String get utilitiesContractBillingCycleRequired => 'Select a billing cycle';

  @override
  String get utilitiesContractBillingModel => 'Billing model';

  @override
  String get utilitiesContractBillingModelRequired => 'Select a billing model';

  @override
  String get utilitiesContractBillingMonthly => 'Monthly';

  @override
  String get utilitiesContractBillingQuarterly => 'Quarterly';

  @override
  String get utilitiesContractCancel => 'Cancel';

  @override
  String get utilitiesContractCostTierRules => 'Cost tier rules';

  @override
  String get utilitiesContractCurrency => 'Currency';

  @override
  String get utilitiesContractCurrencyChf => 'CHF — Swiss Franc';

  @override
  String get utilitiesContractCurrencyCustom => 'Other — enter a 3-letter code';

  @override
  String get utilitiesContractCurrencyEur => 'EUR — Euro';

  @override
  String get utilitiesContractCurrencyGbp => 'GBP — British Pound';

  @override
  String get utilitiesContractCurrencyHelp =>
      'The currency used for billing. Example: \'USD\' or \'EUR\'.';

  @override
  String get utilitiesContractCurrencyRequired => 'Enter a currency code';

  @override
  String get utilitiesContractCurrencyUsd => 'USD — US Dollar';

  @override
  String get utilitiesContractEndDate => 'End date';

  @override
  String get utilitiesContractEndDateInvalid =>
      'End date must be after the start date';

  @override
  String get utilitiesContractFieldHelpTitle => 'Help';

  @override
  String get utilitiesContractInactive => 'Inactive';

  @override
  String utilitiesContractInactiveBadgeSemantics(
    String provider,
    String billingModel,
    String cycle,
  ) {
    return '$provider, $billingModel, $cycle, inactive';
  }

  @override
  String get utilitiesContractIncludedUnits => 'Included units';

  @override
  String get utilitiesContractIncludedUnitsDesc =>
      'Units included before overage kicks in.';

  @override
  String get utilitiesContractIncludedUnitsHelp =>
      'The amount of usage already included in the base price for each billing cycle. Example: If your billing period is Annually, this might be 1000 kWh per year. If Monthly, 100 kWh per month.';

  @override
  String get utilitiesContractLoadError =>
      'Could not load contracts. Pull to refresh.';

  @override
  String get utilitiesContractNotes => 'Notes';

  @override
  String get utilitiesContractNotesHelp =>
      'Any additional information or reminders regarding this contract. Example: \'Call support before renewal to get a discount\'.';

  @override
  String get utilitiesContractNotesTooLong => 'Maximum 500 characters';

  @override
  String get utilitiesContractNumber => 'Contract number';

  @override
  String get utilitiesContractNumberHelp =>
      'Your account or contract number for this utility. Example: \'ACC-123456789\'.';

  @override
  String get utilitiesContractNumberTooLong => 'Maximum 64 characters';

  @override
  String get utilitiesContractOverageRate => 'Overage rate';

  @override
  String get utilitiesContractOverageRateHelp =>
      'The cost per unit applied only after you exceed the included units. Example: 0.20 per kWh after the first 100 kWh.';

  @override
  String get utilitiesContractPeriodKind => 'Billing period';

  @override
  String get utilitiesContractPeriodKindHelp =>
      'How often you are billed. Example: Monthly, Quarterly, or Annually.';

  @override
  String get utilitiesContractPeriodKindRequired => 'Select a billing period';

  @override
  String get utilitiesContractPeriodStart => 'Period start';

  @override
  String get utilitiesContractPeriodStartHelp =>
      'The date when this billing cycle starts. Example: If you are billed on the 15th of every month, pick the 15th.';

  @override
  String get utilitiesContractPeriodStartRequired =>
      'Select a period start date';

  @override
  String get utilitiesContractPrepayment => 'Prepayment';

  @override
  String get utilitiesContractPrepaymentCycle => 'Prepayment cycle';

  @override
  String get utilitiesContractPrepaymentCycleHelp =>
      'How often your prepayment is made. Example: Monthly or Quarterly.';

  @override
  String get utilitiesContractPrepaymentDesc =>
      'Installment amount (Abschlag) paid each cycle.';

  @override
  String get utilitiesContractPrepaymentHelp =>
      'The estimated amount you pay in advance each cycle. Example: 50 USD paid every month.';

  @override
  String get utilitiesContractProvider => 'Provider';

  @override
  String get utilitiesContractProviderHelp =>
      'The name of the company supplying this utility. Example: \'Pacific Gas & Electric\' or \'Vodafone\'.';

  @override
  String get utilitiesContractProviderRequired => 'Enter a provider name';

  @override
  String get utilitiesContractSave => 'Save';

  @override
  String get utilitiesContractSaveChanges => 'Save Changes';

  @override
  String get utilitiesContractSavedSuccess => 'Contract saved';

  @override
  String get utilitiesContractSaveError =>
      'Could not save contract. Try again.';

  @override
  String get utilitiesContractSaving => 'Saving…';

  @override
  String get utilitiesContractSearchEmpty => 'No contracts match your search';

  @override
  String get utilitiesContractSearchHint => 'Search by provider or number...';

  @override
  String get utilitiesContractSectionBasic => 'Basic Information';

  @override
  String get utilitiesContractSectionDates => 'Billing & Dates';

  @override
  String get utilitiesContractSectionOther => 'Other';

  @override
  String get utilitiesContractSectionRates => 'Rates & Allowances';

  @override
  String get utilitiesContractsEmpty => 'No contracts yet';

  @override
  String get utilitiesContractsEmptyBody =>
      'Add a contract to track rates, allowances, and standing charges for this meter.';

  @override
  String get utilitiesContractsEmptyInline =>
      'No contracts attached to this meter.';

  @override
  String get utilitiesContractsManageCta => 'Manage contracts';

  @override
  String get utilitiesContractsNoContractSelected =>
      'No contract selected — adjustments and payments are unavailable until you attach a contract.';

  @override
  String get utilitiesContractsRowLabel => 'Contracts';

  @override
  String get utilitiesContractsSectionTitle => 'Contracts';

  @override
  String get utilitiesContractStandingCharge => 'Standing charge';

  @override
  String get utilitiesContractStandingChargeCycle => 'Standing charge cycle';

  @override
  String get utilitiesContractStandingChargeCycleHelp =>
      'How often the standing charge is calculated. Example: Daily or Monthly.';

  @override
  String get utilitiesContractStandingChargeDesc =>
      'Recurring fixed fee charged by the provider.';

  @override
  String get utilitiesContractStandingChargeHelp =>
      'A fixed fee you pay just to have the service active, regardless of how much you actually use. It\'s like a basic subscription or connection fee for the meter. Example: A fixed charge of 0.50 per day or 15 per month.';

  @override
  String get utilitiesContractStandingChargeInvalid =>
      'Enter a non-negative standing charge';

  @override
  String get utilitiesContractStartDate => 'Start date';

  @override
  String get utilitiesContractsTitle => 'Contracts';

  @override
  String get utilitiesContractUnitRate => 'Unit rate';

  @override
  String get utilitiesContractUnitRateDesc =>
      'Cost per additional unit (above the allowance).';

  @override
  String get utilitiesContractUnitRateHelp =>
      'The cost per single unit of usage. Example: 0.15 per kWh.';

  @override
  String get utilitiesContractUpdatedSuccess => 'Contract updated';

  @override
  String get utilitiesContractValidFrom => 'Valid from';

  @override
  String get utilitiesContractValidFromFutureError => 'Cannot be in the future';

  @override
  String get utilitiesContractValidFromHelp =>
      'The date this contract becomes active. Example: The day your service was installed.';

  @override
  String get utilitiesContractValidFromRequired => 'Select a valid-from date';

  @override
  String get utilitiesContractValidUntil => 'Valid until';

  @override
  String get utilitiesContractValidUntilHelp =>
      'The date this contract expires. Example: Dec 31st, 2026. Leave empty if indefinite.';

  @override
  String get utilitiesContractValidUntilInPastError =>
      'Cannot be earlier than valid from';

  @override
  String get utilitiesCostBreakdownBase => 'Base';

  @override
  String get utilitiesCostBreakdownOverage => 'Overage';

  @override
  String get utilitiesCostBreakdownStanding => 'Standing';

  @override
  String get utilitiesCostBreakdownTotal => 'Total';

  @override
  String get utilitiesCostEngineConsumed => 'Consumed';

  @override
  String get utilitiesCostEngineCost => 'Cost';

  @override
  String utilitiesCostEngineDaysRemaining(int days) {
    return '~$days days remaining';
  }

  @override
  String get utilitiesCostEngineLoadError =>
      'Could not load cost engine. Pull to refresh.';

  @override
  String get utilitiesCostEnginePrepayBalance => 'Prepay balance';

  @override
  String get utilitiesCostEngineProjection => 'Projected';

  @override
  String get utilitiesCostEngineRowLabel => 'Cost engine';

  @override
  String get utilitiesCostEngineTitle => 'Cost engine';

  @override
  String get utilitiesCreateAddAnother => 'Create and add another';

  @override
  String get utilitiesCsvExportAction => 'Export CSV';

  @override
  String get utilitiesCsvExportError => 'Could not export CSV. Try again.';

  @override
  String get utilitiesCsvImportCancelAction => 'Cancel';

  @override
  String get utilitiesCsvImportDownloadTemplate => 'Download template';

  @override
  String get utilitiesCsvImportFailure => 'Could not import CSV. Try again.';

  @override
  String utilitiesCsvImportHeaderMissing(String columns) {
    return 'Header is missing required column(s): $columns';
  }

  @override
  String get utilitiesCsvImportHeaderValid => 'Header looks good';

  @override
  String get utilitiesCsvImportHint =>
      'Paste CSV with header row: readingAt,value,readingType,source,deviceId,note';

  @override
  String get utilitiesCsvImportParsing => 'Validating…';

  @override
  String get utilitiesCsvImportPasteLabel => 'Paste CSV';

  @override
  String get utilitiesCsvImportPreviewTitle => 'Preview (first 10 rows)';

  @override
  String get utilitiesCsvImportResultErrorsTitle => 'Errors';

  @override
  String utilitiesCsvImportResultFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failed rows',
      one: '1 failed row',
      zero: 'No failures',
    );
    return '$_temp0';
  }

  @override
  String utilitiesCsvImportResultImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows imported',
      one: '1 row imported',
      zero: 'No rows imported',
    );
    return '$_temp0';
  }

  @override
  String utilitiesCsvImportRowSummary(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total rows',
      one: '1 row',
      zero: 'No rows',
    );
    return '$_temp0';
  }

  @override
  String get utilitiesCsvImportSubmitAction => 'Import';

  @override
  String get utilitiesCsvImportSubmitting => 'Importing…';

  @override
  String get utilitiesCsvImportSuccess => 'Readings imported';

  @override
  String get utilitiesCsvImportTitle => 'Import CSV readings';

  @override
  String get utilitiesDeleteContractBody =>
      'This contract will be permanently removed.';

  @override
  String get utilitiesDeleteContractCancel => 'Keep contract';

  @override
  String get utilitiesDeleteContractConfirm => 'Delete contract';

  @override
  String get utilitiesDeleteContractError =>
      'Could not delete contract. Try again.';

  @override
  String get utilitiesDeleteContractTitle => 'Delete contract?';

  @override
  String get utilitiesDeleteDeviceBody =>
      'This device will be permanently removed.';

  @override
  String get utilitiesDeleteDeviceCancel => 'Keep device';

  @override
  String get utilitiesDeleteDeviceConfirm => 'Delete device';

  @override
  String get utilitiesDeleteDeviceError =>
      'Could not delete device. Try again.';

  @override
  String get utilitiesDeleteDeviceTitle => 'Delete device?';

  @override
  String get utilitiesDeleteMeterBody =>
      'This meter and all its readings, devices, and contracts will be permanently removed. This cannot be undone.';

  @override
  String get utilitiesDeleteMeterCancel => 'Keep meter';

  @override
  String get utilitiesDeleteMeterConfirm => 'Delete meter';

  @override
  String get utilitiesDeleteMeterError => 'Could not delete meter. Try again.';

  @override
  String get utilitiesDeleteMeterSuccess => 'Meter deleted';

  @override
  String get utilitiesDeleteMeterTooltip => 'Delete meter';

  @override
  String get utilitiesDetailLoading => 'Loading…';

  @override
  String get utilitiesDeviceActiveLabel => 'Active';

  @override
  String get utilitiesDeviceAddTitle => 'Add device';

  @override
  String get utilitiesDeviceExternalIdHint =>
      'Optional HomeAssistant entity id or similar';

  @override
  String get utilitiesDeviceExternalIdLabel => 'External ID';

  @override
  String get utilitiesDeviceNameHint => 'e.g. Fridge';

  @override
  String get utilitiesDeviceNameLabel => 'Name';

  @override
  String get utilitiesDeviceNameRequired => 'Enter a device name';

  @override
  String get utilitiesDeviceNotesHint =>
      'Anything worth remembering about this device';

  @override
  String get utilitiesDeviceNotesLabel => 'Notes (optional)';

  @override
  String get utilitiesDevicePowerHint => 'Typical power draw in watts';

  @override
  String get utilitiesDevicePowerLabel => 'Power (W)';

  @override
  String get utilitiesDeviceRenameTitle => 'Rename device';

  @override
  String get utilitiesDeviceSave => 'Save';

  @override
  String get utilitiesDeviceSaveError => 'Could not save device. Try again.';

  @override
  String get utilitiesDevicesEmpty => 'No devices yet';

  @override
  String get utilitiesDevicesEmptyBody =>
      'Add devices attached to this meter to track their power draw.';

  @override
  String get utilitiesDevicesEmptyInline =>
      'No devices yet — devices will appear once added.';

  @override
  String get utilitiesDevicesLoadError =>
      'Could not load devices. Pull to refresh.';

  @override
  String get utilitiesDevicesRowLabel => 'Devices';

  @override
  String get utilitiesDevicesSectionTitle => 'Devices';

  @override
  String get utilitiesDevicesTitle => 'Devices';

  @override
  String get utilitiesDownloadCsvAction => 'Download CSV';

  @override
  String get utilitiesEditContractTitle => 'Edit Contract';

  @override
  String get utilitiesEditMeterLabel => 'Edit';

  @override
  String get utilitiesEditMeterTitle => 'Edit Meter';

  @override
  String get utilitiesEditMeterTooltip => 'Edit meter';

  @override
  String get utilitiesEmptyBody =>
      'Add a meter to start tracking your electricity, gas, water, and heating usage.';

  @override
  String get utilitiesEmptyCta => 'Add Meter';

  @override
  String get utilitiesEmptyHeading => 'No meters yet';

  @override
  String get utilitiesErrorState =>
      'Could not load utilities. Pull to refresh.';

  @override
  String get utilitiesFilterByType => 'Filter by type';

  @override
  String get utilitiesFilterTooltip => 'Filter Utilities';

  @override
  String get utilitiesHaSectionTitle => 'Home Assistant';

  @override
  String get utilitiesIconOverrideHint => 'Emoji or icon key';

  @override
  String get utilitiesIconOverrideLabel => 'Icon Override';

  @override
  String get utilitiesImportCsvAction => 'Import CSV';

  @override
  String get utilitiesInlineAddAction => 'Add';

  @override
  String get utilitiesInlineAmountLabel => 'Amount';

  @override
  String get utilitiesInlineCancelAction => 'Cancel';

  @override
  String get utilitiesInlineDateLabel => 'Date';

  @override
  String get utilitiesInlineDeleteTooltip => 'Delete';

  @override
  String get utilitiesInlineEditTooltip => 'Edit';

  @override
  String get utilitiesInlineNoteLabel => 'Note';

  @override
  String get utilitiesLoadingMeters => 'Loading meters…';

  @override
  String utilitiesMeterCardSemantics(
    String meterName,
    String meterType,
    String meterUnit,
  ) {
    return '$meterName, $meterType, $meterUnit';
  }

  @override
  String get utilitiesMeterColorLabel => 'Meter Color';

  @override
  String get utilitiesMeterDeleteBody =>
      'This permanently removes the meter and all its readings, contracts, devices, prepayments, and payments.';

  @override
  String get utilitiesMeterEmojiPickerTitle => 'Pick an Emoji';

  @override
  String get utilitiesMeterHeaderDelete => 'Delete meter';

  @override
  String utilitiesMeterHeaderDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get utilitiesMeterIconDetailLabel => 'Type';

  @override
  String get utilitiesMeterIconHelp => 'Choose an icon or emoji for this meter';

  @override
  String get utilitiesMeterNameHint => 'e.g. Kitchen electricity';

  @override
  String get utilitiesMeterNameLabel => 'Name';

  @override
  String get utilitiesMeterNameRequired => 'Enter a meter name';

  @override
  String get utilitiesMeterNotesDetailLabel => 'Notes';

  @override
  String get utilitiesMeterNotesHint =>
      'Anything worth remembering about this meter';

  @override
  String get utilitiesMeterNotesLabel => 'Notes (optional)';

  @override
  String get utilitiesMeterNumberErrorLength =>
      'Meter number must be 64 characters or less';

  @override
  String get utilitiesMeterNumberHint => 'e.g. E-123456';

  @override
  String get utilitiesMeterNumberLabel => 'Meter number';

  @override
  String get utilitiesMeterPickerEmpty => 'No meters yet — add one first.';

  @override
  String get utilitiesMeterPickerTitle => 'Select a meter';

  @override
  String get utilitiesMeterSavedSuccess => 'Meter saved';

  @override
  String get utilitiesMeterSaveError => 'Could not save meter. Try again.';

  @override
  String get utilitiesMeterSelectColor => 'Select Color';

  @override
  String get utilitiesMeterSelectIcon => 'Select Icon';

  @override
  String get utilitiesMeterTypeRequired => 'Select a meter type';

  @override
  String get utilitiesMeterUnitDetailLabel => 'Unit';

  @override
  String get utilitiesMeterUnitHint => 'e.g. kWh, m³, L';

  @override
  String get utilitiesMeterUnitLabel => 'Unit';

  @override
  String get utilitiesMeterUnitRequired => 'Enter a unit';

  @override
  String get utilitiesMeterUpdatedSuccess => 'Meter updated';

  @override
  String get utilitiesNever => 'Never';

  @override
  String get utilitiesNoMatchesBody =>
      'Try clearing filters or adjusting your search.';

  @override
  String get utilitiesNoMatchesTitle => 'No matching meters';

  @override
  String get utilitiesPaymentAddCta => 'Add payment';

  @override
  String get utilitiesPaymentAddError => 'Could not add payment. Try again.';

  @override
  String get utilitiesPaymentDeleteError =>
      'Could not remove payment. Try again.';

  @override
  String get utilitiesPaymentDeleteSuccess => 'Payment removed';

  @override
  String get utilitiesPaymentEmptyInline => 'No manual payments yet.';

  @override
  String get utilitiesPaymentLogExpenseTooltip => 'Log as expense';

  @override
  String get utilitiesPaymentSectionTitle => 'Manual payments';

  @override
  String get utilitiesPaymentTotalLabel => 'Total';

  @override
  String get utilitiesPaymentUpdateError =>
      'Could not update payment. Try again.';

  @override
  String get utilitiesPrepaymentAddCta => 'Add adjustment';

  @override
  String get utilitiesPrepaymentAddError =>
      'Could not add adjustment. Try again.';

  @override
  String get utilitiesPrepaymentDeleteError =>
      'Could not remove adjustment. Try again.';

  @override
  String get utilitiesPrepaymentDeleteSuccess => 'Adjustment removed';

  @override
  String get utilitiesPrepaymentEmptyInline => 'No prepayment adjustments yet.';

  @override
  String get utilitiesPrepaymentSectionTitle => 'Prepayment adjustments';

  @override
  String get utilitiesPrepaymentUpdateError =>
      'Could not update adjustment. Try again.';

  @override
  String get utilitiesPriorPeriodStripTitle => 'vs prior period';

  @override
  String utilitiesReadingDeleteBody(String value, String date) {
    return 'Reading value $value on $date will be removed permanently.';
  }

  @override
  String get utilitiesReadingDeleteError =>
      'Could not delete reading. Try again.';

  @override
  String get utilitiesReadingDeleteSuccess => 'Reading deleted';

  @override
  String get utilitiesReadingDeleteTitle => 'Delete this reading?';

  @override
  String get utilitiesReadingEditError =>
      'Could not update reading. Try again.';

  @override
  String get utilitiesReadingEditTitle => 'Edit reading';

  @override
  String get utilitiesReadingMode => 'Mode';

  @override
  String get utilitiesReadingModeCumulative => 'Cumulative';

  @override
  String get utilitiesReadingModeDelta => 'Delta';

  @override
  String get utilitiesReadingNotes => 'Notes (optional)';

  @override
  String get utilitiesReadingNotesHint =>
      'Anything worth remembering about this reading';

  @override
  String get utilitiesReadingRowDeleteTooltip => 'Delete reading';

  @override
  String get utilitiesReadingRowEditTooltip => 'Edit reading';

  @override
  String get utilitiesReadingSave => 'Save reading';

  @override
  String get utilitiesReadingSaveChanges => 'Save changes';

  @override
  String get utilitiesReadingSaveError => 'Could not save reading. Try again.';

  @override
  String get utilitiesReadingsEmpty => 'No readings yet';

  @override
  String get utilitiesReadingsEmptyBody =>
      'Record your first reading to start tracking consumption for this meter.';

  @override
  String get utilitiesReadingsEmptyInline =>
      'No readings recorded yet for this meter.';

  @override
  String get utilitiesReadingsLoadError =>
      'Could not load readings. Pull to refresh.';

  @override
  String get utilitiesReadingsLoadingMore => 'Load more';

  @override
  String get utilitiesReadingSource => 'Source';

  @override
  String get utilitiesReadingSourceApi => 'API';

  @override
  String get utilitiesReadingSourceHomeAssistant => 'HomeAssistant';

  @override
  String get utilitiesReadingSourceImport => 'Import';

  @override
  String get utilitiesReadingSourceManual => 'Manual';

  @override
  String get utilitiesReadingsPageNext => 'Next';

  @override
  String get utilitiesReadingsPagePrev => 'Previous';

  @override
  String utilitiesReadingsPagination(Object page, Object pages) {
    return 'Page $page of $pages';
  }

  @override
  String get utilitiesReadingsRowLabel => 'Readings';

  @override
  String get utilitiesReadingsSectionTitle => 'Readings';

  @override
  String get utilitiesReadingsTitle => 'Readings';

  @override
  String get utilitiesReadingTimestamp => 'Date & time';

  @override
  String get utilitiesReadingValue => 'Value';

  @override
  String get utilitiesReadingValueHint => '0.00';

  @override
  String get utilitiesReadingScan => 'Scan meter with camera';

  @override
  String get utilitiesReadingScanNone =>
      'No number found in the photo. Type the value instead.';

  @override
  String get utilitiesReadingValueRequired => 'Enter a value';

  @override
  String get utilitiesRefreshAction => 'Refresh Utilities';

  @override
  String get utilitiesRefreshError => 'Could not refresh utilities. Try again.';

  @override
  String get utilitiesSaveChanges => 'Save Changes';

  @override
  String get utilitiesSaveMeter => 'Add Meter';

  @override
  String get utilitiesSearchHint => 'Search meters';

  @override
  String get utilitiesSectionElectricity => 'Electricity';

  @override
  String get utilitiesSectionGas => 'Gas';

  @override
  String get utilitiesSectionHeating => 'Heating';

  @override
  String get utilitiesSectionOther => 'Other';

  @override
  String get utilitiesSectionWater => 'Water';

  @override
  String get utilitiesSortAscending => 'Ascending';

  @override
  String get utilitiesSortBy => 'Sort Utilities';

  @override
  String get utilitiesStandingChargeCycleDaily => 'Daily';

  @override
  String get utilitiesStandingChargeCycleNone => 'None';

  @override
  String utilitiesStatsAnomaliesBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anomalies',
      one: '1 anomaly',
      zero: 'No anomalies',
    );
    return '$_temp0';
  }

  @override
  String get utilitiesStatsAnomaliesHeading => 'Anomalies';

  @override
  String get utilitiesStatsAnomalyPlusMinus => '±';

  @override
  String get utilitiesStatsAnomalySigma => 'σ';

  @override
  String get utilitiesStatsAverageBucket => 'Average per bucket';

  @override
  String get utilitiesStatsBalanceTile => 'Prepayment balance';

  @override
  String utilitiesStatsBucketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buckets',
      one: '1 bucket',
      zero: 'No buckets',
    );
    return '$_temp0';
  }

  @override
  String get utilitiesStatsComparePrior => 'Compare to prior period';

  @override
  String get utilitiesStatsConsumedTile => 'Consumed';

  @override
  String get utilitiesStatsCustomApply => 'Apply';

  @override
  String get utilitiesStatsCustomFrom => 'From';

  @override
  String get utilitiesStatsCustomInvalid =>
      'From must be before To and not in the future';

  @override
  String get utilitiesStatsCustomRangeTitle => 'Custom date range';

  @override
  String get utilitiesStatsCustomTo => 'To';

  @override
  String get utilitiesStatsDeltaConsumption => 'Consumption vs prior';

  @override
  String get utilitiesStatsDeltaCost => 'Cost vs prior';

  @override
  String get utilitiesStatsDeviceBreakdown => 'Device breakdown';

  @override
  String get utilitiesStatsEmpty => 'No readings in this period';

  @override
  String get utilitiesStatsFilterTitle => 'Chart Settings';

  @override
  String get utilitiesStatsGranularityAuto => 'Auto';

  @override
  String get utilitiesStatsGranularityDay => 'Day';

  @override
  String utilitiesStatsGranularityLabel(String value) {
    return 'Granularity: $value';
  }

  @override
  String get utilitiesStatsGranularityMonth => 'Month';

  @override
  String get utilitiesStatsGranularityQuarter => 'Quarter';

  @override
  String get utilitiesStatsGranularityWeek => 'Week';

  @override
  String get utilitiesStatsGranularityYear => 'Year';

  @override
  String get utilitiesStatsInstructionCompare =>
      'Enable \'Compare to prior period\' to see how your current consumption and costs stack up against the preceding date range.';

  @override
  String get utilitiesStatsInstructionCost =>
      'Enable \'Show cost\' to display your estimated monetary cost alongside your consumption usage.';

  @override
  String get utilitiesStatsInstructionCumulative =>
      'Show a running total that always goes up, instead of delta spikes.';

  @override
  String get utilitiesStatsInstructionGranularity =>
      'Configure your chart\'s period and data grouping (granularity). Adjusting granularity changes how the data is grouped (e.g. daily vs monthly bars).';

  @override
  String get utilitiesStatsIsCumulative => 'Cumulative Chart';

  @override
  String get utilitiesStatsLoadError => 'Could not load meter stats.';

  @override
  String get utilitiesStatsMtdCostTile => 'MTD cost';

  @override
  String get utilitiesStatsNoAnomalies =>
      'No anomalies detected in this period';

  @override
  String get utilitiesStatsNoDevices => 'No device breakdown available';

  @override
  String utilitiesStatsPeakOn(String value, String date) {
    return 'Peak: $value on $date';
  }

  @override
  String get utilitiesStatsPeakUsage => 'Peak usage';

  @override
  String get utilitiesStatsPeriod1d => '1D';

  @override
  String get utilitiesStatsPeriod1m => '1M';

  @override
  String get utilitiesStatsPeriod1y => '1Y';

  @override
  String get utilitiesStatsPeriod3m => '3M';

  @override
  String get utilitiesStatsPeriod7d => '7D';

  @override
  String get utilitiesStatsPeriodCustom => 'Custom';

  @override
  String get utilitiesStatsPeriodMax => 'Max';

  @override
  String utilitiesStatsPeriodTabSemantics(String label) {
    return '$label period';
  }

  @override
  String get utilitiesStatsPeriodTabsSemantics => 'Period selector';

  @override
  String get utilitiesStatsPeriodYear => 'Year';

  @override
  String get utilitiesStatsPrepaidTile => 'Prepaid-to-date';

  @override
  String get utilitiesStatsProjectionTile => 'Projected settlement';

  @override
  String get utilitiesStatsRowLabel => 'Stats';

  @override
  String get utilitiesStatsSectionTitle => 'Stats';

  @override
  String get utilitiesStatsShowCost => 'Show cost';

  @override
  String get utilitiesStatsTitle => 'Stats';

  @override
  String get utilitiesStatsTotalUsage => 'Total usage';

  @override
  String get utilitiesTableBalance => 'Balance';

  @override
  String get utilitiesTableConsumed => 'Consumed';

  @override
  String get utilitiesTableCost => 'Cost';

  @override
  String get utilitiesTitle => 'Utilities';

  @override
  String get utilitiesTypeElectricity => 'Electricity';

  @override
  String get utilitiesTypeGas => 'Gas';

  @override
  String get utilitiesTypeHeat => 'Heat';

  @override
  String get utilitiesTypeHeating => 'Heating';

  @override
  String utilitiesTypeIconSemantics(String meterType) {
    return '$meterType meter';
  }

  @override
  String get utilitiesTypeLabel => 'Type';

  @override
  String get utilitiesTypeOther => 'Other';

  @override
  String get utilitiesTypeSolar => 'Solar';

  @override
  String get utilitiesTypeWater => 'Water';

  @override
  String get utilitiesUsageSectionTitle => 'Usage';

  @override
  String get utilitiesWidgetBreakdownTitle => 'Cost Breakdown';

  @override
  String get utilitiesWidgetFresh => 'Fresh';

  @override
  String get utilitiesWidgetHealthTitle => 'Ingestion Health';

  @override
  String get utilitiesWidgetLastReading => 'Last reading';

  @override
  String get utilitiesWidgetNoData => 'No data';

  @override
  String get utilitiesWidgetSectionHeader => 'Utilities';

  @override
  String get utilitiesWidgetStale => 'Stale > 24h';

  @override
  String get utilitiesWidgetSummaryTitle => 'Multi-Meter Summary';

  @override
  String get utilitiesWidgetTrendTitle => 'Consumption Trend';

  @override
  String get verifyCode => 'Verify Code';

  @override
  String get verifyLoginCode => 'Verify Login Code';

  @override
  String get viewAllFoodItems => 'View all food items';

  @override
  String get wardrobeModule => 'Wardrobe';

  @override
  String get wardrobeHomeSubtitle =>
      'Track what you own, what you\'re wearing, and what\'s on loan.';

  @override
  String get wardrobeHomeStatusHeading => 'Wardrobe overview';

  @override
  String get wardrobeHomeStatusBody =>
      'This is your Wardrobe home. Use the quick actions and destinations below to get around — the full item, look, and calendar workflows arrive in upcoming phases.';

  @override
  String get wardrobeReadOnlyNotice =>
      'You have read-only access to Wardrobe in this group. Ask an owner for edit access.';

  @override
  String get wardrobeAddItemAction => 'Add Item';

  @override
  String get wardrobeEditItemTitle => 'Edit Item';

  @override
  String get wardrobeItemDetailTitle => 'Item';

  @override
  String get wardrobeTodayAction => 'Today';

  @override
  String get wardrobeLooksAction => 'Looks';

  @override
  String get wardrobeLookDetailTitle => 'Look';

  @override
  String get wardrobeLookEditTitle => 'Edit Look';

  @override
  String get wardrobeCalendarAction => 'Calendar';

  @override
  String get wardrobeLendingAction => 'Lending';

  @override
  String get wardrobeReportsAction => 'Reports';

  @override
  String get wardrobeDestinationsHeading => 'Browse Wardrobe';

  @override
  String get wardrobeItemsDestinationLabel => 'Items';

  @override
  String get wardrobeItemsDestinationSubtitle =>
      'Add your first item — full browsing arrives in a later phase.';

  @override
  String get wardrobeLooksDestinationSubtitle =>
      'Plan outfits from the items you own.';

  @override
  String get wardrobeCalendarDestinationSubtitle =>
      'See what you planned to wear, by day.';

  @override
  String get wardrobeLendingDestinationSubtitle =>
      'Track items you lent out or borrowed.';

  @override
  String get wardrobeReportsDestinationSubtitle =>
      'Keep, repair, sell, donate, replace, or buy — at a glance.';

  @override
  String wardrobeItemCountLabel(int count) {
    return '$count items in your wardrobe';
  }

  @override
  String wardrobeTodayWornCountLabel(int count) {
    return '$count worn today';
  }

  @override
  String get wardrobeDashboardLoadError =>
      'Couldn\'t load your wardrobe overview';

  @override
  String get wardrobeYourItemsHeading => 'Your items';

  @override
  String wardrobeUnknownLocationBannerTitle(int count) {
    return '$count items need a location';
  }

  @override
  String get wardrobeUnknownLocationBannerBody =>
      'Some of your items don\'t have a place yet.';

  @override
  String get wardrobeUnknownLocationResolveAction => 'Resolve';

  @override
  String get wardrobeItemsEmptyTitle => 'No items yet';

  @override
  String get wardrobeItemsEmptyBody =>
      'Add your first item to start tracking your wardrobe.';

  @override
  String get wardrobeItemsFilteredEmptyTitle => 'No items match this filter';

  @override
  String get wardrobeItemsFilteredEmptyBody =>
      'Try a different type filter, or clear it to see everything.';

  @override
  String get wardrobeItemsLoadError => 'Couldn\'t load your items';

  @override
  String get wardrobeSearchLabel => 'Search items';

  @override
  String get wardrobeSearchHint => 'Search by name, type, or color';

  @override
  String get wardrobeSearchClearTooltip => 'Clear search';

  @override
  String get wardrobeSearchNoResultsTitle => 'No matches';

  @override
  String get wardrobeSearchNoResultsBody => 'Try a different search term.';

  @override
  String get wardrobeSearchLoadError => 'Search failed';

  @override
  String get wardrobeSearchLoadMore => 'Load more';

  @override
  String get wardrobeFilterAllTypes => 'All types';

  @override
  String get wardrobeViewList => 'List';

  @override
  String get wardrobeViewGrid => 'Grid';

  @override
  String get wardrobeViewTable => 'Table';

  @override
  String get wardrobeSavedViewsHeading => 'Saved views';

  @override
  String get wardrobeSavedViewSaveCurrentAction => 'Save current search';

  @override
  String get wardrobeSavedViewNameLabel => 'View name';

  @override
  String get wardrobeSavedViewNameRequired => 'Enter a name for this view';

  @override
  String get wardrobeSavedViewSaveSuccess => 'Saved view created';

  @override
  String get wardrobeSavedViewSaveError => 'Couldn\'t save this view';

  @override
  String get wardrobeSavedViewDeleteTitle => 'Delete saved view?';

  @override
  String get wardrobeSavedViewDeleteBody =>
      'This removes the saved view. It does not delete any items.';

  @override
  String get wardrobeSavedViewDeleteSuccess => 'Saved view deleted';

  @override
  String get wardrobeSavedViewDeleteError => 'Couldn\'t delete this saved view';

  @override
  String get wardrobeSavedViewApplyError => 'Couldn\'t open this saved view';

  @override
  String get wardrobeSavedViewClearTooltip => 'Clear this saved view';

  @override
  String get wardrobeSavedViewEmptyBody =>
      'No saved views yet. Save your current search or filter to find it again quickly.';

  @override
  String get wardrobeSavedViewPinTooltip => 'Pin to the top';

  @override
  String get wardrobeSavedViewUnpinTooltip => 'Unpin';

  @override
  String get wardrobeSavedViewBuiltinBadge => 'Built-in';

  @override
  String get wardrobeSavedViewRenameTitle => 'Rename saved view';

  @override
  String get wardrobeToolsMenuTooltip => 'Wardrobe tools';

  @override
  String get wardrobeDeleteItemTitle => 'Delete this item?';

  @override
  String get wardrobeDeleteItemBody =>
      'This removes the item from your active wardrobe. Its history is preserved.';

  @override
  String get wardrobeDeleteItemSuccess => 'Item deleted';

  @override
  String get wardrobeDeleteItemError => 'Couldn\'t delete this item';

  @override
  String get wardrobeBulkMoveAction => 'Move';

  @override
  String get wardrobeBulkDeleteAction => 'Delete';

  @override
  String wardrobeBulkMoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Move $count items',
      one: 'Move 1 item',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count items?',
      one: 'Delete 1 item?',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkActionSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items updated',
      one: '1 item updated',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkActionPartial(int applied, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      applied,
      locale: localeName,
      other: '$applied items updated',
      one: '1 item updated',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped skipped',
      one: '1 skipped',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get wardrobeBulkActionError => 'Couldn\'t complete that action';

  @override
  String get wardrobeBulkUndoAction => 'Undo';

  @override
  String get wardrobeBulkUndoSuccess => 'Undone';

  @override
  String get wardrobeRefreshError => 'Couldn\'t refresh your wardrobe';

  @override
  String get wardrobeTypeClothing => 'Clothing';

  @override
  String get wardrobeTypeShoes => 'Shoes';

  @override
  String get wardrobeTypeAccessory => 'Accessory';

  @override
  String get wardrobeTypeWatch => 'Watch';

  @override
  String get wardrobeTypeBag => 'Bag';

  @override
  String get wardrobeTypeJewelry => 'Jewelry';

  @override
  String get wardrobeTypePerfume => 'Perfume';

  @override
  String get wardrobeFormNameLabel => 'Name';

  @override
  String get wardrobeFormIdentitySectionBody =>
      'Required details that identify this item.';

  @override
  String get wardrobeFormNameRequired => 'Name is required';

  @override
  String get wardrobeFormDescriptionLabel => 'Description';

  @override
  String get wardrobeFormTypeLabel => 'Type';

  @override
  String get wardrobeFormTypeRequired => 'Select a type';

  @override
  String get wardrobeFormAttributesSectionTitle => 'Attributes';

  @override
  String get wardrobeFormAttributesSectionBody =>
      'Optional details about this item.';

  @override
  String get wardrobeFormCategoryLabel => 'Category';

  @override
  String get wardrobeFormPrimaryColorLabel => 'Primary color';

  @override
  String get wardrobeFormSecondaryColorsLabel =>
      'Secondary colors (comma separated)';

  @override
  String get wardrobeFormPatternLabel => 'Pattern';

  @override
  String get wardrobeFormMaterialsLabel => 'Materials (comma separated)';

  @override
  String get wardrobeFormSizeLabelLabel => 'Size';

  @override
  String get wardrobeFormSizeSystemLabel => 'Size system';

  @override
  String get wardrobeFormFitLabel => 'Fit';

  @override
  String get wardrobeFormUsageFrequencyLabel => 'Usage frequency';

  @override
  String get wardrobeFormSeasonsLabel => 'Seasons (comma separated)';

  @override
  String get wardrobeFormOccasionsLabel => 'Occasions (comma separated)';

  @override
  String get wardrobeFormStyleTagsLabel => 'Style tags (comma separated)';

  @override
  String get wardrobeFormPurchaseSectionTitle => 'Purchase & warranty';

  @override
  String get wardrobeFormPurchaseSectionBody =>
      'Optional — add these once you know the purchase details.';

  @override
  String get wardrobeFormPurchaseDateLabel => 'Purchase date';

  @override
  String get wardrobeFormPriceLabel => 'Price';

  @override
  String get wardrobeFormCurrencyLabel => 'Currency';

  @override
  String get wardrobeFormStoreLabel => 'Store';

  @override
  String get wardrobeFormOrderNumberLabel => 'Order number';

  @override
  String get wardrobeFormReturnDeadlineLabel => 'Return deadline';

  @override
  String get wardrobeFormWarrantyExpiresLabel => 'Warranty expires';

  @override
  String get wardrobeFormDateNotSet => 'Not set';

  @override
  String get wardrobeFormClearDate => 'Clear date';

  @override
  String get wardrobeCreateTitle => 'Add item';

  @override
  String get wardrobeCreateSubmit => 'Add item';

  @override
  String get wardrobeSaveChanges => 'Save changes';

  @override
  String get wardrobeCreateSuccess => 'Item added';

  @override
  String get wardrobeCreateError => 'Couldn\'t add this item';

  @override
  String get wardrobeUpdateSuccess => 'Item updated';

  @override
  String get wardrobeUpdateError => 'Couldn\'t save changes';

  @override
  String get wardrobeDetailLoading => 'Loading item…';

  @override
  String get wardrobeDetailNotFoundTitle => 'Item not found';

  @override
  String get wardrobeDetailNotFoundBody =>
      'This item may have been deleted or is unavailable.';

  @override
  String get wardrobeDetailForbiddenTitle => 'You can\'t view this item';

  @override
  String get wardrobeDetailForbiddenBody =>
      'You don\'t have access to this item in the current group.';

  @override
  String get wardrobeDetailErrorTitle => 'Couldn\'t load this item';

  @override
  String get wardrobeDetailGoBack => 'Go back';

  @override
  String get wardrobeDetailEditTooltip => 'Edit item';

  @override
  String get wardrobeDetailDeleteTooltip => 'Delete item';

  @override
  String get wardrobeDetailAttributesSection => 'Attributes';

  @override
  String get wardrobeDetailPurchaseSection => 'Purchase';

  @override
  String get wardrobeDetailNoPurchase => 'No purchase details recorded';

  @override
  String get wardrobeDetailLocationSection => 'Location';

  @override
  String get wardrobeDetailLocationUnplaced => 'Not placed yet';

  @override
  String get wardrobeDetailLocationPlaceAction => 'Place item';

  @override
  String get wardrobeDetailLocationMoveAction => 'Move item';

  @override
  String get wardrobeDetailLocationNote => 'Note';

  @override
  String get wardrobeDetailPhotosSection => 'Photos';

  @override
  String get wardrobeDetailPhotosAddAction => 'Add photo';

  @override
  String get wardrobeDetailPhotoSourceCamera => 'Take photo';

  @override
  String get wardrobeDetailPhotoSourceGallery => 'Choose from gallery';

  @override
  String get wardrobeDetailPhotosEmpty => 'No photos yet';

  @override
  String get wardrobeDetailPhotosStorageNotice =>
      'Uploaded photos aren\'t viewable yet — this environment\'s backend doesn\'t store image files.';

  @override
  String get wardrobeDetailPhotoCover => 'Cover';

  @override
  String get wardrobeDetailPhotoSetCover => 'Set as cover';

  @override
  String get wardrobeDetailPhotoDelete => 'Delete photo';

  @override
  String get wardrobeDetailPhotoDeleteTitle => 'Delete this photo?';

  @override
  String get wardrobeDetailPhotoDeleteBody =>
      'This permanently removes the photo.';

  @override
  String get wardrobeDetailPhotoUploadSuccess => 'Photo uploaded';

  @override
  String get wardrobeDetailPhotoUploadError => 'Couldn\'t upload this photo';

  @override
  String get wardrobeDetailPhotoUpdateError => 'Couldn\'t update this photo';

  @override
  String get wardrobeDetailPhotoDeleteSuccess => 'Photo deleted';

  @override
  String get wardrobeDetailPhotoDeleteError => 'Couldn\'t delete this photo';

  @override
  String get wardrobeDetailPhotoPrivateLabel => 'Private';

  @override
  String get wardrobeDetailPhotoExportableLabel => 'Exportable';

  @override
  String get wardrobeDetailPhotoAiShareableLabel => 'AI shareable';

  @override
  String get wardrobeDetailPhotoTypeLabel => 'Photo type';

  @override
  String get wardrobeDetailPhotoCutoutSave => 'Save cutout';

  @override
  String get wardrobeDetailPhotoCutoutDiscard => 'Discard cutout';

  @override
  String get wardrobeDetailPhotoCutoutSaveError => 'Couldn\'t save the cutout';

  @override
  String get wardrobeDetailPhotoCutoutDiscardError =>
      'Couldn\'t discard the cutout';

  @override
  String get wardrobeDetailTimelineSection => 'Status & timeline';

  @override
  String get wardrobeDetailChangeStatusAction => 'Change status';

  @override
  String get wardrobeDetailStatusChangeSuccess => 'Status updated';

  @override
  String get wardrobeDetailStatusChangeError => 'Couldn\'t update status';

  @override
  String get wardrobeDetailNoTimelineEvents => 'No status history yet';

  @override
  String get wardrobeDetailWearSection => 'Wear';

  @override
  String get wardrobeDetailLogWearAction => 'Log wear';

  @override
  String wardrobeDetailWearTodayCount(int count) {
    return '$count times today';
  }

  @override
  String get wardrobeDetailWearLogSuccess => 'Wear logged';

  @override
  String get wardrobeDetailWearLogIdempotent => 'Already logged for today';

  @override
  String get wardrobeDetailWearLogError => 'Couldn\'t log wear';

  @override
  String get wardrobeDetailCostPerWearSection => 'Cost per wear';

  @override
  String get wardrobeDetailCostPerWearUnavailable => 'Not enough data yet';

  @override
  String get wardrobeDetailMoveSheetTitle => 'Place / move item';

  @override
  String get wardrobeDetailMoveLocationOption => 'Specific location';

  @override
  String get wardrobeDetailMovePseudoNone => 'No specific location';

  @override
  String get wardrobeDetailMovePseudoLaundry => 'Laundry basket';

  @override
  String get wardrobeDetailMovePseudoLentOut => 'Lent out';

  @override
  String get wardrobeDetailMovePseudoForSale => 'For sale';

  @override
  String get wardrobeDetailMovePseudoDryCleaner => 'Dry cleaner';

  @override
  String get wardrobeDetailMovePseudoTailor => 'Tailor';

  @override
  String get wardrobeDetailMovePseudoInRepair => 'In repair';

  @override
  String get wardrobeDetailMovePseudoArchived => 'Archived';

  @override
  String get wardrobeDetailMovePseudoOther => 'Other';

  @override
  String get wardrobeDetailMoveNoteLabel => 'Note';

  @override
  String get wardrobeDetailMoveNoteRequired => 'Add a short note for \"Other\"';

  @override
  String get wardrobeDetailMoveSubmit => 'Save location';

  @override
  String get wardrobeDetailMoveSuccess => 'Location updated';

  @override
  String get wardrobeDetailMoveError => 'Couldn\'t update location';

  @override
  String get wardrobeQueuedOffline =>
      'No connection — saved, will sync automatically';

  @override
  String get savedOfflineWillSync =>
      'Saved offline — will sync when you\'re back online';

  @override
  String get wardrobeDetailWearOccasionLabel => 'Occasion';

  @override
  String get wardrobeDetailWearNotesLabel => 'Notes';

  @override
  String get wardrobeDetailWearRatingLabel => 'Rating (1-5)';

  @override
  String get wardrobeTodayEmptyTitle => 'Nothing logged yet';

  @override
  String get wardrobeTodayEmptyBody =>
      'Items you wear today will show up here.';

  @override
  String get wardrobeTodayLoadError => 'Couldn\'t load today\'s wear';

  @override
  String wardrobeTodayLastWorn(String date) {
    return 'Last worn $date';
  }

  @override
  String wardrobeTodayWornLifetimeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Worn $count times',
      one: 'Worn 1 time',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTodayWearAction => 'Wore it';

  @override
  String get wardrobeTodayLaundryAction => 'To laundry';

  @override
  String get wardrobeTodaySnapPhotoAction => 'Snap photo';

  @override
  String get wardrobeDetailCareSection => 'Care & maintenance';

  @override
  String get wardrobeDetailLendingSection => 'Lending';

  @override
  String get wardrobeDetailRulesSection => 'Rules affecting this item';

  @override
  String get wardrobeCareInstructionsHeading => 'Care instructions';

  @override
  String get wardrobeCareEditAction => 'Edit care';

  @override
  String get wardrobeCareSetUpAction => 'Set up care';

  @override
  String get wardrobeCareNotSetUp => 'No care instructions set up yet';

  @override
  String get wardrobeCareSaveSuccess => 'Care instructions saved';

  @override
  String get wardrobeCareSaveError => 'Couldn\'t save care instructions';

  @override
  String get wardrobeWashHistoryHeading => 'Wash history';

  @override
  String get wardrobeWashLogAction => 'Log wash';

  @override
  String get wardrobeWashRequiresCareNotice =>
      'Set up care instructions first to log a wash';

  @override
  String get wardrobeWashHistoryEmpty => 'No wash history yet';

  @override
  String get wardrobeWashLogSuccess => 'Wash logged';

  @override
  String get wardrobeWashLogError => 'Couldn\'t log this wash';

  @override
  String get wardrobeWashNotesLabel => 'Notes';

  @override
  String get wardrobeDamageNotesHeading => 'Damage notes';

  @override
  String get wardrobeDamageLogAction => 'Log damage';

  @override
  String get wardrobeDamageNotesEmpty => 'No damage notes yet';

  @override
  String get wardrobeDamageLogSuccess => 'Damage note added';

  @override
  String get wardrobeDamageLogError => 'Couldn\'t add this damage note';

  @override
  String get wardrobeDamageNoteLabel => 'What happened?';

  @override
  String get wardrobeCareWashTempLabel => 'Wash temperature';

  @override
  String get wardrobeCareWashProcessLabel => 'Wash process';

  @override
  String get wardrobeCareBleachLabel => 'Bleach';

  @override
  String get wardrobeCareDryLabel => 'Drying';

  @override
  String get wardrobeCareIronLabel => 'Ironing';

  @override
  String get wardrobeCareProfessionalCareLabel => 'Professional care';

  @override
  String get wardrobeCareSearchTitle => 'Care search';

  @override
  String get wardrobeCareSearchAnyOption => 'Any';

  @override
  String get wardrobeCareSearchSubmitAction => 'Search';

  @override
  String get wardrobeCareSearchLoadError => 'Care search failed';

  @override
  String get wardrobeCareIntervalDaysLabel => 'Wash interval (days)';

  @override
  String wardrobeCareIntervalDaysValue(int days) {
    return 'Every $days days';
  }

  @override
  String get wardrobeCareLastWashedAtLabel => 'Last washed';

  @override
  String get wardrobeCareTimesWashedLabel => 'Times washed';

  @override
  String get wardrobeCareNextReminderAtLabel => 'Next wash reminder';

  @override
  String get wardrobeCareNoDetails => 'No care details recorded';

  @override
  String get wardrobeCareNoChange => 'No change';

  @override
  String get wardrobeLendingNotLentOut => 'Not currently lent out';

  @override
  String get wardrobeLendOutAction => 'Lend out';

  @override
  String get wardrobeLendingDueBackLabel => 'Due back';

  @override
  String get wardrobeLendingConditionBeforeLabel => 'Condition before';

  @override
  String get wardrobeLendingNotesLabel => 'Notes';

  @override
  String get wardrobeLendingOverdueBadge => 'Overdue';

  @override
  String get wardrobeLendingLentOutBadge => 'Lent out';

  @override
  String get wardrobeLendReturnAction => 'Mark returned';

  @override
  String get wardrobeLendOutSuccess => 'Item marked as lent out';

  @override
  String get wardrobeLendOutError => 'Couldn\'t record this loan';

  @override
  String get wardrobeLendReturnSuccess => 'Marked as returned';

  @override
  String get wardrobeLendReturnError => 'Couldn\'t mark this as returned';

  @override
  String get wardrobeLendingContactLabel => 'Contact';

  @override
  String wardrobeLendingLentToValue(String contact) {
    return 'Lent to $contact';
  }

  @override
  String get wardrobeLendingDueBackRequired => 'Select a due-back date';

  @override
  String get wardrobeLendingConditionAfterLabel => 'Condition after';

  @override
  String wardrobeItemRuleChipLabel(String kind) {
    return 'Rule: $kind';
  }

  @override
  String get wardrobeLendingLoadError => 'Couldn\'t load lending & borrowing';

  @override
  String get wardrobeLendingEmptyTitle => 'Nothing lent or borrowed';

  @override
  String get wardrobeLendingEmptyBody =>
      'Items you lend out or borrow will show up here.';

  @override
  String get wardrobeLendingOutHeading => 'Lent out';

  @override
  String get wardrobeBorrowingHeading => 'Borrowed';

  @override
  String get wardrobeBorrowingCreateAction => 'Record a borrowed item';

  @override
  String get wardrobeBorrowingCreateSuccess => 'Borrowing recorded';

  @override
  String get wardrobeBorrowingCreateError => 'Couldn\'t record this borrowing';

  @override
  String wardrobeLendingOverdueSince(String date) {
    return 'Overdue since $date';
  }

  @override
  String wardrobeLendingDueOn(String date) {
    return 'Due $date';
  }

  @override
  String wardrobeLendingConditionBeforeValue(String condition) {
    return 'Condition before: $condition';
  }

  @override
  String wardrobeBorrowingFromLabel(String lender) {
    return 'From $lender';
  }

  @override
  String get wardrobeBorrowingLenderNameLabel => 'Lender\'s name';

  @override
  String get wardrobeBorrowingDescriptionLabel => 'Description';

  @override
  String get wardrobeLooksLoadError => 'Couldn\'t load looks';

  @override
  String get wardrobeLooksEmptyTitle => 'No looks yet';

  @override
  String get wardrobeLooksEmptyBody =>
      'Put together an outfit from the items you own.';

  @override
  String get wardrobeLookCreateAction => 'New look';

  @override
  String get wardrobeLookCreateSuccess => 'Look created';

  @override
  String get wardrobeLookCreateError => 'Couldn\'t create this look';

  @override
  String get wardrobeLookDeleteTitle => 'Delete this look?';

  @override
  String get wardrobeLookDeleteBody => 'This permanently removes the look.';

  @override
  String get wardrobeLookDeleteSuccess => 'Look deleted';

  @override
  String get wardrobeLookDeleteError => 'Couldn\'t delete this look';

  @override
  String get wardrobeLookDeleteAction => 'Delete look';

  @override
  String get wardrobeLookCloneAction => 'Duplicate look';

  @override
  String get wardrobeLookCloneSuccess => 'Look duplicated';

  @override
  String get wardrobeLookCloneError => 'Couldn\'t duplicate this look';

  @override
  String get wardrobeLookUnnamed => 'Unnamed look';

  @override
  String get wardrobeRulesAction => 'Rules';

  @override
  String get wardrobeLookDetailLoadError => 'Couldn\'t load this look';

  @override
  String get wardrobeLookDetailWearToday => 'Wear this today';

  @override
  String get wardrobeLookDetailPlanSection => 'Plan it for a day';

  @override
  String wardrobeLookDetailPlannedFor(String day) {
    return 'Planned for $day';
  }

  @override
  String get wardrobeLookDetailPackForTrip => 'Pack for a trip';

  @override
  String get wardrobeLookItemsHeading => 'Items in this look';

  @override
  String get wardrobeLookItemsEmptyTitle => 'No items yet';

  @override
  String get wardrobeLookItemsEmptyBody => 'Add an item you own to this look.';

  @override
  String get wardrobeLookItemAddAction => 'Add item';

  @override
  String get wardrobeLookItemAddSuccess => 'Item added';

  @override
  String get wardrobeLookItemAddError => 'Couldn\'t add this item';

  @override
  String get wardrobeLookItemSwapAction => 'Swap item';

  @override
  String get wardrobeLookItemSwapSuccess => 'Item swapped';

  @override
  String get wardrobeLookItemSwapError => 'Couldn\'t swap this item';

  @override
  String get wardrobeLookItemRemoveAction => 'Remove item';

  @override
  String get wardrobeLookItemRemoveSuccess => 'Item removed';

  @override
  String get wardrobeLookItemRemoveError => 'Couldn\'t remove this item';

  @override
  String get wardrobeLookItemUnavailableNotice =>
      'No longer available — consider swapping it';

  @override
  String get wardrobeLookSaveSuccess => 'Look saved';

  @override
  String get wardrobeLookSaveError => 'Couldn\'t save this look';

  @override
  String get wardrobeLookBlockedTitle => 'Blocked by an outfit rule';

  @override
  String get wardrobeLookNameLabel => 'Name';

  @override
  String get wardrobeLookOccasionLabel => 'Occasion';

  @override
  String get wardrobeLookSeasonLabel => 'Season';

  @override
  String get wardrobeLookWeatherLabel => 'Weather';

  @override
  String get wardrobeLookDressCodeLabel => 'Dress code';

  @override
  String get wardrobeLookNotesLabel => 'Notes';

  @override
  String get wardrobeLookRatingLabel => 'Rating';

  @override
  String get wardrobeLookItemPickerTitle => 'Choose an item';

  @override
  String get wardrobeLookItemPickerEmpty => 'No other items available';

  @override
  String get wardrobeLookItemRoleLabel => 'Role';

  @override
  String get wardrobeLookItemSlotLabel => 'Slot';

  @override
  String get wardrobeRulesLoadError => 'Couldn\'t load rules';

  @override
  String get wardrobeRulesEmptyTitle => 'No rules yet';

  @override
  String get wardrobeRulesEmptyBody =>
      'Rules keep clashing pieces out of your looks.';

  @override
  String get wardrobeRuleCreateAction => 'New rule';

  @override
  String get wardrobeRuleEditAction => 'Edit rule';

  @override
  String get wardrobeRuleSaveSuccess => 'Rule saved';

  @override
  String get wardrobeRuleSaveError => 'Couldn\'t save this rule';

  @override
  String get wardrobeRuleDeleteTitle => 'Delete this rule?';

  @override
  String get wardrobeRuleDeleteBody => 'This permanently removes the rule.';

  @override
  String get wardrobeRuleDeleteAction => 'Delete rule';

  @override
  String get wardrobeRuleDeleteSuccess => 'Rule deleted';

  @override
  String get wardrobeRuleDeleteError => 'Couldn\'t delete this rule';

  @override
  String wardrobeRuleSummary(String kind, String subject, String target) {
    return '$kind: $subject vs $target';
  }

  @override
  String get wardrobeRuleDisabledBadge => 'Disabled';

  @override
  String get wardrobeRuleKindLabel => 'Rule type';

  @override
  String get wardrobeRuleSubjectKindLabel => 'Subject type';

  @override
  String get wardrobeRuleSubjectValueLabel => 'Subject value';

  @override
  String get wardrobeRuleTargetKindLabel => 'Target type';

  @override
  String get wardrobeRuleTargetValueLabel => 'Target value';

  @override
  String get wardrobeRuleSeverityLabel => 'Severity';

  @override
  String get wardrobeRuleReasonLabel => 'Reason';

  @override
  String get wardrobeRuleEnabledLabel => 'Enabled';

  @override
  String get wardrobeCalendarLoadError => 'Couldn\'t load the calendar';

  @override
  String get wardrobeCalendarPreviousMonth => 'Previous month';

  @override
  String get wardrobeCalendarNextMonth => 'Next month';

  @override
  String get wardrobeCalendarLegendPlanned => 'Planned';

  @override
  String get wardrobeCalendarLegendWorn => 'Worn';

  @override
  String get wardrobeCalendarPlansHeading => 'Plans';

  @override
  String get wardrobeCalendarAddPlanAction => 'Add plan';

  @override
  String get wardrobeCalendarNoPlans => 'No look planned for this day';

  @override
  String get wardrobeCalendarActualsHeading => 'What was actually worn';

  @override
  String get wardrobeCalendarNoActuals => 'Nothing logged as worn this day';

  @override
  String get wardrobeCalendarPlanEditAction => 'Edit plan';

  @override
  String get wardrobeCalendarPlanDeleteAction => 'Cancel plan';

  @override
  String get wardrobeCalendarPlanDeleteTitle => 'Cancel this plan?';

  @override
  String get wardrobeCalendarPlanDeleteBody =>
      'This permanently removes the planned look for this day.';

  @override
  String get wardrobeCalendarPlanDeleteSuccess => 'Plan cancelled';

  @override
  String get wardrobeCalendarPlanDeleteError => 'Couldn\'t cancel this plan';

  @override
  String get wardrobeCalendarPlanSaveSuccess => 'Plan saved';

  @override
  String get wardrobeCalendarPlanSaveError => 'Couldn\'t save this plan';

  @override
  String get wardrobeCalendarPlanLookLabel => 'Look';

  @override
  String get wardrobeCalendarPlanNoteLabel => 'Note';

  @override
  String get wardrobeCalendarPlanStateMatched => 'Matched';

  @override
  String get wardrobeCalendarPlanStateDifferent => 'Different';

  @override
  String get wardrobeCalendarPlanStateNotLogged => 'Not logged';

  @override
  String get wardrobeReportVerbKeep => 'Keep';

  @override
  String get wardrobeReportVerbRepair => 'Repair';

  @override
  String get wardrobeReportVerbSell => 'Sell';

  @override
  String get wardrobeReportVerbDonate => 'Donate';

  @override
  String get wardrobeReportVerbReplace => 'Replace';

  @override
  String get wardrobeReportVerbBuy => 'Buy';

  @override
  String get wardrobeReportsLoadError => 'Couldn\'t load this report';

  @override
  String get wardrobeReportsEmptyTitle => 'Nothing to show';

  @override
  String get wardrobeReportsEmptyBody =>
      'No items currently match this report.';

  @override
  String get wardrobeReportsCoverageWornAtLeastOnce => 'Worn at least once';

  @override
  String get wardrobeReportsCoverageNeverWorn => 'Never worn';

  @override
  String get wardrobeReportsCoverageWearsLast30Days => 'Worn in last 30 days';

  @override
  String get wardrobeReportsCoverageLoggedFraction => 'Logged';

  @override
  String get wardrobeReportsNeverWorn => 'Never worn';

  @override
  String wardrobeReportsCostPerWearValue(String amount) {
    return '$amount per wear';
  }

  @override
  String get wardrobeImportTitle => 'Import';

  @override
  String get wardrobeImportSourcePickerHint =>
      'Choose how to bring in item details.';

  @override
  String get wardrobeImportSourcePaste => 'Paste text';

  @override
  String get wardrobeImportSourceBarcode => 'Barcode';

  @override
  String get wardrobeImportSourceUrl => 'Product link';

  @override
  String get wardrobeImportPasteLabel => 'Text';

  @override
  String get wardrobeImportPasteHint =>
      'Paste a listing description or any text mentioning this item';

  @override
  String get wardrobeImportUrlLabel => 'Product URL';

  @override
  String get wardrobeImportUrlHint => 'https://…';

  @override
  String get wardrobeImportBarcodeLabel => 'Barcode / EAN';

  @override
  String get wardrobeImportScanBarcode => 'Scan barcode';

  @override
  String get wardrobeImportChangeSource => 'Change source';

  @override
  String get wardrobeImportStageAction => 'Continue';

  @override
  String get wardrobeImportApplyAction => 'Add item';

  @override
  String get wardrobeImportDiscardAction => 'Discard';

  @override
  String get wardrobeImportTryAgain => 'Try again';

  @override
  String get wardrobeImportNoSourcesAvailable =>
      'No import sources are available right now.';

  @override
  String get wardrobeImportNothingStaged => 'No usable fields were found.';

  @override
  String get wardrobeImportStageError =>
      'Couldn\'t process that — check it and try again.';

  @override
  String get wardrobeImportApplyError => 'Couldn\'t add the item. Try again.';

  @override
  String get wardrobeImportUrlSparseWarning =>
      'Only a few fields were found on this page — check them carefully.';

  @override
  String get wardrobeImportUrlOutcomeBlocked =>
      'This site blocked the request. Try pasting the details instead.';

  @override
  String get wardrobeImportUrlOutcomeUnreachable =>
      'Couldn\'t reach that page. Check the link and try again.';

  @override
  String get wardrobeImportUrlOutcomeNotHtml =>
      'That link doesn\'t point to a web page.';

  @override
  String get wardrobeImportUrlOutcomeTooLarge =>
      'That page is too large to read.';

  @override
  String get wardrobeImportUrlOutcomeRejectedTarget =>
      'That link isn\'t allowed.';

  @override
  String get wardrobeImportSourceSpreadsheet => 'Spreadsheet';

  @override
  String get wardrobeImportSpreadsheetTooLarge =>
      'That file is too large (10 MB max).';

  @override
  String get wardrobeImportSpreadsheetHasHeader => 'First row is a header';

  @override
  String get wardrobeImportSpreadsheetSkipColumn => 'Skip this column';

  @override
  String get wardrobeImportSpreadsheetDoneAction => 'Done';

  @override
  String wardrobeImportSpreadsheetResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items imported',
      one: '1 item imported',
    );
    return '$_temp0';
  }

  @override
  String wardrobeImportSpreadsheetResultErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows had a problem',
      one: '1 row had a problem',
    );
    return '$_temp0';
  }

  @override
  String wardrobeImportSpreadsheetRowError(int row, String column) {
    return 'Row $row, column $column';
  }

  @override
  String get wardrobeExportCsvAction => 'Export CSV';

  @override
  String get wardrobeExportCsvError => 'Couldn\'t export. Try again.';

  @override
  String get wardrobeShareAction => 'Share';

  @override
  String get wardrobeSharesTitle => 'Shared links';

  @override
  String get wardrobeSharesEmpty => 'No shared links yet.';

  @override
  String get wardrobeSharesLoadError => 'Couldn\'t load shared links.';

  @override
  String wardrobeShareCreateTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Share $count items',
      one: 'Share 1 item',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeShareRecipientLabel => 'Who is this for?';

  @override
  String get wardrobeShareNoExpiry => 'No expiry';

  @override
  String get wardrobeShareShowDateAdded => 'Show date added';

  @override
  String get wardrobeShareCreateAction => 'Create link';

  @override
  String get wardrobeShareCreateError =>
      'Couldn\'t create the link. Try again.';

  @override
  String get wardrobeShareStatusActive => 'Active';

  @override
  String get wardrobeShareStatusExpired => 'Expired';

  @override
  String get wardrobeShareStatusRevoked => 'Revoked';

  @override
  String get wardrobeShareRevokeAction => 'Revoke';

  @override
  String get wardrobeShareRevokeConfirmTitle => 'Revoke this link?';

  @override
  String wardrobeShareRevokeConfirmBody(String label) {
    return '\"$label\" will no longer be able to view these items.';
  }

  @override
  String get wardrobeSharedViewerTitle => 'Shared wardrobe';

  @override
  String get wardrobeSharedViewerEmpty => 'This share has no items.';

  @override
  String get wardrobeSharedViewerExpiredTitle =>
      'This link is no longer available';

  @override
  String get wardrobeSharedViewerExpiredBody =>
      'It was revoked or has expired.';

  @override
  String get wardrobeSharedViewerNotFoundTitle => 'Link not found';

  @override
  String get wardrobeSharedViewerNotFoundBody =>
      'Check that you have the full link.';

  @override
  String get wardrobeSharedViewerLoadError =>
      'Couldn\'t load this shared wardrobe.';

  @override
  String wardrobeSharedViewerAddedOn(String date) {
    return 'Added $date';
  }

  @override
  String get wardrobeAiTitle => 'AI';

  @override
  String get wardrobeAiSettingsTitle => 'AI settings';

  @override
  String get wardrobeAiSettingsLoadError => 'Couldn\'t load AI settings';

  @override
  String get wardrobeAiCredentialStorageUnavailable =>
      'This server has no secure credential storage configured — the API key field is disabled until an administrator sets one up.';

  @override
  String get wardrobeAiSettingsBaseUrl => 'Provider base URL';

  @override
  String get wardrobeAiSettingsModel => 'Model';

  @override
  String get wardrobeAiSettingsTimeout => 'Request timeout (seconds)';

  @override
  String get wardrobeAiSettingsApiKey => 'API key';

  @override
  String get wardrobeAiSettingsApiKeyConfigured => 'API key (configured)';

  @override
  String get wardrobeAiSettingsClearApiKey => 'Clear API key';

  @override
  String get wardrobeAiSettingsProviderEnabled => 'Provider enabled';

  @override
  String get wardrobeAiSettingsGenerativeEnabled => 'Suggestions enabled';

  @override
  String get wardrobeAiSettingsPerceptionEnabled => 'Photo proposals enabled';

  @override
  String get wardrobeAiSettingsTestConnection => 'Test connection';

  @override
  String get wardrobeAiSettingsSave => 'Save';

  @override
  String get wardrobeAiSettingsSaveSuccess => 'AI settings saved';

  @override
  String get wardrobeAiSettingsSaveError => 'Couldn\'t save AI settings';

  @override
  String get wardrobeAiSettingsTimeoutInvalid =>
      'Timeout must be between 5 and 600 seconds';

  @override
  String get wardrobeAiLastCheckReady => 'Last check: ready';

  @override
  String get wardrobeAiLastCheckNever => 'Connection never tested';

  @override
  String wardrobeAiLastCheckError(String code) {
    return 'Last check failed: $code';
  }

  @override
  String get wardrobeAiTestReady => 'Connection ready';

  @override
  String wardrobeAiTestError(String code) {
    return 'Connection failed: $code';
  }

  @override
  String get wardrobeAiConsentTitle => 'Send to AI provider?';

  @override
  String wardrobeAiConsentProvider(String provider) {
    return 'This will be sent to $provider.';
  }

  @override
  String get wardrobeAiConsentSend => 'Send';

  @override
  String get wardrobeAiConsentSuggestionItems =>
      'Item names, types, attributes, and purchase details for your wardrobe';

  @override
  String get wardrobeAiConsentSuggestionMeasurementsWithheld =>
      'Measurements are always withheld';

  @override
  String get wardrobeAiTabSuggestions => 'Suggestions';

  @override
  String get wardrobeAiTabProposals => 'Photo proposals';

  @override
  String get wardrobeAiAuditAction => 'Audit log';

  @override
  String get wardrobeAiUnavailable => 'Couldn\'t check AI availability';

  @override
  String get wardrobeAiNotConfiguredTitle => 'AI isn\'t set up yet';

  @override
  String get wardrobeAiNotConfiguredBody =>
      'An owner needs to configure an AI provider before suggestions or photo proposals are available.';

  @override
  String get wardrobeAiOpenSettings => 'Open AI settings';

  @override
  String get wardrobeAiSuggestionRequested => 'Suggestion requested';

  @override
  String get wardrobeAiSuggestionDisabledByHost =>
      'Suggestions are disabled on this server';

  @override
  String get wardrobeAiSuggestionAlreadyRequested =>
      'This suggestion was already requested';

  @override
  String get wardrobeAiSuggestionCreateError =>
      'Couldn\'t request a suggestion';

  @override
  String get wardrobeAiNewSuggestionTitle => 'New suggestion';

  @override
  String get wardrobeAiKindLabel => 'Kind';

  @override
  String get wardrobeAiHintLabel => 'Hint (optional)';

  @override
  String get wardrobeAiContinueAction => 'Continue';

  @override
  String get wardrobeAiKindOutfitIdea => 'Outfit idea';

  @override
  String get wardrobeAiKindGapAnalysis => 'Wardrobe gap analysis';

  @override
  String get wardrobeAiKindResaleCopy => 'Resale listing copy';

  @override
  String get wardrobeAiKindPackingList => 'Packing list';

  @override
  String get wardrobeAiKindCapsuleWardrobe => 'Capsule wardrobe';

  @override
  String get wardrobeAiInboxLoadError => 'Couldn\'t load AI suggestions';

  @override
  String get wardrobeAiSuggestionsEmpty => 'No suggestions yet';

  @override
  String get wardrobeAiProposalsEmpty => 'No photo proposals yet';

  @override
  String get wardrobeAiReject => 'Reject';

  @override
  String get wardrobeAiAccept => 'Accept';

  @override
  String get wardrobeAiUndo => 'Undo';

  @override
  String get wardrobeAiAuditTitle => 'AI audit log';

  @override
  String get wardrobeAiAuditLoadError => 'Couldn\'t load the audit log';

  @override
  String get wardrobeAiAuditEmpty => 'No AI activity yet';

  @override
  String get wardrobeAiAuditSuggestionsHeader => 'Suggestions';

  @override
  String get wardrobeAiAuditPerceptionHeader => 'Photo proposal batches';

  @override
  String get wardrobeStatsRebuildAction => 'Rebuild stats';

  @override
  String get wardrobeStatsRebuildConfirmTitle => 'Rebuild wear stats?';

  @override
  String get wardrobeStatsRebuildConfirmBody =>
      'Recomputes times-worn and cost-per-wear for every item from the wear log. This can take a moment for a large wardrobe.';

  @override
  String wardrobeStatsRebuildSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rebuilt stats for $count items',
      one: 'Rebuilt stats for 1 item',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeStatsRebuildError => 'Couldn\'t rebuild stats';

  @override
  String get wardrobeStyleProfileHeading => 'Style profile';

  @override
  String get wardrobeStyleProfileRecomputeAction => 'Recompute';

  @override
  String get wardrobeStyleProfileLoadError =>
      'Couldn\'t load your style profile';

  @override
  String get wardrobeStyleProfileEmpty =>
      'No style profile yet — tap Recompute to build one from your items.';

  @override
  String wardrobeStyleProfileTotalItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0 tracked';
  }

  @override
  String get wardrobeStyleProfileTopCategoriesLabel => 'Top categories';

  @override
  String get wardrobeStyleProfileTopColorsLabel => 'Top colors';

  @override
  String wardrobeStyleProfileUnused30dLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items unworn in 30 days',
      one: '1 item unworn in 30 days',
    );
    return '$_temp0';
  }

  @override
  String wardrobeStyleProfileUnused90dLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items unworn in 90 days',
      one: '1 item unworn in 90 days',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripsAction => 'Trips';

  @override
  String get wardrobeTripsDestinationSubtitle =>
      'Pack and plan outfits for upcoming trips.';

  @override
  String get wardrobeTripsTitle => 'Trips & Packing';

  @override
  String get wardrobeTripsEmptyTitle => 'No trips planned';

  @override
  String get wardrobeTripsEmptyBody =>
      'Create a trip to pack items and plan outfits with packing advice.';

  @override
  String get wardrobeTripsLoadError => 'Couldn\'t load trips';

  @override
  String get wardrobeTripNewAction => 'Plan a Trip';

  @override
  String get wardrobeTripNewTitle => 'Plan a Trip';

  @override
  String get wardrobeTripEditTitle => 'Edit Trip';

  @override
  String get wardrobeTripDestinationLabel => 'Destination';

  @override
  String get wardrobeTripStartDateLabel => 'Start date';

  @override
  String get wardrobeTripEndDateLabel => 'End date';

  @override
  String get wardrobeTripLuggageLabel => 'Luggage capacity';

  @override
  String get wardrobeTripLuggageCarryOn => 'Carry-on';

  @override
  String get wardrobeTripLuggageSmall => 'Small';

  @override
  String get wardrobeTripLuggageMedium => 'Medium';

  @override
  String get wardrobeTripLuggageLarge => 'Large';

  @override
  String get wardrobeTripLaundryLabel => 'Laundry available';

  @override
  String get wardrobeTripNotesLabel => 'Notes';

  @override
  String get wardrobeTripSaveSuccess => 'Trip saved';

  @override
  String get wardrobeTripSaveError => 'Couldn\'t save trip';

  @override
  String get wardrobeTripDeleteTitle => 'Delete this trip?';

  @override
  String get wardrobeTripDeleteBody =>
      'This permanently removes the trip and its packing list.';

  @override
  String get wardrobeTripDeleteAction => 'Delete trip';

  @override
  String get wardrobeTripDeleteSuccess => 'Trip deleted';

  @override
  String get wardrobeTripDeleteError => 'Couldn\'t delete trip';

  @override
  String get wardrobeTripPackListHeading => 'Pack list';

  @override
  String get wardrobeTripPackItemAddAction => 'Add item';

  @override
  String get wardrobeTripPackItemEmpty => 'No items on your pack list yet.';

  @override
  String get wardrobeTripPackFromLookAction => 'Add from Look';

  @override
  String get wardrobeTripPackFromLookTitle => 'Choose a Look';

  @override
  String get wardrobeTripPackFromLookEmpty => 'No looks found to pack from.';

  @override
  String get wardrobeTripEvaluateWarningsAction => 'Check packing';

  @override
  String get wardrobeTripFindingsHeading => 'Packing advice';

  @override
  String get wardrobeTripNoFindings => 'Packing looks good! No warnings found.';

  @override
  String get wardrobeTripDismissFindingAction => 'Dismiss';

  @override
  String get wardrobeTripStatePlanned => 'Planned';

  @override
  String get wardrobeTripStatePacked => 'Packed';

  @override
  String get wardrobeTripStateMissing => 'Missing';

  @override
  String get wardrobeTripStateReturned => 'Returned';

  @override
  String wardrobeTripCounters(int packed, int missing, int returned) {
    return '$packed packed · $missing missing · $returned returned';
  }

  @override
  String get wardrobeWishlistAction => 'Wishlist';

  @override
  String get wardrobeWishlistDestinationSubtitle =>
      'Track items you want to buy, price trends, and advice.';

  @override
  String get wardrobeWishlistTitle => 'Wishlist';

  @override
  String get wardrobeWishlistEmptyTitle => 'Wishlist is empty';

  @override
  String get wardrobeWishlistEmptyBody =>
      'Add items you\'re eyeing to get purchase advice and price drop alerts.';

  @override
  String get wardrobeWishlistLoadError => 'Couldn\'t load wishlist';

  @override
  String get wardrobeWishlistNewAction => 'Add to Wishlist';

  @override
  String get wardrobeWishlistNewTitle => 'New Wishlist Item';

  @override
  String get wardrobeWishlistEditTitle => 'Edit Wishlist Item';

  @override
  String get wardrobeWishlistProductLabel => 'Product name';

  @override
  String get wardrobeWishlistUrlLabel => 'Product URL';

  @override
  String get wardrobeWishlistSizeLabel => 'Desired size';

  @override
  String get wardrobeWishlistColourLabel => 'Desired color';

  @override
  String get wardrobeWishlistFabricLabel => 'Fabric / Material note';

  @override
  String get wardrobeWishlistTargetPriceLabel => 'Target price';

  @override
  String get wardrobeWishlistCurrencyLabel => 'Currency';

  @override
  String get wardrobeWishlistPriorityLabel => 'Priority';

  @override
  String get wardrobeWishlistPriorityLow => 'Low';

  @override
  String get wardrobeWishlistPriorityMedium => 'Medium';

  @override
  String get wardrobeWishlistPriorityHigh => 'High';

  @override
  String get wardrobeWishlistReasonLabel => 'Reason to buy';

  @override
  String get wardrobeWishlistExpectedOutfitsLabel => 'Expected outfits';

  @override
  String get wardrobeWishlistAvailabilityLabel => 'Availability';

  @override
  String get wardrobeWishlistInStock => 'In stock';

  @override
  String get wardrobeWishlistBackorder => 'Backorder';

  @override
  String get wardrobeWishlistDiscontinued => 'Discontinued';

  @override
  String get wardrobeWishlistDeadlineLabel => 'Purchase deadline';

  @override
  String get wardrobeWishlistSaveSuccess => 'Wishlist item saved';

  @override
  String get wardrobeWishlistSaveError => 'Couldn\'t save wishlist item';

  @override
  String get wardrobeWishlistDeleteTitle => 'Remove from wishlist?';

  @override
  String get wardrobeWishlistDeleteBody =>
      'This permanently removes this item from your wishlist.';

  @override
  String get wardrobeWishlistDeleteAction => 'Remove';

  @override
  String get wardrobeWishlistDeleteSuccess => 'Item removed from wishlist';

  @override
  String get wardrobeWishlistDeleteError => 'Couldn\'t remove item';

  @override
  String get wardrobeWishlistIncludeFulfilled => 'Show fulfilled items';

  @override
  String get wardrobeWishlistPriceHistoryHeading => 'Price history';

  @override
  String get wardrobeWishlistAddPriceEventAction => 'Log price observation';

  @override
  String get wardrobeWishlistPriceEventPriceLabel => 'Observed price';

  @override
  String get wardrobeWishlistPriceEventSourceLabel => 'Source';

  @override
  String get wardrobeWishlistAdviceHeading => 'Purchase advice';

  @override
  String get wardrobeWishlistNoAdvice =>
      'No rule conflicts found for this purchase.';

  @override
  String get wardrobeWishlistFulfillAction => 'Mark Fulfilled';

  @override
  String get wardrobeWishlistFulfillTitle => 'Fulfill Wishlist Item';

  @override
  String get wardrobeWishlistFulfillBody =>
      'Link to the newly acquired wardrobe item.';

  @override
  String get wardrobeWishlistFulfilledBadge => 'Fulfilled';

  @override
  String get wardrobeResaleHeading => 'Resale & Listing';

  @override
  String get wardrobeResaleStatusDraft => 'Draft';

  @override
  String get wardrobeResaleStatusListed => 'Listed';

  @override
  String get wardrobeResaleStatusSold => 'Sold';

  @override
  String get wardrobeResaleStatusDelisted => 'Delisted';

  @override
  String get wardrobeResaleCreateAction => 'Create resale listing';

  @override
  String get wardrobeResaleEditAction => 'Edit listing';

  @override
  String get wardrobeResaleTitleLabel => 'Listing title';

  @override
  String get wardrobeResaleDescriptionLabel => 'Platform description';

  @override
  String get wardrobeResalePlatformLabel => 'Platform';

  @override
  String get wardrobeResaleUrlLabel => 'Listing URL';

  @override
  String get wardrobeResaleAskingPriceLabel => 'Asking price';

  @override
  String get wardrobeResaleMinPriceLabel => 'Minimum price (floor)';

  @override
  String get wardrobeResaleReducePriceAction => 'Reduce price';

  @override
  String get wardrobeResaleNewPriceLabel => 'New price';

  @override
  String get wardrobeResaleReduceReasonLabel => 'Reason for reduction';

  @override
  String get wardrobeResaleMarkSoldAction => 'Mark as sold';

  @override
  String get wardrobeResaleSalePriceLabel => 'Sale price';

  @override
  String get wardrobeResaleFeesLabel => 'Platform fees';

  @override
  String get wardrobeResaleShippingLabel => 'Shipping cost';

  @override
  String get wardrobeResaleBuyerLabel => 'Buyer';

  @override
  String get wardrobeResaleTrackingLabel => 'Tracking number';

  @override
  String get wardrobeResalePaymentStatusLabel => 'Payment status';

  @override
  String get wardrobeResaleBelowFloorWarningTitle =>
      'Sale is below minimum floor price';

  @override
  String get wardrobeResaleBelowFloorWarningBody =>
      'Net proceeds are less than your minimum floor. Force sell anyway?';

  @override
  String get wardrobeResaleForceSellAction => 'Force sell';

  @override
  String get wardrobeResaleUnmarkSoldAction => 'Unmark as sold';

  @override
  String get wardrobeResaleDelistAction => 'Delist';

  @override
  String get wardrobeResaleCopyDescriptionAction =>
      'Copy marketplace description';

  @override
  String get wardrobeResaleCopiedSnackbar =>
      'Marketplace description copied to clipboard';

  @override
  String get wardrobeResaleExportAction => 'Export package';

  @override
  String get wardrobeResaleExportNoPhotos =>
      'No exportable photos on this item yet.';

  @override
  String get wardrobeResaleExportError => 'Couldn\'t export this listing';

  @override
  String get wardrobeDedupHeading => 'Duplicate & similarity check';

  @override
  String get wardrobeDedupCheckAction => 'Check duplicates';

  @override
  String get wardrobeDedupNoMatches => 'No duplicate items found';

  @override
  String wardrobeDedupMatchFound(String name) {
    return 'Potential duplicate: $name';
  }

  @override
  String get wardrobeDedupDismissAction => 'Dismiss match';

  @override
  String get wardrobeDedupDismissedBadge => 'Dismissed';

  @override
  String get wardrobeDedupCompareError => 'Couldn\'t check for duplicates';

  @override
  String get wardrobeDedupSettingsHeading => 'Duplicate detection settings';

  @override
  String get wardrobeDedupSettingsLoadError =>
      'Couldn\'t load duplicate detection settings';

  @override
  String get wardrobeDedupSettingsLastMeasurementHeading =>
      'Last precision measurement';

  @override
  String get wardrobeDedupSettingsNoMeasurement =>
      'No measurement recorded yet.';

  @override
  String wardrobeDedupSettingsPrecisionRecall(String precision, String recall) {
    return 'Precision $precision% · Recall $recall%';
  }

  @override
  String wardrobeDedupSettingsCorpusThreshold(int corpusSize, int threshold) {
    return 'Corpus size $corpusSize · Threshold $threshold';
  }

  @override
  String get wardrobeDedupSettingsEnableToggle =>
      'Enable perceptual similarity matching';

  @override
  String get wardrobeDedupSettingsNotQualified =>
      'Record a qualifying precision measurement first.';

  @override
  String get wardrobeDedupSettingsRecordMeasurementAction =>
      'Record measurement';

  @override
  String get wardrobeDedupSettingsCorpusSizeLabel => 'Corpus size';

  @override
  String get wardrobeDedupSettingsThresholdLabel => 'dHash threshold';

  @override
  String get wardrobeDedupSettingsTruePositiveLabel => 'True positives';

  @override
  String get wardrobeDedupSettingsFalsePositiveLabel => 'False positives';

  @override
  String get wardrobeDedupSettingsTrueNegativeLabel => 'True negatives';

  @override
  String get wardrobeDedupSettingsFalseNegativeLabel => 'False negatives';

  @override
  String get wardrobeDedupSettingsSaveMeasurementAction => 'Save measurement';

  @override
  String get wardrobeDedupSettingsMeasurementSaved => 'Measurement saved';

  @override
  String get wardrobeDedupSettingsToggleError =>
      'Couldn\'t complete that action';

  @override
  String get warrantyAlertDaysLabel => 'Warranty Alert Days';

  @override
  String get warrantyExpiresLabel => 'Expires';

  @override
  String get warrantySection => 'Warranty';

  @override
  String get wsConnected => 'Connected';

  @override
  String get wsDisconnected => 'Connection lost. Data may be outdated.';

  @override
  String get wsReconnecting => 'Reconnecting...';

  @override
  String get wsRetry => 'Retry';

  @override
  String get subTrackerBudgetEmptyBody =>
      'Set a monthly limit for each currency you use.';

  @override
  String get subTrackerBudgetsError =>
      'Budgets could not be loaded. Try again.';

  @override
  String subTrackerBudgetSpentOf(String spent, String limit) {
    return '$spent spent of $limit';
  }

  @override
  String get subTrackerGeneralInfoDescription =>
      'Name the subscription and choose the category used for reporting.';

  @override
  String get subTrackerBillingDetailsDescription =>
      'Enter the recurring amount, currency, cycle, and next billing date.';

  @override
  String get subTrackerAdditionalInfoDescription =>
      'Add optional notes that help identify this subscription.';

  @override
  String get subTrackerSelectNextBillingDate => 'Select next billing date';

  @override
  String get subTrackerMutationError =>
      'The change could not be saved. Try again.';

  @override
  String get subTrackerYes => 'Yes';

  @override
  String get subTrackerNo => 'No';

  @override
  String get subTrackerViewList => 'List view';

  @override
  String get subTrackerViewGrid => 'Grid view';

  @override
  String get subTrackerViewTable => 'Table view';

  @override
  String get subTrackerCustomDateRange => 'Custom date range';

  @override
  String get subTrackerSelectStartDate => 'Select start date';

  @override
  String get subTrackerSelectEndDate => 'Select end date';

  @override
  String get subTrackerInvalidDateRange =>
      'The end date must be on or after the start date.';

  @override
  String get subTrackerApplyFilters => 'Apply filters';

  @override
  String get subTrackerPauseDateRequired =>
      'Select a resume date or turn off the date option.';

  @override
  String get subTrackerImportPathUnavailable =>
      'This platform cannot provide a file path for importing. Try the desktop or mobile app.';

  @override
  String get subTrackerImportPreviewError =>
      'The CSV preview could not be created. Check the file and try again.';

  @override
  String get subTrackerImportPreviewIncomplete =>
      'The preview does not contain every row, so it cannot be imported safely.';

  @override
  String get subTrackerImportMappingIncomplete =>
      'Every row must map a valid name, category, positive amount, currency, billing cycle, next billing date, and start date.';

  @override
  String get subTrackerImportCommitError =>
      'The subscriptions could not be imported. No successful result was confirmed.';

  @override
  String get subTrackerImportDescription =>
      'Choose a CSV file up to 5 MB, review every detected column, then import.';

  @override
  String get subTrackerImportUnmapped => 'Not mapped';

  @override
  String subTrackerImportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows detected',
      one: '1 row detected',
      zero: 'No rows detected',
    );
    return '$_temp0';
  }

  @override
  String subTrackerImportResult(int created, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      created,
      locale: localeName,
      other: '$created subscriptions imported',
      one: '1 subscription imported',
      zero: 'No subscriptions imported',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed rows failed',
      one: '1 row failed',
      zero: 'No rows failed',
    );
    return '$_temp0. $_temp1.';
  }

  @override
  String subTrackerBillingCycleSemantics(String cycle) {
    return 'Billing cycle: $cycle';
  }

  @override
  String get subTrackerApplyColumns => 'Apply columns';

  @override
  String subTrackerCategorySpendSemantics(String category, String amount) {
    return '$category: $amount per month';
  }

  @override
  String get subTrackerDocumentsEmpty => 'No documents attached';

  @override
  String get subTrackerDocumentsError => 'Documents could not be loaded.';

  @override
  String subTrackerExportReady(String filename) {
    return '$filename is ready to share.';
  }

  @override
  String get adminAddSupportLink => 'Add link';

  @override
  String get adminAuthCallbackUrl => 'Callback URL';

  @override
  String get adminAuthClientId => 'Client ID';

  @override
  String get adminAuthClientSecret => 'Client secret';

  @override
  String get adminAuthProviderName => 'Provider name';

  @override
  String get adminBackupCronExpression => 'Cron expression';

  @override
  String get adminBackupCronHint => 'For example, 0 2 * * *';

  @override
  String get adminBackupExportConfirmBody =>
      'Export all instance data to a backup file?';

  @override
  String get adminBackupScheduleLabel => 'Schedule name';

  @override
  String get adminBackupStrategyMerge => 'Merge';

  @override
  String get adminBackupStrategyReplace => 'Replace';

  @override
  String get adminBrandingIdentityDescription =>
      'Choose the public name shown for this Hoomi instance.';

  @override
  String get adminBrandingIdentitySection => 'App identity';

  @override
  String get adminBrandingLinksDescription =>
      'Provide secure links for support and privacy information.';

  @override
  String get adminBrandingLoadError => 'Branding settings could not be loaded.';

  @override
  String get adminBrandingLogoDescription =>
      'Upload the image used to identify this instance.';

  @override
  String get adminBrandingLogoSection => 'Logo';

  @override
  String adminCollectionMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
      zero: 'No members',
    );
    return '$_temp0';
  }

  @override
  String get adminCollectionMembersEmpty => 'No members in this collection.';

  @override
  String get adminCollectionMembersLoadError =>
      'Collection members could not be loaded.';

  @override
  String get adminCollectionsLoadError => 'Collections could not be loaded.';

  @override
  String get adminDefaultCurrency => 'Default currency';

  @override
  String get adminDefaultCurrencyHint => 'USD';

  @override
  String get adminDefaultTimezone => 'Default time zone';

  @override
  String get adminDefaultTimezoneHint => 'UTC';

  @override
  String get adminDeleteLogoBody =>
      'The current instance logo will be removed.';

  @override
  String get adminDeleteLogoTitle => 'Delete logo?';

  @override
  String get adminDocumentationUrl => 'Documentation URL';

  @override
  String get adminGracePeriodHours => 'Grace period in hours';

  @override
  String get adminHelpLinksSection => 'Help links';

  @override
  String get adminInstanceFeaturesSection => 'Features';

  @override
  String get adminInstanceLimitsSection => 'Limits';

  @override
  String get adminInstanceLocalizationSection => 'Localization';

  @override
  String get adminInstanceRegistrationSection => 'Registration';

  @override
  String get adminInstanceSettingsLoadError =>
      'Instance settings could not be loaded.';

  @override
  String get adminInstanceSettingsSaveError =>
      'Instance settings could not be saved.';

  @override
  String get adminInstanceSettingsSaved => 'Instance settings saved.';

  @override
  String get adminInstanceSettingsTitle => 'Instance settings';

  @override
  String get adminInviteOnly => 'Invite only';

  @override
  String get adminLandingPageEnabled => 'Landing page enabled';

  @override
  String get adminLinkLabel => 'Label';

  @override
  String get adminLinkUrl => 'URL';

  @override
  String get adminMaxCollectionsPerUser => 'Maximum collections per user';

  @override
  String get adminMaxMembersPerCollection => 'Maximum members per collection';

  @override
  String get adminMcpAccessSettings => 'MCP access settings';

  @override
  String get adminMcpAccessSettingsDescription =>
      'Configure the server-provided MCP options for this instance.';

  @override
  String get adminMcpConfigurationTitle => 'MCP configuration';

  @override
  String adminMemberEmailRole(String email, String role) {
    return '$email · $role';
  }

  @override
  String get adminNoConfigurableSettings =>
      'No configurable settings are available.';

  @override
  String get adminOwnerRoleManagementEnabled => 'Owner role management enabled';

  @override
  String get adminRegistrationEnabled => 'Registration enabled';

  @override
  String get adminRemoveMemberAction => 'Remove member';

  @override
  String adminRemoveMemberBody(String name) {
    return 'Remove $name from this collection?';
  }

  @override
  String get adminRemoveMemberTitle => 'Remove member?';

  @override
  String get adminRemoveSupportLink => 'Remove link';

  @override
  String get adminReportBugUrl => 'Report bug URL';

  @override
  String get adminRequestFeatureUrl => 'Request feature URL';

  @override
  String get adminRequireTwoFactor => 'Require two-factor authentication';

  @override
  String get adminSelfSelectFreeTier => 'Allow users to select the free tier';

  @override
  String get adminStorageLimit => 'Storage limit';

  @override
  String get adminSubscriptionsEnabled => 'Subscriptions enabled';

  @override
  String get adminSupportIconCoffee => 'Coffee';

  @override
  String get adminSupportIconHeart => 'Heart';

  @override
  String get adminSupportIconLink => 'Link';

  @override
  String get adminSupportIconStar => 'Star';

  @override
  String get adminSupportLinksTitle => 'Support links';

  @override
  String get adminTierLimitsHint => 'Example: itemLimit 100, memberLimit 5';

  @override
  String get adminTierLimitsJsonError =>
      'Invalid JSON. Check the entered limits.';

  @override
  String get adminTierLimitsObjectError => 'Limits must be a JSON object.';

  @override
  String get adminTiersLoadError => 'Subscription tiers could not be loaded.';

  @override
  String get adminUnblockOptionalReason => 'Optional reason';

  @override
  String get adminUserSubscriptionsLoadError =>
      'User subscriptions could not be loaded.';

  @override
  String adminUsersSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users selected',
      one: '1 user selected',
      zero: 'No users selected',
    );
    return '$_temp0';
  }

  @override
  String apiKeyCreatedMetadata(String date, String lastUsed) {
    return 'Created $date · $lastUsed';
  }

  @override
  String get appearanceGeneralSection => 'General';

  @override
  String get comingSoonMessage => 'This feature is coming in a future update.';

  @override
  String get copyLinkTooltip => 'Copy link';

  @override
  String createdOn(String date) {
    return 'Created $date';
  }

  @override
  String get deleteInvitationAction => 'Delete invitation';

  @override
  String get deleteInvitationBody =>
      'This invitation link will stop working immediately.';

  @override
  String get deleteInvitationTitle => 'Delete invitation?';

  @override
  String get deleteInvitationTooltip => 'Delete invitation';

  @override
  String get editProfileSectionDescription =>
      'Update the name and email address associated with your account.';

  @override
  String get exportFailed => 'Export failed. Try again.';

  @override
  String get invalidEmailError => 'Enter a valid email address.';

  @override
  String get invitationLinkLabel => 'Invitation link';

  @override
  String get inviteRoleDefault => 'Use the default role';

  @override
  String get inviteRoleEditor => 'Editor';

  @override
  String get inviteRoleOwner => 'Owner';

  @override
  String get inviteRoleViewer => 'Viewer';

  @override
  String get invitesEmptyAction => 'Create an invitation to add someone.';

  @override
  String get invitesLoadError => 'Invitations could not be loaded.';

  @override
  String get mcpConfigSaveError => 'MCP configuration could not be saved.';

  @override
  String get memberDefaultRole => 'Member';

  @override
  String get nonNegativeIntegerError =>
      'Enter a whole number that is zero or greater.';

  @override
  String get nonNegativeNumberError =>
      'Enter a number that is zero or greater.';

  @override
  String get notificationLogAllStatuses => 'All statuses';

  @override
  String get notificationLogAllTopics => 'All topics';

  @override
  String get notificationLogClearAll => 'Clear all';

  @override
  String get notificationLogClearBody =>
      'All notification history will be permanently deleted. This cannot be undone.';

  @override
  String get notificationLogClearHistory => 'Clear history';

  @override
  String get notificationLogClearTitle => 'Clear notification history?';

  @override
  String get notificationLogDeliveryFailed =>
      'Delivery failed. Technical details are available in secure diagnostics.';

  @override
  String get notificationLogEmpty => 'No notification history';

  @override
  String get notificationLogEmptyBody =>
      'Notifications sent to your configured notifiers will appear here.';

  @override
  String get notificationLogFailed => 'Failed';

  @override
  String get notificationLogLoadError =>
      'Notification history could not be loaded.';

  @override
  String get notificationLogNoMatches => 'No matching entries';

  @override
  String get notificationLogNoMatchesBody =>
      'Try a different topic or status filter.';

  @override
  String get notificationLogRetryError =>
      'Failed notifications could not be retried.';

  @override
  String get notificationLogSent => 'Sent';

  @override
  String get notifierAppToken => 'App token';

  @override
  String get notifierBotToken => 'Bot token';

  @override
  String get notifierChannelId => 'Channel ID';

  @override
  String get notifierChatId => 'Chat ID';

  @override
  String get notifierChatIdHelp => 'User, group, or channel';

  @override
  String get notifierDiscordTokenHelp =>
      'Copy this value from the Discord webhook URL.';

  @override
  String get notifierGenericUrlHelp =>
      'Use the full Shoutrrr URL for your endpoint.';

  @override
  String get notifierHost => 'Host';

  @override
  String get notifierHostHelp => 'For example, gotify.example.com';

  @override
  String get notifierSlackWebhookHelp =>
      'Paste the complete Slack webhook URL.';

  @override
  String get notifierSlackWebhookUrl => 'Slack webhook URL';

  @override
  String get notifierTelegramTokenHelp => 'Copy this value from BotFather.';

  @override
  String get notifierType => 'Type';

  @override
  String get notifierTypeDiscord => 'Discord';

  @override
  String get notifierTypeGeneric => 'Generic';

  @override
  String get notifierTypeGotify => 'Gotify';

  @override
  String get notifierTypeSlack => 'Slack';

  @override
  String get notifierTypeTelegram => 'Telegram';

  @override
  String get notifierWebhookToken => 'Webhook token';

  @override
  String get requiredFieldError => 'This field is required.';

  @override
  String get roleDeleteAction => 'Delete role';

  @override
  String roleDeleteBody(String name) {
    return 'The role $name will be permanently deleted.';
  }

  @override
  String get roleDeleteTitle => 'Delete role?';

  @override
  String get roleDeleteTooltip => 'Delete role';

  @override
  String get roleEditTooltip => 'Edit role';

  @override
  String roleMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
      zero: 'No members',
    );
    return '$_temp0';
  }

  @override
  String get roleSystemLabel => 'System';

  @override
  String get securityRevokeSessionBody =>
      'This device will be signed out of your account.';

  @override
  String securityRevokeSessionDeviceBody(String device) {
    return 'This will sign out $device.';
  }

  @override
  String get securityRevokeSessionTitle => 'Revoke session?';

  @override
  String get securityRevokeSessionTooltip => 'Revoke session';

  @override
  String get securitySessionRevoked => 'Session revoked.';

  @override
  String get shareCreateTitle => 'Create share link';

  @override
  String shareExpiresOn(String date) {
    return 'Expires $date';
  }

  @override
  String get shareExpiryHint => 'Select an optional expiry date.';

  @override
  String get shareNoExpiry => 'No expiry';

  @override
  String get shareRevokeAction => 'Revoke share';

  @override
  String get shareRevokeBody =>
      'Anyone using this link will immediately lose access.';

  @override
  String get shareRevokeTitle => 'Revoke share link?';

  @override
  String get shareRevokeTooltip => 'Revoke share';

  @override
  String get sharesLoadError => 'Share links could not be loaded.';

  @override
  String get signOutConfirmationBody =>
      'You will need to sign in again to access your account.';

  @override
  String get syncDiagnosticsSettingsSubtitle =>
      'Review pending changes, attachments, and conflicts.';

  @override
  String get syncDiagnosticsTitle => 'Sync diagnostics';

  @override
  String get toolsBackupExportDescription =>
      'Download all data as a backup file.';

  @override
  String get toolsBackupImportDescription => 'Restore data from a backup file.';

  @override
  String get toolsCsvExport => 'Export as CSV';

  @override
  String get toolsCsvExportDescription => 'Download items as a spreadsheet.';

  @override
  String get toolsCsvImport => 'Import from CSV';

  @override
  String get toolsCsvImportDescription => 'Upload a CSV file to add items.';

  @override
  String get toolsUtilityEnsureImportReferences => 'Ensure import references';

  @override
  String get toolsUtilityEnsureImportReferencesDescription =>
      'Backfill missing import source identifiers.';

  @override
  String get validHttpsUrlError => 'Enter a valid HTTP or HTTPS URL.';

  @override
  String get syncDiagnosticsRefresh => 'Refresh';

  @override
  String get syncDiagnosticsOnline => 'Online';

  @override
  String get syncDiagnosticsOffline => 'Offline';

  @override
  String get syncDiagnosticsIdle => 'Idle';

  @override
  String get syncDiagnosticsPushing => 'Pushing changes';

  @override
  String get syncDiagnosticsPulling => 'Pulling updates';

  @override
  String get syncDiagnosticsError => 'Error';

  @override
  String get syncDiagnosticsLastSuccessful => 'Last successful sync';

  @override
  String get syncDiagnosticsNotSyncedYet => 'Not synced yet';

  @override
  String syncDiagnosticsLastSynced(String relativeTime) {
    return 'Last synced $relativeTime';
  }

  @override
  String get syncDiagnosticsLastError => 'Last error';

  @override
  String get syncDiagnosticsSyncNow => 'Sync now';

  @override
  String get syncDiagnosticsRetryFailed => 'Retry failed';

  @override
  String get syncDiagnosticsConnectionLost =>
      'Connection lost. We’ll retry automatically.';

  @override
  String get syncDiagnosticsServerRejected =>
      'The server rejected the change. We’ll retry automatically.';

  @override
  String get syncDiagnosticsRetryNextCycle =>
      'Sync will retry on the next cycle.';

  @override
  String get syncDiagnosticsGenericError =>
      'We couldn’t sync just now. Use Sync now to try again.';

  @override
  String get syncDiagnosticsChanges => 'Changes';

  @override
  String get syncDiagnosticsChangesEmpty => 'No changes are waiting to sync.';

  @override
  String get syncDiagnosticsAttachments => 'Attachments';

  @override
  String get syncDiagnosticsAttachmentsEmpty =>
      'No attachments are waiting to upload.';

  @override
  String get syncDiagnosticsConflicts => 'Conflicts';

  @override
  String get syncDiagnosticsConflictsEmpty => 'No conflicts need review.';

  @override
  String get syncDiagnosticsModules => 'Modules';

  @override
  String get syncDiagnosticsModulesEmpty => 'No cached data yet.';

  @override
  String get syncDiagnosticsRetry => 'Retry';

  @override
  String get syncDiagnosticsMarkReviewed => 'Mark as reviewed';

  @override
  String syncDiagnosticsAttachmentsUploading(int completed, int total) {
    return 'Uploading $completed of $total attachments';
  }

  @override
  String syncDiagnosticsAttachmentsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attachments waiting',
      one: '1 attachment waiting',
      zero: 'No attachments waiting',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsAttachmentsFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attachments failed',
      one: '1 attachment failed',
      zero: 'No failed attachments',
    );
    return '$_temp0';
  }

  @override
  String get syncDiagnosticsCreate => 'Create';

  @override
  String get syncDiagnosticsUpdate => 'Update';

  @override
  String get syncDiagnosticsDelete => 'Delete';

  @override
  String syncDiagnosticsMutation(String operation, String entity) {
    return '$operation $entity';
  }

  @override
  String syncDiagnosticsQueued(String relativeTime) {
    return 'Queued $relativeTime';
  }

  @override
  String syncDiagnosticsFailedAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Failed after $count attempts',
      one: 'Failed after 1 attempt',
      zero: 'Failed before the first retry',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsConflictResolved(String entity, String kind) {
    return '$entity conflict resolved ($kind)';
  }

  @override
  String syncDiagnosticsConflictWinner(String relativeTime, String winner) {
    return 'Resolved $relativeTime · $winner won';
  }

  @override
  String get syncDiagnosticsEntityItem => 'Item';

  @override
  String get syncDiagnosticsEntitySpoolUse => 'Spool use';

  @override
  String get syncDiagnosticsEntitySpoolWeight => 'Spool weight';

  @override
  String get syncDiagnosticsEntityMeterReading => 'Meter reading';

  @override
  String get syncDiagnosticsEntityMaintenance => 'Maintenance';

  @override
  String get syncDiagnosticsEntityRecipe => 'Recipe';

  @override
  String get syncDiagnosticsEntityTemplate => 'Template';

  @override
  String get syncDiagnosticsEntityWardrobeItem => 'Wardrobe item';

  @override
  String get syncDiagnosticsConflictServerNewer => 'server newer';

  @override
  String get syncDiagnosticsConflictLocalNewer => 'local newer';

  @override
  String get syncDiagnosticsConflictServerRemoved => 'server removed';

  @override
  String get syncDiagnosticsConflictLocalRemoved => 'local removed';

  @override
  String get syncDiagnosticsConflictMerged => 'merged';

  @override
  String get syncDiagnosticsConflictIdempotency => 'sync recorded differently';

  @override
  String get syncDiagnosticsJustNow => 'just now';

  @override
  String syncDiagnosticsMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get notifierTestAction => 'Test notifier';

  @override
  String get notifierIsInactive => 'Inactive';

  @override
  String get adminSupportIconGithub => 'GitHub';

  @override
  String get adminSupportIconPaypal => 'PayPal';

  @override
  String get adminAiSaveError => 'The AI configuration could not be saved.';

  @override
  String get adminAiSubtitle =>
      'Review and update the server-provided AI and MCP options.';

  @override
  String get adminAuthActionError =>
      'The authentication provider change could not be completed.';

  @override
  String adminAuthProviderMetadata(String clientId, String status) {
    return '$clientId · $status';
  }

  @override
  String get adminAuthSubtitle =>
      'Manage the OIDC providers available for instance sign-in.';

  @override
  String get adminBackToDashboard => 'Back to dashboard';

  @override
  String get adminBackupActionError =>
      'The backup action could not be completed.';

  @override
  String adminBackupFileMetadata(String size, String date) {
    return '$size · $date';
  }

  @override
  String get adminBackupLoadError => 'Backup files could not be loaded.';

  @override
  String get adminBackupNoNextRun => 'No next run scheduled';

  @override
  String get adminBackupSchedulesEmptyBody =>
      'Add a schedule to create backups automatically.';

  @override
  String get adminBackupSchedulesEmptyHeading => 'No backup schedules';

  @override
  String get adminBackupSchedulesLoadError =>
      'Backup schedules could not be loaded.';

  @override
  String adminBackupSizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String get adminBackupSubtitle =>
      'Export, restore, and schedule protected instance snapshots.';

  @override
  String get adminBrandingLogoReady =>
      'The selected logo will be uploaded when you save.';

  @override
  String get adminBrandingLogoSemanticLabel => 'Current instance logo';

  @override
  String get adminBrandingSaveError =>
      'The branding settings could not be saved.';

  @override
  String get adminBrandingSubtitle =>
      'Control the public identity, links, and logo for this instance.';

  @override
  String get adminCollectionActionError =>
      'The collection change could not be completed.';

  @override
  String adminCollectionMetadata(String owner, String members) {
    return '$owner · $members';
  }

  @override
  String get adminCollectionOwnerUnknown => 'Owner unavailable';

  @override
  String get adminCollectionsSubtitle =>
      'Review instance collections, membership, and data removal.';

  @override
  String get adminFileUploadUnavailable =>
      'File upload is not available on this platform.';

  @override
  String get adminHelpLinksDescription =>
      'Set the destinations used for documentation, bug reports, and feature requests.';

  @override
  String get adminInstanceFeaturesDescription =>
      'Choose which instance-wide product capabilities are available.';

  @override
  String get adminInstanceLimitsDescription =>
      'Set non-negative limits enforced for new and existing accounts.';

  @override
  String get adminInstanceLocalizationDescription =>
      'Set the default currency and time zone used by the instance.';

  @override
  String get adminInstanceRegistrationDescription =>
      'Control who can register and which sign-in safeguards are required.';

  @override
  String get adminInstanceSettingsSubtitle =>
      'Manage registration, defaults, limits, and instance-wide capabilities.';

  @override
  String get adminInstanceSubscriptionsDescription =>
      'Enable subscriptions and set the account grace period.';

  @override
  String get adminLandingPageSaveError =>
      'The landing page could not be saved.';

  @override
  String get adminLandingPageSubtitle =>
      'Edit the public HTML shown before users sign in.';

  @override
  String get adminLinkIcon => 'Icon';

  @override
  String get adminMcpAccessLevelDescription =>
      'Choose the highest operation level granted to MCP clients.';

  @override
  String get adminMcpAdminOperationsDescription =>
      'Allow MCP clients to request instance administration operations.';

  @override
  String get adminMcpConfigurationSubtitle =>
      'Control runtime access for the instance MCP service.';

  @override
  String get adminMcpRuntimeDescription =>
      'Turn the instance MCP service on or off.';

  @override
  String get adminMcpRuntimeSection => 'MCP service';

  @override
  String get adminModuleActionError => 'The module state could not be changed.';

  @override
  String get adminModulesSubtitle =>
      'Control which server modules are active for this instance.';

  @override
  String get adminRemoveMemberError =>
      'The member could not be removed from the collection.';

  @override
  String get adminRoleEditor => 'Editor';

  @override
  String get adminRoleOwner => 'Owner';

  @override
  String get adminRoleViewer => 'Viewer';

  @override
  String get adminSubscriptionsSubtitle =>
      'Manage subscription tiers and assign them to users.';

  @override
  String get adminSupportLinksDescription =>
      'Add the public support destinations displayed throughout the app.';

  @override
  String get adminSupportLinksEmpty => 'No support links have been added.';

  @override
  String get adminSupportLinksLoadError => 'Support links could not be loaded.';

  @override
  String get adminSupportLinksSaveError =>
      'The support links could not be saved.';

  @override
  String get adminSupportLinksSaved => 'Support links saved.';

  @override
  String get adminSupportLinksSubtitle =>
      'Manage help and support destinations for this instance.';

  @override
  String get adminAuthAllowedDomains => 'Allowed email domains';

  @override
  String get adminAuthAllowedDomainsHelper =>
      'Separate with commas. Leave empty to allow any domain.';

  @override
  String get adminAuthAuthUrl => 'Authorization URL';

  @override
  String get adminAuthAutoRedirect => 'Redirect to this provider';

  @override
  String get adminAuthAutoRedirectHelper =>
      'Skip the sign-in page and go straight to the provider.';

  @override
  String get adminAuthAutoRegister => 'Create accounts automatically';

  @override
  String get adminAuthAutoRegisterHelper =>
      'New users get an account the first time they sign in.';

  @override
  String get adminAuthButtonText => 'Sign-in button text';

  @override
  String get adminAuthClientSecretKeep =>
      'Leave empty to keep the current secret.';

  @override
  String get adminAuthCreated => 'Provider added.';

  @override
  String adminAuthDeleteNamedTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get adminAuthDeleted => 'Provider deleted.';

  @override
  String get adminAuthDisableInstead => 'Disable instead';

  @override
  String get adminAuthDisabledInstead =>
      'Provider disabled. Linked accounts were kept.';

  @override
  String get adminAuthIssuerUrl => 'Issuer URL';

  @override
  String get adminAuthLinkedUsersBody =>
      'Some users sign in with this provider, so it can\'t be deleted. Disable it instead? Their accounts are kept.';

  @override
  String get adminAuthLinkedUsersTitle => 'Provider in use';

  @override
  String get adminAuthPresetCustom => 'Custom OAuth 2.0';

  @override
  String get adminAuthPresetGithub => 'GitHub';

  @override
  String get adminAuthPresetGoogle => 'Google';

  @override
  String get adminAuthPresetOidc => 'OpenID Connect';

  @override
  String get adminAuthProviderType => 'Provider type';

  @override
  String get adminAuthRedirectUrl => 'Redirect URL';

  @override
  String get adminAuthRedirectUrlHelper =>
      'Register this URL with the provider.';

  @override
  String get adminAuthScopes => 'Scopes';

  @override
  String get adminAuthScopesHelper =>
      'Separate with spaces. Leave empty for the provider defaults.';

  @override
  String get adminAuthSlug => 'Identifier';

  @override
  String get adminAuthSlugHelper =>
      'Lowercase letters, numbers and dashes. Part of the sign-in URL; can\'t be changed later.';

  @override
  String get adminAuthSlugInvalid =>
      'Use lowercase letters, numbers and dashes.';

  @override
  String adminAuthToggleSemantics(String name) {
    return 'Enable $name';
  }

  @override
  String get adminAuthTokenUrl => 'Token URL';

  @override
  String get adminAuthUpdated => 'Provider updated.';

  @override
  String get adminAuthUserinfoUrl => 'User info URL';

  @override
  String get adminBackupActionsHint =>
      'Backups cover the collection you are currently using.';

  @override
  String get adminBackupCancelJob => 'Cancel';

  @override
  String get adminBackupDayOfMonth => 'Day of month';

  @override
  String get adminBackupDayOfMonthHelper =>
      'Days 29 to 31 are not available so every month runs.';

  @override
  String adminBackupDayOfMonthValue(int day) {
    return 'Day $day';
  }

  @override
  String get adminBackupDayOfWeek => 'Day of week';

  @override
  String get adminBackupDeleted => 'Backup deleted.';

  @override
  String adminBackupDestinationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extra destinations',
      one: '1 extra destination',
      zero: 'Stored on the server',
    );
    return '$_temp0';
  }

  @override
  String get adminBackupDestinationsNote =>
      'Remote destinations (S3, WebDAV, Google Drive) are managed in the web admin and kept when you edit a schedule here.';

  @override
  String get adminBackupExportDone => 'Backup created.';

  @override
  String get adminBackupFrequency => 'Frequency';

  @override
  String get adminBackupFrequencyDaily => 'Daily';

  @override
  String get adminBackupFrequencyMonthly => 'Monthly';

  @override
  String get adminBackupFrequencyWeekly => 'Weekly';

  @override
  String get adminBackupImportDone => 'Restore finished.';

  @override
  String get adminBackupImporting => 'Restoring…';

  @override
  String get adminBackupIncludeAttachments => 'Include attachments';

  @override
  String get adminBackupInvalidArchive =>
      'This file isn\'t a valid Hoomi backup.';

  @override
  String get adminBackupJobFailed => 'The backup job failed.';

  @override
  String get adminBackupJobRunning =>
      'A backup or restore is already running. Try again when it finishes.';

  @override
  String get adminBackupJobUnknown =>
      'Lost track of the job. Pull to refresh to check its result.';

  @override
  String get adminBackupJobWarnings => 'Finished with warnings.';

  @override
  String adminBackupLastRun(String date) {
    return 'Last run $date';
  }

  @override
  String get adminBackupNeverRun => 'Not run yet';

  @override
  String get adminBackupOwnerOnly =>
      'Only the collection owner can manage backups.';

  @override
  String get adminBackupRestoreConfirmAction => 'Replace data';

  @override
  String adminBackupRestoreConfirmBody(String file) {
    return 'All current data in this collection will be deleted and replaced with the contents of $file. This can\'t be undone.';
  }

  @override
  String get adminBackupRestoreConfirmTitle => 'Replace all data?';

  @override
  String get adminBackupRetention => 'Backups to keep';

  @override
  String get adminBackupRetentionHelper =>
      'Between 1 and 100. Older backups are removed.';

  @override
  String get adminBackupScheduleDeleted => 'Schedule deleted.';

  @override
  String get adminBackupScheduleEnabled => 'Schedule active';

  @override
  String get adminBackupScheduleSaved => 'Schedule saved.';

  @override
  String get adminBackupScheduledBadge => 'Scheduled';

  @override
  String get adminBackupStrategyMergeHelp =>
      'Adds records from the backup and keeps existing data.';

  @override
  String get adminBackupStrategyReplaceHelp =>
      'Deletes current data, then restores the backup. Can\'t be undone.';

  @override
  String get adminBackupTimeOfDay => 'Time (UTC)';

  @override
  String adminBackupTimeUtc(String time) {
    return '$time UTC';
  }

  @override
  String get adminBrandingLogoFormats => 'PNG, JPEG or WebP image.';

  @override
  String get adminBrandingLogoRemoved => 'Logo removed.';

  @override
  String get adminBrandingSaved => 'Branding saved.';

  @override
  String get adminErrorForbidden => 'You don\'t have permission to do this.';

  @override
  String get adminErrorOffline =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get adminInstanceMaintenanceDescription =>
      'Plan a weekly one-hour window for updates.';

  @override
  String get adminInstanceMaintenanceSection => 'Maintenance window';

  @override
  String get adminInstanceSecurityDescription =>
      'Choose how long security events are kept.';

  @override
  String get adminInstanceSecuritySection => 'Security events';

  @override
  String get adminKeepEditing => 'Keep editing';

  @override
  String get adminLandingPageModeCode => 'Custom HTML';

  @override
  String get adminLandingPageModeDescription =>
      'Choose what visitors see before they sign in.';

  @override
  String get adminLandingPageModeLabel => 'Page type';

  @override
  String get adminLandingPageModeVisual => 'Standard layout';

  @override
  String get adminLandingPageSanitizedNote =>
      'Scripts, event handlers and embedded frames are removed when you save.';

  @override
  String get adminLandingPageSaved => 'Landing page saved.';

  @override
  String get adminLandingPageVisualHelper =>
      'Hero, features and call to action. Edit its text in the web admin.';

  @override
  String get adminMaintenanceBanner => 'Show a banner before maintenance';

  @override
  String get adminMaintenanceDay => 'Day';

  @override
  String get adminMaintenanceEnabled => 'Enable maintenance window';

  @override
  String get adminMaintenanceTime => 'Start time (UTC)';

  @override
  String get adminMaintenanceTimeInvalid =>
      'Use 24-hour HH:MM, for example 02:00.';

  @override
  String get adminMcpAccessFull => 'Full access';

  @override
  String get adminMcpAccessFullHelp => 'Read, change and delete data.';

  @override
  String get adminMcpAccessReadOnly => 'Read only';

  @override
  String get adminMcpAccessReadOnlyHelp =>
      'AI assistants can look things up but not change them.';

  @override
  String get adminMcpAccessReadWrite => 'Read and write';

  @override
  String get adminMcpAccessReadWriteHelp =>
      'Read data and create or update records.';

  @override
  String get adminMcpApiKeysBody =>
      'AI assistants connect with personal API keys. Each key can be limited further.';

  @override
  String get adminMcpApiKeysTitle => 'API keys';

  @override
  String get adminMcpManageApiKeys => 'Manage API keys';

  @override
  String get adminMcpScopeNote =>
      'Applies to the collection you are currently using.';

  @override
  String get adminModuleNotInPlan => 'Not included in the current plan';

  @override
  String get adminModuleRequired => 'Required';

  @override
  String get adminPositiveIntegerError => 'Enter a whole number of 1 or more.';

  @override
  String get adminReplaceLogo => 'Replace logo';

  @override
  String get adminScopeActiveCollection =>
      'Changes apply to the collection you are currently using.';

  @override
  String get adminSecurityExportBeforePurge =>
      'Export events before they are deleted';

  @override
  String get adminSecurityRetentionDays => 'Keep events for (days)';

  @override
  String get adminStorageLimitHelper => 'In MB. 0 means unlimited.';

  @override
  String adminSupportLinkNumber(int number) {
    return 'Link $number';
  }

  @override
  String get adminTierActionError =>
      'The subscription tier change could not be completed.';

  @override
  String adminTierMonthlyPrice(String price) {
    return '$price per month';
  }

  @override
  String get adminUnblockActionError =>
      'The unblock request could not be completed.';

  @override
  String get adminUnblockSubtitle =>
      'Review blocked-account requests and record a decision.';

  @override
  String get adminUserActionError =>
      'The user account change could not be completed.';

  @override
  String adminUserMetadata(String email, String role) {
    return '$email · $role';
  }

  @override
  String get adminUserSubscriptionActionError =>
      'The user subscription change could not be completed.';

  @override
  String get adminUsersSubtitle =>
      'Find users and manage their access and instance role.';

  @override
  String get adminFilterAll => 'All';

  @override
  String get adminUsersFilterBlocked => 'Blocked';

  @override
  String get adminNoMatchesHeading => 'No matches';

  @override
  String get adminNoExpirationUnsupported =>
      'An existing expiry date can be moved but not removed.';

  @override
  String get adminUsersFilterSuperusers => 'Admins';

  @override
  String get adminUsersSort => 'Sort users';

  @override
  String get adminUsersSortName => 'Name';

  @override
  String get adminUsersSortEmail => 'Email';

  @override
  String get adminUsersSortNewest => 'Newest first';

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users',
      one: '1 user',
    );
    return '$_temp0';
  }

  @override
  String get adminUserBadgeSuperuser => 'Admin';

  @override
  String get adminUserBadge2fa => '2FA on';

  @override
  String get adminUserBadgeYou => 'You';

  @override
  String adminUserMembership(String collection, String role) {
    return '$collection ($role)';
  }

  @override
  String get adminUserNoCollections => 'Not in any collection';

  @override
  String adminBlockUserNamedTitle(String name) {
    return 'Block $name?';
  }

  @override
  String get adminBlockUserNamedBody =>
      'They\'re signed out everywhere and can\'t use Hoomi until you unblock them.';

  @override
  String adminUnblockUserNamedTitle(String name) {
    return 'Unblock $name?';
  }

  @override
  String get adminUnblockUserNamedBody => 'They can sign in again right away.';

  @override
  String adminDeleteUserNamedTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get adminDeleteUserNamedBody =>
      'Their account and personal data are permanently removed. This can\'t be undone.';

  @override
  String get adminUserBlocked => 'User blocked';

  @override
  String get adminUserUnblocked => 'User unblocked';

  @override
  String get adminUserDeleted => 'User deleted';

  @override
  String get adminUnblockFilterPending => 'Pending';

  @override
  String get adminUnblockFilterApproved => 'Approved';

  @override
  String get adminUnblockFilterDenied => 'Denied';

  @override
  String adminUnblockRequestedOn(String date) {
    return 'Requested $date';
  }

  @override
  String adminUnblockAdminReason(String reason) {
    return 'Reason given: $reason';
  }

  @override
  String get adminUnblockApprovedToast =>
      'Request approved. The user can sign in again.';

  @override
  String get adminUnblockDeniedToast => 'Request denied';

  @override
  String get adminUnblockNoneHeading => 'No requests';

  @override
  String get adminUnblockNoneBody => 'No unblock requests match this filter.';

  @override
  String get adminUnblockDenyHelper => 'The user sees this reason.';

  @override
  String get adminCollectionsSearch => 'Search collections';

  @override
  String adminCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count collections',
      one: '1 collection',
    );
    return '$_temp0';
  }

  @override
  String adminCollectionCreatedOn(String date) {
    return 'Created $date';
  }

  @override
  String get adminCollectionRequires2fa => '2FA required';

  @override
  String adminDeleteCollectionNamedTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get adminCollectionDeleted => 'Collection deleted';

  @override
  String get adminMemberChangeRole => 'Change role';

  @override
  String adminMemberChangeRoleTitle(String name) {
    return 'Role for $name';
  }

  @override
  String get adminRolesLoadError => 'Roles couldn\'t be loaded.';

  @override
  String get adminMemberRoleUpdated => 'Role updated';

  @override
  String get adminMemberRoleUpdateError => 'The role couldn\'t be changed.';

  @override
  String get adminMemberRemoved => 'Member removed';

  @override
  String get adminTierFree => 'Free';

  @override
  String adminTierPriceInterval(String price, String interval) {
    return '$price · $interval';
  }

  @override
  String get adminBillingNone => 'No billing interval';

  @override
  String get adminBillingMonthly => 'Monthly';

  @override
  String get adminBillingQuarterly => 'Quarterly';

  @override
  String get adminBillingAnnual => 'Yearly';

  @override
  String get adminBillingLifetime => 'Lifetime';

  @override
  String get adminTierBadgeDefault => 'Default';

  @override
  String get adminTierBadgeTrial => 'Trial';

  @override
  String get adminTierBadgeInactive => 'Inactive';

  @override
  String get adminTierUnlimited => 'Unlimited';

  @override
  String adminTierLimitValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get adminTierLimitCollections => 'Collections';

  @override
  String get adminTierLimitMembers => 'Members per collection';

  @override
  String get adminTierLimitGuests => 'Guests per collection';

  @override
  String get adminTierLimitStorageMb => 'Storage (MB)';

  @override
  String get adminTierLimitAiCalls => 'AI calls per month';

  @override
  String get adminTierLimitApiPerMinute => 'API requests per minute';

  @override
  String get adminTierLimitApiPerHour => 'API requests per hour';

  @override
  String get adminTierTrialDays => 'Trial length (days)';

  @override
  String get adminTierSectionDetails => 'Details';

  @override
  String get adminTierSectionPricing => 'Pricing';

  @override
  String get adminTierSectionLimits => 'Limits';

  @override
  String get adminTierSectionOptions => 'Options';

  @override
  String get adminTierSlug => 'Slug';

  @override
  String get adminTierSlugHelper =>
      'Lowercase letters, numbers and dashes, e.g. pro-plan.';

  @override
  String get adminTierSlugError =>
      'Use lowercase letters, numbers and dashes only.';

  @override
  String get adminTierDescription => 'Description';

  @override
  String get adminTierCurrency => 'Currency';

  @override
  String get adminTierCurrencyError =>
      'Enter a 3-letter currency code, e.g. USD.';

  @override
  String get adminTierBillingInterval => 'Billing interval';

  @override
  String get adminTierLimitsHelper => '0 means unlimited.';

  @override
  String get adminTierActive => 'Active';

  @override
  String get adminTierActiveHelper =>
      'Only active tiers can be given to users.';

  @override
  String get adminTierDefault => 'Default tier';

  @override
  String get adminTierDefaultHelper => 'New users get this tier.';

  @override
  String get adminTierTrial => 'Trial tier';

  @override
  String get adminTierTrialHelper => 'Ends after the trial length.';

  @override
  String get adminTierSortOrder => 'Sort order';

  @override
  String get adminWholeNumberError => 'Enter a whole number, 0 or more.';

  @override
  String get adminTierCreated => 'Tier created';

  @override
  String get adminTierSaved => 'Tier saved';

  @override
  String get adminTierDeactivated => 'Tier deleted. Users who have it keep it.';

  @override
  String adminDeleteTierNamedTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get adminDeleteTierSoftBody =>
      'No one new can be given this tier. Users who have it keep it until you change their subscription.';

  @override
  String get adminManageSubscription => 'Manage subscription';

  @override
  String get adminNoSubscription => 'No subscription';

  @override
  String adminSubscriptionExpires(String date) {
    return 'Expires $date';
  }

  @override
  String get adminSubscriptionNeverExpires => 'Never expires';

  @override
  String get adminSubscriptionStripe => 'Billed by Stripe';

  @override
  String get adminSubStatusActive => 'Active';

  @override
  String get adminSubStatusTrial => 'Trial';

  @override
  String get adminSubStatusExpired => 'Expired';

  @override
  String get adminSubStatusCancelled => 'Cancelled';

  @override
  String get adminSubStatusSuspended => 'Suspended';

  @override
  String get adminNoExpiration => 'No expiration';

  @override
  String get adminExpiryDate => 'Expiry date';

  @override
  String get adminChooseExpiryDate => 'Choose date';

  @override
  String get adminQuickAdd30Days => '+30 days';

  @override
  String get adminQuickAdd3Months => '+3 months';

  @override
  String get adminQuickAdd1Year => '+1 year';

  @override
  String get adminSubscriptionNotes => 'Notes';

  @override
  String get adminStripeManagedTitle => 'Billed through Stripe';

  @override
  String get adminStripeManagedBody =>
      'Changing this subscription here doesn\'t change what Stripe bills.';

  @override
  String get adminChangeAnyway => 'Change anyway';

  @override
  String get adminSubscriptionUpdated => 'Subscription updated';

  @override
  String get adminSelectAllVisible => 'Select all';

  @override
  String adminSelectUser(String name) {
    return 'Select $name';
  }

  @override
  String get adminClearSelection => 'Clear selection';

  @override
  String adminBulkAssignTitle(String tier) {
    return 'Give $tier to the selected users?';
  }

  @override
  String adminBulkAssignBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users get this tier.',
      one: '1 user gets this tier.',
    );
    return '$_temp0';
  }

  @override
  String adminBulkAssignDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tier given to $count users',
      one: 'Tier given to 1 user',
    );
    return '$_temp0';
  }

  @override
  String adminBulkAssignPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users couldn\'t be updated and are still selected.',
      one: '1 user couldn\'t be updated and is still selected.',
    );
    return '$_temp0';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get disabled => 'Disabled';

  @override
  String get moreOptions => 'More options';

  @override
  String get profileEditDescription =>
      'Update your display name and email address.';

  @override
  String get profileSecurityDescription =>
      'Manage sign-in methods, sessions, and account security.';

  @override
  String profileAccountOverviewSemantics(String name, String email) {
    return 'Account for $name, $email';
  }

  @override
  String get securityPageDescription =>
      'Manage how you sign in, review account activity, and protect your data.';

  @override
  String get securityAuthenticationSection => 'Sign-in security';

  @override
  String get securityActivitySection => 'Activity and account';

  @override
  String get securityActionError =>
      'Hoomi could not complete that security action. Check the connection and try again.';

  @override
  String get securitySessionsRetry => 'Reload sessions';

  @override
  String get securityEventsRetry => 'Reload events';

  @override
  String get securityEventLoginSuccess => 'Successful sign-in';

  @override
  String get securityEventUnknown => 'Security activity';

  @override
  String get securityPasskeyUnavailable =>
      'Passkey management is not available in this app yet.';

  @override
  String get authSocialDivider => 'or continue with';

  @override
  String authSocialContinueWith(String provider) {
    return 'Continue with $provider';
  }

  @override
  String get authSocialSso => 'Sign in with single sign-on';

  @override
  String get authSocialLoginFailed =>
      'Sign-in with that provider didn\'t finish. Please try again.';

  @override
  String get authSocialOpenFailed => 'Couldn\'t open the browser.';

  @override
  String get profileReauthTitle => 'Confirm it\'s you';

  @override
  String get profileReauthBody =>
      'Enter your password or a two-factor code to continue.';

  @override
  String get profileReauthPassword => 'Password';

  @override
  String get profileReauthCode => '2FA or recovery code';

  @override
  String get profileReauthUseCode => 'Use a 2FA or recovery code instead';

  @override
  String get profileReauthUsePassword => 'Use your password instead';

  @override
  String get profileReauthWrong => 'That didn\'t match. Try again.';

  @override
  String get profileReauthConfirm => 'Confirm';

  @override
  String get profileEmailTaken =>
      'This email is already used by another account.';

  @override
  String get profileSessionsSignOutOthers => 'Sign out all other devices';

  @override
  String get profileSessionsSignOutOthersBody =>
      'Every other device signed in to your account will be signed out. This device stays signed in.';

  @override
  String profileSessionsSignedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Signed out $count devices.',
      one: 'Signed out 1 device.',
      zero: 'No other devices were signed in.',
    );
    return '$_temp0';
  }

  @override
  String get profileEventsShowMore => 'Show older events';

  @override
  String get profileEventEmailChanged => 'Email address changed';

  @override
  String get profileEventSessionRevoked => 'Session signed out';

  @override
  String get profileEventLoginFailed => 'Failed sign-in attempt';

  @override
  String get profileEventPasskeyAdded => 'Passkey added';

  @override
  String get profileEventPasskeyRemoved => 'Passkey removed';

  @override
  String get profilePasskeyAddOnWeb =>
      'To add a passkey, open Hoomi in a web browser.';

  @override
  String get profilePasskeyUnnamed => 'Passkey';

  @override
  String profilePasskeyLastUsed(String date) {
    return 'Last used $date';
  }

  @override
  String profilePasskeyAddedOn(String date) {
    return 'Added $date';
  }

  @override
  String get profilePasskeyRename => 'Rename';

  @override
  String get profilePasskeyRenameTitle => 'Rename passkey';

  @override
  String get profilePasskeyNameLabel => 'Name';

  @override
  String get profilePasskeyRemove => 'Remove';

  @override
  String get profilePasskeyRemoveTitle => 'Remove this passkey?';

  @override
  String get profilePasskeyRemoveBody =>
      'You won\'t be able to use it to sign in anymore.';

  @override
  String get profilePasskeyRemoved => 'Passkey removed.';

  @override
  String get profilePasskeyRenamed => 'Passkey renamed.';

  @override
  String get profileLinkAccount => 'Link another account';

  @override
  String get profileLinkAccountPick => 'Choose a provider to link';

  @override
  String get profileLinkOpenFailed =>
      'Couldn\'t start linking. Check the connection and try again.';

  @override
  String get profileLinkSuccess => 'Account linked.';

  @override
  String get profileLinkAlreadyLinked =>
      'That account is already linked to a Hoomi user.';

  @override
  String get profileLinkFailed => 'Linking didn\'t finish. Please try again.';

  @override
  String get securityDeleteAccountEmailLabel => 'Account email';

  @override
  String get securityDeleteAccountError =>
      'Hoomi could not delete your account. Your account and data were not changed.';

  @override
  String get securityDisableTotpTitle => 'Remove authenticator app?';

  @override
  String get securityDisableTotpBody =>
      'You will no longer be able to use authenticator codes to sign in. Make sure another sign-in method is available.';

  @override
  String get securityDisableTotpConfirm => 'Remove authenticator';

  @override
  String get securityCopied => 'Copied to clipboard.';

  @override
  String get utilitiesMeterFormSectionBasicTitle => 'Basic Details';

  @override
  String get utilitiesMeterFormSectionBasicDesc =>
      'Core information about this meter.';

  @override
  String get utilitiesMeterFormSectionIdTitle => 'Identification';

  @override
  String get utilitiesMeterFormSectionIdDesc =>
      'Optional details to identify this specific meter.';

  @override
  String get utilitiesMeterFormSectionCustomTitle => 'Customization';

  @override
  String get utilitiesMeterFormSectionCustomDesc =>
      'Appearance and personal notes.';

  @override
  String get expensesFormTemplateSelector => 'Use template';

  @override
  String get expensesFormTemplateNone => 'Start from a template';

  @override
  String get expensesFormAccountNone => 'Choose an account';

  @override
  String get expensesFormCategoryNone => 'None';

  @override
  String get expensesFormDestAccountLabel => 'Destination account';

  @override
  String get expensesFormDestAmountLabel => 'Destination amount';

  @override
  String get expensesFormDateTimeLabel => 'Date & time';

  @override
  String get expensesFormTimeLabel => 'Time';

  @override
  String get expensesFormTagsLabel => 'Tags';

  @override
  String get expensesFormTagsAddAction => 'Add tag';

  @override
  String get expensesFormTagsEmpty => 'No tags assigned';

  @override
  String get expensesFormLocationTitle => 'Location';

  @override
  String get expensesFormLocationSet => 'Location set';

  @override
  String get expensesFormLocationLatitudeLabel => 'Latitude';

  @override
  String get expensesFormLocationLongitudeLabel => 'Longitude';

  @override
  String get expensesFormLocationNameLabel => 'Location name';

  @override
  String get expensesFormLocationClear => 'Clear location';

  @override
  String expensesFormCommentCounter(int count) {
    return '$count/1000';
  }

  @override
  String get expensesFormSplitToggle => 'Split transaction';

  @override
  String get expensesFormSplitAddLine => 'Add split';

  @override
  String get expensesFormSplitRemove => 'Remove';

  @override
  String get expensesFormSplitRemaining => 'Remaining';

  @override
  String get expensesFormSplitInvalidSum =>
      'Split amounts must equal the total amount';

  @override
  String expensesFormPicturesQueueUploadError(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pictures could not be uploaded.',
      one: '1 picture could not be uploaded.',
      zero: 'No pictures uploaded.',
    );
    return '$_temp0';
  }

  @override
  String get expensesFormSaveAndAddAnother => 'Save and add another';

  @override
  String get txFormReceiptPlaceholder => 'Drop or photograph a receipt';

  @override
  String get expensesFormErrorAccountInvalid =>
      'Choose a valid transaction account.';

  @override
  String get expensesFormErrorDestAccountSame =>
      'Destination account must be different from the source account.';

  @override
  String get expensesFormErrorDestAmountInvalid =>
      'Enter the destination amount for the receiving currency.';

  @override
  String get expensesFormErrorDateInvalid =>
      'Choose a valid transaction date and time.';

  @override
  String get expensesCategoryTypeBoth => 'Both';

  @override
  String get expensesCategoryTypeIncome => 'Income only';

  @override
  String get expensesCategoryTypeExpense => 'Expense only';

  @override
  String get expensesCategoryTypeLabel => 'Applies to';

  @override
  String get expensesFormTagsAddNew => 'Add new tag…';

  @override
  String get expensesFormTagsCreateError => 'Couldn\'t create tag';

  @override
  String get expensesFormTagsNewTagHint => 'New tag name';

  @override
  String get expensesFormLocationUseGps => 'Use my location';

  @override
  String get expensesFormLocationPickOnMap => 'Pick on map';

  @override
  String get expensesFormLocationPickOnMapTitle =>
      'Tap the map to set location';

  @override
  String get expensesFormLocationConfirmSelection => 'Use this location';

  @override
  String get expensesFormLocationPermissionDenied =>
      'Location permission denied';

  @override
  String get expensesFormLocationPermissionOpenSettings => 'Open settings';

  @override
  String get expensesFormLocationGpsError => 'Couldn\'t get your location';

  @override
  String get expensesFormLocationGpsServiceOff => 'Turn on location services';

  @override
  String get expensesFormLocationNotPicked => 'Not picked';

  @override
  String get expensesTransactionsAllApply => 'Apply';

  @override
  String get expensesTransactionsAllCalendarView => 'Calendar';

  @override
  String get expensesTransactionsAllClear => 'Clear';

  @override
  String get expensesTransactionsAllDateRangeError =>
      'End date must be after start date. Date filter is not applied until fixed.';

  @override
  String get expensesTransactionsAllDeleteBody =>
      'Are you sure you want to delete the selected transactions?';

  @override
  String get expensesTransactionsAllDeleteError =>
      'Could not delete. Try again.';

  @override
  String expensesTransactionsAllDeleteSelected(int count) {
    return 'Delete ($count)';
  }

  @override
  String get expensesTransactionsAllDeleteTitle => 'Delete transactions';

  @override
  String get expensesTransactionsAllEmptyHeading => 'No transactions match';

  @override
  String get expensesTransactionsAllExport => 'Export';

  @override
  String get expensesExportConfirmBody =>
      'Export all matching transactions to CSV?';

  @override
  String expensesExportConfirmSelectedBody(int count) {
    return 'Export $count selected transactions to CSV?';
  }

  @override
  String expensesTagPickerMore(int count) {
    return '+$count more';
  }

  @override
  String get expensesTransactionsAllFilteredNet => 'Filtered net';

  @override
  String get expensesTransactionsAllFiltersTitle => 'Filters';

  @override
  String get expensesTransactionsAllListView => 'List';

  @override
  String expensesTransactionsAllPageSize(int count) {
    return '$count / page';
  }

  @override
  String get expensesTransactionsAllReset => 'Reset filters';

  @override
  String get expensesTransactionsAllSearch => 'Search note, merchant or place';

  @override
  String expensesTransactionsAllSelected(int count) {
    return '$count selected';
  }

  @override
  String get expensesTransactionsAllSelectedCount => 'Selected';

  @override
  String expensesTransactionsAllShowing(int start, int end, int total) {
    return 'Showing $start-$end of $total';
  }

  @override
  String get expensesTransactionsAllSortAmount => 'Amount';

  @override
  String get expensesTransactionsAllSortAsc => 'Ascending';

  @override
  String get expensesTransactionsAllSortDate => 'Date';

  @override
  String get expensesTransactionsAllSortDesc => 'Descending';

  @override
  String get expensesTransactionsAllSortType => 'Type';

  @override
  String get expensesTransactionsAllTagExcludeAll =>
      'Exclude all selected tags';

  @override
  String get expensesTransactionsAllTagExcludeAny => 'Exclude matching tags';

  @override
  String get expensesTransactionsAllTagMatchAll => 'Match all tags';

  @override
  String get expensesTransactionsAllTagMatchAny => 'Match any tag';

  @override
  String get expensesTransactionsAllViewMode => 'View mode';

  @override
  String get expensesFilterAccountLabel => 'Account';

  @override
  String get expensesFilterAccountAll => 'All accounts';

  @override
  String get expensesFilterCategoryLabel => 'Category';

  @override
  String get expensesFilterCategoryAll => 'All categories';

  @override
  String get expensesFilterTypeLabel => 'Type';

  @override
  String get expensesFilterTypeAll => 'All types';

  @override
  String get expensesFilterDateAll => 'All dates';

  @override
  String get expensesTotalsIncome => 'Income';

  @override
  String get expensesTotalsExpense => 'Expense';

  @override
  String get expensesTotalsNet => 'Net';

  @override
  String get expensesTableCommentColumn => 'Comment';

  @override
  String get expensesTableAccountColumn => 'Account';

  @override
  String get expensesTableActionsColumn => 'Actions';

  @override
  String get expensesPaginationPrevious => 'Previous page';

  @override
  String get expensesPaginationNext => 'Next page';

  @override
  String get expensesFormDetailsSection => 'Details';

  @override
  String get templatesToolsImportTitle => 'Import templates';

  @override
  String get templatesToolsExportTitle => 'Export templates';

  @override
  String get templatesToolsPickFile => 'Pick JSON file';

  @override
  String get templatesToolsNoFileSelected => 'No file selected.';

  @override
  String get templatesToolsExportShared => 'Export ready to share';

  @override
  String get templatesToolsRuleBuilderTitle => 'Import rules';

  @override
  String get templatesToolsRulePatternLabel => 'Payee pattern';

  @override
  String get templatesToolsRulePatternHint => 'e.g. *amazon*';

  @override
  String get templatesToolsRulePatternRequired => 'Payee pattern is required.';

  @override
  String get templatesToolsRuleCategoryLabel => 'Category (optional)';

  @override
  String get templatesToolsRulePriorityLabel => 'Priority';

  @override
  String get templatesToolsRuleAdd => 'Add rule';

  @override
  String get templatesToolsRuleEmpty => 'No rules yet.';

  @override
  String get templatesToolsRuleDelete => 'Delete rule';

  @override
  String get templatesToolsPresetTitle => 'Tag presets';

  @override
  String get templatesToolsPresetSubtitle =>
      'Create suggested tags for a category';

  @override
  String get templatesToolsPresetFood => 'Food';

  @override
  String get templatesToolsPresetTransportation => 'Transportation';

  @override
  String get templatesToolsPresetHealth => 'Health';

  @override
  String get templatesToolsPresetEntertainment => 'Entertainment';

  @override
  String get templatesToolsPresetHome => 'Home';

  @override
  String get templatesToolsPresetCreate => 'Create preset';

  @override
  String templatesToolsPresetCreated(int n) {
    return '$n tags created';
  }

  @override
  String get templatesToolsPresetAlreadyExists =>
      'All tags already exist for this preset.';

  @override
  String get templatesToolsPresetGroupLabel => 'Target tag group';

  @override
  String get templatesToolsPresetGroupRequired => 'Pick a tag group first.';

  @override
  String get templatesToolsClose => 'Close';

  @override
  String get expensesTagsSearchHint => 'Search tags...';

  @override
  String get expensesTagGroupsSearchHint => 'Search tag groups...';

  @override
  String get expensesTagGroupNoTags => 'No tags in this group.';

  @override
  String get expensesDeleteTagBody =>
      'This tag will be permanently deleted and removed from associated items.';

  @override
  String get expensesTagViewModeList => 'List view';

  @override
  String get expensesTagViewModeGrid => 'Grid view';

  @override
  String get locationsLoadErrorFull =>
      'Hoomi could not load locations. Check the connection and try again.';

  @override
  String get locationsReload => 'Reload locations';

  @override
  String get maintenanceNoItemsFound => 'No items found';

  @override
  String moduleOffNotice(String module) {
    return '$module is turned off';
  }

  @override
  String get moduleOffTurnOn => 'Turn on';

  @override
  String get inventoryModuleDescription =>
      'Catalog and track everything you own, room by room.';

  @override
  String get locationsModuleDescription =>
      'Organize storage spaces, rooms, and containers.';

  @override
  String get tagsModuleDescription =>
      'Label and group items for fast filtering.';

  @override
  String get scannerModuleDescription =>
      'Scan barcodes to add items in seconds.';

  @override
  String get maintenanceModuleDescription =>
      'Track upkeep tasks and service reminders for your belongings.';

  @override
  String get calendarModuleDescription =>
      'See maintenance, subscriptions, and other due dates in one place.';

  @override
  String get reportsModuleDescription =>
      'Generate insurance, bill-of-materials, and label reports.';

  @override
  String get utilitiesModuleDescription =>
      'Log meter readings and track utility costs over time.';

  @override
  String get expensesModuleDescription =>
      'Track transactions, budgets, and spending across accounts.';

  @override
  String get printingModuleDescription =>
      'Manage 3D printers, filament spools, and print jobs.';

  @override
  String get recipesModuleDescription =>
      'Plan meals and organize your recipe collection.';

  @override
  String get shoppingModuleDescription =>
      'Build shopping lists and track store trips.';

  @override
  String get shoppingStoreAddAisleFailed => 'Could not add aisle. Try again.';

  @override
  String get shoppingStoreAddAisleTitle => 'Add aisle';

  @override
  String get shoppingStoreAddressOptional => 'Address (optional)';

  @override
  String get shoppingStoresClearSearch => 'Clear search';

  @override
  String shoppingStoresNoMatches(String query) {
    return 'No stores match \"$query\"';
  }

  @override
  String get shoppingStoresSearchHint => 'Search stores…';

  @override
  String get shoppingStoresSortName => 'Name (A–Z)';

  @override
  String get shoppingStoresSortRecent => 'Recently updated';

  @override
  String get shoppingStoresSortTooltip => 'Sort stores';

  @override
  String get subscriptionTrackerModuleDescription =>
      'Track recurring subscriptions and upcoming renewals.';

  @override
  String get templatesModuleDescription =>
      'Reuse item templates to speed up data entry.';

  @override
  String get wardrobeModuleDescription =>
      'Organize your closet, plan outfits, and track wear.';

  @override
  String wardrobeDashboardWidgetWornToday(int count) {
    return '$count worn today';
  }

  @override
  String get wardrobeDashboardWidgetLendingDue => 'Lending due';

  @override
  String get wardrobeDashboardWidgetTopCostPerWear => 'Best cost per wear';

  @override
  String get wardrobeDashboardWidgetEmpty =>
      'Log a wear or lend an item to see it here';

  @override
  String get dashboardUpcomingTitle => 'Upcoming';

  @override
  String get dashboardUpcomingEmpty => 'Nothing due in the next 7 days';

  @override
  String get dashboardUpcomingViewCalendar => 'Calendar';

  @override
  String get dashboardCustomizeTooltip => 'Customize dashboard';

  @override
  String get dashboardCustomizeTitle => 'Customize dashboard';

  @override
  String get dashboardCustomizeReset => 'Reset to default';

  @override
  String get dashboardCustomizeDone => 'Done';

  @override
  String get dashboardDiscoverTitle => 'Discover more modules';

  @override
  String dashboardDiscoverBody(int count) {
    return 'You have $count more modules available to turn on.';
  }

  @override
  String get dashboardDiscoverBrowse => 'Browse modules';

  @override
  String dashboardDiscoverMoreCount(int count) {
    return '+$count more';
  }

  @override
  String dashboardGreetingAfternoonWithUser(String firstName) {
    return 'Good afternoon, $firstName';
  }

  @override
  String get dashboardGreetingAfternoon => 'Good afternoon';

  @override
  String dashboardGreetingEveningWithUser(String firstName) {
    return 'Good evening, $firstName';
  }

  @override
  String get dashboardGreetingEvening => 'Good evening';

  @override
  String get dashboardStatLoading => 'Loading';

  @override
  String get dashboardNoHomeTitle => 'No home found';

  @override
  String get dashboardNoHomeBody =>
      'You aren\'t a member of any home yet. Create your own, or join one with an invite from someone in your household.';

  @override
  String get dashboardNoHomeCreateAction => 'Create a home';

  @override
  String get dashboardNoHomeJoinAction => 'Join with invite code';

  @override
  String get dashboardNoHomeNameLabel => 'Home name';

  @override
  String get dashboardNoHomeNameHint => 'e.g. Our apartment';

  @override
  String get dashboardNoHomeNameRequired => 'Enter a name for your home';

  @override
  String get dashboardNoHomeCreateSubmit => 'Create home';

  @override
  String get dashboardNoHomeCreateError =>
      'Couldn\'t create the home. Try again.';

  @override
  String get dashboardNoHomeCreateLimit =>
      'You\'ve reached the number of homes your plan allows.';

  @override
  String get dashboardNoHomeJoinTitle => 'Join a home';

  @override
  String get dashboardNoHomeJoinBody =>
      'Enter the invite code, or paste the invite link someone shared with you.';

  @override
  String get dashboardNoHomeCodeLabel => 'Invite code or link';

  @override
  String get dashboardNoHomeCodeRequired => 'Enter an invite code or link';

  @override
  String get dashboardNoHomeCodeInvalid =>
      'That isn\'t a valid invite code or link';

  @override
  String get dashboardNoHomeJoinSubmit => 'Join home';

  @override
  String get dashboardNoHomeJoinNotFound =>
      'No invite matches this code. Check it and try again.';

  @override
  String get dashboardNoHomeJoinUnusable =>
      'This invite can\'t be used. It may have expired or been used up, or you may already be a member.';

  @override
  String get dashboardNoHomeJoinFull =>
      'This home has reached its member limit.';

  @override
  String get dashboardNoHomeJoinExpired =>
      'This invite has expired. Ask for a new one.';

  @override
  String get dashboardNoHomeJoinUsedUp =>
      'This invite has already been used up. Ask for a new one.';

  @override
  String get dashboardNoHomeJoinAlreadyMember =>
      'You\'re already a member of this home.';

  @override
  String get dashboardNoHomeOffline =>
      'You\'re offline. Connect to the internet and try again.';

  @override
  String dashboardNoHomeWelcome(String name) {
    return 'Welcome to $name';
  }

  @override
  String get noHomeTitle => 'Name your home';

  @override
  String get noHomeSubtitle => 'Family members you invite will see this name.';

  @override
  String get noHomeInvitePrompt =>
      'Got an invite from someone? You can join their home instead.';

  @override
  String get noHomeJoin => 'Join';

  @override
  String get dashboardHomeLoadErrorTitle => 'Couldn\'t load your home';

  @override
  String get dashboardHomeLoadErrorBody =>
      'Check your connection and try again.';

  @override
  String get dashboardSignOut => 'Sign out';

  @override
  String get dashboardCustomizeHint =>
      'Drag to reorder. Switch off the sections you don\'t need.';

  @override
  String dashboardCustomizeDragHandle(String section) {
    return 'Drag to reorder $section';
  }

  @override
  String get dashboardAllHiddenTitle => 'Your dashboard is empty';

  @override
  String get dashboardAllHiddenBody =>
      'Every section is hidden. Choose what to show here.';

  @override
  String get dashboardUpcomingToday => 'Today';

  @override
  String get dashboardUpcomingTomorrow => 'Tomorrow';

  @override
  String expensesStatisticsHeatmapCellTooltip(
    String date,
    int count,
    String amount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$date: $_temp0 · $amount';
  }

  @override
  String get expensesExplorerNameRequired => 'Enter a name';

  @override
  String get expensesExplorerDetailsSection => 'Details';

  @override
  String get expensesExplorerSettingsSection => 'Settings';

  @override
  String get expensesExplorerEndBeforeStart =>
      'The end date must be on or after the start date.';

  @override
  String get expensesExplorerNotFound => 'This explorer no longer exists.';

  @override
  String get expensesExplorerDeleteError => 'Could not delete the explorer.';

  @override
  String get expensesExplorerResultsTimeBased =>
      'Monthly trend and heatmap explorers have no grouped results. Open Statistics to see them over time.';

  @override
  String get expensesExplorerOpenStatistics => 'Open statistics';

  @override
  String get expensesClusterUnnamed => 'Unnamed cluster';

  @override
  String get expensesClusterAcceptedSuccess => 'Cluster accepted';

  @override
  String get expensesClusterRejectedSuccess => 'Cluster rejected';

  @override
  String get expensesClusterRejectConfirmTitle => 'Reject this cluster?';

  @override
  String get expensesClusterRejectConfirmBody =>
      'These merchant names will stay separate. This can\'t be undone.';

  @override
  String get expensesClusterAcceptCategoryLabel => 'Category (optional)';

  @override
  String get expensesClustersLoadError => 'Could not load merchant clusters.';

  @override
  String get expensesNormalizationRulesLoadError =>
      'Could not load normalization rules.';

  @override
  String expensesClusterSampleMore(int count) {
    return '+$count more';
  }

  @override
  String get expensesEnvelopeFormKindLabel => 'Envelope type';

  @override
  String get expensesEnvelopeFormCadenceLabel => 'Funding frequency';

  @override
  String get expensesEnvelopeFormTargetAmountLabel => 'Target amount';

  @override
  String get expensesEnvelopeFormAmountPerOccurrenceLabel =>
      'Amount per funding';

  @override
  String get expensesEnvelopeFormStartDateLabel => 'Start date (optional)';

  @override
  String get expensesEnvelopeFormFundingAccountPickerLabel => 'Funding account';

  @override
  String get expensesEnvelopeFormNoAccounts =>
      'Create an account first to fund this envelope.';

  @override
  String get expensesEnvelopeFormAmountInvalid =>
      'Enter an amount greater than 0';

  @override
  String get expensesEnvelopeFormDueDateRequired => 'Pick a due date';

  @override
  String get expensesEnvelopeFormEditTitle => 'Edit envelope';

  @override
  String get expensesEnvelopesLoadError => 'Could not load envelopes.';

  @override
  String get expensesEnvelopeLoadError => 'Could not load this envelope.';

  @override
  String get expensesEnvelopeSaveError => 'Could not save the envelope.';

  @override
  String get expensesEnvelopeArchiveError => 'Could not archive the envelope.';

  @override
  String get expensesEnvelopeArchiveCta => 'Archive';

  @override
  String get expensesEnvelopeFundingEventsEmpty => 'No funding events yet.';

  @override
  String expensesEnvelopeDueOn(String date) {
    return 'Due $date';
  }

  @override
  String get expensesEnvelopeStatusCompleted => 'Completed';

  @override
  String expensesEnvelopeProgress(int percent) {
    return '$percent% of target';
  }

  @override
  String get expensesCategoryIconGroupFood => 'Food & Dining';

  @override
  String get expensesCategoryIconGroupTransport => 'Transport & Travel';

  @override
  String get expensesCategoryIconGroupHome => 'Home & Living';

  @override
  String get expensesCategoryIconGroupHealth => 'Health & Wellness';

  @override
  String get expensesCategoryIconGroupShopping => 'Shopping';

  @override
  String get expensesCategoryIconGroupEntertainment => 'Entertainment';

  @override
  String get expensesCategoryIconGroupFinance => 'Finance';

  @override
  String get expensesCategoryIconGroupGeneral => 'General';

  @override
  String get expensesCategoryNameDuplicate =>
      'A category with this name already exists here';

  @override
  String get expensesCategoryParentLockedHasChildren =>
      'This category has subcategories, so it must stay top-level.';

  @override
  String get expensesCategoriesSearchHint => 'Search categories…';

  @override
  String get expensesClearSearch => 'Clear search';

  @override
  String get expensesCategoryFilterAll => 'All';

  @override
  String expensesDeleteCategoryBodyInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count transactions use this category. The category will be hidden, but those transactions keep it.',
      one:
          '1 transaction uses this category. The category will be hidden, but the transaction keeps it.',
    );
    return '$_temp0';
  }

  @override
  String expensesDeleteCategoryBodyChildren(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Its $count subcategories will be deleted too.',
      one: 'Its subcategory will be deleted too.',
    );
    return '$_temp0';
  }

  @override
  String get expensesCategoryResetDefaultsWarning =>
      'This deletes all your categories and restores the default set. Transactions and budgets that use them will lose their category. This cannot be undone.';

  @override
  String get expensesCategorySubcategoryLabel => 'Subcategory';

  @override
  String get expensesBudgetPeriodQuarterly => 'Quarterly';

  @override
  String get expensesBudgetPeriodYearly => 'Yearly';

  @override
  String expensesBudgetOverBy(String amount) {
    return 'Over budget by $amount';
  }

  @override
  String expensesBudgetRemaining(String amount) {
    return '$amount left';
  }

  @override
  String get expensesBudgetProgressLoadError =>
      'Could not load budget progress.';

  @override
  String get expensesBudgetNotFound => 'This budget no longer exists.';

  @override
  String budgetDetailOfLimit(String amount) {
    return 'of $amount';
  }

  @override
  String budgetDetailOver(String amount) {
    return '$amount over budget';
  }

  @override
  String budgetDetailPerDay(int days, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'About $amount a day for $days days',
      one: 'About $amount for the last day',
    );
    return '$_temp0';
  }

  @override
  String budgetDetailDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get budgetDetailLower => 'Lower the limit';

  @override
  String get budgetDetailRaise => 'Raise the limit';

  @override
  String budgetDetailSpentOn(String name) {
    return 'Spent on $name';
  }

  @override
  String get budgetDetailNoSpending =>
      'No spending recorded here yet in this period.';

  @override
  String budgetListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count budgets',
      one: '1 budget',
      zero: 'No budgets',
    );
    return '$_temp0';
  }

  @override
  String get budgetFormBasics => 'Name and amount';

  @override
  String get expensesDeleteTagSuccess => 'Tag deleted';

  @override
  String get expensesEditTagTitle => 'Edit Tag';

  @override
  String get expensesTagNameDuplicate => 'A tag with this name already exists';

  @override
  String get expensesRenameTagGroup => 'Rename group';

  @override
  String get expensesTagGroupNameDuplicate =>
      'A group with this name already exists';

  @override
  String get expensesDeleteTagGroupSuccess => 'Tag group deleted';

  @override
  String get expensesCalendarPreviousMonth => 'Previous month';

  @override
  String get expensesCalendarNextMonth => 'Next month';

  @override
  String expensesTransactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: 'No transactions',
    );
    return '$_temp0';
  }

  @override
  String get expensesExportError => 'Could not export transactions. Try again.';

  @override
  String get expensesTransactionTagsSaveError =>
      'Transaction saved, but its tags could not be updated.';

  @override
  String get expensesTransactionsAllEmptyFilteredBody =>
      'Try changing or clearing your filters.';

  @override
  String get expensesFormCalculatorTooltip => 'Calculator';

  @override
  String get expensesFormModifyBalanceHint =>
      'Enter the wallet\'s new balance. Zero and negative values are allowed.';

  @override
  String get expensesWalletCategoryCash => 'Cash';

  @override
  String get expensesWalletCategoryChecking => 'Checking account';

  @override
  String get expensesWalletCategoryCreditCard => 'Credit card';

  @override
  String get expensesWalletCategoryVirtual => 'Virtual';

  @override
  String get expensesWalletCategoryDebt => 'Debt';

  @override
  String get expensesWalletCategoryReceivables => 'Receivables';

  @override
  String get expensesWalletCategoryInvestment => 'Investment';

  @override
  String get expensesWalletCategorySavings => 'Savings account';

  @override
  String get expensesWalletCategoryDeposit => 'Certificate of deposit';

  @override
  String get expensesWalletsActiveEmpty => 'No active wallets';

  @override
  String get expensesWalletsFirstRunBody =>
      'A wallet is where your money lives — cash, a bank account or a card. Add your first one, then log expenses and income against it.';

  @override
  String get expensesWalletInitialBalanceInvalid => 'Enter a valid amount';

  @override
  String get expensesWalletSetOnceHint =>
      'Can\'t be changed after the wallet is created.';

  @override
  String expensesExchangeRateRefreshedSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Updated from $count sources',
      one: 'Updated from 1 source',
      zero: 'No rate source was updated',
    );
    return '$_temp0';
  }

  @override
  String get expensesExchangeRatesEmptyHint =>
      'Rates are fetched automatically every day. Tap Refresh to fetch them now, or set a custom rate.';

  @override
  String get expensesExchangeRateSamePair => 'Choose two different currencies';

  @override
  String get expensesExchangeRateInvalid => 'Enter a rate greater than 0';

  @override
  String get expensesFormatDateTokensHelper => 'e.g. YYYY-MM-DD, DD/MM/YYYY';

  @override
  String get expensesFormatValueRequired => 'This field is required';

  @override
  String get expensesMcpProbeError =>
      'Couldn\'t reach the MCP endpoint. Check your connection and try again.';

  @override
  String get expensesImportAccountHelper =>
      'Imported transactions are added to this account.';

  @override
  String get expensesImportAccountLabel => 'Import into account';

  @override
  String get expensesImportAccountsLoadError => 'Couldn\'t load your accounts.';

  @override
  String get expensesImportAnother => 'Import another file';

  @override
  String get expensesImportBatchesEmptyBody =>
      'Every file you import appears here, so you can undo it later.';

  @override
  String get expensesImportChangeFile => 'Choose another file';

  @override
  String get expensesImportClustersLoadError =>
      'Couldn\'t load merchant clusters.';

  @override
  String expensesImportClustersTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get expensesImportFileEmpty => 'This file is empty.';

  @override
  String get expensesImportFileReadError =>
      'Couldn\'t read the selected file. Try again.';

  @override
  String expensesImportFileTooLarge(int mb) {
    return 'This file is too large. The limit is $mb MB.';
  }

  @override
  String get expensesImportFormatCsvDefault => 'CSV (Hoomi template)';

  @override
  String get expensesImportFormatHelper =>
      'Detected from the file name. Change it if the preview looks wrong.';

  @override
  String get expensesImportJobPollError =>
      'Couldn\'t check the import status. Retrying…';

  @override
  String get expensesImportJobResume => 'Check again';

  @override
  String get expensesImportJobStalledTitle =>
      'Import is taking longer than expected';

  @override
  String get expensesImportJobStoppedTracking =>
      'Stopped tracking — the import keeps running in the background.';

  @override
  String get expensesImportJobStopTracking => 'Stop tracking';

  @override
  String get expensesImportNoAccounts =>
      'Create an account first, then import into it.';

  @override
  String get expensesImportNormalizationRulesLoadError =>
      'Couldn\'t load normalization rules.';

  @override
  String get expensesImportPreviewNoRows =>
      'No transactions were found. Check that the format matches your file.';

  @override
  String get expensesImportReviewHint =>
      'Tap Preview to check the first rows before importing.';

  @override
  String expensesImportRollbackBody(int count, String filename) {
    return 'All $count transactions imported from “$filename” will be deleted. This can\'t be undone.';
  }

  @override
  String get expensesImportRuleFormDescription =>
      'When a transaction\'s description contains the pattern, it gets this category.';

  @override
  String get expensesImportRulePatternHintContains =>
      'e.g. amazon (not case-sensitive)';

  @override
  String get expensesImportRulePriorityHelper =>
      'Higher numbers are checked first.';

  @override
  String get expensesImportRulesEmptyBody =>
      'Rules assign a category automatically when an imported description matches.';

  @override
  String expensesImportRunConfirmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count transactions',
      one: 'Import 1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get expensesImportStepFile => 'Choose a file';

  @override
  String get expensesImportStepImport => 'Import';

  @override
  String get expensesImportStepImportHint =>
      'Transactions that were already imported are skipped automatically.';

  @override
  String get expensesImportStepReview => 'Review';

  @override
  String get expensesImportStepSettings => 'Account and format';

  @override
  String get expensesImportTabNew => 'New import';

  @override
  String get expensesImportUnsupportedFile =>
      'This file type isn\'t supported. Choose a CSV, OFX, QFX, QIF, Excel or bank statement file.';

  @override
  String get expensesImportViewBatches => 'View import history';

  @override
  String get expensesTemplateActions => 'Template actions';

  @override
  String get expensesTemplateClearDate => 'Clear date';

  @override
  String expensesTemplateCopyName(String name) {
    return '$name (copy)';
  }

  @override
  String get expensesTemplateDayOfMonthHelper =>
      'In shorter months the last day is used.';

  @override
  String expensesTemplateDeleteConfirmBody(String name) {
    return '“$name” will be deleted. Transactions it already created are kept.';
  }

  @override
  String get expensesTemplateEndDate => 'End date';

  @override
  String get expensesTemplateEnds => 'Ends';

  @override
  String get expensesTemplateEndsAfter => 'After';

  @override
  String get expensesTemplateEndsNever => 'Never';

  @override
  String get expensesTemplateEndsOnDate => 'On date';

  @override
  String get expensesTemplateErrorAccountRequired =>
      'Choose an account — scheduled templates post into it.';

  @override
  String get expensesTemplateErrorDayOfMonth => 'Day must be between 1 and 31.';

  @override
  String get expensesTemplateErrorEndBeforeStart =>
      'The end date must be after the start date.';

  @override
  String get expensesTemplateErrorOccurrences => 'Enter 1 or more.';

  @override
  String expensesTemplateEveryNMonths(int n) {
    return 'Every $n months';
  }

  @override
  String expensesTemplateEveryNWeeks(int n) {
    return 'Every $n weeks';
  }

  @override
  String expensesTemplateEveryNYears(int n) {
    return 'Every $n years';
  }

  @override
  String get expensesTemplateMonth => 'Month';

  @override
  String get expensesTemplateMonthlyOnDay => 'On day';

  @override
  String get expensesTemplateMonthlyOnWeekday => 'On the';

  @override
  String get expensesTemplateNextRun => 'Next run';

  @override
  String get expensesTemplateOccurrences => 'Number of times';

  @override
  String get expensesTemplateOrdinal1 => '1st';

  @override
  String get expensesTemplateOrdinal2 => '2nd';

  @override
  String get expensesTemplateOrdinal3 => '3rd';

  @override
  String get expensesTemplateOrdinal4 => '4th';

  @override
  String get expensesTemplateOrdinal5 => '5th';

  @override
  String get expensesTemplatePause => 'Pause';

  @override
  String get expensesTemplatePausedSnackbar => 'Template paused';

  @override
  String expensesTemplatePreviewEndsAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ends after $count times',
      one: 'Ends after 1 time',
    );
    return '$_temp0';
  }

  @override
  String expensesTemplatePreviewEndsOn(String date) {
    return 'Ends on $date';
  }

  @override
  String get expensesTemplateRepeatEvery => 'Repeat every';

  @override
  String get expensesTemplateResume => 'Resume';

  @override
  String get expensesTemplateResumedSnackbar => 'Template resumed';

  @override
  String get expensesTemplateScheduledHint =>
      'Creates the transaction automatically on a schedule.';

  @override
  String get expensesTemplateScheduleEveryNDays => 'Every N days';

  @override
  String get expensesTemplateStartDate => 'Starts on (optional)';

  @override
  String get expensesTemplateTimezoneHint => 'e.g. Europe/Berlin';

  @override
  String get expensesTemplateTypeLocked =>
      'Can\'t be changed after the template is created.';

  @override
  String get expensesTemplateUnitDays => 'days';

  @override
  String get expensesTemplateUnitMonths => 'months';

  @override
  String get expensesTemplateUnitWeeks => 'weeks';

  @override
  String get expensesTemplateUnitYears => 'years';

  @override
  String get commonKeep => 'Keep';

  @override
  String get imageViewerRotateLeft => 'Rotate left';

  @override
  String get imageViewerRotateRight => 'Rotate right';

  @override
  String get imageViewerSetPrimaryFailed => 'Couldn\'t update the main photo';

  @override
  String get imageViewerLoadFailed => 'Image couldn\'t be loaded';

  @override
  String get safeAsyncSectionLoadFailed => 'Couldn\'t load this section.';

  @override
  String get biometricAuthRequired => 'Authentication required';

  @override
  String get biometricAdminReason => 'Authenticate to access admin settings';

  @override
  String templatesCopyName(String name) {
    return '$name (copy)';
  }

  @override
  String get recipesListLoadMore => 'Load more recipes';

  @override
  String recipesMealPlanRangeTooLong(int count) {
    return 'A range can cover at most $count days, so the end date was moved.';
  }

  @override
  String recipesAddToListNotAdded(String names) {
    return 'Not added: $names';
  }

  @override
  String get recipesDuplicateAction => 'Duplicate';

  @override
  String recipesDuplicateName(String name) {
    return '$name (copy)';
  }

  @override
  String get recipesDuplicateSuccess => 'Recipe duplicated';

  @override
  String get recipesDuplicateFailure =>
      'Couldn\'t duplicate the recipe. Try again.';

  @override
  String get recipesSortName => 'Name (A–Z)';

  @override
  String get recipesClearAllFilters => 'Clear all';

  @override
  String recipesRemoveFilter(String label) {
    return 'Remove filter: $label';
  }

  @override
  String get recipeTagsNameDuplicate => 'A tag with this name already exists.';

  @override
  String get recipeTagsViewRecipes => 'Show recipes';

  @override
  String get sharedViewerTitle => 'Shared inventory';

  @override
  String get sharedViewerOpenApp => 'Open Hoomi';

  @override
  String sharedViewerItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get sharedViewerEmpty => 'No items in this share';

  @override
  String get sharedViewerExpiredTitle => 'This link has expired';

  @override
  String get sharedViewerExpiredBody => 'Ask the owner to share a new link.';

  @override
  String get sharedViewerNotFoundTitle => 'Link not found';

  @override
  String get sharedViewerNotFoundBody =>
      'It may have been removed, or the link is incomplete.';

  @override
  String get sharedViewerLoadError => 'Couldn\'t load the shared items.';

  @override
  String get sharedViewerSearchHint => 'Search shared items';

  @override
  String sharedViewerNoMatches(String query) {
    return 'No items match \"$query\"';
  }

  @override
  String sharedViewerQuantity(int count) {
    return 'Qty $count';
  }

  @override
  String sharedViewerSharedBy(String name) {
    return 'Shared by $name';
  }

  @override
  String sharedViewerAvailableUntil(String date) {
    return 'Available until $date';
  }

  @override
  String get notificationsUnreadSemantics => 'Unread';

  @override
  String get notificationsJustNow => 'Just now';

  @override
  String notificationsMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String notificationsHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String notificationsDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get notificationsDeleted => 'Notification deleted';

  @override
  String get notificationsUndo => 'Undo';

  @override
  String get notificationsUnreadEmptyTitle => 'No unread notifications';

  @override
  String get notificationsUnreadEmptyBody =>
      'You have read everything. Switch to All to see earlier notifications.';

  @override
  String get notificationsShowAll => 'Show all';

  @override
  String get notificationsSectionToday => 'Today';

  @override
  String get notificationsSectionYesterday => 'Yesterday';

  @override
  String get notificationsSectionEarlier => 'Earlier';

  @override
  String get notificationsLoadMoreError => 'Could not load more notifications.';

  @override
  String get notificationsFilterAll => 'All';

  @override
  String get notificationsFilterUnread => 'Unread';

  @override
  String notificationsFilterUnreadCount(int count) {
    return 'Unread ($count)';
  }

  @override
  String get notificationsPrefSaveError =>
      'Could not save that change. It was undone.';

  @override
  String get notificationsPrefChannelsHint =>
      'Push, email digest and quiet hours';

  @override
  String get notificationsPrefTriggersTitle => 'Webhook triggers';

  @override
  String get notificationsPrefTriggersHint =>
      'Choose which alerts each webhook notifier sends. If none are chosen for an alert, every active notifier sends it.';

  @override
  String get notificationsPrefExternalLabel => 'Webhook notifiers';

  @override
  String get notificationsPrefExternalHint =>
      'Also send this alert to your webhook notifiers';

  @override
  String get notificationsTopicLowStock => 'Low stock';

  @override
  String get notificationsTopicWarrantyExpiration => 'Warranty expiring';

  @override
  String get notificationsTopicMaintenanceDue => 'Maintenance due';

  @override
  String get notificationsQuietHoursHint =>
      'Set both a start and an end time, in this device\'s time zone. During quiet hours, push notifications and webhook alerts are paused.';

  @override
  String notificationsQuietHoursClear(String label) {
    return 'Clear $label';
  }

  @override
  String get scannerLookingUp => 'Looking up code…';

  @override
  String get scannerCameraErrorTitle => 'Camera unavailable';

  @override
  String get scannerCameraErrorBody =>
      'Hoomi couldn\'t start the camera. You can still enter a code below.';

  @override
  String get scannerRetryCamera => 'Try again';

  @override
  String get scannerSwitchCamera => 'Switch camera';

  @override
  String get scannerUnavailableTitle => 'Item not available';

  @override
  String get scannerUnavailableBody =>
      'This label belongs to an item that was deleted or is in another collection. Switch collections and scan again.';

  @override
  String get scannerLookupFailed =>
      'Couldn\'t look up this code. Check your connection and try again.';

  @override
  String get scannerScanAgain => 'Scan again';

  @override
  String scannerQrLabelShareSubject(String itemName) {
    return 'Hoomi QR label: $itemName';
  }

  @override
  String get scannerQrLabelPrint => 'Print';

  @override
  String get scannerQrLabelPrintError => 'Could not print label.';

  @override
  String get foodQuantityWholeNumber => 'Enter a whole number greater than 0.';

  @override
  String get foodDiscardChangesTitle => 'Discard changes?';

  @override
  String get foodDiscardChangesBody =>
      'Your unsaved changes to this item will be lost.';

  @override
  String get foodDiscardAction => 'Discard';

  @override
  String get foodKeepEditing => 'Keep editing';

  @override
  String get foodBarcodeNotFound =>
      'No product found for this barcode. Enter the details manually.';

  @override
  String get foodBarcodeInvalidForLookup =>
      'Product lookup needs an 8–14 digit EAN barcode.';

  @override
  String get foodDetailManageBatches => 'Manage batches';

  @override
  String foodCategoryDeleteInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items use this category and will become uncategorized.',
      one: '1 item uses this category and will become uncategorized.',
    );
    return '$_temp0';
  }

  @override
  String get foodRemoveFilterTooltip => 'Remove filter';

  @override
  String get foodBarcodeLookupUnavailable =>
      'Product lookup is unavailable right now. Try again later or enter the details manually.';

  @override
  String get foodNameDuplicate => 'A food item with this name already exists.';

  @override
  String get foodCategoryNameDuplicate =>
      'A category with this name already exists.';

  @override
  String get itemsListAddFirstItem => 'Add your first item';

  @override
  String itemsListSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things in your home',
      one: '1 thing in your home',
    );
    return '$_temp0';
  }

  @override
  String get itemsListSearchHint => 'Find an item';

  @override
  String itemsListShown(int count) {
    return '$count shown';
  }

  @override
  String get itemsListAddItem => 'Add item';

  @override
  String get itemsListBulkEdit => 'Bulk edit…';

  @override
  String get itemsListViewList => 'List view';

  @override
  String get itemsListFilterAll => 'All';

  @override
  String get itemsListSelectAll => 'Select all';

  @override
  String get itemsListSelectItem => 'Select';

  @override
  String get itemsListBulkDelete => 'Delete';

  @override
  String itemsListBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count items?',
      one: 'Delete 1 item?',
    );
    return '$_temp0';
  }

  @override
  String get itemsListBulkDeleteConfirmBody =>
      'Deleted items move to the trash, where you can restore them.';

  @override
  String itemsListBulkDeleteSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items moved to trash',
      one: '1 item moved to trash',
    );
    return '$_temp0';
  }

  @override
  String itemsListBulkDeletePartial(int deleted, int failed) {
    return '$deleted deleted, $failed could not be deleted';
  }

  @override
  String itemsListBulkEditErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items could not be updated',
      one: '1 item could not be updated',
    );
    return '$_temp0';
  }

  @override
  String get itemsListArchivedChip => 'Including archived';

  @override
  String itemsListExcludedTagChip(String name) {
    return 'Not: $name';
  }

  @override
  String get itemsListAssetLookupError =>
      'Couldn\'t look up that asset ID. Check your connection and try again.';

  @override
  String itemsListQuantitySemantics(int count) {
    return 'Quantity $count';
  }

  @override
  String itemsListLocationSemantics(String name) {
    return 'Location $name';
  }

  @override
  String get itemsListQuantityHelper =>
      'Sets the same quantity on every selected item.';

  @override
  String get itemsListQuantityInvalid => 'Enter a whole number of 0 or more.';

  @override
  String get itemsListFilterReset => 'Reset';

  @override
  String get itemsListRemoveFieldFilter => 'Remove field filter';

  @override
  String itemsListTrashExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleted permanently in $count days',
      one: 'Deleted permanently in 1 day',
      zero: 'Deleted permanently today',
    );
    return '$_temp0';
  }

  @override
  String get itemsListTrashEmptyAction => 'Empty trash';

  @override
  String get itemsListTrashEmptyConfirmTitle => 'Empty trash?';

  @override
  String itemsListTrashEmptyConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items will be permanently deleted. This can\'t be undone.',
      one: '1 item will be permanently deleted. This can\'t be undone.',
    );
    return '$_temp0';
  }

  @override
  String itemsListTrashEmptyPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items could not be deleted',
      one: '1 item could not be deleted',
    );
    return '$_temp0';
  }

  @override
  String get itemsListConflictViewItem => 'View item';

  @override
  String get itemsListConflictMarkAll => 'Mark all reviewed';

  @override
  String itemsListConflictResolvedAt(String date) {
    return 'Resolved $date';
  }

  @override
  String get itemsListConflictUnnamed => 'Unnamed item';

  @override
  String get itemFormPurchasePriceLabel => 'Purchase price';

  @override
  String get itemFormInvalidNumber => 'Enter a valid number of 0 or more.';

  @override
  String get itemFormInvalidAssetId => 'Use digits only, e.g. 000-123.';

  @override
  String get itemFormAssetIdNumericHint => 'e.g. 000-123';

  @override
  String get itemFormDateBeforePurchase =>
      'Can\'t be before the purchase date.';

  @override
  String get itemFormDateBeforeStart => 'Can\'t be before the coverage start.';

  @override
  String get itemFormDiscardTitle => 'Discard changes?';

  @override
  String get itemFormDiscardBody =>
      'Your unsaved changes to this item will be lost.';

  @override
  String get itemFormDiscardAction => 'Discard';

  @override
  String get itemFormKeepEditing => 'Keep editing';

  @override
  String get itemFormSectionBasics => 'Basic info';

  @override
  String get itemFormSectionPlacement => 'Location & tags';

  @override
  String get itemFormSectionIdentification => 'Identification';

  @override
  String get itemFormDuplicateTitle => 'Possible duplicate';

  @override
  String get itemFormDuplicateBody => 'Similar items already exist:';

  @override
  String get itemFormDuplicateSaveAnyway => 'Save anyway';

  @override
  String get itemFormMediaFailed =>
      'Item saved, but some attachments didn\'t upload.';

  @override
  String get itemFormTitleNew => 'New item';

  @override
  String get itemFormTitleEditItem => 'Edit item';

  @override
  String get itemFormPhotoPlaceholder => 'tap to add a photo';

  @override
  String get itemFormTakePhoto => 'Take photo';

  @override
  String get itemFormWhatIsIt => 'What is it?';

  @override
  String get itemFormNameHint => 'e.g. Toolbox';

  @override
  String get itemFormNameRequired => 'Please give it a name';

  @override
  String get itemFormWhichRoom => 'Which room?';

  @override
  String itemFormWhereInRoom(String room) {
    return 'Where in the $room?';
  }

  @override
  String get itemFormOtherPlace => 'Other place…';

  @override
  String get itemFormNewSpot => 'New spot';

  @override
  String get itemFormHowMany => 'How many?';

  @override
  String get itemFormWorthOptional => 'Worth (optional)';

  @override
  String get itemFormMoreDetails => 'More details';

  @override
  String itemFormFilledCount(int count) {
    return '$count filled';
  }

  @override
  String get itemFormSaveItem => 'Save item';

  @override
  String get itemFormSavedOfflinePartial =>
      'Saved offline. Add photos and extra details once it has synced.';

  @override
  String get itemFormSaving => 'Saving…';

  @override
  String get itemFormSaveErrorNetwork =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get itemFormSaveErrorInvalid =>
      'Some details aren\'t valid. Check the form and try again.';

  @override
  String get itemFormFixErrors => 'Check the highlighted fields.';

  @override
  String get itemFormDeleteAttachmentTitle => 'Delete attachment?';

  @override
  String itemFormDeleteAttachmentBody(String name) {
    return '\"$name\" will be permanently deleted.';
  }

  @override
  String itemFormRenameAttachmentLabel(String name) {
    return 'Rename $name';
  }

  @override
  String itemFormReorderAttachmentLabel(String name) {
    return 'Reorder $name';
  }

  @override
  String itemFormUploadingAttachmentLabel(String name) {
    return 'Uploading $name';
  }

  @override
  String get itemFormCoverPhotoHint =>
      'The first photo is the cover photo. Drag to reorder.';

  @override
  String get itemFormRemoveField => 'Remove field';

  @override
  String get itemFormEditField => 'Edit field';

  @override
  String get itemFormFieldNameRequired => 'Enter a field name.';

  @override
  String get itemFormFieldTypeBoolean => 'Yes/No';

  @override
  String get itemFormAttachmentsNone => 'No attachments yet.';

  @override
  String get itemFormParentIsDescendant =>
      'That item is inside this one, so it can\'t be its parent.';

  @override
  String get itemFormParentLoadError =>
      'Couldn\'t load items. Check your connection and try again.';

  @override
  String get itemDetailOverdue => 'Overdue';

  @override
  String itemDetailLendingLentOn(String date) {
    return 'Lent $date';
  }

  @override
  String itemDetailLendingDueOn(String date) {
    return 'Due $date';
  }

  @override
  String itemDetailLendingReturnedOn(String date) {
    return 'Returned $date';
  }

  @override
  String get itemDetailMoreActions => 'More actions';

  @override
  String itemDetailLendingReturnConfirmBody(String borrower) {
    return 'Mark the item lent to $borrower as returned today?';
  }

  @override
  String get itemDetailLendingReturnBeforeLent =>
      'The return date can\'t be before the lend date.';

  @override
  String itemDetailLendingCreated(String borrower) {
    return 'Lent to $borrower.';
  }

  @override
  String itemDetailMaintenanceEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String get itemDetailMaintenanceCompletedOn => 'Completed on';

  @override
  String get itemDetailMaintenanceCostInvalid =>
      'Enter a valid amount, like 12.50.';

  @override
  String get itemDetailMaintenanceDateRequired =>
      'Pick a scheduled date or mark it completed.';

  @override
  String get itemDetailActivityUnknownField => 'A field';

  @override
  String get itemDetailActivityEmptyValue => '(empty)';

  @override
  String get itemDetailActivityCreated => 'Created';

  @override
  String get itemDetailActivityDeleted => 'Deleted';

  @override
  String get itemDetailActivityEdited => 'Edited';

  @override
  String get itemDetailActivityMoved => 'Moved';

  @override
  String get itemDetailActivityCondition => 'Condition';

  @override
  String get itemDetailActivityLent => 'Lent';

  @override
  String get itemDetailActivityCreatedBody => 'Item created';

  @override
  String get itemDetailActivityDeletedBody => 'Item moved to trash';

  @override
  String itemDetailActivityFieldChangedBody(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field: $oldValue → $newValue';
  }

  @override
  String itemDetailActivityMovedBody(String from, String to) {
    return 'Moved from $from to $to';
  }

  @override
  String itemDetailActivityConditionBody(String from, String to) {
    return 'Condition changed from $from to $to';
  }

  @override
  String get itemDetailActivityLentBody => 'Item lent out';

  @override
  String get itemDetailActivityReturnedBody => 'Item returned';

  @override
  String get itemDetailActivityFilterEmptyTitle =>
      'Nothing matches this filter';

  @override
  String get itemDetailActivityFilterEmptyBody =>
      'Choose All to see every event for this item.';

  @override
  String get itemDetailDeleteBody =>
      'It moves to the trash. You can restore it from there.';

  @override
  String get itemDetailDeleteConfirm => 'Move to trash';

  @override
  String get itemDetailDeleteKeep => 'Keep item';

  @override
  String get itemDetailMovedToTrash => 'Item moved to trash.';

  @override
  String get itemDetailUndo => 'Undo';

  @override
  String itemDetailDuplicateSuccess(String name) {
    return 'Created $name.';
  }

  @override
  String get itemDetailDuplicateError =>
      'Couldn\'t duplicate this item. Try again.';

  @override
  String itemDetailPhotoCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get itemDetailSubItemsError => 'Couldn\'t load sub-items.';

  @override
  String get itemDetailFieldYes => 'Yes';

  @override
  String get itemDetailFieldNo => 'No';

  @override
  String get itemDetailDuplicateCopyPrefix => 'Copy of ';

  @override
  String get itemDetailShare => 'Share';

  @override
  String get itemDetailShareLinkCopied => 'Share link copied';

  @override
  String get itemDetailActionMove => 'Move';

  @override
  String get itemDetailActionLend => 'Lend';

  @override
  String get itemDetailActionLabel => 'Label';

  @override
  String get itemDetailActionCopy => 'Copy';

  @override
  String get itemDetailMoved => 'Item moved';

  @override
  String get itemDetailMoveError => 'Couldn\'t move this item.';

  @override
  String get itemDetailFactWorth => 'Worth';

  @override
  String get itemDetailFactBought => 'Bought';

  @override
  String get itemDetailFactWarrantyUntil => 'Warranty until';

  @override
  String get itemDetailFactHowMany => 'How many';

  @override
  String get itemDetailHistoryTitle => 'History';

  @override
  String get itemDetailSeeAll => 'See all';

  @override
  String itemDetailLentSince(String date) {
    return 'Since $date';
  }

  @override
  String itemDetailServiceDueOn(String date) {
    return 'Due $date';
  }

  @override
  String itemDetailWarrantyUntil(String date) {
    return 'Until $date';
  }

  @override
  String get itemDetailMarkDone => 'Mark as done';

  @override
  String get itemDetailSaveReceipt => 'Save receipt';

  @override
  String get itemDetailSectionEmpty => 'Nothing added yet';

  @override
  String get itemsListImportDone =>
      'Import complete. Your items list is up to date.';

  @override
  String get locationBulkDuplicatePrefixLabel => 'Name prefix (optional)';

  @override
  String get locationBulkDuplicateDefaultPrefix => 'Copy of ';

  @override
  String get taxonomyPickerSelect => 'Select';

  @override
  String get taxonomyPickerNone => 'No selection';

  @override
  String get locationsUiExpand => 'Expand';

  @override
  String get locationsUiCollapse => 'Collapse';

  @override
  String locationsUiRowActions(String name) {
    return 'Actions for $name';
  }

  @override
  String get locationsUiEdit => 'Edit location';

  @override
  String get locationsUiDelete => 'Delete location';

  @override
  String get locationsUiAddChild => 'Add sub-location';

  @override
  String get locationsUiOpenItem => 'Open item';

  @override
  String get locationsUiEmptyTitle => 'No locations yet';

  @override
  String get locationsUiEmptyBody =>
      'Start with a room, then nest shelves, drawers or boxes inside it so you always know where things are.';

  @override
  String get locationsUiEmptyAction => 'Create first location';

  @override
  String get locationsUiFilterEmptyTitle => 'No locations match your filter';

  @override
  String get locationsUiFilterEmptyBody =>
      'Adjust or clear the filter to see more locations.';

  @override
  String get locationsUiSearchHint => 'Search locations';

  @override
  String locationsUiSearchEmpty(String query) {
    return 'No locations match “$query”';
  }

  @override
  String get locationsUiClearSearch => 'Clear search';

  @override
  String get locationsUiRefreshPartial =>
      'Saved, but the list could not be refreshed.';

  @override
  String get locationsUiFormCreateTitle => 'New location';

  @override
  String get locationsUiFormName => 'Name';

  @override
  String get locationsUiFormNameHint => 'e.g. Garage, Kitchen drawer';

  @override
  String get locationsUiFormDescription => 'Description';

  @override
  String get locationsUiFormNameRequired => 'Enter a name for this location.';

  @override
  String get locationsUiFormNameDuplicate =>
      'A location with this name already exists here.';

  @override
  String get locationsUiFormCreateError =>
      'Hoomi could not create this location. Check the connection and try again.';

  @override
  String get locationsUiFormUpdateError =>
      'Hoomi could not save this location. Check the connection and try again.';

  @override
  String get locationsUiFormDetailsLoadError =>
      'The current description could not be loaded. Saving will replace it with what is shown here.';

  @override
  String get locationsUiFormCreateAction => 'Create location';

  @override
  String get locationsUiFormSaveAction => 'Save changes';

  @override
  String get locationsUiCreated => 'Location created';

  @override
  String get locationsUiUpdated => 'Location updated';

  @override
  String get locationsUiDeleted => 'Location deleted';

  @override
  String get locationsUiDeleteError =>
      'Hoomi could not delete this location. Try again.';

  @override
  String get locationsUiParentLabel => 'Parent location';

  @override
  String get locationsUiNoParent => 'None (top level)';

  @override
  String get locationsUiParentPickerTitle => 'Choose parent location';

  @override
  String get locationsUiParentBlocked => 'Can\'t move a location inside itself';

  @override
  String get locationsUiParentNoMatches => 'No locations match';

  @override
  String locationsUiDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String locationsUiDeleteItemsWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The $count items stored directly in this location will be permanently deleted.',
      one:
          'The 1 item stored directly in this location will be permanently deleted.',
      zero:
          'Any items stored directly in this location will be permanently deleted.',
    );
    return '$_temp0';
  }

  @override
  String locationsUiDeleteChildrenNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Its $count sub-locations move to the top level and keep their items.',
      one: 'Its sub-location moves to the top level and keeps its items.',
    );
    return '$_temp0';
  }

  @override
  String get locationsUiDeleteKeep => 'Keep location';

  @override
  String get locationsUiBackToLocations => 'Back to locations';

  @override
  String get locationsUiAddItemHere => 'Add item here';

  @override
  String get locationsUiSubLocations => 'Sub-locations';

  @override
  String locationsUiInParent(String parent) {
    return 'In $parent';
  }

  @override
  String get locationsUiBulkMove => 'Move to location';

  @override
  String get locationsUiBulkSetQuantity => 'Set quantity';

  @override
  String get locationsUiBulkMaintenance => 'Add maintenance entry';

  @override
  String get locationsUiBulkDuplicate => 'Duplicate';

  @override
  String get locationsUiBulkQuantityInvalid =>
      'Enter a whole number of 0 or more.';

  @override
  String get locationsUiBulkContinue => 'Continue';

  @override
  String get locationsUiCostInvalid => 'Enter a valid amount.';

  @override
  String get floorPlanReplace => 'Replace image';

  @override
  String get floorPlanReplaceTitle => 'Replace floor plan?';

  @override
  String floorPlanReplaceBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The current image will be replaced. Its $count markers stay where they are, so move them if the new image is laid out differently.',
      one:
          'The current image will be replaced. Its marker stays where it is, so move it if the new image is laid out differently.',
      zero: 'The current image will be replaced.',
    );
    return '$_temp0';
  }

  @override
  String get floorPlanReplaceConfirm => 'Replace';

  @override
  String locationsDeleteItemsQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items are stored directly in this location. Where should they go?',
      one: '1 item is stored directly in this location. Where should it go?',
    );
    return '$_temp0';
  }

  @override
  String get locationsDeleteEmptyNote =>
      'No items are stored directly in this location.';

  @override
  String locationsDeleteMoveToParent(String name) {
    return 'Move them to “$name”';
  }

  @override
  String get locationsDeleteMoveToTrash =>
      'Move them to the trash (you can restore them later)';

  @override
  String get locationsDeleteHasItemsError =>
      'This location still holds items. Reload and try again.';

  @override
  String get locationsInvalidParentError =>
      'This parent can\'t be used. Choose a different location.';

  @override
  String get locationsFormDescriptionKeepHint =>
      'Leave empty to keep the current description.';

  @override
  String get floorPlanSourceGallery => 'Choose from gallery';

  @override
  String get floorPlanSourceCamera => 'Take a photo';

  @override
  String get floorPlanUploadUnsupported =>
      'Use a JPG, PNG, GIF, WebP or HEIC image.';

  @override
  String get floorPlanUploadTooLarge =>
      'This image is larger than 10 MB. Choose a smaller one.';

  @override
  String get floorPlanUploaded => 'Floor plan saved';

  @override
  String get floorPlanDeleted => 'Floor plan deleted';

  @override
  String get floorPlanDeleteError =>
      'Hoomi could not delete the floor plan. Try again.';

  @override
  String get floorPlanImageError =>
      'Hoomi could not load the floor plan image.';

  @override
  String floorPlanMarkerSemantics(String itemName) {
    return 'Marker: $itemName';
  }

  @override
  String get floorPlanMarkerOpenItem => 'Open item';

  @override
  String get floorPlanMarkerRemove => 'Remove marker';

  @override
  String get floorPlanMoveHint =>
      'Tap a marker for options. Long-press and drag to move it.';

  @override
  String get floorPlanCancelPlacement => 'Cancel placement';

  @override
  String get floorPlanSaving => 'Saving changes…';

  @override
  String get floorPlanUnnamedItem => 'Unnamed item';

  @override
  String get floorPlanNoPermissionBody =>
      'Ask a collection admin to add a floor plan.';

  @override
  String get floorPlanAddPreview => 'Add a floor plan';

  @override
  String get roomsViewTree => 'Tree';

  @override
  String roomsSummary(int rooms, int items) {
    String _temp0 = intl.Intl.pluralLogic(
      rooms,
      locale: localeName,
      other: '$rooms rooms',
      one: '1 room',
    );
    String _temp1 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items items',
      one: '1 item',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String roomsCardCounts(int items, int spots) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items items',
      one: '1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      spots,
      locale: localeName,
      other: '$spots spots',
      one: '1 spot',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get roomsAddRoom => 'Add a room';

  @override
  String get roomsSpotsTitle => 'Spots in this room';

  @override
  String get roomsEverywhere => 'Everywhere';

  @override
  String get roomsSpotOpenHint => 'Open this spot';

  @override
  String get roomsRecentlyAdded => 'Recently added here';

  @override
  String get catalogTypeFilament => 'Filament';

  @override
  String get catalogTypeResin => 'Resin';

  @override
  String get catalogTypeSpool => 'Spool';

  @override
  String get catalogTypeSpare => 'Spare parts';

  @override
  String get catalogTypeReceipt => 'Receipt';

  @override
  String get catalogTypeIngredient => 'Ingredient';

  @override
  String get catalogTypeCleaning => 'Cleaning';

  @override
  String get catalogTypeHardware => 'Hardware';

  @override
  String get catalogTypeOffice => 'Office';

  @override
  String get catalogTypeClothing => 'Clothing';

  @override
  String get catalogTypeShoes => 'Shoes';

  @override
  String get catalogTypeAccessory => 'Accessory';

  @override
  String get catalogTypeWatch => 'Watch';

  @override
  String get catalogTypeBag => 'Bag';

  @override
  String get catalogTypeJewelry => 'Jewelry';

  @override
  String get catalogTypePerfume => 'Perfume';

  @override
  String get catalogTypeMeter => 'Meter';

  @override
  String get taxonomyPickerSelectLocations => 'Select locations';

  @override
  String get taxonomyPickerSelectLocation => 'Select location';

  @override
  String get taxonomyPickerSelectTags => 'Select tags';

  @override
  String get taxonomyPickerApply => 'Apply';

  @override
  String get taxonomyPickerSearchLabel => 'Search';

  @override
  String get taxonomyPickerRefresh => 'Refresh';

  @override
  String get taxonomyPickerClear => 'Clear selection';

  @override
  String taxonomyPickerSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
      zero: 'Nothing selected',
    );
    return '$_temp0';
  }

  @override
  String get taxonomyPickerLoadError =>
      'Couldn\'t load the options. Check the connection and try again.';

  @override
  String get taxonomyPickerNoLocations => 'No locations yet';

  @override
  String get taxonomyPickerNoTags => 'No tags yet';

  @override
  String get taxonomyPickerNoMatches => 'No matches';

  @override
  String get taxonomyPickerNoMatchesBody => 'Try a different search term.';

  @override
  String taxonomyPickerItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String taxonomyPickerRemove(String label) {
    return 'Remove $label';
  }

  @override
  String get itemSearchSheetError =>
      'Couldn\'t load items. Check the connection and try again.';

  @override
  String get itemSearchSheetNoItems => 'This location has no items yet.';

  @override
  String get profilePageDescription =>
      'Your account details and sign-in security.';

  @override
  String get profileChangePasswordDescription =>
      'Choose a new password for signing in.';

  @override
  String get editProfileDiscardTitle => 'Discard changes?';

  @override
  String get editProfileDiscardBody =>
      'Your profile changes haven\'t been saved. If you leave now, they will be lost.';

  @override
  String get editProfileKeepEditing => 'Keep editing';

  @override
  String get editProfileDiscard => 'Discard';

  @override
  String get securityEventPasswordChanged => 'Password changed';

  @override
  String get securityEventTwoFactorEnabled =>
      'Two-factor authentication turned on';

  @override
  String get securityEventTwoFactorDisabled =>
      'Two-factor authentication turned off';

  @override
  String get securityEventRecoveryCodesRegenerated =>
      'New recovery codes created';

  @override
  String get securityEventLinkedAccountAdded => 'Linked account added';

  @override
  String get securityEventLinkedAccountRemoved => 'Linked account removed';

  @override
  String get securityTotpCodeInvalid =>
      'That code didn\'t work. Check your authenticator app and try again.';

  @override
  String get securityTotpSecretLabel => 'Secret key';

  @override
  String get securityTotpCopySecret => 'Copy secret key';

  @override
  String get securityTotpRecoveryCodesBody =>
      'Save these codes somewhere safe. Each code works once if you lose access to your authenticator app. They won\'t be shown again.';

  @override
  String get securityTotpRecoveryCodesDone => 'I\'ve saved them';

  @override
  String get securityRegenerateCodesTitle => 'Create new recovery codes?';

  @override
  String get securityRegenerateCodesBody =>
      'Your current recovery codes will stop working right away.';

  @override
  String get securityRegenerateCodesConfirm => 'Create new codes';

  @override
  String get securityLinkedAccountUnlinked => 'Account unlinked.';

  @override
  String get securityTotpTurnedOn => 'Two-factor authentication is on.';

  @override
  String get securityTotpTurnedOff => 'Authenticator app removed.';

  @override
  String get securityTotpOpenApp => 'Open in authenticator app';

  @override
  String get securityTotpOpenAppFailed =>
      'No authenticator app found. Copy the secret key and add it manually.';

  @override
  String get stFormEssentials => 'Essentials';

  @override
  String get stFormEssentialsDescription =>
      'What it is, what it costs and when it renews.';

  @override
  String get stFormMoreDetails => 'More details';

  @override
  String get stFormMoreDetailsDescription =>
      'Optional: provider, website, start date, payment, contract and notes.';

  @override
  String get stFormCustomDays => 'Repeats every (days)';

  @override
  String get stFormCustomDaysInvalid =>
      'Enter a whole number of days from 1 to 3650';

  @override
  String get stFormAmountInvalid => 'Enter an amount greater than 0, e.g. 9.99';

  @override
  String get stFormNameTooLong => 'Use 255 characters or fewer';

  @override
  String get stFormStartDate => 'Start date';

  @override
  String get stFormNextBeforeStart =>
      'The next billing date can\'t be before the start date';

  @override
  String get stFormNotSet => 'Not set';

  @override
  String get stFormClearDate => 'Clear date';

  @override
  String stFormSelectDate(String label) {
    return 'Select $label';
  }

  @override
  String get stFormPaymentMethodHint => 'e.g. Visa ending 4242, PayPal';

  @override
  String get stFormUrlHint => 'e.g. netflix.com';

  @override
  String get stFormAutoRenewSubtitle =>
      'Renews automatically at the end of each cycle';

  @override
  String get stFormContractNone => 'No fixed contract';

  @override
  String get stFormDiscardTitle => 'Discard changes?';

  @override
  String get stFormDiscardBody =>
      'You have unsaved changes. If you leave now, they will be lost.';

  @override
  String get stFormKeepEditing => 'Keep editing';

  @override
  String get stFormDiscard => 'Discard';

  @override
  String get stFormNoPermission =>
      'Only the household owner can change subscriptions.';

  @override
  String get stFormOpenWebsite => 'Open website';

  @override
  String get stFormOpenLinkError => 'The link could not be opened.';

  @override
  String get stFormMoreActions => 'More actions';

  @override
  String stFormPausedUntil(String date) {
    return 'Paused until $date';
  }

  @override
  String stFormEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String get stFormNotFoundTitle => 'Subscription not found';

  @override
  String get stFormNotFoundBody =>
      'It may have been deleted on another device.';

  @override
  String get stFormBackToList => 'Back to subscriptions';

  @override
  String get stFormDocumentOpen => 'Open document';

  @override
  String stFormDocumentDeleteTitle(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get stFormDocumentDeleteBody =>
      'The document is removed from this subscription.';

  @override
  String get stFormDocumentDelete => 'Delete document';

  @override
  String get stFormDocumentDeleted => 'Document deleted';

  @override
  String get stFormDocumentAdded => 'Document added';

  @override
  String get stFormDocumentType => 'Type';

  @override
  String get stFormDocTypeDocument => 'Document';

  @override
  String get stFormDocTypeInvoice => 'Invoice';

  @override
  String get stFormDocTypeContract => 'Contract';

  @override
  String get stFormDocTypeReceipt => 'Receipt';

  @override
  String get stFormDocumentUrlHint =>
      'Link to the file, e.g. in your cloud storage';

  @override
  String get stFormBudgetDelete => 'Remove budget';

  @override
  String get stFormBudgetClearAll => 'Clear all budgets';

  @override
  String get stFormBudgetClearBody =>
      'Every monthly limit will be removed. Subscriptions are not affected.';

  @override
  String stFormBudgetRemoveTitle(String currency) {
    return 'Remove the $currency budget?';
  }

  @override
  String get stFormBudgetSaved => 'Budget saved';

  @override
  String get stFormBudgetRemoved => 'Budget removed';

  @override
  String stFormBudgetPercentUsed(String percent) {
    return '$percent used';
  }

  @override
  String stFormBudgetExcluded(String currencies) {
    return 'Not counted (no budget): $currencies';
  }

  @override
  String stFormBudgetEdit(String currency) {
    return 'Edit $currency budget';
  }

  @override
  String get stFormExportError => 'The export could not be created. Try again.';

  @override
  String get stFormMixedCurrencies => 'Totals per currency';

  @override
  String get stFormImportMapsTo => 'Maps to';

  @override
  String stFormImportReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows ready to import',
      one: '1 row ready to import',
      zero: 'No rows ready to import',
    );
    return '$_temp0';
  }

  @override
  String stFormImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows will be skipped',
      one: '1 row will be skipped',
    );
    return '$_temp0';
  }

  @override
  String stFormImportMissingColumns(String fields) {
    return 'Choose a column for: $fields';
  }

  @override
  String get stFormImportErrName => 'name is missing';

  @override
  String get stFormImportErrAmount => 'amount is not a positive number';

  @override
  String get stFormImportErrCurrency =>
      'currency must be a 3-letter code like EUR';

  @override
  String get stFormImportErrCycle =>
      'billing cycle is not weekly, monthly, quarterly or yearly';

  @override
  String get stFormImportErrDate => 'date is not valid (use YYYY-MM-DD)';

  @override
  String stFormImportCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count subscriptions',
      one: 'Import 1 subscription',
    );
    return '$_temp0';
  }

  @override
  String stFormImportTruncated(int shown, int total) {
    return 'Only the first $shown of $total rows can be imported at once.';
  }

  @override
  String get stFormImportFailedRows => 'Rows that failed';

  @override
  String get stFormImportViewList => 'View subscriptions';

  @override
  String get stFormImportChooseAnother => 'Choose another file';

  @override
  String get stFormImportDefaultsNote =>
      'Missing category becomes Other. Missing start date becomes today; missing next billing date is calculated from the start date and cycle.';

  @override
  String stFormRequiredMark(String label) {
    return '$label *';
  }

  @override
  String stListMoreCurrencies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count more currencies',
      one: '+1 more currency',
    );
    return '$_temp0';
  }

  @override
  String get stListRenewingSoon => 'Renewing soon';

  @override
  String stListResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subscriptions',
      one: '1 subscription',
      zero: 'No subscriptions',
    );
    return '$_temp0';
  }

  @override
  String get stListDashboardEmptyBody =>
      'Add the services you pay for regularly, like streaming, software or insurance, to see your monthly spend and upcoming renewals in one place. Already have a list? Import it from a CSV file.';

  @override
  String stListRenewalInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Renews in $count days',
      one: 'Renews tomorrow',
      zero: 'Renews today',
    );
    return '$_temp0';
  }

  @override
  String get stListHealthOk => 'Healthy';

  @override
  String get stListHealthMissingPayment => 'No payment method';

  @override
  String get stListActivityCreated => 'Added';

  @override
  String get stListActivityUpdated => 'Updated';

  @override
  String get stListActivityPaused => 'Paused';

  @override
  String get stListActivityResumed => 'Resumed';

  @override
  String get stListActivityCancelled => 'Cancelled';

  @override
  String get stListActivityReactivated => 'Reactivated';

  @override
  String get stListActivityReminded => 'Reminder sent';

  @override
  String subsRegularPayments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regular payments',
      one: '1 regular payment',
      zero: 'No regular payments',
    );
    return '$_temp0';
  }

  @override
  String get subsHeroLead => 'You pay about';

  @override
  String subsHeroYearly(String amount) {
    return 'That\'s about $amount a year.';
  }

  @override
  String get subsPerWeek => 'a week';

  @override
  String get subsPerMonth => 'a month';

  @override
  String get subsPerQuarter => 'a quarter';

  @override
  String get subsPerYear => 'a year';

  @override
  String get subsEveryWeek => 'every week';

  @override
  String get subsEveryMonth => 'every month';

  @override
  String get subsEveryQuarter => 'every quarter';

  @override
  String get subsEveryYear => 'every year';

  @override
  String subsNextPayment(String date) {
    return 'Next payment: $date';
  }

  @override
  String subsPaidFromBanner(String method) {
    return 'From $method';
  }

  @override
  String get subsDetailsSection => 'Details';

  @override
  String get subsFactYearly => 'A year that is';

  @override
  String get subsFactPaidFrom => 'Paid from';

  @override
  String get subsFactStarted => 'Started';

  @override
  String get subsCancelledThis => 'I cancelled this';

  @override
  String get maintenanceStatusOverdue => 'Overdue';

  @override
  String get maintenanceFilterAll => 'All';

  @override
  String get maintenanceFilterOverdue => 'Overdue';

  @override
  String get maintenanceFilterThisWeek => 'This week';

  @override
  String get maintenanceFilterThisMonth => 'This month';

  @override
  String get maintenanceFilterEmptyTitle => 'Nothing matches this filter';

  @override
  String get maintenanceFilterEmptyBody =>
      'Choose another filter to see more entries.';

  @override
  String get maintenanceShowAll => 'Show all';

  @override
  String get maintenanceSearchHint => 'Search maintenance';

  @override
  String get maintenanceEntryGoneSnackbar => 'This entry no longer exists.';

  @override
  String get subTrackerConflictAlreadyCancelled =>
      'This subscription is already cancelled.';

  @override
  String get subTrackerConflictNotCancelled =>
      'This subscription isn\'t cancelled.';

  @override
  String get subTrackerConflictPauseCancelled =>
      'A cancelled subscription can\'t be paused.';

  @override
  String get subTrackerConflictAlreadyPaused =>
      'This subscription is already paused.';

  @override
  String get subTrackerConflictNotPaused => 'This subscription isn\'t paused.';

  @override
  String get subTrackerConflictChanged =>
      'This subscription was changed on another device. Check it and try again.';

  @override
  String subTrackerHistoryCurrencyNote(String currency) {
    return 'Amounts in $currency. Other currencies aren\'t included.';
  }

  @override
  String get maintenanceSnoozeAction => 'Snooze';

  @override
  String get maintenanceSnoozeTitle => 'Snooze until';

  @override
  String get maintenanceSnoozeOneWeek => '1 week';

  @override
  String get maintenanceSnoozeTwoWeeks => '2 weeks';

  @override
  String get maintenanceSnoozeOneMonth => '1 month';

  @override
  String get maintenanceSnoozePickDate => 'Pick a date';

  @override
  String maintenanceSnoozedSnackbar(String date) {
    return 'Snoozed until $date';
  }

  @override
  String get maintenanceSnoozeErrorSnackbar => 'Could not snooze. Try again.';

  @override
  String get maintenanceLoadMoreAction => 'Load more';

  @override
  String get maintenanceLoadMoreError => 'Could not load more entries.';

  @override
  String get maintenanceSelectItemTitle => 'Choose an item';

  @override
  String get maintenanceSelectItemHint => 'Search items';

  @override
  String get maintenanceItemsLoadError => 'Could not load your items.';

  @override
  String maintenanceDueOn(String date) {
    return 'Due $date';
  }

  @override
  String maintenanceCompletedOnDate(String date) {
    return 'Completed $date';
  }

  @override
  String get maintenanceNoDate => 'No date';

  @override
  String maintenanceThisWeekCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things to do this week',
      one: '1 thing to do this week',
      zero: 'Nothing to do this week',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceGroupLate => 'Late';

  @override
  String get maintenanceGroupLater => 'Later';

  @override
  String maintenanceDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days late',
      one: '1 day late',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceDueToday => 'Today';

  @override
  String get maintenanceDueTomorrow => 'Tomorrow';

  @override
  String maintenanceDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count days',
      one: 'In 1 day',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceDoneAction => 'Done';

  @override
  String maintenanceDoneNextIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Done. Next one in $count days',
      one: 'Done. Next one in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceAddReminder => 'Add reminder';

  @override
  String get maintenanceDetailDueToday => 'Due today';

  @override
  String maintenanceDetailDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due in $count days',
      one: 'Due tomorrow',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceNextWeekAction => 'Next week';

  @override
  String get maintenanceMarkDoneAction => 'Mark as done';

  @override
  String get maintenanceHowToTitle => 'How to do it';

  @override
  String get maintenanceDetailsTitle => 'Details';

  @override
  String get maintenanceRepeatsLabel => 'Repeats';

  @override
  String get maintenanceRepeatsNever => 'Doesn\'t repeat';

  @override
  String get maintenanceForItemLabel => 'For';

  @override
  String maintenanceOpenItem(String name) {
    return 'Open item $name';
  }

  @override
  String payWizardStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get payWizardStep1Body =>
      'A one-time license lets you run Hoomi on your own server. After purchase you\'ll connect the app to it.';

  @override
  String get payGuardUpgradeBody => 'Upgrade your plan to unlock this feature.';

  @override
  String payGuardVerifyError(String featureName) {
    return 'Couldn\'t verify your access to $featureName.';
  }

  @override
  String get payGuardVerifyErrorGeneric =>
      'Couldn\'t verify your access to this feature.';

  @override
  String get payCheckoutOpened =>
      'Checkout opened in your browser. Your plan updates when you return to Hoomi.';

  @override
  String get printingExtraFieldCreateTitle => 'Create extra field';

  @override
  String get printingExtraFieldEditTitle => 'Edit extra field';

  @override
  String get printingExtraFieldCreateAction => 'Create';

  @override
  String get printingExtraFieldNameLabel => 'Name';

  @override
  String get printingExtraFieldNameRequired => 'Name is required';

  @override
  String get printingExtraFieldTypeLabel => 'Field type';

  @override
  String get printingExtraFieldTypeText => 'Text';

  @override
  String get printingExtraFieldTypeNumber => 'Number';

  @override
  String get printingExtraFieldTypeSelect => 'Single choice';

  @override
  String get printingExtraFieldTypeMultiselect => 'Multiple choice';

  @override
  String get printingExtraFieldTypeDate => 'Date';

  @override
  String get printingExtraFieldTypeBoolean => 'Yes / No';

  @override
  String get printingExtraFieldUnitLabel => 'Unit (optional)';

  @override
  String get printingExtraFieldUnitHint => 'mm, g, °C, …';

  @override
  String get printingExtraFieldDefaultLabel => 'Default value (optional)';

  @override
  String get printingExtraFieldDefaultHintNumber => 'e.g. 1.75';

  @override
  String get printingExtraFieldDefaultHintDate => 'YYYY-MM-DD';

  @override
  String get printingExtraFieldDefaultHintBoolean => 'true or false';

  @override
  String get printingExtraFieldDefaultInvalid =>
      'This value doesn\'t match the field type';

  @override
  String get printingExtraFieldChoiceLabel => 'Choice';

  @override
  String get printingExtraFieldAddChoice => 'Add choice';

  @override
  String get printingExtraFieldChoicesRequired => 'Add at least one choice';

  @override
  String get printingExtraFieldSortOrderLabel => 'Sort order';

  @override
  String get printingExtraFieldWholeNumber => 'Enter a whole number';

  @override
  String printingExtraFieldAppliesTo(String entity) {
    return 'Applies to: $entity';
  }

  @override
  String printingExtraFieldSaved(String name) {
    return 'Extra field \"$name\" saved';
  }

  @override
  String get printingExtraFieldSaveFailed =>
      'Couldn\'t save the extra field. Try again.';

  @override
  String get printingWidgetStatCardsSubtitle =>
      'Inventory, cost, and job summary cards';

  @override
  String get printingWidgetConsumptionSubtitle => 'Filament usage over time';

  @override
  String get printingWidgetSpendSubtitle => 'Spending trends';

  @override
  String get printingWidgetUsageByTypeSubtitle => 'Breakdown by filament type';

  @override
  String get printingWidgetCostByMaterialSubtitle => 'Cost grouped by material';

  @override
  String get printingWidgetTimeByMaterialSubtitle => 'Print hours by material';

  @override
  String get printingWidgetTimeByPrinterSubtitle => 'Print hours per printer';

  @override
  String get printingSettingsMonthsSuffix => 'mo';

  @override
  String get printingSettingsDiscardTitle => 'Discard unsaved changes?';

  @override
  String get printingSettingsKeepEditing => 'Keep editing';

  @override
  String get printingBackupInvalidFile =>
      'This file isn\'t a valid 3D printing backup.';

  @override
  String get printingPrinterAutoJobsTitle => 'Auto-tracked jobs';

  @override
  String get printingPrinterAutoJobsEmpty =>
      'No auto-tracked jobs yet for this printer.';

  @override
  String get printingPrinterAutoJobsError => 'Couldn\'t load jobs.';

  @override
  String get printingJobUntitled => 'Untitled job';

  @override
  String get printingPrinterTestLoopbackRejected =>
      'Can\'t test a printer on a loopback or link-local address';

  @override
  String get printingPrinterUrlInvalid =>
      'Enter a valid URL starting with http://, https://, ws:// or wss://';

  @override
  String get printingLabelPresetWholeNumberMin1 =>
      'Enter a whole number of at least 1.';

  @override
  String get printingFilamentFormResinTypeLabel => 'Resin type (optional)';

  @override
  String get printingFilamentFormMaterialHint => 'e.g. PLA, PETG';

  @override
  String get printingFilamentFormResinTypeHint => 'e.g. Standard, ABS-like';

  @override
  String get printingFilamentFormSectionBasics => 'Basics';

  @override
  String get printingFilamentFormSectionFilament => 'Filament settings';

  @override
  String get printingFilamentFormSectionResin => 'Resin settings';

  @override
  String get printingFilamentFormSectionCosts => 'Costs & details';

  @override
  String get printingFilamentFormManufacturerNone => 'None';

  @override
  String get printingFilamentFormDensityInvalid =>
      'Enter a density greater than 0';

  @override
  String get printingFilamentFormNumberInvalid => 'Enter a valid number';

  @override
  String get printingFilamentFormTempRangeInvalid =>
      'Max must not be below min';

  @override
  String get printingFilamentFormColorNameLabel => 'Color name (optional)';

  @override
  String printingFilamentFormColorsLabel(int count) {
    return 'Colors ($count/5)';
  }

  @override
  String get printingFilamentFormMaxColors => 'Maximum 5 colors';

  @override
  String printingFilamentFormRemoveColor(String color) {
    return 'Remove color $color';
  }

  @override
  String get printingTriStateYes => 'Yes';

  @override
  String get printingTriStateNo => 'No';

  @override
  String get printingFilamentFormNetWeight => 'Net weight (g)';

  @override
  String get printingFilamentFormSpoolWeight => 'Empty spool weight (g)';

  @override
  String get printingFilamentFormArticleNumber => 'Article number (optional)';

  @override
  String get printingFilamentDeleteHasSpools =>
      'This material is still used by spools. Delete or reassign them first.';

  @override
  String get printingFilamentDeleteFailed =>
      'Couldn\'t delete material. Try again.';

  @override
  String get printingCatalogEmptyFiltersBody =>
      'No catalog entries match the active filters.';

  @override
  String get printingCatalogFilterCustomMaterial => 'Custom…';

  @override
  String get printingCatalogFilterCustomMaterialHint => 'e.g. PLA-CF';

  @override
  String printingCatalogSelectionCapHint(int max) {
    return 'Select up to $max entries to import';
  }

  @override
  String get printingCatalogBulkResultConflicts => 'Name conflicts';

  @override
  String get printingImportSheetErrorGeneric =>
      'Couldn\'t import this filament. Try again.';

  @override
  String get printingSpoolArchiveConfirmTitle => 'Archive spool?';

  @override
  String get printingSpoolUnarchiveConfirmTitle => 'Unarchive spool?';

  @override
  String get printingSpoolArchiveConfirmBody =>
      'It will be hidden from active lists. You can unarchive it at any time.';

  @override
  String get printingSpoolUnarchiveConfirmBody =>
      'It will reappear in active lists.';

  @override
  String get printingSpoolArchivedSnackbar => 'Spool archived';

  @override
  String get printingSpoolUnarchivedSnackbar => 'Spool unarchived';

  @override
  String printingSpoolOpenLocationSemantics(String name) {
    return 'Open location $name';
  }

  @override
  String get printingSpoolDeleteError => 'Could not delete spool. Try again.';

  @override
  String get printingJobDeleteError => 'Could not delete job. Try again.';

  @override
  String get printingJobFormContinue => 'Continue';

  @override
  String get printingJobFormPrinterNone => 'No printer';

  @override
  String get printingJobFormPrinterLabel => 'Printer (optional)';

  @override
  String get printingJobFormNameRequired => 'Enter a job name';

  @override
  String get printingJobFormInvalidNumber => 'Enter a number of 0 or more';

  @override
  String printingJobFormSpoolRemaining(String grams) {
    return 'Spool remaining: $grams g';
  }

  @override
  String printingJobFormExceedsRemaining(String grams) {
    return 'Weight used exceeds what is left on the spool ($grams g)';
  }

  @override
  String get printingJobFormLockedHelper =>
      'Can\'t be changed after the job is created';

  @override
  String get printingPriceInvalid => 'Enter a valid price';

  @override
  String printingSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String printingWeightHistoryJobRef(String id) {
    return 'Job $id';
  }

  @override
  String get printingSpendFilterOneYear => '1Y';

  @override
  String get printingSpendFilterTwoYears => '2Y';

  @override
  String get printingSpendFilterAll => 'All';

  @override
  String get printingChartNoData => 'No data yet';

  @override
  String get printingSpoolMoveFailed => 'Couldn\'t move the spool. Try again.';

  @override
  String get reportsExportsHeader => 'Export';

  @override
  String get reportsInsightsHeader => 'Insights';

  @override
  String get reportsGlassSubtitle => 'Simple summaries you can share or print';

  @override
  String get reportsGlassTabSummary => 'Summary';

  @override
  String get reportsGlassWorthTitle => 'What your things are worth';

  @override
  String reportsGlassWorthSubtitle(String total) {
    return '$total in total, by room';
  }

  @override
  String get reportsGlassSpendingTitle => 'Spending this month';

  @override
  String get reportsGlassSpendingSubtitle => 'By budget';

  @override
  String get reportsGlassWarrantiesTitle => 'Warranties ending soon';

  @override
  String reportsGlassWarrantyUntil(String date) {
    return 'Until $date';
  }

  @override
  String get reportsGlassPrintTitle => 'Print or share';

  @override
  String get reportsGlassPrintSubtitle =>
      'For insurance, moving or labelling boxes';

  @override
  String get reportsInsuranceAllLocations => 'All locations';

  @override
  String get reportsInsuranceAllTags => 'All tags';

  @override
  String get reportsInsuranceNoLocations => 'No locations yet';

  @override
  String get reportsInsuranceNoTags => 'No tags yet';

  @override
  String get reportsInsuranceFiltersError =>
      'Couldn\'t load the filter options.';

  @override
  String get reportsLabelRows => 'Rows';

  @override
  String get reportsLabelPageSetup => 'Page setup';

  @override
  String get reportsLabelSheetWidth => 'Sheet width (mm)';

  @override
  String get reportsLabelSheetHeight => 'Sheet height (mm)';

  @override
  String get reportsLabelTopMargin => 'Top/bottom margin (mm)';

  @override
  String get reportsLabelSideMargin => 'Side margins (mm)';

  @override
  String get reportsLabelStartPosition => 'Start at label';

  @override
  String get reportsLabelStartPositionHint =>
      'Skip labels already used on the first sheet.';

  @override
  String reportsLabelLayoutInvalid(int min) {
    return 'Labels don\'t fit: each one needs at least $min mm. Check rows, columns, margins and start position.';
  }

  @override
  String reportsLabelCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count labels',
      one: '1 label',
    );
    return '$_temp0';
  }

  @override
  String reportsLabelPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get reportsErrorForbidden =>
      'You don\'t have permission to export reports.';

  @override
  String get reportsErrorGeneric => 'Couldn\'t create the file. Try again.';

  @override
  String reportsCachedCopyShared(String date) {
    return 'Couldn\'t reach the server, so the copy saved on $date was shared.';
  }

  @override
  String get tagsSearchHint => 'Search tags';

  @override
  String tagsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get tagsEmptyTitle => 'No tags yet';

  @override
  String get tagsEmptySubtitle =>
      'Tags group items across locations, like “Fragile” or “Under warranty”.';

  @override
  String get tagsCreateFirst => 'Create first tag';

  @override
  String tagsNoMatches(String query) {
    return 'No tags match “$query”';
  }

  @override
  String get tagsFieldName => 'Name';

  @override
  String get tagsFieldNameRequired => 'Enter a tag name';

  @override
  String get tagsFieldDescription => 'Description (optional)';

  @override
  String get tagsFieldColor => 'Color';

  @override
  String get tagsColorCustom => 'Custom color';

  @override
  String tagsColorOption(String color) {
    return 'Color $color';
  }

  @override
  String get tagsCreateAction => 'Create tag';

  @override
  String get tagsSaveFailed => 'Couldn\'t save the tag. Try again.';

  @override
  String get tagsDeleteFailed => 'Couldn\'t delete the tag. Try again.';

  @override
  String get tagsActionForbidden =>
      'You don\'t have permission to change tags.';

  @override
  String get tagsActionOffline =>
      'You\'re offline. Connect to the internet and try again.';

  @override
  String tagsDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String tagsDeleteDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'It will be removed from $count items.',
      one: 'It will be removed from 1 item.',
      zero: 'No items use this tag.',
    );
    return '$_temp0 The items themselves are kept.';
  }

  @override
  String get tagsDeleteKeep => 'Keep tag';

  @override
  String tagsDeleted(String name) {
    return 'Tag “$name” deleted';
  }

  @override
  String get tagDetailItemsHeader => 'Tagged items';

  @override
  String get tagDetailEmptyTitle => 'No items with this tag';

  @override
  String get tagDetailEmptySubtitle =>
      'Add this tag to an item to see it here.';

  @override
  String get tagDetailLoadFailed =>
      'Couldn\'t load this tag. Check your connection and try again.';

  @override
  String get tagDetailNotFound => 'This tag no longer exists.';

  @override
  String get tagDetailLoadMore => 'Load more items';

  @override
  String get itemTemplatesDefaultsSection => 'Item defaults';

  @override
  String get itemTemplatesDefaultsHint =>
      'New items created from this template start with these values.';

  @override
  String get itemTemplatesItemName => 'Item name';

  @override
  String get itemTemplatesItemNameHelper =>
      'Leave empty to use the template name.';

  @override
  String get itemTemplatesItemNameRequired => 'Item name is required.';

  @override
  String get itemTemplatesItemDescription => 'Item description';

  @override
  String get itemTemplatesQuantity => 'Quantity';

  @override
  String get itemTemplatesQuantityInvalid =>
      'Enter a whole number of 1 or more.';

  @override
  String get itemTemplatesLocation => 'Location';

  @override
  String get itemTemplatesNoLocation => 'No location';

  @override
  String get itemTemplatesLocationRequired => 'Choose where the item goes.';

  @override
  String get itemTemplatesClearLocation => 'Clear location';

  @override
  String get itemTemplatesTags => 'Tags';

  @override
  String get itemTemplatesNoTags => 'No tags';

  @override
  String get itemTemplatesManufacturer => 'Manufacturer';

  @override
  String get itemTemplatesModelNumber => 'Model number';

  @override
  String get itemTemplatesInsured => 'Insured';

  @override
  String get itemTemplatesLifetimeWarranty => 'Lifetime warranty';

  @override
  String get itemTemplatesWarrantyDetails => 'Warranty details';

  @override
  String get itemTemplatesNotes => 'Notes';

  @override
  String get itemTemplatesCustomFields => 'Custom fields';

  @override
  String get itemTemplatesYes => 'Yes';

  @override
  String get itemTemplatesNo => 'No';

  @override
  String itemTemplatesCreatedOn(String date) {
    return 'Created $date';
  }

  @override
  String itemTemplatesUpdatedOn(String date) {
    return 'Updated $date';
  }

  @override
  String get itemTemplatesNotFoundTitle => 'Template not found';

  @override
  String get itemTemplatesNotFoundBody =>
      'It may have been deleted on another device.';

  @override
  String get itemTemplatesBackToList => 'Back to templates';

  @override
  String get itemTemplatesDetailLoadError => 'Could not load this template.';

  @override
  String get itemTemplatesCreateItemTitle => 'Create item from template';

  @override
  String itemTemplatesCreateItemBody(String name) {
    return 'Values come from \"$name\". Change anything before creating the item.';
  }

  @override
  String itemTemplatesMoreActions(String name) {
    return 'More actions for $name';
  }

  @override
  String get wardrobeAiStatusPending => 'Pending';

  @override
  String get wardrobeAiStatusAccepted => 'Accepted';

  @override
  String get wardrobeAiStatusRejected => 'Rejected';

  @override
  String get wardrobeAiStatusSuppressed => 'Hidden';

  @override
  String get wardrobeAiStatusFailed => 'Failed';

  @override
  String get wardrobeAiStatusRunning => 'Running';

  @override
  String get wardrobeAiStatusSucceeded => 'Completed';

  @override
  String get wardrobeAiStatusUnavailable => 'Provider unavailable';

  @override
  String get wardrobeAiBatchKindPhoto => 'Photo analysis';

  @override
  String get wardrobeAiBatchKindLabel => 'Care label';

  @override
  String get wardrobeAiBatchKindReceipt => 'Receipt';

  @override
  String get wardrobeAiSourceOcr => 'Text recognition';

  @override
  String get wardrobeAiSourceClassify => 'Classification';

  @override
  String get wardrobeAiSourceColour => 'Color detection';

  @override
  String get wardrobeAiSourceMaterial => 'Material detection';

  @override
  String get wardrobeAiSourceGenerated => 'AI generated';

  @override
  String get wardrobeAiErrorPolicyDenied => 'the provider refused the request';

  @override
  String get wardrobeAiErrorInvalidApiKey => 'the API key was rejected';

  @override
  String get wardrobeAiErrorModelUnavailable =>
      'the selected model isn\'t available';

  @override
  String get wardrobeAiErrorProviderUnavailable =>
      'the provider couldn\'t be reached';

  @override
  String get wardrobeAiErrorUnknown => 'unknown error';

  @override
  String get wardrobeAiSuggestionWaiting => 'Waiting for the AI provider';

  @override
  String wardrobeAiProposalConfidence(String percent) {
    return '$percent confidence';
  }

  @override
  String get wardrobeAiActionFailed =>
      'Couldn\'t save your decision. Try again.';

  @override
  String get wardrobeAiActionConflict =>
      'This was already decided elsewhere. The list was refreshed.';

  @override
  String get wardrobeAiSuggestionAcceptedToast => 'Suggestion accepted';

  @override
  String get wardrobeAiSuggestionRejectedToast => 'Suggestion dismissed';

  @override
  String get wardrobeAiProposalAcceptedToast => 'Applied to the item';

  @override
  String get wardrobeAiProposalRejectedToast => 'Proposal rejected';

  @override
  String get wardrobeAiProposalRestoredToast => 'Proposal restored';

  @override
  String get wardrobeAiConsentProviderFallback => 'your configured AI provider';

  @override
  String get wardrobeAiSuggestionDetailsEmpty => 'No details yet.';

  @override
  String wardrobeAiAuditDurationMs(String duration) {
    return '$duration ms';
  }

  @override
  String wardrobeAiAuditBatchSummary(String accepted, String total) {
    return '$accepted of $total accepted';
  }

  @override
  String get wardrobeAiSettingsOwnerOnly =>
      'Only the collection owner can change AI settings.';

  @override
  String get wardrobeAiSettingsModelRequired =>
      'Enter a model to turn on the provider';

  @override
  String get wardrobeAiSettingsBaseUrlInvalid =>
      'Enter a valid http(s) address without query or credentials';

  @override
  String get wardrobeAiSettingsClearKeyConfirmTitle => 'Remove the API key?';

  @override
  String get wardrobeAiSettingsClearKeyConfirmBody =>
      'The AI provider and suggestions will be turned off until you save a new key.';

  @override
  String get wardrobeAiSettingsClearKeyAction => 'Remove';

  @override
  String get wardrobeAiSettingsKeyCleared => 'API key removed';

  @override
  String get wardrobeAiSettingsFlagError =>
      'Couldn\'t change this setting. Try again.';

  @override
  String get wardrobeAiSettingsInvalidInput =>
      'Some settings were rejected. Check the address, model and timeout.';

  @override
  String get wardrobeAiTestRequestError =>
      'Couldn\'t run the connection test. Try again.';

  @override
  String get wardrobeAiTestUseModelHint => 'Tap a model to use it';

  @override
  String get wardrobeAiTestSelectedModelMissing =>
      'The model you entered isn\'t offered by this provider.';

  @override
  String get wardrobeAiTestSaveHint =>
      'Save your settings to keep this result.';

  @override
  String get wardrobeImportSourcePasteDesc =>
      'Paste a product description or listing text';

  @override
  String get wardrobeImportSourceBarcodeDesc =>
      'Scan or type the barcode on the tag';

  @override
  String get wardrobeImportSourceUrlDesc => 'Read details from a product page';

  @override
  String get wardrobeImportSourceSpreadsheetDesc =>
      'Import many items at once from a CSV file';

  @override
  String get wardrobeImportUrlInvalid =>
      'Enter a full web address starting with http:// or https://';

  @override
  String get wardrobeImportSourceUnavailable =>
      'This import source isn\'t available on this server.';

  @override
  String get wardrobeImportNetworkError =>
      'No connection. Check your internet and try again.';

  @override
  String get wardrobeImportSelectAtLeastOne =>
      'Select at least one field to import';

  @override
  String get wardrobeImportPreviewHint =>
      'Uncheck anything you don\'t want. You can review the item before saving it.';

  @override
  String get wardrobeImportFieldBrand => 'Brand';

  @override
  String get wardrobeImportFieldSubcategory => 'Subcategory';

  @override
  String get wardrobeImportFieldMaterial => 'Material';

  @override
  String get wardrobeImportFieldEan => 'EAN / barcode';

  @override
  String get wardrobeImportFieldSku => 'SKU / article number';

  @override
  String wardrobeImportSpreadsheetColumnLetter(String letter) {
    return 'Column $letter';
  }

  @override
  String wardrobeImportSpreadsheetColumnSample(String value) {
    return 'e.g. $value';
  }

  @override
  String wardrobeImportSpreadsheetRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows to import',
      one: '1 row to import',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSpreadsheetMappingHint =>
      'Match each column to a wardrobe field. Columns set to Skip are ignored. The import is saved right away.';

  @override
  String get wardrobeImportSpreadsheetNameRequired =>
      'Map one column to Name. Every item needs a name.';

  @override
  String get wardrobeImportSpreadsheetImportAction => 'Import items';

  @override
  String wardrobeImportSpreadsheetSkippedRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows were skipped',
      one: '1 row was skipped',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSpreadsheetReadError =>
      'Couldn\'t read this file. Choose a CSV or TSV file with data rows.';

  @override
  String get wardrobeImportSpreadsheetTooManyRows =>
      'This file has more than 5,000 rows. Split it into smaller files.';

  @override
  String get wardrobeImportImportMore => 'Import more';

  @override
  String get wardrobeExportCsvPreparing => 'Preparing your export…';

  @override
  String wardrobeExportCsvSaved(String path) {
    return 'Export saved to $path';
  }

  @override
  String get wardrobeExportCsvSaveDialogTitle => 'Save wardrobe export';

  @override
  String wardrobeShareExpiresOn(String date) {
    return 'Expires $date';
  }

  @override
  String wardrobeShareExpiredOn(String date) {
    return 'Expired $date';
  }

  @override
  String wardrobeShareRevokedOn(String date) {
    return 'Revoked $date';
  }

  @override
  String wardrobeShareCreatedOn(String date) {
    return 'Created $date';
  }

  @override
  String get wardrobeShareNeverExpires => 'Never expires';

  @override
  String get wardrobeShareRevokedToast => 'Link revoked';

  @override
  String get wardrobeShareRevokeError =>
      'Couldn\'t revoke this link. Try again.';

  @override
  String get wardrobeShareShareLinkAction => 'Share link';

  @override
  String get wardrobeSharesEmptyHint =>
      'To share, select items in your wardrobe and tap Share.';

  @override
  String get wardrobeShareExpiryLabel => 'Link expires';

  @override
  String wardrobeShareExpiresEndOfDay(String date) {
    return 'At the end of $date';
  }

  @override
  String get wardrobeShareClearExpiry => 'Remove expiry date';

  @override
  String get wardrobeShareWhatIsShared =>
      'Anyone with the link can see each item\'s name, category, colors, size and photos that aren\'t private. Purchase, resale and lending details stay hidden.';

  @override
  String get wardrobeShareShowDescription => 'Show description';

  @override
  String wardrobeShareItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeOwnerOnlyTitle =>
      'Only the collection owner can open this.';

  @override
  String get wardrobeShareLinkReadyTitle => 'Link ready';

  @override
  String wardrobeShareLinkReadyBody(String label) {
    return 'Send this link to $label. You can revoke it anytime under Shared links.';
  }

  @override
  String wardrobeShareMoreActions(String label) {
    return 'More actions for $label';
  }

  @override
  String get wardrobeShareRecipientHint => 'Who is this for? e.g. Mom';

  @override
  String wardrobeSharedViewerAvailableUntil(String date) {
    return 'Available until $date';
  }

  @override
  String get wardrobeSharedViewerSeasons => 'Seasons';

  @override
  String get wardrobeSharedViewerOccasions => 'Occasions';

  @override
  String get wardrobeSharedViewerStyle => 'Style';

  @override
  String get wardrobeSharedViewerMaterials => 'Materials';

  @override
  String get wardrobeSharedViewerColors => 'Colors';

  @override
  String wardrobeSharedViewerPhotoLabel(String name) {
    return 'Photo of $name';
  }

  @override
  String get wardrobeHomeLoadingItems => 'Loading your wardrobe…';

  @override
  String get wardrobeHomeSearchHint => 'Search by name, brand, or notes';

  @override
  String get wardrobeHomeSortTooltip => 'Sort items';

  @override
  String get wardrobeHomeSortNameAsc => 'Name (A–Z)';

  @override
  String get wardrobeHomeSortNameDesc => 'Name (Z–A)';

  @override
  String get wardrobeHomeSortType => 'Type';

  @override
  String get wardrobeHomeSortNewest => 'Recently added';

  @override
  String wardrobeHomeAppliedView(String name) {
    return 'Saved view: $name';
  }

  @override
  String wardrobeHomeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items yet',
    );
    return '$_temp0';
  }

  @override
  String wardrobeHomeUnknownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items need a location',
      one: '1 item needs a location',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeHomeUnknownChecking => 'Checking where your items are…';

  @override
  String get wardrobeHomeUnknownAllPlacedTitle => 'Every item has a place';

  @override
  String get wardrobeHomeUnknownAllPlacedBody =>
      'Nothing is waiting for a location right now.';

  @override
  String get wardrobeHomeLoadMoreError => 'Couldn\'t load more results';

  @override
  String wardrobeHomePieces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pieces',
      one: '1 piece',
    );
    return '$_temp0';
  }

  @override
  String wardrobeHomeOutfits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count outfits',
      one: '1 outfit',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeHomeClothesTab => 'Clothes';

  @override
  String get wardrobeHomeOutfitsTab => 'Outfits';

  @override
  String get wardrobeHomeTodaysOutfit => 'Today\'s outfit';

  @override
  String get wardrobeHomeWearThis => 'Wear this';

  @override
  String get wardrobeHomeWearThisDone => 'Saved as worn today';

  @override
  String get wardrobeHomeOutfitWornToday => 'Worn today';

  @override
  String wardrobeHomeWornTimes(int count) {
    return 'Worn $count×';
  }

  @override
  String get wardrobeHomeAddClothing => 'Add clothing';

  @override
  String get wardrobeHomeAiStylist => 'AI stylist';

  @override
  String get wardrobeHomeAllOutfits => 'All outfits';

  @override
  String get wardrobeSavedViewUpdateError => 'Couldn\'t update this saved view';

  @override
  String get wardrobeSavedViewPinError => 'Couldn\'t change the pin';

  @override
  String get wardrobeSavedViewPinLimitError =>
      'You can pin up to 4 views. Unpin one first.';

  @override
  String get wardrobeSavedViewInvalidFilterError =>
      'This saved view uses a filter that is no longer supported. Delete it and save it again.';

  @override
  String get wardrobeSavedViewNotFoundError =>
      'This saved view no longer exists.';

  @override
  String get wardrobeCareSearchClearAction => 'Clear filters';

  @override
  String get wardrobeCareSearchIdleHint =>
      'Choose one or more care instructions, then tap Search.';

  @override
  String get wardrobeTodayCameraError => 'Couldn\'t open the camera';

  @override
  String get wardrobeDashboardWidgetOpenTooltip => 'Open Wardrobe';

  @override
  String get wardrobeDashboardWidgetUnknownItem => 'Unnamed item';

  @override
  String get wardrobeLookOccasionAny => 'Any occasion';

  @override
  String get wardrobeLookOccasionCasual => 'Casual';

  @override
  String get wardrobeLookOccasionWork => 'Work';

  @override
  String get wardrobeLookOccasionFormal => 'Formal';

  @override
  String get wardrobeLookOccasionAthletic => 'Sport';

  @override
  String get wardrobeLookOccasionLoungewear => 'Lounging at home';

  @override
  String get wardrobeLookOccasionOutdoor => 'Outdoors';

  @override
  String get wardrobeLookOccasionWedding => 'Wedding';

  @override
  String get wardrobeLookOccasionFuneral => 'Funeral';

  @override
  String get wardrobeLookOccasionDate => 'Date';

  @override
  String get wardrobeLookOccasionParty => 'Party';

  @override
  String get wardrobeLookOccasionTravel => 'Travel';

  @override
  String get wardrobeLookSeasonAllSeason => 'All seasons';

  @override
  String get wardrobeLookSeasonSpring => 'Spring';

  @override
  String get wardrobeLookSeasonSummer => 'Summer';

  @override
  String get wardrobeLookSeasonAutumn => 'Autumn';

  @override
  String get wardrobeLookSeasonWinter => 'Winter';

  @override
  String get wardrobeLookWeatherAny => 'Any weather';

  @override
  String get wardrobeLookWeatherHot => 'Hot';

  @override
  String get wardrobeLookWeatherWarm => 'Warm';

  @override
  String get wardrobeLookWeatherMild => 'Mild';

  @override
  String get wardrobeLookWeatherCool => 'Cool';

  @override
  String get wardrobeLookWeatherCold => 'Cold';

  @override
  String get wardrobeLookWeatherRainy => 'Rainy';

  @override
  String get wardrobeLookWeatherSnowy => 'Snowy';

  @override
  String get wardrobeLookDressCodeNone => 'No dress code';

  @override
  String get wardrobeLookDressCodeBusiness => 'Business';

  @override
  String get wardrobeLookDressCodeBusinessCasual => 'Business casual';

  @override
  String get wardrobeLookDressCodeSmartCasual => 'Smart casual';

  @override
  String get wardrobeLookDressCodeCasual => 'Casual';

  @override
  String get wardrobeLookDressCodeBlackTie => 'Black tie';

  @override
  String get wardrobeLookDressCodeCocktail => 'Cocktail';

  @override
  String get wardrobeLookDressCodeCostume => 'Costume';

  @override
  String get wardrobeLookDressCodeActivewear => 'Activewear';

  @override
  String get wardrobeLookRoleTop => 'Top';

  @override
  String get wardrobeLookRoleBottom => 'Bottom';

  @override
  String get wardrobeLookRoleOuterwear => 'Outerwear';

  @override
  String get wardrobeLookRoleFootwear => 'Footwear';

  @override
  String get wardrobeLookRoleAccessory => 'Accessory';

  @override
  String get wardrobeLookRoleOnesie => 'One-piece';

  @override
  String get wardrobeLookRoleOther => 'Other';

  @override
  String get wardrobeRuleKindExcludes => 'Never wear together';

  @override
  String get wardrobeRuleKindRequires => 'Always wear with';

  @override
  String get wardrobeRuleKindClashesWith => 'Colours clash';

  @override
  String get wardrobeRuleKindRestrictedTo => 'Restricted to';

  @override
  String get wardrobeRuleKindHelpExcludes =>
      'Flags a look that contains both items.';

  @override
  String get wardrobeRuleKindHelpRequires =>
      'Flags a look that has the first item but not the second.';

  @override
  String get wardrobeRuleKindHelpClashesWith =>
      'Flags a look that mixes these two colours.';

  @override
  String get wardrobeRuleKindHelpRestrictedTo =>
      'Flags a look that uses this item or category for any other occasion.';

  @override
  String get wardrobeRuleOccasionsLabel => 'Allowed occasions';

  @override
  String get wardrobeRuleDimensionItem => 'Item';

  @override
  String get wardrobeRuleDimensionCategory => 'Category';

  @override
  String get wardrobeRuleDimensionSubcategory => 'Subcategory';

  @override
  String get wardrobeRuleDimensionColour => 'Colour';

  @override
  String get wardrobeRuleDimensionSeason => 'Season';

  @override
  String get wardrobeRuleDimensionFormality => 'Formality';

  @override
  String get wardrobeRuleDimensionCareClass => 'Care class';

  @override
  String get wardrobeRuleDimensionAny => 'Anything';

  @override
  String get wardrobeRuleSeverityWarning => 'Warn me';

  @override
  String get wardrobeRuleSeverityBlock => 'Block saving';

  @override
  String get wardrobeRuleColourHint => 'Colour name, e.g. red';

  @override
  String get wardrobeRuleCategoryHint => 'Category name, e.g. jackets';

  @override
  String get wardrobeRuleChooseItemAction => 'Choose item';

  @override
  String wardrobeRuleEnableToggle(String reason) {
    return 'Rule enabled: $reason';
  }

  @override
  String get wardrobeLendingConditionNotRecorded => 'Not recorded';

  @override
  String get wardrobeLendingDueToday => 'Due today';

  @override
  String get wardrobeLendingReturnTitle => 'Mark as returned?';

  @override
  String get wardrobeLendingReturnBody =>
      'The item goes back into your wardrobe as owned.';

  @override
  String get wardrobeBorrowingReturnBody =>
      'It will be removed from your borrowed list.';

  @override
  String get wardrobeLendingReturnNotesLabel => 'Return notes';

  @override
  String get wardrobeLendingEmptyHint =>
      'To lend something, open the item and choose Lend out.';

  @override
  String wardrobeLendingDepositValue(String amount) {
    return 'Deposit: $amount';
  }

  @override
  String get wardrobePlanningUnknownItem => 'Unknown item';

  @override
  String wardrobePlanningActionsFor(String name) {
    return 'Actions for $name';
  }

  @override
  String get wardrobePlanningUndoAction => 'Undo';

  @override
  String get wardrobePlanningOpenAction => 'Open';

  @override
  String get wardrobeLookNotFoundTitle => 'This look no longer exists';

  @override
  String get wardrobeLookBackToLooksAction => 'Back to looks';

  @override
  String get wardrobeLookSaveAnywayAction => 'Save anyway';

  @override
  String get wardrobeLookBlockedBody =>
      'This breaks a rule that blocks saving. You can still save it.';

  @override
  String get wardrobeLookWarningsTitle => 'Saved with rule warnings';

  @override
  String get wardrobeLookItemRequiredLabel => 'Must-have piece';

  @override
  String get wardrobeLookItemRequiredHint =>
      'Turn off for optional extras, like a scarf.';

  @override
  String get wardrobeLookItemOptionalBadge => 'Optional';

  @override
  String get wardrobeLookItemSearchHint => 'Search your items';

  @override
  String get wardrobeLookItemPickerNoMatch => 'No items match your search';

  @override
  String get wardrobeLookItemSlotHint => 'Optional, e.g. base layer';

  @override
  String wardrobeLookRatingStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeLookRulesHint =>
      'Rules warn you when a look mixes pieces that don\'t go together.';

  @override
  String get wardrobeCalendarTodayAction => 'Today';

  @override
  String get wardrobeCalendarHint =>
      'Tap a day to plan a look or see what was worn.';

  @override
  String get wardrobeCalendarNoLooksTitle => 'Create a look first';

  @override
  String get wardrobeCalendarNoLooksBody =>
      'Plans use your saved looks. Put one together, then come back to schedule it.';

  @override
  String get wardrobeCalendarGoToLooksAction => 'Go to looks';

  @override
  String get wardrobeCalendarPlanStatePlanned => 'Upcoming';

  @override
  String get wardrobeDetailEnumOther => 'Other';

  @override
  String get wardrobeDetailCategoryTops => 'Tops';

  @override
  String get wardrobeDetailCategoryBottoms => 'Bottoms';

  @override
  String get wardrobeDetailCategoryOuterwear => 'Outerwear';

  @override
  String get wardrobeDetailCategoryDress => 'Dress';

  @override
  String get wardrobeDetailCategorySuit => 'Suit';

  @override
  String get wardrobeDetailCategoryUnderwear => 'Underwear';

  @override
  String get wardrobeDetailCategoryActivewear => 'Activewear';

  @override
  String get wardrobeDetailCategorySwimwear => 'Swimwear';

  @override
  String get wardrobeDetailCategoryFootwear => 'Footwear';

  @override
  String get wardrobeDetailCategoryAccessory => 'Accessory';

  @override
  String get wardrobeDetailCategoryWatch => 'Watch';

  @override
  String get wardrobeDetailCategoryBag => 'Bag';

  @override
  String get wardrobeDetailCategoryJewelry => 'Jewelry';

  @override
  String get wardrobeDetailCategoryPerfume => 'Perfume';

  @override
  String get wardrobeDetailPatternSolid => 'Solid';

  @override
  String get wardrobeDetailPatternStriped => 'Striped';

  @override
  String get wardrobeDetailPatternChecked => 'Checked';

  @override
  String get wardrobeDetailPatternFloral => 'Floral';

  @override
  String get wardrobeDetailPatternGraphic => 'Graphic';

  @override
  String get wardrobeDetailPatternAnimal => 'Animal print';

  @override
  String get wardrobeDetailPatternGeometric => 'Geometric';

  @override
  String get wardrobeDetailPatternTextured => 'Textured';

  @override
  String get wardrobeDetailSizeSystemEu => 'EU';

  @override
  String get wardrobeDetailSizeSystemUs => 'US';

  @override
  String get wardrobeDetailSizeSystemUk => 'UK';

  @override
  String get wardrobeDetailSizeSystemJp => 'Japan';

  @override
  String get wardrobeDetailSizeSystemInternational => 'International (S/M/L)';

  @override
  String get wardrobeDetailFitSlim => 'Slim';

  @override
  String get wardrobeDetailFitRegular => 'Regular';

  @override
  String get wardrobeDetailFitRelaxed => 'Relaxed';

  @override
  String get wardrobeDetailFitOversized => 'Oversized';

  @override
  String get wardrobeDetailFitTailored => 'Tailored';

  @override
  String get wardrobeDetailUsageDaily => 'Daily';

  @override
  String get wardrobeDetailUsageWeekly => 'Weekly';

  @override
  String get wardrobeDetailUsageMonthly => 'Monthly';

  @override
  String get wardrobeDetailUsageOccasionally => 'Occasionally';

  @override
  String get wardrobeDetailUsageRarely => 'Rarely';

  @override
  String get wardrobeDetailStatusWishlist => 'On wishlist';

  @override
  String get wardrobeDetailStatusOrdered => 'Ordered';

  @override
  String get wardrobeDetailStatusOwned => 'Owned';

  @override
  String get wardrobeDetailStatusInUse => 'In use';

  @override
  String get wardrobeDetailStatusInLaundry => 'In the laundry';

  @override
  String get wardrobeDetailStatusAtTailor => 'At the tailor';

  @override
  String get wardrobeDetailStatusAtDryCleaner => 'At the dry cleaner';

  @override
  String get wardrobeDetailStatusInRepair => 'In repair';

  @override
  String get wardrobeDetailStatusLent => 'Lent out';

  @override
  String get wardrobeDetailStatusForSale => 'For sale';

  @override
  String get wardrobeDetailStatusReserved => 'Reserved';

  @override
  String get wardrobeDetailStatusSold => 'Sold';

  @override
  String get wardrobeDetailStatusDonated => 'Donated';

  @override
  String get wardrobeDetailStatusLost => 'Lost';

  @override
  String get wardrobeDetailStatusDisposed => 'Disposed of';

  @override
  String get wardrobeDetailStatusArchived => 'Archived';

  @override
  String get wardrobeDetailStatusReasonLabel => 'Reason (optional)';

  @override
  String get wardrobeDetailStatusNewLabel => 'New status';

  @override
  String get wardrobeDetailPhotoTypeFront => 'Front';

  @override
  String get wardrobeDetailPhotoTypeBack => 'Back';

  @override
  String get wardrobeDetailPhotoTypeSide => 'Side';

  @override
  String get wardrobeDetailPhotoTypeDetail => 'Detail';

  @override
  String get wardrobeDetailPhotoTypeLabelTag => 'Label';

  @override
  String get wardrobeDetailPhotoTypeCare => 'Care label';

  @override
  String get wardrobeDetailPhotoTypeReceipt => 'Receipt';

  @override
  String get wardrobeDetailPhotoTypeDamage => 'Damage';

  @override
  String get wardrobeDetailPhotoTypeWorn => 'Worn';

  @override
  String get wardrobeDetailPhotoSettingsTitle => 'Photo settings';

  @override
  String get wardrobeDetailPhotoCutoutBadge => 'Cutout';

  @override
  String get wardrobeDetailPhotoCutoutDiscardSuccess => 'Cutout discarded';

  @override
  String get wardrobeDetailPhotoCutoutSaveSuccess => 'Cutout saved';

  @override
  String get wardrobeDetailPhotoOpenActions => 'Photo options';

  @override
  String get wardrobeDetailReturnStatusNone => 'No return';

  @override
  String get wardrobeDetailReturnStatusRequested => 'Return requested';

  @override
  String get wardrobeDetailReturnStatusReturned => 'Returned';

  @override
  String get wardrobeDetailReturnStatusPartiallyRefunded =>
      'Partially refunded';

  @override
  String get wardrobeDetailReturnStatusRefunded => 'Refunded';

  @override
  String get wardrobeDetailPaymentMethodLabel => 'Payment method';

  @override
  String get wardrobeDetailDiscountLabel => 'Discount';

  @override
  String get wardrobeDetailTaxLabel => 'Tax';

  @override
  String get wardrobeDetailShippingLabel => 'Shipping';

  @override
  String get wardrobeDetailReturnStatusLabel => 'Return status';

  @override
  String get wardrobeDetailRefundLabel => 'Refund';

  @override
  String get wardrobeDetailLongTailFragrance => 'Fragrance concentration';

  @override
  String get wardrobeDetailLongTailWatchMovement => 'Watch movement';

  @override
  String get wardrobeDetailLongTailBagCapacity => 'Capacity (liters)';

  @override
  String get wardrobeDetailUnknownLocation => 'Unknown location';

  @override
  String get wardrobeDetailMoveSpecialPlaceOption => 'Other place';

  @override
  String get wardrobeDetailMoveSpecialPlaceLabel => 'Where is it?';

  @override
  String get wardrobeDetailMoveSelectLocation => 'Choose a location';

  @override
  String get wardrobeDetailMoveLocationsLoadError =>
      'Couldn\'t load your locations';

  @override
  String get wardrobeDetailMoveNoLocations =>
      'No locations yet. Choose \"Other place\" instead.';

  @override
  String wardrobeDetailWearRateSemantics(int count) {
    return 'Rate $count of 5';
  }

  @override
  String get wardrobeDetailConditionNew => 'New';

  @override
  String get wardrobeDetailConditionNewWithTags => 'New with tags';

  @override
  String get wardrobeDetailConditionLikeNew => 'Like new';

  @override
  String get wardrobeDetailConditionExcellent => 'Excellent';

  @override
  String get wardrobeDetailConditionGood => 'Good';

  @override
  String get wardrobeDetailConditionFair => 'Fair';

  @override
  String get wardrobeDetailConditionPoor => 'Poor';

  @override
  String get wardrobeDetailConditionUnknown => 'Unknown';

  @override
  String get wardrobeCareValueWashCold => 'Cold wash';

  @override
  String get wardrobeCareValueWash30 => '30 °C';

  @override
  String get wardrobeCareValueWash40 => '40 °C';

  @override
  String get wardrobeCareValueWash60 => '60 °C';

  @override
  String get wardrobeCareValueWash95 => '95 °C';

  @override
  String get wardrobeCareValueWashGentle => 'Gentle cycle';

  @override
  String get wardrobeCareValueWashNormal => 'Normal cycle';

  @override
  String get wardrobeCareValueWashHand => 'Hand wash';

  @override
  String get wardrobeCareValueBleachNone => 'Do not bleach';

  @override
  String get wardrobeCareValueBleachAny => 'Any bleach allowed';

  @override
  String get wardrobeCareValueBleachOnly => 'Non-chlorine bleach only';

  @override
  String get wardrobeCareValueDryTumble => 'Tumble dry';

  @override
  String get wardrobeCareValueDryNatural => 'Air dry';

  @override
  String get wardrobeCareValueDryBoth => 'Tumble or air dry';

  @override
  String get wardrobeCareValueIronNone => 'Do not iron';

  @override
  String get wardrobeCareValueIronLow => 'Iron on low heat';

  @override
  String get wardrobeCareValueIronMedium => 'Iron on medium heat';

  @override
  String get wardrobeCareValueIronHigh => 'Iron on high heat';

  @override
  String get wardrobeCareValueProfClean => 'Professional cleaning';

  @override
  String get wardrobeCareValueProfNone => 'No professional cleaning';

  @override
  String get wardrobeDetailRuleKindExcludes => 'Excludes';

  @override
  String get wardrobeDetailRuleKindRequires => 'Requires';

  @override
  String get wardrobeDetailRuleKindClashesWith => 'Clashes with';

  @override
  String get wardrobeDetailRuleKindRestrictedTo => 'Restricted to';

  @override
  String get wardrobeDetailWearingToday => 'I\'m wearing this today';

  @override
  String wardrobeDetailSizeValue(String size) {
    return 'Size $size';
  }

  @override
  String get wardrobeDetailCleanState => 'Clean';

  @override
  String get wardrobeDetailNeedsWashState => 'Needs washing';

  @override
  String get wardrobeDetailWashAction => 'Wash';

  @override
  String get wardrobeDetailMovedToLaundry => 'Moved to the laundry';

  @override
  String get wardrobeDetailGiveAwayAction => 'Give away';

  @override
  String get wardrobeDetailGiveAwayTitle => 'Give this away?';

  @override
  String get wardrobeDetailGiveAwayBody => 'It will be marked as donated.';

  @override
  String get wardrobeDetailGaveAway => 'Marked as donated';

  @override
  String get wardrobeDetailFactsSection => 'Details';

  @override
  String get wardrobeDetailFactWorn => 'Worn';

  @override
  String wardrobeDetailFactWornTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeDetailFactLastWorn => 'Last worn';

  @override
  String get wardrobeDetailFactBought => 'Bought';

  @override
  String get wardrobeFormNotSetOption => 'Not set';

  @override
  String get wardrobeFormOtherSpecifyLabel => 'Please specify';

  @override
  String get wardrobeFormOtherSpecifyRequired => 'Describe this option';

  @override
  String get wardrobeFormCurrencyHint => 'e.g. EUR';

  @override
  String get wardrobeFormCurrencyInvalid => 'Use a 3-letter code like EUR';

  @override
  String get wardrobeFormPriceInvalid => 'Enter a valid amount';

  @override
  String get wardrobeFormFixErrors => 'Check the highlighted fields';

  @override
  String get wardrobeFormRemovePurchase => 'Remove purchase';

  @override
  String get wardrobeFormPurchaseRemovedNote =>
      'The purchase details will be removed when you save.';

  @override
  String get wardrobeResaleRelistAction => 'Mark as listed';

  @override
  String get wardrobeResaleRelistSuccess => 'Listing is live';

  @override
  String get wardrobeResaleAlreadyListed =>
      'This item already has a resale listing.';

  @override
  String get wardrobeFormListHint => 'Separate values with commas';

  @override
  String get wardrobeDedupIntro =>
      'Find items you already own with the same barcode, product code or product link. Leave the fields empty to use the ones saved on this item.';

  @override
  String get wardrobeDedupBarcodeLabel => 'Barcode (EAN/UPC)';

  @override
  String get wardrobeDedupProductCodeLabel => 'Product code (SKU)';

  @override
  String get wardrobeDedupUrlLabel => 'Product link';

  @override
  String get wardrobeDedupExactBadge => 'Exact match';

  @override
  String wardrobeDedupMatchedOn(String keys) {
    return 'Matched on: $keys';
  }

  @override
  String get wardrobeDedupDismissError => 'Couldn\'t dismiss this match';

  @override
  String get wardrobeDedupOpenItem => 'Open item';

  @override
  String get wardrobeResaleNotListed => 'Not listed for resale yet.';

  @override
  String get wardrobeResaleStatusOfferPending => 'Offer pending';

  @override
  String get wardrobeResaleStatusExpired => 'Expired';

  @override
  String get wardrobeResaleNoPlatform => 'No platform yet (draft)';

  @override
  String get wardrobeResaleTitleRequired => 'Enter a title';

  @override
  String get wardrobeResalePricePositive => 'Enter a price greater than zero';

  @override
  String get wardrobeResaleFloorAboveAsking =>
      'The minimum can\'t be higher than the asking price';

  @override
  String wardrobeResaleReduceTooHigh(String price) {
    return 'Enter a price lower than $price';
  }

  @override
  String get wardrobeResaleReduceReasonDefault => 'Price drop';

  @override
  String get wardrobeResaleConditionLabel => 'Condition';

  @override
  String get wardrobeResaleConditionNotStated => 'Not stated';

  @override
  String wardrobeResaleSuggestedPrice(String price) {
    return 'Suggested price: $price';
  }

  @override
  String get wardrobeResaleNetProceedsLabel => 'Net proceeds';

  @override
  String get wardrobeResaleProfitLossLabel => 'Profit / loss';

  @override
  String get wardrobeResaleSoldOnLabel => 'Sold on';

  @override
  String get wardrobeResaleMarketplaceLabel => 'Marketplace format';

  @override
  String get wardrobeResaleLoadError => 'Couldn\'t load the resale listing';

  @override
  String get wardrobeResaleActionError => 'Couldn\'t update the listing';

  @override
  String get wardrobeResaleCreateSuccess => 'Listing created';

  @override
  String get wardrobeResaleReduceSuccess => 'Price reduced';

  @override
  String get wardrobeResaleSoldSuccess => 'Marked as sold';

  @override
  String get wardrobeResaleUnmarkSuccess => 'Sale reversed';

  @override
  String get wardrobeResaleDelistSuccess => 'Listing delisted';

  @override
  String get wardrobeResaleDelistConfirmTitle => 'Delist this item?';

  @override
  String get wardrobeResaleDelistConfirmBody =>
      'The listing stays in your history but is no longer offered for sale.';

  @override
  String get wardrobeResaleUnmarkConfirmTitle => 'Reverse this sale?';

  @override
  String get wardrobeResaleUnmarkConfirmBody =>
      'The item goes back to \"for sale\" and the sale details are cleared.';

  @override
  String wardrobeResaleBelowFloorDetail(String net, String floor) {
    return 'Net $net is below your minimum of $floor.';
  }

  @override
  String get wardrobeAiSuggestionApplyUnavailable =>
      'This suggestion can\'t be applied. An item it uses may have been removed.';

  @override
  String get wardrobeImportBarcodeInvalid => 'Enter 8 to 14 digits';

  @override
  String get wardrobeAiSuggestionDetailsTitle => 'Details';

  @override
  String wardrobeAiCreatedOn(String date) {
    return 'Requested $date';
  }

  @override
  String wardrobePickerAddSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count items',
      one: 'Add 1 item',
      zero: 'Add',
    );
    return '$_temp0';
  }

  @override
  String get wardrobePickerItemsEmpty =>
      'No wardrobe items yet. Add items to your wardrobe first.';

  @override
  String get wardrobePickerItemsLoadError =>
      'Couldn\'t load your wardrobe items';

  @override
  String get wardrobePickerLooksLoadError => 'Couldn\'t load your looks';

  @override
  String get wardrobePickerUnnamedLook => 'Untitled look';

  @override
  String get wardrobeReportKeepDescription =>
      'Items you wear often. They earn their place.';

  @override
  String get wardrobeReportRepairDescription =>
      'Damaged items, or items your outfit rules flagged, that are worth fixing.';

  @override
  String get wardrobeReportSellDescription =>
      'Items you haven\'t worn in months that still have resale value.';

  @override
  String get wardrobeReportDonateDescription =>
      'Items you haven\'t worn in months with little resale value.';

  @override
  String get wardrobeReportReplaceDescription =>
      'Favourites you wear often that are showing damage.';

  @override
  String get wardrobeReportBuyDescription =>
      'Gaps found by your outfit rules and looks.';

  @override
  String get wardrobeReportsCoverageStale =>
      'Few wears logged recently, so this report may be incomplete.';

  @override
  String wardrobeReportsDaysOwned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Owned $count days',
      one: 'Owned 1 day',
    );
    return '$_temp0';
  }

  @override
  String wardrobeReportsWearCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Worn $count times',
      one: 'Worn once',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeReportsGapLabel => 'Not in your wardrobe yet';

  @override
  String get wardrobeStyleProfileRecomputeError =>
      'Couldn\'t update your style profile';

  @override
  String get wardrobeTripActivitiesLabel => 'Activities';

  @override
  String get wardrobeTripActivitiesHelp =>
      'Used by Check packing, for example to remind you of formal wear.';

  @override
  String get wardrobeTripActivityFormal => 'Formal event';

  @override
  String get wardrobeTripActivityBusiness => 'Business';

  @override
  String get wardrobeTripActivityBeach => 'Beach';

  @override
  String get wardrobeTripActivityHiking => 'Hiking';

  @override
  String get wardrobeTripActivitySport => 'Sport';

  @override
  String get wardrobeTripBackToTrips => 'Back to trips';

  @override
  String get wardrobeTripDateOrderError =>
      'The end date must be on or after the start date.';

  @override
  String get wardrobeTripDestinationHint => 'e.g. Paris';

  @override
  String get wardrobeTripDismissFindingError => 'Couldn\'t dismiss this advice';

  @override
  String wardrobeTripDurationLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripEvaluateWarningsError =>
      'Couldn\'t check your packing';

  @override
  String get wardrobeTripFindingNoShoesTitle => 'No shoes packed';

  @override
  String get wardrobeTripFindingNoShoesBody =>
      'Your trip has a formal activity but the pack list has no shoes.';

  @override
  String get wardrobeTripFindingNoFormalTitle => 'No formal outfit';

  @override
  String get wardrobeTripFindingNoFormalBody =>
      'A formal activity is planned but nothing formal is on the pack list.';

  @override
  String get wardrobeTripFindingSimilarTitle => 'Very similar items';

  @override
  String get wardrobeTripFindingSimilarBody =>
      'Two items on the pack list share the same category and color. One may be enough.';

  @override
  String wardrobeTripFindingRuleTitle(String rule) {
    return 'Outfit rule: $rule';
  }

  @override
  String wardrobeTripFindingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packing tips found',
      one: '1 packing tip found',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripLoadError => 'Couldn\'t load this trip';

  @override
  String wardrobeTripMarkPackedAction(String name) {
    return 'Mark $name as packed';
  }

  @override
  String wardrobeTripMissingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items marked missing',
      one: '1 item marked missing',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripMoreActions => 'More trip actions';

  @override
  String get wardrobeTripMoveToPacked => 'Mark as packed';

  @override
  String get wardrobeTripMoveToMissing => 'Mark as missing';

  @override
  String get wardrobeTripMoveToReturned => 'Mark as returned';

  @override
  String get wardrobeTripNotFoundTitle => 'Trip not found';

  @override
  String get wardrobeTripNotFoundBody =>
      'This trip was deleted or belongs to another collection.';

  @override
  String get wardrobeTripPackFromLookNothingAdded =>
      'This look has no items to pack.';

  @override
  String wardrobeTripPackItemActions(String name) {
    return 'Actions for $name';
  }

  @override
  String get wardrobeTripPackItemAddError => 'Couldn\'t add to the pack list';

  @override
  String get wardrobeTripPackItemEmptyBody =>
      'Add items one by one, or everything from a look.';

  @override
  String get wardrobeTripPackItemPickerTitle => 'Add to pack list';

  @override
  String get wardrobeTripPackItemRemoveAction => 'Remove from list';

  @override
  String get wardrobeTripPackItemRemoveTitle => 'Remove from pack list?';

  @override
  String get wardrobeTripPackItemRemoveBody =>
      'The item stays in your wardrobe.';

  @override
  String get wardrobeTripPackItemRemoveError => 'Couldn\'t remove the item';

  @override
  String get wardrobeTripPackItemRemoved => 'Removed from pack list';

  @override
  String get wardrobeTripPackItemUnknown => 'Wardrobe item';

  @override
  String wardrobeTripPackItemsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items added',
      one: '1 item added',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripPackSourceFromLook => 'From a look';

  @override
  String get wardrobeTripPackStateError => 'Couldn\'t update the item';

  @override
  String wardrobeTripPackedProgress(int done, int total) {
    return '$done of $total packed';
  }

  @override
  String wardrobeTripTimingUpcoming(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days days',
      one: 'Starts tomorrow',
      zero: 'Starts today',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripTimingOngoing => 'On the trip now';

  @override
  String get wardrobeTripTimingPast => 'Past trip';

  @override
  String get wardrobeWishlistAdviceOwnSimilarTitle =>
      'You already own similar items';

  @override
  String wardrobeWishlistAdviceOwnSimilarBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items you own match this entry.',
      one: '1 item you own matches this entry.',
    );
    return '$_temp0 Do you really need another?';
  }

  @override
  String get wardrobeWishlistAdviceColourFewTitle => 'Few items in this color';

  @override
  String wardrobeWishlistAdviceColourCountBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This color goes with only $count items in your wardrobe, so it may be hard to combine.',
      one:
          'This color goes with only one item in your wardrobe, so it may be hard to combine.',
      zero:
          'Nothing in your wardrobe has this color yet, so it may be hard to combine.',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeWishlistFulfillNotFound =>
      'This wishlist entry no longer exists.';

  @override
  String get wardrobeWishlistFulfillAlreadyDone =>
      'This entry is already marked as bought.';

  @override
  String get wardrobeWishlistFulfillInvalidItem =>
      'Pick an item from this collection.';

  @override
  String wardrobeReportSlotGapName(String role, String look) {
    return '$role for $look';
  }

  @override
  String wardrobeReportReasonKeep(int wears, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: 'Worn $wears times',
      one: 'Worn once',
    );
    return '$_temp0 in the last $days days. A high-rotation piece.';
  }

  @override
  String wardrobeReportReasonReplace(int wears, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: 'Worn $wears times',
      one: 'Worn once',
    );
    return '$_temp0 in the last $days days despite damage. Worth replacing.';
  }

  @override
  String wardrobeReportReasonDonate(int days) {
    return 'Not worn in the last $days days. Still usable, but with little resale value.';
  }

  @override
  String wardrobeReportReasonSell(int days) {
    return 'Not worn in the last $days days, and it still has resale value.';
  }

  @override
  String wardrobeReportReasonSellPrice(int days, String price) {
    return 'Not worn in the last $days days. You could get back about $price.';
  }

  @override
  String get wardrobeReportReasonInRepair => 'Currently in repair.';

  @override
  String get wardrobeReportReasonDamageNote => 'Has a damage note.';

  @override
  String get wardrobeReportReasonRuleWarning =>
      'One of your outfit rules flags this item.';

  @override
  String wardrobeReportReasonCategoryGap(String category) {
    return 'An outfit rule needs something in $category, and you have nothing there.';
  }

  @override
  String wardrobeReportReasonSlotGap(String role, String look) {
    return 'The look \"$look\" has no $role.';
  }

  @override
  String get wardrobeWishlistAdviceNoShoesTitle => 'No matching shoes';

  @override
  String get wardrobeWishlistAdviceNoShoesBody =>
      'You have fewer than 2 pairs of shoes in this color family. This purchase may sit unworn.';

  @override
  String get wardrobeWishlistAdviceGapTitle => 'Fills a real gap';

  @override
  String wardrobeWishlistAdviceGapBody(String color) {
    return 'You don\'t own anything in $color yet.';
  }

  @override
  String get wardrobeWishlistAtTargetPrice =>
      'The latest price is at or below your target.';

  @override
  String get wardrobeWishlistBackToList => 'Back to wishlist';

  @override
  String get wardrobeWishlistColourHint => 'e.g. Navy';

  @override
  String get wardrobeWishlistCountInvalid =>
      'Enter a whole number of 0 or more.';

  @override
  String wardrobeWishlistDeadlineChip(String date) {
    return 'Buy by $date';
  }

  @override
  String get wardrobeWishlistDeadlineClear => 'Clear deadline';

  @override
  String get wardrobeWishlistDeadlineNone => 'No deadline';

  @override
  String get wardrobeWishlistExpectedOutfitsHelp =>
      'How many outfits you could build with it.';

  @override
  String get wardrobeWishlistFabricHint => 'e.g. 100% wool';

  @override
  String get wardrobeWishlistFulfillError =>
      'Couldn\'t mark this item as bought';

  @override
  String get wardrobeWishlistFulfillPickerTitle => 'Which item did you buy?';

  @override
  String get wardrobeWishlistFulfillSuccess => 'Marked as bought';

  @override
  String wardrobeWishlistFulfilledOn(String date) {
    return 'Bought on $date';
  }

  @override
  String get wardrobeWishlistItemLoadError =>
      'Couldn\'t load this wishlist item';

  @override
  String get wardrobeWishlistMoreActions => 'More wishlist actions';

  @override
  String get wardrobeWishlistNotFoundTitle => 'Wishlist item not found';

  @override
  String get wardrobeWishlistNotFoundBody =>
      'It was removed or belongs to another collection.';

  @override
  String get wardrobeWishlistOpenLink => 'Open product page';

  @override
  String get wardrobeWishlistOpenLinkError => 'Couldn\'t open the link';

  @override
  String wardrobeWishlistPriceChartSemantics(int count, String price) {
    return 'Price chart with $count observations, latest $price';
  }

  @override
  String get wardrobeWishlistPriceEventAdded => 'Price logged';

  @override
  String get wardrobeWishlistPriceEventError => 'Couldn\'t log the price';

  @override
  String get wardrobeWishlistPriceEventSourceHint =>
      'e.g. shop or website (optional)';

  @override
  String get wardrobeWishlistPriceHistoryEmpty => 'No prices logged yet.';

  @override
  String get wardrobeWishlistPriceInvalid => 'Enter a valid price, e.g. 49.90';

  @override
  String get wardrobeWishlistPriceSourceManual => 'Logged manually';

  @override
  String wardrobeWishlistPriorityChip(String priority) {
    return '$priority priority';
  }

  @override
  String get wardrobeWishlistProductHint => 'e.g. Classic trench coat';

  @override
  String get wardrobeWishlistSizeHint => 'e.g. M or 40';

  @override
  String wardrobeWishlistTargetPriceChip(String price) {
    return 'Target $price';
  }

  @override
  String get wardrobeWishlistUrlInvalid =>
      'Enter a link starting with http:// or https://';

  @override
  String get wardrobeWishlistViewBoughtItem => 'View the item';

  @override
  String wardrobeSharedViewerSharedWith(String label) {
    return 'Shared with $label';
  }

  @override
  String get aboutLinkError => 'Couldn\'t open the link.';

  @override
  String get settingsNoPermission =>
      'You don\'t have permission to do this in this collection.';

  @override
  String get settingsOwnerRequired =>
      'Only the collection\'s owner can do this.';

  @override
  String get settingsSystemRoleLocked =>
      'Built-in roles can\'t be renamed or deleted.';

  @override
  String get settingsSystemRoleNameHint =>
      'Built-in role names can\'t be changed.';

  @override
  String get settingsRolesSystemHint =>
      'Built-in roles keep their names, but you can change what they allow (except Owner). Create a custom role for anything else.';

  @override
  String settingsLogRetryResult(int succeeded, int retried) {
    return '$succeeded of $retried notifications delivered.';
  }

  @override
  String get settingsLogLoadMore => 'Load older entries';

  @override
  String get settingsTrashEmptyAction => 'Empty trash';

  @override
  String get settingsTrashEmptyTitle => 'Empty the trash?';

  @override
  String get settingsTrashEmptyBody =>
      'Every item in the trash is deleted for good. This can\'t be undone.';

  @override
  String settingsTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleted $count items for good.',
      one: 'Deleted 1 item for good.',
      zero: 'The trash was already empty.',
    );
    return '$_temp0';
  }

  @override
  String get settingsBillingHistoryTitle => 'Billing history';

  @override
  String get settingsBillingPayment => 'Payment';

  @override
  String settingsBillingFailed(String date) {
    return '$date · Payment failed';
  }

  @override
  String get payStoreReceiptInUse =>
      'This purchase is already linked to another Hoomi account.';

  @override
  String get payStorePending =>
      'Your purchase is still pending. Your plan updates once the store confirms it.';

  @override
  String get payStoreVerifyLater =>
      'Your purchase went through, but the server couldn\'t confirm it yet. Hoomi tries again the next time you open the app.';

  @override
  String get payStoreReceiptInvalid =>
      'The store couldn\'t confirm this purchase. If you were charged, contact support.';

  @override
  String get settingsOfflineError => 'You\'re offline. Connect and try again.';

  @override
  String memberYou(String name) {
    return '$name (you)';
  }

  @override
  String settingsActionsFor(String name) {
    return 'Actions for $name';
  }

  @override
  String get memberChangeRole => 'Change role';

  @override
  String memberChangeRoleTitle(String name) {
    return 'Role for $name';
  }

  @override
  String get memberRoleUnknown => 'No role';

  @override
  String get roleSystemOwner => 'Owner';

  @override
  String get roleSystemAdmin => 'Admin';

  @override
  String get roleSystemMember => 'Member';

  @override
  String get roleSystemGuest => 'Guest';

  @override
  String get membersNoMatches => 'No members match your search.';

  @override
  String get settingsShareLink => 'Share';

  @override
  String get inviteCreatedTitle => 'Invitation link ready';

  @override
  String get inviteCreatedBody =>
      'Send this link to the people you want to invite. It is shown only once, so copy or share it now.';

  @override
  String get invitesListHint =>
      'A link is shown only when you create it. Lost one? Delete it and create a new invitation.';

  @override
  String get inviteCreateHint =>
      'New members join with the Member role. You can change it later under Members.';

  @override
  String get inviteUsesLabel => 'How many people can use it';

  @override
  String get inviteValidForLabel => 'Valid for';

  @override
  String inviteValidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String inviteUsesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uses left',
      one: '1 use left',
      zero: 'No uses left',
    );
    return '$_temp0';
  }

  @override
  String get shareCreatedTitle => 'Share link ready';

  @override
  String get shareCreateScopeHint =>
      'Anyone with the link can browse every item in this collection, without prices or private details.';

  @override
  String get shareClearExpiry => 'Remove expiry date';

  @override
  String get shareScopeAll => 'Whole collection';

  @override
  String get shareScopeFiltered => 'Selected items';

  @override
  String get permCategoryItems => 'Items';

  @override
  String get permCategoryLocations => 'Locations';

  @override
  String get permCategoryTags => 'Tags';

  @override
  String get permCategoryLabels => 'Labels';

  @override
  String get permCategoryFinancial => 'Prices & finances';

  @override
  String get permCategoryAttachments => 'Attachments';

  @override
  String get permCategoryMaintenance => 'Maintenance';

  @override
  String get permCategoryLending => 'Lending';

  @override
  String get permCategoryShares => 'Share links';

  @override
  String get permCategoryBackups => 'Backups';

  @override
  String get permCategoryUsers => 'Members';

  @override
  String get permCategoryRoles => 'Roles';

  @override
  String get permCategorySettings => 'Collection settings';

  @override
  String get permCategoryApiKeys => 'API keys';

  @override
  String get permCategoryReports => 'Reports';

  @override
  String get permCategoryNotifications => 'Notifications';

  @override
  String get permActionView => 'View';

  @override
  String get permActionCreate => 'Create';

  @override
  String get permActionEdit => 'Edit';

  @override
  String get permActionDelete => 'Delete';

  @override
  String get permActionInvite => 'Invite';

  @override
  String get permActionRemove => 'Remove';

  @override
  String get permActionRestore => 'Restore';

  @override
  String get permActionManage => 'Manage';

  @override
  String rolePermissionsSelected(int selected, int total) {
    return '$selected of $total';
  }

  @override
  String roleDeleteInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count members still have this role. Give them another role first.',
      one: '1 member still has this role. Give them another role first.',
    );
    return '$_temp0';
  }

  @override
  String get apiKeyAccessInventory => 'Inventory access';

  @override
  String get apiKeyAccessNotifications => 'Notifications access';

  @override
  String get apiKeyAccessNone => 'None';

  @override
  String get apiKeyAccessRead => 'Read only';

  @override
  String get apiKeyAccessReadWrite => 'Read & write';

  @override
  String get apiKeyExpiryLabel => 'Expires after';

  @override
  String get apiKeyExpiryNever => 'Never';

  @override
  String get apiKeyExpired => 'Expired';

  @override
  String notifierDeleteTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get notifierDeleteBody =>
      'Notifications will stop going to this destination.';

  @override
  String get trashRetentionHint =>
      'Deleted items stay here for a while, then the server removes them for good.';

  @override
  String trashDeletedOn(String date) {
    return 'Deleted $date';
  }

  @override
  String trashPurgesOn(String date) {
    return 'Removed for good on $date';
  }

  @override
  String trashDeleteForeverTitle(String name) {
    return 'Delete \"$name\" forever?';
  }

  @override
  String get trashDeleteForeverBody =>
      'The item and its photos and documents are removed for good. This cannot be undone.';

  @override
  String get toolsSectionData => 'Import, export & backup';

  @override
  String get toolsRun => 'Run';

  @override
  String toolsActionResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Done. $count items updated.',
      one: 'Done. 1 item updated.',
      zero: 'Done. Nothing needed changing.',
    );
    return '$_temp0';
  }

  @override
  String toolsWipeResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inventory wiped. $count items deleted.',
      one: 'Inventory wiped. 1 item deleted.',
      zero: 'Inventory wiped. There were no items.',
    );
    return '$_temp0';
  }

  @override
  String get toolsUtilityEnsureAssetIdsDescription =>
      'Give every item without an asset ID the next free number.';

  @override
  String get toolsUtilitySetPrimaryPhotosDescription =>
      'Make the first photo the main photo for items that have none.';

  @override
  String get toolsUtilityCreateThumbnailsDescription =>
      'Create missing thumbnails so lists load faster.';

  @override
  String get toolsUtilityZeroDatetimesDescription =>
      'Reset the time on purchase, sale and warranty dates to midnight. Fixes dates that show one day off.';

  @override
  String get toolsWipeDialogBody =>
      'Every item in this collection, with its photos and documents, is deleted for good. This cannot be undone.';

  @override
  String get toolsWipeAlsoTags => 'Also delete all tags';

  @override
  String get toolsWipeAlsoLocations => 'Also delete all locations';

  @override
  String get toolsWipeAlsoMaintenance => 'Also delete all maintenance records';

  @override
  String get collectionReadOnlyHint =>
      'Only members who can manage collection settings can change these.';

  @override
  String get collectionWarrantyDaysHelp =>
      'How many days before a warranty ends you get a reminder. 0 = on the day itself.';

  @override
  String get subscriptionUsageLoadError =>
      'Usage couldn\'t be loaded. Pull down to try again.';

  @override
  String get subscriptionStatusTrial => 'Trial';

  @override
  String get subscriptionStatusExpired => 'Expired';

  @override
  String get subscriptionStatusSuspended => 'Suspended';

  @override
  String get subscriptionPaymentOverdue =>
      'Your last payment didn\'t go through. Update your payment details to keep your plan.';

  @override
  String get subscriptionUsageCollections => 'Collections';

  @override
  String get subscriptionUsageStorageMb => 'Storage (MB)';

  @override
  String get subscriptionUsageAiCalls => 'AI requests this month';

  @override
  String get notificationLogTopicLabel => 'Event';

  @override
  String get notificationLogStatusLabel => 'Status';

  @override
  String get notificationLogUnknownNotifier => 'Deleted notifier';

  @override
  String get notificationLogNotifier => 'Notifier';

  @override
  String itemsImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import complete. $count items imported.',
      one: 'Import complete. 1 item imported.',
      zero: 'Import complete. No rows were imported.',
    );
    return '$_temp0';
  }

  @override
  String get itemsBulkSetArchived => 'Archive or unarchive';

  @override
  String get itemsBulkArchivedSwitch => 'Archived';

  @override
  String get itemsDuplicateResetQuantity => 'Set the copy\'s quantity to 1';

  @override
  String get itemsLendingAlreadyLent =>
      'This item is already lent out. Mark it as returned first.';

  @override
  String get itemsTabNoPermission =>
      'You don\'t have permission to see this in this collection.';

  @override
  String get tagsNameTaken =>
      'A tag with this name already exists. Choose another name.';

  @override
  String get tagsNoLongerExists =>
      'This tag no longer exists. It may have been deleted on another device.';

  @override
  String get templatesStaleReference =>
      'The chosen location or a tag no longer exists. Pick another one and try again.';

  @override
  String get authPasskeySignIn => 'Sign in with a passkey';

  @override
  String get authPasskeyFailed =>
      'That passkey didn\'t work. Try again, or sign in with your password.';

  @override
  String get authPasskeyUnavailable =>
      'Passkeys aren\'t available on this server or device. Sign in with your password.';

  @override
  String get profilePasskeyAdd => 'Add a passkey';

  @override
  String get profilePasskeyAdded => 'Passkey added';

  @override
  String get profilePasskeyNone =>
      'Sign in with your fingerprint, face or screen lock instead of a password.';

  @override
  String get profilePasskeyAddFailed => 'The passkey wasn\'t added. Try again.';

  @override
  String get profilePasskeyAlreadyAdded =>
      'This device already has a passkey for your account.';

  @override
  String get recipeCreateReorderIngredientTooltip =>
      'Drag to reorder ingredient';

  @override
  String get recipeFormReorderIngredientsFailed =>
      'Could not reorder the ingredients. Try again.';

  @override
  String get pantrySuppliesDiscardChangesTitle => 'Discard changes?';

  @override
  String get pantrySuppliesDiscardChangesBody =>
      'Your unsaved changes to this supply will be lost.';

  @override
  String get pantrySuppliesDiscardAction => 'Discard';

  @override
  String get pantrySuppliesKeepEditing => 'Keep editing';

  @override
  String get scannerOtherCollectionTitle => 'In another collection';

  @override
  String get scannerOtherCollectionBody =>
      'This item isn\'t in the collection you\'re viewing. Switch collections to open it.';

  @override
  String get scannerOtherCollectionOpen => 'Switch and open';

  @override
  String get scannerOtherCollectionSwitchFailed =>
      'Couldn\'t switch collections. Try again.';

  @override
  String get scanModeThings => 'Things';

  @override
  String get scanModeFood => 'Food';

  @override
  String get scanLight => 'Light';

  @override
  String get scanHintThings => 'Point the camera at a Hoomi label or barcode';

  @override
  String get scanHintFood => 'Point the camera at the barcode on the package';

  @override
  String get scanHintAuto => 'It scans by itself. No button needed.';

  @override
  String get scanTypeInstead => 'Type the code instead';

  @override
  String get scanTypeTitle => 'Type the code';

  @override
  String get scanTypeBody =>
      'The numbers under the barcode, or the code on a Hoomi label.';

  @override
  String get scanTypePlaceholder => 'e.g. 4006381333931';

  @override
  String get scanBackToCamera => 'Back to camera';

  @override
  String get scanFoundIt => 'Found it';

  @override
  String get scanOpen => 'Open';

  @override
  String get scanProductRecognised => 'Product recognised';

  @override
  String get scanProductUnknownTitle => 'Product not recognised';

  @override
  String get scanAddToPantry => 'Add to pantry';

  @override
  String get scanNewCode => 'New code';

  @override
  String get scanNotInHomeTitle => 'This isn\'t in your home yet';

  @override
  String scanNotInHomeBody(String code) {
    return 'Code $code. Add it now and it will be found next time.';
  }

  @override
  String get scanTryAgain => 'Try again';

  @override
  String get scanAddAsNew => 'Add as new';

  @override
  String scanCodeLabel(String code) {
    return 'Code $code';
  }

  @override
  String get scanDeskTitle => 'Scan or look up a code';

  @override
  String get scanDeskSubtitle =>
      'Cameras work best on your phone. On a computer, type the code.';

  @override
  String get scanPhoneTitle => 'Scan with your phone';

  @override
  String get scanPhoneBody =>
      'Point your phone camera at this code to open the scanner there.';

  @override
  String get scanPhoneQrSemantic => 'QR code that opens the Hoomi scanner';

  @override
  String get scanUseThisCamera => 'Use this computer\'s camera';

  @override
  String get utilitiesContractOverlapError =>
      'These dates overlap another contract on this meter. Change the dates or end the other contract first.';

  @override
  String get floorPlanMarkersRejected =>
      'The server rejected these marker positions, so the change wasn\'t saved.';

  @override
  String get itemTemplatesItemsCreated => 'Items created';

  @override
  String templatesUsageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items created',
      one: '1 item created',
      zero: 'No items created yet',
    );
    return '$_temp0';
  }

  @override
  String get foodBrandLabel => 'Brand';

  @override
  String get foodPackageSizeLabel => 'Package size';

  @override
  String get foodPackageSizeHint => 'e.g. 400 g';

  @override
  String get foodDetailProductFactsSection => 'Product facts';

  @override
  String get foodDetailAllergensLabel => 'Allergens';

  @override
  String get foodDetailNutriScoreLabel => 'Nutri-Score';

  @override
  String foodDetailNutriScoreSemantics(String grade) {
    return 'Nutri-Score $grade';
  }

  @override
  String get foodDetailNutritionPer100g => 'Nutrition per 100 g/ml';

  @override
  String get foodNutrientEnergy => 'Energy';

  @override
  String get foodNutrientFat => 'Fat';

  @override
  String get foodNutrientSaturatedFat => 'of which saturates';

  @override
  String get foodNutrientCarbohydrates => 'Carbohydrates';

  @override
  String get foodNutrientSugars => 'of which sugars';

  @override
  String get foodNutrientFiber => 'Fibre';

  @override
  String get foodNutrientProteins => 'Protein';

  @override
  String get foodNutrientSalt => 'Salt';

  @override
  String foodNutrientKcal(String value) {
    return '$value kcal';
  }

  @override
  String foodNutrientGrams(String value) {
    return '$value g';
  }

  @override
  String get wardrobeImportPhotosTitle => 'Photos from the page';

  @override
  String get wardrobeImportPhotosHint =>
      'Selected photos are added to the item. The first one becomes the cover.';

  @override
  String wardrobeImportPhotoLabel(int index) {
    return 'Photo $index';
  }

  @override
  String wardrobeImportPhotosFailed(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString photos couldn\'t be copied from the shop.',
      one: '1 photo couldn\'t be copied from the shop.',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSitesAction => 'Supported shops';

  @override
  String get wardrobeImportSitesTitle => 'Shop import rules';

  @override
  String get wardrobeImportSitesHint =>
      'Built-in shops work out of the box. If a shop\'s import misses the name, price or photos, add rules for it — your rules win over built-in ones.';

  @override
  String get wardrobeImportSitesBuiltIn => 'Built-in';

  @override
  String get wardrobeImportSitesCustom => 'Your rules';

  @override
  String get wardrobeImportSitesAdd => 'Add shop';

  @override
  String get wardrobeImportSitesEmpty => 'No shop rules yet.';

  @override
  String get wardrobeImportSitesLoadError => 'Couldn\'t load shop rules.';

  @override
  String get wardrobeImportSiteCustomize => 'Customize';

  @override
  String get wardrobeImportSiteEditTitle => 'Shop rules';

  @override
  String get wardrobeImportSiteDomain => 'Shop domain';

  @override
  String get wardrobeImportSiteDomainHint => 'e.g. soliver.de';

  @override
  String get wardrobeImportSiteDomainInvalid => 'Enter a domain like shop.com';

  @override
  String get wardrobeImportSiteLabel => 'Display name (optional)';

  @override
  String get wardrobeImportSiteSelectorsHint =>
      'CSS selectors on the product page, e.g. h1.product-name or meta[property=\"og:image\"]. Leave a field empty to use automatic detection.';

  @override
  String get wardrobeImportSiteRuleName => 'Name selector';

  @override
  String get wardrobeImportSiteRuleBrand => 'Brand selector';

  @override
  String get wardrobeImportSiteRulePrice => 'Price selector';

  @override
  String get wardrobeImportSiteRuleColor => 'Color selector';

  @override
  String get wardrobeImportSiteRuleDescription => 'Description selector';

  @override
  String get wardrobeImportSiteRuleImages => 'Photos selector';

  @override
  String get wardrobeImportSiteRuleImageAttr =>
      'Photo URL attribute (src, data-src, srcset, content)';

  @override
  String get wardrobeImportSiteNeedsRule => 'Fill in at least one selector.';

  @override
  String get wardrobeImportSiteSaveError => 'Couldn\'t save the shop rules.';

  @override
  String wardrobeImportSiteDeleteConfirm(String domain) {
    return 'Delete your rules for $domain?';
  }

  @override
  String get wardrobeImportSiteDeleteError =>
      'Couldn\'t delete the shop rules.';

  @override
  String wardrobeImportSiteAddForUrl(String domain) {
    return 'Add import rules for $domain';
  }

  @override
  String get moduleShortItems => 'Items';

  @override
  String get moduleShortRooms => 'Rooms';

  @override
  String get moduleShortTags => 'Tags';

  @override
  String get moduleShortMaintenance => 'Maintenance';

  @override
  String get moduleShortCalendar => 'Calendar';

  @override
  String get moduleShortPantry => 'Pantry';

  @override
  String get moduleShortShopping => 'Shopping';

  @override
  String get moduleShortRecipes => 'Recipes';

  @override
  String get moduleShortSupplies => 'Supplies';

  @override
  String get moduleShortMoney => 'Money';

  @override
  String get moduleShortSubscriptions => 'Subscriptions';

  @override
  String get moduleShortUtilities => 'Utilities';

  @override
  String get moduleShortReports => 'Reports';

  @override
  String get moduleShortWardrobe => 'Wardrobe';

  @override
  String get moduleShortPrinting => '3D printing';

  @override
  String get moduleShortTemplates => 'Templates';

  @override
  String get moduleDescItems =>
      'Everything you own, with photos and where it is';

  @override
  String get moduleDescRooms => 'Rooms, shelves and boxes in your home';

  @override
  String get moduleDescTags => 'Labels to group things your way';

  @override
  String get moduleDescMaintenance => 'Reminders to clean, service and repair';

  @override
  String get moduleDescCalendar => 'All due dates in one place';

  @override
  String get moduleDescPantry => 'Food you have and when it expires';

  @override
  String get moduleDescShopping => 'Shared lists for the store';

  @override
  String get moduleDescRecipes => 'Your recipes, and what you can cook now';

  @override
  String get moduleDescSupplies => 'Soap, batteries, paper towels and more';

  @override
  String get moduleDescMoney => 'Spending, wallets and monthly budgets';

  @override
  String get moduleDescSubscriptions =>
      'Streaming, insurance and other regular payments';

  @override
  String get moduleDescUtilities =>
      'Meter readings and bills for power, water, gas';

  @override
  String get moduleDescReports => 'Summaries and printable lists';

  @override
  String get moduleDescWardrobe => 'Clothes, outfits and packing lists';

  @override
  String get moduleDescPrinting => 'Filament spools and printers';

  @override
  String get moduleDescTemplates => 'Reusable starting points for new items';

  @override
  String get moduleGroupHome => 'Home';

  @override
  String get moduleGroupFoodShopping => 'Food & shopping';

  @override
  String get moduleGroupMoney => 'Money';

  @override
  String get moduleGroupHobbies => 'Hobbies';

  @override
  String get todayBlockTitle => 'Today list';

  @override
  String get todayBlockDesc => 'Things that need your attention';

  @override
  String get shellOpenMenu => 'Open menu';

  @override
  String get shellSearchAnything => 'Search anything';

  @override
  String get shellAdd => 'Add';

  @override
  String get shellAddSomething => 'Add something';

  @override
  String get shellScanCode => 'Scan a code';

  @override
  String get shellYourApps => 'Your apps';

  @override
  String get shellFavourites => 'Favourites';

  @override
  String get shellAllApps => 'All apps';

  @override
  String get shellAddRemoveApps => 'Add or remove apps';

  @override
  String get shellLookAndFeel => 'Look & feel';

  @override
  String get shellEditMenu => 'Edit menu';

  @override
  String get shellSwitch => 'Switch';

  @override
  String get shellNavOverview => 'Overview';

  @override
  String get shellEditorHint => 'Drag to reorder. Pinned apps show first.';

  @override
  String shellPinApp(String name) {
    return 'Pin $name';
  }

  @override
  String shellUnpinApp(String name) {
    return 'Unpin $name';
  }

  @override
  String shellHideApp(String name) {
    return 'Hide $name';
  }

  @override
  String shellShowApp(String name) {
    return 'Show $name';
  }

  @override
  String get shellReset => 'Reset';

  @override
  String get shellPinBarIdle => 'Choose up to 3 shortcuts for the bottom bar.';

  @override
  String shellPinBarActive(int count) {
    return 'Tap to add or remove. $count of 3 used.';
  }

  @override
  String get shellChoose => 'Choose';

  @override
  String get shellDone => 'Done';

  @override
  String get shellNotTurnedOn => 'Not turned on';

  @override
  String shellTurnedOn(String name) {
    return '$name turned on';
  }

  @override
  String get shellManageApps => 'Manage apps';

  @override
  String get shellBarFull => 'The bar holds 3 shortcuts. Remove one first.';

  @override
  String get shellPinnedToBar => 'On the bottom bar';

  @override
  String get quickAddTitle => 'What do you want to add?';

  @override
  String get quickAddScanInstead => 'Scan a barcode instead';

  @override
  String get quickAddItemTitle => 'Something I own';

  @override
  String get quickAddItemSub => 'A thing with a photo and a place';

  @override
  String get quickAddFoodTitle => 'Food';

  @override
  String get quickAddFoodSub => 'With an expiry date';

  @override
  String get quickAddShoppingTitle => 'To shopping list';

  @override
  String get quickAddShoppingSub => 'Weekly groceries';

  @override
  String get quickAddExpenseTitle => 'An expense';

  @override
  String get quickAddExpenseSub => 'What you paid';

  @override
  String get quickAddLocationTitle => 'A room or shelf';

  @override
  String get quickAddLocationSub => 'Where things live';

  @override
  String get quickAddReminderTitle => 'A reminder';

  @override
  String get quickAddReminderSub => 'Clean, service, repair';

  @override
  String get quickAddMeterTitle => 'Meter reading';

  @override
  String get quickAddMeterSub => 'Power, water or gas';

  @override
  String get quickAddSubscriptionTitle => 'A subscription';

  @override
  String get quickAddSubscriptionSub => 'Something you pay regularly';

  @override
  String get quickAddTagTitle => 'A tag';

  @override
  String get quickAddTagSub => 'Group things across rooms';

  @override
  String get quickAddSupplyTitle => 'A household supply';

  @override
  String get quickAddSupplySub => 'Things you use up and restock';

  @override
  String get quickAddRecipeTitle => 'A recipe';

  @override
  String get quickAddRecipeSub => 'Ingredients and steps';

  @override
  String get quickAddClothingTitle => 'A piece of clothing';

  @override
  String get quickAddClothingSub => 'For your wardrobe';

  @override
  String get quickAddSpoolTitle => 'A filament spool';

  @override
  String get quickAddSpoolSub => 'For 3D printing';

  @override
  String todayAttentionFoodSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods expire soon',
      one: '1 food expires soon',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionFoodExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods have expired',
      one: '1 food has expired',
    );
    return '$_temp0';
  }

  @override
  String get todayAttentionDueToday => 'Due today';

  @override
  String get todayAttentionDueTomorrow => 'Due tomorrow';

  @override
  String todayAttentionDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due in $count days',
      one: 'Due in 1 day',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionOverdueDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Overdue by $count days',
      one: 'Overdue by 1 day',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionRenewsToday(String name) {
    return '$name renews today';
  }

  @override
  String todayAttentionRenewsTomorrow(String name) {
    return '$name renews tomorrow';
  }

  @override
  String todayAttentionRenewsInDays(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name renews in $count days',
      one: '$name renews in 1 day',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionAmountFrom(String amount, String source) {
    return '$amount from $source';
  }

  @override
  String todayAttentionLentTitle(String name) {
    return 'An item is still with $name';
  }

  @override
  String todayAttentionLentDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lent $count days ago',
      one: 'Lent 1 day ago',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionOverBudget(String name) {
    return '$name is over budget';
  }

  @override
  String todayAttentionBudgetUsed(int percent) {
    return '$percent% of the budget used';
  }

  @override
  String get todayAttentionActionSee => 'See';

  @override
  String get todayAttentionActionDone => 'Done';

  @override
  String get todayAttentionActionOk => 'OK';

  @override
  String get todayAttentionActionOpen => 'Open';

  @override
  String get todayAttentionMarkedDone => 'Marked as done';

  @override
  String get todayAttentionGotIt => 'Got it';

  @override
  String get todayAttentionCompleteFailed => 'Couldn\'t mark it as done';

  @override
  String get homeWidgetOpen => 'Open';

  @override
  String get homeWidgetLoadError => 'Couldn\'t load this';

  @override
  String get homeWidgetNothingSoon => 'Nothing soon';

  @override
  String get homeTodayAllDone => 'All done';

  @override
  String get homeTodayNothing => 'Nothing needs you today';

  @override
  String homeTodayThings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things',
      one: '1 thing',
    );
    return '$_temp0';
  }

  @override
  String homeFoodCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods',
      one: '1 food',
    );
    return '$_temp0';
  }

  @override
  String homeFoodCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'need to be used soon',
      one: 'needs to be used soon',
    );
    return '$_temp0';
  }

  @override
  String get homeFoodExpired => 'expired';

  @override
  String get homeFoodToday => 'today';

  @override
  String get homeFoodTomorrow => 'tomorrow';

  @override
  String homeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get homeExpensesSpent => 'spent this month';

  @override
  String homeExpensesSpentOf(String amount) {
    return 'spent of $amount this month';
  }

  @override
  String homeExpensesLeft(String amount) {
    return '$amount left';
  }

  @override
  String homeExpensesOver(String amount) {
    return '$amount over';
  }

  @override
  String get moneyHubSpentThisMonth => 'Spent this month';

  @override
  String moneyHubOverBudget(String amount) {
    return '$amount over budget';
  }

  @override
  String moneyHubBudgetDaysLeft(String amount, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days to go',
      one: '1 day to go',
    );
    return 'Budget $amount · $_temp0';
  }

  @override
  String get moneyHubSetBudget => 'Set a monthly budget';

  @override
  String get moneyHubManage => 'Manage';

  @override
  String get moneyHubBudgets => 'Budgets';

  @override
  String moneyHubSpentOf(String spent, String limit) {
    return '$spent of $limit';
  }

  @override
  String get moneyHubRecent => 'Recent';

  @override
  String get moneyHubSeeAll => 'See all';

  @override
  String get moneyHubNoRecent => 'No transactions yet.';

  @override
  String get moneyHubTools => 'Money tools';

  @override
  String get moneyHubAddExpense => 'Add expense';

  @override
  String get moneyHubLoadError =>
      'Could not load this month\'s spending. Try again.';

  @override
  String get expenseSheetTitle => 'Add an expense';

  @override
  String get expenseSheetHowMuch => 'How much?';

  @override
  String get expenseSheetWhatFor => 'What for?';

  @override
  String get expenseSheetPaidFrom => 'Paid from';

  @override
  String get expenseSheetSave => 'Save expense';

  @override
  String get expenseSheetMoreCategories => 'More…';

  @override
  String expenseSheetSaved(String amount) {
    return '$amount saved';
  }

  @override
  String get expenseSheetAmountRequired => 'Enter an amount above zero';

  @override
  String get expenseSheetNoWallet => 'Add a wallet first to log expenses.';

  @override
  String homeShoppingLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'left to buy',
      one: 'left to buy',
    );
    return '$_temp0';
  }

  @override
  String homeInventoryCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'things in your home',
      one: 'thing in your home',
    );
    return '$_temp0';
  }

  @override
  String get homeSubsMonth => 'a month';

  @override
  String homeSubsPayments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regular payments a month',
      one: '1 regular payment a month',
    );
    return '$_temp0';
  }

  @override
  String homeUtilitiesCaption(String meter) {
    return '$meter this month';
  }

  @override
  String homeRecipesCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'recipes you can cook now',
      one: 'recipe you can cook now',
    );
    return '$_temp0';
  }

  @override
  String homeLowCount(int count) {
    return '$count low';
  }

  @override
  String get homeSuppliesStocked => 'Everything is stocked';

  @override
  String homeWardrobeCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pieces of clothing',
      one: 'piece of clothing',
    );
    return '$_temp0';
  }

  @override
  String homeRoomsCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'rooms',
      one: 'room',
    );
    return '$_temp0';
  }

  @override
  String homePrintingCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'filament spools',
      one: 'filament spool',
    );
    return '$_temp0';
  }

  @override
  String get homeLegacyAnalytics => 'Item analytics';

  @override
  String get homeLegacyUtilitiesMeters => 'Utilities meter summary';

  @override
  String get homeLegacyUtilitiesTrend => 'Utilities consumption trend';

  @override
  String get homeLegacyUtilitiesCost => 'Utilities cost breakdown';

  @override
  String get homeLegacyUtilitiesHealth => 'Utilities data health';

  @override
  String get homeLegacyRecentTransactions => 'Recent transactions';

  @override
  String get homeLegacyLowBalance => 'Low balance alerts';

  @override
  String get homeLegacyBudgetProgress => 'Budget progress';

  @override
  String get homeLegacyFoodWarnings => 'Food safety warnings';

  @override
  String get homeLegacyRecentFood => 'Recently added food';

  @override
  String get homeBlockSheetPrompt => 'How should this look on Home?';

  @override
  String get homeBlockAppIcon => 'App icon';

  @override
  String get homeBlockAppIconDesc => 'Small, just opens';

  @override
  String get homeBlockSmall => 'Small widget';

  @override
  String get homeBlockSmallDesc => 'Shows one number';

  @override
  String get homeBlockWide => 'Wide widget';

  @override
  String get homeBlockWideDesc => 'Shows more detail';

  @override
  String get homeMoveEarlier => 'Move earlier';

  @override
  String get homeMoveLater => 'Move later';

  @override
  String get homeRemoveFromHome => 'Remove from Home';

  @override
  String homeRemovedToast(String name) {
    return '$name removed from Home';
  }

  @override
  String get homeAddTitle => 'Add to Home';

  @override
  String get homeStartFromLayout => 'Start from a layout';

  @override
  String get homePresetIcons => 'Icons';

  @override
  String get homePresetIconsDesc => 'Like a phone';

  @override
  String get homePresetWidgets => 'Widgets';

  @override
  String get homePresetWidgetsDesc => 'Numbers first';

  @override
  String get homePresetMix => 'Mix';

  @override
  String get homePresetMixDesc => 'A bit of both';

  @override
  String get homeNotOnHomeYet => 'Not on Home yet';

  @override
  String get homeEverythingOnHome => 'Everything is already on Home.';

  @override
  String homeAddedToast(String name) {
    return '$name added to Home';
  }

  @override
  String get homeAddIcon => 'Icon';

  @override
  String get homeAddWidget => 'Widget';

  @override
  String get homeMoreWidgets => 'More widgets';

  @override
  String get homeAdd => 'Add';

  @override
  String get homeAllGood => 'All good';

  @override
  String get homeLowBalanceNone => 'No account is below zero';

  @override
  String get homeFoodWarningsNone => 'No food safety warnings';

  @override
  String get homeAnalyticsUnavailable => 'Reports aren\'t available to you';

  @override
  String get homeEditHint =>
      'Drag to move. Tap a tile to make it an icon or a widget.';

  @override
  String get homeTodayTitle => 'Today';

  @override
  String get searchFieldHint => 'Search items, food, rooms…';

  @override
  String get searchChipApps => 'Apps';

  @override
  String get searchChipFood => 'Food';

  @override
  String get searchOpenApp => 'Open app';

  @override
  String get searchIdleTitle => 'Find anything in your home';

  @override
  String get searchIdleBody => 'Type a name, a room or an app.';

  @override
  String searchNothingFound(String query) {
    return 'Nothing found for “$query”';
  }

  @override
  String get searchNothingFoundBody =>
      'Check the spelling or try another word.';

  @override
  String get searchEsc => 'Esc';
}

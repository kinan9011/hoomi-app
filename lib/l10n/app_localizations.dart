import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @actionSearch.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get actionSearch;

  /// Empty state for active shopping list widget
  ///
  /// In en, this message translates to:
  /// **'No active shopping list'**
  String get activeShoppingListEmpty;

  /// Title for active shopping list widget
  ///
  /// In en, this message translates to:
  /// **'Shopping List'**
  String get activeShoppingListTitle;

  /// No description provided for @activityAllLoaded.
  ///
  /// In en, this message translates to:
  /// **'All activity loaded.'**
  String get activityAllLoaded;

  /// No description provided for @activityEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Actions on this item will appear here over time.'**
  String get activityEmptyBody;

  /// No description provided for @activityEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No activity yet'**
  String get activityEmptyTitle;

  /// No description provided for @activityFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get activityFilterAll;

  /// No description provided for @activityFilterConditionChanges.
  ///
  /// In en, this message translates to:
  /// **'Condition Changes'**
  String get activityFilterConditionChanges;

  /// No description provided for @activityFilterFieldChanges.
  ///
  /// In en, this message translates to:
  /// **'Field Changes'**
  String get activityFilterFieldChanges;

  /// No description provided for @activityFilterMoves.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get activityFilterMoves;

  /// No description provided for @activityLoadError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load activity. Check the connection and try again.'**
  String get activityLoadError;

  /// No description provided for @activityLoadingMore.
  ///
  /// In en, this message translates to:
  /// **'Loading more activity...'**
  String get activityLoadingMore;

  /// No description provided for @activityLoadMoreAction.
  ///
  /// In en, this message translates to:
  /// **'Load More Activity'**
  String get activityLoadMoreAction;

  /// No description provided for @activityReloadAction.
  ///
  /// In en, this message translates to:
  /// **'Reload Activity'**
  String get activityReloadAction;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addCategory;

  /// No description provided for @addFoodItemTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add food item'**
  String get addFoodItemTooltip;

  /// Tooltip for the add-attachment button on non-photo category sections of the item detail view.
  ///
  /// In en, this message translates to:
  /// **'Add attachment'**
  String get addItemAttachmentTooltip;

  /// No description provided for @addItemPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add Item Photo'**
  String get addItemPhoto;

  /// Tooltip for the add-photo button on the item detail view.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addItemPhotoTooltip;

  /// No description provided for @addSupplyCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addSupplyCategory;

  /// No description provided for @addSupplyCategoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add supply category'**
  String get addSupplyCategoryTooltip;

  /// No description provided for @addSupplyItemTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add supply item'**
  String get addSupplyItemTooltip;

  /// No description provided for @adminAddTier.
  ///
  /// In en, this message translates to:
  /// **'Add Tier'**
  String get adminAddTier;

  /// No description provided for @adminAiLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load AI config.'**
  String get adminAiLoadError;

  /// No description provided for @adminAiTitle.
  ///
  /// In en, this message translates to:
  /// **'AI / MCP'**
  String get adminAiTitle;

  /// No description provided for @adminApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get adminApply;

  /// No description provided for @adminAppName.
  ///
  /// In en, this message translates to:
  /// **'App name'**
  String get adminAppName;

  /// No description provided for @adminApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get adminApprove;

  /// No description provided for @adminAssign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get adminAssign;

  /// No description provided for @adminAssignRoleTitle.
  ///
  /// In en, this message translates to:
  /// **'Assign role'**
  String get adminAssignRoleTitle;

  /// No description provided for @adminAssignTier.
  ///
  /// In en, this message translates to:
  /// **'Assign tier'**
  String get adminAssignTier;

  /// No description provided for @adminAuthAddProvider.
  ///
  /// In en, this message translates to:
  /// **'Add Provider'**
  String get adminAuthAddProvider;

  /// No description provided for @adminAuthDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This will remove the OIDC provider. Users who signed in via this provider will not be able to log in.'**
  String get adminAuthDeleteBody;

  /// No description provided for @adminAuthDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete provider?'**
  String get adminAuthDeleteTitle;

  /// No description provided for @adminAuthEditProvider.
  ///
  /// In en, this message translates to:
  /// **'Edit Provider'**
  String get adminAuthEditProvider;

  /// No description provided for @adminAuthEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add an OIDC provider to enable SSO login.'**
  String get adminAuthEmptyBody;

  /// No description provided for @adminAuthEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No auth providers'**
  String get adminAuthEmptyHeading;

  /// No description provided for @adminAuthEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get adminAuthEnabled;

  /// No description provided for @adminAuthLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load auth providers.'**
  String get adminAuthLoadError;

  /// No description provided for @adminAuthTitle.
  ///
  /// In en, this message translates to:
  /// **'Auth Providers'**
  String get adminAuthTitle;

  /// No description provided for @adminBackupAddSchedule.
  ///
  /// In en, this message translates to:
  /// **'Add Schedule'**
  String get adminBackupAddSchedule;

  /// No description provided for @adminBackupDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This backup file will be permanently deleted.'**
  String get adminBackupDeleteBody;

  /// No description provided for @adminBackupDeleteScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'This scheduled backup will be removed.'**
  String get adminBackupDeleteScheduleBody;

  /// No description provided for @adminBackupDeleteScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete schedule?'**
  String get adminBackupDeleteScheduleTitle;

  /// No description provided for @adminBackupDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete backup?'**
  String get adminBackupDeleteTitle;

  /// No description provided for @adminBackupDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get adminBackupDownload;

  /// No description provided for @adminBackupEditSchedule.
  ///
  /// In en, this message translates to:
  /// **'Edit Schedule'**
  String get adminBackupEditSchedule;

  /// No description provided for @adminBackupEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Export a backup to create your first snapshot.'**
  String get adminBackupEmptyBody;

  /// No description provided for @adminBackupEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No backups yet'**
  String get adminBackupEmptyHeading;

  /// No description provided for @adminBackupExport.
  ///
  /// In en, this message translates to:
  /// **'Export Backup'**
  String get adminBackupExport;

  /// No description provided for @adminBackupExporting.
  ///
  /// In en, this message translates to:
  /// **'Exporting…'**
  String get adminBackupExporting;

  /// No description provided for @adminBackupFilesTab.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get adminBackupFilesTab;

  /// No description provided for @adminBackupImport.
  ///
  /// In en, this message translates to:
  /// **'Import Backup'**
  String get adminBackupImport;

  /// No description provided for @adminBackupImportBody.
  ///
  /// In en, this message translates to:
  /// **'Select a backup file and choose a restore strategy.'**
  String get adminBackupImportBody;

  /// No description provided for @adminBackupImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Backup'**
  String get adminBackupImportTitle;

  /// No description provided for @adminBackupSchedulesTab.
  ///
  /// In en, this message translates to:
  /// **'Schedules'**
  String get adminBackupSchedulesTab;

  /// No description provided for @adminBackupSelectFile.
  ///
  /// In en, this message translates to:
  /// **'Select file…'**
  String get adminBackupSelectFile;

  /// No description provided for @adminBackupStartImport.
  ///
  /// In en, this message translates to:
  /// **'Start Import'**
  String get adminBackupStartImport;

  /// No description provided for @adminBackupStrategy.
  ///
  /// In en, this message translates to:
  /// **'Restore strategy'**
  String get adminBackupStrategy;

  /// No description provided for @adminBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get adminBackupTitle;

  /// No description provided for @adminBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get adminBlock;

  /// No description provided for @adminBlockUserBody.
  ///
  /// In en, this message translates to:
  /// **'They will lose access until unblocked.'**
  String get adminBlockUserBody;

  /// No description provided for @adminBlockUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Block this user?'**
  String get adminBlockUserTitle;

  /// No description provided for @adminBrandingTitle.
  ///
  /// In en, this message translates to:
  /// **'Branding'**
  String get adminBrandingTitle;

  /// No description provided for @adminBulkAssign.
  ///
  /// In en, this message translates to:
  /// **'Bulk assign'**
  String get adminBulkAssign;

  /// No description provided for @adminCollectionsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Collections created by users will appear here.'**
  String get adminCollectionsEmptyBody;

  /// No description provided for @adminCollectionsEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No collections'**
  String get adminCollectionsEmptyHeading;

  /// No description provided for @adminCollectionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get adminCollectionsTitle;

  /// No description provided for @adminDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get adminDelete;

  /// No description provided for @adminDeleteCollection.
  ///
  /// In en, this message translates to:
  /// **'Delete collection'**
  String get adminDeleteCollection;

  /// No description provided for @adminDeleteCollectionConfirm.
  ///
  /// In en, this message translates to:
  /// **'This collection and all its data will be permanently removed.'**
  String get adminDeleteCollectionConfirm;

  /// No description provided for @adminDeleteLogo.
  ///
  /// In en, this message translates to:
  /// **'Delete logo'**
  String get adminDeleteLogo;

  /// No description provided for @adminDeleteTier.
  ///
  /// In en, this message translates to:
  /// **'Delete tier'**
  String get adminDeleteTier;

  /// No description provided for @adminDeleteTierConfirm.
  ///
  /// In en, this message translates to:
  /// **'This tier will be permanently removed.'**
  String get adminDeleteTierConfirm;

  /// No description provided for @adminDeleteUserBody.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get adminDeleteUserBody;

  /// No description provided for @adminDeleteUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this user?'**
  String get adminDeleteUserTitle;

  /// No description provided for @adminDeny.
  ///
  /// In en, this message translates to:
  /// **'Deny'**
  String get adminDeny;

  /// No description provided for @adminDenyTitle.
  ///
  /// In en, this message translates to:
  /// **'Deny unblock request'**
  String get adminDenyTitle;

  /// No description provided for @adminDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get adminDiscard;

  /// No description provided for @adminDrawerLabel.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminDrawerLabel;

  /// No description provided for @adminEditTier.
  ///
  /// In en, this message translates to:
  /// **'Edit Tier'**
  String get adminEditTier;

  /// No description provided for @adminLandingPageHtmlHelper.
  ///
  /// In en, this message translates to:
  /// **'Enter HTML for the public landing page. Preview on the web frontend.'**
  String get adminLandingPageHtmlHelper;

  /// No description provided for @adminLandingPageHtmlLabel.
  ///
  /// In en, this message translates to:
  /// **'HTML Content'**
  String get adminLandingPageHtmlLabel;

  /// No description provided for @adminLandingPageLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load landing page. Pull to retry.'**
  String get adminLandingPageLoadError;

  /// No description provided for @adminLandingPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Landing Page'**
  String get adminLandingPageTitle;

  /// No description provided for @adminModulesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No configurable modules are available.'**
  String get adminModulesEmptyBody;

  /// No description provided for @adminModulesEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No modules'**
  String get adminModulesEmptyHeading;

  /// No description provided for @adminModulesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load modules.'**
  String get adminModulesLoadError;

  /// No description provided for @adminModulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get adminModulesTitle;

  /// No description provided for @adminPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Panel'**
  String get adminPanelTitle;

  /// No description provided for @adminPrivacyUrl.
  ///
  /// In en, this message translates to:
  /// **'Privacy URL'**
  String get adminPrivacyUrl;

  /// No description provided for @adminSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get adminSave;

  /// No description provided for @adminSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get adminSaveChanges;

  /// No description provided for @adminSubscriptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get adminSubscriptionsTitle;

  /// No description provided for @adminSupportUrl.
  ///
  /// In en, this message translates to:
  /// **'Support URL'**
  String get adminSupportUrl;

  /// No description provided for @adminTierLimits.
  ///
  /// In en, this message translates to:
  /// **'Limits (JSON)'**
  String get adminTierLimits;

  /// No description provided for @adminTierName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get adminTierName;

  /// No description provided for @adminTierPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get adminTierPrice;

  /// No description provided for @adminTiersEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a tier to get started.'**
  String get adminTiersEmptyBody;

  /// No description provided for @adminTiersEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No subscription tiers'**
  String get adminTiersEmptyHeading;

  /// No description provided for @adminTiersTab.
  ///
  /// In en, this message translates to:
  /// **'Tiers'**
  String get adminTiersTab;

  /// No description provided for @adminTierStripeLink.
  ///
  /// In en, this message translates to:
  /// **'Stripe Link'**
  String get adminTierStripeLink;

  /// No description provided for @adminUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get adminUnblock;

  /// No description provided for @adminUnblockEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'All unblock requests have been handled.'**
  String get adminUnblockEmptyBody;

  /// No description provided for @adminUnblockEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No pending requests'**
  String get adminUnblockEmptyHeading;

  /// No description provided for @adminUnblockLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load requests. Pull to retry.'**
  String get adminUnblockLoadError;

  /// No description provided for @adminUnblockTitle.
  ///
  /// In en, this message translates to:
  /// **'Unblock Requests'**
  String get adminUnblockTitle;

  /// No description provided for @adminUnsavedBody.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Leave without saving?'**
  String get adminUnsavedBody;

  /// No description provided for @adminUnsavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get adminUnsavedTitle;

  /// No description provided for @adminUploadLogo.
  ///
  /// In en, this message translates to:
  /// **'Upload logo'**
  String get adminUploadLogo;

  /// No description provided for @adminUsersEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get adminUsersEmptyBody;

  /// No description provided for @adminUsersEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get adminUsersEmptyHeading;

  /// No description provided for @adminUsersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load users. Pull to retry.'**
  String get adminUsersLoadError;

  /// No description provided for @adminUsersSearch.
  ///
  /// In en, this message translates to:
  /// **'Search users...'**
  String get adminUsersSearch;

  /// No description provided for @adminUsersTab.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminUsersTab;

  /// No description provided for @adminUsersTabEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions have been assigned.'**
  String get adminUsersTabEmptyBody;

  /// No description provided for @adminUsersTabEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No user subscriptions'**
  String get adminUsersTabEmptyHeading;

  /// No description provided for @adminUsersTitle.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminUsersTitle;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @allFood.
  ///
  /// In en, this message translates to:
  /// **'All food'**
  String get allFood;

  /// No description provided for @allModules.
  ///
  /// In en, this message translates to:
  /// **'All Modules'**
  String get allModules;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @alreadyHaveAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccountPrompt;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @analyticsCategoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get analyticsCategoryEmpty;

  /// No description provided for @analyticsCategoryValueTitle.
  ///
  /// In en, this message translates to:
  /// **'Value by Category'**
  String get analyticsCategoryValueTitle;

  /// No description provided for @analyticsLentItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Lent Items'**
  String get analyticsLentItemsTitle;

  /// No description provided for @analyticsLocationEmpty.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get analyticsLocationEmpty;

  /// No description provided for @analyticsLocationValueTitle.
  ///
  /// In en, this message translates to:
  /// **'Value by Location'**
  String get analyticsLocationValueTitle;

  /// No description provided for @analyticsMaintenanceCostsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No maintenance costs recorded'**
  String get analyticsMaintenanceCostsEmpty;

  /// No description provided for @analyticsMaintenanceCostsTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Costs'**
  String get analyticsMaintenanceCostsTitle;

  /// No description provided for @analyticsPeriod1M.
  ///
  /// In en, this message translates to:
  /// **'1M'**
  String get analyticsPeriod1M;

  /// No description provided for @analyticsPeriod1Y.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get analyticsPeriod1Y;

  /// No description provided for @analyticsPeriod3M.
  ///
  /// In en, this message translates to:
  /// **'3M'**
  String get analyticsPeriod3M;

  /// No description provided for @analyticsPeriod6M.
  ///
  /// In en, this message translates to:
  /// **'6M'**
  String get analyticsPeriod6M;

  /// No description provided for @analyticsPeriodAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get analyticsPeriodAll;

  /// No description provided for @analyticsPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Charts and inventory insights will appear here after the analytics work is ready.'**
  String get analyticsPlaceholderBody;

  /// No description provided for @analyticsPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics Coming Next'**
  String get analyticsPlaceholderTitle;

  /// No description provided for @analyticsRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing analytics'**
  String get analyticsRefreshing;

  /// No description provided for @analyticsSectionError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this section'**
  String get analyticsSectionError;

  /// No description provided for @analyticsSectionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get analyticsSectionRetry;

  /// No description provided for @analyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analyticsTitle;

  /// No description provided for @analyticsTopItemsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get analyticsTopItemsEmpty;

  /// No description provided for @analyticsTopItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Most Expensive Items'**
  String get analyticsTopItemsTitle;

  /// No description provided for @analyticsTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get analyticsTotalLabel;

  /// No description provided for @analyticsTotalValueOverTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Total Value Over Time'**
  String get analyticsTotalValueOverTimeTitle;

  /// No description provided for @analyticsValueOverTimeEmpty.
  ///
  /// In en, this message translates to:
  /// **'No data for this period'**
  String get analyticsValueOverTimeEmpty;

  /// No description provided for @analyticsViewAllLent.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get analyticsViewAllLent;

  /// No description provided for @analyticsWarrantyExpiringEmpty.
  ///
  /// In en, this message translates to:
  /// **'No warranties expiring soon'**
  String get analyticsWarrantyExpiringEmpty;

  /// No description provided for @analyticsWarrantyExpiringSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Expiring within 30 days'**
  String get analyticsWarrantyExpiringSubtitle;

  /// No description provided for @analyticsWarrantyExpiringTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Warranties'**
  String get analyticsWarrantyExpiringTitle;

  /// No description provided for @apiKeyCopiedHint.
  ///
  /// In en, this message translates to:
  /// **'Keep this key secret — treat it like a password.'**
  String get apiKeyCopiedHint;

  /// No description provided for @apiKeyCopyAndClose.
  ///
  /// In en, this message translates to:
  /// **'Copy and Close'**
  String get apiKeyCopyAndClose;

  /// No description provided for @apiKeyCreate.
  ///
  /// In en, this message translates to:
  /// **'Create API Key'**
  String get apiKeyCreate;

  /// No description provided for @apiKeyCreatedBody.
  ///
  /// In en, this message translates to:
  /// **'Copy this key now — it will not be shown again.'**
  String get apiKeyCreatedBody;

  /// No description provided for @apiKeyCreatedTitle.
  ///
  /// In en, this message translates to:
  /// **'API Key Created'**
  String get apiKeyCreatedTitle;

  /// No description provided for @apiKeyCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not create API key. Try again.'**
  String get apiKeyCreateError;

  /// No description provided for @apiKeyCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New API Key'**
  String get apiKeyCreateTitle;

  /// No description provided for @apiKeyDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This key will stop working immediately. This cannot be undone.'**
  String get apiKeyDeleteBody;

  /// No description provided for @apiKeyDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get apiKeyDeleteConfirm;

  /// No description provided for @apiKeyDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete this key. Try again.'**
  String get apiKeyDeleteError;

  /// No description provided for @apiKeyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete API Key?'**
  String get apiKeyDeleteTitle;

  /// No description provided for @apiKeyEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Create an API key to integrate with external services.'**
  String get apiKeyEmptyBody;

  /// No description provided for @apiKeyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No API keys yet'**
  String get apiKeyEmptyTitle;

  /// No description provided for @apiKeyLastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last used {date}'**
  String apiKeyLastUsed(String date);

  /// No description provided for @apiKeyLastUsedNever.
  ///
  /// In en, this message translates to:
  /// **'Never used'**
  String get apiKeyLastUsedNever;

  /// No description provided for @apiKeyLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load API keys. Try again.'**
  String get apiKeyLoadError;

  /// No description provided for @apiKeyNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. My App Integration'**
  String get apiKeyNameHint;

  /// No description provided for @apiKeyNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Key Name'**
  String get apiKeyNameLabel;

  /// No description provided for @apiKeyNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Key name is required'**
  String get apiKeyNameRequired;

  /// No description provided for @apiKeyScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'API Keys'**
  String get apiKeyScreenTitle;

  /// No description provided for @apiKeySettingsTile.
  ///
  /// In en, this message translates to:
  /// **'API Keys'**
  String get apiKeySettingsTile;

  /// No description provided for @apiKeySettingsTileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage API keys for external integrations'**
  String get apiKeySettingsTileSubtitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @appearanceAccentPalette.
  ///
  /// In en, this message translates to:
  /// **'Accent Color'**
  String get appearanceAccentPalette;

  /// No description provided for @appearanceCardElevated.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get appearanceCardElevated;

  /// No description provided for @appearanceCardFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get appearanceCardFlat;

  /// No description provided for @appearanceCardOutlined.
  ///
  /// In en, this message translates to:
  /// **'Outlined'**
  String get appearanceCardOutlined;

  /// No description provided for @appearanceCardStyle.
  ///
  /// In en, this message translates to:
  /// **'Card Style'**
  String get appearanceCardStyle;

  /// No description provided for @appearanceBottomBarStyle.
  ///
  /// In en, this message translates to:
  /// **'Bottom Bar Style'**
  String get appearanceBottomBarStyle;

  /// No description provided for @appearanceBottomBarNotched.
  ///
  /// In en, this message translates to:
  /// **'Notched'**
  String get appearanceBottomBarNotched;

  /// No description provided for @appearanceBottomBarFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get appearanceBottomBarFlat;

  /// No description provided for @appearanceBottomBarLiquidGlass.
  ///
  /// In en, this message translates to:
  /// **'Liquid Glass'**
  String get appearanceBottomBarLiquidGlass;

  /// No description provided for @appearanceCustomAccentDefault.
  ///
  /// In en, this message translates to:
  /// **'Default palette'**
  String get appearanceCustomAccentDefault;

  /// No description provided for @appearanceCustomAccentReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get appearanceCustomAccentReset;

  /// No description provided for @appearanceCustomAccentTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom accent color'**
  String get appearanceCustomAccentTitle;

  /// No description provided for @appearanceDensity.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get appearanceDensity;

  /// No description provided for @appearanceDensityComfortable.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get appearanceDensityComfortable;

  /// No description provided for @appearanceDensityCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get appearanceDensityCompact;

  /// No description provided for @appearanceDensityCozy.
  ///
  /// In en, this message translates to:
  /// **'Cozy'**
  String get appearanceDensityCozy;

  /// No description provided for @appearancePaletteForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get appearancePaletteForest;

  /// No description provided for @appearancePaletteGraphite.
  ///
  /// In en, this message translates to:
  /// **'Graphite'**
  String get appearancePaletteGraphite;

  /// No description provided for @appearancePaletteIndigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get appearancePaletteIndigo;

  /// No description provided for @appearancePaletteTan.
  ///
  /// In en, this message translates to:
  /// **'Tan'**
  String get appearancePaletteTan;

  /// No description provided for @appearancePaletteTerracotta.
  ///
  /// In en, this message translates to:
  /// **'Terracotta'**
  String get appearancePaletteTerracotta;

  /// Generic apply button label
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Hoomi'**
  String get appTitle;

  /// No description provided for @appVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get appVersionLabel;

  /// No description provided for @attachmentCategoryAttachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get attachmentCategoryAttachment;

  /// No description provided for @attachmentCategoryManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get attachmentCategoryManual;

  /// No description provided for @attachmentCategoryPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get attachmentCategoryPhoto;

  /// No description provided for @attachmentCategoryReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get attachmentCategoryReceipt;

  /// No description provided for @attachmentCategorySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose category'**
  String get attachmentCategorySheetTitle;

  /// No description provided for @attachmentCategoryWarranty.
  ///
  /// In en, this message translates to:
  /// **'Warranty'**
  String get attachmentCategoryWarranty;

  /// No description provided for @attachmentDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete attachment. Try again.'**
  String get attachmentDeleteError;

  /// No description provided for @attachmentDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete attachment'**
  String get attachmentDeleteTooltip;

  /// No description provided for @attachmentPendingBadge.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get attachmentPendingBadge;

  /// No description provided for @attachmentRemovedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Attachment removed.'**
  String get attachmentRemovedSnackbar;

  /// No description provided for @attachmentRemovedUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get attachmentRemovedUndo;

  /// No description provided for @attachmentRenameError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t rename attachment. Try again.'**
  String get attachmentRenameError;

  /// No description provided for @attachmentRenameHint.
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get attachmentRenameHint;

  /// No description provided for @attachmentReorderTooltip.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get attachmentReorderTooltip;

  /// No description provided for @attachmentSectionManuals.
  ///
  /// In en, this message translates to:
  /// **'Manuals'**
  String get attachmentSectionManuals;

  /// No description provided for @attachmentSectionOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get attachmentSectionOther;

  /// No description provided for @attachmentSectionPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get attachmentSectionPhotos;

  /// No description provided for @attachmentSectionReceipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get attachmentSectionReceipts;

  /// No description provided for @attachmentSectionWarranty.
  ///
  /// In en, this message translates to:
  /// **'Warranty'**
  String get attachmentSectionWarranty;

  /// No description provided for @attachmentsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add Attachment from the item form or detail media actions.'**
  String get attachmentsEmptyBody;

  /// No description provided for @attachmentsEmptySection.
  ///
  /// In en, this message translates to:
  /// **'No attachments yet. Tap \"Add attachment\" to upload photos, receipts, or documents.'**
  String get attachmentsEmptySection;

  /// No description provided for @attachmentSourceCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get attachmentSourceCamera;

  /// No description provided for @attachmentSourceFile.
  ///
  /// In en, this message translates to:
  /// **'Pick a file'**
  String get attachmentSourceFile;

  /// No description provided for @attachmentSourceGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get attachmentSourceGallery;

  /// No description provided for @attachmentSourceSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add {categoryName}'**
  String attachmentSourceSheetTitle(String categoryName);

  /// No description provided for @attachmentsSection.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get attachmentsSection;

  /// No description provided for @attachmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get attachmentsTitle;

  /// No description provided for @attachmentUploadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t upload {filename}. Tap to retry.'**
  String attachmentUploadError(String filename);

  /// No description provided for @attachmentUploadFailedHint.
  ///
  /// In en, this message translates to:
  /// **'Upload failed — tap to retry'**
  String get attachmentUploadFailedHint;

  /// No description provided for @auditLog.
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get auditLog;

  /// No description provided for @authenticatedBody.
  ///
  /// In en, this message translates to:
  /// **'Your Hoomi account is connected. Inventory screens will arrive in the next phase.'**
  String get authenticatedBody;

  /// No description provided for @authenticatedHeading.
  ///
  /// In en, this message translates to:
  /// **'You\'re signed in'**
  String get authenticatedHeading;

  /// No description provided for @backupsModule.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get backupsModule;

  /// No description provided for @blockedBody.
  ///
  /// In en, this message translates to:
  /// **'Your account has been blocked. Submit a request to the administrator to restore access.'**
  String get blockedBody;

  /// No description provided for @blockedDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Your request was denied: {reason}\n\nYou may submit a new request below.'**
  String blockedDeniedBody(String reason);

  /// No description provided for @blockedDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Request denied'**
  String get blockedDeniedTitle;

  /// No description provided for @blockedError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not submit your request. Check your connection and try again.'**
  String get blockedError;

  /// No description provided for @blockedHeading.
  ///
  /// In en, this message translates to:
  /// **'Account Blocked'**
  String get blockedHeading;

  /// No description provided for @blockedPendingBody.
  ///
  /// In en, this message translates to:
  /// **'Your unblock request is under review. We\'ll notify you once a decision has been made.'**
  String get blockedPendingBody;

  /// No description provided for @blockedPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Request submitted'**
  String get blockedPendingTitle;

  /// No description provided for @blockedReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason for unblock request'**
  String get blockedReasonLabel;

  /// No description provided for @blockedReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a reason before submitting.'**
  String get blockedReasonRequired;

  /// No description provided for @blockedSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit Request'**
  String get blockedSubmit;

  /// No description provided for @blockedSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get blockedSubmitting;

  /// No description provided for @blockedSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Your unblock request has been sent. The administrator will review it.'**
  String get blockedSuccessBody;

  /// No description provided for @blockedSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Request submitted'**
  String get blockedSuccessTitle;

  /// Staleness pill shown on dashboard/reports when offline with cached data (Phase 162 / OFFREAD-06)
  ///
  /// In en, this message translates to:
  /// **'Showing cached data — as of {timestamp}'**
  String cachedDataAsOf(String timestamp);

  /// No description provided for @calendarEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No maintenance events are scheduled for this month'**
  String get calendarEmptyBody;

  /// No description provided for @calendarEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled'**
  String get calendarEmptyTitle;

  /// No description provided for @calendarEventCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get calendarEventCompleted;

  /// No description provided for @calendarEventScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get calendarEventScheduled;

  /// No description provided for @calendarEventsForDay.
  ///
  /// In en, this message translates to:
  /// **'Events for {date}'**
  String calendarEventsForDay(String date);

  /// No description provided for @calendarLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load calendar events'**
  String get calendarLoadError;

  /// No description provided for @calendarLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading events'**
  String get calendarLoading;

  /// No description provided for @calendarModule.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarModule;

  /// No description provided for @calendarNoDayEvents.
  ///
  /// In en, this message translates to:
  /// **'No maintenance on {date}'**
  String calendarNoDayEvents(String date);

  /// No description provided for @calendarRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get calendarRetry;

  /// No description provided for @calendarSwitchToMonthView.
  ///
  /// In en, this message translates to:
  /// **'Switch to month view'**
  String get calendarSwitchToMonthView;

  /// No description provided for @calendarSwitchToWeekView.
  ///
  /// In en, this message translates to:
  /// **'Switch to week view'**
  String get calendarSwitchToWeekView;

  /// No description provided for @cameraPermissionBody.
  ///
  /// In en, this message translates to:
  /// **'Hoomi needs camera access to scan codes. Grant permission in Settings.'**
  String get cameraPermissionBody;

  /// No description provided for @cameraPermissionCta.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get cameraPermissionCta;

  /// No description provided for @cameraPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera Access Required'**
  String get cameraPermissionTitle;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @changeItemPhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Item Photo'**
  String get changeItemPhoto;

  /// No description provided for @changePasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordAction;

  /// No description provided for @changePasswordError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not change your password. Check your current password and try again.'**
  String get changePasswordError;

  /// No description provided for @changePasswordTileLabel.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordTileLabel;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordTitle;

  /// No description provided for @checkServerConnection.
  ///
  /// In en, this message translates to:
  /// **'Check Server Connection'**
  String get checkServerConnection;

  /// No description provided for @choresModule.
  ///
  /// In en, this message translates to:
  /// **'Chores'**
  String get choresModule;

  /// No description provided for @closeAttachments.
  ///
  /// In en, this message translates to:
  /// **'Close Attachments'**
  String get closeAttachments;

  /// No description provided for @closeScannerSemantic.
  ///
  /// In en, this message translates to:
  /// **'Close scanner'**
  String get closeScannerSemantic;

  /// No description provided for @collectionCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get collectionCurrencyLabel;

  /// Validation message when no collection currency is selected.
  ///
  /// In en, this message translates to:
  /// **'Select a currency.'**
  String get collectionCurrencyRequired;

  /// Recoverable error shown when collection settings fail to load.
  ///
  /// In en, this message translates to:
  /// **'Collection settings could not be loaded. Pull down to retry.'**
  String get collectionLoadError;

  /// No description provided for @collectionNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Collection Name'**
  String get collectionNameLabel;

  /// Validation message when the collection name is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a collection name.'**
  String get collectionNameRequired;

  /// No description provided for @collectionSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Collection'**
  String get collectionSaveButton;

  /// No description provided for @collectionSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Collection settings saved.'**
  String get collectionSaveSuccess;

  /// No description provided for @collectionSettingsTile.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collectionSettingsTile;

  /// No description provided for @collectionSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Collection Settings'**
  String get collectionSettingsTitle;

  /// Validation message for the warranty alert day range.
  ///
  /// In en, this message translates to:
  /// **'Enter a value from 1 to 365.'**
  String get collectionWarrantyDaysRange;

  /// No description provided for @collectionsModule.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get collectionsModule;

  /// No description provided for @currencyAed.
  ///
  /// In en, this message translates to:
  /// **'AED — UAE dirham'**
  String get currencyAed;

  /// No description provided for @currencyCny.
  ///
  /// In en, this message translates to:
  /// **'CNY — Chinese yuan'**
  String get currencyCny;

  /// No description provided for @currencyEgp.
  ///
  /// In en, this message translates to:
  /// **'EGP — Egyptian pound'**
  String get currencyEgp;

  /// No description provided for @currencyEur.
  ///
  /// In en, this message translates to:
  /// **'EUR — Euro'**
  String get currencyEur;

  /// No description provided for @currencyGbp.
  ///
  /// In en, this message translates to:
  /// **'GBP — British pound'**
  String get currencyGbp;

  /// No description provided for @currencyInr.
  ///
  /// In en, this message translates to:
  /// **'INR — Indian rupee'**
  String get currencyInr;

  /// No description provided for @currencyJpy.
  ///
  /// In en, this message translates to:
  /// **'JPY — Japanese yen'**
  String get currencyJpy;

  /// No description provided for @currencySar.
  ///
  /// In en, this message translates to:
  /// **'SAR — Saudi riyal'**
  String get currencySar;

  /// No description provided for @currencyTry.
  ///
  /// In en, this message translates to:
  /// **'TRY — Turkish lira'**
  String get currencyTry;

  /// No description provided for @currencyUsd.
  ///
  /// In en, this message translates to:
  /// **'USD — US dollar'**
  String get currencyUsd;

  /// No description provided for @columns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get columns;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// Generic cancel CTA — used by the import progress card
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// Snackbar after copy
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get commonCopied;

  /// Copy-to-clipboard action
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get commonCopy;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// No description provided for @commonMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get commonMore;

  /// No description provided for @commonOptional.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get commonOptional;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @conditionFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get conditionFair;

  /// No description provided for @conditionGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get conditionGood;

  /// No description provided for @conditionHistoryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Condition changes for this item will appear here when recorded.'**
  String get conditionHistoryEmptyBody;

  /// No description provided for @conditionHistoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No condition history yet'**
  String get conditionHistoryEmptyTitle;

  /// No description provided for @conditionHistoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load condition history. Check the connection and try again.'**
  String get conditionHistoryLoadError;

  /// No description provided for @conditionHistoryReloadAction.
  ///
  /// In en, this message translates to:
  /// **'Reload Condition History'**
  String get conditionHistoryReloadAction;

  /// No description provided for @conditionNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get conditionNew;

  /// No description provided for @conditionPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get conditionPoor;

  /// No description provided for @confirmNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordLabel;

  /// User-facing label for ConflictKind.additiveMerge.
  ///
  /// In en, this message translates to:
  /// **'Additive merge'**
  String get conflictKindAdditiveMerge;

  /// User-facing label for ConflictKind.localDeletedServerEdited.
  ///
  /// In en, this message translates to:
  /// **'Local deleted, server edited'**
  String get conflictKindLocalDeletedServerEdited;

  /// User-facing label for ConflictKind.lwwLocalNewer.
  ///
  /// In en, this message translates to:
  /// **'Local was newer'**
  String get conflictKindLwwLocalNewer;

  /// User-facing label for ConflictKind.lwwServerNewer.
  ///
  /// In en, this message translates to:
  /// **'Server was newer'**
  String get conflictKindLwwServerNewer;

  /// User-facing label for ConflictKind.serverDeletedLocalEdited.
  ///
  /// In en, this message translates to:
  /// **'Server deleted, local edited'**
  String get conflictKindServerDeletedLocalEdited;

  /// Compact badge shown on an item detail screen when the item has an unreviewed conflict trace (CONFLICT-04).
  ///
  /// In en, this message translates to:
  /// **'Conflict resolved'**
  String get conflictResolvedBadge;

  /// No description provided for @conflictReviewLocalLabel.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get conflictReviewLocalLabel;

  /// Per-row CTA on each conflict review row.
  ///
  /// In en, this message translates to:
  /// **'Mark reviewed'**
  String get conflictReviewMarkReviewed;

  /// No description provided for @conflictReviewOutboxKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'Outbox key'**
  String get conflictReviewOutboxKeyLabel;

  /// No description provided for @conflictReviewResolvedLabel.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get conflictReviewResolvedLabel;

  /// No description provided for @conflictReviewServerLabel.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get conflictReviewServerLabel;

  /// Empty-state body copy for the conflict review sheet.
  ///
  /// In en, this message translates to:
  /// **'Sync is up to date. You\'re all caught up.'**
  String get conflictReviewSheetEmptyBody;

  /// Empty-state heading when the conflict review sheet has nothing to show.
  ///
  /// In en, this message translates to:
  /// **'No unreviewed conflicts'**
  String get conflictReviewSheetEmptyTitle;

  /// Error state copy for the conflict review sheet.
  ///
  /// In en, this message translates to:
  /// **'Could not load conflicts. Reopen to retry.'**
  String get conflictReviewSheetError;

  /// Title of the conflict review bottom sheet.
  ///
  /// In en, this message translates to:
  /// **'Conflict review'**
  String get conflictReviewSheetTitle;

  /// No description provided for @conflictReviewShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get conflictReviewShowMore;

  /// No description provided for @conflictReviewSnapshotDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Conflict trace'**
  String get conflictReviewSnapshotDialogTitle;

  /// No description provided for @conflictReviewWinnerLabel.
  ///
  /// In en, this message translates to:
  /// **'Winner'**
  String get conflictReviewWinnerLabel;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @connectionChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking server connection...'**
  String get connectionChecking;

  /// No description provided for @copyItemLinkTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy item link'**
  String get copyItemLinkTooltip;

  /// Error when calendar events fail to load
  ///
  /// In en, this message translates to:
  /// **'Could not load calendar events. Pull to refresh.'**
  String get couldNotLoadCalendarEvents;

  /// Error when a single location fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load location. Pull to refresh.'**
  String get couldNotLoadLocation;

  /// Error when the tags list fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load tags. Pull to refresh.'**
  String get couldNotLoadTags;

  /// Error when a single template fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load template. Pull to refresh.'**
  String get couldNotLoadTemplate;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @createAccountCta.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountCta;

  /// No description provided for @createdAt.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get createdAt;

  /// No description provided for @createSubItemMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Create Sub-Item'**
  String get createSubItemMenuLabel;

  /// No description provided for @currenciesBootstrapErrorBody.
  ///
  /// In en, this message translates to:
  /// **'We need to load the currency list before you continue. Check your connection and try again.'**
  String get currenciesBootstrapErrorBody;

  /// No description provided for @currenciesBootstrapErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load currencies'**
  String get currenciesBootstrapErrorTitle;

  /// No description provided for @currenciesBootstrapLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading currencies...'**
  String get currenciesBootstrapLoading;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPasswordLabel;

  /// No description provided for @customFieldsSection.
  ///
  /// In en, this message translates to:
  /// **'Custom Fields'**
  String get customFieldsSection;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// Section header for 3D printing on the dashboard
  ///
  /// In en, this message translates to:
  /// **'3D Printing'**
  String get dashboard3dPrinting;

  /// No description provided for @dashboardComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get dashboardComingSoon;

  /// No description provided for @dashboardError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load your dashboard. Check the connection and try again.'**
  String get dashboardError;

  /// No description provided for @dashboardGreetingWithoutUser.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get dashboardGreetingWithoutUser;

  /// No description provided for @dashboardGreetingWithUser.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {firstName}'**
  String dashboardGreetingWithUser(String firstName);

  /// No description provided for @dashboardHomeInventory.
  ///
  /// In en, this message translates to:
  /// **'Home inventory'**
  String get dashboardHomeInventory;

  /// No description provided for @dashboardHomePulse.
  ///
  /// In en, this message translates to:
  /// **'Home Pulse'**
  String get dashboardHomePulse;

  /// No description provided for @dashboardInsuredValue.
  ///
  /// In en, this message translates to:
  /// **'insured value'**
  String get dashboardInsuredValue;

  /// No description provided for @dashboardInventorySnapshot.
  ///
  /// In en, this message translates to:
  /// **'Inventory Snapshot'**
  String get dashboardInventorySnapshot;

  /// No description provided for @dashboardLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your dashboard...'**
  String get dashboardLoading;

  /// No description provided for @dashboardLocations.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get dashboardLocations;

  /// Semantics label for the maintenance alert list row
  ///
  /// In en, this message translates to:
  /// **'Maintenance alert for {itemName}. Status: {status}.'**
  String dashboardMaintenanceAlertSemantics(String itemName, String status);

  /// Label for the maintenance costs stat tile on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Maintenance Costs'**
  String get dashboardMaintenanceCostsLabel;

  /// No description provided for @dashboardMaintenanceDue.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Due'**
  String get dashboardMaintenanceDue;

  /// No description provided for @dashboardMaintenanceEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Items with upcoming maintenance will appear here when they need attention.'**
  String get dashboardMaintenanceEmptyBody;

  /// No description provided for @dashboardMaintenanceEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No maintenance due'**
  String get dashboardMaintenanceEmptyTitle;

  /// No description provided for @dashboardMaintenanceError.
  ///
  /// In en, this message translates to:
  /// **'Maintenance alerts could not load. Try refreshing this section.'**
  String get dashboardMaintenanceError;

  /// No description provided for @dashboardMaintenanceRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload Maintenance Alerts'**
  String get dashboardMaintenanceRetry;

  /// Status text for overdue maintenance alerts
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get dashboardMaintenanceStatusOverdue;

  /// Status text for upcoming maintenance alerts
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get dashboardMaintenanceStatusUpcoming;

  /// Section header for the maintenance alerts widget on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Maintenance Alerts'**
  String get dashboardMaintenanceTitle;

  /// No description provided for @dashboardMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get dashboardMoreActions;

  /// Empty state for the active shopping list widget on the dashboard
  ///
  /// In en, this message translates to:
  /// **'No active shopping list'**
  String get dashboardNoActiveShoppingList;

  /// Title for the dashboard pantry expiry widget section
  ///
  /// In en, this message translates to:
  /// **'Pantry Expiry'**
  String get dashboardPantryExpiryTitle;

  /// Section header for pantry snapshot on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Pantry Snapshot'**
  String get dashboardPantrySnapshot;

  /// No description provided for @dashboardPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Your home inventory overview will appear here after the dashboard phase.'**
  String get dashboardPlaceholderBody;

  /// No description provided for @dashboardPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard Coming Next'**
  String get dashboardPlaceholderTitle;

  /// No description provided for @dashboardRecentEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'New inventory items will appear here after they are added.'**
  String get dashboardRecentEmptyBody;

  /// No description provided for @dashboardRecentEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No recent inventory yet'**
  String get dashboardRecentEmptyTitle;

  /// No description provided for @dashboardRecentError.
  ///
  /// In en, this message translates to:
  /// **'Recent items could not load. Try refreshing this section.'**
  String get dashboardRecentError;

  /// No description provided for @dashboardRecentItems.
  ///
  /// In en, this message translates to:
  /// **'Recent Items'**
  String get dashboardRecentItems;

  /// No description provided for @dashboardRecentRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload Recent Items'**
  String get dashboardRecentRetry;

  /// No description provided for @dashboardRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh Dashboard'**
  String get dashboardRefresh;

  /// No description provided for @dashboardRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing dashboard data'**
  String get dashboardRefreshing;

  /// See all link label for dashboard sections
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get dashboardSeeAll;

  /// No description provided for @dashboardRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload Dashboard'**
  String get dashboardRetry;

  /// Item count summary under the active shopping list widget
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String dashboardShoppingListItemsCount(int count);

  /// No description provided for @dashboardStatsError.
  ///
  /// In en, this message translates to:
  /// **'Inventory stats could not load. Try refreshing the dashboard.'**
  String get dashboardStatsError;

  /// No description provided for @dashboardStatsRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload Dashboard Stats'**
  String get dashboardStatsRetry;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// Label for top value assets stats card on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Top Value Assets'**
  String get dashboardTopValueAssets;

  /// No description provided for @dashboardTotalItems.
  ///
  /// In en, this message translates to:
  /// **'Total Items'**
  String get dashboardTotalItems;

  /// No description provided for @dashboardTotalValue.
  ///
  /// In en, this message translates to:
  /// **'Total Value'**
  String get dashboardTotalValue;

  /// Label for the upcoming maintenance stat tile on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Upcoming Maintenance'**
  String get dashboardUpcomingMaintenanceLabel;

  /// Label for warranty pulse stats card on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Warranty Pulse'**
  String get dashboardWarrantyPulse;

  /// No description provided for @dashboardWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get dashboardWelcomeBack;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @decreaseQuantityTooltip.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity'**
  String get decreaseQuantityTooltip;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAttachment.
  ///
  /// In en, this message translates to:
  /// **'Delete Attachment'**
  String get deleteAttachment;

  /// No description provided for @deleteItemAction.
  ///
  /// In en, this message translates to:
  /// **'Delete Item'**
  String get deleteItemAction;

  /// No description provided for @deleteItemBody.
  ///
  /// In en, this message translates to:
  /// **'Delete this item from your inventory? This action cannot be undone.'**
  String get deleteItemBody;

  /// No description provided for @deleteItemError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete item'**
  String get deleteItemError;

  /// No description provided for @deleteItemSuccess.
  ///
  /// In en, this message translates to:
  /// **'Item deleted'**
  String get deleteItemSuccess;

  /// No description provided for @deleteItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {itemName}'**
  String deleteItemTitle(String itemName);

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @desktopLookupButton.
  ///
  /// In en, this message translates to:
  /// **'Look Up'**
  String get desktopLookupButton;

  /// No description provided for @desktopLookupEmptyValidation.
  ///
  /// In en, this message translates to:
  /// **'Enter a barcode or QR value to continue.'**
  String get desktopLookupEmptyValidation;

  /// No description provided for @desktopLookupNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No item matched that code.'**
  String get desktopLookupNoMatch;

  /// No description provided for @desktopScannerBody.
  ///
  /// In en, this message translates to:
  /// **'Use manual lookup on desktop by entering a barcode or QR value.'**
  String get desktopScannerBody;

  /// No description provided for @desktopScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera scanning is available on mobile devices'**
  String get desktopScannerTitle;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @displayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get displayNameLabel;

  /// No description provided for @downloadAttachment.
  ///
  /// In en, this message translates to:
  /// **'Download Attachment'**
  String get downloadAttachment;

  /// No description provided for @drawerSubAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get drawerSubAccounts;

  /// No description provided for @drawerSubBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get drawerSubBudgets;

  /// No description provided for @drawerSubCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get drawerSubCategories;

  /// No description provided for @drawerSubExpensesSub.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get drawerSubExpensesSub;

  /// No description provided for @drawerSubFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get drawerSubFormat;

  /// No description provided for @drawerSubLocations.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get drawerSubLocations;

  /// No description provided for @drawerSubManufacturers.
  ///
  /// In en, this message translates to:
  /// **'Manufacturers'**
  String get drawerSubManufacturers;

  /// No description provided for @drawerSubMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get drawerSubMap;

  /// No description provided for @drawerSubMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get drawerSubMaterials;

  /// No description provided for @drawerSubOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get drawerSubOverview;

  /// No description provided for @drawerSubPrinters.
  ///
  /// In en, this message translates to:
  /// **'Printers'**
  String get drawerSubPrinters;

  /// No description provided for @drawerSubSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get drawerSubSettings;

  /// No description provided for @drawerSubSpools.
  ///
  /// In en, this message translates to:
  /// **'Spools / Bottles'**
  String get drawerSubSpools;

  /// No description provided for @drawerSubStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get drawerSubStatistics;

  /// No description provided for @drawerSubSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get drawerSubSubscriptions;

  /// No description provided for @drawerSubTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get drawerSubTags;

  /// No description provided for @drawerSubTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get drawerSubTemplates;

  /// No description provided for @drawerSubTransactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get drawerSubTransactions;

  /// No description provided for @duplicateItemConfirm.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicateItemConfirm;

  /// No description provided for @duplicateItemCopyAttachments.
  ///
  /// In en, this message translates to:
  /// **'Copy attachments'**
  String get duplicateItemCopyAttachments;

  /// No description provided for @duplicateItemCopyChildren.
  ///
  /// In en, this message translates to:
  /// **'Copy sub-items'**
  String get duplicateItemCopyChildren;

  /// No description provided for @duplicateItemCopyCustomFields.
  ///
  /// In en, this message translates to:
  /// **'Copy custom fields'**
  String get duplicateItemCopyCustomFields;

  /// No description provided for @duplicateItemCopyMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Copy maintenance records'**
  String get duplicateItemCopyMaintenance;

  /// No description provided for @duplicateItemDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Choose what to copy to the new item.'**
  String get duplicateItemDialogBody;

  /// No description provided for @duplicateItemDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Item'**
  String get duplicateItemDialogTitle;

  /// No description provided for @duplicateItemKeepOriginal.
  ///
  /// In en, this message translates to:
  /// **'Keep original'**
  String get duplicateItemKeepOriginal;

  /// No description provided for @duplicateItemMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Item'**
  String get duplicateItemMenuLabel;

  /// No description provided for @duplicateItemNameSuffix.
  ///
  /// In en, this message translates to:
  /// **'Name suffix'**
  String get duplicateItemNameSuffix;

  /// No description provided for @duplicateItemQuantityBehavior.
  ///
  /// In en, this message translates to:
  /// **'Quantity behavior'**
  String get duplicateItemQuantityBehavior;

  /// No description provided for @duplicateItemQuantityKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep original quantity'**
  String get duplicateItemQuantityKeep;

  /// No description provided for @duplicateItemQuantityReset.
  ///
  /// In en, this message translates to:
  /// **'Set to 1'**
  String get duplicateItemQuantityReset;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @editProfileAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editProfileAction;

  /// No description provided for @editProfileError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not update your profile. Check the connection and try again.'**
  String get editProfileError;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileTitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddressLabel;

  /// Validator error for an invalid email address
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailInvalidFormat;

  /// No description provided for @emptyInventoryScreensBody.
  ///
  /// In en, this message translates to:
  /// **'The foundation is ready. Feature screens will appear in the next phases.'**
  String get emptyInventoryScreensBody;

  /// No description provided for @emptyInventoryScreensTitle.
  ///
  /// In en, this message translates to:
  /// **'No inventory screens yet'**
  String get emptyInventoryScreensTitle;

  /// No description provided for @equipmentModule.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get equipmentModule;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @expensesAddCategoryCta.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get expensesAddCategoryCta;

  /// No description provided for @expensesAddCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get expensesAddCategoryTitle;

  /// No description provided for @expensesAddCategoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get expensesAddCategoryTooltip;

  /// FAB / button label to create a new explorer
  ///
  /// In en, this message translates to:
  /// **'New explorer'**
  String get expensesAddExplorerCta;

  /// Add tag CTA
  ///
  /// In en, this message translates to:
  /// **'Add Tag'**
  String get expensesAddTagCta;

  /// Add tag group CTA
  ///
  /// In en, this message translates to:
  /// **'Add Group'**
  String get expensesAddTagGroupCta;

  /// Add template CTA
  ///
  /// In en, this message translates to:
  /// **'Add Template'**
  String get expensesAddTemplateCta;

  /// No description provided for @expensesAddWalletCta.
  ///
  /// In en, this message translates to:
  /// **'Add Wallet'**
  String get expensesAddWalletCta;

  /// No description provided for @expensesAddWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Wallet'**
  String get expensesAddWalletTitle;

  /// No description provided for @expensesAddWalletTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add wallet'**
  String get expensesAddWalletTooltip;

  /// No description provided for @expensesArchivedBadge.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get expensesArchivedBadge;

  /// No description provided for @expensesArchiveWalletBody.
  ///
  /// In en, this message translates to:
  /// **'Archived wallets are hidden from active views. You can unarchive at any time.'**
  String get expensesArchiveWalletBody;

  /// No description provided for @expensesArchiveWalletCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep Wallet'**
  String get expensesArchiveWalletCancel;

  /// No description provided for @expensesArchiveWalletConfirm.
  ///
  /// In en, this message translates to:
  /// **'Archive Wallet'**
  String get expensesArchiveWalletConfirm;

  /// No description provided for @expensesArchiveWalletError.
  ///
  /// In en, this message translates to:
  /// **'Could not archive wallet. Try again.'**
  String get expensesArchiveWalletError;

  /// No description provided for @expensesArchiveWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive wallet?'**
  String get expensesArchiveWalletTitle;

  /// No description provided for @expensesArchiveWalletTooltip.
  ///
  /// In en, this message translates to:
  /// **'Archive wallet'**
  String get expensesArchiveWalletTooltip;

  /// No description provided for @expensesBudgetAddTitle.
  ///
  /// In en, this message translates to:
  /// **'New Budget'**
  String get expensesBudgetAddTitle;

  /// No description provided for @expensesBudgetAlertThresholdHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 0.75 for 75%'**
  String get expensesBudgetAlertThresholdHint;

  /// No description provided for @expensesBudgetAlertThresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Alert at'**
  String get expensesBudgetAlertThresholdLabel;

  /// No description provided for @expensesBudgetAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive amount'**
  String get expensesBudgetAmountInvalid;

  /// No description provided for @expensesBudgetAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expensesBudgetAmountLabel;

  /// No description provided for @expensesBudgetCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expensesBudgetCategoryLabel;

  /// No description provided for @expensesBudgetCategoryRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get expensesBudgetCategoryRequired;

  /// No description provided for @expensesBudgetCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get expensesBudgetCurrencyLabel;

  /// No description provided for @expensesBudgetDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove the budget.'**
  String get expensesBudgetDeleteBody;

  /// No description provided for @expensesBudgetDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get expensesBudgetDeleteCancel;

  /// No description provided for @expensesBudgetDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesBudgetDeleteConfirm;

  /// No description provided for @expensesBudgetDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Budget deleted'**
  String get expensesBudgetDeletedSuccess;

  /// No description provided for @expensesBudgetDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete budget. Try again.'**
  String get expensesBudgetDeleteError;

  /// No description provided for @expensesBudgetDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Budget'**
  String get expensesBudgetDeleteTitle;

  /// No description provided for @expensesBudgetEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Budget'**
  String get expensesBudgetEditTitle;

  /// No description provided for @expensesBudgetEndDateLabel.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get expensesBudgetEndDateLabel;

  /// No description provided for @expensesBudgetLimitInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive amount'**
  String get expensesBudgetLimitInvalid;

  /// No description provided for @expensesBudgetLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Spending Limit'**
  String get expensesBudgetLimitLabel;

  /// No description provided for @expensesBudgetLimitRequired.
  ///
  /// In en, this message translates to:
  /// **'Spending limit is required'**
  String get expensesBudgetLimitRequired;

  /// No description provided for @expensesBudgetListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No budgets yet'**
  String get expensesBudgetListEmpty;

  /// No description provided for @expensesBudgetListEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Create a budget to start tracking your spending.'**
  String get expensesBudgetListEmptyBody;

  /// No description provided for @expensesBudgetListLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load budgets. Try again.'**
  String get expensesBudgetListLoadError;

  /// No description provided for @expensesBudgetNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget Name'**
  String get expensesBudgetNameLabel;

  /// No description provided for @expensesBudgetNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get expensesBudgetNameRequired;

  /// No description provided for @expensesBudgetPeriodCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get expensesBudgetPeriodCustom;

  /// No description provided for @expensesBudgetPeriodEndLabel.
  ///
  /// In en, this message translates to:
  /// **'Period End (YYYY-MM-DD)'**
  String get expensesBudgetPeriodEndLabel;

  /// No description provided for @expensesBudgetPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get expensesBudgetPeriodLabel;

  /// No description provided for @expensesBudgetPeriodMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get expensesBudgetPeriodMonthly;

  /// No description provided for @expensesBudgetPeriodStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Period Start (YYYY-MM-DD)'**
  String get expensesBudgetPeriodStartLabel;

  /// No description provided for @expensesBudgetPeriodWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get expensesBudgetPeriodWeekly;

  /// No description provided for @expensesBudgetProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'{percent}% used'**
  String expensesBudgetProgressLabel(String percent);

  /// No description provided for @expensesBudgetProgressOf.
  ///
  /// In en, this message translates to:
  /// **'{current} of {limit}'**
  String expensesBudgetProgressOf(String current, String limit);

  /// No description provided for @expensesBudgetRepeatCycleLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get expensesBudgetRepeatCycleLabel;

  /// No description provided for @expensesBudgetRolloverLabel.
  ///
  /// In en, this message translates to:
  /// **'Roll over unused budget'**
  String get expensesBudgetRolloverLabel;

  /// No description provided for @expensesBudgetSave.
  ///
  /// In en, this message translates to:
  /// **'Save Budget'**
  String get expensesBudgetSave;

  /// No description provided for @expensesBudgetSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Budget saved'**
  String get expensesBudgetSavedSuccess;

  /// No description provided for @expensesBudgetSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save budget. Try again.'**
  String get expensesBudgetSaveError;

  /// Empty state for budget progress widget
  ///
  /// In en, this message translates to:
  /// **'No active budgets.'**
  String get expensesBudgetsEmpty;

  /// Manage link in budget progress widget
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get expensesBudgetsManage;

  /// No description provided for @expensesBudgetStartDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get expensesBudgetStartDateLabel;

  /// Budget progress widget header
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get expensesBudgetsTitle;

  /// No description provided for @expensesBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get expensesBudgetTitle;

  /// No description provided for @expensesBudgetUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Budget updated'**
  String get expensesBudgetUpdatedSuccess;

  /// No description provided for @expensesCalculatorConfirm.
  ///
  /// In en, this message translates to:
  /// **'Use Result'**
  String get expensesCalculatorConfirm;

  /// No description provided for @expensesCalculatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get expensesCalculatorTitle;

  /// No description provided for @expensesCategoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get expensesCategoriesEmpty;

  /// No description provided for @expensesCategoriesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add categories to organize your expenses.'**
  String get expensesCategoriesEmptyBody;

  /// No description provided for @expensesCategoriesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories. Try again.'**
  String get expensesCategoriesLoadError;

  /// No description provided for @expensesCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get expensesCategoriesTitle;

  /// No description provided for @expensesCategoryChildCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 subcategory} other{{count} subcategories}}'**
  String expensesCategoryChildCount(int count);

  /// No description provided for @expensesCategoryColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get expensesCategoryColorLabel;

  /// No description provided for @expensesCategoryIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get expensesCategoryIconLabel;

  /// No description provided for @expensesCategoryInvalidParent.
  ///
  /// In en, this message translates to:
  /// **'Cannot set this category as its own parent'**
  String get expensesCategoryInvalidParent;

  /// No description provided for @expensesCategoryNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Groceries'**
  String get expensesCategoryNameHint;

  /// No description provided for @expensesCategoryNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get expensesCategoryNameLabel;

  /// No description provided for @expensesCategoryNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get expensesCategoryNameRequired;

  /// No description provided for @expensesCategoryNoParent.
  ///
  /// In en, this message translates to:
  /// **'None (top-level)'**
  String get expensesCategoryNoParent;

  /// No description provided for @expensesCategoryParentLabel.
  ///
  /// In en, this message translates to:
  /// **'Parent category'**
  String get expensesCategoryParentLabel;

  /// No description provided for @expensesCategoryReorderEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories to reorder'**
  String get expensesCategoryReorderEmpty;

  /// No description provided for @expensesCategoryReorderTitle.
  ///
  /// In en, this message translates to:
  /// **'Reorder Categories'**
  String get expensesCategoryReorderTitle;

  /// No description provided for @expensesCategoryResetDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get expensesCategoryResetDefaults;

  /// No description provided for @expensesCategoryResetDefaultsConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will replace all categories with the default set. Continue?'**
  String get expensesCategoryResetDefaultsConfirm;

  /// No description provided for @expensesCategorySave.
  ///
  /// In en, this message translates to:
  /// **'Save Category'**
  String get expensesCategorySave;

  /// No description provided for @expensesCategorySaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get expensesCategorySaveChanges;

  /// No description provided for @expensesCategorySavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Category saved'**
  String get expensesCategorySavedSuccess;

  /// No description provided for @expensesCategorySaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save category. Try again.'**
  String get expensesCategorySaveError;

  /// No description provided for @expensesCategoryUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get expensesCategoryUpdatedSuccess;

  /// Active budgets stat label
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get expensesDashboardActiveBudgets;

  /// Empty state copy for expenses dashboard section
  ///
  /// In en, this message translates to:
  /// **'No expenses yet — tap + to add a transaction.'**
  String get expensesDashboardEmpty;

  /// Lowest account balance stat label
  ///
  /// In en, this message translates to:
  /// **'Lowest balance'**
  String get expensesDashboardLowestBalance;

  /// Net this month stat label
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get expensesDashboardNetThisMonth;

  /// Retry button on expenses dashboard inline error
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get expensesDashboardRetry;

  /// See all link in expenses dashboard sections
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get expensesDashboardSeeAll;

  /// Phase 112 — Expenses dashboard section title
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesDashboardTitle;

  /// No description provided for @expensesDebtAddTitle.
  ///
  /// In en, this message translates to:
  /// **'New Debt'**
  String get expensesDebtAddTitle;

  /// No description provided for @expensesDebtAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive amount'**
  String get expensesDebtAmountInvalid;

  /// No description provided for @expensesDebtAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expensesDebtAmountLabel;

  /// No description provided for @expensesDebtAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Amount is required'**
  String get expensesDebtAmountRequired;

  /// No description provided for @expensesDebtCounterpartyHint.
  ///
  /// In en, this message translates to:
  /// **'Name of person or organisation'**
  String get expensesDebtCounterpartyHint;

  /// No description provided for @expensesDebtCounterpartyLabel.
  ///
  /// In en, this message translates to:
  /// **'Counterparty'**
  String get expensesDebtCounterpartyLabel;

  /// No description provided for @expensesDebtCounterpartyRequired.
  ///
  /// In en, this message translates to:
  /// **'Counterparty name is required'**
  String get expensesDebtCounterpartyRequired;

  /// No description provided for @expensesDebtCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get expensesDebtCurrencyLabel;

  /// No description provided for @expensesDebtCurrencyRequired.
  ///
  /// In en, this message translates to:
  /// **'Currency is required'**
  String get expensesDebtCurrencyRequired;

  /// No description provided for @expensesDebtDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove the debt record.'**
  String get expensesDebtDeleteBody;

  /// No description provided for @expensesDebtDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesDebtDeleteConfirm;

  /// No description provided for @expensesDebtDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Debt deleted'**
  String get expensesDebtDeletedSuccess;

  /// No description provided for @expensesDebtDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete debt. Try again.'**
  String get expensesDebtDeleteError;

  /// No description provided for @expensesDebtDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Debt'**
  String get expensesDebtDeleteTitle;

  /// No description provided for @expensesDebtDirectionIOwe.
  ///
  /// In en, this message translates to:
  /// **'I Owe'**
  String get expensesDebtDirectionIOwe;

  /// No description provided for @expensesDebtDirectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get expensesDebtDirectionLabel;

  /// No description provided for @expensesDebtDirectionOwedToMe.
  ///
  /// In en, this message translates to:
  /// **'Owed to Me'**
  String get expensesDebtDirectionOwedToMe;

  /// No description provided for @expensesDebtDueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get expensesDebtDueDateLabel;

  /// No description provided for @expensesDebtEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Debt'**
  String get expensesDebtEditTitle;

  /// No description provided for @expensesDebtListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No debts recorded'**
  String get expensesDebtListEmpty;

  /// No description provided for @expensesDebtListEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Track money you owe or are owed.'**
  String get expensesDebtListEmptyBody;

  /// No description provided for @expensesDebtListLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load debts. Try again.'**
  String get expensesDebtListLoadError;

  /// No description provided for @expensesDebtNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get expensesDebtNotesLabel;

  /// No description provided for @expensesDebtSave.
  ///
  /// In en, this message translates to:
  /// **'Save Debt'**
  String get expensesDebtSave;

  /// No description provided for @expensesDebtSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Debt saved'**
  String get expensesDebtSavedSuccess;

  /// No description provided for @expensesDebtSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save debt. Try again.'**
  String get expensesDebtSaveError;

  /// No description provided for @expensesDebtSettleBody.
  ///
  /// In en, this message translates to:
  /// **'Confirm that this debt has been settled.'**
  String get expensesDebtSettleBody;

  /// No description provided for @expensesDebtSettleCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get expensesDebtSettleCancel;

  /// No description provided for @expensesDebtSettleConfirm.
  ///
  /// In en, this message translates to:
  /// **'Settle'**
  String get expensesDebtSettleConfirm;

  /// No description provided for @expensesDebtSettledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Debt marked as settled'**
  String get expensesDebtSettledSuccess;

  /// No description provided for @expensesDebtSettleError.
  ///
  /// In en, this message translates to:
  /// **'Could not settle debt. Try again.'**
  String get expensesDebtSettleError;

  /// No description provided for @expensesDebtSettleTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as Settled'**
  String get expensesDebtSettleTitle;

  /// No description provided for @expensesDebtStatusOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get expensesDebtStatusOutstanding;

  /// No description provided for @expensesDebtStatusSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get expensesDebtStatusSettled;

  /// No description provided for @expensesDebtTitle.
  ///
  /// In en, this message translates to:
  /// **'Debts'**
  String get expensesDebtTitle;

  /// No description provided for @expensesDebtUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Debt updated'**
  String get expensesDebtUpdatedSuccess;

  /// No description provided for @expensesDeleteCategoryBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get expensesDeleteCategoryBody;

  /// No description provided for @expensesDeleteCategoryBodyWithTransactions.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Existing transactions will become uncategorized.'**
  String get expensesDeleteCategoryBodyWithTransactions;

  /// No description provided for @expensesDeleteCategoryCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep Category'**
  String get expensesDeleteCategoryCancel;

  /// No description provided for @expensesDeleteCategoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Category'**
  String get expensesDeleteCategoryConfirm;

  /// No description provided for @expensesDeleteCategoryError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete category. Try again.'**
  String get expensesDeleteCategoryError;

  /// No description provided for @expensesDeleteCategorySuccess.
  ///
  /// In en, this message translates to:
  /// **'Category deleted'**
  String get expensesDeleteCategorySuccess;

  /// No description provided for @expensesDeleteCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete category?'**
  String get expensesDeleteCategoryTitle;

  /// Delete tag cancel button
  ///
  /// In en, this message translates to:
  /// **'Keep Tag'**
  String get expensesDeleteTagCancel;

  /// Delete tag confirm button
  ///
  /// In en, this message translates to:
  /// **'Delete Tag'**
  String get expensesDeleteTagConfirm;

  /// Delete tag group confirmation body
  ///
  /// In en, this message translates to:
  /// **'Tags inside the group will be preserved but orphaned.'**
  String get expensesDeleteTagGroupBody;

  /// Delete tag group cancel button
  ///
  /// In en, this message translates to:
  /// **'Keep Group'**
  String get expensesDeleteTagGroupCancel;

  /// Delete tag group confirm button
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get expensesDeleteTagGroupConfirm;

  /// Delete tag group confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete tag group?'**
  String get expensesDeleteTagGroupTitle;

  /// Delete tag confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete tag?'**
  String get expensesDeleteTagTitle;

  /// No description provided for @expensesDeleteWalletBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. All wallet data will be removed.'**
  String get expensesDeleteWalletBody;

  /// No description provided for @expensesDeleteWalletCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep Wallet'**
  String get expensesDeleteWalletCancel;

  /// No description provided for @expensesDeleteWalletConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Wallet'**
  String get expensesDeleteWalletConfirm;

  /// No description provided for @expensesDeleteWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete wallet?'**
  String get expensesDeleteWalletTitle;

  /// No description provided for @expensesDeleteWalletTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete wallet'**
  String get expensesDeleteWalletTooltip;

  /// No description provided for @expensesEditCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get expensesEditCategoryTitle;

  /// Edit template CTA
  ///
  /// In en, this message translates to:
  /// **'Edit Template'**
  String get expensesEditTemplateCta;

  /// No description provided for @expensesEditWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Wallet'**
  String get expensesEditWalletTitle;

  /// No description provided for @expensesEditWalletTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit wallet'**
  String get expensesEditWalletTooltip;

  /// No description provided for @expensesEventAddTitle.
  ///
  /// In en, this message translates to:
  /// **'New Event'**
  String get expensesEventAddTitle;

  /// No description provided for @expensesEventDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This will remove the event. Linked transactions are not deleted.'**
  String get expensesEventDeleteBody;

  /// No description provided for @expensesEventDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesEventDeleteConfirm;

  /// No description provided for @expensesEventDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Event deleted'**
  String get expensesEventDeletedSuccess;

  /// No description provided for @expensesEventDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete event. Try again.'**
  String get expensesEventDeleteError;

  /// No description provided for @expensesEventDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Event'**
  String get expensesEventDeleteTitle;

  /// No description provided for @expensesEventDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get expensesEventDescriptionLabel;

  /// No description provided for @expensesEventEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Event'**
  String get expensesEventEditTitle;

  /// No description provided for @expensesEventEndDateLabel.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get expensesEventEndDateLabel;

  /// No description provided for @expensesEventLinkedTransactionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No transactions linked yet'**
  String get expensesEventLinkedTransactionsEmpty;

  /// No description provided for @expensesEventLinkedTransactionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Linked Transactions'**
  String get expensesEventLinkedTransactionsLabel;

  /// No description provided for @expensesEventLinkError.
  ///
  /// In en, this message translates to:
  /// **'Could not link transaction. Try again.'**
  String get expensesEventLinkError;

  /// No description provided for @expensesEventLinkSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transaction linked'**
  String get expensesEventLinkSuccess;

  /// No description provided for @expensesEventLinkTransactionsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get expensesEventLinkTransactionsDone;

  /// No description provided for @expensesEventLinkTransactionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Link Transactions'**
  String get expensesEventLinkTransactionsTitle;

  /// No description provided for @expensesEventListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No events yet'**
  String get expensesEventListEmpty;

  /// No description provided for @expensesEventListEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Create an event to group related transactions.'**
  String get expensesEventListEmptyBody;

  /// No description provided for @expensesEventListLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load events. Try again.'**
  String get expensesEventListLoadError;

  /// No description provided for @expensesEventNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Event Name'**
  String get expensesEventNameLabel;

  /// No description provided for @expensesEventNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Event name is required'**
  String get expensesEventNameRequired;

  /// No description provided for @expensesEventSave.
  ///
  /// In en, this message translates to:
  /// **'Save Event'**
  String get expensesEventSave;

  /// No description provided for @expensesEventSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Event saved'**
  String get expensesEventSavedSuccess;

  /// No description provided for @expensesEventSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save event. Try again.'**
  String get expensesEventSaveError;

  /// No description provided for @expensesEventStartDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get expensesEventStartDateLabel;

  /// No description provided for @expensesEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Finance Events'**
  String get expensesEventTitle;

  /// No description provided for @expensesEventTotalSpendLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Spend'**
  String get expensesEventTotalSpendLabel;

  /// No description provided for @expensesEventUnlinkError.
  ///
  /// In en, this message translates to:
  /// **'Could not unlink transaction. Try again.'**
  String get expensesEventUnlinkError;

  /// No description provided for @expensesEventUnlinkSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transaction unlinked'**
  String get expensesEventUnlinkSuccess;

  /// No description provided for @expensesEventUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Event updated'**
  String get expensesEventUpdatedSuccess;

  /// Per-row action to view history chart
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get expensesExchangeRateHistoryCta;

  /// History card empty state
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get expensesExchangeRateHistoryEmpty;

  /// History chart card title
  ///
  /// In en, this message translates to:
  /// **'Rate history'**
  String get expensesExchangeRateHistoryTitle;

  /// List-level error message
  ///
  /// In en, this message translates to:
  /// **'Could not load exchange rates.'**
  String get expensesExchangeRateLoadError;

  /// No description provided for @expensesExchangeRateRangeChip1Y.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get expensesExchangeRateRangeChip1Y;

  /// No description provided for @expensesExchangeRateRangeChip24H.
  ///
  /// In en, this message translates to:
  /// **'24H'**
  String get expensesExchangeRateRangeChip24H;

  /// No description provided for @expensesExchangeRateRangeChip30D.
  ///
  /// In en, this message translates to:
  /// **'30D'**
  String get expensesExchangeRateRangeChip30D;

  /// No description provided for @expensesExchangeRateRangeChip7D.
  ///
  /// In en, this message translates to:
  /// **'7D'**
  String get expensesExchangeRateRangeChip7D;

  /// No description provided for @expensesExchangeRateRangeChip90D.
  ///
  /// In en, this message translates to:
  /// **'90D'**
  String get expensesExchangeRateRangeChip90D;

  /// Refresh-now FAB / action
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get expensesExchangeRateRefreshCta;

  /// Refresh-action error message
  ///
  /// In en, this message translates to:
  /// **'Could not refresh from the central-bank feed. Try again later.'**
  String get expensesExchangeRateRefreshError;

  /// Snackbar after refresh; pluralised by # sources
  ///
  /// In en, this message translates to:
  /// **'Refreshed from {count} source{s}'**
  String expensesExchangeRateRefreshSuccess(int count, String s);

  /// Exchange rates empty state title
  ///
  /// In en, this message translates to:
  /// **'No exchange rates yet'**
  String get expensesExchangeRatesEmpty;

  /// Exchange rates empty state body
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh once you\'ve added accounts in multiple currencies.'**
  String get expensesExchangeRatesEmptyBody;

  /// Cancel-rate button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get expensesExchangeRateSetCancel;

  /// Per-row action to set a manual override rate
  ///
  /// In en, this message translates to:
  /// **'Set custom'**
  String get expensesExchangeRateSetCta;

  /// Custom-rate set dialog title
  ///
  /// In en, this message translates to:
  /// **'Set custom rate'**
  String get expensesExchangeRateSetDialogTitle;

  /// From-currency input label
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get expensesExchangeRateSetFromLabel;

  /// Rate input hint
  ///
  /// In en, this message translates to:
  /// **'e.g. 1.10'**
  String get expensesExchangeRateSetRateHint;

  /// Rate input label
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get expensesExchangeRateSetRateLabel;

  /// Validator message when fields empty
  ///
  /// In en, this message translates to:
  /// **'From, to, and rate are required.'**
  String get expensesExchangeRateSetRequired;

  /// Save-rate button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get expensesExchangeRateSetSave;

  /// Snackbar after successful set
  ///
  /// In en, this message translates to:
  /// **'Custom rate saved'**
  String get expensesExchangeRateSetSaved;

  /// Snackbar after failed set
  ///
  /// In en, this message translates to:
  /// **'Could not save the custom rate.'**
  String get expensesExchangeRateSetSaveError;

  /// To-currency input label
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get expensesExchangeRateSetToLabel;

  /// Suffix shown on manually-overridden rows
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get expensesExchangeRateSourceCustom;

  /// Exchange rates screen title
  ///
  /// In en, this message translates to:
  /// **'Exchange Rates'**
  String get expensesExchangeRatesTitle;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get expensesExplorerCancel;

  /// Display label for chartType=asset
  ///
  /// In en, this message translates to:
  /// **'Asset trends'**
  String get expensesExplorerChartTypeAsset;

  /// Display label for chartType=category
  ///
  /// In en, this message translates to:
  /// **'Category breakdown'**
  String get expensesExplorerChartTypeCategory;

  /// Display label for chartType=heatmap
  ///
  /// In en, this message translates to:
  /// **'Activity heatmap'**
  String get expensesExplorerChartTypeHeatmap;

  /// Label for the chart-type dropdown
  ///
  /// In en, this message translates to:
  /// **'Chart type'**
  String get expensesExplorerChartTypeLabel;

  /// Display label for chartType=sankey
  ///
  /// In en, this message translates to:
  /// **'Income → expense flow'**
  String get expensesExplorerChartTypeSankey;

  /// Display label for chartType=trend
  ///
  /// In en, this message translates to:
  /// **'Monthly trend'**
  String get expensesExplorerChartTypeTrend;

  /// Body of the delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove the explorer and its results.'**
  String get expensesExplorerDeleteConfirmBody;

  /// Title of the delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete explorer?'**
  String get expensesExplorerDeleteConfirmTitle;

  /// Delete button on the explorer form
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesExplorerDeleteCta;

  /// Label for the description text field
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get expensesExplorerDescriptionLabel;

  /// Label for the displayOrder field
  ///
  /// In en, this message translates to:
  /// **'Display order'**
  String get expensesExplorerDisplayOrderLabel;

  /// Label for the end date picker
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get expensesExplorerEndTimeLabel;

  /// Label for the favorite toggle
  ///
  /// In en, this message translates to:
  /// **'Mark as favorite'**
  String get expensesExplorerFavoriteLabel;

  /// Form title when creating a new explorer
  ///
  /// In en, this message translates to:
  /// **'New explorer'**
  String get expensesExplorerFormCreateTitle;

  /// Form title when editing an existing explorer
  ///
  /// In en, this message translates to:
  /// **'Edit explorer'**
  String get expensesExplorerFormEditTitle;

  /// Label for the explorer name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get expensesExplorerNameLabel;

  /// Label for the pin toggle
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get expensesExplorerPinnedLabel;

  /// DataTable column header for transaction count
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get expensesExplorerResultsColumnCount;

  /// DataTable column header for the dimension name
  ///
  /// In en, this message translates to:
  /// **'Dimension'**
  String get expensesExplorerResultsColumnDimension;

  /// DataTable column header for total expense
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expensesExplorerResultsColumnExpense;

  /// DataTable column header for total income
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get expensesExplorerResultsColumnIncome;

  /// DataTable column header for net amount
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get expensesExplorerResultsColumnNet;

  /// Empty state for the results viewer
  ///
  /// In en, this message translates to:
  /// **'No results yet'**
  String get expensesExplorerResultsEmpty;

  /// Empty state body for the results viewer
  ///
  /// In en, this message translates to:
  /// **'Re-run this explorer to populate rows.'**
  String get expensesExplorerResultsEmptyBody;

  /// Error message when the results viewer fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load results.'**
  String get expensesExplorerResultsLoadError;

  /// Re-run button on the results screen
  ///
  /// In en, this message translates to:
  /// **'Re-run'**
  String get expensesExplorerResultsRerun;

  /// Screen title for the explorer results viewer
  ///
  /// In en, this message translates to:
  /// **'Explorer results'**
  String get expensesExplorerResultsTitle;

  /// Save button on the explorer form
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get expensesExplorerSave;

  /// Error message when saving an explorer fails
  ///
  /// In en, this message translates to:
  /// **'Could not save the explorer.'**
  String get expensesExplorerSaveError;

  /// Empty state headline for the explorers list
  ///
  /// In en, this message translates to:
  /// **'No explorers yet'**
  String get expensesExplorersEmpty;

  /// Empty state body for the explorers list
  ///
  /// In en, this message translates to:
  /// **'Save a statistics query as an explorer and re-run it any time from here.'**
  String get expensesExplorersEmptyBody;

  /// Error message when the explorers list fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load explorers.'**
  String get expensesExplorersLoadError;

  /// Label for the start date picker
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get expensesExplorerStartTimeLabel;

  /// Screen title for the explorers list
  ///
  /// In en, this message translates to:
  /// **'Explorers'**
  String get expensesExplorersTitle;

  /// Label for the transaction type filter dropdown
  ///
  /// In en, this message translates to:
  /// **'Transaction type'**
  String get expensesExplorerTypeLabel;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Gregorian'**
  String get expensesFormatCalendarGregorian;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Jalali'**
  String get expensesFormatCalendarJalali;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Calendar system'**
  String get expensesFormatCalendarLabel;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Lunar annotation'**
  String get expensesFormatCalendarLunar;

  /// UI-14 — helper text
  ///
  /// In en, this message translates to:
  /// **'e.g. yyyy-MM-dd, dd/MM/yyyy'**
  String get expensesFormatDateFormatHelper;

  /// UI-14 — date format input label
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get expensesFormatDateFormatLabel;

  /// UI-14 — section header
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get expensesFormatDateSection;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Decimal precision'**
  String get expensesFormatDecimalPrecisionLabel;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'First day of the week'**
  String get expensesFormatFirstDayLabel;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get expensesFormatFirstDayMonday;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get expensesFormatFirstDaySunday;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get expensesFormatFiscalYearNone;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Fiscal year'**
  String get expensesFormatFiscalYearSection;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Fiscal year start month'**
  String get expensesFormatFiscalYearStartLabel;

  /// v8.1 Phase 21 — used as a suffix on the statistics monthly chart title when a non-default fiscal year is configured.
  ///
  /// In en, this message translates to:
  /// **'Fiscal'**
  String get expensesFormatFiscalYearLabel;

  /// v8.1 Phase 23 — title for the cluster review screen
  ///
  /// In en, this message translates to:
  /// **'Merchant clusters'**
  String get expensesClustersTitle;

  /// v8.1 Phase 23 — empty state when the cluster list returns no pending items
  ///
  /// In en, this message translates to:
  /// **'No clusters awaiting review.'**
  String get expensesClustersEmpty;

  /// v8.1 Phase 23 — label for the pending/accepted/rejected filter chips
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get expensesClustersStatusFilter;

  /// v8.1 Phase 23 — title for the accept-cluster confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Accept cluster'**
  String get expensesClusterAcceptTitle;

  /// v8.1 Phase 23 — label for the canonical-name input on the accept dialog
  ///
  /// In en, this message translates to:
  /// **'Canonical name'**
  String get expensesClusterAcceptCanonicalNameLabel;

  /// v8.1 Phase 23 — validation error when canonical name is blank
  ///
  /// In en, this message translates to:
  /// **'Canonical name is required'**
  String get expensesClusterAcceptCanonicalNameRequired;

  /// v8.1 Phase 23 — label for the optional category picker on accept
  ///
  /// In en, this message translates to:
  /// **'Category id (optional)'**
  String get expensesClusterAcceptCategoryOptional;

  /// v8.1 Phase 23 — caption showing the cluster's member + transaction counts
  ///
  /// In en, this message translates to:
  /// **'{memberCount} members · {transactionCount} transactions'**
  String expensesClusterMembers(int memberCount, int transactionCount);

  /// v8.1 Phase 23 — snackbar after a 409 (cluster is not pending)
  ///
  /// In en, this message translates to:
  /// **'This cluster has already been processed.'**
  String get expensesClusterAlreadyProcessed;

  /// v8.1 Phase 23 — snackbar after a 404 (cross-group or unknown id)
  ///
  /// In en, this message translates to:
  /// **'Cluster not found.'**
  String get expensesClusterNotFound;

  /// v8.1 Phase 23 — title for the normalization rules browser
  ///
  /// In en, this message translates to:
  /// **'Normalization rules'**
  String get expensesNormalizationRulesTitle;

  /// v8.1 Phase 23 — empty state for the rules list
  ///
  /// In en, this message translates to:
  /// **'No normalization rules yet.'**
  String get expensesNormalizationRulesEmpty;

  /// Active toggle on the normalization rules list
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get expensesNormalizationRulesActiveToggle;

  /// Column header for the source patterns of a normalization rule
  ///
  /// In en, this message translates to:
  /// **'Source pattern'**
  String get expensesNormalizationRulesColPattern;

  /// Column header for the replacement value of a normalization rule
  ///
  /// In en, this message translates to:
  /// **'Replacement'**
  String get expensesNormalizationRulesColReplacement;

  /// Column header for the target field of a normalization rule
  ///
  /// In en, this message translates to:
  /// **'Target field'**
  String get expensesNormalizationRulesColTarget;

  /// v8.1 Phase 24 — list-screen title
  ///
  /// In en, this message translates to:
  /// **'Envelopes'**
  String get expensesEnvelopesTitle;

  /// v8.1 Phase 24 — empty state for the list screen
  ///
  /// In en, this message translates to:
  /// **'No envelopes yet. Create one to start budgeting.'**
  String get expensesEnvelopesEmpty;

  /// v8.1 Phase 24 — FAB / button label for create
  ///
  /// In en, this message translates to:
  /// **'New envelope'**
  String get expensesEnvelopesAdd;

  /// v8.1 Phase 24 — label for the active/completed/archived filter chips
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get expensesEnvelopeStatusFilter;

  /// v8.1 Phase 24 — toggle label for showing archived envelopes
  ///
  /// In en, this message translates to:
  /// **'View archived'**
  String get expensesEnvelopeShowArchived;

  /// v8.1 Phase 24 — picker label for envelope kind=goal
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get expensesEnvelopeKindGoal;

  /// v8.1 Phase 24 — picker label for envelope kind=expense
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expensesEnvelopeKindExpense;

  /// v8.1 Phase 24 — picker label for cadence=monthly
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get expensesEnvelopeCadenceMonthly;

  /// v8.1 Phase 24 — picker label for cadence=biweekly
  ///
  /// In en, this message translates to:
  /// **'Bi-weekly'**
  String get expensesEnvelopeCadenceBiweekly;

  /// v8.1 Phase 24 — picker label for cadence=weekly
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get expensesEnvelopeCadenceWeekly;

  /// v8.1 Phase 24 — form field label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get expensesEnvelopeFormNameLabel;

  /// v8.1 Phase 24 — form field label (cents string)
  ///
  /// In en, this message translates to:
  /// **'Target amount (cents)'**
  String get expensesEnvelopeFormTargetLabel;

  /// v8.1 Phase 24 — form field label
  ///
  /// In en, this message translates to:
  /// **'Currency (ISO 4217)'**
  String get expensesEnvelopeFormCurrencyLabel;

  /// v8.1 Phase 24 — form field label
  ///
  /// In en, this message translates to:
  /// **'Funding account id'**
  String get expensesEnvelopeFormFundingAccountLabel;

  /// v8.1 Phase 24 — form field label
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get expensesEnvelopeFormDueDateLabel;

  /// v8.1 Phase 24 — switch label
  ///
  /// In en, this message translates to:
  /// **'Roll over surplus'**
  String get expensesEnvelopeFormRolloverLabel;

  /// v8.1 Phase 24 — form field label
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get expensesEnvelopeFormNotesLabel;

  /// v8.1 Phase 24 — generic validation error
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get expensesEnvelopeFormValidationRequired;

  /// v8.1 Phase 24 — section title on detail screen
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get expensesEnvelopeForecastTitle;

  /// v8.1 Phase 24 — projectedStatus=behind label (color-blind safe via text)
  ///
  /// In en, this message translates to:
  /// **'Behind'**
  String get expensesEnvelopeForecastBehind;

  /// v8.1 Phase 24 — projectedStatus=on_track label
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get expensesEnvelopeForecastOnTrack;

  /// v8.1 Phase 24 — projectedStatus=ahead label
  ///
  /// In en, this message translates to:
  /// **'Ahead'**
  String get expensesEnvelopeForecastAhead;

  /// v8.1 Phase 24 — section title on detail screen
  ///
  /// In en, this message translates to:
  /// **'Funding events'**
  String get expensesEnvelopeFundingEventsTitle;

  /// v8.1 Phase 24 — funding event status label
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get expensesEnvelopeFundingEventApplied;

  /// v8.1 Phase 24 — funding event status label
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get expensesEnvelopeFundingEventSkipped;

  /// v8.1 Phase 24 — funding event status label
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get expensesEnvelopeFundingEventPending;

  /// v8.1 Phase 24 — confirm dialog title
  ///
  /// In en, this message translates to:
  /// **'Archive envelope'**
  String get expensesEnvelopeArchiveTitle;

  /// v8.1 Phase 24 — confirm dialog body
  ///
  /// In en, this message translates to:
  /// **'This is a one-way soft archive. The envelope will be hidden from the default list.'**
  String get expensesEnvelopeArchiveBody;

  /// v8.1 Phase 24 — section header on detail screen
  ///
  /// In en, this message translates to:
  /// **'Current balance'**
  String get expensesEnvelopeCurrentBalance;

  /// v8.1 Phase 24 — section header on detail screen
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get expensesEnvelopeTargetAmount;

  /// v8.1 Phase 24 — snackbar after form submit
  ///
  /// In en, this message translates to:
  /// **'Envelope saved'**
  String get expensesEnvelopeSavedSuccess;

  /// v8.1 Phase 24 — snackbar after archive
  ///
  /// In en, this message translates to:
  /// **'Envelope archived'**
  String get expensesEnvelopeArchivedSuccess;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Could not load format preferences.'**
  String get expensesFormatLoadError;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Negative format'**
  String get expensesFormatNegativeFormatLabel;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'-10'**
  String get expensesFormatNegativeMinus;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'10'**
  String get expensesFormatNegativeNone;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'(10)'**
  String get expensesFormatNegativeParens;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'e.g. 1,234.56 or 1.234,56'**
  String get expensesFormatNumberFormatHelper;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Number format'**
  String get expensesFormatNumberFormatLabel;

  /// UI-14 — section header
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get expensesFormatNumberSection;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Format preferences saved'**
  String get expensesFormatSavedSuccess;

  /// UI-14
  ///
  /// In en, this message translates to:
  /// **'Could not save format preferences.'**
  String get expensesFormatSaveError;

  /// UI-14 — 12h label
  ///
  /// In en, this message translates to:
  /// **'12-hour'**
  String get expensesFormatTime12h;

  /// UI-14 — 24h label
  ///
  /// In en, this message translates to:
  /// **'24-hour'**
  String get expensesFormatTime24h;

  /// UI-14 — time format choice
  ///
  /// In en, this message translates to:
  /// **'Time format'**
  String get expensesFormatTimeFormatLabel;

  /// UI-14 — screen title
  ///
  /// In en, this message translates to:
  /// **'Format preferences'**
  String get expensesFormatTitle;

  /// UI-14 — subtitle for format preferences header
  ///
  /// In en, this message translates to:
  /// **'Customize date, time, number, and fiscal year formatting for your group.'**
  String get expensesFormatSubtitle;

  /// UI-14 — live preview card header
  ///
  /// In en, this message translates to:
  /// **'Live format preview'**
  String get expensesFormatPreviewSection;

  /// UI-14 — live preview card description
  ///
  /// In en, this message translates to:
  /// **'Sample display of your current formatting preferences'**
  String get expensesFormatPreviewSubtitle;

  /// UI-14 — live preview date label
  ///
  /// In en, this message translates to:
  /// **'Sample date'**
  String get expensesFormatPreviewDate;

  /// UI-14 — live preview time label
  ///
  /// In en, this message translates to:
  /// **'Sample time'**
  String get expensesFormatPreviewTime;

  /// UI-14 — live preview number label
  ///
  /// In en, this message translates to:
  /// **'Sample number'**
  String get expensesFormatPreviewNumber;

  /// UI-14 — live preview negative number label
  ///
  /// In en, this message translates to:
  /// **'Sample negative'**
  String get expensesFormatPreviewNegative;

  /// UI-14 — reset draft CTA
  ///
  /// In en, this message translates to:
  /// **'Reset draft'**
  String get expensesFormatReset;

  /// UI-14 — preset chips label
  ///
  /// In en, this message translates to:
  /// **'Common presets'**
  String get expensesFormatPresetsLabel;

  /// UI-14 — retry button label
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get expensesFormatRetry;

  /// UI-14 — month 1 label
  ///
  /// In en, this message translates to:
  /// **'January (1)'**
  String get expensesFormatMonthJan;

  /// UI-14 — month 2 label
  ///
  /// In en, this message translates to:
  /// **'February (2)'**
  String get expensesFormatMonthFeb;

  /// UI-14 — month 3 label
  ///
  /// In en, this message translates to:
  /// **'March (3)'**
  String get expensesFormatMonthMar;

  /// UI-14 — month 4 label
  ///
  /// In en, this message translates to:
  /// **'April (4)'**
  String get expensesFormatMonthApr;

  /// UI-14 — month 5 label
  ///
  /// In en, this message translates to:
  /// **'May (5)'**
  String get expensesFormatMonthMay;

  /// UI-14 — month 6 label
  ///
  /// In en, this message translates to:
  /// **'June (6)'**
  String get expensesFormatMonthJun;

  /// UI-14 — month 7 label
  ///
  /// In en, this message translates to:
  /// **'July (7)'**
  String get expensesFormatMonthJul;

  /// UI-14 — month 8 label
  ///
  /// In en, this message translates to:
  /// **'August (8)'**
  String get expensesFormatMonthAug;

  /// UI-14 — month 9 label
  ///
  /// In en, this message translates to:
  /// **'September (9)'**
  String get expensesFormatMonthSep;

  /// UI-14 — month 10 label
  ///
  /// In en, this message translates to:
  /// **'October (10)'**
  String get expensesFormatMonthOct;

  /// UI-14 — month 11 label
  ///
  /// In en, this message translates to:
  /// **'November (11)'**
  String get expensesFormatMonthNov;

  /// UI-14 — month 12 label
  ///
  /// In en, this message translates to:
  /// **'December (12)'**
  String get expensesFormatMonthDec;

  /// UI-15 — settings hub screen title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get expensesSettingsTitle;

  /// UI-15 — settings > tags tab label
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get expensesSettingsTabTags;

  /// UI-15 — settings > templates tab label
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get expensesSettingsTabTemplates;

  /// UI-15 — settings > exchange rates tab label
  ///
  /// In en, this message translates to:
  /// **'Exchange rates'**
  String get expensesSettingsTabExchangeRates;

  /// UI-15 — settings > explorer tab label
  ///
  /// In en, this message translates to:
  /// **'Explorer'**
  String get expensesSettingsTabExplorer;

  /// UI-15 — settings > import tab label
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get expensesSettingsTabImport;

  /// UI-15 — settings > preferences tab label
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get expensesSettingsTabPreferences;

  /// UI-15 — save button label when embedded in the settings tab
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get expensesSettingsSaveCta;

  /// Account id text-field label
  ///
  /// In en, this message translates to:
  /// **'Account id'**
  String get expensesImportAccountIdLabel;

  /// Empty state for the batches tab
  ///
  /// In en, this message translates to:
  /// **'No import batches yet.'**
  String get expensesImportBatchesEmpty;

  /// Error state for the batches tab
  ///
  /// In en, this message translates to:
  /// **'Could not load import batches.'**
  String get expensesImportBatchesLoadError;

  /// Snackbar after failed confirm
  ///
  /// In en, this message translates to:
  /// **'Could not commit the import.'**
  String get expensesImportConfirmError;

  /// Empty state on the preview tab
  ///
  /// In en, this message translates to:
  /// **'No preview yet. Pick a file and tap Preview.'**
  String get expensesImportEmptyPreview;

  /// Format text-field label
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get expensesImportFormatLabel;

  /// File picker CTA
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get expensesImportPickFile;

  /// Hint shown under the file picker CTA
  ///
  /// In en, this message translates to:
  /// **'Pick a CSV / OFX / QIF file from your device.'**
  String get expensesImportPickFileHint;

  /// Snackbar after failed preview
  ///
  /// In en, this message translates to:
  /// **'Could not preview the file.'**
  String get expensesImportPreviewError;

  /// Snackbar after import confirm
  ///
  /// In en, this message translates to:
  /// **'Imported {inserted}, skipped {skipped}, failed {failed}'**
  String expensesImportResultSummary(
    Object failed,
    Object inserted,
    Object skipped,
  );

  /// v8.1 Phase 22 — status banner for a freshly enqueued async import job
  ///
  /// In en, this message translates to:
  /// **'Import queued'**
  String get expensesImportJobQueued;

  /// v8.1 Phase 22 — status banner while polling /import/jobs/{id}
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get expensesImportJobProcessing;

  /// v8.1 Phase 22 — terminal status when the job reaches status=completed
  ///
  /// In en, this message translates to:
  /// **'Import complete'**
  String get expensesImportJobCompleted;

  /// v8.1 Phase 22 — terminal status when the job reaches status=failed
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get expensesImportJobFailed;

  /// v8.1 Phase 22 — terminal status when the user cancels polling
  ///
  /// In en, this message translates to:
  /// **'Import cancelled'**
  String get expensesImportJobCancelled;

  /// v8.1 Phase 22 — terminal status when no updatedAtMs advance for 30 iterations
  ///
  /// In en, this message translates to:
  /// **'Import stalled — server not making progress. Try retry.'**
  String get expensesImportJobStalled;

  /// v8.1 Phase 22 — retry CTA on a failed or stalled job
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get expensesImportJobRetry;

  /// v8.1 Phase 22 — body of the progress card showing live counters
  ///
  /// In en, this message translates to:
  /// **'Processed {rowsProcessed}/{totalRows} · inserted {inserted}, skipped {skipped}, failed {failed}'**
  String expensesImportJobProgress(
    int rowsProcessed,
    int totalRows,
    int inserted,
    int skipped,
    int failed,
  );

  /// Rollback CTA for an import batch
  ///
  /// In en, this message translates to:
  /// **'Rollback'**
  String get expensesImportRollback;

  /// Title for rollback confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'Rollback this import batch?'**
  String get expensesImportRollbackConfirm;

  /// Snackbar after successful rollback
  ///
  /// In en, this message translates to:
  /// **'Rolled back {count} transaction(s).'**
  String expensesImportRollbackDone(Object count);

  /// Cancel rule CTA
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get expensesImportRuleCancel;

  /// Category text-field label
  ///
  /// In en, this message translates to:
  /// **'Category id (optional)'**
  String get expensesImportRuleCategoryLabel;

  /// Delete rule CTA
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesImportRuleDelete;

  /// Snackbar after rule delete
  ///
  /// In en, this message translates to:
  /// **'Rule deleted'**
  String get expensesImportRuleDeleted;

  /// Edit dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit rule'**
  String get expensesImportRuleEdit;

  /// FAB CTA on the rules tab
  ///
  /// In en, this message translates to:
  /// **'New rule'**
  String get expensesImportRuleNew;

  /// Pattern text-field hint
  ///
  /// In en, this message translates to:
  /// **'e.g. *amazon*'**
  String get expensesImportRulePatternHint;

  /// Pattern text-field label
  ///
  /// In en, this message translates to:
  /// **'Payee pattern'**
  String get expensesImportRulePatternLabel;

  /// Priority text-field label
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get expensesImportRulePriorityLabel;

  /// Save rule CTA
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get expensesImportRuleSave;

  /// Snackbar after successful rule save
  ///
  /// In en, this message translates to:
  /// **'Rule saved'**
  String get expensesImportRuleSaved;

  /// Snackbar after failed rule save
  ///
  /// In en, this message translates to:
  /// **'Could not save the rule.'**
  String get expensesImportRuleSaveError;

  /// Empty state for the rules tab
  ///
  /// In en, this message translates to:
  /// **'No import rules yet.'**
  String get expensesImportRulesEmpty;

  /// Error state for the rules tab
  ///
  /// In en, this message translates to:
  /// **'Could not load import rules.'**
  String get expensesImportRulesLoadError;

  /// Commit import CTA
  ///
  /// In en, this message translates to:
  /// **'Confirm import'**
  String get expensesImportRunConfirm;

  /// Run preview CTA
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get expensesImportRunPreview;

  /// Tab label for the import batches tab
  ///
  /// In en, this message translates to:
  /// **'Batches'**
  String get expensesImportTabBatches;

  /// Tab label for the import preview tab
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get expensesImportTabPreview;

  /// Tab label for the import rules tab
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get expensesImportTabRules;

  /// Tab label for the merchant clusters + normalization rules tab
  ///
  /// In en, this message translates to:
  /// **'Clusters'**
  String get expensesImportTabClusters;

  /// Heading for the clusters review section in the import surface
  ///
  /// In en, this message translates to:
  /// **'Pending merchant clusters'**
  String get expensesImportClustersHeading;

  /// Description for the clusters review section in the import surface
  ///
  /// In en, this message translates to:
  /// **'Each summary groups similar merchant descriptions. Accept to promote one to a normalization rule, or reject to keep the originals as-is.'**
  String get expensesImportClustersDescription;

  /// Filter chip label for pending clusters
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get expensesImportClustersStatusPending;

  /// Filter chip label for accepted clusters
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get expensesImportClustersStatusAccepted;

  /// Filter chip label for rejected clusters
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get expensesImportClustersStatusRejected;

  /// Accept button on a pending cluster row
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get expensesImportClustersAccept;

  /// Reject button on a pending cluster row
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get expensesImportClustersReject;

  /// Shown when a cluster has no canonical name yet
  ///
  /// In en, this message translates to:
  /// **'(no canonical suggestion)'**
  String get expensesImportClustersNoCanonical;

  /// Pluralised by the count shown next to it
  ///
  /// In en, this message translates to:
  /// **'members'**
  String get expensesImportClustersMembers;

  /// Heading for the normalization rules list in the import surface
  ///
  /// In en, this message translates to:
  /// **'Active normalization rules'**
  String get expensesImportNormalizationRulesHeading;

  /// Description for the normalization rules list in the import surface
  ///
  /// In en, this message translates to:
  /// **'Rules promoted from accepted clusters. Each one rewrites the merchant column for every retained member of the originating batch.'**
  String get expensesImportNormalizationRulesDescription;

  /// Empty state for the normalization rules list
  ///
  /// In en, this message translates to:
  /// **'No normalization rules yet. Accept a cluster to create one.'**
  String get expensesImportNormalizationRulesEmpty;

  /// Snackbar after a successful accept action
  ///
  /// In en, this message translates to:
  /// **'Cluster accepted — normalization rule created.'**
  String get expensesImportClusterAcceptSuccess;

  /// Snackbar after a successful reject action
  ///
  /// In en, this message translates to:
  /// **'Cluster rejected — no normalization rule was created.'**
  String get expensesImportClusterRejectSuccess;

  /// Toolbar CTA to download the CSV starter template
  ///
  /// In en, this message translates to:
  /// **'Download CSV template'**
  String get expensesImportTemplateDownload;

  /// Title of the import wizard screen
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get expensesImportTitle;

  /// Subtitle description of the import screen
  ///
  /// In en, this message translates to:
  /// **'Import transactions from CSV, OFX, or QIF files, manage batches, and configure payee rules.'**
  String get expensesImportSubtitle;

  /// Summary label for import preview rows
  ///
  /// In en, this message translates to:
  /// **'Total: {totalRows} · Showing {showingRows}'**
  String expensesImportPreviewSummary(int totalRows, int showingRows);

  /// Preview table column header for Date
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get expensesImportColumnDate;

  /// Preview table column header for Amount
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expensesImportColumnAmount;

  /// Preview table column header for Currency
  ///
  /// In en, this message translates to:
  /// **'Cur'**
  String get expensesImportColumnCurrency;

  /// Preview table column header for Description
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get expensesImportColumnDescription;

  /// Preview table column header for Type
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expensesImportColumnType;

  /// Preview table column header for Category
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expensesImportColumnCategory;

  /// Status pill label for a completed import batch
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get expensesImportBatchStatusCompleted;

  /// Subtext for an import batch row
  ///
  /// In en, this message translates to:
  /// **'{format} · {rowCount} rows · {importedAt}'**
  String expensesImportBatchDetails(
    String format,
    int rowCount,
    String importedAt,
  );

  /// Title for rule deletion confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'Delete this rule?'**
  String get expensesImportRuleDeleteConfirmTitle;

  /// Description for rule deletion confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'This rule will be permanently deleted and will no longer apply to future imports.'**
  String get expensesImportRuleDeleteConfirmBody;

  /// Subtext for an import rule row
  ///
  /// In en, this message translates to:
  /// **'Category: {category} · Priority {priority}'**
  String expensesImportRuleDetails(String category, int priority);

  /// Snackbar message when CSV template is fetched
  ///
  /// In en, this message translates to:
  /// **'Template ready ({length} chars)'**
  String expensesImportTemplateReady(int length);

  /// Snackbar message when CSV template is empty
  ///
  /// In en, this message translates to:
  /// **'Empty template'**
  String get expensesImportTemplateEmpty;

  /// Snackbar message when import batch rollback completes
  ///
  /// In en, this message translates to:
  /// **'Import batch rolled back'**
  String get expensesImportRollbackSuccess;

  /// Dismiss CTA for error banner
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get expensesImportDismiss;

  /// Retry CTA for error banner
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get expensesImportRetry;

  /// Subtitle description of the expense settings screen
  ///
  /// In en, this message translates to:
  /// **'Configure expense tags, templates, exchange rates, explorers, and import options.'**
  String get expensesSettingsSubtitle;

  /// Low balance alert widget header
  ///
  /// In en, this message translates to:
  /// **'Low balance'**
  String get expensesLowBalanceTitle;

  /// UI-16
  ///
  /// In en, this message translates to:
  /// **'Could not load map points.'**
  String get expensesMapLoadError;

  /// UI-16
  ///
  /// In en, this message translates to:
  /// **'Open in OpenStreetMap'**
  String get expensesMapOpenExternal;

  /// UI-16
  ///
  /// In en, this message translates to:
  /// **'No geolocated transactions yet.'**
  String get expensesMapPointsEmpty;

  /// UI-16 — screen title
  ///
  /// In en, this message translates to:
  /// **'Map view'**
  String get expensesMapTitle;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'Capabilities'**
  String get expensesMcpCapabilitiesSection;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'Send JSON-RPC 2.0 POST requests to the endpoint below with your bearer token in the Authorization header. Use method \'tools/list\' to discover available tools, then \'tools/call\' to invoke one.'**
  String get expensesMcpConnectHelpBody;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'Copy endpoint'**
  String get expensesMcpCopyEndpoint;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'Endpoint'**
  String get expensesMcpEndpointSection;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'How to connect'**
  String get expensesMcpHowToConnectSection;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'No tools reported by the server.'**
  String get expensesMcpNoTools;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get expensesMcpProtocolSection;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'JSON-RPC version'**
  String get expensesMcpProtocolVersion;

  /// UI-15
  ///
  /// In en, this message translates to:
  /// **'Sample request'**
  String get expensesMcpSampleRequest;

  /// UI-15 — screen title
  ///
  /// In en, this message translates to:
  /// **'MCP (AI assistants)'**
  String get expensesMcpTitle;

  /// No description provided for @expensesModule.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesModule;

  /// No description provided for @expensesPictureDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This picture will be permanently deleted.'**
  String get expensesPictureDeleteBody;

  /// No description provided for @expensesPictureDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get expensesPictureDeleteCancel;

  /// No description provided for @expensesPictureDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesPictureDeleteConfirm;

  /// No description provided for @expensesPictureDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete picture. Try again.'**
  String get expensesPictureDeleteError;

  /// No description provided for @expensesPictureDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Picture'**
  String get expensesPictureDeleteTitle;

  /// No description provided for @expensesPicturesAddCamera.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get expensesPicturesAddCamera;

  /// No description provided for @expensesPicturesAddGallery.
  ///
  /// In en, this message translates to:
  /// **'Add from Gallery'**
  String get expensesPicturesAddGallery;

  /// No description provided for @expensesPicturesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No pictures yet'**
  String get expensesPicturesEmpty;

  /// No description provided for @expensesPicturesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load pictures. Try again.'**
  String get expensesPicturesLoadError;

  /// No description provided for @expensesPicturesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pictures'**
  String get expensesPicturesTitle;

  /// No description provided for @expensesPictureUploadError.
  ///
  /// In en, this message translates to:
  /// **'Could not upload picture. Try again.'**
  String get expensesPictureUploadError;

  /// No description provided for @expensesReceiptScan.
  ///
  /// In en, this message translates to:
  /// **'Scan Receipt'**
  String get expensesReceiptScan;

  /// No description provided for @expensesReceiptScanError.
  ///
  /// In en, this message translates to:
  /// **'Could not read receipt. Try again.'**
  String get expensesReceiptScanError;

  /// No description provided for @expensesReceiptScanned.
  ///
  /// In en, this message translates to:
  /// **'Receipt fields prefilled'**
  String get expensesReceiptScanned;

  /// No description provided for @expensesReceiptScanning.
  ///
  /// In en, this message translates to:
  /// **'Reading receipt…'**
  String get expensesReceiptScanning;

  /// Empty state for recent transactions widget
  ///
  /// In en, this message translates to:
  /// **'No transactions yet.'**
  String get expensesRecentEmpty;

  /// Recent transactions widget header
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get expensesRecentTitle;

  /// No description provided for @expensesRecurringAddTitle.
  ///
  /// In en, this message translates to:
  /// **'New Rule'**
  String get expensesRecurringAddTitle;

  /// No description provided for @expensesRecurringAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive amount'**
  String get expensesRecurringAmountInvalid;

  /// No description provided for @expensesRecurringAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expensesRecurringAmountLabel;

  /// No description provided for @expensesRecurringAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Amount is required'**
  String get expensesRecurringAmountRequired;

  /// No description provided for @expensesRecurringCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expensesRecurringCategoryLabel;

  /// No description provided for @expensesRecurringDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This will remove the recurring rule permanently.'**
  String get expensesRecurringDeleteBody;

  /// No description provided for @expensesRecurringDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesRecurringDeleteConfirm;

  /// No description provided for @expensesRecurringDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Rule deleted'**
  String get expensesRecurringDeletedSuccess;

  /// No description provided for @expensesRecurringDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete rule. Try again.'**
  String get expensesRecurringDeleteError;

  /// No description provided for @expensesRecurringDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Rule'**
  String get expensesRecurringDeleteTitle;

  /// No description provided for @expensesRecurringEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Rule'**
  String get expensesRecurringEditTitle;

  /// No description provided for @expensesRecurringListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recurring rules yet'**
  String get expensesRecurringListEmpty;

  /// No description provided for @expensesRecurringListEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Set up a rule to auto-post transactions on a schedule.'**
  String get expensesRecurringListEmptyBody;

  /// No description provided for @expensesRecurringListLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load recurring rules. Try again.'**
  String get expensesRecurringListLoadError;

  /// No description provided for @expensesRecurringNextRunLabel.
  ///
  /// In en, this message translates to:
  /// **'Next Run'**
  String get expensesRecurringNextRunLabel;

  /// No description provided for @expensesRecurringNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get expensesRecurringNotesLabel;

  /// No description provided for @expensesRecurringPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get expensesRecurringPause;

  /// No description provided for @expensesRecurringPausedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Rule paused'**
  String get expensesRecurringPausedSuccess;

  /// No description provided for @expensesRecurringPauseError.
  ///
  /// In en, this message translates to:
  /// **'Could not update rule status. Try again.'**
  String get expensesRecurringPauseError;

  /// No description provided for @expensesRecurringPayeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Payee'**
  String get expensesRecurringPayeeLabel;

  /// No description provided for @expensesRecurringResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get expensesRecurringResume;

  /// No description provided for @expensesRecurringResumedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Rule resumed'**
  String get expensesRecurringResumedSuccess;

  /// No description provided for @expensesRecurringSave.
  ///
  /// In en, this message translates to:
  /// **'Save Rule'**
  String get expensesRecurringSave;

  /// No description provided for @expensesRecurringSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Rule saved'**
  String get expensesRecurringSavedSuccess;

  /// No description provided for @expensesRecurringSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save rule. Try again.'**
  String get expensesRecurringSaveError;

  /// No description provided for @expensesRecurringScheduleDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get expensesRecurringScheduleDaily;

  /// No description provided for @expensesRecurringScheduleLabel.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get expensesRecurringScheduleLabel;

  /// No description provided for @expensesRecurringScheduleMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get expensesRecurringScheduleMonthly;

  /// No description provided for @expensesRecurringScheduleWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get expensesRecurringScheduleWeekly;

  /// No description provided for @expensesRecurringScheduleYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get expensesRecurringScheduleYearly;

  /// No description provided for @expensesRecurringStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get expensesRecurringStatusActive;

  /// No description provided for @expensesRecurringStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get expensesRecurringStatusPaused;

  /// No description provided for @expensesRecurringTitle.
  ///
  /// In en, this message translates to:
  /// **'Recurring Rules'**
  String get expensesRecurringTitle;

  /// No description provided for @expensesRecurringTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Transaction Type'**
  String get expensesRecurringTypeLabel;

  /// No description provided for @expensesRecurringUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Rule updated'**
  String get expensesRecurringUpdatedSuccess;

  /// No description provided for @expensesRecurringWalletLabel.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get expensesRecurringWalletLabel;

  /// No description provided for @expensesRecurringWalletRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a wallet'**
  String get expensesRecurringWalletRequired;

  /// Empty state for the amounts chart
  ///
  /// In en, this message translates to:
  /// **'No amount data for this filter.'**
  String get expensesStatisticsAmountsEmpty;

  /// Section header for the amounts chart
  ///
  /// In en, this message translates to:
  /// **'Amounts'**
  String get expensesStatisticsAmountsTitle;

  /// Empty state for asset-trends chart
  ///
  /// In en, this message translates to:
  /// **'No asset-trend data for this filter.'**
  String get expensesStatisticsAssetTrendsEmpty;

  /// Section header for asset-trends line chart
  ///
  /// In en, this message translates to:
  /// **'Asset trends'**
  String get expensesStatisticsAssetTrendsTitle;

  /// Empty state for the categories chart
  ///
  /// In en, this message translates to:
  /// **'No category data for this filter.'**
  String get expensesStatisticsCategoriesEmpty;

  /// Section header for the categories pie chart
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get expensesStatisticsCategoriesTitle;

  /// Toggle: amount grouping by account
  ///
  /// In en, this message translates to:
  /// **'By account'**
  String get expensesStatisticsGroupByAccount;

  /// Toggle: amount grouping by category
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get expensesStatisticsGroupByCategory;

  /// Toggle: amount grouping by tag
  ///
  /// In en, this message translates to:
  /// **'By tag'**
  String get expensesStatisticsGroupByTag;

  /// Empty state for the heatmap chart
  ///
  /// In en, this message translates to:
  /// **'No activity data for this filter.'**
  String get expensesStatisticsHeatmapEmpty;

  /// Section header for the heatmap chart
  ///
  /// In en, this message translates to:
  /// **'Activity heatmap'**
  String get expensesStatisticsHeatmapTitle;

  /// Error message when the dashboard fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load statistics.'**
  String get expensesStatisticsLoadError;

  /// Empty state for the monthly chart
  ///
  /// In en, this message translates to:
  /// **'No monthly data for this filter.'**
  String get expensesStatisticsMonthlyEmpty;

  /// Expense legend entry
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expensesStatisticsMonthlyLegendExpense;

  /// Income legend entry
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get expensesStatisticsMonthlyLegendIncome;

  /// Section header for the monthly bar chart
  ///
  /// In en, this message translates to:
  /// **'Monthly trend'**
  String get expensesStatisticsMonthlyTitle;

  /// Empty state for the sankey chart
  ///
  /// In en, this message translates to:
  /// **'No flow data for this filter.'**
  String get expensesStatisticsSankeyEmpty;

  /// Section header for the sankey chart
  ///
  /// In en, this message translates to:
  /// **'Income → expense flow'**
  String get expensesStatisticsSankeyTitle;

  /// Title for the statistics dashboard screen
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get expensesStatisticsTitle;

  /// Filter dropdown option meaning no transaction-type filter
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get expensesStatisticsTypeAll;

  /// Filter dropdown label for expense type
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesStatisticsTypeExpense;

  /// Filter dropdown label for income type
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get expensesStatisticsTypeIncome;

  /// Filter dropdown label for transfer type
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get expensesStatisticsTypeTransfer;

  /// Tag color field label
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get expensesTagColorLabel;

  /// Tag count badge label
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 tag} other{{count} tags}}'**
  String expensesTagCount(int count);

  /// Tag group name field label
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get expensesTagGroupNameLabel;

  /// Tag group name required validator
  ///
  /// In en, this message translates to:
  /// **'Group name is required'**
  String get expensesTagGroupNameRequired;

  /// Tag group save success snackbar
  ///
  /// In en, this message translates to:
  /// **'Tag group saved'**
  String get expensesTagGroupSaved;

  /// Tag group save error
  ///
  /// In en, this message translates to:
  /// **'Could not save tag group. Try again.'**
  String get expensesTagGroupSaveError;

  /// Tag groups empty state title
  ///
  /// In en, this message translates to:
  /// **'No tag groups yet'**
  String get expensesTagGroupsEmpty;

  /// Tag groups empty state body
  ///
  /// In en, this message translates to:
  /// **'Group related tags together for easier filtering.'**
  String get expensesTagGroupsEmptyBody;

  /// Tag groups load error
  ///
  /// In en, this message translates to:
  /// **'Could not load tag groups. Try again.'**
  String get expensesTagGroupsLoadError;

  /// Tag groups manager header
  ///
  /// In en, this message translates to:
  /// **'Tag Groups'**
  String get expensesTagGroupsTitle;

  /// Tag name field label
  ///
  /// In en, this message translates to:
  /// **'Tag name'**
  String get expensesTagNameLabel;

  /// Tag name required validator
  ///
  /// In en, this message translates to:
  /// **'Tag name is required'**
  String get expensesTagNameRequired;

  /// Tag save success snackbar
  ///
  /// In en, this message translates to:
  /// **'Tag saved'**
  String get expensesTagSaved;

  /// Tag save error
  ///
  /// In en, this message translates to:
  /// **'Could not save tag. Try again.'**
  String get expensesTagSaveError;

  /// Tag manager empty state title
  ///
  /// In en, this message translates to:
  /// **'No tags yet'**
  String get expensesTagsEmpty;

  /// Tag manager empty state body
  ///
  /// In en, this message translates to:
  /// **'Add tags to organize and filter your transactions.'**
  String get expensesTagsEmptyBody;

  /// Tags load error
  ///
  /// In en, this message translates to:
  /// **'Could not load tags. Try again.'**
  String get expensesTagsLoadError;

  /// Tag groups manager screen title
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get expensesTagsTitle;

  /// Template amount field label
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expensesTemplateAmountLabel;

  /// Template comment field label
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get expensesTemplateCommentLabel;

  /// Delete template cancel CTA
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get expensesTemplateDeleteCancel;

  /// Delete template confirmation CTA
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesTemplateDeleteConfirm;

  /// Delete template confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete template?'**
  String get expensesTemplateDeleteTitle;

  /// Template interval placeholder
  ///
  /// In en, this message translates to:
  /// **'Every N {unit}'**
  String expensesTemplateIntervalLabel(String unit);

  /// Templates load error
  ///
  /// In en, this message translates to:
  /// **'Could not load templates. Try again.'**
  String get expensesTemplateLoadError;

  /// Match dialog no-results state
  ///
  /// In en, this message translates to:
  /// **'No templates match'**
  String get expensesTemplateMatchEmpty;

  /// Match dialog input hint
  ///
  /// In en, this message translates to:
  /// **'Paste a payee or description'**
  String get expensesTemplateMatchHint;

  /// Match dialog error message
  ///
  /// In en, this message translates to:
  /// **'Could not search templates.'**
  String get expensesTemplateMatchLoadError;

  /// Match template dialog title
  ///
  /// In en, this message translates to:
  /// **'Match Template'**
  String get expensesTemplateMatchTitle;

  /// Template name field label
  ///
  /// In en, this message translates to:
  /// **'Template name'**
  String get expensesTemplateNameLabel;

  /// Template name required validator
  ///
  /// In en, this message translates to:
  /// **'Template name is required'**
  String get expensesTemplateNameRequired;

  /// Template form save CTA
  ///
  /// In en, this message translates to:
  /// **'Save Template'**
  String get expensesTemplateSave;

  /// Template saved snackbar
  ///
  /// In en, this message translates to:
  /// **'Template saved'**
  String get expensesTemplateSaved;

  /// Template save error snackbar
  ///
  /// In en, this message translates to:
  /// **'Could not save template. Try again.'**
  String get expensesTemplateSaveError;

  /// Template schedule dropdown label
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get expensesTemplateScheduleLabel;

  /// Templates empty state title
  ///
  /// In en, this message translates to:
  /// **'No templates yet'**
  String get expensesTemplatesEmpty;

  /// Templates empty state body
  ///
  /// In en, this message translates to:
  /// **'Templates autofill transactions for recurring payees like rent or salary.'**
  String get expensesTemplatesEmptyBody;

  /// Templates manager screen title
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get expensesTemplatesTitle;

  /// No description provided for @expensesTransactionAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get expensesTransactionAddTitle;

  /// No description provided for @expensesTransactionAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive amount'**
  String get expensesTransactionAmountInvalid;

  /// No description provided for @expensesTransactionAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expensesTransactionAmountLabel;

  /// No description provided for @expensesTransactionAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Amount is required'**
  String get expensesTransactionAmountRequired;

  /// No description provided for @expensesTransactionAttachmentDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove Attachment'**
  String get expensesTransactionAttachmentDeleteConfirm;

  /// No description provided for @expensesTransactionAttachmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get expensesTransactionAttachmentLabel;

  /// No description provided for @expensesTransactionAttachmentPickCamera.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get expensesTransactionAttachmentPickCamera;

  /// No description provided for @expensesTransactionAttachmentPickFile.
  ///
  /// In en, this message translates to:
  /// **'Pick Document'**
  String get expensesTransactionAttachmentPickFile;

  /// No description provided for @expensesTransactionAttachmentPickImage.
  ///
  /// In en, this message translates to:
  /// **'Pick from Gallery'**
  String get expensesTransactionAttachmentPickImage;

  /// No description provided for @expensesTransactionAttachmentUploadError.
  ///
  /// In en, this message translates to:
  /// **'Could not upload attachment. Try again.'**
  String get expensesTransactionAttachmentUploadError;

  /// No description provided for @expensesTransactionAttachmentUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading receipt…'**
  String get expensesTransactionAttachmentUploading;

  /// No description provided for @expensesTransactionCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expensesTransactionCategoryLabel;

  /// No description provided for @expensesTransactionCategoryOptional.
  ///
  /// In en, this message translates to:
  /// **'Category (optional)'**
  String get expensesTransactionCategoryOptional;

  /// No description provided for @expensesTransactionDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get expensesTransactionDateLabel;

  /// No description provided for @expensesTransactionDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove the transaction.'**
  String get expensesTransactionDeleteBody;

  /// No description provided for @expensesTransactionDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get expensesTransactionDeleteCancel;

  /// No description provided for @expensesTransactionDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesTransactionDeleteConfirm;

  /// No description provided for @expensesTransactionDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted'**
  String get expensesTransactionDeletedSuccess;

  /// No description provided for @expensesTransactionDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete transaction. Try again.'**
  String get expensesTransactionDeleteError;

  /// No description provided for @expensesTransactionDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Transaction'**
  String get expensesTransactionDeleteTitle;

  /// No description provided for @expensesTransactionDestWalletLabel.
  ///
  /// In en, this message translates to:
  /// **'Destination Wallet'**
  String get expensesTransactionDestWalletLabel;

  /// No description provided for @expensesTransactionDestWalletRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a destination wallet'**
  String get expensesTransactionDestWalletRequired;

  /// No description provided for @expensesTransactionDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Transaction Detail'**
  String get expensesTransactionDetailTitle;

  /// No description provided for @expensesTransactionEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get expensesTransactionEditTitle;

  /// No description provided for @expensesTransactionFxAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Cross-Currency Transfer'**
  String get expensesTransactionFxAddTitle;

  /// No description provided for @expensesTransactionFxDestAmount.
  ///
  /// In en, this message translates to:
  /// **'Destination Amount'**
  String get expensesTransactionFxDestAmount;

  /// No description provided for @expensesTransactionFxRateDisplay.
  ///
  /// In en, this message translates to:
  /// **'1 {source} = {rate} {dest}'**
  String expensesTransactionFxRateDisplay(
    String source,
    String rate,
    String dest,
  );

  /// No description provided for @expensesTransactionFxRateHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3.67'**
  String get expensesTransactionFxRateHint;

  /// No description provided for @expensesTransactionFxRateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive rate'**
  String get expensesTransactionFxRateInvalid;

  /// No description provided for @expensesTransactionFxRateLabel.
  ///
  /// In en, this message translates to:
  /// **'FX Rate'**
  String get expensesTransactionFxRateLabel;

  /// No description provided for @expensesTransactionFxRateRequired.
  ///
  /// In en, this message translates to:
  /// **'FX rate is required'**
  String get expensesTransactionFxRateRequired;

  /// No description provided for @expensesTransactionFxSave.
  ///
  /// In en, this message translates to:
  /// **'Create FX Transfer'**
  String get expensesTransactionFxSave;

  /// No description provided for @expensesTransactionFxSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'FX transfer created'**
  String get expensesTransactionFxSavedSuccess;

  /// No description provided for @expensesTransactionFxSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not create FX transfer. Try again.'**
  String get expensesTransactionFxSaveError;

  /// No description provided for @expensesTransactionFxSourceAmount.
  ///
  /// In en, this message translates to:
  /// **'Source Amount'**
  String get expensesTransactionFxSourceAmount;

  /// No description provided for @expensesTransactionListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get expensesTransactionListEmpty;

  /// No description provided for @expensesTransactionListEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Record your first transaction to get started.'**
  String get expensesTransactionListEmptyBody;

  /// No description provided for @expensesTransactionListLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load transactions. Try again.'**
  String get expensesTransactionListLoadError;

  /// No description provided for @expensesTransactionLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load transaction. Try again.'**
  String get expensesTransactionLoadError;

  /// No description provided for @expensesTransactionNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Optional notes'**
  String get expensesTransactionNotesHint;

  /// No description provided for @expensesTransactionNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get expensesTransactionNotesLabel;

  /// No description provided for @expensesTransactionPayeeHint.
  ///
  /// In en, this message translates to:
  /// **'Who paid or received?'**
  String get expensesTransactionPayeeHint;

  /// No description provided for @expensesTransactionPayeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Payee'**
  String get expensesTransactionPayeeLabel;

  /// No description provided for @expensesTransactionSave.
  ///
  /// In en, this message translates to:
  /// **'Save Transaction'**
  String get expensesTransactionSave;

  /// No description provided for @expensesTransactionSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get expensesTransactionSaveChanges;

  /// No description provided for @expensesTransactionSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transaction saved'**
  String get expensesTransactionSavedSuccess;

  /// No description provided for @expensesTransactionSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save transaction. Try again.'**
  String get expensesTransactionSaveError;

  /// No description provided for @expensesTransactionsTitle.
  ///
  /// In en, this message translates to:
  /// **'All Transactions'**
  String get expensesTransactionsTitle;

  /// No description provided for @expensesTransactionTitle.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get expensesTransactionTitle;

  /// No description provided for @expensesTransactionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get expensesTransactionToday;

  /// No description provided for @expensesTransactionTypeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expensesTransactionTypeExpense;

  /// No description provided for @expensesTransactionTypeFxTransfer.
  ///
  /// In en, this message translates to:
  /// **'FX Transfer'**
  String get expensesTransactionTypeFxTransfer;

  /// No description provided for @expensesTransactionTypeIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get expensesTransactionTypeIncome;

  /// No description provided for @expensesTransactionTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expensesTransactionTypeLabel;

  /// No description provided for @expensesTransactionTypeModifyBalance.
  ///
  /// In en, this message translates to:
  /// **'Modify balance'**
  String get expensesTransactionTypeModifyBalance;

  /// No description provided for @expensesTransactionTypeLockedHint.
  ///
  /// In en, this message translates to:
  /// **'Locked while editing'**
  String get expensesTransactionTypeLockedHint;

  /// No description provided for @expensesTransactionTypeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get expensesTransactionTypeTransfer;

  /// No description provided for @expensesTransactionUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get expensesTransactionUpdatedSuccess;

  /// No description provided for @expensesTransactionViewTransactions.
  ///
  /// In en, this message translates to:
  /// **'View Transactions'**
  String get expensesTransactionViewTransactions;

  /// No description provided for @expensesTransactionWalletLabel.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get expensesTransactionWalletLabel;

  /// No description provided for @expensesTransactionWalletRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a wallet'**
  String get expensesTransactionWalletRequired;

  /// No description provided for @expensesTransactionYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get expensesTransactionYesterday;

  /// No description provided for @expensesUnarchiveWalletTooltip.
  ///
  /// In en, this message translates to:
  /// **'Unarchive wallet'**
  String get expensesUnarchiveWalletTooltip;

  /// No description provided for @expensesWalletArchivedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Wallet archived'**
  String get expensesWalletArchivedSuccess;

  /// No description provided for @expensesWalletAccountTypeSingle.
  ///
  /// In en, this message translates to:
  /// **'Single account'**
  String get expensesWalletAccountTypeSingle;

  /// No description provided for @expensesWalletAccountTypeMulti.
  ///
  /// In en, this message translates to:
  /// **'Account with sub-accounts'**
  String get expensesWalletAccountTypeMulti;

  /// No description provided for @expensesWalletBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get expensesWalletBalanceLabel;

  /// No description provided for @expensesWalletCurrencyHint.
  ///
  /// In en, this message translates to:
  /// **'USD, EUR, SYP …'**
  String get expensesWalletCurrencyHint;

  /// No description provided for @expensesWalletCurrencyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 3-letter currency code'**
  String get expensesWalletCurrencyInvalid;

  /// No description provided for @expensesWalletCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get expensesWalletCurrencyLabel;

  /// No description provided for @expensesWalletColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get expensesWalletColorLabel;

  /// No description provided for @expensesWalletDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Wallet deleted'**
  String get expensesWalletDeletedSuccess;

  /// No description provided for @expensesWalletDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete wallet. Try again.'**
  String get expensesWalletDeleteError;

  /// No description provided for @expensesWalletLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load wallet. Try again.'**
  String get expensesWalletLoadError;

  /// No description provided for @expensesWalletNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Main Account'**
  String get expensesWalletNameHint;

  /// No description provided for @expensesWalletNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get expensesWalletNameLabel;

  /// No description provided for @expensesWalletInitialBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Initial balance'**
  String get expensesWalletInitialBalanceLabel;

  /// No description provided for @expensesWalletInitialBalanceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 0.00'**
  String get expensesWalletInitialBalanceHint;

  /// No description provided for @expensesWalletParentLabel.
  ///
  /// In en, this message translates to:
  /// **'Parent wallet'**
  String get expensesWalletParentLabel;

  /// No description provided for @expensesWalletParentNone.
  ///
  /// In en, this message translates to:
  /// **'No parent'**
  String get expensesWalletParentNone;

  /// No description provided for @expensesWalletNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get expensesWalletNameRequired;

  /// No description provided for @expensesWalletNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Optional notes'**
  String get expensesWalletNotesHint;

  /// No description provided for @expensesWalletNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get expensesWalletNotesLabel;

  /// No description provided for @expensesWalletsArchivedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No archived wallets'**
  String get expensesWalletsArchivedEmpty;

  /// No description provided for @expensesWalletsArchivedEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Archived wallets will appear here.'**
  String get expensesWalletsArchivedEmptyBody;

  /// No description provided for @expensesWalletSave.
  ///
  /// In en, this message translates to:
  /// **'Save Wallet'**
  String get expensesWalletSave;

  /// No description provided for @expensesWalletSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get expensesWalletSaveChanges;

  /// No description provided for @expensesWalletSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Wallet saved'**
  String get expensesWalletSavedSuccess;

  /// No description provided for @expensesWalletSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save wallet. Try again.'**
  String get expensesWalletSaveError;

  /// No description provided for @expensesWalletsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No wallets yet'**
  String get expensesWalletsEmpty;

  /// No description provided for @expensesWalletsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a wallet to start tracking your money.'**
  String get expensesWalletsEmptyBody;

  /// No description provided for @expensesWalletsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load wallets. Try again.'**
  String get expensesWalletsLoadError;

  /// No description provided for @expensesWalletsTabActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get expensesWalletsTabActive;

  /// No description provided for @expensesWalletsTabArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get expensesWalletsTabArchived;

  /// No description provided for @expensesWalletStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get expensesWalletStatusLabel;

  /// No description provided for @expensesWalletStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get expensesWalletStatusActive;

  /// No description provided for @expensesWalletStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get expensesWalletStatusArchived;

  /// No description provided for @expensesWalletStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get expensesWalletStatusClosed;

  /// No description provided for @expensesWalletTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expensesWalletTypeLabel;

  /// No description provided for @expensesWalletsTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get expensesWalletsTitle;

  /// No description provided for @expensesWalletsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get expensesWalletsFilterAll;

  /// No description provided for @expensesWalletsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search wallets…'**
  String get expensesWalletsSearchHint;

  /// No description provided for @expensesWalletsSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search wallets'**
  String get expensesWalletsSearchTooltip;

  /// No description provided for @expensesWalletsSummaryTotal.
  ///
  /// In en, this message translates to:
  /// **'Total Balance'**
  String get expensesWalletsSummaryTotal;

  /// Pluralized count of active wallets
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Active Wallet} other{{count} Active Wallets}}'**
  String expensesWalletsSummaryActiveCount(int count);

  /// No description provided for @expensesWalletDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Wallet Details'**
  String get expensesWalletDetailsSection;

  /// No description provided for @expensesWalletQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get expensesWalletQuickActions;

  /// No description provided for @expensesWalletNoSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No wallets match your search'**
  String get expensesWalletNoSearchResults;

  /// No description provided for @expensesWalletUnarchivedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Wallet unarchived'**
  String get expensesWalletUnarchivedSuccess;

  /// No description provided for @expensesWalletUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get expensesWalletUpdatedSuccess;

  /// No description provided for @expiry.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get expiry;

  /// No description provided for @featureComingNext.
  ///
  /// In en, this message translates to:
  /// **'Feature Coming Next'**
  String get featureComingNext;

  /// Error when an attachment exceeds the size limit
  ///
  /// In en, this message translates to:
  /// **'Attachment is too large. Try a smaller file.'**
  String get fileTooLargeAttachment;

  /// Error when an imported CSV exceeds the size limit
  ///
  /// In en, this message translates to:
  /// **'CSV file is too large. Try splitting it into smaller files.'**
  String get fileTooLargeCsv;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @foodActiveFiltersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} active filters'**
  String foodActiveFiltersCount(int count);

  /// No description provided for @foodAddBatch.
  ///
  /// In en, this message translates to:
  /// **'Add Batch'**
  String get foodAddBatch;

  /// No description provided for @foodAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add Food Item'**
  String get foodAddItem;

  /// No description provided for @foodAuditActionColumn.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get foodAuditActionColumn;

  /// No description provided for @foodAuditActionConsumed.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get foodAuditActionConsumed;

  /// No description provided for @foodAuditActionCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get foodAuditActionCreated;

  /// No description provided for @foodAuditActionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get foodAuditActionDeleted;

  /// No description provided for @foodAuditActionMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get foodAuditActionMoved;

  /// No description provided for @foodAuditActionRestocked.
  ///
  /// In en, this message translates to:
  /// **'Restocked'**
  String get foodAuditActionRestocked;

  /// No description provided for @foodAuditActionUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get foodAuditActionUpdated;

  /// By location menu item on dashboard
  ///
  /// In en, this message translates to:
  /// **'By location'**
  String get foodAuditByLocation;

  /// No description provided for @foodAuditClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get foodAuditClearFilters;

  /// No description provided for @foodAuditClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear audit search'**
  String get foodAuditClearSearch;

  /// No description provided for @foodAuditDateColumn.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get foodAuditDateColumn;

  /// Empty audit log
  ///
  /// In en, this message translates to:
  /// **'No audit entries yet.'**
  String get foodAuditEmpty;

  /// Accessibility label for an audit entry.
  ///
  /// In en, this message translates to:
  /// **'{item}, {action}, {quantity}, {date}'**
  String foodAuditEntrySemantics(
    String item,
    String action,
    String quantity,
    String date,
  );

  /// No description provided for @foodAuditFilterAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get foodAuditFilterAction;

  /// No description provided for @foodAuditFilterAllActions.
  ///
  /// In en, this message translates to:
  /// **'All actions'**
  String get foodAuditFilterAllActions;

  /// No description provided for @foodAuditFilteredEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Change the search, action, or time period to see more entries.'**
  String get foodAuditFilteredEmptyBody;

  /// No description provided for @foodAuditFilteredEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching audit entries'**
  String get foodAuditFilteredEmptyTitle;

  /// No description provided for @foodAuditFilterPeriod.
  ///
  /// In en, this message translates to:
  /// **'Time period'**
  String get foodAuditFilterPeriod;

  /// Audit log menu item on dashboard
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get foodAuditGlobal;

  /// No description provided for @foodAuditHideFilters.
  ///
  /// In en, this message translates to:
  /// **'Hide filters'**
  String get foodAuditHideFilters;

  /// No description provided for @foodAuditItemColumn.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get foodAuditItemColumn;

  /// No description provided for @foodAuditItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Item audit log'**
  String get foodAuditItemTitle;

  /// No description provided for @foodAuditLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the audit log. Check your connection and try again.'**
  String get foodAuditLoadError;

  /// No description provided for @foodAuditLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading audit log…'**
  String get foodAuditLoading;

  /// Load more audit entries
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get foodAuditLoadMore;

  /// No description provided for @foodAuditNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get foodAuditNotAvailable;

  /// No description provided for @foodAuditPeriodAll.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get foodAuditPeriodAll;

  /// No description provided for @foodAuditPeriodLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get foodAuditPeriodLastSevenDays;

  /// No description provided for @foodAuditPeriodLastThirtyDays.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get foodAuditPeriodLastThirtyDays;

  /// No description provided for @foodAuditPeriodToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get foodAuditPeriodToday;

  /// No description provided for @foodAuditRefreshError.
  ///
  /// In en, this message translates to:
  /// **'The audit log could not be refreshed. Previously loaded entries are still shown.'**
  String get foodAuditRefreshError;

  /// No description provided for @foodAuditRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh audit log'**
  String get foodAuditRefreshTooltip;

  /// Number of audit entries visible after local search and filters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No visible entries} =1{1 visible entry} other{{count} visible entries}}'**
  String foodAuditResultsCount(int count);

  /// No description provided for @foodAuditSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items, actions, categories, or locations…'**
  String get foodAuditSearchHint;

  /// No description provided for @foodAuditSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search audit log'**
  String get foodAuditSearchLabel;

  /// No description provided for @foodAuditShowFilters.
  ///
  /// In en, this message translates to:
  /// **'Show filters'**
  String get foodAuditShowFilters;

  /// No description provided for @foodAuditSortAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get foodAuditSortAction;

  /// No description provided for @foodAuditSortItem.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get foodAuditSortItem;

  /// No description provided for @foodAuditSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get foodAuditSortNewest;

  /// No description provided for @foodAuditSortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get foodAuditSortOldest;

  /// No description provided for @foodAuditSortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort audit entries'**
  String get foodAuditSortTooltip;

  /// Title for food audit log screen
  ///
  /// In en, this message translates to:
  /// **'Food audit log'**
  String get foodAuditTitle;

  /// No description provided for @foodAuditUnknownAction.
  ///
  /// In en, this message translates to:
  /// **'Other change'**
  String get foodAuditUnknownAction;

  /// No description provided for @foodAuditViewGridTooltip.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get foodAuditViewGridTooltip;

  /// No description provided for @foodAuditViewListTooltip.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get foodAuditViewListTooltip;

  /// No description provided for @foodAuditViewTableTooltip.
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get foodAuditViewTableTooltip;

  /// No description provided for @foodBarcodeFilled.
  ///
  /// In en, this message translates to:
  /// **'Item details filled from barcode'**
  String get foodBarcodeFilled;

  /// No description provided for @foodBarcodeHint.
  ///
  /// In en, this message translates to:
  /// **'Scan or enter barcode'**
  String get foodBarcodeHint;

  /// No description provided for @foodBarcodeManualEntry.
  ///
  /// In en, this message translates to:
  /// **'Enter manually'**
  String get foodBarcodeManualEntry;

  /// Body shown when the food barcode camera cannot start
  ///
  /// In en, this message translates to:
  /// **'The camera could not be started. Check whether another app is using it, then try again.'**
  String get foodBarcodeScannerCameraErrorBody;

  /// Title shown when the food barcode camera cannot start
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable'**
  String get foodBarcodeScannerCameraErrorTitle;

  /// Supporting instructions shown beside the food barcode scanner on wide layouts
  ///
  /// In en, this message translates to:
  /// **'Center one barcode inside the frame. Scanning happens automatically.'**
  String get foodBarcodeScannerHelp;

  /// Supporting text in the manual food barcode entry sheet
  ///
  /// In en, this message translates to:
  /// **'Type or paste the value printed below the barcode.'**
  String get foodBarcodeScannerManualBody;

  /// Title of the manual food barcode entry sheet
  ///
  /// In en, this message translates to:
  /// **'Enter barcode'**
  String get foodBarcodeScannerManualTitle;

  /// Body shown when camera permission is unavailable on the food barcode scanner
  ///
  /// In en, this message translates to:
  /// **'Allow camera access to scan, or enter the barcode manually.'**
  String get foodBarcodeScannerPermissionBody;

  /// Status shown while the food barcode scanner returns a detected value
  ///
  /// In en, this message translates to:
  /// **'Barcode detected'**
  String get foodBarcodeScannerProcessing;

  /// Tooltip for switching cameras on the food barcode scanner
  ///
  /// In en, this message translates to:
  /// **'Switch camera'**
  String get foodBarcodeScannerSwitchCamera;

  /// No description provided for @foodBarcodeScanning.
  ///
  /// In en, this message translates to:
  /// **'Point camera at barcode'**
  String get foodBarcodeScanning;

  /// No description provided for @foodBatchConsumed.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get foodBatchConsumed;

  /// No description provided for @foodBatchesTitle.
  ///
  /// In en, this message translates to:
  /// **'Batches'**
  String get foodBatchesTitle;

  /// No description provided for @foodBatchExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get foodBatchExpired;

  /// No description provided for @foodBatchExpiresInDays.
  ///
  /// In en, this message translates to:
  /// **'Expires in {count} days'**
  String foodBatchExpiresInDays(int count);

  /// No description provided for @foodBatchExpiresOn.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String foodBatchExpiresOn(String date);

  /// No description provided for @foodBatchExpiresToday.
  ///
  /// In en, this message translates to:
  /// **'Expires today'**
  String get foodBatchExpiresToday;

  /// No description provided for @foodBatchExpiresTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Expires tomorrow'**
  String get foodBatchExpiresTomorrow;

  /// No description provided for @foodBatchExpiryLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get foodBatchExpiryLabel;

  /// No description provided for @foodBatchFormAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add food batch'**
  String get foodBatchFormAddTitle;

  /// No description provided for @foodBatchFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit food batch'**
  String get foodBatchFormEditTitle;

  /// No description provided for @foodBatchLotLabel.
  ///
  /// In en, this message translates to:
  /// **'Lot number'**
  String get foodBatchLotLabel;

  /// No description provided for @foodBatchManufacturerLabel.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get foodBatchManufacturerLabel;

  /// No description provided for @foodBatchNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Batch notes'**
  String get foodBatchNotesLabel;

  /// No description provided for @foodBatchNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Batch number'**
  String get foodBatchNumberLabel;

  /// No description provided for @foodBatchPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a price of 0 or more'**
  String get foodBatchPriceInvalid;

  /// No description provided for @foodBatchPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get foodBatchPriceLabel;

  /// No description provided for @foodBatchPurchaseDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase date'**
  String get foodBatchPurchaseDateLabel;

  /// No description provided for @foodBatchPurchasedOn.
  ///
  /// In en, this message translates to:
  /// **'Purchased {date}'**
  String foodBatchPurchasedOn(String date);

  /// No description provided for @foodBatchQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity greater than 0'**
  String get foodBatchQuantityInvalid;

  /// No description provided for @foodBatchQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get foodBatchQuantityLabel;

  /// No description provided for @foodBatchUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed batch'**
  String get foodBatchUnnamed;

  /// Tooltip for clearing the location search
  ///
  /// In en, this message translates to:
  /// **'Clear location search'**
  String get foodByLocationClearSearch;

  /// Empty by-location
  ///
  /// In en, this message translates to:
  /// **'No locations in use yet.'**
  String get foodByLocationEmpty;

  /// Error state for food locations
  ///
  /// In en, this message translates to:
  /// **'Could not load locations.'**
  String get foodByLocationError;

  /// Filter showing all food locations
  ///
  /// In en, this message translates to:
  /// **'All locations'**
  String get foodByLocationFilterAll;

  /// Filter showing assigned food locations
  ///
  /// In en, this message translates to:
  /// **'With location'**
  String get foodByLocationFilterAssigned;

  /// Filter showing food without a location
  ///
  /// In en, this message translates to:
  /// **'Without location'**
  String get foodByLocationFilterUnassigned;

  /// Number of food items in a location
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String foodByLocationItemCount(int count);

  /// Table header for item count
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get foodByLocationItemsHeader;

  /// Loading state for food locations
  ///
  /// In en, this message translates to:
  /// **'Loading locations…'**
  String get foodByLocationLoading;

  /// Number of food location groups
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No locations} =1{1 location} other{{count} locations}}'**
  String foodByLocationLocationCount(int count);

  /// Synthetic bucket for items without location
  ///
  /// In en, this message translates to:
  /// **'No Location'**
  String get foodByLocationNoLocation;

  /// Body when location search has no results
  ///
  /// In en, this message translates to:
  /// **'Change the search or filters to see more locations.'**
  String get foodByLocationNoResultsBody;

  /// Title when location search has no results
  ///
  /// In en, this message translates to:
  /// **'No matching locations'**
  String get foodByLocationNoResultsTitle;

  /// Tooltip for opening a food location
  ///
  /// In en, this message translates to:
  /// **'Open location'**
  String get foodByLocationOpen;

  /// Tooltip for refreshing food locations
  ///
  /// In en, this message translates to:
  /// **'Refresh locations'**
  String get foodByLocationRefreshTooltip;

  /// Visible and total food location count
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total} locations'**
  String foodByLocationResultsCount(int shown, int total);

  /// Retry action for loading food locations
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get foodByLocationRetry;

  /// Search field label for filtering locations
  ///
  /// In en, this message translates to:
  /// **'Search locations'**
  String get foodByLocationSearchHint;

  /// Tooltip for ascending location sort
  ///
  /// In en, this message translates to:
  /// **'Sort ascending'**
  String get foodByLocationSortAscending;

  /// Tooltip for descending location sort
  ///
  /// In en, this message translates to:
  /// **'Sort descending'**
  String get foodByLocationSortDescending;

  /// Sort locations by item count
  ///
  /// In en, this message translates to:
  /// **'Item count'**
  String get foodByLocationSortItemCount;

  /// Sort locations by name
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get foodByLocationSortName;

  /// Tooltip for opening location sort options
  ///
  /// In en, this message translates to:
  /// **'Sort locations'**
  String get foodByLocationSortTooltip;

  /// Supporting text for the food-by-location screen
  ///
  /// In en, this message translates to:
  /// **'Browse your pantry by storage location.'**
  String get foodByLocationSubtitle;

  /// Title for by-location screen
  ///
  /// In en, this message translates to:
  /// **'Items by location'**
  String get foodByLocationTitle;

  /// No description provided for @foodCategoriesClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get foodCategoriesClearSearch;

  /// No description provided for @foodCategoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No categories} =1{1 category} other{{count} categories}}'**
  String foodCategoriesCount(int count);

  /// No description provided for @foodCategoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get foodCategoriesEmpty;

  /// No description provided for @foodCategoriesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add categories to organize your food items.'**
  String get foodCategoriesEmptyBody;

  /// No description provided for @foodCategoriesError.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories.'**
  String get foodCategoriesError;

  /// No description provided for @foodCategoriesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get foodCategoriesFilterAll;

  /// No description provided for @foodCategoriesFilteredEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories match these filters'**
  String get foodCategoriesFilteredEmpty;

  /// No description provided for @foodCategoriesFilteredEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try another search or change the description filter.'**
  String get foodCategoriesFilteredEmptyBody;

  /// No description provided for @foodCategoriesFiltersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter categories'**
  String get foodCategoriesFiltersTooltip;

  /// No description provided for @foodCategoriesFilterWithDescription.
  ///
  /// In en, this message translates to:
  /// **'With description'**
  String get foodCategoriesFilterWithDescription;

  /// No description provided for @foodCategoriesFilterWithoutDescription.
  ///
  /// In en, this message translates to:
  /// **'Without description'**
  String get foodCategoriesFilterWithoutDescription;

  /// No description provided for @foodCategoriesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading categories...'**
  String get foodCategoriesLoading;

  /// No description provided for @foodCategoriesManage.
  ///
  /// In en, this message translates to:
  /// **'Manage categories'**
  String get foodCategoriesManage;

  /// No description provided for @foodCategoriesNoResults.
  ///
  /// In en, this message translates to:
  /// **'No categories match \"{query}\"'**
  String foodCategoriesNoResults(String query);

  /// No description provided for @foodCategoriesRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh categories'**
  String get foodCategoriesRefresh;

  /// No description provided for @foodCategoriesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get foodCategoriesSearchHint;

  /// No description provided for @foodCategoriesSortAscending.
  ///
  /// In en, this message translates to:
  /// **'Sort A to Z'**
  String get foodCategoriesSortAscending;

  /// No description provided for @foodCategoriesSortByName.
  ///
  /// In en, this message translates to:
  /// **'Sort by name'**
  String get foodCategoriesSortByName;

  /// No description provided for @foodCategoriesSortDescending.
  ///
  /// In en, this message translates to:
  /// **'Sort Z to A'**
  String get foodCategoriesSortDescending;

  /// No description provided for @foodCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Food Categories'**
  String get foodCategoriesTitle;

  /// No description provided for @foodCategoriesViewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change category view'**
  String get foodCategoriesViewTooltip;

  /// No description provided for @foodCategoryCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Category added'**
  String get foodCategoryCreateSuccess;

  /// No description provided for @foodCategoryDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete category'**
  String get foodCategoryDelete;

  /// No description provided for @foodCategoryDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep category'**
  String get foodCategoryDeleteCancel;

  /// No description provided for @foodCategoryDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? Items in this category will become uncategorized.'**
  String foodCategoryDeleteDescription(String name);

  /// No description provided for @foodCategoryDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete category. Try again.'**
  String get foodCategoryDeleteError;

  /// No description provided for @foodCategoryDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Category deleted'**
  String get foodCategoryDeleteSuccess;

  /// No description provided for @foodCategoryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete category'**
  String get foodCategoryDeleteTitle;

  /// No description provided for @foodCategoryEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get foodCategoryEdit;

  /// No description provided for @foodCategoryNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a category name.'**
  String get foodCategoryNameRequired;

  /// No description provided for @foodCategoryNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get foodCategoryNoDescription;

  /// No description provided for @foodCategoryNone.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get foodCategoryNone;

  /// No description provided for @foodCategorySaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save category. Try again.'**
  String get foodCategorySaveError;

  /// No description provided for @foodCategoryUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Category updated'**
  String get foodCategoryUpdateSuccess;

  /// No description provided for @foodClearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get foodClearDate;

  /// No description provided for @foodClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get foodClearFilters;

  /// No description provided for @foodClearIcon.
  ///
  /// In en, this message translates to:
  /// **'Remove icon'**
  String get foodClearIcon;

  /// No description provided for @foodColumnsDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the information shown in the table.'**
  String get foodColumnsDescription;

  /// No description provided for @foodColumnsNameRequired.
  ///
  /// In en, this message translates to:
  /// **'The item name is always shown.'**
  String get foodColumnsNameRequired;

  /// No description provided for @foodColumnsTitle.
  ///
  /// In en, this message translates to:
  /// **'Table columns'**
  String get foodColumnsTitle;

  /// No description provided for @foodConsumeAction.
  ///
  /// In en, this message translates to:
  /// **'Consume'**
  String get foodConsumeAction;

  /// No description provided for @foodConsumeCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep batch'**
  String get foodConsumeCancel;

  /// No description provided for @foodConsumeCta.
  ///
  /// In en, this message translates to:
  /// **'Confirm Consumption'**
  String get foodConsumeCta;

  /// No description provided for @foodConsumeError.
  ///
  /// In en, this message translates to:
  /// **'Could not record consumption. Try again.'**
  String get foodConsumeError;

  /// No description provided for @foodConsumeQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity to consume'**
  String get foodConsumeQuantityLabel;

  /// No description provided for @foodConsumeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Batch consumed'**
  String get foodConsumeSuccess;

  /// No description provided for @foodConsumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Consume Batch'**
  String get foodConsumeTitle;

  /// No description provided for @foodConsumeValidationError.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity between 1 and {available}.'**
  String foodConsumeValidationError(num available);

  /// No description provided for @foodCreateBatchSection.
  ///
  /// In en, this message translates to:
  /// **'First Batch (optional)'**
  String get foodCreateBatchSection;

  /// No description provided for @foodCreateBatchSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Record the first quantity, price, and dates now, or add a batch later.'**
  String get foodCreateBatchSectionBody;

  /// No description provided for @foodCreateCta.
  ///
  /// In en, this message translates to:
  /// **'Add Food Item'**
  String get foodCreateCta;

  /// No description provided for @foodCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not add item. Please try again.'**
  String get foodCreateError;

  /// No description provided for @foodCreateNotesSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Add any details that help identify or use this item.'**
  String get foodCreateNotesSectionBody;

  /// No description provided for @foodCreateNotesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get foodCreateNotesSectionTitle;

  /// No description provided for @foodCreateProductSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Add the name, barcode, image, and description.'**
  String get foodCreateProductSectionBody;

  /// No description provided for @foodCreateProductSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Item details'**
  String get foodCreateProductSectionTitle;

  /// No description provided for @foodCreateStorageSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Choose where the item belongs and when low-stock alerts should appear.'**
  String get foodCreateStorageSectionBody;

  /// No description provided for @foodCreateStorageSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Storage and stock'**
  String get foodCreateStorageSectionTitle;

  /// No description provided for @foodCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Food item added'**
  String get foodCreateSuccess;

  /// No description provided for @foodCreateSuccessWithWarnings.
  ///
  /// In en, this message translates to:
  /// **'Item added — {count} safety warning(s)'**
  String foodCreateSuccessWithWarnings(int count);

  /// No description provided for @foodCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Food Item'**
  String get foodCreateTitle;

  /// No description provided for @foodDashboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your pantry is empty'**
  String get foodDashboardEmpty;

  /// No description provided for @foodDashboardEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Start tracking food items to see expiry alerts and stock levels.'**
  String get foodDashboardEmptyBody;

  /// No description provided for @foodDashboardEmptyCta.
  ///
  /// In en, this message translates to:
  /// **'Add food item'**
  String get foodDashboardEmptyCta;

  /// No description provided for @foodDashboardError.
  ///
  /// In en, this message translates to:
  /// **'Could not load pantry. Try again.'**
  String get foodDashboardError;

  /// No description provided for @foodDashboardLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading pantry...'**
  String get foodDashboardLoading;

  /// No description provided for @foodDashboardRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing pantry'**
  String get foodDashboardRefreshing;

  /// No description provided for @foodDashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track stock, expiry dates, locations, and food safety in one place.'**
  String get foodDashboardSubtitle;

  /// No description provided for @foodDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Pantry'**
  String get foodDashboardTitle;

  /// No description provided for @foodDateNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get foodDateNotSet;

  /// No description provided for @foodDeleteError.
  ///
  /// In en, this message translates to:
  /// **'The item could not be deleted. Try again.'**
  String get foodDeleteError;

  /// No description provided for @foodDeleteItemDescription.
  ///
  /// In en, this message translates to:
  /// **'Delete this food item and all its batches? This cannot be undone.'**
  String get foodDeleteItemDescription;

  /// No description provided for @foodDeleteItemMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete item'**
  String get foodDeleteItemMenu;

  /// No description provided for @foodDeleteItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete food item'**
  String get foodDeleteItemTitle;

  /// No description provided for @foodDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Food item deleted'**
  String get foodDeleteSuccess;

  /// No description provided for @foodDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get foodDescriptionLabel;

  /// No description provided for @foodDetailAddBatch.
  ///
  /// In en, this message translates to:
  /// **'Add batch'**
  String get foodDetailAddBatch;

  /// No description provided for @foodDetailAddBatchSuccess.
  ///
  /// In en, this message translates to:
  /// **'Batch added'**
  String get foodDetailAddBatchSuccess;

  /// No description provided for @foodDetailAddQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Batch quantity'**
  String get foodDetailAddQuantityLabel;

  /// No description provided for @foodDetailAddStock.
  ///
  /// In en, this message translates to:
  /// **'Add stock'**
  String get foodDetailAddStock;

  /// No description provided for @foodDetailBatchDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete batch. Try again.'**
  String get foodDetailBatchDeleteError;

  /// No description provided for @foodDetailBatchesSection.
  ///
  /// In en, this message translates to:
  /// **'Batches'**
  String get foodDetailBatchesSection;

  /// No description provided for @foodDetailBatchSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save batch. Try again.'**
  String get foodDetailBatchSaveError;

  /// No description provided for @foodDetailConsumeQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity to consume'**
  String get foodDetailConsumeQuantityLabel;

  /// No description provided for @foodDetailConsumeStock.
  ///
  /// In en, this message translates to:
  /// **'Consume'**
  String get foodDetailConsumeStock;

  /// No description provided for @foodDetailDeleteBatchSuccess.
  ///
  /// In en, this message translates to:
  /// **'Batch deleted'**
  String get foodDetailDeleteBatchSuccess;

  /// No description provided for @foodDetailDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete item. Try again.'**
  String get foodDetailDeleteError;

  /// No description provided for @foodDetailDeleteItem.
  ///
  /// In en, this message translates to:
  /// **'Delete item'**
  String get foodDetailDeleteItem;

  /// No description provided for @foodDetailEditItem.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get foodDetailEditItem;

  /// No description provided for @foodDetailError.
  ///
  /// In en, this message translates to:
  /// **'Could not load item.'**
  String get foodDetailError;

  /// No description provided for @foodDetailGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get foodDetailGoBack;

  /// No description provided for @foodDetailLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading item...'**
  String get foodDetailLoading;

  /// No description provided for @foodDetailLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get foodDetailLowStock;

  /// No description provided for @foodDetailNoBatches.
  ///
  /// In en, this message translates to:
  /// **'No batches recorded yet.'**
  String get foodDetailNoBatches;

  /// No description provided for @foodDetailNoLocation.
  ///
  /// In en, this message translates to:
  /// **'No location'**
  String get foodDetailNoLocation;

  /// No description provided for @foodDetailNoPriceHistory.
  ///
  /// In en, this message translates to:
  /// **'No price history yet.'**
  String get foodDetailNoPriceHistory;

  /// No description provided for @foodDetailNoStockToConsume.
  ///
  /// In en, this message translates to:
  /// **'Add a batch before consuming stock.'**
  String get foodDetailNoStockToConsume;

  /// No description provided for @foodDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Item not found'**
  String get foodDetailNotFound;

  /// No description provided for @foodDetailNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This food item may have been deleted.'**
  String get foodDetailNotFoundBody;

  /// No description provided for @foodDetailPriceHistory.
  ///
  /// In en, this message translates to:
  /// **'Price History'**
  String get foodDetailPriceHistory;

  /// No description provided for @foodDetailQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get foodDetailQuantityLabel;

  /// No description provided for @foodDetailQuantityRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid quantity'**
  String get foodDetailQuantityRequired;

  /// No description provided for @foodDetailQuantityTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Quantity exceeds available stock'**
  String get foodDetailQuantityTooLarge;

  /// No description provided for @foodDetailRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh item. Pull to try again.'**
  String get foodDetailRefreshError;

  /// No description provided for @foodDetailStockActionsSection.
  ///
  /// In en, this message translates to:
  /// **'Stock actions'**
  String get foodDetailStockActionsSection;

  /// No description provided for @foodDetailStockThreshold.
  ///
  /// In en, this message translates to:
  /// **'Alert below {threshold} {unit}'**
  String foodDetailStockThreshold(int threshold, String unit);

  /// No description provided for @foodDetailTotalBatches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No batches} =1{1 batch} other{{count} batches}}'**
  String foodDetailTotalBatches(int count);

  /// No description provided for @foodDetailTotalStock.
  ///
  /// In en, this message translates to:
  /// **'Total stock'**
  String get foodDetailTotalStock;

  /// No description provided for @foodDetailUpdateBatchSuccess.
  ///
  /// In en, this message translates to:
  /// **'Batch updated'**
  String get foodDetailUpdateBatchSuccess;

  /// No description provided for @foodDetailViewHistory.
  ///
  /// In en, this message translates to:
  /// **'View history'**
  String get foodDetailViewHistory;

  /// No description provided for @foodEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Food Item'**
  String get foodEditTitle;

  /// No description provided for @foodExpiredWarning.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get foodExpiredWarning;

  /// No description provided for @foodExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expiring Soon'**
  String get foodExpiringSoon;

  /// No description provided for @foodExpiringWarning.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon'**
  String get foodExpiringWarning;

  /// No description provided for @foodExpiryLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get foodExpiryLabel;

  /// Expired count chip
  ///
  /// In en, this message translates to:
  /// **'Expired: {count}'**
  String foodExpiryStatsExpired(int count);

  /// Soon count chip
  ///
  /// In en, this message translates to:
  /// **'Soon: {count}'**
  String foodExpiryStatsSoon(int count);

  /// No description provided for @foodFilterAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get foodFilterAllCategories;

  /// No description provided for @foodFilterAllLocations.
  ///
  /// In en, this message translates to:
  /// **'All locations'**
  String get foodFilterAllLocations;

  /// No description provided for @foodFilterAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get foodFilterAllStatuses;

  /// No description provided for @foodFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get foodFilterApply;

  /// No description provided for @foodFilterApplyError.
  ///
  /// In en, this message translates to:
  /// **'Filters could not be applied. Try again.'**
  String get foodFilterApplyError;

  /// No description provided for @foodFilterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get foodFilterCategory;

  /// No description provided for @foodFilterClearError.
  ///
  /// In en, this message translates to:
  /// **'Search was cleared, but filters could not be reset.'**
  String get foodFilterClearError;

  /// No description provided for @foodFilterExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get foodFilterExpired;

  /// No description provided for @foodFilterExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expiring Soon'**
  String get foodFilterExpiringSoon;

  /// No description provided for @foodFilterFresh.
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get foodFilterFresh;

  /// No description provided for @foodFilterItemsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter food items'**
  String get foodFilterItemsTooltip;

  /// No description provided for @foodFilterLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get foodFilterLocation;

  /// No description provided for @foodFilterLocationsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load locations.'**
  String get foodFilterLocationsError;

  /// No description provided for @foodFilterLocationsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading locations...'**
  String get foodFilterLocationsLoading;

  /// No description provided for @foodFilterLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get foodFilterLowStock;

  /// No description provided for @foodFilterNoCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories available.'**
  String get foodFilterNoCategories;

  /// No description provided for @foodFilterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset Filters'**
  String get foodFilterReset;

  /// No description provided for @foodFilterStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get foodFilterStatus;

  /// No description provided for @foodFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter Items'**
  String get foodFilterTitle;

  /// No description provided for @foodIconPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose an icon'**
  String get foodIconPickerTitle;

  /// No description provided for @foodImageRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove product image'**
  String get foodImageRemoveTooltip;

  /// No description provided for @foodItemOptions.
  ///
  /// In en, this message translates to:
  /// **'Item options'**
  String get foodItemOptions;

  /// No description provided for @foodInventorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search, filter, sort, and switch views without leaving the dashboard.'**
  String get foodInventorySubtitle;

  /// No description provided for @foodInventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Pantry inventory'**
  String get foodInventoryTitle;

  /// No description provided for @foodItemsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No food items yet'**
  String get foodItemsEmpty;

  /// No description provided for @foodItemsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap + to add your first food item.'**
  String get foodItemsEmptyBody;

  /// No description provided for @foodItemsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load food items. Check your connection and try again.'**
  String get foodItemsError;

  /// No description provided for @foodItemsFilteredEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items match your filters'**
  String get foodItemsFilteredEmpty;

  /// No description provided for @foodItemsFilteredEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting or clearing your filters.'**
  String get foodItemsFilteredEmptyBody;

  /// No description provided for @foodItemsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading food items...'**
  String get foodItemsLoading;

  /// No description provided for @foodItemsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search food items...'**
  String get foodItemsSearchHint;

  /// No description provided for @foodItemsSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search food items'**
  String get foodItemsSearchLabel;

  /// No description provided for @foodItemsShowingCount.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total}'**
  String foodItemsShowingCount(int shown, int total);

  /// No description provided for @foodItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find, filter, and manage your pantry inventory.'**
  String get foodItemsSubtitle;

  /// No description provided for @foodItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Food Items'**
  String get foodItemsTitle;

  /// No description provided for @foodItemsVisibleCount.
  ///
  /// In en, this message translates to:
  /// **'{count} visible'**
  String foodItemsVisibleCount(int count);

  /// No description provided for @foodLocationNone.
  ///
  /// In en, this message translates to:
  /// **'No location'**
  String get foodLocationNone;

  /// No description provided for @foodLocationSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search locations'**
  String get foodLocationSearchHint;

  /// No description provided for @foodLocationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No locations match your search.'**
  String get foodLocationsEmpty;

  /// No description provided for @foodLowStockThresholdInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number of 0 or more'**
  String get foodLowStockThresholdInvalid;

  /// No description provided for @foodLowStockThresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Low stock threshold'**
  String get foodLowStockThresholdLabel;

  /// No description provided for @foodLowStockWarning.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get foodLowStockWarning;

  /// No description provided for @foodMarkConsumedError.
  ///
  /// In en, this message translates to:
  /// **'The item could not be marked as consumed. Try again.'**
  String get foodMarkConsumedError;

  /// No description provided for @foodMarkConsumedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Item marked as consumed.'**
  String get foodMarkConsumedSuccess;

  /// No description provided for @foodModule.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get foodModule;

  /// No description provided for @foodModuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Track your food inventory, expiry dates, and consumption'**
  String get foodModuleDescription;

  /// No description provided for @foodNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get foodNameLabel;

  /// No description provided for @foodNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get foodNameRequired;

  /// No description provided for @foodNoCategory.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get foodNoCategory;

  /// No description provided for @foodNoExpiry.
  ///
  /// In en, this message translates to:
  /// **'No expiry date'**
  String get foodNoExpiry;

  /// No description provided for @foodNoExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'No expiry date'**
  String get foodNoExpiryDate;

  /// No description provided for @foodNoExpiryItems.
  ///
  /// In en, this message translates to:
  /// **'No food items with an expiry date.'**
  String get foodNoExpiryItems;

  /// No description provided for @foodNoPrice.
  ///
  /// In en, this message translates to:
  /// **'No price'**
  String get foodNoPrice;

  /// No description provided for @foodNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get foodNotesLabel;

  /// No description provided for @foodQuickAll.
  ///
  /// In en, this message translates to:
  /// **'All items'**
  String get foodQuickAll;

  /// No description provided for @foodRecentItems.
  ///
  /// In en, this message translates to:
  /// **'Recent Items'**
  String get foodRecentItems;

  /// No description provided for @foodRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Food items could not be refreshed. Try again.'**
  String get foodRefreshError;

  /// No description provided for @foodRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh food items'**
  String get foodRefreshTooltip;

  /// Tooltip for refresh warnings button
  ///
  /// In en, this message translates to:
  /// **'Re-check warnings'**
  String get foodRefreshWarnings;

  /// Refresh warnings failure
  ///
  /// In en, this message translates to:
  /// **'Could not refresh warnings.'**
  String get foodRefreshWarningsFailed;

  /// No description provided for @foodSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get foodSaveChanges;

  /// No description provided for @foodScannedProduct.
  ///
  /// In en, this message translates to:
  /// **'Scanned product'**
  String get foodScannedProduct;

  /// No description provided for @foodSearchClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get foodSearchClearTooltip;

  /// No description provided for @foodSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get foodSeeAll;

  /// No description provided for @foodSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get foodSelectCategory;

  /// No description provided for @foodSelectIcon.
  ///
  /// In en, this message translates to:
  /// **'Select food icon'**
  String get foodSelectIcon;

  /// No description provided for @foodSelectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select location'**
  String get foodSelectLocation;

  /// No description provided for @foodSortAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get foodSortAscending;

  /// No description provided for @foodSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort food items'**
  String get foodSortBy;

  /// No description provided for @foodSortDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get foodSortDescending;

  /// No description provided for @foodSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort items'**
  String get foodSortTitle;

  /// No description provided for @foodStatsExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expiring Soon'**
  String get foodStatsExpiringSoon;

  /// No description provided for @foodStatsHealthScore.
  ///
  /// In en, this message translates to:
  /// **'Health Score'**
  String get foodStatsHealthScore;

  /// No description provided for @foodStatsStockValue.
  ///
  /// In en, this message translates to:
  /// **'Stock Value'**
  String get foodStatsStockValue;

  /// No description provided for @foodStatsTotalItems.
  ///
  /// In en, this message translates to:
  /// **'Total Items'**
  String get foodStatsTotalItems;

  /// No description provided for @foodUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get foodUnitLabel;

  /// No description provided for @foodUnitName.
  ///
  /// In en, this message translates to:
  /// **'{unit, select, piece{pc} gram{g} kilogram{kg} milligram{mg} ounce{oz} pound{lb} liter{L} milliliter{ml} cup{cup} tablespoon{tbsp} teaspoon{tsp} fluidOunce{fl oz} can{can} package{pkg} bunch{bunch} pinch{pinch} dash{dash} slice{slice} clove{clove} stick{stick} handful{handful} other{{unit}}}'**
  String foodUnitName(String unit);

  /// No description provided for @foodUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Could not update the item. Please try again.'**
  String get foodUpdateError;

  /// No description provided for @foodUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Food item updated'**
  String get foodUpdateSuccess;

  /// No description provided for @foodViewGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get foodViewGrid;

  /// Button to view item audit history
  ///
  /// In en, this message translates to:
  /// **'View history'**
  String get foodViewHistory;

  /// No description provided for @foodViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get foodViewList;

  /// No description provided for @foodViewTable.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get foodViewTable;

  /// No description provided for @foodWarningRecheck.
  ///
  /// In en, this message translates to:
  /// **'Re-check warnings'**
  String get foodWarningRecheck;

  /// No description provided for @foodWarningSafetyTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety Warning'**
  String get foodWarningSafetyTitle;

  /// No description provided for @foodWarningsRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh food warnings.'**
  String get foodWarningsRefreshError;

  /// No description provided for @foodWarningViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all ({count})'**
  String foodWarningViewAll(int count);

  /// No description provided for @forceOfflineTileLabel.
  ///
  /// In en, this message translates to:
  /// **'Force offline mode'**
  String get forceOfflineTileLabel;

  /// No description provided for @forceOfflineTileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Developer override: behave as if offline even when connected. Use to test offline flows.'**
  String get forceOfflineTileSubtitle;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we\'\'ll send you a reset link.'**
  String get forgotPasswordBody;

  /// No description provided for @forgotPasswordEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get forgotPasswordEmailInvalid;

  /// No description provided for @forgotPasswordEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get forgotPasswordEmailRequired;

  /// No description provided for @forgotPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not send the reset link. Check your connection and try again.'**
  String get forgotPasswordError;

  /// No description provided for @forgotPasswordHeading.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotPasswordHeading;

  /// No description provided for @forgotPasswordSendAgain.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get forgotPasswordSendAgain;

  /// No description provided for @forgotPasswordSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get forgotPasswordSubmit;

  /// No description provided for @forgotPasswordSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get forgotPasswordSubmitting;

  /// No description provided for @forgotPasswordSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for that address, a reset link has been sent.'**
  String get forgotPasswordSuccessBody;

  /// No description provided for @forgotPasswordSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get forgotPasswordSuccessTitle;

  /// No description provided for @generateQrLabel.
  ///
  /// In en, this message translates to:
  /// **'Generate QR Label'**
  String get generateQrLabel;

  /// No description provided for @globalSearchClearRecent.
  ///
  /// In en, this message translates to:
  /// **'Clear recent'**
  String get globalSearchClearRecent;

  /// No description provided for @globalSearchError.
  ///
  /// In en, this message translates to:
  /// **'Could not load results. Try again.'**
  String get globalSearchError;

  /// No description provided for @globalSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your inventory'**
  String get globalSearchHint;

  /// No description provided for @globalSearchHintBody.
  ///
  /// In en, this message translates to:
  /// **'Find items by name, description, or asset ID'**
  String get globalSearchHintBody;

  /// No description provided for @globalSearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get globalSearchNoResults;

  /// No description provided for @globalSearchNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term'**
  String get globalSearchNoResultsBody;

  /// No description provided for @globalSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search items...'**
  String get globalSearchPlaceholder;

  /// No description provided for @globalSearchRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get globalSearchRecent;

  /// No description provided for @globalSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get globalSearchTooltip;

  /// No description provided for @groupLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load collections. Try again.'**
  String get groupLoadError;

  /// No description provided for @groupNoOthers.
  ///
  /// In en, this message translates to:
  /// **'No other collections'**
  String get groupNoOthers;

  /// No description provided for @groupSwitchedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Switched to {name}'**
  String groupSwitchedSuccess(String name);

  /// No description provided for @groupSwitcherTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch Collection'**
  String get groupSwitcherTitle;

  /// No description provided for @groupTokenHelper.
  ///
  /// In en, this message translates to:
  /// **'Optional invitation token from your household.'**
  String get groupTokenHelper;

  /// No description provided for @groupTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Group Token'**
  String get groupTokenLabel;

  /// No description provided for @hideEmptyFieldsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hide empty fields'**
  String get hideEmptyFieldsTooltip;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide Password'**
  String get hidePassword;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @homeSettings.
  ///
  /// In en, this message translates to:
  /// **'Home Settings'**
  String get homeSettings;

  /// Tooltip for the close button on the fullscreen image viewer
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get imageViewerCloseTooltip;

  /// Snackbar text after successfully saving an image to the device gallery
  ///
  /// In en, this message translates to:
  /// **'Saved to gallery'**
  String get imageViewerDownloaded;

  /// Snackbar text when saving an image to the device gallery fails
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save image'**
  String get imageViewerDownloadFailed;

  /// Tooltip for the download action on the fullscreen image viewer
  ///
  /// In en, this message translates to:
  /// **'Save to device'**
  String get imageViewerDownloadTooltip;

  /// Confirm button on the in-app cropper screen
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get imageViewerEditConfirm;

  /// Snackbar text when the cropper fails to open or returns an error
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open editor'**
  String get imageViewerEditFailed;

  /// Snackbar text when a cropped image is saved to the server
  ///
  /// In en, this message translates to:
  /// **'Image updated'**
  String get imageViewerEditSynced;

  /// Snackbar text when the cropped image could not be pushed to the server; the original bytes are restored locally
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sync edits'**
  String get imageViewerEditSyncFailed;

  /// Tooltip for the crop+rotate action on the fullscreen image viewer
  ///
  /// In en, this message translates to:
  /// **'Crop / rotate'**
  String get imageViewerEditTooltip;

  /// Semantic label describing the current image in the viewer
  ///
  /// In en, this message translates to:
  /// **'Image {index} of {total}'**
  String imageViewerPageLabel(int index, int total);

  /// No description provided for @importsExportAction.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get importsExportAction;

  /// No description provided for @importsExportDescription.
  ///
  /// In en, this message translates to:
  /// **'Download your items as a CSV spreadsheet.'**
  String get importsExportDescription;

  /// No description provided for @importsExportError.
  ///
  /// In en, this message translates to:
  /// **'Export failed. Try again.'**
  String get importsExportError;

  /// No description provided for @importsExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Items exported.'**
  String get importsExportSuccess;

  /// No description provided for @importsExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export items'**
  String get importsExportTitle;

  /// No description provided for @importsHint.
  ///
  /// In en, this message translates to:
  /// **'Imports use the same CSV format as exports.'**
  String get importsHint;

  /// No description provided for @importsImportAction.
  ///
  /// In en, this message translates to:
  /// **'Choose CSV file'**
  String get importsImportAction;

  /// No description provided for @importsImportDescription.
  ///
  /// In en, this message translates to:
  /// **'Upload a CSV file to add or merge items.'**
  String get importsImportDescription;

  /// No description provided for @importsImportError.
  ///
  /// In en, this message translates to:
  /// **'Import failed. Check the file and try again.'**
  String get importsImportError;

  /// No description provided for @importsImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items imported.} =1{Imported 1 item.} other{Imported {count} items.}}'**
  String importsImportSuccess(int count);

  /// No description provided for @importsImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import items'**
  String get importsImportTitle;

  /// Settings screen imports tile label
  ///
  /// In en, this message translates to:
  /// **'Imports / Exports'**
  String get importsTile;

  /// No description provided for @importsTitle.
  ///
  /// In en, this message translates to:
  /// **'Imports / Exports'**
  String get importsTitle;

  /// No description provided for @increaseQuantityTooltip.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity'**
  String get increaseQuantityTooltip;

  /// No description provided for @insecureHttpWarning.
  ///
  /// In en, this message translates to:
  /// **'This server uses HTTP. Use it only for local or trusted development servers.'**
  String get insecureHttpWarning;

  /// No description provided for @insuranceCoverageEndLabel.
  ///
  /// In en, this message translates to:
  /// **'Coverage End'**
  String get insuranceCoverageEndLabel;

  /// No description provided for @insuranceCoverageStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Coverage Start'**
  String get insuranceCoverageStartLabel;

  /// No description provided for @insuranceNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance notes'**
  String get insuranceNotesLabel;

  /// No description provided for @insurancePolicyNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Policy number'**
  String get insurancePolicyNumberLabel;

  /// No description provided for @insuranceSection.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get insuranceSection;

  /// No description provided for @invalidServerUrlError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid server URL starting with http:// or https://.'**
  String get invalidServerUrlError;

  /// No description provided for @inventoryModule.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventoryModule;

  /// No description provided for @inviteCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Invitation'**
  String get inviteCreate;

  /// No description provided for @inviteCreateDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get inviteCreateDiscard;

  /// No description provided for @inviteCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New Invitation'**
  String get inviteCreateTitle;

  /// No description provided for @inviteExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get inviteExpired;

  /// No description provided for @inviteExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'Expires in {days} days'**
  String inviteExpiresIn(int days);

  /// No description provided for @inviteLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Invitation link copied.'**
  String get inviteLinkCopied;

  /// No description provided for @inviteRole.
  ///
  /// In en, this message translates to:
  /// **'Role (optional)'**
  String get inviteRole;

  /// No description provided for @invitesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No active invitations.'**
  String get invitesEmpty;

  /// No description provided for @invitesTile.
  ///
  /// In en, this message translates to:
  /// **'Invitations'**
  String get invitesTile;

  /// No description provided for @invitesTitle.
  ///
  /// In en, this message translates to:
  /// **'Invitations'**
  String get invitesTitle;

  /// No description provided for @itemAssetId.
  ///
  /// In en, this message translates to:
  /// **'Asset ID: {assetId}'**
  String itemAssetId(String assetId);

  /// No description provided for @itemBackToInventory.
  ///
  /// In en, this message translates to:
  /// **'Back to Inventory'**
  String get itemBackToInventory;

  /// No description provided for @itemConditionFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get itemConditionFair;

  /// No description provided for @itemConditionGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get itemConditionGood;

  /// No description provided for @itemConditionNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get itemConditionNew;

  /// No description provided for @itemConditionPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get itemConditionPoor;

  /// No description provided for @itemCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'Created {dateTime}'**
  String itemCreatedAt(String dateTime);

  /// No description provided for @itemDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Item'**
  String get itemDeleteTooltip;

  /// No description provided for @itemDetailLoadError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load this item.'**
  String get itemDetailLoadError;

  /// No description provided for @itemDetailLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading item details...'**
  String get itemDetailLoading;

  /// No description provided for @itemDetailNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This item is no longer available.'**
  String get itemDetailNotFoundBody;

  /// No description provided for @itemDetailNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Item not found'**
  String get itemDetailNotFoundTitle;

  /// No description provided for @itemDetailRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload Item Details'**
  String get itemDetailRetry;

  /// No description provided for @itemDetailsNoLocation.
  ///
  /// In en, this message translates to:
  /// **'No location'**
  String get itemDetailsNoLocation;

  /// No description provided for @itemDetailsNoValue.
  ///
  /// In en, this message translates to:
  /// **'No value'**
  String get itemDetailsNoValue;

  /// No description provided for @itemDetailStaleWarning.
  ///
  /// In en, this message translates to:
  /// **'Item details may be out of date. Pull to refresh again.'**
  String get itemDetailStaleWarning;

  /// No description provided for @itemEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get itemEditTooltip;

  /// No description provided for @itemForm409Conflict.
  ///
  /// In en, this message translates to:
  /// **'An item with this asset ID already exists.'**
  String get itemForm409Conflict;

  /// No description provided for @itemForm409ViewItem.
  ///
  /// In en, this message translates to:
  /// **'View Item'**
  String get itemForm409ViewItem;

  /// No description provided for @itemFormAddAttachment.
  ///
  /// In en, this message translates to:
  /// **'Add attachment'**
  String get itemFormAddAttachment;

  /// No description provided for @itemFormAddField.
  ///
  /// In en, this message translates to:
  /// **'Add field'**
  String get itemFormAddField;

  /// No description provided for @itemFormArchivedLabel.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get itemFormArchivedLabel;

  /// No description provided for @itemFormArchivedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hide this item from active inventory'**
  String get itemFormArchivedSubtitle;

  /// No description provided for @itemFormAssetIdHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. SN-00123'**
  String get itemFormAssetIdHint;

  /// No description provided for @itemFormAssetIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Asset ID'**
  String get itemFormAssetIdLabel;

  /// No description provided for @itemFormAttachmentsHelp.
  ///
  /// In en, this message translates to:
  /// **'Attachments open from the detail media sheet.'**
  String get itemFormAttachmentsHelp;

  /// No description provided for @itemFormBarcodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get itemFormBarcodeLabel;

  /// No description provided for @itemFormConditionLabel.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get itemFormConditionLabel;

  /// No description provided for @itemFormCoverageEndHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get itemFormCoverageEndHint;

  /// No description provided for @itemFormCoverageEndLabel.
  ///
  /// In en, this message translates to:
  /// **'Coverage End'**
  String get itemFormCoverageEndLabel;

  /// No description provided for @itemFormCoverageStartHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get itemFormCoverageStartHint;

  /// No description provided for @itemFormCoverageStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Coverage Start'**
  String get itemFormCoverageStartLabel;

  /// No description provided for @itemFormCustomFieldEditingSoon.
  ///
  /// In en, this message translates to:
  /// **'Custom field editing will appear here.'**
  String get itemFormCustomFieldEditingSoon;

  /// No description provided for @itemFormCustomFieldRemoved.
  ///
  /// In en, this message translates to:
  /// **'Custom field removed.'**
  String get itemFormCustomFieldRemoved;

  /// No description provided for @itemFormCustomFieldsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No custom fields yet.'**
  String get itemFormCustomFieldsEmpty;

  /// No description provided for @itemFormCustomFieldsSection.
  ///
  /// In en, this message translates to:
  /// **'Custom Fields'**
  String get itemFormCustomFieldsSection;

  /// No description provided for @itemFormCustomFieldUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get itemFormCustomFieldUndo;

  /// No description provided for @itemFormDateClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get itemFormDateClearTooltip;

  /// No description provided for @itemFormDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get itemFormDescriptionLabel;

  /// No description provided for @itemFormFieldDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get itemFormFieldDone;

  /// No description provided for @itemFormFieldNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Serial Number'**
  String get itemFormFieldNameHint;

  /// No description provided for @itemFormFieldNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Field name'**
  String get itemFormFieldNameLabel;

  /// No description provided for @itemFormFieldTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get itemFormFieldTypeLabel;

  /// No description provided for @itemFormFieldTypeNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get itemFormFieldTypeNumber;

  /// No description provided for @itemFormFieldTypeText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get itemFormFieldTypeText;

  /// No description provided for @itemFormFieldValueHintNumber.
  ///
  /// In en, this message translates to:
  /// **'0'**
  String get itemFormFieldValueHintNumber;

  /// No description provided for @itemFormFieldValueHintText.
  ///
  /// In en, this message translates to:
  /// **'Enter value'**
  String get itemFormFieldValueHintText;

  /// No description provided for @itemFormFieldValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get itemFormFieldValueLabel;

  /// No description provided for @itemFormInsuranceNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance Notes'**
  String get itemFormInsuranceNotesLabel;

  /// No description provided for @itemFormInsuranceProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance Provider'**
  String get itemFormInsuranceProviderLabel;

  /// No description provided for @itemFormInsuranceValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance Value'**
  String get itemFormInsuranceValueLabel;

  /// No description provided for @itemFormInsuredLabel.
  ///
  /// In en, this message translates to:
  /// **'Insured'**
  String get itemFormInsuredLabel;

  /// No description provided for @itemFormLifetimeWarrantyLabel.
  ///
  /// In en, this message translates to:
  /// **'Lifetime Warranty'**
  String get itemFormLifetimeWarrantyLabel;

  /// No description provided for @itemFormLoadError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load this item form.'**
  String get itemFormLoadError;

  /// No description provided for @itemFormLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading item form...'**
  String get itemFormLoading;

  /// No description provided for @itemFormLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get itemFormLocationLabel;

  /// No description provided for @itemFormLockedParentBanner.
  ///
  /// In en, this message translates to:
  /// **'Sub-item of: {parentItemName}'**
  String itemFormLockedParentBanner(String parentItemName);

  /// No description provided for @itemFormLowStockThresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Low-Stock Threshold'**
  String get itemFormLowStockThresholdLabel;

  /// No description provided for @itemFormManufacturerLabel.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get itemFormManufacturerLabel;

  /// No description provided for @itemFormModelNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Model Number'**
  String get itemFormModelNumberLabel;

  /// No description provided for @itemFormNoLocationSelected.
  ///
  /// In en, this message translates to:
  /// **'No location selected'**
  String get itemFormNoLocationSelected;

  /// No description provided for @itemFormNoTagsSelected.
  ///
  /// In en, this message translates to:
  /// **'No tags selected'**
  String get itemFormNoTagsSelected;

  /// No description provided for @itemFormNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get itemFormNotesLabel;

  /// No description provided for @itemFormParentItemClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove parent'**
  String get itemFormParentItemClearTooltip;

  /// No description provided for @itemFormParentItemHint.
  ///
  /// In en, this message translates to:
  /// **'No parent item'**
  String get itemFormParentItemHint;

  /// No description provided for @itemFormParentItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Parent Item'**
  String get itemFormParentItemLabel;

  /// No description provided for @itemFormParentItemTapHint.
  ///
  /// In en, this message translates to:
  /// **'tap to choose'**
  String get itemFormParentItemTapHint;

  /// No description provided for @itemFormParentSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items found.'**
  String get itemFormParentSearchEmpty;

  /// No description provided for @itemFormParentSearchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get itemFormParentSearchEmptyBody;

  /// No description provided for @itemFormParentSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items…'**
  String get itemFormParentSearchHint;

  /// No description provided for @itemFormPolicyNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Policy Number'**
  String get itemFormPolicyNumberLabel;

  /// No description provided for @itemFormPurchaseDateHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get itemFormPurchaseDateHint;

  /// No description provided for @itemFormPurchaseDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get itemFormPurchaseDateLabel;

  /// No description provided for @itemFormPurchaseFromLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase From'**
  String get itemFormPurchaseFromLabel;

  /// No description provided for @itemFormQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get itemFormQuantityLabel;

  /// No description provided for @itemFormSaveError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not save this item. Try again.'**
  String get itemFormSaveError;

  /// No description provided for @itemFormSaveRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get itemFormSaveRetry;

  /// No description provided for @itemFormSelectParentTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Parent Item'**
  String get itemFormSelectParentTitle;

  /// No description provided for @itemFormSerialNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Serial Number'**
  String get itemFormSerialNumberLabel;

  /// No description provided for @itemFormSoldDateHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get itemFormSoldDateHint;

  /// No description provided for @itemFormSoldDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Sold Date'**
  String get itemFormSoldDateLabel;

  /// No description provided for @itemFormSoldDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Sold Details'**
  String get itemFormSoldDetailsSection;

  /// No description provided for @itemFormSoldNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Any notes about the sale'**
  String get itemFormSoldNotesHint;

  /// No description provided for @itemFormSoldNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Sold Notes'**
  String get itemFormSoldNotesLabel;

  /// No description provided for @itemFormSoldPriceHint.
  ///
  /// In en, this message translates to:
  /// **'0.00'**
  String get itemFormSoldPriceHint;

  /// No description provided for @itemFormSoldPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Sold Price'**
  String get itemFormSoldPriceLabel;

  /// No description provided for @itemFormSoldToHint.
  ///
  /// In en, this message translates to:
  /// **'Buyer name or entity'**
  String get itemFormSoldToHint;

  /// No description provided for @itemFormSoldToLabel.
  ///
  /// In en, this message translates to:
  /// **'Sold To'**
  String get itemFormSoldToLabel;

  /// No description provided for @itemFormStatusSection.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get itemFormStatusSection;

  /// No description provided for @itemFormSyncChildLocationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sync child item locations'**
  String get itemFormSyncChildLocationsLabel;

  /// No description provided for @itemFormSyncChildLocationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update child items when this item\'s location changes'**
  String get itemFormSyncChildLocationsSubtitle;

  /// No description provided for @itemFormTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get itemFormTagsLabel;

  /// No description provided for @itemFormTitleCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Item'**
  String get itemFormTitleCreate;

  /// No description provided for @itemFormTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get itemFormTitleEdit;

  /// No description provided for @itemFormTypeConsumable.
  ///
  /// In en, this message translates to:
  /// **'Consumable'**
  String get itemFormTypeConsumable;

  /// No description provided for @itemFormTypeDurable.
  ///
  /// In en, this message translates to:
  /// **'Durable'**
  String get itemFormTypeDurable;

  /// No description provided for @itemFormTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Item Type'**
  String get itemFormTypeLabel;

  /// No description provided for @itemFormTypeNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get itemFormTypeNone;

  /// No description provided for @itemFormValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get itemFormValueLabel;

  /// No description provided for @itemFormWarrantyDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Warranty Details'**
  String get itemFormWarrantyDetailsLabel;

  /// No description provided for @itemFormWarrantyExpiresHint.
  ///
  /// In en, this message translates to:
  /// **'Select expiry date'**
  String get itemFormWarrantyExpiresHint;

  /// No description provided for @itemFormWarrantyExpiresLabel.
  ///
  /// In en, this message translates to:
  /// **'Warranty Expires'**
  String get itemFormWarrantyExpiresLabel;

  /// No description provided for @itemInformationSection.
  ///
  /// In en, this message translates to:
  /// **'Item Information'**
  String get itemInformationSection;

  /// No description provided for @itemInsuranceCoverageLabel.
  ///
  /// In en, this message translates to:
  /// **'Coverage: {value}'**
  String itemInsuranceCoverageLabel(String value);

  /// No description provided for @itemInsuranceProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'Provider: {value}'**
  String itemInsuranceProviderLabel(String value);

  /// No description provided for @itemLocationSection.
  ///
  /// In en, this message translates to:
  /// **'Item Location'**
  String get itemLocationSection;

  /// No description provided for @itemManufacturerLabel.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer: {value}'**
  String itemManufacturerLabel(String value);

  /// No description provided for @itemMediaMutationFailure.
  ///
  /// In en, this message translates to:
  /// **'Media changes failed. The saved item details are still visible.'**
  String get itemMediaMutationFailure;

  /// No description provided for @itemModelLabel.
  ///
  /// In en, this message translates to:
  /// **'Model: {value}'**
  String itemModelLabel(String value);

  /// No description provided for @itemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Item Name'**
  String get itemNameLabel;

  /// No description provided for @itemPartialMediaFailure.
  ///
  /// In en, this message translates to:
  /// **'The item was saved, but some media still needs attention.'**
  String get itemPartialMediaFailure;

  /// No description provided for @itemPhotosQueued.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 photo queued} other {{count} photos queued}}'**
  String itemPhotosQueued(int count);

  /// No description provided for @itemPhotosSection.
  ///
  /// In en, this message translates to:
  /// **'Item Photos'**
  String get itemPhotosSection;

  /// No description provided for @itemPurchaseFromLabel.
  ///
  /// In en, this message translates to:
  /// **'From: {value}'**
  String itemPurchaseFromLabel(String value);

  /// No description provided for @itemQrCardPrintButton.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get itemQrCardPrintButton;

  /// No description provided for @itemQuantityChip.
  ///
  /// In en, this message translates to:
  /// **'Qty {count}'**
  String itemQuantityChip(int count);

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// No description provided for @itemsAddCustomFieldFilter.
  ///
  /// In en, this message translates to:
  /// **'Add field filter'**
  String get itemsAddCustomFieldFilter;

  /// No description provided for @itemsAddFilterValue.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get itemsAddFilterValue;

  /// No description provided for @itemsAllShown.
  ///
  /// In en, this message translates to:
  /// **'All matching inventory items are shown'**
  String get itemsAllShown;

  /// No description provided for @itemsAppendError.
  ///
  /// In en, this message translates to:
  /// **'More inventory items could not load. The current results are still available.'**
  String get itemsAppendError;

  /// No description provided for @itemsApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Item Filters'**
  String get itemsApplyFilters;

  /// Message when no item matches the given asset ID.
  ///
  /// In en, this message translates to:
  /// **'No item found with asset ID #{id}'**
  String itemsAssetIdNotFound(String id);

  /// No description provided for @itemSaveFailure.
  ///
  /// In en, this message translates to:
  /// **'The item could not be saved. Your changes are still here.'**
  String get itemSaveFailure;

  /// No description provided for @itemsBulkActionTitle.
  ///
  /// In en, this message translates to:
  /// **'Bulk Edit Items'**
  String get itemsBulkActionTitle;

  /// No description provided for @itemsBulkAddTags.
  ///
  /// In en, this message translates to:
  /// **'Add Tags to Items'**
  String get itemsBulkAddTags;

  /// No description provided for @itemsBulkApply.
  ///
  /// In en, this message translates to:
  /// **'Apply Bulk Edit'**
  String get itemsBulkApply;

  /// No description provided for @itemsBulkChooseAction.
  ///
  /// In en, this message translates to:
  /// **'Choose Bulk Edit Action'**
  String get itemsBulkChooseAction;

  /// No description provided for @itemsBulkExportSelected.
  ///
  /// In en, this message translates to:
  /// **'Export selected'**
  String get itemsBulkExportSelected;

  /// No description provided for @itemsBulkFailure.
  ///
  /// In en, this message translates to:
  /// **'Bulk edit could not be completed.'**
  String get itemsBulkFailure;

  /// No description provided for @itemsBulkPartialSuccess.
  ///
  /// In en, this message translates to:
  /// **'{updatedCount, plural, =0 {Bulk edit completed with errors} =1 {1 item updated with some errors} other {{updatedCount} items updated with some errors}}'**
  String itemsBulkPartialSuccess(int updatedCount);

  /// No description provided for @itemsBulkRemoveTags.
  ///
  /// In en, this message translates to:
  /// **'Remove Tags from Items'**
  String get itemsBulkRemoveTags;

  /// No description provided for @itemsBulkSetField.
  ///
  /// In en, this message translates to:
  /// **'Set Custom Field'**
  String get itemsBulkSetField;

  /// No description provided for @itemsBulkSetLocation.
  ///
  /// In en, this message translates to:
  /// **'Set Item Location'**
  String get itemsBulkSetLocation;

  /// No description provided for @itemsBulkSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Applying bulk edit...'**
  String get itemsBulkSubmitting;

  /// No description provided for @itemsBulkSuccess.
  ///
  /// In en, this message translates to:
  /// **'{updatedCount, plural, =0 {No items were updated} =1 {1 item updated successfully} other {{updatedCount} items updated successfully}}'**
  String itemsBulkSuccess(int updatedCount);

  /// No description provided for @itemsClearAllFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get itemsClearAllFilters;

  /// No description provided for @itemsClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear Item Search'**
  String get itemsClearSearch;

  /// No description provided for @itemsClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear Item Selection'**
  String get itemsClearSelection;

  /// No description provided for @itemsCustomFieldName.
  ///
  /// In en, this message translates to:
  /// **'Custom field'**
  String get itemsCustomFieldName;

  /// No description provided for @itemsCustomFieldValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get itemsCustomFieldValue;

  /// No description provided for @itemsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Inventory items will appear here after they are added.'**
  String get itemsEmptyBody;

  /// No description provided for @itemsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No inventory yet'**
  String get itemsEmptyTitle;

  /// No description provided for @itemSerialLabel.
  ///
  /// In en, this message translates to:
  /// **'Serial: {value}'**
  String itemSerialLabel(String value);

  /// No description provided for @itemsError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load your inventory. Check the connection and try again.'**
  String get itemsError;

  /// No description provided for @itemsExcludeSelectedTags.
  ///
  /// In en, this message translates to:
  /// **'Exclude selected tags'**
  String get itemsExcludeSelectedTags;

  /// Button label for exporting items as a CSV file.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get itemsExportCsv;

  /// Error message shown when export fails.
  ///
  /// In en, this message translates to:
  /// **'Export failed. Check your connection and try again.'**
  String get itemsExportError;

  /// Section label inside the items filter sheet for assigned-module chips
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get itemsFilterAssignedModulesLabel;

  /// Section label inside the items filter sheet for the catalog chips
  ///
  /// In en, this message translates to:
  /// **'Item types'**
  String get itemsFilterItemTypesLabel;

  /// No description provided for @itemsFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply Item Filters'**
  String get itemsFilterTitle;

  /// No description provided for @itemsFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open Item Filters'**
  String get itemsFilterTooltip;

  /// No description provided for @itemShareTooltip.
  ///
  /// In en, this message translates to:
  /// **'Share Item'**
  String get itemShareTooltip;

  /// No description provided for @itemsHasPhotos.
  ///
  /// In en, this message translates to:
  /// **'Has Photos'**
  String get itemsHasPhotos;

  /// Button label for importing a CSV file of items.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get itemsImportCsv;

  /// Error message shown when import fails.
  ///
  /// In en, this message translates to:
  /// **'Import failed. Check CSV format and try again.'**
  String get itemsImportError;

  /// In-progress label shown while importing items.
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get itemsImporting;

  /// Success message after importing items.
  ///
  /// In en, this message translates to:
  /// **'Import complete — {count} items added'**
  String itemsImportSuccess(int count);

  /// No description provided for @itemsIncludeArchived.
  ///
  /// In en, this message translates to:
  /// **'Include Archived Items'**
  String get itemsIncludeArchived;

  /// No description provided for @itemsInvalidId.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid ID before adding this filter.'**
  String get itemsInvalidId;

  /// No description provided for @itemsInventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get itemsInventoryTitle;

  /// No description provided for @itemsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your inventory...'**
  String get itemsLoading;

  /// No description provided for @itemsLoadingMore.
  ///
  /// In en, this message translates to:
  /// **'Loading more inventory items...'**
  String get itemsLoadingMore;

  /// No description provided for @itemsLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More Items'**
  String get itemsLoadMore;

  /// No description provided for @itemsLocationChipPrefix.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get itemsLocationChipPrefix;

  /// No description provided for @itemsLocationIdsLabel.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get itemsLocationIdsLabel;

  /// No description provided for @itemsNoLocation.
  ///
  /// In en, this message translates to:
  /// **'No location'**
  String get itemsNoLocation;

  /// No description provided for @itemsNoLocations.
  ///
  /// In en, this message translates to:
  /// **'No locations selected'**
  String get itemsNoLocations;

  /// No description provided for @itemsNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try changing the search, filters, or sorting to see more inventory.'**
  String get itemsNoResultsBody;

  /// Title shown when the items list returns no rows.
  ///
  /// In en, this message translates to:
  /// **'No matching inventory items'**
  String get itemsNoResultsTitle;

  /// No description provided for @itemsNoTags.
  ///
  /// In en, this message translates to:
  /// **'No tags'**
  String get itemsNoTags;

  /// No description provided for @itemsNoValue.
  ///
  /// In en, this message translates to:
  /// **'No value'**
  String get itemsNoValue;

  /// No description provided for @itemsPerPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Items Per Page'**
  String get itemsPerPageLabel;

  /// No description provided for @itemsPerPageValue.
  ///
  /// In en, this message translates to:
  /// **'{count} per page'**
  String itemsPerPageValue(int count);

  /// No description provided for @itemsPhotoFilterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get itemsPhotoFilterAny;

  /// No description provided for @itemsPhotoFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Has Photos'**
  String get itemsPhotoFilterLabel;

  /// No description provided for @itemsPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Search, filters, and inventory lists will appear here after the items phase.'**
  String get itemsPlaceholderBody;

  /// No description provided for @itemsPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Items Coming Next'**
  String get itemsPlaceholderTitle;

  /// No description provided for @itemsQuantityFieldHelper.
  ///
  /// In en, this message translates to:
  /// **'Set Custom Field only supports quantity in Phase 5.'**
  String get itemsQuantityFieldHelper;

  /// No description provided for @itemsQuantityFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get itemsQuantityFieldLabel;

  /// No description provided for @itemsQuantityValue.
  ///
  /// In en, this message translates to:
  /// **'Quantity: {count}'**
  String itemsQuantityValue(int count);

  /// No description provided for @itemsQueryError.
  ///
  /// In en, this message translates to:
  /// **'Inventory results could not refresh. The current results are still available.'**
  String get itemsQueryError;

  /// No description provided for @itemsRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing inventory'**
  String get itemsRefreshing;

  /// No description provided for @itemsRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload Inventory'**
  String get itemsRetry;

  /// No description provided for @itemsRetryLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Retry Loading More Items'**
  String get itemsRetryLoadMore;

  /// No description provided for @itemsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items, tags, locations'**
  String get itemsSearchHint;

  /// Search tip: asset ID lookup.
  ///
  /// In en, this message translates to:
  /// **'Start with # to jump directly to an item by asset ID — e.g. #ABC-001'**
  String get itemsSearchTipsAssetId;

  /// Search tip: filter usage.
  ///
  /// In en, this message translates to:
  /// **'Tap the filter icon to narrow by location, category, or tag'**
  String get itemsSearchTipsFilter;

  /// Search tip: keyword search.
  ///
  /// In en, this message translates to:
  /// **'Type any word to search by name, notes, or description'**
  String get itemsSearchTipsKeyword;

  /// Title of the search tips dialog or sheet.
  ///
  /// In en, this message translates to:
  /// **'Search Tips'**
  String get itemsSearchTipsTitle;

  /// No description provided for @itemsSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No items selected} =1 {1 item selected} other {{count} items selected}}'**
  String itemsSelectedCount(int count);

  /// No description provided for @itemsShownCount.
  ///
  /// In en, this message translates to:
  /// **'{shownCount} of {totalCount} items shown'**
  String itemsShownCount(int shownCount, int totalCount);

  /// No description provided for @itemsSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get itemsSortName;

  /// No description provided for @itemsSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest Items'**
  String get itemsSortNewest;

  /// No description provided for @itemsSortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort Inventory Results'**
  String get itemsSortTooltip;

  /// No description provided for @itemsSortUpdated.
  ///
  /// In en, this message translates to:
  /// **'Recently Updated'**
  String get itemsSortUpdated;

  /// No description provided for @itemsSortValueHigh.
  ///
  /// In en, this message translates to:
  /// **'Value: High to Low'**
  String get itemsSortValueHigh;

  /// No description provided for @itemsSortValueLow.
  ///
  /// In en, this message translates to:
  /// **'Value: Low to High'**
  String get itemsSortValueLow;

  /// Table column header: item category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get itemsTableColCategory;

  /// Table column header: item condition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get itemsTableColCondition;

  /// Table column header: item location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get itemsTableColLocation;

  /// Table column header: item name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get itemsTableColName;

  /// Table column header: item monetary value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get itemsTableColValue;

  /// No description provided for @itemsTagChipPrefix.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get itemsTagChipPrefix;

  /// No description provided for @itemsTagIdsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get itemsTagIdsLabel;

  /// No description provided for @itemsTaxonomyFiltersUpdated.
  ///
  /// In en, this message translates to:
  /// **'Some saved taxonomy filters were removed because they no longer exist.'**
  String get itemsTaxonomyFiltersUpdated;

  /// Tooltip/label for switching to grid view.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get itemsViewToggleGrid;

  /// Tooltip/label for switching to table view.
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get itemsViewToggleTable;

  /// No description provided for @itemsWithoutPhotos.
  ///
  /// In en, this message translates to:
  /// **'Without Photos'**
  String get itemsWithoutPhotos;

  /// No description provided for @itemTagsSection.
  ///
  /// In en, this message translates to:
  /// **'Item Tags'**
  String get itemTagsSection;

  /// No description provided for @itemUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated {dateTime}'**
  String itemUpdatedAt(String dateTime);

  /// No description provided for @itemValidationLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a location before saving this item.'**
  String get itemValidationLocationRequired;

  /// No description provided for @itemValidationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an item name before saving.'**
  String get itemValidationNameRequired;

  /// No description provided for @itemValidationQuantityRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity before saving this item.'**
  String get itemValidationQuantityRequired;

  /// No description provided for @itemValidationValueRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a value before saving this item.'**
  String get itemValidationValueRequired;

  /// No description provided for @itemValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Value: {value}'**
  String itemValueLabel(String value);

  /// No description provided for @keepMeSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Keep me signed in'**
  String get keepMeSignedIn;

  /// No description provided for @labelMakerDialogDescription.
  ///
  /// In en, this message translates to:
  /// **'Preview the label, then download or print.'**
  String get labelMakerDialogDescription;

  /// No description provided for @labelMakerDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Print label'**
  String get labelMakerDialogTitle;

  /// No description provided for @labelMakerDownloadAction.
  ///
  /// In en, this message translates to:
  /// **'Download PNG'**
  String get labelMakerDownloadAction;

  /// No description provided for @labelMakerDownloadError.
  ///
  /// In en, this message translates to:
  /// **'Could not save label.'**
  String get labelMakerDownloadError;

  /// No description provided for @labelMakerDownloadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Label saved.'**
  String get labelMakerDownloadSuccess;

  /// No description provided for @labelMakerLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load label.'**
  String get labelMakerLoadError;

  /// No description provided for @labelMakerLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading label…'**
  String get labelMakerLoading;

  /// No description provided for @labelMakerPrintAction.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get labelMakerPrintAction;

  /// No description provided for @labelMakerServerPrintAction.
  ///
  /// In en, this message translates to:
  /// **'Send to printer'**
  String get labelMakerServerPrintAction;

  /// No description provided for @labelMakerServerPrintError.
  ///
  /// In en, this message translates to:
  /// **'Could not send to printer.'**
  String get labelMakerServerPrintError;

  /// No description provided for @labelMakerServerPrintSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sent to printer.'**
  String get labelMakerServerPrintSuccess;

  /// No description provided for @labelTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get labelTabLabel;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @lendingBorrowerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Borrower Name'**
  String get lendingBorrowerNameLabel;

  /// No description provided for @lendingBorrowerNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a borrower name before saving.'**
  String get lendingBorrowerNameRequired;

  /// No description provided for @lendingDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete Lending Record'**
  String get lendingDeleteAction;

  /// No description provided for @lendingDeleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete Lending Record'**
  String get lendingDeleteConfirmAction;

  /// No description provided for @lendingDeleteDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Delete the lending record for {borrowerName}? This cannot be undone.'**
  String lendingDeleteDialogBody(String borrowerName);

  /// No description provided for @lendingDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Lending Record'**
  String get lendingDeleteDialogTitle;

  /// No description provided for @lendingDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not delete this lending record. Try again.'**
  String get lendingDeleteError;

  /// No description provided for @lendingEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Track who has borrowed this item. Tap Lend Item to record a loan.'**
  String get lendingEmptyBody;

  /// No description provided for @lendingEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No lending records yet'**
  String get lendingEmptyTitle;

  /// No description provided for @lendingExpectedReturnLabel.
  ///
  /// In en, this message translates to:
  /// **'Expected Return Date'**
  String get lendingExpectedReturnLabel;

  /// No description provided for @lendingLendAction.
  ///
  /// In en, this message translates to:
  /// **'Lend Item'**
  String get lendingLendAction;

  /// No description provided for @lendingLentDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Lend Date'**
  String get lendingLentDateLabel;

  /// No description provided for @lendingLentDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a lend date before saving.'**
  String get lendingLentDateRequired;

  /// No description provided for @lendingLoadError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load lending records. Check the connection and try again.'**
  String get lendingLoadError;

  /// No description provided for @lendingMarkReturnedAction.
  ///
  /// In en, this message translates to:
  /// **'Mark as Returned'**
  String get lendingMarkReturnedAction;

  /// No description provided for @lendingNoActiveLoans.
  ///
  /// In en, this message translates to:
  /// **'No active loans'**
  String get lendingNoActiveLoans;

  /// No description provided for @lendingNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No lending history'**
  String get lendingNoHistory;

  /// No description provided for @lendingNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get lendingNotesLabel;

  /// No description provided for @lendingReloadAction.
  ///
  /// In en, this message translates to:
  /// **'Reload Lending'**
  String get lendingReloadAction;

  /// No description provided for @lendingReturnError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not mark this item as returned. Try again.'**
  String get lendingReturnError;

  /// No description provided for @lendingReturnSuccess.
  ///
  /// In en, this message translates to:
  /// **'Marked as returned.'**
  String get lendingReturnSuccess;

  /// No description provided for @lendingSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save Lending'**
  String get lendingSaveAction;

  /// No description provided for @lendingSaveError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not save this lending record. Review the fields and try again.'**
  String get lendingSaveError;

  /// No description provided for @lendingSectionActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get lendingSectionActive;

  /// No description provided for @lendingSectionHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get lendingSectionHistory;

  /// No description provided for @lendingSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Lend This Item'**
  String get lendingSheetTitle;

  /// No description provided for @lendingStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get lendingStatusActive;

  /// No description provided for @lendingStatusReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get lendingStatusReturned;

  /// No description provided for @lifetimeWarrantyLabel.
  ///
  /// In en, this message translates to:
  /// **'Lifetime Warranty ✓'**
  String get lifetimeWarrantyLabel;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @locationBreadcrumbLabel.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get locationBreadcrumbLabel;

  /// No description provided for @locationBulkCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get locationBulkCancel;

  /// No description provided for @locationBulkDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {Delete 1 item?} other {Delete {count} items?}}'**
  String locationBulkDeleteConfirm(int count);

  /// No description provided for @locationBulkDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes the selected items.'**
  String get locationBulkDeleteDescription;

  /// No description provided for @locationBulkDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 item processed} other {{count} items processed}}'**
  String locationBulkDone(int count);

  /// No description provided for @locationBulkDuplicateApply.
  ///
  /// In en, this message translates to:
  /// **'Duplicate {count} items'**
  String locationBulkDuplicateApply(int count);

  /// No description provided for @locationBulkDuplicateCountLabel.
  ///
  /// In en, this message translates to:
  /// **'How many copies per item?'**
  String get locationBulkDuplicateCountLabel;

  /// No description provided for @locationBulkDuplicateDefaultSuffix.
  ///
  /// In en, this message translates to:
  /// **' (Copy)'**
  String get locationBulkDuplicateDefaultSuffix;

  /// No description provided for @locationBulkDuplicateSuffixLabel.
  ///
  /// In en, this message translates to:
  /// **'Name suffix (optional)'**
  String get locationBulkDuplicateSuffixLabel;

  /// No description provided for @locationBulkDuplicateTitle.
  ///
  /// In en, this message translates to:
  /// **'Duplicate items'**
  String get locationBulkDuplicateTitle;

  /// No description provided for @locationBulkFailed.
  ///
  /// In en, this message translates to:
  /// **'Bulk action could not be completed.'**
  String get locationBulkFailed;

  /// No description provided for @locationBulkMaintenanceApply.
  ///
  /// In en, this message translates to:
  /// **'Apply to {count} items'**
  String locationBulkMaintenanceApply(int count);

  /// No description provided for @locationBulkMaintenanceCost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get locationBulkMaintenanceCost;

  /// No description provided for @locationBulkMaintenanceName.
  ///
  /// In en, this message translates to:
  /// **'Task name'**
  String get locationBulkMaintenanceName;

  /// No description provided for @locationBulkMaintenanceNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get locationBulkMaintenanceNotes;

  /// No description provided for @locationBulkMaintenanceScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled date'**
  String get locationBulkMaintenanceScheduled;

  /// No description provided for @locationBulkMaintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Create maintenance entry'**
  String get locationBulkMaintenanceTitle;

  /// No description provided for @locationBulkPartial.
  ///
  /// In en, this message translates to:
  /// **'{done} succeeded, {failed} failed'**
  String locationBulkPartial(int done, int failed);

  /// No description provided for @locationBulkProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String locationBulkProgressLabel(int done, int total);

  /// No description provided for @locationFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get locationFilterTooltip;

  /// No description provided for @locationItemCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No items} =1 {1 item} other {{count} items}}'**
  String locationItemCountLabel(int count);

  /// No description provided for @locationLabelAction.
  ///
  /// In en, this message translates to:
  /// **'Print location label'**
  String get locationLabelAction;

  /// No description provided for @locationLabelDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Location label'**
  String get locationLabelDialogTitle;

  /// No description provided for @locationLabelPrintAction.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get locationLabelPrintAction;

  /// No description provided for @locationLabelShareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get locationLabelShareAction;

  /// No description provided for @locations.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get locations;

  /// No description provided for @locationsAddMarker.
  ///
  /// In en, this message translates to:
  /// **'Add Marker'**
  String get locationsAddMarker;

  /// FAB tooltip on the locations screen
  ///
  /// In en, this message translates to:
  /// **'Add Location'**
  String get locationsAddTooltip;

  /// Shown when the location catalog endpoint returns no entries
  ///
  /// In en, this message translates to:
  /// **'Catalog unavailable'**
  String get locationsCatalogEmptyHint;

  /// Reset label for clearing the catalog filter
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get locationsCatalogFilterAllLabel;

  /// Tooltip / a11y label on the item-type filter chips
  ///
  /// In en, this message translates to:
  /// **'Filter by item type'**
  String get locationsCatalogFilterItemTypesLabel;

  /// Tooltip / a11y label on the assigned-module filter chips
  ///
  /// In en, this message translates to:
  /// **'Filter by module'**
  String get locationsCatalogFilterModulesLabel;

  /// Section label above the item-type chip row in the catalog filter
  ///
  /// In en, this message translates to:
  /// **'What this location stores'**
  String get locationsCatalogStoresLabel;

  /// No description provided for @locationsCatalogTypeFoodHeader.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get locationsCatalogTypeFoodHeader;

  /// No description provided for @locationsCatalogTypeOtherHeader.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get locationsCatalogTypeOtherHeader;

  /// No description provided for @locationsCatalogTypeSuppliesHeader.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get locationsCatalogTypeSuppliesHeader;

  /// Section label above the assigned-module chip row in the catalog filter
  ///
  /// In en, this message translates to:
  /// **'Used by modules'**
  String get locationsCatalogUsedByLabel;

  /// No description provided for @locationsCollapseAll.
  ///
  /// In en, this message translates to:
  /// **'Collapse All'**
  String get locationsCollapseAll;

  /// No description provided for @locationsDeleteFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Delete Floor Plan'**
  String get locationsDeleteFloorPlan;

  /// No description provided for @locationsDeleteFloorPlanBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete the floor plan image and all markers.'**
  String get locationsDeleteFloorPlanBody;

  /// No description provided for @locationsDeleteFloorPlanConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get locationsDeleteFloorPlanConfirm;

  /// No description provided for @locationsDeleteFloorPlanDismiss.
  ///
  /// In en, this message translates to:
  /// **'Keep Floor Plan'**
  String get locationsDeleteFloorPlanDismiss;

  /// No description provided for @locationsDeleteFloorPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete floor plan?'**
  String get locationsDeleteFloorPlanTitle;

  /// No description provided for @locationSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items at this location'**
  String get locationSearchHint;

  /// No description provided for @locationsExpandAll.
  ///
  /// In en, this message translates to:
  /// **'Expand All'**
  String get locationsExpandAll;

  /// No description provided for @locationsFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Floor Plan'**
  String get locationsFloorPlan;

  /// No description provided for @locationsFloorPlanEmpty.
  ///
  /// In en, this message translates to:
  /// **'No floor plan yet'**
  String get locationsFloorPlanEmpty;

  /// No description provided for @locationsFloorPlanEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Upload an image to map where items live in this location.'**
  String get locationsFloorPlanEmptyBody;

  /// No description provided for @locationsFloorPlanFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Floor Plan'**
  String get locationsFloorPlanFallbackTitle;

  /// No description provided for @locationsFloorPlanLoadError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load the floor plan. Check the connection and try again.'**
  String get locationsFloorPlanLoadError;

  /// No description provided for @locationsFloorPlanSaveError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not save marker changes. Try again.'**
  String get locationsFloorPlanSaveError;

  /// No description provided for @locationsFloorPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'{locationName} — Floor Plan'**
  String locationsFloorPlanTitle(String locationName);

  /// No description provided for @locationsFloorPlanUploadError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not upload the floor plan. Check the connection and try again.'**
  String get locationsFloorPlanUploadError;

  /// No description provided for @locationsItemSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items match your search — try a different term.'**
  String get locationsItemSearchEmpty;

  /// No description provided for @locationsItemSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items...'**
  String get locationsItemSearchHint;

  /// No description provided for @locationsItemSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Item'**
  String get locationsItemSearchTitle;

  /// Full-screen error message on the locations screen
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load locations. Check the connection and try again.'**
  String get locationsLoadError;

  /// Loading view message on the locations screen
  ///
  /// In en, this message translates to:
  /// **'Loading locations...'**
  String get locationsLoading;

  /// No description provided for @locationsMarkerPlacementHint.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere on the floor plan to place a marker.'**
  String get locationsMarkerPlacementHint;

  /// No description provided for @locationsModule.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get locationsModule;

  /// No description provided for @locationsMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get locationsMoreOptions;

  /// No description provided for @locationSortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get locationSortTooltip;

  /// Background error snackbar message on the locations screen
  ///
  /// In en, this message translates to:
  /// **'Failed to refresh locations. Check your connection.'**
  String get locationsRefreshError;

  /// Retry button label on the locations error view
  ///
  /// In en, this message translates to:
  /// **'Reload Locations'**
  String get locationsReloadAction;

  /// No description provided for @locationsRemoveMarkerBody.
  ///
  /// In en, this message translates to:
  /// **'This will remove the \"{itemName}\" marker from the floor plan.'**
  String locationsRemoveMarkerBody(String itemName);

  /// No description provided for @locationsRemoveMarkerConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get locationsRemoveMarkerConfirm;

  /// No description provided for @locationsRemoveMarkerDismiss.
  ///
  /// In en, this message translates to:
  /// **'Keep Marker'**
  String get locationsRemoveMarkerDismiss;

  /// No description provided for @locationsRemoveMarkerTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove marker?'**
  String get locationsRemoveMarkerTitle;

  /// No description provided for @locationsShowItems.
  ///
  /// In en, this message translates to:
  /// **'Show Items'**
  String get locationsShowItems;

  /// No description provided for @locationsUploadFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Upload Floor Plan'**
  String get locationsUploadFloorPlan;

  /// No description provided for @locationViewToggleGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get locationViewToggleGrid;

  /// No description provided for @locationViewToggleTable.
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get locationViewToggleTable;

  /// No description provided for @loginBackendError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not sign you in. Check your details and try again.'**
  String get loginBackendError;

  /// No description provided for @loginBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your Hoomi server. Your data stays where you host it.'**
  String get loginBody;

  /// No description provided for @loginEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get loginEmailInvalid;

  /// No description provided for @loginEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get loginEmailRequired;

  /// No description provided for @loginHeading.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginHeading;

  /// No description provided for @loginPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get loginPasswordRequired;

  /// No description provided for @maintenanceAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add Maintenance'**
  String get maintenanceAddAction;

  /// No description provided for @maintenanceCompletedToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed'**
  String get maintenanceCompletedToggleLabel;

  /// No description provided for @maintenanceCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get maintenanceCostLabel;

  /// No description provided for @maintenanceDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete Maintenance'**
  String get maintenanceDeleteAction;

  /// No description provided for @maintenanceDeleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete Maintenance'**
  String get maintenanceDeleteConfirmAction;

  /// No description provided for @maintenanceDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{name} will be permanently removed.'**
  String maintenanceDeleteConfirmBody(String name);

  /// No description provided for @maintenanceDeleteConfirmCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep Entry'**
  String get maintenanceDeleteConfirmCancel;

  /// No description provided for @maintenanceDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete maintenance entry?'**
  String get maintenanceDeleteConfirmTitle;

  /// No description provided for @maintenanceDeleteDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Delete {maintenanceName}? This record will be permanently removed.'**
  String maintenanceDeleteDialogBody(String maintenanceName);

  /// No description provided for @maintenanceDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Maintenance'**
  String get maintenanceDeleteDialogTitle;

  /// No description provided for @maintenanceDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Entry deleted'**
  String get maintenanceDeletedSnackbar;

  /// No description provided for @maintenanceDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not delete this maintenance record. Try again.'**
  String get maintenanceDeleteError;

  /// No description provided for @maintenanceDeleteErrorSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Could not delete entry. Try again.'**
  String get maintenanceDeleteErrorSnackbar;

  /// No description provided for @maintenanceEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit Maintenance'**
  String get maintenanceEditAction;

  /// No description provided for @maintenanceEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Schedule and track maintenance for this item. Tap Add Maintenance to get started.'**
  String get maintenanceEmptyBody;

  /// No description provided for @maintenanceEmptyCompletedBody.
  ///
  /// In en, this message translates to:
  /// **'Entries marked complete will appear here.'**
  String get maintenanceEmptyCompletedBody;

  /// No description provided for @maintenanceEmptyCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'No completed maintenance'**
  String get maintenanceEmptyCompletedTitle;

  /// No description provided for @maintenanceEmptyScheduledBody.
  ///
  /// In en, this message translates to:
  /// **'Add maintenance tasks from an item\'s detail screen.'**
  String get maintenanceEmptyScheduledBody;

  /// No description provided for @maintenanceEmptyScheduledTitle.
  ///
  /// In en, this message translates to:
  /// **'No scheduled maintenance'**
  String get maintenanceEmptyScheduledTitle;

  /// No description provided for @maintenanceEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No maintenance records yet'**
  String get maintenanceEmptyTitle;

  /// No description provided for @maintenanceHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance History'**
  String get maintenanceHistoryTitle;

  /// No description provided for @maintenanceLoadError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load maintenance records. Check the connection and try again.'**
  String get maintenanceLoadError;

  /// No description provided for @maintenanceMarkCompleteAction.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed'**
  String get maintenanceMarkCompleteAction;

  /// No description provided for @maintenanceMarkCompleteError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not update this record. Try again.'**
  String get maintenanceMarkCompleteError;

  /// No description provided for @maintenanceMarkCompleteErrorSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Could not mark complete. Try again.'**
  String get maintenanceMarkCompleteErrorSnackbar;

  /// No description provided for @maintenanceMarkCompleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Marked as completed.'**
  String get maintenanceMarkCompleteSuccess;

  /// No description provided for @maintenanceMarkedCompleteSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Marked as complete'**
  String get maintenanceMarkedCompleteSnackbar;

  /// No description provided for @maintenanceModule.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get maintenanceModule;

  /// No description provided for @maintenanceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Name'**
  String get maintenanceNameLabel;

  /// No description provided for @maintenanceNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a maintenance name before saving.'**
  String get maintenanceNameRequired;

  /// No description provided for @maintenanceNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get maintenanceNotesLabel;

  /// No description provided for @maintenanceReloadAction.
  ///
  /// In en, this message translates to:
  /// **'Reload Maintenance'**
  String get maintenanceReloadAction;

  /// No description provided for @maintenanceSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save Maintenance'**
  String get maintenanceSaveAction;

  /// No description provided for @maintenanceSaveError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not save this maintenance record. Review the fields and try again.'**
  String get maintenanceSaveError;

  /// No description provided for @maintenanceScheduledDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Date'**
  String get maintenanceScheduledDateLabel;

  /// No description provided for @maintenanceSheetTitleCreate.
  ///
  /// In en, this message translates to:
  /// **'Add Maintenance Record'**
  String get maintenanceSheetTitleCreate;

  /// No description provided for @maintenanceSheetTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Maintenance Record'**
  String get maintenanceSheetTitleEdit;

  /// No description provided for @maintenanceStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get maintenanceStatusCompleted;

  /// No description provided for @maintenanceStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get maintenanceStatusPending;

  /// No description provided for @maintenanceStatusScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get maintenanceStatusScheduled;

  /// No description provided for @maintenanceTabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get maintenanceTabCompleted;

  /// No description provided for @maintenanceTabScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get maintenanceTabScheduled;

  /// No description provided for @markConsumed.
  ///
  /// In en, this message translates to:
  /// **'Mark Consumed'**
  String get markConsumed;

  /// No description provided for @mcpConfigAccessAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get mcpConfigAccessAdmin;

  /// No description provided for @mcpConfigAccessLevel.
  ///
  /// In en, this message translates to:
  /// **'Access Level'**
  String get mcpConfigAccessLevel;

  /// No description provided for @mcpConfigAccessRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get mcpConfigAccessRead;

  /// No description provided for @mcpConfigAccessWrite.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get mcpConfigAccessWrite;

  /// No description provided for @mcpConfigAdminOperations.
  ///
  /// In en, this message translates to:
  /// **'Allow Admin Operations'**
  String get mcpConfigAdminOperations;

  /// No description provided for @mcpConfigEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable MCP'**
  String get mcpConfigEnabled;

  /// No description provided for @mcpConfigLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load MCP configuration.'**
  String get mcpConfigLoadError;

  /// No description provided for @mcpConfigSaved.
  ///
  /// In en, this message translates to:
  /// **'MCP configuration saved'**
  String get mcpConfigSaved;

  /// Phase 118
  ///
  /// In en, this message translates to:
  /// **'MCP Configuration'**
  String get mcpConfigTitle;

  /// No description provided for @mealPlanAddToShoppingButton.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {Add 1 recipe to shopping list} other {Add {count} recipes to shopping list}}'**
  String mealPlanAddToShoppingButton(int count);

  /// Failure message when a meal cannot be assigned.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add the meal. Try again.'**
  String get mealPlanAssignFailure;

  /// Confirmation after a meal is assigned.
  ///
  /// In en, this message translates to:
  /// **'Meal added to the plan.'**
  String get mealPlanAssignSuccess;

  /// Explanation of the bulk add-to-shopping-list behavior.
  ///
  /// In en, this message translates to:
  /// **'Choose a date range. Each recipe is added once.'**
  String get mealPlanBulkBody;

  /// No description provided for @mealPlanBulkDone.
  ///
  /// In en, this message translates to:
  /// **'Added {count} recipe(s) ({created} items, {skipped} skipped)'**
  String mealPlanBulkDone(int count, int created, int skipped);

  /// Additional warning when one or more recipe requests fail.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 recipe could not be added.} other {{count} recipes could not be added.}}'**
  String mealPlanBulkFailed(int count);

  /// No description provided for @mealPlanBulkProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total}'**
  String mealPlanBulkProgress(int done, int total);

  /// Title of the bulk add-to-shopping-list section.
  ///
  /// In en, this message translates to:
  /// **'Add planned recipes to a list'**
  String get mealPlanBulkTitle;

  /// Heading above controls for assigning a meal.
  ///
  /// In en, this message translates to:
  /// **'Add Meal'**
  String get mealPlanDaySheetAddMeal;

  /// Action that assigns the selected recipe and meal slot.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get mealPlanDaySheetAssign;

  /// Accessibility route name for the day details bottom sheet.
  ///
  /// In en, this message translates to:
  /// **'Meal plan day'**
  String get mealPlanDaySheetRouteName;

  /// Supporting text in the meal-plan day sheet.
  ///
  /// In en, this message translates to:
  /// **'Review the day or assign another recipe.'**
  String get mealPlanDaySheetSubtitle;

  /// Message when the selected range contains no planned recipes.
  ///
  /// In en, this message translates to:
  /// **'No meals in range.'**
  String get mealPlanEmptyInRange;

  /// Screen-reader label for the meal-slot color legend.
  ///
  /// In en, this message translates to:
  /// **'Meal types'**
  String get mealPlanLegendTitle;

  /// Explanation shown when the current meal-plan month fails to load.
  ///
  /// In en, this message translates to:
  /// **'The calendar is still available. Check your connection and try again.'**
  String get mealPlanLoadErrorBody;

  /// Title shown when the current meal-plan month fails to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this month'**
  String get mealPlanLoadErrorTitle;

  /// Screen-reader label while the meal plan month is loading.
  ///
  /// In en, this message translates to:
  /// **'Loading meal plan'**
  String get mealPlanLoading;

  /// Title of the day sheet for the selected localized date.
  ///
  /// In en, this message translates to:
  /// **'Meals for {date}'**
  String mealPlanMealsForDate(String date);

  /// Label for the meal-slot selector.
  ///
  /// In en, this message translates to:
  /// **'Meal type'**
  String get mealPlanMealTypeLabel;

  /// Compact count for additional meals hidden from a calendar cell.
  ///
  /// In en, this message translates to:
  /// **'+{count}'**
  String mealPlanMoreMealsShort(int count);

  /// Tooltip for moving to the next month.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get mealPlanNextMonth;

  /// Message when no shopping list can receive planned recipes.
  ///
  /// In en, this message translates to:
  /// **'Create a shopping list first.'**
  String get mealPlanNoActiveList;

  /// Empty state when the selected day has no meals.
  ///
  /// In en, this message translates to:
  /// **'No meals are planned for this day.'**
  String get mealPlanNoMealsForDay;

  /// Empty-state title when a month has no planned meals.
  ///
  /// In en, this message translates to:
  /// **'No meals planned this month'**
  String get mealPlanNoMealsThisMonth;

  /// Empty-state guidance when a month has no planned meals.
  ///
  /// In en, this message translates to:
  /// **'Select a day in the calendar to add your first meal.'**
  String get mealPlanNoMealsThisMonthBody;

  /// Message when no recipes exist to assign.
  ///
  /// In en, this message translates to:
  /// **'Create a recipe before adding it to the meal plan.'**
  String get mealPlanNoRecipes;

  /// Notes field label on the meal plan day sheet
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get mealPlanNotesLabel;

  /// Tooltip for choosing the bulk-action end date.
  ///
  /// In en, this message translates to:
  /// **'Choose end date'**
  String get mealPlanPickEndDate;

  /// Tooltip for choosing the bulk-action start date.
  ///
  /// In en, this message translates to:
  /// **'Choose start date'**
  String get mealPlanPickStartDate;

  /// Heading above meals already assigned to a day.
  ///
  /// In en, this message translates to:
  /// **'Planned meals'**
  String get mealPlanPlannedMeals;

  /// Tooltip for moving to the previous month.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get mealPlanPreviousMonth;

  /// Label for the start of the meal-plan date range.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get mealPlanRangeFrom;

  /// Label for the end of the meal-plan date range.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get mealPlanRangeTo;

  /// Label for the recipe selector.
  ///
  /// In en, this message translates to:
  /// **'Recipe'**
  String get mealPlanRecipeLabel;

  /// Validation message when no recipe is selected.
  ///
  /// In en, this message translates to:
  /// **'Select a recipe.'**
  String get mealPlanRecipeRequired;

  /// Count of unique recipes in the selected date range.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 recipe in this range} other {{count} recipes in this range}}'**
  String mealPlanRecipesInRange(int count);

  /// Message when recipes fail to load in the day sheet.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load recipes. Check your connection and try again.'**
  String get mealPlanRecipesLoadFailure;

  /// Message while recipes are loading in the day sheet.
  ///
  /// In en, this message translates to:
  /// **'Loading recipes…'**
  String get mealPlanRecipesLoading;

  /// Destructive action that removes a planned meal.
  ///
  /// In en, this message translates to:
  /// **'Remove meal'**
  String get mealPlanRemoveAction;

  /// Confirmation text naming the recipe to remove.
  ///
  /// In en, this message translates to:
  /// **'Remove {recipeName} from this day?'**
  String mealPlanRemoveBody(String recipeName);

  /// Failure message when a planned meal cannot be removed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t remove the meal. Try again.'**
  String get mealPlanRemoveFailure;

  /// Confirmation after a planned meal is removed.
  ///
  /// In en, this message translates to:
  /// **'Meal removed from the plan.'**
  String get mealPlanRemoveSuccess;

  /// Title of the confirmation dialog for removing a planned meal.
  ///
  /// In en, this message translates to:
  /// **'Remove planned meal?'**
  String get mealPlanRemoveTitle;

  /// Tooltip for removing a named planned recipe.
  ///
  /// In en, this message translates to:
  /// **'Remove {recipeName}'**
  String mealPlanRemoveTooltip(String recipeName);

  /// Retry action for meal-plan loading failures.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get mealPlanRetry;

  /// Supporting text below the meal plan title.
  ///
  /// In en, this message translates to:
  /// **'Plan meals by day, then move the recipes you need to a shopping list.'**
  String get mealPlanSubtitle;

  /// Title of the meal plan calendar screen.
  ///
  /// In en, this message translates to:
  /// **'Meal Plan'**
  String get mealPlanTitle;

  /// Action that returns the calendar to today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get mealPlanToday;

  /// No description provided for @mealSlotBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealSlotBreakfast;

  /// No description provided for @mealSlotDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealSlotDinner;

  /// No description provided for @mealSlotLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealSlotLunch;

  /// No description provided for @mealSlotSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get mealSlotSnack;

  /// No description provided for @memberRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove Member'**
  String get memberRemove;

  /// No description provided for @memberRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'This member will lose access to the collection.'**
  String get memberRemoveBody;

  /// No description provided for @memberRemoveCancel.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get memberRemoveCancel;

  /// No description provided for @memberRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove Member'**
  String get memberRemoveConfirm;

  /// No description provided for @memberRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String memberRemoveTitle(String name);

  /// No description provided for @membersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No members yet.'**
  String get membersEmpty;

  /// No description provided for @membersEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Invite someone using the Invitations screen.'**
  String get membersEmptyHint;

  /// Recoverable error shown when the member list fails to load.
  ///
  /// In en, this message translates to:
  /// **'Members could not be loaded. Pull down to retry.'**
  String get membersLoadError;

  /// No description provided for @membersSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search members...'**
  String get membersSearchHint;

  /// No description provided for @membersTile.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get membersTile;

  /// No description provided for @membersTitle.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get membersTitle;

  /// No description provided for @modulePlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'This module route is ready now. Its full workflow will arrive in a later phase.'**
  String get modulePlaceholderBody;

  /// No description provided for @modulePlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Module Coming Next'**
  String get modulePlaceholderTitle;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// Tags module label in navigation destinations
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get navTags;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordLabel;

  /// No description provided for @newToHoomi.
  ///
  /// In en, this message translates to:
  /// **'New to Hoomi?'**
  String get newToHoomi;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @noAttachments.
  ///
  /// In en, this message translates to:
  /// **'No attachments'**
  String get noAttachments;

  /// No description provided for @noCustomFields.
  ///
  /// In en, this message translates to:
  /// **'No custom fields'**
  String get noCustomFields;

  /// No description provided for @noDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get noDate;

  /// No description provided for @noItemPhotosYet.
  ///
  /// In en, this message translates to:
  /// **'No item photos yet'**
  String get noItemPhotosYet;

  /// No description provided for @noMaintenanceHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Maintenance records for this item will appear here.'**
  String get noMaintenanceHistoryBody;

  /// No description provided for @noMaintenanceHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'No maintenance history yet'**
  String get noMaintenanceHistoryTitle;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No Results'**
  String get noResults;

  /// No description provided for @noSubItems.
  ///
  /// In en, this message translates to:
  /// **'No sub-items'**
  String get noSubItems;

  /// No description provided for @notesAttachmentsSection.
  ///
  /// In en, this message translates to:
  /// **'Notes & Attachments'**
  String get notesAttachmentsSection;

  /// Tooltip for notification bell icon button
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifBell;

  /// No description provided for @notifDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete notification. Try again.'**
  String get notifDeleteError;

  /// No description provided for @notifEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet. Check back later.'**
  String get notifEmptyBody;

  /// No description provided for @notifEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get notifEmptyTitle;

  /// No description provided for @notificationChannelsEmailDigest.
  ///
  /// In en, this message translates to:
  /// **'Email Digest'**
  String get notificationChannelsEmailDigest;

  /// No description provided for @notificationChannelsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load channel settings.'**
  String get notificationChannelsLoadError;

  /// No description provided for @notificationChannelsPushEnabled.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get notificationChannelsPushEnabled;

  /// No description provided for @notificationChannelsQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet Hours'**
  String get notificationChannelsQuietHours;

  /// No description provided for @notificationChannelsQuietHoursEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get notificationChannelsQuietHoursEnd;

  /// No description provided for @notificationChannelsQuietHoursOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get notificationChannelsQuietHoursOff;

  /// No description provided for @notificationChannelsQuietHoursStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get notificationChannelsQuietHoursStart;

  /// No description provided for @notificationChannelsSaved.
  ///
  /// In en, this message translates to:
  /// **'Channel settings saved'**
  String get notificationChannelsSaved;

  /// Phase 118
  ///
  /// In en, this message translates to:
  /// **'Notification Channels'**
  String get notificationChannelsTitle;

  /// No description provided for @notificationLogExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get notificationLogExportCsv;

  /// No description provided for @notificationLogRetried.
  ///
  /// In en, this message translates to:
  /// **'Retried {count} notifications'**
  String notificationLogRetried(int count);

  /// No description provided for @notificationLogRetryFailed.
  ///
  /// In en, this message translates to:
  /// **'Retry Failed'**
  String get notificationLogRetryFailed;

  /// No description provided for @notificationsModule.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsModule;

  /// No description provided for @notificationsToggleDescription.
  ///
  /// In en, this message translates to:
  /// **'Receive alerts for maintenance, updates, and activity.'**
  String get notificationsToggleDescription;

  /// No description provided for @notificationsToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get notificationsToggleLabel;

  /// No description provided for @notifierCreate.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get notifierCreate;

  /// No description provided for @notifierCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New Notifier'**
  String get notifierCreateTitle;

  /// No description provided for @notifierDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get notifierDelete;

  /// No description provided for @notifierEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Notifier'**
  String get notifierEditTitle;

  /// No description provided for @notifierIsActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get notifierIsActive;

  /// No description provided for @notifierName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get notifierName;

  /// No description provided for @notifierSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get notifierSave;

  /// No description provided for @notifiersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No webhook notifiers yet.'**
  String get notifiersEmpty;

  /// No description provided for @notifiersEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap + to add a notifier.'**
  String get notifiersEmptyHint;

  /// Recoverable error shown when webhook notifiers fail to load.
  ///
  /// In en, this message translates to:
  /// **'Webhook notifiers could not be loaded. Pull down to retry.'**
  String get notifiersLoadError;

  /// No description provided for @notifiersTile.
  ///
  /// In en, this message translates to:
  /// **'Webhook Notifiers'**
  String get notifiersTile;

  /// No description provided for @notifiersTitle.
  ///
  /// In en, this message translates to:
  /// **'Webhook Notifiers'**
  String get notifiersTitle;

  /// No description provided for @notifierTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Test failed.'**
  String get notifierTestFailed;

  /// No description provided for @notifierTestSuccess.
  ///
  /// In en, this message translates to:
  /// **'Test notification sent.'**
  String get notifierTestSuccess;

  /// No description provided for @notifierUrl.
  ///
  /// In en, this message translates to:
  /// **'Shoutrrr URL'**
  String get notifierUrl;

  /// No description provided for @notifierUrlHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. ntfy://topic'**
  String get notifierUrlHint;

  /// No description provided for @notifLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load notifications. Pull to refresh.'**
  String get notifLoadError;

  /// No description provided for @notifMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notifMarkAllRead;

  /// No description provided for @notifMarkAllReadError.
  ///
  /// In en, this message translates to:
  /// **'Could not mark all as read. Try again.'**
  String get notifMarkAllReadError;

  /// No description provided for @notifPrefEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email notifications'**
  String get notifPrefEmailLabel;

  /// No description provided for @notifPreferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Preferences'**
  String get notifPreferencesTitle;

  /// No description provided for @notifPrefInAppLabel.
  ///
  /// In en, this message translates to:
  /// **'In-app notifications'**
  String get notifPrefInAppLabel;

  /// No description provided for @notifPrefPushLabel.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get notifPrefPushLabel;

  /// No description provided for @notifScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifScreenTitle;

  /// No description provided for @nullFieldPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get nullFieldPlaceholder;

  /// No description provided for @ocrFailureSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read receipt — fill fields manually.'**
  String get ocrFailureSnackbar;

  /// No description provided for @ocrSuccessBannerDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get ocrSuccessBannerDismiss;

  /// No description provided for @ocrSuccessBannerText.
  ///
  /// In en, this message translates to:
  /// **'Receipt scanned — fields pre-filled.'**
  String get ocrSuccessBannerText;

  /// No description provided for @ocrSuccessBannerUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get ocrSuccessBannerUndo;

  /// No description provided for @onboardingCommonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingCommonBack;

  /// No description provided for @onboardingCommonFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get onboardingCommonFinish;

  /// No description provided for @onboardingCommonNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingCommonNext;

  /// No description provided for @onboardingStepCurrencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used for prices and reports.'**
  String get onboardingStepCurrencySubtitle;

  /// No description provided for @onboardingStepCurrencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your currency'**
  String get onboardingStepCurrencyTitle;

  /// No description provided for @onboardingStepDashboardBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ll pick widgets based on what you chose.'**
  String get onboardingStepDashboardBody;

  /// No description provided for @onboardingStepDashboardCta.
  ///
  /// In en, this message translates to:
  /// **'Use defaults'**
  String get onboardingStepDashboardCta;

  /// No description provided for @onboardingStepDashboardSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingStepDashboardSkip;

  /// No description provided for @onboardingStepDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your dashboard'**
  String get onboardingStepDashboardTitle;

  /// No description provided for @onboardingStepLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll translate the whole app.'**
  String get onboardingStepLanguageSubtitle;

  /// No description provided for @onboardingStepLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get onboardingStepLanguageTitle;

  /// No description provided for @onboardingStepModulesClear.
  ///
  /// In en, this message translates to:
  /// **'Clear optional'**
  String get onboardingStepModulesClear;

  /// No description provided for @onboardingStepModulesCoreLocked.
  ///
  /// In en, this message translates to:
  /// **'Always on'**
  String get onboardingStepModulesCoreLocked;

  /// No description provided for @onboardingStepModulesCount.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} picked'**
  String onboardingStepModulesCount(int n, int total);

  /// No description provided for @onboardingStepModulesSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select optional'**
  String get onboardingStepModulesSelectAll;

  /// No description provided for @onboardingStepModulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn off anything you don\'t need — change anytime.'**
  String get onboardingStepModulesSubtitle;

  /// No description provided for @onboardingStepModulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick what you\'ll track'**
  String get onboardingStepModulesTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Your home, organized your way.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingWelcomeCta.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingWelcomeCta;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Hoomi'**
  String get onboardingWelcomeTitle;

  /// No description provided for @openModuleDrawer.
  ///
  /// In en, this message translates to:
  /// **'Open Module Drawer'**
  String get openModuleDrawer;

  /// No description provided for @openSourceLicensesLabel.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get openSourceLicensesLabel;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// No description provided for @pantryBatchDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get pantryBatchDeleteAction;

  /// No description provided for @pantryBatchDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'This stock batch will be removed permanently.'**
  String get pantryBatchDeleteDescription;

  /// No description provided for @pantryBatchDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Batch deleted'**
  String get pantryBatchDeleteSuccess;

  /// No description provided for @pantryBatchDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete batch?'**
  String get pantryBatchDeleteTitle;

  /// No description provided for @pantryBatchEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get pantryBatchEditAction;

  /// No description provided for @pantryBatchesClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get pantryBatchesClearFilters;

  /// Empty state body for the batch list screens
  ///
  /// In en, this message translates to:
  /// **'Add a batch to track stock and expiry.'**
  String get pantryBatchesEmptyBody;

  /// Empty state CTA button on the batch list screens
  ///
  /// In en, this message translates to:
  /// **'Add first batch'**
  String get pantryBatchesEmptyCta;

  /// Empty state title for the batch list screens
  ///
  /// In en, this message translates to:
  /// **'No batches yet'**
  String get pantryBatchesEmptyTitle;

  /// Error state for the batch list screens
  ///
  /// In en, this message translates to:
  /// **'Could not load batches.'**
  String get pantryBatchesError;

  /// No description provided for @pantryBatchesFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get pantryBatchesFilterActive;

  /// No description provided for @pantryBatchesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get pantryBatchesFilterAll;

  /// No description provided for @pantryBatchesFilterConsumed.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get pantryBatchesFilterConsumed;

  /// No description provided for @pantryBatchesFilterExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get pantryBatchesFilterExpired;

  /// No description provided for @pantryBatchesFilterExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon'**
  String get pantryBatchesFilterExpiringSoon;

  /// Loading state for the batch list screens
  ///
  /// In en, this message translates to:
  /// **'Loading batches...'**
  String get pantryBatchesLoading;

  /// No description provided for @pantryBatchesNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Change the search or filters to see more batches.'**
  String get pantryBatchesNoResultsBody;

  /// No description provided for @pantryBatchesNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching batches'**
  String get pantryBatchesNoResultsTitle;

  /// No description provided for @pantryBatchesQuantityValue.
  ///
  /// In en, this message translates to:
  /// **'Quantity: {quantity}'**
  String pantryBatchesQuantityValue(String quantity);

  /// No description provided for @pantryBatchesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search batches, lots, manufacturers, or notes'**
  String get pantryBatchesSearchHint;

  /// Number of visible batches compared with the loaded total
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total}'**
  String pantryBatchesShowingCount(int shown, int total);

  /// No description provided for @pantryBatchesSortApply.
  ///
  /// In en, this message translates to:
  /// **'Apply sort'**
  String get pantryBatchesSortApply;

  /// No description provided for @pantryBatchesSortAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get pantryBatchesSortAscending;

  /// No description provided for @pantryBatchesSortButton.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get pantryBatchesSortButton;

  /// No description provided for @pantryBatchesSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort batches by'**
  String get pantryBatchesSortBy;

  /// No description provided for @pantryBatchesSortDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get pantryBatchesSortDescending;

  /// No description provided for @pantryBatchesSummaryActive.
  ///
  /// In en, this message translates to:
  /// **'Active batches'**
  String get pantryBatchesSummaryActive;

  /// No description provided for @pantryBatchesSummaryExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired batches'**
  String get pantryBatchesSummaryExpired;

  /// No description provided for @pantryBatchesSummaryExpiring.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon'**
  String get pantryBatchesSummaryExpiring;

  /// No description provided for @pantryBatchesSummaryTotal.
  ///
  /// In en, this message translates to:
  /// **'Total batches'**
  String get pantryBatchesSummaryTotal;

  /// Title for the food and supplies batch list screens
  ///
  /// In en, this message translates to:
  /// **'Batches'**
  String get pantryBatchesTitle;

  /// No description provided for @pantryBatchesViewGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get pantryBatchesViewGrid;

  /// No description provided for @pantryBatchesViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get pantryBatchesViewList;

  /// No description provided for @pantryBatchesViewTable.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get pantryBatchesViewTable;

  /// Expiry date field label on the food batch form sheet
  ///
  /// In en, this message translates to:
  /// **'Expiry date (optional)'**
  String get pantryBatchExpiryDateLabel;

  /// Placeholder shown when no expiry date has been picked
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get pantryBatchExpiryDateNotSet;

  /// No description provided for @pantryBatchFormAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add restock'**
  String get pantryBatchFormAddTitle;

  /// No description provided for @pantryBatchFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit stock batch'**
  String get pantryBatchFormEditTitle;

  /// Lot number label on batch rows
  ///
  /// In en, this message translates to:
  /// **'Lot'**
  String get pantryBatchLotLabel;

  /// Manufacturer label on batch rows
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get pantryBatchManufacturerLabel;

  /// No description provided for @pantryBatchNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get pantryBatchNotesLabel;

  /// Batch number field label on the batch form sheet
  ///
  /// In en, this message translates to:
  /// **'Batch number'**
  String get pantryBatchNumberLabel;

  /// No description provided for @pantryBatchPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price'**
  String get pantryBatchPriceInvalid;

  /// Price label on batch rows
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get pantryBatchPriceLabel;

  /// No description provided for @pantryBatchPurchaseDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase date (optional)'**
  String get pantryBatchPurchaseDateLabel;

  /// No description provided for @pantryBatchPurchaseDateNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get pantryBatchPurchaseDateNotSet;

  /// No description provided for @pantryBatchPurchasedOn.
  ///
  /// In en, this message translates to:
  /// **'Purchased on {date}'**
  String pantryBatchPurchasedOn(String date);

  /// No description provided for @pantryBatchQtyLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get pantryBatchQtyLabel;

  /// No description provided for @pantryBatchQtyMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'Quantity must be greater than zero'**
  String get pantryBatchQtyMustBePositive;

  /// No description provided for @pantryBatchQtyRequired.
  ///
  /// In en, this message translates to:
  /// **'Quantity is required'**
  String get pantryBatchQtyRequired;

  /// No description provided for @pantryBatchUpdated.
  ///
  /// In en, this message translates to:
  /// **'Batch updated'**
  String get pantryBatchUpdated;

  /// No description provided for @pantryCategoriesClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get pantryCategoriesClearSearch;

  /// No description provided for @pantryCategoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get pantryCategoriesEmpty;

  /// No description provided for @pantryCategoriesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Create a category to organise your supplies.'**
  String get pantryCategoriesEmptyBody;

  /// No description provided for @pantryCategoriesError.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories. Please try again.'**
  String get pantryCategoriesError;

  /// No description provided for @pantryCategoriesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading categories…'**
  String get pantryCategoriesLoading;

  /// No description provided for @pantryCategoriesNoResults.
  ///
  /// In en, this message translates to:
  /// **'No categories match \"{query}\"'**
  String pantryCategoriesNoResults(String query);

  /// No description provided for @pantryCategoriesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get pantryCategoriesSearchHint;

  /// No description provided for @pantryCategoriesSortByName.
  ///
  /// In en, this message translates to:
  /// **'Sort by name'**
  String get pantryCategoriesSortByName;

  /// No description provided for @pantryCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Supply categories'**
  String get pantryCategoriesTitle;

  /// No description provided for @pantryCategoryDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed. Items in this category will become uncategorised.'**
  String pantryCategoryDeleteDescription(String name);

  /// No description provided for @pantryCategoryDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Category deleted'**
  String get pantryCategoryDeleteSuccess;

  /// No description provided for @pantryCategoryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete category?'**
  String get pantryCategoryDeleteTitle;

  /// No description provided for @pantryCategoryEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get pantryCategoryEdit;

  /// Empty state for pantry expiry widget
  ///
  /// In en, this message translates to:
  /// **'No items expiring soon'**
  String get pantryExpiryEmpty;

  /// Title for food expiry widget
  ///
  /// In en, this message translates to:
  /// **'Expiring Soon'**
  String get pantryExpiryWidgetTitle;

  /// No description provided for @pantryModule.
  ///
  /// In en, this message translates to:
  /// **'Pantry'**
  String get pantryModule;

  /// Section header for pantry snapshot on dashboard
  ///
  /// In en, this message translates to:
  /// **'Pantry Snapshot'**
  String get pantrySnapshotTitle;

  /// No description provided for @pantrySuppliesActiveFilters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 active filter} other{{count} active filters}}'**
  String pantrySuppliesActiveFilters(int count);

  /// No description provided for @pantrySuppliesBatchesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a batch to track quantities, prices, lots, and manufacturers.'**
  String get pantrySuppliesBatchesEmptyBody;

  /// No description provided for @pantrySuppliesBatchesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No supply batches yet'**
  String get pantrySuppliesBatchesEmptyTitle;

  /// No description provided for @pantrySuppliesBatchesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get pantrySuppliesBatchesFilterAll;

  /// No description provided for @pantrySuppliesBatchesFilterPriced.
  ///
  /// In en, this message translates to:
  /// **'With price'**
  String get pantrySuppliesBatchesFilterPriced;

  /// No description provided for @pantrySuppliesBatchesFilterUnpriced.
  ///
  /// In en, this message translates to:
  /// **'Without price'**
  String get pantrySuppliesBatchesFilterUnpriced;

  /// No description provided for @pantrySuppliesBatchesFilterWithLot.
  ///
  /// In en, this message translates to:
  /// **'With lot number'**
  String get pantrySuppliesBatchesFilterWithLot;

  /// No description provided for @pantrySuppliesBatchesFilterWithManufacturer.
  ///
  /// In en, this message translates to:
  /// **'With manufacturer'**
  String get pantrySuppliesBatchesFilterWithManufacturer;

  /// No description provided for @pantrySuppliesBatchesSummaryPriced.
  ///
  /// In en, this message translates to:
  /// **'Priced batches'**
  String get pantrySuppliesBatchesSummaryPriced;

  /// No description provided for @pantrySuppliesBatchesSummaryTotal.
  ///
  /// In en, this message translates to:
  /// **'Total batches'**
  String get pantrySuppliesBatchesSummaryTotal;

  /// No description provided for @pantrySuppliesBatchesSummaryWithLot.
  ///
  /// In en, this message translates to:
  /// **'With lot number'**
  String get pantrySuppliesBatchesSummaryWithLot;

  /// No description provided for @pantrySuppliesBatchesSummaryWithManufacturer.
  ///
  /// In en, this message translates to:
  /// **'With manufacturer'**
  String get pantrySuppliesBatchesSummaryWithManufacturer;

  /// No description provided for @pantrySuppliesBatchSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name}, quantity {quantity}'**
  String pantrySuppliesBatchSemantics(String name, String quantity);

  /// No description provided for @pantrySuppliesBatchUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed batch'**
  String get pantrySuppliesBatchUnnamed;

  /// No description provided for @pantrySuppliesCategoriesAction.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get pantrySuppliesCategoriesAction;

  /// No description provided for @pantrySuppliesCategoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No categories} =1{1 category} other{{count} categories}}'**
  String pantrySuppliesCategoriesCount(int count);

  /// No description provided for @pantrySuppliesCategoriesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get pantrySuppliesCategoriesFilterAll;

  /// No description provided for @pantrySuppliesCategoriesFilteredEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories match these filters'**
  String get pantrySuppliesCategoriesFilteredEmpty;

  /// No description provided for @pantrySuppliesCategoriesFilteredEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try another search or change the description filter.'**
  String get pantrySuppliesCategoriesFilteredEmptyBody;

  /// No description provided for @pantrySuppliesCategoriesFiltersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter categories'**
  String get pantrySuppliesCategoriesFiltersTooltip;

  /// No description provided for @pantrySuppliesCategoriesFilterWithDescription.
  ///
  /// In en, this message translates to:
  /// **'With description'**
  String get pantrySuppliesCategoriesFilterWithDescription;

  /// No description provided for @pantrySuppliesCategoriesFilterWithoutDescription.
  ///
  /// In en, this message translates to:
  /// **'Without description'**
  String get pantrySuppliesCategoriesFilterWithoutDescription;

  /// No description provided for @pantrySuppliesCategoriesRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh categories'**
  String get pantrySuppliesCategoriesRefresh;

  /// No description provided for @pantrySuppliesCategoriesSortAscending.
  ///
  /// In en, this message translates to:
  /// **'Sort A to Z'**
  String get pantrySuppliesCategoriesSortAscending;

  /// No description provided for @pantrySuppliesCategoriesSortDescending.
  ///
  /// In en, this message translates to:
  /// **'Sort Z to A'**
  String get pantrySuppliesCategoriesSortDescending;

  /// No description provided for @pantrySuppliesCategoriesViewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change category view'**
  String get pantrySuppliesCategoriesViewTooltip;

  /// No description provided for @pantrySuppliesCategoryCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Category added'**
  String get pantrySuppliesCategoryCreateSuccess;

  /// No description provided for @pantrySuppliesCategoryDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the category. Try again.'**
  String get pantrySuppliesCategoryDeleteError;

  /// No description provided for @pantrySuppliesCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get pantrySuppliesCategoryLabel;

  /// No description provided for @pantrySuppliesCategoryNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a category name.'**
  String get pantrySuppliesCategoryNameRequired;

  /// No description provided for @pantrySuppliesCategoryNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get pantrySuppliesCategoryNoDescription;

  /// No description provided for @pantrySuppliesCategorySaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the category. Try again.'**
  String get pantrySuppliesCategorySaveError;

  /// No description provided for @pantrySuppliesCategoryUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Category updated'**
  String get pantrySuppliesCategoryUpdateSuccess;

  /// No description provided for @pantrySuppliesClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get pantrySuppliesClearFilters;

  /// No description provided for @pantrySuppliesClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear supply search'**
  String get pantrySuppliesClearSearch;

  /// No description provided for @pantrySuppliesConsumeCta.
  ///
  /// In en, this message translates to:
  /// **'Consume'**
  String get pantrySuppliesConsumeCta;

  /// No description provided for @pantrySuppliesConsumeError.
  ///
  /// In en, this message translates to:
  /// **'Could not consume stock'**
  String get pantrySuppliesConsumeError;

  /// No description provided for @pantrySuppliesConsumeQtyLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get pantrySuppliesConsumeQtyLabel;

  /// No description provided for @pantrySuppliesConsumeQtyRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid quantity'**
  String get pantrySuppliesConsumeQtyRequired;

  /// No description provided for @pantrySuppliesConsumeQtyTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Quantity exceeds available stock'**
  String get pantrySuppliesConsumeQtyTooLarge;

  /// No description provided for @pantrySuppliesConsumeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Stock consumed'**
  String get pantrySuppliesConsumeSuccess;

  /// No description provided for @pantrySuppliesCreateBatchSection.
  ///
  /// In en, this message translates to:
  /// **'Add initial stock (optional)'**
  String get pantrySuppliesCreateBatchSection;

  /// No description provided for @pantrySuppliesCreateCta.
  ///
  /// In en, this message translates to:
  /// **'Add supply'**
  String get pantrySuppliesCreateCta;

  /// No description provided for @pantrySuppliesCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not save supply. Please try again.'**
  String get pantrySuppliesCreateError;

  /// No description provided for @pantrySuppliesCreateItemSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Name the item and add the details that help identify it.'**
  String get pantrySuppliesCreateItemSectionBody;

  /// No description provided for @pantrySuppliesCreateItemSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Supply details'**
  String get pantrySuppliesCreateItemSectionTitle;

  /// No description provided for @pantrySuppliesCreateNotesSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Add purchasing, usage, or storage details for your household.'**
  String get pantrySuppliesCreateNotesSectionBody;

  /// No description provided for @pantrySuppliesCreateNotesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get pantrySuppliesCreateNotesSectionTitle;

  /// No description provided for @pantrySuppliesCreateStockHint.
  ///
  /// In en, this message translates to:
  /// **'Stock is added from the item detail screen after you create it.'**
  String get pantrySuppliesCreateStockHint;

  /// No description provided for @pantrySuppliesCreateStockSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock is managed separately'**
  String get pantrySuppliesCreateStockSectionTitle;

  /// No description provided for @pantrySuppliesCreateStorageSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Choose where the item belongs and when low-stock warnings should appear.'**
  String get pantrySuppliesCreateStorageSectionBody;

  /// No description provided for @pantrySuppliesCreateStorageSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Storage and tracking'**
  String get pantrySuppliesCreateStorageSectionTitle;

  /// No description provided for @pantrySuppliesCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Supply item added'**
  String get pantrySuppliesCreateSuccess;

  /// No description provided for @pantrySuppliesCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New supply'**
  String get pantrySuppliesCreateTitle;

  /// No description provided for @pantrySuppliesDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the supply item. Try again.'**
  String get pantrySuppliesDeleteError;

  /// No description provided for @pantrySuppliesDeleteItemDescription.
  ///
  /// In en, this message translates to:
  /// **'This will remove the item and all its stock history. This cannot be undone.'**
  String get pantrySuppliesDeleteItemDescription;

  /// No description provided for @pantrySuppliesDeleteItemMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete item'**
  String get pantrySuppliesDeleteItemMenu;

  /// No description provided for @pantrySuppliesDeleteItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete supply item?'**
  String get pantrySuppliesDeleteItemTitle;

  /// No description provided for @pantrySuppliesDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Supply item deleted'**
  String get pantrySuppliesDeleteSuccess;

  /// No description provided for @pantrySuppliesDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get pantrySuppliesDescriptionLabel;

  /// No description provided for @pantrySuppliesDetailAddBatch.
  ///
  /// In en, this message translates to:
  /// **'Add restock'**
  String get pantrySuppliesDetailAddBatch;

  /// No description provided for @pantrySuppliesDetailBatchesSection.
  ///
  /// In en, this message translates to:
  /// **'Stock batches'**
  String get pantrySuppliesDetailBatchesSection;

  /// No description provided for @pantrySuppliesDetailError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this supply. Please try again.'**
  String get pantrySuppliesDetailError;

  /// No description provided for @pantrySuppliesDetailGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get pantrySuppliesDetailGoBack;

  /// No description provided for @pantrySuppliesDetailLastConsumed.
  ///
  /// In en, this message translates to:
  /// **'Last consumed'**
  String get pantrySuppliesDetailLastConsumed;

  /// No description provided for @pantrySuppliesDetailLastRestocked.
  ///
  /// In en, this message translates to:
  /// **'Last restocked'**
  String get pantrySuppliesDetailLastRestocked;

  /// No description provided for @pantrySuppliesDetailLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading supply details…'**
  String get pantrySuppliesDetailLoading;

  /// No description provided for @pantrySuppliesDetailNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get pantrySuppliesDetailNever;

  /// No description provided for @pantrySuppliesDetailNoBatches.
  ///
  /// In en, this message translates to:
  /// **'No stock batches recorded.'**
  String get pantrySuppliesDetailNoBatches;

  /// No description provided for @pantrySuppliesDetailNoLocation.
  ///
  /// In en, this message translates to:
  /// **'No location'**
  String get pantrySuppliesDetailNoLocation;

  /// No description provided for @pantrySuppliesDetailNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes'**
  String get pantrySuppliesDetailNoNotes;

  /// No description provided for @pantrySuppliesDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Supply not found'**
  String get pantrySuppliesDetailNotFound;

  /// No description provided for @pantrySuppliesDetailNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This item may have been deleted.'**
  String get pantrySuppliesDetailNotFoundBody;

  /// No description provided for @pantrySuppliesDetailRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refreshing supply details'**
  String get pantrySuppliesDetailRefresh;

  /// No description provided for @pantrySuppliesDetailStockActionsSection.
  ///
  /// In en, this message translates to:
  /// **'Stock actions'**
  String get pantrySuppliesDetailStockActionsSection;

  /// No description provided for @pantrySuppliesDetailStockThreshold.
  ///
  /// In en, this message translates to:
  /// **'Alert below {threshold} {unit}'**
  String pantrySuppliesDetailStockThreshold(int threshold, String unit);

  /// No description provided for @pantrySuppliesDetailTotalBatches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No batches} =1{1 batch} other{{count} batches}}'**
  String pantrySuppliesDetailTotalBatches(int count);

  /// No description provided for @pantrySuppliesEditItemMenu.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get pantrySuppliesEditItemMenu;

  /// No description provided for @pantrySuppliesEditItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit supply'**
  String get pantrySuppliesEditItemTitle;

  /// No description provided for @pantrySuppliesEditSuccess.
  ///
  /// In en, this message translates to:
  /// **'Supply item updated'**
  String get pantrySuppliesEditSuccess;

  /// No description provided for @pantrySuppliesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No supplies yet'**
  String get pantrySuppliesEmpty;

  /// No description provided for @pantrySuppliesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add your first supply item to start tracking stock.'**
  String get pantrySuppliesEmptyBody;

  /// No description provided for @pantrySuppliesError.
  ///
  /// In en, this message translates to:
  /// **'Could not load supplies. Please try again.'**
  String get pantrySuppliesError;

  /// No description provided for @pantrySuppliesExpiryLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get pantrySuppliesExpiryLabel;

  /// No description provided for @pantrySuppliesFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get pantrySuppliesFilterApply;

  /// No description provided for @pantrySuppliesFilterApplyError.
  ///
  /// In en, this message translates to:
  /// **'Filters could not be applied. Try again.'**
  String get pantrySuppliesFilterApplyError;

  /// No description provided for @pantrySuppliesFilterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get pantrySuppliesFilterCategory;

  /// No description provided for @pantrySuppliesFilterClearError.
  ///
  /// In en, this message translates to:
  /// **'Search was cleared, but filters could not be reset.'**
  String get pantrySuppliesFilterClearError;

  /// No description provided for @pantrySuppliesFilteredEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items match your filters'**
  String get pantrySuppliesFilteredEmpty;

  /// No description provided for @pantrySuppliesFilteredEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try clearing filters or adjusting your search.'**
  String get pantrySuppliesFilteredEmptyBody;

  /// No description provided for @pantrySuppliesFilterLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get pantrySuppliesFilterLocation;

  /// No description provided for @pantrySuppliesFilterLowStockOnly.
  ///
  /// In en, this message translates to:
  /// **'Low stock only'**
  String get pantrySuppliesFilterLowStockOnly;

  /// No description provided for @pantrySuppliesFilterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get pantrySuppliesFilterReset;

  /// No description provided for @pantrySuppliesFilterSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get pantrySuppliesFilterSortBy;

  /// No description provided for @pantrySuppliesFilterSortCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get pantrySuppliesFilterSortCategory;

  /// No description provided for @pantrySuppliesFilterSortExpiry.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get pantrySuppliesFilterSortExpiry;

  /// No description provided for @pantrySuppliesFilterSortLastRestocked.
  ///
  /// In en, this message translates to:
  /// **'Last restocked'**
  String get pantrySuppliesFilterSortLastRestocked;

  /// No description provided for @pantrySuppliesFilterSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get pantrySuppliesFilterSortName;

  /// No description provided for @pantrySuppliesFilterSortPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get pantrySuppliesFilterSortPrice;

  /// No description provided for @pantrySuppliesFilterSortQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get pantrySuppliesFilterSortQuantity;

  /// No description provided for @pantrySuppliesFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get pantrySuppliesFilterTitle;

  /// No description provided for @pantrySuppliesFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter supplies'**
  String get pantrySuppliesFilterTooltip;

  /// No description provided for @pantrySuppliesIconOption.
  ///
  /// In en, this message translates to:
  /// **'Icon option {index}'**
  String pantrySuppliesIconOption(int index);

  /// No description provided for @pantrySuppliesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading supplies…'**
  String get pantrySuppliesLoading;

  /// No description provided for @pantrySuppliesLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get pantrySuppliesLocationLabel;

  /// No description provided for @pantrySuppliesLocationsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load locations. Try again.'**
  String get pantrySuppliesLocationsError;

  /// No description provided for @pantrySuppliesLocationsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading locations…'**
  String get pantrySuppliesLocationsLoading;

  /// No description provided for @pantrySuppliesLowStockChip.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get pantrySuppliesLowStockChip;

  /// No description provided for @pantrySuppliesLowStockThresholdInvalid.
  ///
  /// In en, this message translates to:
  /// **'Threshold must be zero or higher'**
  String get pantrySuppliesLowStockThresholdInvalid;

  /// No description provided for @pantrySuppliesLowStockThresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Low stock threshold'**
  String get pantrySuppliesLowStockThresholdLabel;

  /// No description provided for @pantrySuppliesNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get pantrySuppliesNameLabel;

  /// No description provided for @pantrySuppliesNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get pantrySuppliesNameRequired;

  /// No description provided for @pantrySuppliesNoIcon.
  ///
  /// In en, this message translates to:
  /// **'No icon selected'**
  String get pantrySuppliesNoIcon;

  /// No description provided for @pantrySuppliesNoLocations.
  ///
  /// In en, this message translates to:
  /// **'No locations available'**
  String get pantrySuppliesNoLocations;

  /// No description provided for @pantrySuppliesNoStockToConsume.
  ///
  /// In en, this message translates to:
  /// **'There is no stock available to consume.'**
  String get pantrySuppliesNoStockToConsume;

  /// No description provided for @pantrySuppliesNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get pantrySuppliesNotesLabel;

  /// No description provided for @pantrySuppliesPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get pantrySuppliesPriceLabel;

  /// No description provided for @pantrySuppliesQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get pantrySuppliesQuantityLabel;

  /// No description provided for @pantrySuppliesQuantityWithUnit.
  ///
  /// In en, this message translates to:
  /// **'{quantity} {unit}'**
  String pantrySuppliesQuantityWithUnit(String quantity, String unit);

  /// No description provided for @pantrySuppliesQuickFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get pantrySuppliesQuickFilterAll;

  /// No description provided for @pantrySuppliesRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Supplies could not be refreshed. Try again.'**
  String get pantrySuppliesRefreshError;

  /// No description provided for @pantrySuppliesRestockDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Add stock'**
  String get pantrySuppliesRestockDialogTitle;

  /// No description provided for @pantrySuppliesRestockError.
  ///
  /// In en, this message translates to:
  /// **'Could not add stock. Please try again.'**
  String get pantrySuppliesRestockError;

  /// No description provided for @pantrySuppliesRestockSuccess.
  ///
  /// In en, this message translates to:
  /// **'Stock added'**
  String get pantrySuppliesRestockSuccess;

  /// No description provided for @pantrySuppliesSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get pantrySuppliesSaveChanges;

  /// No description provided for @pantrySuppliesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search supplies…'**
  String get pantrySuppliesSearchHint;

  /// No description provided for @pantrySuppliesSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search supplies'**
  String get pantrySuppliesSearchLabel;

  /// No description provided for @pantrySuppliesSelectIcon.
  ///
  /// In en, this message translates to:
  /// **'Select supply icon'**
  String get pantrySuppliesSelectIcon;

  /// No description provided for @pantrySuppliesStatsLowStockLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} low'**
  String pantrySuppliesStatsLowStockLabel(int count);

  /// No description provided for @pantrySuppliesStatsTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String pantrySuppliesStatsTotalLabel(int count);

  /// No description provided for @pantrySuppliesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find, filter, and manage household supplies.'**
  String get pantrySuppliesSubtitle;

  /// No description provided for @pantrySuppliesTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get pantrySuppliesTitle;

  /// No description provided for @pantrySuppliesTotalCategoryNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get pantrySuppliesTotalCategoryNone;

  /// No description provided for @pantrySuppliesTotalStock.
  ///
  /// In en, this message translates to:
  /// **'Total Stock'**
  String get pantrySuppliesTotalStock;

  /// No description provided for @pantrySuppliesUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get pantrySuppliesUnitLabel;

  /// No description provided for @pantrySuppliesViewGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get pantrySuppliesViewGrid;

  /// No description provided for @pantrySuppliesViewList.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get pantrySuppliesViewList;

  /// No description provided for @pantrySuppliesViewTable.
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get pantrySuppliesViewTable;

  /// No description provided for @pantrySuppliesVisibleCount.
  ///
  /// In en, this message translates to:
  /// **'{count} visible'**
  String pantrySuppliesVisibleCount(int count);

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordMismatchError.
  ///
  /// In en, this message translates to:
  /// **'New password and confirmation do not match.'**
  String get passwordMismatchError;

  /// Validator error when the password is too short
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordTooShort;

  /// No description provided for @passwordUpdatedNote.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully.'**
  String get passwordUpdatedNote;

  /// No description provided for @payActivating.
  ///
  /// In en, this message translates to:
  /// **'Activating your subscription…'**
  String get payActivating;

  /// No description provided for @payChoosePlan.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Plan'**
  String get payChoosePlan;

  /// No description provided for @payDeepLinkSuccessToast.
  ///
  /// In en, this message translates to:
  /// **'Purchase successful. Welcome to {tier}!'**
  String payDeepLinkSuccessToast(String tier);

  /// No description provided for @payFeatureCustomServer.
  ///
  /// In en, this message translates to:
  /// **'Custom server connection'**
  String get payFeatureCustomServer;

  /// No description provided for @payFeatureDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard insights'**
  String get payFeatureDashboard;

  /// No description provided for @payFeatureIncludedSemantic.
  ///
  /// In en, this message translates to:
  /// **'Included feature'**
  String get payFeatureIncludedSemantic;

  /// No description provided for @payFeatureInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory management'**
  String get payFeatureInventory;

  /// No description provided for @payFeatureModules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get payFeatureModules;

  /// No description provided for @payFeatureNotIncludedSemantic.
  ///
  /// In en, this message translates to:
  /// **'Not included'**
  String get payFeatureNotIncludedSemantic;

  /// No description provided for @payFeaturePremiumModules.
  ///
  /// In en, this message translates to:
  /// **'Premium modules'**
  String get payFeaturePremiumModules;

  /// No description provided for @payFeatureRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Purchase restoration'**
  String get payFeatureRestorePurchases;

  /// No description provided for @payFeatureServerUrl.
  ///
  /// In en, this message translates to:
  /// **'Custom Server'**
  String get payFeatureServerUrl;

  /// Screen reader label for lock icon in guard prompt
  ///
  /// In en, this message translates to:
  /// **'Feature locked'**
  String get payGuardLockIconSemantic;

  /// CTA button label in SubscriptionGuard upgrade prompt
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get payGuardUpgrade;

  /// Semantic label for Upgrade button in guard prompt
  ///
  /// In en, this message translates to:
  /// **'Upgrade to {tier} to access {featureName}'**
  String payGuardUpgradeSemantics(String tier, String featureName);

  /// No description provided for @payPaywallError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load subscription plans.'**
  String get payPaywallError;

  /// No description provided for @payPaywallLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading plans...'**
  String get payPaywallLoading;

  /// No description provided for @payPaywallRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get payPaywallRetry;

  /// No description provided for @payPaywallSubheading.
  ///
  /// In en, this message translates to:
  /// **'Pick the subscription that matches how you manage your home inventory.'**
  String get payPaywallSubheading;

  /// No description provided for @payPurchaseError.
  ///
  /// In en, this message translates to:
  /// **'The purchase could not be started. Try again in a moment.'**
  String get payPurchaseError;

  /// No description provided for @payRestoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get payRestoreAction;

  /// No description provided for @payRestoreError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not restore purchases right now.'**
  String get payRestoreError;

  /// No description provided for @payRestoreLoading.
  ///
  /// In en, this message translates to:
  /// **'Restoring...'**
  String get payRestoreLoading;

  /// No description provided for @payRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored.'**
  String get payRestoreSuccess;

  /// No description provided for @payTierCtaCurrentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current Plan'**
  String get payTierCtaCurrentPlan;

  /// No description provided for @payTierCtaFreeGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get payTierCtaFreeGetStarted;

  /// No description provided for @payTierCtaPremiumGet.
  ///
  /// In en, this message translates to:
  /// **'Get Premium'**
  String get payTierCtaPremiumGet;

  /// No description provided for @payTierCtaSelfHostGet.
  ///
  /// In en, this message translates to:
  /// **'Get Self-Host'**
  String get payTierCtaSelfHostGet;

  /// No description provided for @payTierFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get payTierFree;

  /// No description provided for @payTierPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get payTierPremium;

  /// No description provided for @payTierPriceFree.
  ///
  /// In en, this message translates to:
  /// **'Free forever'**
  String get payTierPriceFree;

  /// No description provided for @payTierPricePremium.
  ///
  /// In en, this message translates to:
  /// **'\$4.99 / month'**
  String get payTierPricePremium;

  /// No description provided for @payTierPriceSelfHostOnetime.
  ///
  /// In en, this message translates to:
  /// **'\$149 one-time'**
  String get payTierPriceSelfHostOnetime;

  /// No description provided for @payTierRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get payTierRecommended;

  /// No description provided for @payTierSelfHost.
  ///
  /// In en, this message translates to:
  /// **'Self-Host'**
  String get payTierSelfHost;

  /// No description provided for @payWizardFinishSuccessNote.
  ///
  /// In en, this message translates to:
  /// **'Self-host server saved successfully.'**
  String get payWizardFinishSuccessNote;

  /// No description provided for @payWizardStep1CtaDesktop.
  ///
  /// In en, this message translates to:
  /// **'Open Checkout'**
  String get payWizardStep1CtaDesktop;

  /// No description provided for @payWizardStep1CtaMobile.
  ///
  /// In en, this message translates to:
  /// **'Purchase Self-Host License'**
  String get payWizardStep1CtaMobile;

  /// No description provided for @payWizardStep1Error.
  ///
  /// In en, this message translates to:
  /// **'The self-host purchase could not be started.'**
  String get payWizardStep1Error;

  /// No description provided for @payWizardStep1Label.
  ///
  /// In en, this message translates to:
  /// **'Purchase your Self-Host license'**
  String get payWizardStep1Label;

  /// No description provided for @payWizardStep2Cta.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get payWizardStep2Cta;

  /// No description provided for @payWizardStep2ErrorEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a server URL before continuing.'**
  String get payWizardStep2ErrorEmpty;

  /// No description provided for @payWizardStep2ErrorFormat.
  ///
  /// In en, this message translates to:
  /// **'URL must start with http:// or https://'**
  String get payWizardStep2ErrorFormat;

  /// No description provided for @payWizardStep2FieldHelper.
  ///
  /// In en, this message translates to:
  /// **'Use the full address, including http:// or https://'**
  String get payWizardStep2FieldHelper;

  /// No description provided for @payWizardStep2FieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get payWizardStep2FieldLabel;

  /// No description provided for @payWizardStep2Label.
  ///
  /// In en, this message translates to:
  /// **'Enter your server URL'**
  String get payWizardStep2Label;

  /// No description provided for @payWizardStep3Back.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get payWizardStep3Back;

  /// No description provided for @payWizardStep3Checking.
  ///
  /// In en, this message translates to:
  /// **'Checking server health...'**
  String get payWizardStep3Checking;

  /// No description provided for @payWizardStep3FailureMsg.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not reach that server.'**
  String get payWizardStep3FailureMsg;

  /// No description provided for @payWizardStep3Finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get payWizardStep3Finish;

  /// No description provided for @payWizardStep3Label.
  ///
  /// In en, this message translates to:
  /// **'Verify your server'**
  String get payWizardStep3Label;

  /// No description provided for @payWizardStep3Retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get payWizardStep3Retry;

  /// No description provided for @payWizardStep3SuccessMsg.
  ///
  /// In en, this message translates to:
  /// **'Your server is reachable. You can finish setup now.'**
  String get payWizardStep3SuccessMsg;

  /// No description provided for @payWizardTitle.
  ///
  /// In en, this message translates to:
  /// **'Self-Host Setup'**
  String get payWizardTitle;

  /// No description provided for @peopleAndRoles.
  ///
  /// In en, this message translates to:
  /// **'People & Roles'**
  String get peopleAndRoles;

  /// No description provided for @pinnedModules.
  ///
  /// In en, this message translates to:
  /// **'Pinned Modules'**
  String get pinnedModules;

  /// No description provided for @previewAttachment.
  ///
  /// In en, this message translates to:
  /// **'Preview Attachment'**
  String get previewAttachment;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @primaryPhoto.
  ///
  /// In en, this message translates to:
  /// **'Primary Photo'**
  String get primaryPhoto;

  /// No description provided for @primaryPhotoAlreadySet.
  ///
  /// In en, this message translates to:
  /// **'Already primary photo'**
  String get primaryPhotoAlreadySet;

  /// No description provided for @primaryPhotoTooltip.
  ///
  /// In en, this message translates to:
  /// **'Primary photo'**
  String get primaryPhotoTooltip;

  /// Section header for active spools on dashboard
  ///
  /// In en, this message translates to:
  /// **'Active Spools'**
  String get printingActiveSpoolsSection;

  /// No description provided for @printingAddJob.
  ///
  /// In en, this message translates to:
  /// **'Add Print Job'**
  String get printingAddJob;

  /// Tooltip for add job icon button
  ///
  /// In en, this message translates to:
  /// **'Add job'**
  String get printingAddJobTooltip;

  /// Tooltip for FAB on Materials screen
  ///
  /// In en, this message translates to:
  /// **'Add material'**
  String get printingAddMaterialFabTooltip;

  /// Tooltip for add material icon button in AppBar
  ///
  /// In en, this message translates to:
  /// **'Add material'**
  String get printingAddMaterialTooltip;

  /// Tooltip for the Add spool icon button in Printing Dashboard AppBar
  ///
  /// In en, this message translates to:
  /// **'Add spool'**
  String get printingAddSpoolTooltip;

  /// No description provided for @printingAdjustWeight.
  ///
  /// In en, this message translates to:
  /// **'Adjust Weight'**
  String get printingAdjustWeight;

  /// Tooltip for adjust weight icon in Spool Detail AppBar
  ///
  /// In en, this message translates to:
  /// **'Adjust weight'**
  String get printingAdjustWeightTooltip;

  /// No description provided for @printingAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get printingAnalytics;

  /// Generic label used as the unit for materials in analytics chart semantics
  ///
  /// In en, this message translates to:
  /// **'materials'**
  String get printingAnalyticsMaterialsLabel;

  /// Toggle label on the Printing settings screen for auto-archive behavior
  ///
  /// In en, this message translates to:
  /// **'Auto-archive empty spools'**
  String get printingAutoArchiveEmpty;

  /// Helper text below the auto-archive toggle
  ///
  /// In en, this message translates to:
  /// **'When a spool runs out, it is archived automatically. You can still unarchive manually.'**
  String get printingAutoArchiveExplanation;

  /// Primary button to trigger a backup export
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get printingBackupExportButton;

  /// Snackbar when the export network call fails
  ///
  /// In en, this message translates to:
  /// **'Backup export failed. Try again.'**
  String get printingBackupExportFailed;

  /// Loading label while the export request is in flight
  ///
  /// In en, this message translates to:
  /// **'Exporting backup…'**
  String get printingBackupExporting;

  /// Section header for the export panel on the printing backup screen
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get printingBackupExportSection;

  /// Snackbar after a successful backup export
  ///
  /// In en, this message translates to:
  /// **'Backup exported'**
  String get printingBackupExportSuccess;

  /// Snackbar when the selected import file exceeds the 25 MiB cap (divergence #11)
  ///
  /// In en, this message translates to:
  /// **'File too large (max 25 MB)'**
  String get printingBackupFileTooLarge;

  /// Primary button to trigger a backup import
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get printingBackupImportButton;

  /// Body of the pre-import confirmation dialog (divergence #12 silent dedup)
  ///
  /// In en, this message translates to:
  /// **'Existing items with the same UUID will be skipped silently. {count} items will be merged.'**
  String printingBackupImportConfirmBody(int count);

  /// Title of the pre-import confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Import this backup?'**
  String get printingBackupImportConfirmTitle;

  /// Confirm button on the import dialog
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get printingBackupImportCta;

  /// Optional follow-up snackbar line showing server-reported errors
  ///
  /// In en, this message translates to:
  /// **'{count} errors'**
  String printingBackupImportErrors(int count);

  /// Snackbar when the import network call fails
  ///
  /// In en, this message translates to:
  /// **'Backup import failed. Try again.'**
  String get printingBackupImportFailed;

  /// Loading label while the import request is in flight
  ///
  /// In en, this message translates to:
  /// **'Importing backup…'**
  String get printingBackupImporting;

  /// Section header for the import panel on the printing backup screen
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get printingBackupImportSection;

  /// Optional follow-up snackbar line showing duplicates skipped (divergence #12)
  ///
  /// In en, this message translates to:
  /// **'{skipped} skipped'**
  String printingBackupImportSkipped(int skipped);

  /// Snackbar after a successful import (divergence #10 informational count)
  ///
  /// In en, this message translates to:
  /// **'Approximately {imported} items merged'**
  String printingBackupImportSuccess(int imported);

  /// Pre-import preview line for extra-field-def count
  ///
  /// In en, this message translates to:
  /// **'Extra fields: {count}'**
  String printingBackupPreviewExtraFieldDefs(int count);

  /// Pre-import preview line for filament count
  ///
  /// In en, this message translates to:
  /// **'Filaments: {count}'**
  String printingBackupPreviewFilaments(int count);

  /// Pre-import preview line for manufacturer count
  ///
  /// In en, this message translates to:
  /// **'Manufacturers: {count}'**
  String printingBackupPreviewManufacturers(int count);

  /// Pre-import preview line for print-job count
  ///
  /// In en, this message translates to:
  /// **'Print jobs: {count}'**
  String printingBackupPreviewPrintJobs(int count);

  /// Pre-import preview line indicating the settings block is non-empty
  ///
  /// In en, this message translates to:
  /// **'Settings included'**
  String get printingBackupPreviewSettings;

  /// Pre-import preview line for spool count
  ///
  /// In en, this message translates to:
  /// **'Spools: {count}'**
  String printingBackupPreviewSpools(int count);

  /// No description provided for @printingBackupSettingsSheetEntry.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get printingBackupSettingsSheetEntry;

  /// Title of the printing backup screen (Phase 92)
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get printingBackupTitle;

  /// Button label to add a new row in the batch create form
  ///
  /// In en, this message translates to:
  /// **'Add row'**
  String get printingBatchCreateAddRow;

  /// Helper text shown at the bottom of the batch form when the 50-row cap is reached
  ///
  /// In en, this message translates to:
  /// **'Maximum 50 rows reached.'**
  String get printingBatchCreateCapReached;

  /// Error snackbar when batch spool creation fails
  ///
  /// In en, this message translates to:
  /// **'Could not create spools. Try again.'**
  String get printingBatchCreateError;

  /// Tooltip for the per-row remove icon in the batch create form
  ///
  /// In en, this message translates to:
  /// **'Remove row'**
  String get printingBatchCreateRemoveRow;

  /// Primary submit button label in the batch create form
  ///
  /// In en, this message translates to:
  /// **'Create {count} spools'**
  String printingBatchCreateSubmitCta(int count);

  /// Success snackbar after batch spool creation
  ///
  /// In en, this message translates to:
  /// **'Created {count} spools'**
  String printingBatchCreateSuccess(int count);

  /// Sheet title for the batch spool creation form
  ///
  /// In en, this message translates to:
  /// **'Batch create spools'**
  String get printingBatchCreateTitle;

  /// Tooltip for the batch-create icon button on the Printing dashboard AppBar (Phase 91)
  ///
  /// In en, this message translates to:
  /// **'Batch create'**
  String get printingBatchCreateTooltip;

  /// Validator when the filament picker in a batch row is unset
  ///
  /// In en, this message translates to:
  /// **'Select a filament'**
  String get printingBatchSpoolFilamentRequired;

  /// Validator when the weight field in a batch row is empty
  ///
  /// In en, this message translates to:
  /// **'Enter initial weight'**
  String get printingBatchSpoolWeightRequired;

  /// No description provided for @printingBedTempMax.
  ///
  /// In en, this message translates to:
  /// **'Max Bed Temp (C)'**
  String get printingBedTempMax;

  /// No description provided for @printingBedTempMin.
  ///
  /// In en, this message translates to:
  /// **'Min Bed Temp (C)'**
  String get printingBedTempMin;

  /// No description provided for @printingBottomExposureTime.
  ///
  /// In en, this message translates to:
  /// **'Bottom Exposure (s)'**
  String get printingBottomExposureTime;

  /// No description provided for @printingBulkActionArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get printingBulkActionArchive;

  /// No description provided for @printingBulkActionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get printingBulkActionDelete;

  /// No description provided for @printingBulkActionPastArchive.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get printingBulkActionPastArchive;

  /// No description provided for @printingBulkActionPastDelete.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get printingBulkActionPastDelete;

  /// No description provided for @printingBulkActionPastUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Unarchived'**
  String get printingBulkActionPastUnarchive;

  /// No description provided for @printingBulkActionResult.
  ///
  /// In en, this message translates to:
  /// **'{action} {affected} of {total}.'**
  String printingBulkActionResult(String action, int affected, int total);

  /// No description provided for @printingBulkActionResultAll.
  ///
  /// In en, this message translates to:
  /// **'{action} {affected} spool(s).'**
  String printingBulkActionResultAll(String action, int affected);

  /// No description provided for @printingBulkActionsCount.
  ///
  /// In en, this message translates to:
  /// **'Actions ({count})'**
  String printingBulkActionsCount(int count);

  /// No description provided for @printingBulkActionUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get printingBulkActionUnarchive;

  /// AppBar action label for the multi-select bulk delete (parenthetical count)
  ///
  /// In en, this message translates to:
  /// **'Delete ({count})'**
  String printingBulkDeleteAction(int count);

  /// Cancel action for the multi-select bulk delete AppBar
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get printingBulkDeleteCancel;

  /// Confirmation message in the bulk delete sheet (with interpolated count)
  ///
  /// In en, this message translates to:
  /// **'Delete {count} spools? This cannot be undone.'**
  String printingBulkDeleteConfirm(int count);

  /// Detailed confirmation text before deleting one or more printing spools.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Permanently delete this spool? This action cannot be undone.} other{Permanently delete these {count} spools? This action cannot be undone.}}'**
  String printingBulkDeleteDescription(int count);

  /// Snackbar when the bulk delete removed all selected spools
  ///
  /// In en, this message translates to:
  /// **'Removed {count} spools'**
  String printingBulkDeleteSnackbarAll(int count);

  /// Snackbar when the bulk delete removed some-but-not-all selected spools (divergence #1: 0-affected is not an error)
  ///
  /// In en, this message translates to:
  /// **'Removed {affected} of {total}'**
  String printingBulkDeleteSnackbarPartial(int affected, int total);

  /// Section header for material donut chart
  ///
  /// In en, this message translates to:
  /// **'By Material'**
  String get printingByMaterialSection;

  /// Accessibility label for the catalog browse action
  ///
  /// In en, this message translates to:
  /// **'Browse catalog'**
  String get printingCatalogBrowseSemantic;

  /// No description provided for @printingCatalogBulkImport.
  ///
  /// In en, this message translates to:
  /// **'Import selected'**
  String get printingCatalogBulkImport;

  /// No description provided for @printingCatalogBulkImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Bulk import failed: {error}'**
  String printingCatalogBulkImportFailed(String error);

  /// No description provided for @printingCatalogBulkResultClose.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get printingCatalogBulkResultClose;

  /// No description provided for @printingCatalogBulkResultErrors.
  ///
  /// In en, this message translates to:
  /// **'Errors'**
  String get printingCatalogBulkResultErrors;

  /// No description provided for @printingCatalogBulkResultImported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get printingCatalogBulkResultImported;

  /// No description provided for @printingCatalogBulkResults.
  ///
  /// In en, this message translates to:
  /// **'Bulk import results'**
  String get printingCatalogBulkResults;

  /// No description provided for @printingCatalogBulkResultSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get printingCatalogBulkResultSkipped;

  /// No description provided for @printingCatalogBulkResultTruncate.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String printingCatalogBulkResultTruncate(Object count);

  /// Label to clear selection
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get printingCatalogClearSelection;

  /// Label for columns sheet button
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get printingCatalogColumns;

  /// Label for any diameter option
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get printingCatalogDiameterAny;

  /// No description provided for @printingCatalogDisabledBody.
  ///
  /// In en, this message translates to:
  /// **'Browse SpoolmanDB and import candidate filaments after enabling this in Printing settings.'**
  String get printingCatalogDisabledBody;

  /// No description provided for @printingCatalogDisabledEnable.
  ///
  /// In en, this message translates to:
  /// **'Open Printing settings'**
  String get printingCatalogDisabledEnable;

  /// No description provided for @printingCatalogDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'External catalog disabled'**
  String get printingCatalogDisabledTitle;

  /// Empty-state body when a search query yields no matches
  ///
  /// In en, this message translates to:
  /// **'{q} returned no catalog entries.'**
  String printingCatalogEmptyFilterBody(String q);

  /// Empty-state title when a search query yields no matches
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get printingCatalogEmptyFilterTitle;

  /// Empty-state body when the catalog is empty on first load
  ///
  /// In en, this message translates to:
  /// **'The cached external catalog is empty. Pull to refresh, then check back.'**
  String get printingCatalogEmptyInitialBody;

  /// Empty-state title when the catalog is empty on first load
  ///
  /// In en, this message translates to:
  /// **'No catalog entries yet'**
  String get printingCatalogEmptyInitialTitle;

  /// Error-state message for the catalog screen
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load catalog. Pull to refresh or retry.'**
  String get printingCatalogError;

  /// Label for apply filters button
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get printingCatalogFilterApply;

  /// Label for clear filters button
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get printingCatalogFilterClear;

  /// Label for diameter filter in catalog
  ///
  /// In en, this message translates to:
  /// **'Diameter (mm)'**
  String get printingCatalogFilterDiameter;

  /// Label for manufacturer filter in catalog
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get printingCatalogFilterManufacturer;

  /// Label for material filter in catalog
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get printingCatalogFilterMaterial;

  /// Title of the catalog filter sheet
  ///
  /// In en, this message translates to:
  /// **'Filter Catalog'**
  String get printingCatalogFilterTitle;

  /// No description provided for @printingCatalogJsonPreview.
  ///
  /// In en, this message translates to:
  /// **'Import JSON URL'**
  String get printingCatalogJsonPreview;

  /// No description provided for @printingCatalogJsonPreviewBack.
  ///
  /// In en, this message translates to:
  /// **'Back to official catalog'**
  String get printingCatalogJsonPreviewBack;

  /// No description provided for @printingCatalogJsonPreviewInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter an HTTPS URL (no credentials, no private hosts).'**
  String get printingCatalogJsonPreviewInvalidUrl;

  /// No description provided for @printingCatalogJsonPreviewLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Preview failed: {message}'**
  String printingCatalogJsonPreviewLoadFailed(Object message);

  /// No description provided for @printingCatalogJsonPreviewSource.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get printingCatalogJsonPreviewSource;

  /// No description provided for @printingCatalogJsonPreviewSubmit.
  ///
  /// In en, this message translates to:
  /// **'Preview candidates'**
  String get printingCatalogJsonPreviewSubmit;

  /// No description provided for @printingCatalogJsonPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Import JSON URL'**
  String get printingCatalogJsonPreviewTitle;

  /// No description provided for @printingCatalogJsonPreviewUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Public JSON URL'**
  String get printingCatalogJsonPreviewUrlLabel;

  /// Loading-state message for the catalog screen
  ///
  /// In en, this message translates to:
  /// **'Loading catalog…'**
  String get printingCatalogLoading;

  /// Label when no filters are active
  ///
  /// In en, this message translates to:
  /// **'No filters active'**
  String get printingCatalogNoFilters;

  /// No description provided for @printingCatalogOptInBody.
  ///
  /// In en, this message translates to:
  /// **'This syncs the SpoolmanDB cache for this group. Browsing and importing from the public catalog requires network access.'**
  String get printingCatalogOptInBody;

  /// No description provided for @printingCatalogOptInCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get printingCatalogOptInCancel;

  /// No description provided for @printingCatalogOptInEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable and sync'**
  String get printingCatalogOptInEnable;

  /// No description provided for @printingCatalogOptInSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {message}. Setting is enabled — try syncing again later.'**
  String printingCatalogOptInSyncFailed(Object message);

  /// No description provided for @printingCatalogOptInTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable external catalog?'**
  String get printingCatalogOptInTitle;

  /// Pagination page indicator
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {totalPages}'**
  String printingCatalogPageIndicator(int page, int totalPages);

  /// Pagination footer label for the next-page button
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get printingCatalogPaginationNext;

  /// Pagination footer label for the previous-page button
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get printingCatalogPaginationPrev;

  /// Accessibility label for the catalog refresh action
  ///
  /// In en, this message translates to:
  /// **'Refresh catalog'**
  String get printingCatalogRefreshSemantic;

  /// Accessibility label for the catalog search clear button
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get printingCatalogSearchClear;

  /// Hint text for the catalog search field
  ///
  /// In en, this message translates to:
  /// **'Search filaments or material'**
  String get printingCatalogSearchHint;

  /// Label to select all visible catalog items
  ///
  /// In en, this message translates to:
  /// **'Select all visible'**
  String get printingCatalogSelectAll;

  /// Footer label on the catalog screen showing how many rows are currently selected
  ///
  /// In en, this message translates to:
  /// **'Selected: {count}'**
  String printingCatalogSelectedCount(Object count);

  /// Title of the external-catalog browse screen
  ///
  /// In en, this message translates to:
  /// **'External catalog'**
  String get printingCatalogTitle;

  /// Label for grid view mode
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get printingCatalogViewGrid;

  /// Label for list view mode
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get printingCatalogViewList;

  /// Label for table view mode
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get printingCatalogViewTable;

  /// No description provided for @printingCompletedJobs.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get printingCompletedJobs;

  /// No description provided for @printingConsumption.
  ///
  /// In en, this message translates to:
  /// **'Consumption'**
  String get printingConsumption;

  /// Semantics label for consumption chart
  ///
  /// In en, this message translates to:
  /// **'Monthly filament consumption bar chart'**
  String get printingConsumptionChartSemantics;

  /// Title for monthly consumption bar chart
  ///
  /// In en, this message translates to:
  /// **'Monthly Consumption (g)'**
  String get printingConsumptionChartTitle;

  /// Label for the firstUsedAt timestamp on spool detail screen
  ///
  /// In en, this message translates to:
  /// **'First used'**
  String get printingConsumptionFirstUsed;

  /// Label for the lastUsedAt timestamp on spool detail screen
  ///
  /// In en, this message translates to:
  /// **'Last used'**
  String get printingConsumptionLastUsed;

  /// Fallback value when firstUsedAt / lastUsedAt timestamps are null on a spool
  ///
  /// In en, this message translates to:
  /// **'Not yet used'**
  String get printingConsumptionNotYetUsed;

  /// Section header for consumption chart
  ///
  /// In en, this message translates to:
  /// **'Consumption'**
  String get printingConsumptionSection;

  /// No description provided for @printingCreateSpool.
  ///
  /// In en, this message translates to:
  /// **'Add Spool'**
  String get printingCreateSpool;

  /// No description provided for @printingDashboard.
  ///
  /// In en, this message translates to:
  /// **'Printing Dashboard'**
  String get printingDashboard;

  /// Error-state message for the dashboard-config screen
  ///
  /// In en, this message translates to:
  /// **'Could not load layout. Try again.'**
  String get printingDashboardConfigError;

  /// Loading-state message for the dashboard-config screen
  ///
  /// In en, this message translates to:
  /// **'Loading layout…'**
  String get printingDashboardConfigLoading;

  /// Error snackbar when auto-save of a dashboard layout change fails
  ///
  /// In en, this message translates to:
  /// **'Could not save layout. Try again.'**
  String get printingDashboardConfigSaveError;

  /// Title of the per-user dashboard-config screen
  ///
  /// In en, this message translates to:
  /// **'Dashboard widgets'**
  String get printingDashboardConfigTitle;

  /// Supporting text displayed in the printing dashboard overview card.
  ///
  /// In en, this message translates to:
  /// **'Manage spool inventory, monitor material usage, and access printing tools from one place.'**
  String get printingDashboardOverviewDescription;

  /// AppBar title for the Printing Dashboard screen
  ///
  /// In en, this message translates to:
  /// **'3D Printing'**
  String get printingDashboardTitle;

  /// Confirmation message for filament deletion
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This cannot be undone.'**
  String printingDeleteFilamentConfirm(String name);

  /// Confirmation message for spool deletion
  ///
  /// In en, this message translates to:
  /// **'Delete this spool? This cannot be undone.'**
  String get printingDeleteSpoolConfirm;

  /// Delete spool option in popup menu
  ///
  /// In en, this message translates to:
  /// **'Delete spool'**
  String get printingDeleteSpoolMenu;

  /// Detail field label for initial weight
  ///
  /// In en, this message translates to:
  /// **'Initial'**
  String get printingDetailInitial;

  /// Detail field label for location
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get printingDetailLocation;

  /// Detail field label for opened date
  ///
  /// In en, this message translates to:
  /// **'Opened'**
  String get printingDetailOpened;

  /// Detail field label for price
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get printingDetailPrice;

  /// Detail field label for purchase date
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get printingDetailPurchased;

  /// Detail field label for remaining weight
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get printingDetailRemaining;

  /// No description provided for @printingEditLocation.
  ///
  /// In en, this message translates to:
  /// **'Edit Location'**
  String get printingEditLocation;

  /// No description provided for @printingEditSpoolTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Spool'**
  String get printingEditSpoolTitle;

  /// Tooltip for edit spool icon in Spool Detail AppBar
  ///
  /// In en, this message translates to:
  /// **'Edit spool'**
  String get printingEditSpoolTooltip;

  /// Empty state body when no spools exist
  ///
  /// In en, this message translates to:
  /// **'Add your first spool to start tracking filament usage.'**
  String get printingEmptyBody;

  /// Empty state CTA button label
  ///
  /// In en, this message translates to:
  /// **'Add spool'**
  String get printingEmptyCta;

  /// Empty state heading when no spools exist
  ///
  /// In en, this message translates to:
  /// **'No spools yet'**
  String get printingEmptyHeading;

  /// Empty state for print jobs list
  ///
  /// In en, this message translates to:
  /// **'No jobs yet. Tap + to add.'**
  String get printingEmptyJobs;

  /// Error state message on dashboard
  ///
  /// In en, this message translates to:
  /// **'Could not load printing data. Pull to refresh.'**
  String get printingErrorState;

  /// Notification body for the printing.spool.empty WS event
  ///
  /// In en, this message translates to:
  /// **'{name} is empty'**
  String printingEventSpoolEmptyBody(String name);

  /// Notification title for the printing.spool.empty WS event (Phase 92)
  ///
  /// In en, this message translates to:
  /// **'Spool empty'**
  String get printingEventSpoolEmptyTitle;

  /// Notification body for the printing.spool.low WS event
  ///
  /// In en, this message translates to:
  /// **'{name}: {percent}% remaining'**
  String printingEventSpoolLowBody(String name, String percent);

  /// Notification title for the printing.spool.low WS event (Phase 92)
  ///
  /// In en, this message translates to:
  /// **'Spool low'**
  String get printingEventSpoolLowTitle;

  /// No description provided for @printingExposureTime.
  ///
  /// In en, this message translates to:
  /// **'Exposure Time (s)'**
  String get printingExposureTime;

  /// No description provided for @printingExternalId.
  ///
  /// In en, this message translates to:
  /// **'External ID'**
  String get printingExternalId;

  /// No description provided for @printingExternalIdDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Already used in this group'**
  String get printingExternalIdDuplicate;

  /// No description provided for @printingExternalIdHint.
  ///
  /// In en, this message translates to:
  /// **'Catalog reference (optional)'**
  String get printingExternalIdHint;

  /// No description provided for @printingExternalIdTooLong.
  ///
  /// In en, this message translates to:
  /// **'Max 255 characters'**
  String get printingExternalIdTooLong;

  /// No description provided for @printingExtraFieldsAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add field'**
  String get printingExtraFieldsAddAction;

  /// No description provided for @printingExtraFieldsChoicesSuffix.
  ///
  /// In en, this message translates to:
  /// **'{count} choices'**
  String printingExtraFieldsChoicesSuffix(int count);

  /// No description provided for @printingExtraFieldsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Showing {count}'**
  String printingExtraFieldsCountLabel(int count);

  /// No description provided for @printingExtraFieldsDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get printingExtraFieldsDeleteAction;

  /// No description provided for @printingExtraFieldsDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Delete \'{name}\'? Existing values will remain.'**
  String printingExtraFieldsDeleteConfirmBody(String name);

  /// No description provided for @printingExtraFieldsDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete field'**
  String get printingExtraFieldsDeleteConfirmTitle;

  /// No description provided for @printingExtraFieldsDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete field.'**
  String get printingExtraFieldsDeleteFailed;

  /// No description provided for @printingExtraFieldsDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Field \'{name}\' deleted.'**
  String printingExtraFieldsDeleteSuccess(String name);

  /// No description provided for @printingExtraFieldsEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get printingExtraFieldsEditAction;

  /// No description provided for @printingExtraFieldsEntityFilament.
  ///
  /// In en, this message translates to:
  /// **'Filaments'**
  String get printingExtraFieldsEntityFilament;

  /// No description provided for @printingExtraFieldsEntityManufacturer.
  ///
  /// In en, this message translates to:
  /// **'Manufacturers'**
  String get printingExtraFieldsEntityManufacturer;

  /// No description provided for @printingExtraFieldsEntitySpool.
  ///
  /// In en, this message translates to:
  /// **'Spools'**
  String get printingExtraFieldsEntitySpool;

  /// Error message when extra fields fail to load
  ///
  /// In en, this message translates to:
  /// **'Could not load extra fields.'**
  String get printingExtraFieldsError;

  /// Loading state for extra fields
  ///
  /// In en, this message translates to:
  /// **'Loading extra fields...'**
  String get printingExtraFieldsLoading;

  /// No description provided for @printingExtraFieldsNoDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add custom fields that show up on the {entity} form.'**
  String printingExtraFieldsNoDataSubtitle(String entity);

  /// No description provided for @printingExtraFieldsNoDataTitle.
  ///
  /// In en, this message translates to:
  /// **'No custom fields'**
  String get printingExtraFieldsNoDataTitle;

  /// Tooltip for the FAB on Printing Dashboard
  ///
  /// In en, this message translates to:
  /// **'Add spool'**
  String get printingFabTooltip;

  /// No description provided for @printingFailedJobs.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get printingFailedJobs;

  /// No description provided for @printingFilamentColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get printingFilamentColor;

  /// No description provided for @printingFilamentColorHex.
  ///
  /// In en, this message translates to:
  /// **'Color Hex'**
  String get printingFilamentColorHex;

  /// Success snackbar after filament deletion
  ///
  /// In en, this message translates to:
  /// **'Material deleted'**
  String get printingFilamentDeletedSnackbar;

  /// No description provided for @printingFilamentDensity.
  ///
  /// In en, this message translates to:
  /// **'Density (g/cm3)'**
  String get printingFilamentDensity;

  /// No description provided for @printingFilamentDiameter.
  ///
  /// In en, this message translates to:
  /// **'Diameter (mm)'**
  String get printingFilamentDiameter;

  /// Cancel/dismiss action in filament form dialog
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get printingFilamentFormCancel;

  /// Color field label in filament form
  ///
  /// In en, this message translates to:
  /// **'Color (optional)'**
  String get printingFilamentFormColorLabel;

  /// Primary CTA in filament form dialog (create mode)
  ///
  /// In en, this message translates to:
  /// **'Create Material'**
  String get printingFilamentFormCtaCreate;

  /// Primary CTA in filament form dialog (edit mode)
  ///
  /// In en, this message translates to:
  /// **'Save Material'**
  String get printingFilamentFormCtaEdit;

  /// Error snackbar when material save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save material. Try again.'**
  String get printingFilamentFormError;

  /// Manufacturer field label in filament form
  ///
  /// In en, this message translates to:
  /// **'Manufacturer (optional)'**
  String get printingFilamentFormManufacturerLabel;

  /// Material type field label in filament form
  ///
  /// In en, this message translates to:
  /// **'Material type (e.g. PLA, ABS)'**
  String get printingFilamentFormMaterialLabel;

  /// Name field label in filament form dialog
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get printingFilamentFormNameLabel;

  /// Notes field label in filament form
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get printingFilamentFormNotesLabel;

  /// Success snackbar after material creation
  ///
  /// In en, this message translates to:
  /// **'Material added'**
  String get printingFilamentFormSuccessCreate;

  /// Success snackbar after material edit
  ///
  /// In en, this message translates to:
  /// **'Material updated'**
  String get printingFilamentFormSuccessEdit;

  /// Dialog title for filament form (create mode)
  ///
  /// In en, this message translates to:
  /// **'New Material'**
  String get printingFilamentFormTitleCreate;

  /// Dialog title for filament form (edit mode)
  ///
  /// In en, this message translates to:
  /// **'Edit Material'**
  String get printingFilamentFormTitleEdit;

  /// Type toggle label for filament in filament form
  ///
  /// In en, this message translates to:
  /// **'Filament'**
  String get printingFilamentFormTypeFilament;

  /// Type toggle label for resin in filament form
  ///
  /// In en, this message translates to:
  /// **'Resin'**
  String get printingFilamentFormTypeResin;

  /// No description provided for @printingFilamentManufacturer.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get printingFilamentManufacturer;

  /// No description provided for @printingFilamentMaterial.
  ///
  /// In en, this message translates to:
  /// **'Material Type'**
  String get printingFilamentMaterial;

  /// No description provided for @printingFilamentName.
  ///
  /// In en, this message translates to:
  /// **'Material Name'**
  String get printingFilamentName;

  /// No description provided for @printingFilamentPickerEmpty.
  ///
  /// In en, this message translates to:
  /// **'No materials found'**
  String get printingFilamentPickerEmpty;

  /// Search hint in filament picker sheet
  ///
  /// In en, this message translates to:
  /// **'Search filaments…'**
  String get printingFilamentPickerSearchHint;

  /// Sheet title for filament picker
  ///
  /// In en, this message translates to:
  /// **'Select Filament'**
  String get printingFilamentPickerTitle;

  /// No description provided for @printingFilamentType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get printingFilamentType;

  /// No description provided for @printingFilamentTypeFilament.
  ///
  /// In en, this message translates to:
  /// **'Filament'**
  String get printingFilamentTypeFilament;

  /// No description provided for @printingFilamentTypeResin.
  ///
  /// In en, this message translates to:
  /// **'Resin'**
  String get printingFilamentTypeResin;

  /// No description provided for @printingFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get printingFinish;

  /// No description provided for @printingFinishGlossy.
  ///
  /// In en, this message translates to:
  /// **'Glossy'**
  String get printingFinishGlossy;

  /// No description provided for @printingFinishMatte.
  ///
  /// In en, this message translates to:
  /// **'Matte'**
  String get printingFinishMatte;

  /// No description provided for @printingGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow'**
  String get printingGlow;

  /// Inline banner CTA for the duplicate-import case
  ///
  /// In en, this message translates to:
  /// **'View existing material'**
  String get printingImportDuplicateCta;

  /// Inline banner title when an import is rejected as duplicate (422)
  ///
  /// In en, this message translates to:
  /// **'This catalog entry is already linked to a filament'**
  String get printingImportDuplicateProblem;

  /// Inline banner solution path for the duplicate-import case
  ///
  /// In en, this message translates to:
  /// **'Open the existing material or choose another catalog entry.'**
  String get printingImportDuplicateSolution;

  /// Label for the import-from-catalog action in the filament form
  ///
  /// In en, this message translates to:
  /// **'Import from catalog'**
  String get printingImportFromCatalog;

  /// Conflict banner body explaining the two options when the import collides with an existing filament
  ///
  /// In en, this message translates to:
  /// **'This catalog entry has the same name as an existing filament. Open the existing filament or import this one with a different name.'**
  String get printingImportNameConflictBody;

  /// CTA to resubmit the import with a disambiguated name so the catalog entry becomes a new filament
  ///
  /// In en, this message translates to:
  /// **'Import as new'**
  String get printingImportNameConflictImportAsNew;

  /// CTA to navigate to the existing filament that already has this name
  ///
  /// In en, this message translates to:
  /// **'Open existing'**
  String get printingImportNameConflictOpenExisting;

  /// Conflict banner title when an import is rejected because a filament with the same name already exists in the group (409)
  ///
  /// In en, this message translates to:
  /// **'{existingName} already exists in this group'**
  String printingImportNameConflictTitle(String existingName);

  /// Cancel/CTA label for the catalog import sheet
  ///
  /// In en, this message translates to:
  /// **'Discard import'**
  String get printingImportSheetCancel;

  /// Helper text below the color override picker
  ///
  /// In en, this message translates to:
  /// **'Replace the catalog color — leave empty to keep it'**
  String get printingImportSheetColorHelper;

  /// Section header for the optional override fields in the import sheet
  ///
  /// In en, this message translates to:
  /// **'Override defaults'**
  String get printingImportSheetOverrideHeader;

  /// Helper text below the override section header
  ///
  /// In en, this message translates to:
  /// **'Leave fields empty to keep catalog values'**
  String get printingImportSheetOverrideHelper;

  /// Label for the read-only catalog preview section in the import sheet
  ///
  /// In en, this message translates to:
  /// **'Catalog preview'**
  String get printingImportSheetPreviewLabel;

  /// Primary CTA label for the catalog import sheet
  ///
  /// In en, this message translates to:
  /// **'Import filament'**
  String get printingImportSheetSubmit;

  /// Primary CTA label while the import is in flight
  ///
  /// In en, this message translates to:
  /// **'Importing filament…'**
  String get printingImportSheetSubmitting;

  /// Subtitle of the catalog import review sheet
  ///
  /// In en, this message translates to:
  /// **'From {manufacturer} · {material}'**
  String printingImportSheetSubtitle(String manufacturer, String material);

  /// Title of the catalog import review sheet
  ///
  /// In en, this message translates to:
  /// **'Import filament'**
  String get printingImportSheetTitle;

  /// Inline banner CTA for the stale-import case
  ///
  /// In en, this message translates to:
  /// **'Refresh catalog'**
  String get printingImportStaleCta;

  /// Inline banner title when the imported catalog entry is no longer available (404)
  ///
  /// In en, this message translates to:
  /// **'This catalog entry is no longer available'**
  String get printingImportStaleProblem;

  /// Inline banner solution path for the stale-import case
  ///
  /// In en, this message translates to:
  /// **'Refresh the catalog and pick the entry again before importing.'**
  String get printingImportStaleSolution;

  /// Snackbar shown after a successful catalog import
  ///
  /// In en, this message translates to:
  /// **'Imported {name}'**
  String printingImportSuccessSnackbar(String name);

  /// Initial weight field label on spool create screen
  ///
  /// In en, this message translates to:
  /// **'Initial weight (g)'**
  String get printingInitialWeightLabel;

  /// No description provided for @printingInventoryArchivedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No archived spools.'**
  String get printingInventoryArchivedEmpty;

  /// No description provided for @printingInventoryArchivedSection.
  ///
  /// In en, this message translates to:
  /// **'Archived ({count})'**
  String printingInventoryArchivedSection(int count);

  /// No description provided for @printingInventoryArchiveSnackbarAll.
  ///
  /// In en, this message translates to:
  /// **'Archived {count} spools'**
  String printingInventoryArchiveSnackbarAll(int count);

  /// No description provided for @printingInventoryArchiveSnackbarPartial.
  ///
  /// In en, this message translates to:
  /// **'Archived {affected} of {total}'**
  String printingInventoryArchiveSnackbarPartial(int affected, int total);

  /// No description provided for @printingInventoryChipAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get printingInventoryChipAll;

  /// No description provided for @printingInventoryChipBottles.
  ///
  /// In en, this message translates to:
  /// **'Bottles'**
  String get printingInventoryChipBottles;

  /// No description provided for @printingInventoryChipLow.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get printingInventoryChipLow;

  /// No description provided for @printingInventoryChipSpools.
  ///
  /// In en, this message translates to:
  /// **'Spools'**
  String get printingInventoryChipSpools;

  /// No description provided for @printingInventoryClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get printingInventoryClearFilters;

  /// No description provided for @printingInventoryCountOf.
  ///
  /// In en, this message translates to:
  /// **'Showing {visible} of {total}'**
  String printingInventoryCountOf(int visible, int total);

  /// No description provided for @printingInventoryEmptyFiltered.
  ///
  /// In en, this message translates to:
  /// **'No spools match the current filters.'**
  String get printingInventoryEmptyFiltered;

  /// No description provided for @printingInventorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search spools, materials, notes…'**
  String get printingInventorySearchHint;

  /// No description provided for @printingInventoryStatActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get printingInventoryStatActive;

  /// No description provided for @printingInventoryStatLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get printingInventoryStatLow;

  /// No description provided for @printingInventoryStatTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get printingInventoryStatTotal;

  /// No description provided for @printingInventoryStatWeight.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get printingInventoryStatWeight;

  /// No description provided for @printingInventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Spools / Bottles'**
  String get printingInventoryTitle;

  /// No description provided for @printingInventoryUnarchiveSnackbarAll.
  ///
  /// In en, this message translates to:
  /// **'Unarchived {count} spools'**
  String printingInventoryUnarchiveSnackbarAll(int count);

  /// No description provided for @printingInventoryUnarchiveSnackbarPartial.
  ///
  /// In en, this message translates to:
  /// **'Unarchived {affected} of {total}'**
  String printingInventoryUnarchiveSnackbarPartial(int affected, int total);

  /// No description provided for @printingItemDragLabel.
  ///
  /// In en, this message translates to:
  /// **'Drag {name} to another location'**
  String printingItemDragLabel(String name);

  /// No description provided for @printingItemMove.
  ///
  /// In en, this message translates to:
  /// **'Move item'**
  String get printingItemMove;

  /// No description provided for @printingItemMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to {name}'**
  String printingItemMoveTo(String name);

  /// No description provided for @printingItemOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Open details for {name}'**
  String printingItemOpenDetails(String name);

  /// No description provided for @printingItemTypeBottle.
  ///
  /// In en, this message translates to:
  /// **'Resin Bottle'**
  String get printingItemTypeBottle;

  /// No description provided for @printingItemTypeFilament.
  ///
  /// In en, this message translates to:
  /// **'Filament Spool'**
  String get printingItemTypeFilament;

  /// Confirmation message for job deletion
  ///
  /// In en, this message translates to:
  /// **'Delete this job? This cannot be undone.'**
  String get printingJobDeleteConfirm;

  /// Success snackbar after job deletion
  ///
  /// In en, this message translates to:
  /// **'Job deleted'**
  String get printingJobDeletedSnackbar;

  /// Delete job option in job tile popup menu
  ///
  /// In en, this message translates to:
  /// **'Delete job'**
  String get printingJobDeleteMenu;

  /// No description provided for @printingJobDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration (min)'**
  String get printingJobDuration;

  /// Edit job option in job tile popup menu
  ///
  /// In en, this message translates to:
  /// **'Edit job'**
  String get printingJobEditMenu;

  /// Primary CTA in job form sheet (create mode)
  ///
  /// In en, this message translates to:
  /// **'Add job'**
  String get printingJobFormCtaCreate;

  /// Primary CTA in job form sheet (edit mode)
  ///
  /// In en, this message translates to:
  /// **'Save job'**
  String get printingJobFormCtaEdit;

  /// Dismiss button in job form sheet
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get printingJobFormDismiss;

  /// Duration field label in job form sheet
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get printingJobFormDurationLabel;

  /// Error snackbar when job save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save job. Try again.'**
  String get printingJobFormError;

  /// Job name field label in job form sheet
  ///
  /// In en, this message translates to:
  /// **'Job name'**
  String get printingJobFormNameLabel;

  /// Notes field label in job form sheet
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get printingJobFormNotesLabel;

  /// Dialog body warning about spool weight adjustment on completed-boundary change (divergence #17)
  ///
  /// In en, this message translates to:
  /// **'Changing status to or from completed adjusts the parent spool\'s weightUsed. The spool\'s remaining weight will update to match.'**
  String get printingJobFormStatusChangeBody;

  /// Dialog title when editing job status across completed boundary
  ///
  /// In en, this message translates to:
  /// **'Change job status?'**
  String get printingJobFormStatusChangeTitle;

  /// Success snackbar after job creation
  ///
  /// In en, this message translates to:
  /// **'Job added'**
  String get printingJobFormSuccessCreate;

  /// Success snackbar after job edit
  ///
  /// In en, this message translates to:
  /// **'Job updated'**
  String get printingJobFormSuccessEdit;

  /// Sheet title for job form (create mode)
  ///
  /// In en, this message translates to:
  /// **'New Print Job'**
  String get printingJobFormTitleCreate;

  /// Sheet title for job form (edit mode)
  ///
  /// In en, this message translates to:
  /// **'Edit Job'**
  String get printingJobFormTitleEdit;

  /// Weight field label in job form sheet
  ///
  /// In en, this message translates to:
  /// **'Weight used (g)'**
  String get printingJobFormWeightLabel;

  /// No description provided for @printingJobName.
  ///
  /// In en, this message translates to:
  /// **'Job Name'**
  String get printingJobName;

  /// No description provided for @printingJobPrintedAt.
  ///
  /// In en, this message translates to:
  /// **'Printed At'**
  String get printingJobPrintedAt;

  /// No description provided for @printingJobPrinterName.
  ///
  /// In en, this message translates to:
  /// **'Printer Name'**
  String get printingJobPrinterName;

  /// No description provided for @printingJobs.
  ///
  /// In en, this message translates to:
  /// **'Print Jobs'**
  String get printingJobs;

  /// No description provided for @printingJobStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get printingJobStatus;

  /// No description provided for @printingJobStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get printingJobStatusCancelled;

  /// No description provided for @printingJobStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get printingJobStatusCompleted;

  /// No description provided for @printingJobStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get printingJobStatusFailed;

  /// No description provided for @printingJobStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get printingJobStatusInProgress;

  /// No description provided for @printingJobWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight Used (g)'**
  String get printingJobWeight;

  /// No description provided for @printingKanbanFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get printingKanbanFilter;

  /// No description provided for @printingKanbanSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search locations and items...'**
  String get printingKanbanSearchHint;

  /// Form label for the column count
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get printingLabelPresetColumns;

  /// Validator message when paperSize=custom and width or height is empty
  ///
  /// In en, this message translates to:
  /// **'Both width and height are required for custom paper size.'**
  String get printingLabelPresetCustomDimsRequired;

  /// Delete confirm dialog body explaining the destructive nature
  ///
  /// In en, this message translates to:
  /// **'This preset will be removed for everyone in this group. This can\'t be undone.'**
  String get printingLabelPresetDeleteBody;

  /// Destructive CTA label in the delete confirm dialog
  ///
  /// In en, this message translates to:
  /// **'Delete preset'**
  String get printingLabelPresetDeleteCta;

  /// Delete confirm dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete preset?'**
  String get printingLabelPresetDeleteTitle;

  /// Dialog title when editing an existing label preset
  ///
  /// In en, this message translates to:
  /// **'Edit preset'**
  String get printingLabelPresetEdit;

  /// Form label for the custom paper height (mm)
  ///
  /// In en, this message translates to:
  /// **'Height (mm)'**
  String get printingLabelPresetHeightMm;

  /// Form label for the bottom margin (mm)
  ///
  /// In en, this message translates to:
  /// **'Bottom margin (mm)'**
  String get printingLabelPresetMarginBottom;

  /// Form label for the left margin (mm)
  ///
  /// In en, this message translates to:
  /// **'Left margin (mm)'**
  String get printingLabelPresetMarginLeft;

  /// Validator message when a margin field is empty or negative
  ///
  /// In en, this message translates to:
  /// **'Margin must be ≥ 0.'**
  String get printingLabelPresetMarginRequired;

  /// Form label for the right margin (mm)
  ///
  /// In en, this message translates to:
  /// **'Right margin (mm)'**
  String get printingLabelPresetMarginRight;

  /// Form label for the top margin (mm)
  ///
  /// In en, this message translates to:
  /// **'Top margin (mm)'**
  String get printingLabelPresetMarginTop;

  /// Form label for the preset name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get printingLabelPresetNameLabel;

  /// Validator message when the preset name is empty
  ///
  /// In en, this message translates to:
  /// **'Name is required.'**
  String get printingLabelPresetNameRequired;

  /// Segment label for 62mm thermal paper size
  ///
  /// In en, this message translates to:
  /// **'62 mm'**
  String get printingLabelPresetPaperSize62mm;

  /// Segment label for A4 paper size
  ///
  /// In en, this message translates to:
  /// **'A4'**
  String get printingLabelPresetPaperSizeA4;

  /// Segment label for custom paper size
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get printingLabelPresetPaperSizeCustom;

  /// Form section label for the paper-size segmented control
  ///
  /// In en, this message translates to:
  /// **'Paper size'**
  String get printingLabelPresetPaperSizeLabel;

  /// Segment label for Letter paper size
  ///
  /// In en, this message translates to:
  /// **'Letter'**
  String get printingLabelPresetPaperSizeLetter;

  /// Form label for the per-item copy count
  ///
  /// In en, this message translates to:
  /// **'Copies per item'**
  String get printingLabelPresetPerItemCopies;

  /// Segment label for QR display mode both
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get printingLabelPresetQrModeBoth;

  /// Form section label for the QR display-mode segmented control
  ///
  /// In en, this message translates to:
  /// **'QR display mode'**
  String get printingLabelPresetQrModeLabel;

  /// Segment label for QR display mode none
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get printingLabelPresetQrModeNone;

  /// Segment label for QR display mode URL
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get printingLabelPresetQrModeUrl;

  /// Segment label for QR display mode webscheme
  ///
  /// In en, this message translates to:
  /// **'Web scheme'**
  String get printingLabelPresetQrModeWebscheme;

  /// Form label for the row count
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get printingLabelPresetRows;

  /// Snackbar message when saving a preset fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save preset.'**
  String get printingLabelPresetSaveError;

  /// Snackbar message after a successful preset creation
  ///
  /// In en, this message translates to:
  /// **'Preset created.'**
  String get printingLabelPresetsCreated;

  /// Snackbar message after a successful preset delete
  ///
  /// In en, this message translates to:
  /// **'Preset deleted.'**
  String get printingLabelPresetsDeleted;

  /// Empty-state message shown when no presets exist for the group
  ///
  /// In en, this message translates to:
  /// **'No presets yet — create one to get started.'**
  String get printingLabelPresetsListEmpty;

  /// Error-state message when fetching the label presets list fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load label presets.'**
  String get printingLabelPresetsListError;

  /// FAB + empty-state CTA label for creating a new label preset
  ///
  /// In en, this message translates to:
  /// **'New preset'**
  String get printingLabelPresetsNew;

  /// Settings screen navigation tile label for the label presets list
  ///
  /// In en, this message translates to:
  /// **'Label presets'**
  String get printingLabelPresetsSettingsLink;

  /// Title of the label presets list screen and the printing settings link
  ///
  /// In en, this message translates to:
  /// **'Label presets'**
  String get printingLabelPresetsTitle;

  /// Snackbar message after a successful preset update
  ///
  /// In en, this message translates to:
  /// **'Preset updated.'**
  String get printingLabelPresetsUpdated;

  /// Form label for the template name field
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get printingLabelPresetTemplate;

  /// Validator message when the template name exceeds 50 characters
  ///
  /// In en, this message translates to:
  /// **'Template must be 50 characters or fewer.'**
  String get printingLabelPresetTemplateTooLong;

  /// Form label for the custom paper width (mm)
  ///
  /// In en, this message translates to:
  /// **'Width (mm)'**
  String get printingLabelPresetWidthMm;

  /// Loading message for materials list
  ///
  /// In en, this message translates to:
  /// **'Loading materials...'**
  String get printingLoadingMaterials;

  /// Loading message for spool detail
  ///
  /// In en, this message translates to:
  /// **'Loading spool...'**
  String get printingLoadingSpool;

  /// Loading message for spool list
  ///
  /// In en, this message translates to:
  /// **'Loading spools...'**
  String get printingLoadingSpools;

  /// No description provided for @printingLocationColor.
  ///
  /// In en, this message translates to:
  /// **'Location Color'**
  String get printingLocationColor;

  /// No description provided for @printingLocationColorOption.
  ///
  /// In en, this message translates to:
  /// **'Color option {index}'**
  String printingLocationColorOption(int index);

  /// No description provided for @printingLocationEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Customize {name}'**
  String printingLocationEditTooltip(String name);

  /// No description provided for @printingLocationEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'No materials in this location. Move an item here or refresh the page.'**
  String get printingLocationEmptyDescription;

  /// Location field label on spool create screen
  ///
  /// In en, this message translates to:
  /// **'Location (optional)'**
  String get printingLocationFieldLabel;

  /// No description provided for @printingLocationIcon.
  ///
  /// In en, this message translates to:
  /// **'Location Icon'**
  String get printingLocationIcon;

  /// No description provided for @printingLocationIconOption.
  ///
  /// In en, this message translates to:
  /// **'Icon option {index}'**
  String printingLocationIconOption(int index);

  /// No description provided for @printingLocationItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String printingLocationItemCount(int count);

  /// Entry in the location picker that sets the selected location to null
  ///
  /// In en, this message translates to:
  /// **'Clear location'**
  String get printingLocationPickerClear;

  /// Empty-state copy in the location picker when /locations returns 0 rows
  ///
  /// In en, this message translates to:
  /// **'No locations yet'**
  String get printingLocationPickerEmpty;

  /// Title of the location picker bottom sheet on the spool form
  ///
  /// In en, this message translates to:
  /// **'Pick a location'**
  String get printingLocationPickerTitle;

  /// No description provided for @printingLocationReorderTooltip.
  ///
  /// In en, this message translates to:
  /// **'Reorder {name}'**
  String printingLocationReorderTooltip(String name);

  /// No description provided for @printingLocationResetCustomization.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get printingLocationResetCustomization;

  /// No description provided for @printingLocationsBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get printingLocationsBack;

  /// No description provided for @printingLocationsClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get printingLocationsClearFilters;

  /// No description provided for @printingLocationsClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get printingLocationsClearSearch;

  /// No description provided for @printingLocationsEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Locations will appear here after they are created or synchronized.'**
  String get printingLocationsEmptyDescription;

  /// No description provided for @printingLocationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No printing locations yet'**
  String get printingLocationsEmptyTitle;

  /// No description provided for @printingLocationsFilterCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No filters applied} =1{1 filter applied} other{{count} filters applied}}'**
  String printingLocationsFilterCount(int count);

  /// No description provided for @printingLocationsNoResultsDescription.
  ///
  /// In en, this message translates to:
  /// **'Change the search or clear the active filters to see more results.'**
  String get printingLocationsNoResultsDescription;

  /// No description provided for @printingLocationsNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching locations or materials'**
  String get printingLocationsNoResultsTitle;

  /// No description provided for @printingLocationsPartialLoadError.
  ///
  /// In en, this message translates to:
  /// **'Some location data may be outdated because the latest refresh failed.'**
  String get printingLocationsPartialLoadError;

  /// No description provided for @printingLocationsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh printing locations'**
  String get printingLocationsRefresh;

  /// No description provided for @printingLocationsResultsSummary.
  ///
  /// In en, this message translates to:
  /// **'{locationCount} locations · {itemCount} items'**
  String printingLocationsResultsSummary(int locationCount, int itemCount);

  /// No description provided for @printingLocationsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by location or material name'**
  String get printingLocationsSearchHint;

  /// No description provided for @printingLocationsSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search locations and materials'**
  String get printingLocationsSearchLabel;

  /// No description provided for @printingLocationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Organize printing materials by location and move them when needed.'**
  String get printingLocationsSubtitle;

  /// No description provided for @printingLocationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get printingLocationsTitle;

  /// No description provided for @printingLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get printingLowStock;

  /// No description provided for @printingLowStockAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount}g low'**
  String printingLowStockAmount(String amount);

  /// Section header for low stock rows
  ///
  /// In en, this message translates to:
  /// **'Low Stock Alerts'**
  String get printingLowStockSection;

  /// Label for the add manufacturer button
  ///
  /// In en, this message translates to:
  /// **'Add manufacturer'**
  String get printingManufacturersAddBtn;

  /// Tooltip for the add manufacturer button
  ///
  /// In en, this message translates to:
  /// **'Add manufacturer'**
  String get printingManufacturersAddTooltip;

  /// Label for delete action
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get printingManufacturersDelete;

  /// Message for the delete manufacturer confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? Linked filaments must be removed first.'**
  String printingManufacturersDeleteConfirm(String name);

  /// Generic delete error message
  ///
  /// In en, this message translates to:
  /// **'Failed to delete manufacturer. Try again.'**
  String get printingManufacturersDeleteErrorGeneric;

  /// Error message when trying to delete a referenced manufacturer
  ///
  /// In en, this message translates to:
  /// **'Cannot delete: filaments still reference this manufacturer.'**
  String get printingManufacturersDeleteErrorLinked;

  /// Snackbar message when a manufacturer is successfully deleted
  ///
  /// In en, this message translates to:
  /// **'Manufacturer \"{name}\" deleted.'**
  String printingManufacturersDeleteSuccess(String name);

  /// Title for the delete manufacturer confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete manufacturer'**
  String get printingManufacturersDeleteTitle;

  /// Comment field label
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get printingManufacturersDialogCommentLabel;

  /// Create button label
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get printingManufacturersDialogCreate;

  /// Error message when creating manufacturer fails
  ///
  /// In en, this message translates to:
  /// **'Failed to create manufacturer. Try again.'**
  String get printingManufacturersDialogCreateError;

  /// Success message when creating manufacturer succeeds
  ///
  /// In en, this message translates to:
  /// **'Manufacturer created.'**
  String get printingManufacturersDialogCreateSuccess;

  /// Title for creating manufacturer dialog
  ///
  /// In en, this message translates to:
  /// **'Create Manufacturer'**
  String get printingManufacturersDialogCreateTitle;

  /// Cancel button label
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get printingManufacturersDialogDismiss;

  /// Title for editing manufacturer dialog
  ///
  /// In en, this message translates to:
  /// **'Edit Manufacturer'**
  String get printingManufacturersDialogEditTitle;

  /// Name field label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get printingManufacturersDialogNameLabel;

  /// Validation error for empty name
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get printingManufacturersDialogNameRequired;

  /// Save button label
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get printingManufacturersDialogSave;

  /// Error message when updating manufacturer fails
  ///
  /// In en, this message translates to:
  /// **'Failed to update manufacturer. Try again.'**
  String get printingManufacturersDialogUpdateError;

  /// Success message when updating manufacturer succeeds
  ///
  /// In en, this message translates to:
  /// **'Manufacturer updated.'**
  String get printingManufacturersDialogUpdateSuccess;

  /// Weight field label
  ///
  /// In en, this message translates to:
  /// **'Empty spool weight (g, optional)'**
  String get printingManufacturersDialogWeightLabel;

  /// Label for edit action
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get printingManufacturersEdit;

  /// Subtitle shown for empty search results
  ///
  /// In en, this message translates to:
  /// **'No manufacturers matching \"{query}\" were found.'**
  String printingManufacturersEmptySearchSubtitle(String query);

  /// Title shown when search returns empty results
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get printingManufacturersEmptySearchTitle;

  /// Subtitle explaining how to add manufacturers
  ///
  /// In en, this message translates to:
  /// **'Add your filament/printer manufacturers here. Spools can link back to them.'**
  String get printingManufacturersEmptyStateSubtitle;

  /// Title shown when there are no manufacturers in the system
  ///
  /// In en, this message translates to:
  /// **'No manufacturers yet'**
  String get printingManufacturersEmptyStateTitle;

  /// Actions column header
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get printingManufacturersHeaderActions;

  /// Comment column header
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get printingManufacturersHeaderComment;

  /// Name column header
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get printingManufacturersHeaderName;

  /// Error message when loading fails
  ///
  /// In en, this message translates to:
  /// **'Could not load manufacturers.'**
  String get printingManufacturersLoadError;

  /// Loading message
  ///
  /// In en, this message translates to:
  /// **'Loading manufacturers...'**
  String get printingManufacturersLoading;

  /// Hint text for the manufacturer search field
  ///
  /// In en, this message translates to:
  /// **'Search manufacturers...'**
  String get printingManufacturersSearchHint;

  /// Title of the manufacturers screen
  ///
  /// In en, this message translates to:
  /// **'Manufacturers'**
  String get printingManufacturersTitle;

  /// Tooltip/Label for grid view mode
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get printingManufacturersViewGrid;

  /// Tooltip/Label for list view mode
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get printingManufacturersViewList;

  /// Tooltip/Label for table view mode
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get printingManufacturersViewTable;

  /// No description provided for @printingMaterialBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Material Breakdown'**
  String get printingMaterialBreakdown;

  /// No description provided for @printingMaterialDonutGramsTotal.
  ///
  /// In en, this message translates to:
  /// **'g total'**
  String get printingMaterialDonutGramsTotal;

  /// Semantics label for material donut chart
  ///
  /// In en, this message translates to:
  /// **'Usage by material type donut chart'**
  String get printingMaterialDonutSemantics;

  /// Material field label on spool create screen
  ///
  /// In en, this message translates to:
  /// **'Material / Filament'**
  String get printingMaterialFieldLabel;

  /// No description provided for @printingMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get printingMaterials;

  /// Empty state body for materials
  ///
  /// In en, this message translates to:
  /// **'Add filaments and resins to use when creating spools.'**
  String get printingMaterialsEmptyBody;

  /// Empty state CTA for materials
  ///
  /// In en, this message translates to:
  /// **'Add material'**
  String get printingMaterialsEmptyCta;

  /// Empty state heading for materials
  ///
  /// In en, this message translates to:
  /// **'No materials yet'**
  String get printingMaterialsEmptyHeading;

  /// Subtitle when search has no results
  ///
  /// In en, this message translates to:
  /// **'No materials match your search \"{query}\".'**
  String printingMaterialsEmptySearchSubtitle(String query);

  /// Title when search has no results
  ///
  /// In en, this message translates to:
  /// **'No materials found'**
  String get printingMaterialsEmptySearchTitle;

  /// Error state message on materials screen
  ///
  /// In en, this message translates to:
  /// **'Could not load materials. Try again.'**
  String get printingMaterialsErrorState;

  /// Clear all filters button label
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get printingMaterialsFilterClear;

  /// Filter by manufacturer label
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get printingMaterialsFilterManufacturer;

  /// Filter by material type label
  ///
  /// In en, this message translates to:
  /// **'Material Type'**
  String get printingMaterialsFilterMaterial;

  /// Title of the filter modal / sheet
  ///
  /// In en, this message translates to:
  /// **'Filter Materials'**
  String get printingMaterialsFilterTitle;

  /// Filter by type label
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get printingMaterialsFilterType;

  /// Tooltip for manufacturers icon button in AppBar
  ///
  /// In en, this message translates to:
  /// **'Manufacturers'**
  String get printingMaterialsManufacturersTooltip;

  /// Search field hint on materials screen
  ///
  /// In en, this message translates to:
  /// **'Search materials...'**
  String get printingMaterialsSearchHint;

  /// AppBar title for Materials screen
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get printingMaterialsTitle;

  /// Tooltip for the Materials icon button in Printing Dashboard AppBar
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get printingMaterialsTooltip;

  /// Tooltip or label for grid view mode
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get printingMaterialsViewGrid;

  /// Tooltip or label for list view mode
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get printingMaterialsViewList;

  /// No description provided for @printingMetadataSection.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get printingMetadataSection;

  /// No description provided for @printingMultiColorDirection.
  ///
  /// In en, this message translates to:
  /// **'Multi-Color Direction'**
  String get printingMultiColorDirection;

  /// No description provided for @printingMultiColorDirectionCoaxial.
  ///
  /// In en, this message translates to:
  /// **'Coaxial'**
  String get printingMultiColorDirectionCoaxial;

  /// No description provided for @printingMultiColorDirectionLongitudinal.
  ///
  /// In en, this message translates to:
  /// **'Longitudinal'**
  String get printingMultiColorDirectionLongitudinal;

  /// No description provided for @printingMultiColorDirectionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Requires ≥ 2 colors'**
  String get printingMultiColorDirectionTooltip;

  /// AppBar title for Create Spool screen
  ///
  /// In en, this message translates to:
  /// **'New Spool'**
  String get printingNewSpoolTitle;

  /// Notes field label on spool create screen
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get printingNotesFieldLabel;

  /// Opened date field label on spool create screen
  ///
  /// In en, this message translates to:
  /// **'Opened'**
  String get printingOpenedFieldLabel;

  /// Non-blocking error shown when cached printing data remains available.
  ///
  /// In en, this message translates to:
  /// **'Some printing data could not be updated. Previously loaded information is still shown.'**
  String get printingPartialErrorMessage;

  /// No description provided for @printingPattern.
  ///
  /// In en, this message translates to:
  /// **'Pattern'**
  String get printingPattern;

  /// No description provided for @printingPatternMarble.
  ///
  /// In en, this message translates to:
  /// **'Marble'**
  String get printingPatternMarble;

  /// No description provided for @printingPatternSparkle.
  ///
  /// In en, this message translates to:
  /// **'Sparkle'**
  String get printingPatternSparkle;

  /// Price field label on spool create screen
  ///
  /// In en, this message translates to:
  /// **'Price (optional)'**
  String get printingPriceFieldLabel;

  /// Three-state API key picker option to clear the existing key
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get printingPrinterApiKeyClear;

  /// Confirmation when clearing the API key on an existing printer
  ///
  /// In en, this message translates to:
  /// **'Clear the existing API key?'**
  String get printingPrinterApiKeyClearConfirm;

  /// Three-state API key picker option to keep the existing key
  ///
  /// In en, this message translates to:
  /// **'Keep existing'**
  String get printingPrinterApiKeyKeep;

  /// Indicator value on the printer detail Connection section when no API key is stored
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get printingPrinterApiKeyNotSet;

  /// Three-state API key picker option to set a new key
  ///
  /// In en, this message translates to:
  /// **'Set new key'**
  String get printingPrinterApiKeySet;

  /// Hint text for the new API key input
  ///
  /// In en, this message translates to:
  /// **'Set a new API key (X-Api-Key header)'**
  String get printingPrinterApiKeySetHint;

  /// Indicator value on the printer detail Connection section when an API key is stored
  ///
  /// In en, this message translates to:
  /// **'Stored'**
  String get printingPrinterApiKeyStored;

  /// Success snackbar after printer creation
  ///
  /// In en, this message translates to:
  /// **'Printer added'**
  String get printingPrinterCreatedSnackbar;

  /// Confirmation message for printer deletion
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This stops the monitoring goroutine.'**
  String printingPrinterDeleteConfirm(String name);

  /// Success snackbar after printer deletion
  ///
  /// In en, this message translates to:
  /// **'Printer deleted'**
  String get printingPrinterDeletedSnackbar;

  /// Tooltip for the delete printer action
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get printingPrinterDeleteTooltip;

  /// Fallback AppBar title for printer detail screen
  ///
  /// In en, this message translates to:
  /// **'Printer Detail'**
  String get printingPrinterDetailFallbackTitle;

  /// Tooltip for the edit printer icon button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get printingPrinterEditTooltip;

  /// Error state message for printers screen
  ///
  /// In en, this message translates to:
  /// **'Could not load printers. Try again.'**
  String get printingPrinterErrorState;

  /// Active spool field label in printer form sheet
  ///
  /// In en, this message translates to:
  /// **'Active spool'**
  String get printingPrinterFieldActiveSpool;

  /// API key field label in printer form sheet
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get printingPrinterFieldApiKey;

  /// Name field label in printer form sheet
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get printingPrinterFieldName;

  /// Moonraker URL field label in printer form sheet
  ///
  /// In en, this message translates to:
  /// **'Moonraker URL'**
  String get printingPrinterFieldUrl;

  /// Sheet title in create mode
  ///
  /// In en, this message translates to:
  /// **'Add printer'**
  String get printingPrinterFormCreateTitle;

  /// Sheet title in edit mode
  ///
  /// In en, this message translates to:
  /// **'Edit printer'**
  String get printingPrinterFormEditTitle;

  /// Loading message for printer detail
  ///
  /// In en, this message translates to:
  /// **'Loading printer...'**
  String get printingPrinterLoading;

  /// Validator error when the printer name field is empty
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get printingPrinterNameRequired;

  /// Placeholder text when no active spool is set
  ///
  /// In en, this message translates to:
  /// **'No active spool'**
  String get printingPrinterNoActiveSpool;

  /// Fallback message inside the spool picker when the spools list is empty
  ///
  /// In en, this message translates to:
  /// **'No spools available'**
  String get printingPrinterNoSpoolsAvailable;

  /// Error message when printer not found
  ///
  /// In en, this message translates to:
  /// **'Printer not found.'**
  String get printingPrinterNotFound;

  /// Action button when printer not found
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get printingPrinterNotFoundAction;

  /// Label for the spool picker dialog button and dialog title
  ///
  /// In en, this message translates to:
  /// **'Choose spool'**
  String get printingPrinterPickSpool;

  /// Restart banner shown on the edit form (divergence #7+#19)
  ///
  /// In en, this message translates to:
  /// **'Editing will restart the WebSocket connection.'**
  String get printingPrinterRestartBanner;

  /// Tooltip for Add printer icon button in Printers AppBar
  ///
  /// In en, this message translates to:
  /// **'Add printer'**
  String get printingPrintersAddTooltip;

  /// Error snackbar when printer save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save printer. Try again.'**
  String get printingPrinterSaveErrorSnackbar;

  /// Section header for actions section on printer detail
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get printingPrinterSectionActions;

  /// Section header for active spool section on printer detail
  ///
  /// In en, this message translates to:
  /// **'Active spool'**
  String get printingPrinterSectionActiveSpool;

  /// Section header for connection section on printer detail
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get printingPrinterSectionConnection;

  /// Section header for monitoring section on printer detail
  ///
  /// In en, this message translates to:
  /// **'Monitoring'**
  String get printingPrinterSectionMonitoring;

  /// Empty state body for printers list
  ///
  /// In en, this message translates to:
  /// **'Add a Klipper/Moonraker printer to start tracking jobs.'**
  String get printingPrintersEmptyBody;

  /// Empty state CTA for printers list
  ///
  /// In en, this message translates to:
  /// **'Add printer'**
  String get printingPrintersEmptyCta;

  /// Empty state heading for printers list
  ///
  /// In en, this message translates to:
  /// **'No printers yet'**
  String get printingPrintersEmptyHeading;

  /// Loading message for printers list
  ///
  /// In en, this message translates to:
  /// **'Loading printers...'**
  String get printingPrintersLoading;

  /// Status chip label when printer status is connecting
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get printingPrinterStatusConnecting;

  /// Status chip label when printer status is disconnected
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get printingPrinterStatusDisconnected;

  /// Status chip label when printer status is error
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get printingPrinterStatusError;

  /// Status chip label when printer status is paused
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get printingPrinterStatusPaused;

  /// Status chip label when printer status is printing
  ///
  /// In en, this message translates to:
  /// **'Printing'**
  String get printingPrinterStatusPrinting;

  /// Status chip label when printer status is ready
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get printingPrinterStatusReady;

  /// AppBar title for the Printers list screen
  ///
  /// In en, this message translates to:
  /// **'Printers'**
  String get printingPrintersTitle;

  /// Tooltip for Printers icon button on the Printing Dashboard AppBar
  ///
  /// In en, this message translates to:
  /// **'Printers'**
  String get printingPrintersTooltip;

  /// Inline test-connection button label
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get printingPrinterTestConnectionButton;

  /// Prefix on the failure snackbar (followed by server message)
  ///
  /// In en, this message translates to:
  /// **'Test failed'**
  String get printingPrinterTestFailure;

  /// Snackbar when a connection test returns success=true
  ///
  /// In en, this message translates to:
  /// **'Connected successfully ({version})'**
  String printingPrinterTestSuccess(String version);

  /// Snackbar fallback when version is empty
  ///
  /// In en, this message translates to:
  /// **'Connected successfully'**
  String get printingPrinterTestSuccessNoVersion;

  /// Tooltip for the test connection icon button
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get printingPrinterTestTooltip;

  /// Snackbar when toggle mutation fails
  ///
  /// In en, this message translates to:
  /// **'Could not toggle monitoring. Try again.'**
  String get printingPrinterToggleFailedSnackbar;

  /// Switch label for the monitoring toggle in printer form sheet and detail
  ///
  /// In en, this message translates to:
  /// **'Enable monitoring'**
  String get printingPrinterToggleMonitoring;

  /// Unassign spool button label in form sheet
  ///
  /// In en, this message translates to:
  /// **'Unassign spool'**
  String get printingPrinterUnassignSpool;

  /// Unassign confirmation dialog message
  ///
  /// In en, this message translates to:
  /// **'Unassign the active spool?'**
  String get printingPrinterUnassignSpoolConfirm;

  /// Success snackbar after printer update
  ///
  /// In en, this message translates to:
  /// **'Printer updated'**
  String get printingPrinterUpdatedSnackbar;

  /// Validator error when the printer URL field is empty
  ///
  /// In en, this message translates to:
  /// **'URL is required'**
  String get printingPrinterUrlRequired;

  /// Section header for print jobs on spool detail
  ///
  /// In en, this message translates to:
  /// **'Print Jobs'**
  String get printingPrintJobsSection;

  /// No description provided for @printingPrintLabel.
  ///
  /// In en, this message translates to:
  /// **'Print Label'**
  String get printingPrintLabel;

  /// No description provided for @printingPrintTempMax.
  ///
  /// In en, this message translates to:
  /// **'Max Print Temp (C)'**
  String get printingPrintTempMax;

  /// No description provided for @printingPrintTempMin.
  ///
  /// In en, this message translates to:
  /// **'Min Print Temp (C)'**
  String get printingPrintTempMin;

  /// Purchased date field label on spool create screen
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get printingPurchasedFieldLabel;

  /// Inline fallback when a QR mode requires baseUrl but none is configured
  ///
  /// In en, this message translates to:
  /// **'Configure server URL in Settings to render this QR.'**
  String get printingQrMissingBaseUrl;

  /// Section heading for printing dashboard shortcuts.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get printingQuickActionsSection;

  /// Tooltip and accessibility label for refreshing the printing dashboard.
  ///
  /// In en, this message translates to:
  /// **'Refresh printing dashboard'**
  String get printingRefreshTooltip;

  /// No description provided for @printingRemaining.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Remaining'**
  String printingRemaining(Object percent);

  /// Helper text clarifying remaining weight field is informational only
  ///
  /// In en, this message translates to:
  /// **'Used to verify entry — not stored separately'**
  String get printingRemainingWeightHint;

  /// Remaining weight field label on spool create screen
  ///
  /// In en, this message translates to:
  /// **'Remaining weight (g)'**
  String get printingRemainingWeightLabel;

  /// Save action button on Create Spool screen
  ///
  /// In en, this message translates to:
  /// **'Save Spool'**
  String get printingSaveSpoolAction;

  /// Accessibility label for the scanner close button
  ///
  /// In en, this message translates to:
  /// **'Close scanner'**
  String get printingScanSpoolCloseSemantic;

  /// Helper text shown on the desktop manual spool lookup view
  ///
  /// In en, this message translates to:
  /// **'Paste a Hoomi spool QR payload — `WEB+HOOMI:S-{id}` or a /printing/spools/{id} URL'**
  String printingScanSpoolDesktopHelper(Object id);

  /// Title of the desktop manual spool lookup view
  ///
  /// In en, this message translates to:
  /// **'Manual spool lookup'**
  String get printingScanSpoolDesktopTitle;

  /// Tooltip for the printing-dashboard scan-spool FAB
  ///
  /// In en, this message translates to:
  /// **'Scan spool'**
  String get printingScanSpoolFabTooltip;

  /// Secondary action label that opens the printing scanner from the generic scanner/manual lookup surfaces
  ///
  /// In en, this message translates to:
  /// **'Look up a Hoomi spool'**
  String get printingScanSpoolFallbackAction;

  /// Bottom-strip instruction text on the printing QR scanner screen
  ///
  /// In en, this message translates to:
  /// **'Point your camera at a Hoomi spool label'**
  String get printingScanSpoolInstruction;

  /// Snackbar message when a scanned code does not match the Hoomi spool URI forms
  ///
  /// In en, this message translates to:
  /// **'This code doesn\'t point to a Hoomi spool'**
  String get printingScanSpoolInvalidCode;

  /// CTA on the invalid-code sheet to resume scanning
  ///
  /// In en, this message translates to:
  /// **'Scan another spool'**
  String get printingScanSpoolInvalidCta;

  /// Hint text for the manual spool-lookup field
  ///
  /// In en, this message translates to:
  /// **'Or paste a spool link'**
  String get printingScanSpoolManualHint;

  /// Manual spool-lookup submit button label
  ///
  /// In en, this message translates to:
  /// **'Look up spool'**
  String get printingScanSpoolManualSubmit;

  /// Title of the printing QR scanner screen
  ///
  /// In en, this message translates to:
  /// **'Scan spool QR'**
  String get printingScanSpoolTitle;

  /// See all action label in Active Spools section
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get printingSeeAll;

  /// Screen-reader label for printing spool multi-selection mode.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Selection mode. 1 spool selected.} other{Selection mode. {count} spools selected.}}'**
  String printingSelectionModeSemantics(int count);

  /// Informational note shown below the export card on the Backup tab
  ///
  /// In en, this message translates to:
  /// **'Exports include all spools, filaments, manufacturers, print jobs, custom fields, and settings.'**
  String get printingSettingsBackupNote;

  /// Helper text below the external-catalog toggle
  ///
  /// In en, this message translates to:
  /// **'When on, the backend may refresh the cached catalog. Browsing and importing still work when off.'**
  String get printingSettingsCatalogToggleHelper;

  /// Toggle label on the Printing settings screen for external-catalog sync
  ///
  /// In en, this message translates to:
  /// **'External catalog synchronization'**
  String get printingSettingsCatalogToggleLabel;

  /// Hint text shown at the top of the dashboard widgets configuration tab
  ///
  /// In en, this message translates to:
  /// **'Drag items to reorder. Toggle visibility with the switch.'**
  String get printingSettingsDashboardHint;

  /// Error-state message for the Printing settings screen
  ///
  /// In en, this message translates to:
  /// **'Could not load settings. Try again.'**
  String get printingSettingsError;

  /// No description provided for @printingSettingsExtraFieldsLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom Fields'**
  String get printingSettingsExtraFieldsLabel;

  /// Label for the analytics window months field
  ///
  /// In en, this message translates to:
  /// **'Analytics window (months)'**
  String get printingSettingsFieldAnalyticsWindow;

  /// Label for the low-stock threshold slider on the Printing settings screen
  ///
  /// In en, this message translates to:
  /// **'Low-stock threshold'**
  String get printingSettingsFieldLowStock;

  /// Label for the spool weight history retention months field
  ///
  /// In en, this message translates to:
  /// **'History retention (months)'**
  String get printingSettingsFieldRetention;

  /// Section header for the analytics and history settings card
  ///
  /// In en, this message translates to:
  /// **'Analytics & history'**
  String get printingSettingsGeneralSectionAnalytics;

  /// Section header for the integrations card on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get printingSettingsGeneralSectionIntegrations;

  /// Section header for the stock management settings card
  ///
  /// In en, this message translates to:
  /// **'Stock management'**
  String get printingSettingsGeneralSectionStock;

  /// Loading-state message for the Printing settings screen
  ///
  /// In en, this message translates to:
  /// **'Loading settings…'**
  String get printingSettingsLoading;

  /// Helper text below the low-stock threshold slider
  ///
  /// In en, this message translates to:
  /// **'Spools below this remaining percentage are flagged low (drives the printing.spool.low notification).'**
  String get printingSettingsLowStockHelper;

  /// Validator when a months field is outside the 1-120 bounds
  ///
  /// In en, this message translates to:
  /// **'Enter a value between 1 and 120'**
  String get printingSettingsMonthsRange;

  /// Validator when a months field is empty
  ///
  /// In en, this message translates to:
  /// **'Enter a number of months'**
  String get printingSettingsMonthsRequired;

  /// Section header for the quick-links row on the general settings tab
  ///
  /// In en, this message translates to:
  /// **'Quick links'**
  String get printingSettingsQuickLinks;

  /// Save button label on the Printing settings screen
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get printingSettingsSave;

  /// Success snackbar after saving Printing settings
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get printingSettingsSavedSnackbar;

  /// Error snackbar when Printing settings save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save settings. Try again.'**
  String get printingSettingsSaveError;

  /// Label for the per-user dashboard-config entry on the entry sheet
  ///
  /// In en, this message translates to:
  /// **'Dashboard widgets'**
  String get printingSettingsSheetDashboardEntry;

  /// Label for the per-group Printing settings entry on the entry sheet
  ///
  /// In en, this message translates to:
  /// **'Module settings'**
  String get printingSettingsSheetSettingsEntry;

  /// Title of the settings entry sheet on the Printing dashboard
  ///
  /// In en, this message translates to:
  /// **'Printing settings'**
  String get printingSettingsSheetTitle;

  /// Title of the Printing settings screen
  ///
  /// In en, this message translates to:
  /// **'Printing settings'**
  String get printingSettingsTitle;

  /// Tooltip for the Settings entry icon in the Printing dashboard AppBar
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get printingSettingsTooltip;

  /// Banner shown at the top of the general settings tab when there are unsaved changes
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes'**
  String get printingSettingsUnsavedBanner;

  /// Discard button on the unsaved-changes banner
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get printingSettingsUnsavedDiscard;

  /// No description provided for @printingSpendByQuarter.
  ///
  /// In en, this message translates to:
  /// **'Spend by Quarter'**
  String get printingSpendByQuarter;

  /// Semantics label for spend chart
  ///
  /// In en, this message translates to:
  /// **'Quarterly spend line chart'**
  String get printingSpendChartSemantics;

  /// Title for quarterly spend line chart
  ///
  /// In en, this message translates to:
  /// **'Quarterly Spend'**
  String get printingSpendChartTitle;

  /// Section header for spend chart
  ///
  /// In en, this message translates to:
  /// **'Spend'**
  String get printingSpendSection;

  /// Success snackbar after spool is added
  ///
  /// In en, this message translates to:
  /// **'Spool added'**
  String get printingSpoolAddedSnackbar;

  /// No description provided for @printingSpoolArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get printingSpoolArchived;

  /// Snackbar surfaced when a spool flips to autoArchived
  ///
  /// In en, this message translates to:
  /// **'Spool \"{name}\" auto-archived (empty)'**
  String printingSpoolAutoArchivedSnackbar(String name);

  /// Chip label on a spool card when autoArchived is true and archived is false
  ///
  /// In en, this message translates to:
  /// **'Auto-archived'**
  String get printingSpoolCardAutoArchived;

  /// No description provided for @printingSpoolCardAutoArchivedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Spool was archived automatically when empty'**
  String get printingSpoolCardAutoArchivedTooltip;

  /// No description provided for @printingSpoolCardSemanticsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{name}, {remaining}g remaining'**
  String printingSpoolCardSemanticsRemaining(Object name, Object remaining);

  /// Chip label on a spool card when archived is true (user action)
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get printingSpoolCardUserArchived;

  /// No description provided for @printingSpoolCardUserArchivedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Spool was archived manually'**
  String get printingSpoolCardUserArchivedTooltip;

  /// Success snackbar after spool deletion
  ///
  /// In en, this message translates to:
  /// **'Spool deleted'**
  String get printingSpoolDeletedSnackbar;

  /// No description provided for @printingSpoolDetail.
  ///
  /// In en, this message translates to:
  /// **'Spool Details'**
  String get printingSpoolDetail;

  /// Fallback AppBar title for Spool Detail screen
  ///
  /// In en, this message translates to:
  /// **'Spool Detail'**
  String get printingSpoolDetailFallbackTitle;

  /// No description provided for @printingSpoolEditMenu.
  ///
  /// In en, this message translates to:
  /// **'Edit Spool'**
  String get printingSpoolEditMenu;

  /// No description provided for @printingSpoolEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit this spool'**
  String get printingSpoolEditTooltip;

  /// Error state when fetching the label image fails
  ///
  /// In en, this message translates to:
  /// **'Could not load label'**
  String get printingSpoolLabelLoadError;

  /// Loading state shown while the label image is fetched
  ///
  /// In en, this message translates to:
  /// **'Loading label…'**
  String get printingSpoolLabelLoading;

  /// Overflow menu entry on the spool detail screen to open the label preview sheet (Phase 92)
  ///
  /// In en, this message translates to:
  /// **'Spool label'**
  String get printingSpoolLabelMenu;

  /// Print action button on the label preview sheet
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get printingSpoolLabelPrint;

  /// Snackbar when the print submission fails
  ///
  /// In en, this message translates to:
  /// **'Could not send to printer'**
  String get printingSpoolLabelPrintError;

  /// Snackbar after a successful print submission
  ///
  /// In en, this message translates to:
  /// **'Sent to default printer'**
  String get printingSpoolLabelPrintSent;

  /// Save action button on the label preview sheet
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get printingSpoolLabelSave;

  /// Snackbar when the local save/share fails
  ///
  /// In en, this message translates to:
  /// **'Could not save label'**
  String get printingSpoolLabelSaveError;

  /// Title of the label preview bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Spool label'**
  String get printingSpoolLabelTitle;

  /// No description provided for @printingSpoolLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get printingSpoolLocation;

  /// No description provided for @printingSpoolLotNumber.
  ///
  /// In en, this message translates to:
  /// **'Lot Number'**
  String get printingSpoolLotNumber;

  /// No description provided for @printingSpoolLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get printingSpoolLowStock;

  /// No description provided for @printingSpoolNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get printingSpoolNotes;

  /// Error message when spool not found
  ///
  /// In en, this message translates to:
  /// **'Spool not found.'**
  String get printingSpoolNotFound;

  /// Action button when spool not found
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get printingSpoolNotFoundAction;

  /// No description provided for @printingSpoolOpenedAt.
  ///
  /// In en, this message translates to:
  /// **'Opened Date'**
  String get printingSpoolOpenedAt;

  /// No description provided for @printingSpoolPercentRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get printingSpoolPercentRemaining;

  /// No description provided for @printingSpoolPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get printingSpoolPrice;

  /// No description provided for @printingSpoolPurchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get printingSpoolPurchaseDate;

  /// No description provided for @printingSpools.
  ///
  /// In en, this message translates to:
  /// **'Spools'**
  String get printingSpools;

  /// Error snackbar when spool save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save spool. Try again.'**
  String get printingSpoolSaveErrorSnackbar;

  /// Empty state for PrintingSpoolsWidget
  ///
  /// In en, this message translates to:
  /// **'No active spools.'**
  String get printingSpoolsWidgetEmpty;

  /// Error banner message in PrintingSpoolsWidget
  ///
  /// In en, this message translates to:
  /// **'Failed to load active spools. Tap to try again.'**
  String get printingSpoolsWidgetError;

  /// Header for PrintingSpoolsWidget on dashboard
  ///
  /// In en, this message translates to:
  /// **'3D Printing'**
  String get printingSpoolsWidgetHeader;

  /// View all action in PrintingSpoolsWidget
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get printingSpoolsWidgetViewAll;

  /// No description provided for @printingSpoolUnknownFilament.
  ///
  /// In en, this message translates to:
  /// **'Unknown filament'**
  String get printingSpoolUnknownFilament;

  /// No description provided for @printingSpoolUpdatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Spool updated'**
  String get printingSpoolUpdatedSnackbar;

  /// No description provided for @printingSpoolVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume (ml)'**
  String get printingSpoolVolume;

  /// No description provided for @printingSpoolWeight.
  ///
  /// In en, this message translates to:
  /// **'Total Weight (g)'**
  String get printingSpoolWeight;

  /// No description provided for @printingSpoolWeightRemaining.
  ///
  /// In en, this message translates to:
  /// **'Weight Remaining (g)'**
  String get printingSpoolWeightRemaining;

  /// No description provided for @printingSpoolWeightUsed.
  ///
  /// In en, this message translates to:
  /// **'Weight Used (g)'**
  String get printingSpoolWeightUsed;

  /// Stat card label for active spools count
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get printingStatsActive;

  /// Stat card label for print job success rate
  ///
  /// In en, this message translates to:
  /// **'Success Rate'**
  String get printingStatsSuccessRate;

  /// Stat card label for total spend
  ///
  /// In en, this message translates to:
  /// **'Total Spend'**
  String get printingStatsTotalSpend;

  /// Stat card label for total spools count
  ///
  /// In en, this message translates to:
  /// **'Total Spools'**
  String get printingStatsTotalSpools;

  /// Stat card label for total weight used
  ///
  /// In en, this message translates to:
  /// **'Weight Used'**
  String get printingStatsWeightUsed;

  /// No description provided for @printingSuccessRate.
  ///
  /// In en, this message translates to:
  /// **'Success Rate'**
  String get printingSuccessRate;

  /// No description provided for @printingTotalJobs.
  ///
  /// In en, this message translates to:
  /// **'Total Jobs'**
  String get printingTotalJobs;

  /// No description provided for @printingTotalSpend.
  ///
  /// In en, this message translates to:
  /// **'Total Spend'**
  String get printingTotalSpend;

  /// No description provided for @printingTranslucent.
  ///
  /// In en, this message translates to:
  /// **'Translucent'**
  String get printingTranslucent;

  /// No description provided for @printingTriStateNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get printingTriStateNotSet;

  /// No description provided for @printingUnknownMaterial.
  ///
  /// In en, this message translates to:
  /// **'Unknown Material'**
  String get printingUnknownMaterial;

  /// Validation error when no material selected
  ///
  /// In en, this message translates to:
  /// **'Select a filament'**
  String get printingValidationNoMaterial;

  /// Validation error when no weight entered
  ///
  /// In en, this message translates to:
  /// **'Enter initial weight'**
  String get printingValidationNoWeight;

  /// Validation error when remaining weight exceeds initial
  ///
  /// In en, this message translates to:
  /// **'Must not exceed initial weight'**
  String get printingValidationWeightExceeds;

  /// No description provided for @printingViewKanban.
  ///
  /// In en, this message translates to:
  /// **'Kanban View'**
  String get printingViewKanban;

  /// No description provided for @printingViewList.
  ///
  /// In en, this message translates to:
  /// **'List View'**
  String get printingViewList;

  /// No description provided for @printingViscosity.
  ///
  /// In en, this message translates to:
  /// **'Viscosity'**
  String get printingViscosity;

  /// No description provided for @printingWavelength.
  ///
  /// In en, this message translates to:
  /// **'Wavelength (nm)'**
  String get printingWavelength;

  /// Hint text under the weight input showing remaining capacity vs total and used
  ///
  /// In en, this message translates to:
  /// **'Remaining capacity: {max} g (of {total} g total, {used} g used)'**
  String printingWeightAdjustCapacityHint(
    String max,
    String total,
    String used,
  );

  /// Dismiss button in weight adjust sheet
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get printingWeightAdjustDismiss;

  /// Error snackbar when weight adjustment fails
  ///
  /// In en, this message translates to:
  /// **'Could not update weight. Try again.'**
  String get printingWeightAdjustError;

  /// Inline error when scale tab gross weight is at or below the empty-spool tare
  ///
  /// In en, this message translates to:
  /// **'Gross weight must exceed empty spool weight'**
  String get printingWeightAdjustErrorBelowTare;

  /// Inline error when both weight and length fields are supplied
  ///
  /// In en, this message translates to:
  /// **'Choose one of: weight or length'**
  String get printingWeightAdjustErrorChooseOne;

  /// Inline error surfaced when the server returns HTTP 409 (optimistic-concurrency retry exhaustion). Retry button rendered next to the message.
  ///
  /// In en, this message translates to:
  /// **'Spool was modified by another operation. Retry?'**
  String get printingWeightAdjustErrorConflict;

  /// Message shown after a 409 retry attempt also fails. Close button replaces the retry button.
  ///
  /// In en, this message translates to:
  /// **'Could not apply change. Close the sheet and try again.'**
  String get printingWeightAdjustErrorConflictFinal;

  /// Generic inline error for unexpected 422 responses
  ///
  /// In en, this message translates to:
  /// **'Invalid value. Check the input and try again.'**
  String get printingWeightAdjustErrorGeneric;

  /// Inline error when a numeric field is negative
  ///
  /// In en, this message translates to:
  /// **'Value must be non-negative'**
  String get printingWeightAdjustErrorNegative;

  /// Label for the gross weight field in from-scale tab
  ///
  /// In en, this message translates to:
  /// **'Gross weight (g)'**
  String get printingWeightAdjustFieldGrossWeight;

  /// Field label for weight in weight adjust sheet
  ///
  /// In en, this message translates to:
  /// **'New weight (g)'**
  String get printingWeightAdjustFieldLabel;

  /// Label for the length-used field in by-length tab
  ///
  /// In en, this message translates to:
  /// **'Length used (mm)'**
  String get printingWeightAdjustFieldLengthUsed;

  /// Label for the weight-used field in by-weight tab
  ///
  /// In en, this message translates to:
  /// **'Weight used (g)'**
  String get printingWeightAdjustFieldWeightUsed;

  /// Helper text shown under the length tab showing filament density and diameter used by the backend for length-to-weight conversion
  ///
  /// In en, this message translates to:
  /// **'Filament density: {density} g/cm³, diameter: {diameter} mm'**
  String printingWeightAdjustHelperDensity(String density, String diameter);

  /// Helper text shown under the scale tab showing the empty-spool tare weight
  ///
  /// In en, this message translates to:
  /// **'Empty spool tare: {tare} g'**
  String printingWeightAdjustHelperTare(String tare);

  /// Tab label for length-based consumption
  ///
  /// In en, this message translates to:
  /// **'By length'**
  String get printingWeightAdjustModeByLength;

  /// Tab label for weight-based consumption
  ///
  /// In en, this message translates to:
  /// **'By weight (used)'**
  String get printingWeightAdjustModeByWeight;

  /// Tab label for gross scale reading
  ///
  /// In en, this message translates to:
  /// **'From scale'**
  String get printingWeightAdjustModeFromScale;

  /// Notes field label in weight adjust sheet
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get printingWeightAdjustNotesLabel;

  /// Snackbar shown when submit is attempted with input over the cap
  ///
  /// In en, this message translates to:
  /// **'Maximum remaining weight is {max} g'**
  String printingWeightAdjustOverCapSnackbar(String max);

  /// Label for the retry button shown on a 409 conflict
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get printingWeightAdjustRetry;

  /// Save button in weight adjust sheet
  ///
  /// In en, this message translates to:
  /// **'Save weight'**
  String get printingWeightAdjustSave;

  /// Submit button label for from-scale tab
  ///
  /// In en, this message translates to:
  /// **'Record measurement'**
  String get printingWeightAdjustSubmitRecord;

  /// Submit button label for by-weight and by-length tabs
  ///
  /// In en, this message translates to:
  /// **'Use {mode}'**
  String printingWeightAdjustSubmitUse(String mode);

  /// Success snackbar after weight adjustment
  ///
  /// In en, this message translates to:
  /// **'Weight updated'**
  String get printingWeightAdjustSuccess;

  /// Sheet title for weight adjust sheet
  ///
  /// In en, this message translates to:
  /// **'Adjust Weight'**
  String get printingWeightAdjustTitle;

  /// Validator when input exceeds remaining capacity
  ///
  /// In en, this message translates to:
  /// **'Max {max} g (used {used} of {total})'**
  String printingWeightAdjustValidationCap(
    String max,
    String used,
    String total,
  );

  /// Validator when input is not a non-negative number
  ///
  /// In en, this message translates to:
  /// **'Enter a positive number'**
  String get printingWeightAdjustValidationPositive;

  /// Validator when input is empty in weight adjust sheet
  ///
  /// In en, this message translates to:
  /// **'Enter a weight'**
  String get printingWeightAdjustValidationRequired;

  /// Semantics label for weight gauge widget
  ///
  /// In en, this message translates to:
  /// **'Weight gauge: {remaining}g of {initial}g remaining'**
  String printingWeightGaugeSemantics(String remaining, String initial);

  /// Empty state for the weight history screen
  ///
  /// In en, this message translates to:
  /// **'No weight changes yet for this spool.'**
  String get printingWeightHistoryEmpty;

  /// Error-state message for the weight history screen
  ///
  /// In en, this message translates to:
  /// **'Could not load history. Try again.'**
  String get printingWeightHistoryError;

  /// Loading-state message for the weight history screen
  ///
  /// In en, this message translates to:
  /// **'Loading history…'**
  String get printingWeightHistoryLoading;

  /// Footer button label on the weight history screen
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get printingWeightHistoryLoadMore;

  /// Resulting weight shown at the end of each weight-history row
  ///
  /// In en, this message translates to:
  /// **'{g} g'**
  String printingWeightHistoryResultingWeight(String g);

  /// Source label for Moonraker auto-tracked weight changes in the weight history list
  ///
  /// In en, this message translates to:
  /// **'Auto-tracked'**
  String get printingWeightHistorySourceAutoTrack;

  /// Source label for manual weight adjustments in the weight history list
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get printingWeightHistorySourceManual;

  /// Source label for print-job weight changes in the weight history list
  ///
  /// In en, this message translates to:
  /// **'Print job'**
  String get printingWeightHistorySourcePrintJob;

  /// AppBar title for the per-spool weight history screen
  ///
  /// In en, this message translates to:
  /// **'Weight history'**
  String get printingWeightHistoryTitle;

  /// AppBar icon tooltip on the spool detail screen that opens the weight history screen (Phase 91)
  ///
  /// In en, this message translates to:
  /// **'Weight history'**
  String get printingWeightHistoryTooltip;

  /// Label for weight remaining row in weight gauge
  ///
  /// In en, this message translates to:
  /// **'Weight remaining'**
  String get printingWeightRemaining;

  /// Title for the consumption dashboard widget
  ///
  /// In en, this message translates to:
  /// **'Monthly consumption'**
  String get printingWidgetConsumptionTitle;

  /// Title for the cost-by-material dashboard widget
  ///
  /// In en, this message translates to:
  /// **'Cost per gram by material'**
  String get printingWidgetCostByMaterialTitle;

  /// Title for the spend dashboard widget
  ///
  /// In en, this message translates to:
  /// **'Quarterly spend'**
  String get printingWidgetSpendTitle;

  /// Title for the stat-cards dashboard widget
  ///
  /// In en, this message translates to:
  /// **'Summary stats'**
  String get printingWidgetStatCardsTitle;

  /// Title for the time-by-material dashboard widget
  ///
  /// In en, this message translates to:
  /// **'Print time by material'**
  String get printingWidgetTimeByMaterialTitle;

  /// Empty state for the time-by-printer widget when printers exist but have no completed jobs (divergence #24)
  ///
  /// In en, this message translates to:
  /// **'No completed prints yet'**
  String get printingWidgetTimeByPrinterNoCompleted;

  /// Empty state for the time-by-printer widget when no printers exist (divergence #24)
  ///
  /// In en, this message translates to:
  /// **'No printers registered yet'**
  String get printingWidgetTimeByPrinterNoPrinters;

  /// Title for the time-by-printer dashboard widget
  ///
  /// In en, this message translates to:
  /// **'Print time by printer'**
  String get printingWidgetTimeByPrinterTitle;

  /// Title for the material-breakdown dashboard widget
  ///
  /// In en, this message translates to:
  /// **'Spools by material'**
  String get printingWidgetUsageByTypeTitle;

  /// No description provided for @printLabelTooltip.
  ///
  /// In en, this message translates to:
  /// **'Print label'**
  String get printLabelTooltip;

  /// No description provided for @printQrTooltip.
  ///
  /// In en, this message translates to:
  /// **'Print QR label'**
  String get printQrTooltip;

  /// No description provided for @privacyPolicyLabel.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyLabel;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @profileError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load your profile. Check the connection and try again.'**
  String get profileError;

  /// No description provided for @profileLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading profile...'**
  String get profileLoading;

  /// No description provided for @profilePlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Profile details and account controls will appear here after the profile phase.'**
  String get profilePlaceholderBody;

  /// No description provided for @profilePlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile Coming Next'**
  String get profilePlaceholderTitle;

  /// No description provided for @profileRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload Profile'**
  String get profileRetry;

  /// No description provided for @profileSavedNote.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully.'**
  String get profileSavedNote;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @purchaseDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get purchaseDateLabel;

  /// No description provided for @purchaseSection.
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get purchaseSection;

  /// No description provided for @qrCodeSemantic.
  ///
  /// In en, this message translates to:
  /// **'QR code for {itemName}'**
  String qrCodeSemantic(String itemName);

  /// No description provided for @qrLabelSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save label. Check storage permissions.'**
  String get qrLabelSaveError;

  /// No description provided for @qrLabelSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'QR label saved to gallery'**
  String get qrLabelSaveSuccess;

  /// No description provided for @qrLabelSaveToGallery.
  ///
  /// In en, this message translates to:
  /// **'Save to Gallery'**
  String get qrLabelSaveToGallery;

  /// No description provided for @qrLabelShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get qrLabelShare;

  /// No description provided for @qrLabelShareError.
  ///
  /// In en, this message translates to:
  /// **'Could not share label.'**
  String get qrLabelShareError;

  /// No description provided for @qrLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'QR Label'**
  String get qrLabelTitle;

  /// No description provided for @qrPrintError.
  ///
  /// In en, this message translates to:
  /// **'Could not open print dialog. Try again.'**
  String get qrPrintError;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @quantityPatchError.
  ///
  /// In en, this message translates to:
  /// **'Could not update quantity. Changes reverted.'**
  String get quantityPatchError;

  /// No description provided for @quickActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get quickActionsTitle;

  /// No description provided for @quickCreateItem.
  ///
  /// In en, this message translates to:
  /// **'New Item'**
  String get quickCreateItem;

  /// No description provided for @quickCreateLocation.
  ///
  /// In en, this message translates to:
  /// **'New Location'**
  String get quickCreateLocation;

  /// No description provided for @quickCreatePantryFood.
  ///
  /// In en, this message translates to:
  /// **'New Pantry Food'**
  String get quickCreatePantryFood;

  /// No description provided for @quickCreatePantrySupplies.
  ///
  /// In en, this message translates to:
  /// **'New Pantry Supplies'**
  String get quickCreatePantrySupplies;

  /// No description provided for @quickCreateRecipe.
  ///
  /// In en, this message translates to:
  /// **'New Recipe'**
  String get quickCreateRecipe;

  /// No description provided for @quickCreateShoppingList.
  ///
  /// In en, this message translates to:
  /// **'New Shopping List'**
  String get quickCreateShoppingList;

  /// No description provided for @quickCreateTag.
  ///
  /// In en, this message translates to:
  /// **'New Tag'**
  String get quickCreateTag;

  /// No description provided for @quickCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New'**
  String get quickCreateTitle;

  /// No description provided for @recipeAddToListAction.
  ///
  /// In en, this message translates to:
  /// **'Add to List'**
  String get recipeAddToListAction;

  /// No description provided for @recipeAddToListAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get recipeAddToListAll;

  /// No description provided for @recipeAddToListFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not add the ingredients. Review the values and try again.'**
  String get recipeAddToListFailure;

  /// No description provided for @recipeAddToListIngredientsLabel.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get recipeAddToListIngredientsLabel;

  /// No description provided for @recipeAddToListMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get recipeAddToListMissing;

  /// No description provided for @recipeAddToListModeLabel.
  ///
  /// In en, this message translates to:
  /// **'What to add'**
  String get recipeAddToListModeLabel;

  /// No description provided for @recipeAddToListNoActiveLists.
  ///
  /// In en, this message translates to:
  /// **'No active shopping lists. Create one before adding ingredients.'**
  String get recipeAddToListNoActiveLists;

  /// No description provided for @recipeAddToListQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter zero or a positive number.'**
  String get recipeAddToListQuantityInvalid;

  /// No description provided for @recipeAddToListQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get recipeAddToListQuantityLabel;

  /// No description provided for @recipeAddToListSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get recipeAddToListSelected;

  /// No description provided for @recipeAddToListServingsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number greater than zero.'**
  String get recipeAddToListServingsInvalid;

  /// No description provided for @recipeAddToListServingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Servings'**
  String get recipeAddToListServingsLabel;

  /// No description provided for @recipeAddToListShoppingListLabel.
  ///
  /// In en, this message translates to:
  /// **'Shopping list'**
  String get recipeAddToListShoppingListLabel;

  /// No description provided for @recipeAddToListSummary.
  ///
  /// In en, this message translates to:
  /// **'Added {created}, skipped {skipped}'**
  String recipeAddToListSummary(int created, int skipped);

  /// No description provided for @recipeAddToListTitle.
  ///
  /// In en, this message translates to:
  /// **'Add ingredients to a shopping list'**
  String get recipeAddToListTitle;

  /// No description provided for @recipeAddToShoppingList.
  ///
  /// In en, this message translates to:
  /// **'Add to Shopping List'**
  String get recipeAddToShoppingList;

  /// No description provided for @recipeCardSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name}. {readiness}. {coverage}. {missing}.'**
  String recipeCardSemantics(
    String name,
    String readiness,
    String coverage,
    String missing,
  );

  /// No description provided for @recipeCardSemanticsWithoutReadiness.
  ///
  /// In en, this message translates to:
  /// **'{name}.'**
  String recipeCardSemanticsWithoutReadiness(String name);

  /// No description provided for @recipeCoverageLabel.
  ///
  /// In en, this message translates to:
  /// **'{percent}% in pantry'**
  String recipeCoverageLabel(int percent);

  /// No description provided for @recipeCreateCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get recipeCreateCancel;

  /// No description provided for @recipeCreateCategoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories. Your current selection will be preserved.'**
  String get recipeCreateCategoryLoadFailed;

  /// No description provided for @recipeCreateCategoryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading categories…'**
  String get recipeCreateCategoryLoading;

  /// No description provided for @recipeCreateCategoryNone.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get recipeCreateCategoryNone;

  /// No description provided for @recipeCreateCategoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Current category'**
  String get recipeCreateCategoryUnavailable;

  /// No description provided for @recipeCreateDeleteIngredientAction.
  ///
  /// In en, this message translates to:
  /// **'Delete ingredient'**
  String get recipeCreateDeleteIngredientAction;

  /// No description provided for @recipeCreateDeleteIngredientBody.
  ///
  /// In en, this message translates to:
  /// **'This ingredient will be removed from the recipe. This cannot be undone.'**
  String get recipeCreateDeleteIngredientBody;

  /// No description provided for @recipeCreateDeleteIngredientTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete ingredient?'**
  String get recipeCreateDeleteIngredientTitle;

  /// No description provided for @recipeCreateDeleteIngredientTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete ingredient'**
  String get recipeCreateDeleteIngredientTooltip;

  /// No description provided for @recipeCreateDeleteStepAction.
  ///
  /// In en, this message translates to:
  /// **'Delete step'**
  String get recipeCreateDeleteStepAction;

  /// No description provided for @recipeCreateDeleteStepBody.
  ///
  /// In en, this message translates to:
  /// **'This step will be removed from the recipe. This cannot be undone.'**
  String get recipeCreateDeleteStepBody;

  /// No description provided for @recipeCreateDeleteStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete step?'**
  String get recipeCreateDeleteStepTitle;

  /// No description provided for @recipeCreateDeleteStepTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete step'**
  String get recipeCreateDeleteStepTooltip;

  /// No description provided for @recipeCreateEditIngredientTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit ingredient'**
  String get recipeCreateEditIngredientTooltip;

  /// No description provided for @recipeCreateEditStepTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit step'**
  String get recipeCreateEditStepTooltip;

  /// No description provided for @recipeCreateEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update the recipe details and manage its ingredients, steps, and photos.'**
  String get recipeCreateEditSubtitle;

  /// No description provided for @recipeCreateEditSuccess.
  ///
  /// In en, this message translates to:
  /// **'Recipe updated.'**
  String get recipeCreateEditSuccess;

  /// No description provided for @recipeCreateFieldCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories (kcal)'**
  String get recipeCreateFieldCalories;

  /// No description provided for @recipeCreateFieldCaloriesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 450'**
  String get recipeCreateFieldCaloriesHint;

  /// No description provided for @recipeCreateFieldCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs (g)'**
  String get recipeCreateFieldCarbs;

  /// No description provided for @recipeCreateFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get recipeCreateFieldCategory;

  /// No description provided for @recipeCreateFieldCook.
  ///
  /// In en, this message translates to:
  /// **'Cook time (min)'**
  String get recipeCreateFieldCook;

  /// No description provided for @recipeCreateFieldCuisine.
  ///
  /// In en, this message translates to:
  /// **'Cuisine'**
  String get recipeCreateFieldCuisine;

  /// No description provided for @recipeCreateFieldCuisineHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Italian'**
  String get recipeCreateFieldCuisineHint;

  /// No description provided for @recipeCreateFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get recipeCreateFieldDescription;

  /// No description provided for @recipeCreateFieldFat.
  ///
  /// In en, this message translates to:
  /// **'Fat (g)'**
  String get recipeCreateFieldFat;

  /// No description provided for @recipeCreateFieldFiber.
  ///
  /// In en, this message translates to:
  /// **'Fiber (g)'**
  String get recipeCreateFieldFiber;

  /// No description provided for @recipeCreateFieldInstructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get recipeCreateFieldInstructions;

  /// No description provided for @recipeCreateFieldInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step cooking instructions...'**
  String get recipeCreateFieldInstructionsHint;

  /// No description provided for @recipeCreateFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get recipeCreateFieldName;

  /// No description provided for @recipeCreateFieldNoCategory.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get recipeCreateFieldNoCategory;

  /// No description provided for @recipeCreateFieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes & Tips'**
  String get recipeCreateFieldNotes;

  /// No description provided for @recipeCreateFieldNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Add notes, substitution tips, or variations…'**
  String get recipeCreateFieldNotesHint;

  /// No description provided for @recipeCreateFieldNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition (per serving)'**
  String get recipeCreateFieldNutrition;

  /// No description provided for @recipeCreateFieldPrep.
  ///
  /// In en, this message translates to:
  /// **'Prep time (min)'**
  String get recipeCreateFieldPrep;

  /// No description provided for @recipeCreateFieldProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein (g)'**
  String get recipeCreateFieldProtein;

  /// No description provided for @recipeCreateFieldServings.
  ///
  /// In en, this message translates to:
  /// **'Servings'**
  String get recipeCreateFieldServings;

  /// No description provided for @recipeCreateFieldSodium.
  ///
  /// In en, this message translates to:
  /// **'Sodium (mg)'**
  String get recipeCreateFieldSodium;

  /// No description provided for @recipeCreateFieldSugar.
  ///
  /// In en, this message translates to:
  /// **'Sugar (g)'**
  String get recipeCreateFieldSugar;

  /// No description provided for @recipeCreateImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed. Try again.'**
  String get recipeCreateImportFailed;

  /// No description provided for @recipeCreateImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get recipeCreateImporting;

  /// No description provided for @recipeCreateImportJsonAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get recipeCreateImportJsonAction;

  /// No description provided for @recipeCreateImportJsonHint.
  ///
  /// In en, this message translates to:
  /// **'Paste recipe JSON here…'**
  String get recipeCreateImportJsonHint;

  /// No description provided for @recipeCreateImportPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get recipeCreateImportPreview;

  /// No description provided for @recipeCreateImportRecipe.
  ///
  /// In en, this message translates to:
  /// **'Import Recipe'**
  String get recipeCreateImportRecipe;

  /// No description provided for @recipeCreateImportUrl.
  ///
  /// In en, this message translates to:
  /// **'Recipe URL'**
  String get recipeCreateImportUrl;

  /// No description provided for @recipeCreateImportUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a recipe URL…'**
  String get recipeCreateImportUrlHint;

  /// No description provided for @recipeCreateImportUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid HTTP or HTTPS URL.'**
  String get recipeCreateImportUrlInvalid;

  /// No description provided for @recipeCreateIngredientName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get recipeCreateIngredientName;

  /// No description provided for @recipeCreateIngredientQty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get recipeCreateIngredientQty;

  /// No description provided for @recipeCreateIngredientUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get recipeCreateIngredientUnit;

  /// No description provided for @recipeCreateInstructionsRequired.
  ///
  /// In en, this message translates to:
  /// **'Instructions are required'**
  String get recipeCreateInstructionsRequired;

  /// No description provided for @recipeCreateJsonEmpty.
  ///
  /// In en, this message translates to:
  /// **'Paste recipe JSON before importing.'**
  String get recipeCreateJsonEmpty;

  /// No description provided for @recipeCreateJsonInvalid.
  ///
  /// In en, this message translates to:
  /// **'The JSON is invalid or does not match the recipe import format.'**
  String get recipeCreateJsonInvalid;

  /// No description provided for @recipeCreateJsonLabel.
  ///
  /// In en, this message translates to:
  /// **'Recipe JSON'**
  String get recipeCreateJsonLabel;

  /// No description provided for @recipeCreateJsonSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a recipe import object that matches the existing backend contract.'**
  String get recipeCreateJsonSectionBody;

  /// No description provided for @recipeCreateJsonSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Import structured recipe data'**
  String get recipeCreateJsonSectionTitle;

  /// No description provided for @recipeCreateKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get recipeCreateKeep;

  /// No description provided for @recipeCreateMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get recipeCreateMoreActions;

  /// No description provided for @recipeCreatePickIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get recipeCreatePickIngredient;

  /// No description provided for @recipeCreatePreviewing.
  ///
  /// In en, this message translates to:
  /// **'Fetching preview…'**
  String get recipeCreatePreviewing;

  /// No description provided for @recipeCreatePreviewPartialBody.
  ///
  /// In en, this message translates to:
  /// **'We could only pull the title and image automatically. Fill in the ingredients and steps below.'**
  String get recipeCreatePreviewPartialBody;

  /// No description provided for @recipeCreatePreviewPartialWarning.
  ///
  /// In en, this message translates to:
  /// **'Partial extraction — review carefully'**
  String get recipeCreatePreviewPartialWarning;

  /// No description provided for @recipeCreateRemoveIngredient.
  ///
  /// In en, this message translates to:
  /// **'Remove ingredient'**
  String get recipeCreateRemoveIngredient;

  /// No description provided for @recipeCreateReorderStepTooltip.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder step'**
  String get recipeCreateReorderStepTooltip;

  /// No description provided for @recipeCreateRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get recipeCreateRequired;

  /// No description provided for @recipeCreateRequiredFieldSemantics.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get recipeCreateRequiredFieldSemantics;

  /// No description provided for @recipeCreateSave.
  ///
  /// In en, this message translates to:
  /// **'Save Recipe'**
  String get recipeCreateSave;

  /// No description provided for @recipeCreateSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save changes. Try again.'**
  String get recipeCreateSaveFailed;

  /// No description provided for @recipeCreateSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get recipeCreateSaving;

  /// No description provided for @recipeCreateScrapeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not fetch recipe from that URL. Check the URL and try again.'**
  String get recipeCreateScrapeFailed;

  /// No description provided for @recipeCreateSectionBasics.
  ///
  /// In en, this message translates to:
  /// **'Recipe details'**
  String get recipeCreateSectionBasics;

  /// No description provided for @recipeCreateSectionBasicsBody.
  ///
  /// In en, this message translates to:
  /// **'Add the name, description, and cooking instructions.'**
  String get recipeCreateSectionBasicsBody;

  /// No description provided for @recipeCreateSectionClassification.
  ///
  /// In en, this message translates to:
  /// **'Classification'**
  String get recipeCreateSectionClassification;

  /// No description provided for @recipeCreateSectionClassificationBody.
  ///
  /// In en, this message translates to:
  /// **'Organize the recipe by category and cuisine.'**
  String get recipeCreateSectionClassificationBody;

  /// No description provided for @recipeCreateSectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Recipe details'**
  String get recipeCreateSectionDetails;

  /// No description provided for @recipeCreateSectionNotesBody.
  ///
  /// In en, this message translates to:
  /// **'Add substitutions, variations, or other useful notes.'**
  String get recipeCreateSectionNotesBody;

  /// No description provided for @recipeCreateSectionNutritionBody.
  ///
  /// In en, this message translates to:
  /// **'Optional nutrition values per serving.'**
  String get recipeCreateSectionNutritionBody;

  /// No description provided for @recipeCreateSectionTiming.
  ///
  /// In en, this message translates to:
  /// **'Servings and timing'**
  String get recipeCreateSectionTiming;

  /// No description provided for @recipeCreateSectionTimingBody.
  ///
  /// In en, this message translates to:
  /// **'Set the number of servings and the preparation and cooking times.'**
  String get recipeCreateSectionTimingBody;

  /// No description provided for @recipeCreateStepsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No steps yet.'**
  String get recipeCreateStepsEmpty;

  /// No description provided for @recipeCreateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add the essentials first. You can refine ingredients, steps, and photos as you go.'**
  String get recipeCreateSubtitle;

  /// No description provided for @recipeCreateTabImportJson.
  ///
  /// In en, this message translates to:
  /// **'Import JSON'**
  String get recipeCreateTabImportJson;

  /// No description provided for @recipeCreateTabImportUrl.
  ///
  /// In en, this message translates to:
  /// **'Import URL'**
  String get recipeCreateTabImportUrl;

  /// No description provided for @recipeCreateTabManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get recipeCreateTabManual;

  /// No description provided for @recipeCreateTagAdd.
  ///
  /// In en, this message translates to:
  /// **'Add tag…'**
  String get recipeCreateTagAdd;

  /// No description provided for @recipeCreateTagAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get recipeCreateTagAddAction;

  /// No description provided for @recipeCreateTagChip.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get recipeCreateTagChip;

  /// No description provided for @recipeCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New Recipe'**
  String get recipeCreateTitle;

  /// No description provided for @recipeCreateUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Recipe updated.'**
  String get recipeCreateUpdatedSuccess;

  /// No description provided for @recipeCreateUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid HTTP or HTTPS URL.'**
  String get recipeCreateUrlInvalid;

  /// No description provided for @recipeCreateUrlSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a public recipe link, review the extracted details, then import it.'**
  String get recipeCreateUrlSectionBody;

  /// No description provided for @recipeCreateUrlSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Import from a recipe page'**
  String get recipeCreateUrlSectionTitle;

  /// No description provided for @recipeCreateValidationNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Enter zero or a positive number.'**
  String get recipeCreateValidationNonNegative;

  /// No description provided for @recipeCreateValidationNonNegativeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number of 0 or more.'**
  String get recipeCreateValidationNonNegativeNumber;

  /// No description provided for @recipeCreateValidationNonNegativeWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number of 0 or more.'**
  String get recipeCreateValidationNonNegativeWholeNumber;

  /// No description provided for @recipeCreateValidationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get recipeCreateValidationNumber;

  /// No description provided for @recipeCreateValidationPositive.
  ///
  /// In en, this message translates to:
  /// **'Enter a number greater than zero.'**
  String get recipeCreateValidationPositive;

  /// No description provided for @recipeCreateValidationPositiveWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number greater than 0.'**
  String get recipeCreateValidationPositiveWholeNumber;

  /// No description provided for @recipeCreateValidationWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number.'**
  String get recipeCreateValidationWholeNumber;

  /// No description provided for @recipeDetailActions.
  ///
  /// In en, this message translates to:
  /// **'Recipe actions'**
  String get recipeDetailActions;

  /// No description provided for @recipeDetailAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get recipeDetailAdd;

  /// No description provided for @recipeDetailAddToPlan.
  ///
  /// In en, this message translates to:
  /// **'Add to plan'**
  String get recipeDetailAddToPlan;

  /// No description provided for @recipeDetailAddToPlanDialogDesc.
  ///
  /// In en, this message translates to:
  /// **'Schedule this recipe for a specific date and meal.'**
  String get recipeDetailAddToPlanDialogDesc;

  /// No description provided for @recipeDetailAddToPlanDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to Meal Plan'**
  String get recipeDetailAddToPlanDialogTitle;

  /// No description provided for @recipeDetailAddToPlanError.
  ///
  /// In en, this message translates to:
  /// **'Failed to add to meal plan'**
  String get recipeDetailAddToPlanError;

  /// No description provided for @recipeDetailAddToPlanSuccess.
  ///
  /// In en, this message translates to:
  /// **'Added to meal plan'**
  String get recipeDetailAddToPlanSuccess;

  /// No description provided for @recipeDetailCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get recipeDetailCancel;

  /// No description provided for @recipeDetailCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs (g)'**
  String get recipeDetailCarbs;

  /// No description provided for @recipeDetailCook.
  ///
  /// In en, this message translates to:
  /// **'Cook'**
  String get recipeDetailCook;

  /// No description provided for @recipeDetailCoverPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'No cover photo'**
  String get recipeDetailCoverPlaceholder;

  /// No description provided for @recipeDetailDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get recipeDetailDelete;

  /// No description provided for @recipeDetailDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Recipe deleted'**
  String get recipeDetailDeletedSuccess;

  /// No description provided for @recipeDetailDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the recipe. Try again.'**
  String get recipeDetailDeleteFailed;

  /// No description provided for @recipeDetailDeleteIngredientBody.
  ///
  /// In en, this message translates to:
  /// **'“{name}” will be removed from this recipe.'**
  String recipeDetailDeleteIngredientBody(String name);

  /// No description provided for @recipeDetailDeleteIngredientConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete ingredient'**
  String get recipeDetailDeleteIngredientConfirm;

  /// No description provided for @recipeDetailDeleteIngredientTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String recipeDetailDeleteIngredientTitle(String name);

  /// No description provided for @recipeDetailDeleteIngredientTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}'**
  String recipeDetailDeleteIngredientTooltip(String name);

  /// No description provided for @recipeDetailDeleteRecipe.
  ///
  /// In en, this message translates to:
  /// **'Delete Recipe'**
  String get recipeDetailDeleteRecipe;

  /// No description provided for @recipeDetailDeleteRecipeBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete the recipe and all its data. This cannot be undone.'**
  String get recipeDetailDeleteRecipeBody;

  /// No description provided for @recipeDetailDeleteRecipeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Recipe'**
  String get recipeDetailDeleteRecipeConfirm;

  /// No description provided for @recipeDetailDeleteRecipeKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get recipeDetailDeleteRecipeKeep;

  /// No description provided for @recipeDetailDeleteStepBody.
  ///
  /// In en, this message translates to:
  /// **'Step {number} will be removed from this recipe.'**
  String recipeDetailDeleteStepBody(int number);

  /// No description provided for @recipeDetailDeleteStepConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete step'**
  String get recipeDetailDeleteStepConfirm;

  /// No description provided for @recipeDetailDeleteStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete step {number}?'**
  String recipeDetailDeleteStepTitle(int number);

  /// No description provided for @recipeDetailDeleteStepTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete step {number}'**
  String recipeDetailDeleteStepTooltip(int number);

  /// No description provided for @recipeDetailDragStep.
  ///
  /// In en, this message translates to:
  /// **'Reorder step {number}'**
  String recipeDetailDragStep(int number);

  /// No description provided for @recipeDetailEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get recipeDetailEdit;

  /// No description provided for @recipeDetailEditIngredientTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit {name}'**
  String recipeDetailEditIngredientTooltip(String name);

  /// No description provided for @recipeDetailEditNotes.
  ///
  /// In en, this message translates to:
  /// **'Edit notes'**
  String get recipeDetailEditNotes;

  /// No description provided for @recipeDetailEditStepTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit step {number}'**
  String recipeDetailEditStepTooltip(int number);

  /// No description provided for @recipeDetailError.
  ///
  /// In en, this message translates to:
  /// **'Could not load recipe.'**
  String get recipeDetailError;

  /// No description provided for @recipeDetailFat.
  ///
  /// In en, this message translates to:
  /// **'Fat (g)'**
  String get recipeDetailFat;

  /// No description provided for @recipeDetailFavoriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get recipeDetailFavoriteAdd;

  /// No description provided for @recipeDetailFavoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get recipeDetailFavoriteRemove;

  /// No description provided for @recipeDetailFiber.
  ///
  /// In en, this message translates to:
  /// **'Fiber (g)'**
  String get recipeDetailFiber;

  /// No description provided for @recipeDetailIngredientAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get recipeDetailIngredientAvailable;

  /// No description provided for @recipeDetailIngredientLinkFood.
  ///
  /// In en, this message translates to:
  /// **'Linked to food'**
  String get recipeDetailIngredientLinkFood;

  /// No description provided for @recipeDetailIngredientLinkSupplies.
  ///
  /// In en, this message translates to:
  /// **'Linked to supplies'**
  String get recipeDetailIngredientLinkSupplies;

  /// No description provided for @recipeDetailIngredientMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get recipeDetailIngredientMissing;

  /// No description provided for @recipeDetailIngredientOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get recipeDetailIngredientOptional;

  /// No description provided for @recipeDetailIngredientPartial.
  ///
  /// In en, this message translates to:
  /// **'Partly available'**
  String get recipeDetailIngredientPartial;

  /// No description provided for @recipeDetailIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get recipeDetailIngredients;

  /// No description provided for @recipeDetailIngredientsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No ingredients yet.'**
  String get recipeDetailIngredientsEmpty;

  /// No description provided for @recipeDetailInstructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get recipeDetailInstructions;

  /// No description provided for @recipeDetailKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get recipeDetailKeep;

  /// No description provided for @recipeDetailLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading recipe…'**
  String get recipeDetailLoading;

  /// No description provided for @recipeDetailMealPlanDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get recipeDetailMealPlanDate;

  /// No description provided for @recipeDetailMealPlanMeal.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get recipeDetailMealPlanMeal;

  /// No description provided for @recipeDetailMealPlanNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get recipeDetailMealPlanNotes;

  /// No description provided for @recipeDetailMealPlanNotesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. use leftover chicken'**
  String get recipeDetailMealPlanNotesHint;

  /// No description provided for @recipeDetailNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes & Tips'**
  String get recipeDetailNotes;

  /// No description provided for @recipeDetailNotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notes added yet.'**
  String get recipeDetailNotesEmpty;

  /// No description provided for @recipeDetailNotesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save notes. Your changes are still here.'**
  String get recipeDetailNotesSaveFailed;

  /// No description provided for @recipeDetailNotesSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Notes saved'**
  String get recipeDetailNotesSaveSuccess;

  /// No description provided for @recipeDetailNutritionFacts.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Facts'**
  String get recipeDetailNutritionFacts;

  /// No description provided for @recipeDetailOpenCoverPhoto.
  ///
  /// In en, this message translates to:
  /// **'Open cover photo'**
  String get recipeDetailOpenCoverPhoto;

  /// No description provided for @recipeDetailOpenRelatedRecipe.
  ///
  /// In en, this message translates to:
  /// **'Open related recipe {name}'**
  String recipeDetailOpenRelatedRecipe(String name);

  /// No description provided for @recipeDetailOpenStepPhoto.
  ///
  /// In en, this message translates to:
  /// **'Open photo for step {number}'**
  String recipeDetailOpenStepPhoto(int number);

  /// No description provided for @recipeDetailPrep.
  ///
  /// In en, this message translates to:
  /// **'Prep'**
  String get recipeDetailPrep;

  /// No description provided for @recipeDetailProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein (g)'**
  String get recipeDetailProtein;

  /// No description provided for @recipeDetailRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Some recipe data could not be refreshed. Previously loaded information is still shown.'**
  String get recipeDetailRefreshError;

  /// No description provided for @recipeDetailRelatedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No related recipes yet.'**
  String get recipeDetailRelatedEmpty;

  /// No description provided for @recipeDetailRelatedRecipes.
  ///
  /// In en, this message translates to:
  /// **'Related Recipes'**
  String get recipeDetailRelatedRecipes;

  /// No description provided for @recipeDetailRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get recipeDetailRetry;

  /// No description provided for @recipeDetailSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get recipeDetailSave;

  /// No description provided for @recipeDetailSaveNotes.
  ///
  /// In en, this message translates to:
  /// **'Save notes'**
  String get recipeDetailSaveNotes;

  /// No description provided for @recipeDetailServings.
  ///
  /// In en, this message translates to:
  /// **'Servings'**
  String get recipeDetailServings;

  /// No description provided for @recipeDetailSodium.
  ///
  /// In en, this message translates to:
  /// **'Sodium (mg)'**
  String get recipeDetailSodium;

  /// No description provided for @recipeDetailSourceImported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get recipeDetailSourceImported;

  /// No description provided for @recipeDetailSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get recipeDetailSourceManual;

  /// No description provided for @recipeDetailSourceUrl.
  ///
  /// In en, this message translates to:
  /// **'From URL'**
  String get recipeDetailSourceUrl;

  /// No description provided for @recipeDetailStatCalories.
  ///
  /// In en, this message translates to:
  /// **'kcal'**
  String get recipeDetailStatCalories;

  /// No description provided for @recipeDetailStatCuisine.
  ///
  /// In en, this message translates to:
  /// **'Cuisine'**
  String get recipeDetailStatCuisine;

  /// No description provided for @recipeDetailStatTotalTime.
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get recipeDetailStatTotalTime;

  /// No description provided for @recipeDetailStepNumber.
  ///
  /// In en, this message translates to:
  /// **'Step {number}'**
  String recipeDetailStepNumber(int number);

  /// No description provided for @recipeDetailSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get recipeDetailSteps;

  /// No description provided for @recipeDetailStepsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No steps yet.'**
  String get recipeDetailStepsEmpty;

  /// No description provided for @recipeDetailSugar.
  ///
  /// In en, this message translates to:
  /// **'Sugar (g)'**
  String get recipeDetailSugar;

  /// No description provided for @recipeDetailTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get recipeDetailTags;

  /// No description provided for @recipeEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update the recipe details and manage its ingredients, steps, and gallery.'**
  String get recipeEditSubtitle;

  /// No description provided for @recipeEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Recipe'**
  String get recipeEditTitle;

  /// No description provided for @recipeFavoriteAction.
  ///
  /// In en, this message translates to:
  /// **'Favourite'**
  String get recipeFavoriteAction;

  /// No description provided for @recipeGalleryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get recipeGalleryAdd;

  /// No description provided for @recipeGalleryCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get recipeGalleryCancel;

  /// No description provided for @recipeGalleryCaptionHint.
  ///
  /// In en, this message translates to:
  /// **'Photo caption (optional)'**
  String get recipeGalleryCaptionHint;

  /// No description provided for @recipeGalleryCaptionSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the photo caption. Try again.'**
  String get recipeGalleryCaptionSaveFailed;

  /// No description provided for @recipeGalleryConfirmDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This photo will be removed from the recipe gallery.'**
  String get recipeGalleryConfirmDeleteBody;

  /// No description provided for @recipeGalleryConfirmDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete photo?'**
  String get recipeGalleryConfirmDeleteTitle;

  /// No description provided for @recipeGalleryCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get recipeGalleryCover;

  /// No description provided for @recipeGalleryDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete photo'**
  String get recipeGalleryDelete;

  /// No description provided for @recipeGalleryDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the photo. Try again.'**
  String get recipeGalleryDeleteFailed;

  /// No description provided for @recipeGalleryEditCaption.
  ///
  /// In en, this message translates to:
  /// **'Edit caption'**
  String get recipeGalleryEditCaption;

  /// No description provided for @recipeGalleryMoveEarlier.
  ///
  /// In en, this message translates to:
  /// **'Move earlier'**
  String get recipeGalleryMoveEarlier;

  /// No description provided for @recipeGalleryMoveLater.
  ///
  /// In en, this message translates to:
  /// **'Move later'**
  String get recipeGalleryMoveLater;

  /// No description provided for @recipeGalleryMoveNext.
  ///
  /// In en, this message translates to:
  /// **'Move photo forward'**
  String get recipeGalleryMoveNext;

  /// No description provided for @recipeGalleryMovePrevious.
  ///
  /// In en, this message translates to:
  /// **'Move photo backward'**
  String get recipeGalleryMovePrevious;

  /// No description provided for @recipeGalleryPhotoActions.
  ///
  /// In en, this message translates to:
  /// **'Photo actions'**
  String get recipeGalleryPhotoActions;

  /// No description provided for @recipeGalleryPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Recipe photo {number}'**
  String recipeGalleryPhotoLabel(int number);

  /// Screen-reader label for a recipe gallery photo.
  ///
  /// In en, this message translates to:
  /// **'Recipe photo {index}'**
  String recipeGalleryPhotoSemantics(int index);

  /// No description provided for @recipeGalleryReorderHint.
  ///
  /// In en, this message translates to:
  /// **'Use each photo menu to reorder or edit it.'**
  String get recipeGalleryReorderHint;

  /// No description provided for @recipeGalleryReplaceFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not replace the photo. Try again.'**
  String get recipeGalleryReplaceFailed;

  /// No description provided for @recipeGalleryReplaceImage.
  ///
  /// In en, this message translates to:
  /// **'Replace image'**
  String get recipeGalleryReplaceImage;

  /// No description provided for @recipeGalleryReplaceSuccess.
  ///
  /// In en, this message translates to:
  /// **'Photo replaced'**
  String get recipeGalleryReplaceSuccess;

  /// No description provided for @recipeGallerySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get recipeGallerySave;

  /// No description provided for @recipeGallerySetCover.
  ///
  /// In en, this message translates to:
  /// **'Set as cover'**
  String get recipeGallerySetCover;

  /// No description provided for @recipeGallerySetCoverFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not set the cover photo.'**
  String get recipeGallerySetCoverFailed;

  /// No description provided for @recipeGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get recipeGalleryTitle;

  /// No description provided for @recipeGalleryUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not upload the photo. Try again.'**
  String get recipeGalleryUploadFailed;

  /// No description provided for @recipeGalleryUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Photo uploaded'**
  String get recipeGalleryUploadSuccess;

  /// No description provided for @recipeIngredientAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get recipeIngredientAdd;

  /// No description provided for @recipeIngredientAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get recipeIngredientAddTitle;

  /// No description provided for @recipeIngredientAvailabilityAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get recipeIngredientAvailabilityAvailable;

  /// No description provided for @recipeIngredientAvailabilityMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get recipeIngredientAvailabilityMissing;

  /// No description provided for @recipeIngredientAvailabilityPartial.
  ///
  /// In en, this message translates to:
  /// **'Partially available'**
  String get recipeIngredientAvailabilityPartial;

  /// No description provided for @recipeIngredientChangeLink.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get recipeIngredientChangeLink;

  /// No description provided for @recipeIngredientEditCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get recipeIngredientEditCancel;

  /// No description provided for @recipeIngredientEditChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get recipeIngredientEditChange;

  /// No description provided for @recipeIngredientEditClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get recipeIngredientEditClearSearch;

  /// No description provided for @recipeIngredientEditFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get recipeIngredientEditFood;

  /// No description provided for @recipeIngredientEditLinkFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Link food item'**
  String get recipeIngredientEditLinkFoodTitle;

  /// No description provided for @recipeIngredientEditLinkSuppliesTitle.
  ///
  /// In en, this message translates to:
  /// **'Link supply item'**
  String get recipeIngredientEditLinkSuppliesTitle;

  /// No description provided for @recipeIngredientEditLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Link to pantry'**
  String get recipeIngredientEditLinkTitle;

  /// No description provided for @recipeIngredientEditName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get recipeIngredientEditName;

  /// No description provided for @recipeIngredientEditNoItemSelected.
  ///
  /// In en, this message translates to:
  /// **'No item selected'**
  String get recipeIngredientEditNoItemSelected;

  /// No description provided for @recipeIngredientEditNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching items found.'**
  String get recipeIngredientEditNoMatches;

  /// No description provided for @recipeIngredientEditNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get recipeIngredientEditNone;

  /// No description provided for @recipeIngredientEditOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get recipeIngredientEditOptional;

  /// No description provided for @recipeIngredientEditPick.
  ///
  /// In en, this message translates to:
  /// **'Pick'**
  String get recipeIngredientEditPick;

  /// No description provided for @recipeIngredientEditQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get recipeIngredientEditQuantity;

  /// No description provided for @recipeIngredientEditQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity greater than 0.'**
  String get recipeIngredientEditQuantityInvalid;

  /// No description provided for @recipeIngredientEditSaveAndAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Save & add another'**
  String get recipeIngredientEditSaveAndAddAnother;

  /// No description provided for @recipeIngredientEditSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the ingredient. Try again.'**
  String get recipeIngredientEditSaveFailed;

  /// No description provided for @recipeIngredientEditSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not search pantry items.'**
  String get recipeIngredientEditSearchFailed;

  /// No description provided for @recipeIngredientEditSearchFoodHint.
  ///
  /// In en, this message translates to:
  /// **'Search food items…'**
  String get recipeIngredientEditSearchFoodHint;

  /// No description provided for @recipeIngredientEditSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter a name to search pantry items.'**
  String get recipeIngredientEditSearchPrompt;

  /// No description provided for @recipeIngredientEditSearchSuppliesHint.
  ///
  /// In en, this message translates to:
  /// **'Search supplies…'**
  String get recipeIngredientEditSearchSuppliesHint;

  /// No description provided for @recipeIngredientEditSupplies.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get recipeIngredientEditSupplies;

  /// No description provided for @recipeIngredientEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit ingredient'**
  String get recipeIngredientEditTitle;

  /// No description provided for @recipeIngredientEditTitleAdd.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get recipeIngredientEditTitleAdd;

  /// No description provided for @recipeIngredientEditTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit ingredient'**
  String get recipeIngredientEditTitleEdit;

  /// No description provided for @recipeIngredientEditUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get recipeIngredientEditUnit;

  /// No description provided for @recipeIngredientEditUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get recipeIngredientEditUnlink;

  /// No description provided for @recipeIngredientEditUnlinkedHelp.
  ///
  /// In en, this message translates to:
  /// **'Not linked. Recipe readiness will indicate that linking is needed.'**
  String get recipeIngredientEditUnlinkedHelp;

  /// No description provided for @recipeIngredientLinkFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Link a food item'**
  String get recipeIngredientLinkFoodTitle;

  /// No description provided for @recipeIngredientLinkNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching items found.'**
  String get recipeIngredientLinkNoMatches;

  /// No description provided for @recipeIngredientLinkSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not search pantry items. Try again.'**
  String get recipeIngredientLinkSearchFailed;

  /// No description provided for @recipeIngredientLinkSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching items'**
  String get recipeIngredientLinkSearching;

  /// No description provided for @recipeIngredientLinkSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search by item name.'**
  String get recipeIngredientLinkSearchPrompt;

  /// No description provided for @recipeIngredientLinkSuppliesTitle.
  ///
  /// In en, this message translates to:
  /// **'Link a supply item'**
  String get recipeIngredientLinkSuppliesTitle;

  /// No description provided for @recipeIngredientLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Link to pantry'**
  String get recipeIngredientLinkTitle;

  /// No description provided for @recipeIngredientNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get recipeIngredientNameLabel;

  /// No description provided for @recipeIngredientNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an ingredient name.'**
  String get recipeIngredientNameRequired;

  /// No description provided for @recipeIngredientNoLinkedItem.
  ///
  /// In en, this message translates to:
  /// **'No item selected'**
  String get recipeIngredientNoLinkedItem;

  /// No description provided for @recipeIngredientPickLink.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get recipeIngredientPickLink;

  /// No description provided for @recipeIngredientQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter zero or a positive number.'**
  String get recipeIngredientQuantityInvalid;

  /// No description provided for @recipeIngredientQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get recipeIngredientQuantityLabel;

  /// No description provided for @recipeIngredientSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get recipeIngredientSave;

  /// No description provided for @recipeIngredientSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the ingredient. Try again.'**
  String get recipeIngredientSaveFailed;

  /// No description provided for @recipeIngredientSearchFoodHint.
  ///
  /// In en, this message translates to:
  /// **'Search food items…'**
  String get recipeIngredientSearchFoodHint;

  /// No description provided for @recipeIngredientSearchSuppliesHint.
  ///
  /// In en, this message translates to:
  /// **'Search supplies…'**
  String get recipeIngredientSearchSuppliesHint;

  /// No description provided for @recipeIngredientsShort.
  ///
  /// In en, this message translates to:
  /// **'{n} items'**
  String recipeIngredientsShort(int n);

  /// No description provided for @recipeIngredientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get recipeIngredientsTitle;

  /// No description provided for @recipeIngredientUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get recipeIngredientUnitLabel;

  /// No description provided for @recipeIngredientUnlinkedHelp.
  ///
  /// In en, this message translates to:
  /// **'This ingredient is not linked to pantry inventory, so readiness may require manual review.'**
  String get recipeIngredientUnlinkedHelp;

  /// No description provided for @recipeLinksAdd.
  ///
  /// In en, this message translates to:
  /// **'Add link'**
  String get recipeLinksAdd;

  /// No description provided for @recipeLinksClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get recipeLinksClearSearch;

  /// No description provided for @recipeLinksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recipes found'**
  String get recipeLinksEmpty;

  /// No description provided for @recipeLinksLinkError.
  ///
  /// In en, this message translates to:
  /// **'Could not link this recipe. Try again.'**
  String get recipeLinksLinkError;

  /// No description provided for @recipeLinksPickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search recipes…'**
  String get recipeLinksPickerSearchHint;

  /// No description provided for @recipeLinksPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Link to another recipe'**
  String get recipeLinksPickerTitle;

  /// No description provided for @recipeLinksSearchError.
  ///
  /// In en, this message translates to:
  /// **'Could not search recipes. Try again.'**
  String get recipeLinksSearchError;

  /// No description provided for @recipeLinksSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching recipes'**
  String get recipeLinksSearching;

  /// No description provided for @recipeLinksSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search by recipe name to add a link.'**
  String get recipeLinksSearchPrompt;

  /// No description provided for @recipeLinksUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get recipeLinksUnlink;

  /// No description provided for @recipeListClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get recipeListClearSearch;

  /// No description provided for @recipeListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recipes yet'**
  String get recipeListEmpty;

  /// No description provided for @recipeListEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add your first recipe to get started.'**
  String get recipeListEmptyBody;

  /// No description provided for @recipeListEmptyCta.
  ///
  /// In en, this message translates to:
  /// **'Add recipe'**
  String get recipeListEmptyCta;

  /// No description provided for @recipeListFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get recipeListFilterApply;

  /// No description provided for @recipeListFilterApplyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not apply the filters. Try again.'**
  String get recipeListFilterApplyFailed;

  /// No description provided for @recipeListFilterApplying.
  ///
  /// In en, this message translates to:
  /// **'Applying…'**
  String get recipeListFilterApplying;

  /// No description provided for @recipeListFilterCategoriesFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories.'**
  String get recipeListFilterCategoriesFailed;

  /// No description provided for @recipeListFilterCategoriesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading categories…'**
  String get recipeListFilterCategoriesLoading;

  /// No description provided for @recipeListFilterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get recipeListFilterCategory;

  /// No description provided for @recipeListFilterCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get recipeListFilterCategoryAll;

  /// No description provided for @recipeListFilterClose.
  ///
  /// In en, this message translates to:
  /// **'Close filters'**
  String get recipeListFilterClose;

  /// No description provided for @recipeListFilteredEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get recipeListFilteredEmpty;

  /// No description provided for @recipeListFilteredEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try changing your search or filters.'**
  String get recipeListFilteredEmptyBody;

  /// No description provided for @recipeListFilteredEmptyCta.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get recipeListFilteredEmptyCta;

  /// No description provided for @recipeListFilterFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites only'**
  String get recipeListFilterFavorites;

  /// No description provided for @recipeListFilterReadiness.
  ///
  /// In en, this message translates to:
  /// **'Readiness'**
  String get recipeListFilterReadiness;

  /// No description provided for @recipeListFilterReadinessAll.
  ///
  /// In en, this message translates to:
  /// **'All readiness'**
  String get recipeListFilterReadinessAll;

  /// No description provided for @recipeListFilterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get recipeListFilterReset;

  /// No description provided for @recipeListFilterSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get recipeListFilterSort;

  /// No description provided for @recipeListFilterSortRecent.
  ///
  /// In en, this message translates to:
  /// **'Most Recent'**
  String get recipeListFilterSortRecent;

  /// No description provided for @recipeListFilterSortStocked.
  ///
  /// In en, this message translates to:
  /// **'Best Stocked'**
  String get recipeListFilterSortStocked;

  /// No description provided for @recipeListFilterTagsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tags available.'**
  String get recipeListFilterTagsEmpty;

  /// No description provided for @recipeListFilterTagsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load tags.'**
  String get recipeListFilterTagsFailed;

  /// No description provided for @recipeListFilterTagsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading tags…'**
  String get recipeListFilterTagsLoading;

  /// No description provided for @recipeListFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter recipes'**
  String get recipeListFilterTitle;

  /// No description provided for @recipeListFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get recipeListFilterTooltip;

  /// No description provided for @recipeListLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load recipes. Check your connection and try again.'**
  String get recipeListLoadFailed;

  /// No description provided for @recipeListLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading recipes…'**
  String get recipeListLoading;

  /// No description provided for @recipeListMealPlanTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open meal plan'**
  String get recipeListMealPlanTooltip;

  /// No description provided for @recipeListQueryFailed.
  ///
  /// In en, this message translates to:
  /// **'The search or filters could not be updated.'**
  String get recipeListQueryFailed;

  /// No description provided for @recipeListRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Recipes could not be refreshed. The previous results are still shown.'**
  String get recipeListRefreshFailed;

  /// No description provided for @recipeListRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing recipes…'**
  String get recipeListRefreshing;

  /// No description provided for @recipeListResultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No recipes} =1{1 recipe} other{{count} recipes}}'**
  String recipeListResultsCount(int count);

  /// No description provided for @recipeListSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search recipes…'**
  String get recipeListSearchHint;

  /// No description provided for @recipeListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find a recipe, plan ahead, and start cooking.'**
  String get recipeListSubtitle;

  /// No description provided for @recipeListTagsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Manage recipe tags'**
  String get recipeListTagsTooltip;

  /// No description provided for @recipeListTitle.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get recipeListTitle;

  /// No description provided for @recipeListViewGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get recipeListViewGrid;

  /// No description provided for @recipeListViewList.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get recipeListViewList;

  /// No description provided for @recipeMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0 {0 min} =1 {1 min} other {{n} min}}'**
  String recipeMinutesShort(int n);

  /// No description provided for @recipeMissingLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None missing} =1{1 missing} other{{count} missing}}'**
  String recipeMissingLabel(int count);

  /// No description provided for @recipePhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get recipePhotosTitle;

  /// No description provided for @recipeReadinessBadgeText.
  ///
  /// In en, this message translates to:
  /// **'Readiness: {availableCount} of {requiredCount} ingredients available'**
  String recipeReadinessBadgeText(int availableCount, int requiredCount);

  /// No description provided for @recipeReadinessMissing.
  ///
  /// In en, this message translates to:
  /// **'Ingredients missing'**
  String get recipeReadinessMissing;

  /// No description provided for @recipeReadinessNeedsLinking.
  ///
  /// In en, this message translates to:
  /// **'Needs linking'**
  String get recipeReadinessNeedsLinking;

  /// No description provided for @recipeReadinessPartial.
  ///
  /// In en, this message translates to:
  /// **'Partially ready'**
  String get recipeReadinessPartial;

  /// No description provided for @recipeReadinessReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to cook'**
  String get recipeReadinessReady;

  /// No description provided for @recipesCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Recipe Categories'**
  String get recipesCategoriesTitle;

  /// No description provided for @recipeScrapePartialWarning.
  ///
  /// In en, this message translates to:
  /// **'Partial scrape — review carefully'**
  String get recipeScrapePartialWarning;

  /// No description provided for @recipeScrapeSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Recipe'**
  String get recipeScrapeSaveButton;

  /// No description provided for @recipeServingsShort.
  ///
  /// In en, this message translates to:
  /// **'{n} serv'**
  String recipeServingsShort(int n);

  /// No description provided for @recipesModule.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get recipesModule;

  /// No description provided for @recipesNew.
  ///
  /// In en, this message translates to:
  /// **'New Recipe'**
  String get recipesNew;

  /// No description provided for @recipeSourceImport.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get recipeSourceImport;

  /// No description provided for @recipeSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get recipeSourceManual;

  /// No description provided for @recipeSourceUrl.
  ///
  /// In en, this message translates to:
  /// **'From URL'**
  String get recipeSourceUrl;

  /// No description provided for @recipesTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recipe Tags'**
  String get recipesTagsTitle;

  /// No description provided for @recipeStepAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get recipeStepAdd;

  /// No description provided for @recipeStepAddSubStep.
  ///
  /// In en, this message translates to:
  /// **'Add sub-step'**
  String get recipeStepAddSubStep;

  /// No description provided for @recipeStepAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get recipeStepAddTitle;

  /// No description provided for @recipeStepDurationInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter zero or a positive whole number.'**
  String get recipeStepDurationInvalid;

  /// No description provided for @recipeStepDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get recipeStepDurationLabel;

  /// No description provided for @recipeStepEditCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get recipeStepEditCancel;

  /// No description provided for @recipeStepEditDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get recipeStepEditDuration;

  /// No description provided for @recipeStepEditInstructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions or sub-steps'**
  String get recipeStepEditInstructions;

  /// No description provided for @recipeStepEditNoPhoto.
  ///
  /// In en, this message translates to:
  /// **'No step photo attached.'**
  String get recipeStepEditNoPhoto;

  /// No description provided for @recipeStepEditPhotoAttached.
  ///
  /// In en, this message translates to:
  /// **'Step photo attached.'**
  String get recipeStepEditPhotoAttached;

  /// No description provided for @recipeStepEditPhotoUploaded.
  ///
  /// In en, this message translates to:
  /// **'Step photo uploaded.'**
  String get recipeStepEditPhotoUploaded;

  /// No description provided for @recipeStepEditPhotoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not upload the step photo.'**
  String get recipeStepEditPhotoUploadFailed;

  /// No description provided for @recipeStepEditProvideInstructions.
  ///
  /// In en, this message translates to:
  /// **'Provide instructions or sub-steps'**
  String get recipeStepEditProvideInstructions;

  /// No description provided for @recipeStepEditRemoveSubStep.
  ///
  /// In en, this message translates to:
  /// **'Remove sub-step'**
  String get recipeStepEditRemoveSubStep;

  /// No description provided for @recipeStepEditSaveAndAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Save & add another'**
  String get recipeStepEditSaveAndAddAnother;

  /// No description provided for @recipeStepEditSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the step. Try again.'**
  String get recipeStepEditSaveFailed;

  /// No description provided for @recipeStepEditSubSteps.
  ///
  /// In en, this message translates to:
  /// **'Sub-steps'**
  String get recipeStepEditSubSteps;

  /// No description provided for @recipeStepEditSubStepsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sub-steps added.'**
  String get recipeStepEditSubStepsEmpty;

  /// No description provided for @recipeStepEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit step'**
  String get recipeStepEditTitle;

  /// No description provided for @recipeStepEditTitleAdd.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get recipeStepEditTitleAdd;

  /// No description provided for @recipeStepEditTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit step'**
  String get recipeStepEditTitleEdit;

  /// No description provided for @recipeStepEditTitleOptional.
  ///
  /// In en, this message translates to:
  /// **'Title (optional)'**
  String get recipeStepEditTitleOptional;

  /// No description provided for @recipeStepInstructionsHelp.
  ///
  /// In en, this message translates to:
  /// **'Optional when at least one sub-step is provided.'**
  String get recipeStepInstructionsHelp;

  /// No description provided for @recipeStepInstructionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get recipeStepInstructionsLabel;

  /// No description provided for @recipeStepPhotoAttached.
  ///
  /// In en, this message translates to:
  /// **'A photo is attached to this step.'**
  String get recipeStepPhotoAttached;

  /// No description provided for @recipeStepPhotoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not upload the step photo. Try again.'**
  String get recipeStepPhotoUploadFailed;

  /// No description provided for @recipeStepPhotoUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Step photo uploaded'**
  String get recipeStepPhotoUploadSuccess;

  /// No description provided for @recipeStepRemoveSubStep.
  ///
  /// In en, this message translates to:
  /// **'Remove sub-step {number}'**
  String recipeStepRemoveSubStep(int number);

  /// No description provided for @recipeStepSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get recipeStepSave;

  /// No description provided for @recipeStepSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the step. Try again.'**
  String get recipeStepSaveFailed;

  /// No description provided for @recipeStepsShort.
  ///
  /// In en, this message translates to:
  /// **'{n} steps'**
  String recipeStepsShort(int n);

  /// No description provided for @recipeStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get recipeStepsTitle;

  /// No description provided for @recipeStepSubStepHint.
  ///
  /// In en, this message translates to:
  /// **'Sub-step text'**
  String get recipeStepSubStepHint;

  /// No description provided for @recipeStepSubStepNumber.
  ///
  /// In en, this message translates to:
  /// **'Sub-step {number}'**
  String recipeStepSubStepNumber(int number);

  /// No description provided for @recipeStepSubStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sub-steps'**
  String get recipeStepSubStepsTitle;

  /// No description provided for @recipeStepTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title (optional)'**
  String get recipeStepTitleLabel;

  /// No description provided for @recipeStepUploadPhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload photo'**
  String get recipeStepUploadPhoto;

  /// No description provided for @recipesTitle.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get recipesTitle;

  /// Primary action to create a recipe tag
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get recipeTagsAdd;

  /// Number of recipe tags
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No tags} one{1 tag} other{{count} tags}}'**
  String recipeTagsCount(int count);

  /// Submit action for creating a recipe tag
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get recipeTagsCreateAction;

  /// Success message after creating a recipe tag
  ///
  /// In en, this message translates to:
  /// **'“{name}” created.'**
  String recipeTagsCreated(String name);

  /// Safe error shown when creating a recipe tag fails
  ///
  /// In en, this message translates to:
  /// **'Could not create the tag. Try again.'**
  String get recipeTagsCreateError;

  /// Action to delete a recipe tag
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get recipeTagsDelete;

  /// Delete confirmation body explaining recipe impact
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{This tag is not used by any recipes. Deleting it cannot be undone.} one{This removes the tag from 1 recipe. The recipe will not be deleted.} other{This removes the tag from {count} recipes. The recipes will not be deleted.}}'**
  String recipeTagsDeleteBody(int count);

  /// Destructive confirmation action for deleting a recipe tag
  ///
  /// In en, this message translates to:
  /// **'Delete tag'**
  String get recipeTagsDeleteConfirm;

  /// Success message after deleting a recipe tag
  ///
  /// In en, this message translates to:
  /// **'“{name}” deleted.'**
  String recipeTagsDeleted(String name);

  /// Safe error shown when deleting a recipe tag fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete the tag. Try again.'**
  String get recipeTagsDeleteError;

  /// Cancel action in recipe tag delete confirmation
  ///
  /// In en, this message translates to:
  /// **'Keep tag'**
  String get recipeTagsDeleteKeep;

  /// Delete confirmation title for a recipe tag
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String recipeTagsDeleteTitle(String name);

  /// Supporting text for the recipe tags screen
  ///
  /// In en, this message translates to:
  /// **'Create and manage tags to organize recipes and find them faster.'**
  String get recipeTagsDescription;

  /// Helper text in the rename recipe tag editor
  ///
  /// In en, this message translates to:
  /// **'Changing the name updates this tag wherever it is used.'**
  String get recipeTagsEditHelper;

  /// Title of the rename recipe tag editor
  ///
  /// In en, this message translates to:
  /// **'Rename tag'**
  String get recipeTagsEditTitle;

  /// Empty-state description for recipe tags
  ///
  /// In en, this message translates to:
  /// **'Add a tag to start organizing your recipes.'**
  String get recipeTagsEmptyBody;

  /// Empty-state title for recipe tags
  ///
  /// In en, this message translates to:
  /// **'No recipe tags'**
  String get recipeTagsEmptyTitle;

  /// Heading above the recipe tag list
  ///
  /// In en, this message translates to:
  /// **'Your tags'**
  String get recipeTagsListHeading;

  /// Safe error message when recipe tags cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Could not load recipe tags. Try again.'**
  String get recipeTagsLoadError;

  /// Loading message for recipe tags
  ///
  /// In en, this message translates to:
  /// **'Loading recipe tags…'**
  String get recipeTagsLoading;

  /// Tooltip for a recipe tag overflow menu
  ///
  /// In en, this message translates to:
  /// **'More actions for {name}'**
  String recipeTagsMoreActions(String name);

  /// Example hint for the recipe tag name field
  ///
  /// In en, this message translates to:
  /// **'For example, Weeknight'**
  String get recipeTagsNameHint;

  /// Label for the recipe tag name field
  ///
  /// In en, this message translates to:
  /// **'Tag name'**
  String get recipeTagsNameLabel;

  /// Validation message for an empty recipe tag name
  ///
  /// In en, this message translates to:
  /// **'Enter a tag name.'**
  String get recipeTagsNameRequired;

  /// Helper text in the create recipe tag editor
  ///
  /// In en, this message translates to:
  /// **'Use a short, clear name that will make sense in recipe filters.'**
  String get recipeTagsNewHelper;

  /// Title of the create recipe tag editor
  ///
  /// In en, this message translates to:
  /// **'New tag'**
  String get recipeTagsNewTitle;

  /// Number of recipes using a tag
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Not used by any recipes} one{Used by 1 recipe} other{Used by {count} recipes}}'**
  String recipeTagsRecipeCount(int count);

  /// Action to rename a recipe tag
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get recipeTagsRename;

  /// Success message after renaming a recipe tag
  ///
  /// In en, this message translates to:
  /// **'Renamed to “{name}”.'**
  String recipeTagsRenamed(String name);

  /// Safe error shown when renaming a recipe tag fails
  ///
  /// In en, this message translates to:
  /// **'Could not rename the tag. Try again.'**
  String get recipeTagsRenameError;

  /// Submit action for renaming a recipe tag
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get recipeTagsSaveAction;

  /// Screen-reader label while a recipe tag mutation is in progress
  ///
  /// In en, this message translates to:
  /// **'Updating {name}'**
  String recipeTagsUpdatingSemantics(String name);

  /// No description provided for @recoveryCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Recovery Code'**
  String get recoveryCodeLabel;

  /// No description provided for @registerBackendError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not create the account. Review the highlighted fields and try again.'**
  String get registerBackendError;

  /// No description provided for @registerBody.
  ///
  /// In en, this message translates to:
  /// **'Set up access to your home inventory server.'**
  String get registerBody;

  /// No description provided for @registerConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get registerConfirmPasswordRequired;

  /// No description provided for @registerEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get registerEmailInvalid;

  /// No description provided for @registerEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get registerEmailRequired;

  /// No description provided for @registerHeading.
  ///
  /// In en, this message translates to:
  /// **'Create your Hoomi account'**
  String get registerHeading;

  /// No description provided for @registerLoading.
  ///
  /// In en, this message translates to:
  /// **'Creating account...'**
  String get registerLoading;

  /// No description provided for @registerNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get registerNameRequired;

  /// No description provided for @registerPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get registerPasswordMismatch;

  /// No description provided for @registerPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get registerPasswordRequired;

  /// No description provided for @registerSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account created. Sign in to continue.'**
  String get registerSuccess;

  /// No description provided for @registerTermsLabel.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Terms of Service'**
  String get registerTermsLabel;

  /// No description provided for @registerTermsPrefix.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get registerTermsPrefix;

  /// No description provided for @registerTermsRequired.
  ///
  /// In en, this message translates to:
  /// **'You must accept the Terms of Service to continue'**
  String get registerTermsRequired;

  /// Hint shown when an existing label will be replaced to apply new branding
  ///
  /// In en, this message translates to:
  /// **'Replace the existing label to update its branding.'**
  String get replaceLabelBrandingHint;

  /// Snackbar shown when user attempts to generate a report while offline (Phase 162 / ROLLOUT-04)
  ///
  /// In en, this message translates to:
  /// **'Can\'t generate a new report while offline. Reconnect and try again.'**
  String get reportGenerateRequiresConnection;

  /// No description provided for @reportsBomDescription.
  ///
  /// In en, this message translates to:
  /// **'Download a complete CSV export of all inventory items, including quantities, values, and locations.'**
  String get reportsBomDescription;

  /// No description provided for @reportsBomDownload.
  ///
  /// In en, this message translates to:
  /// **'Download CSV'**
  String get reportsBomDownload;

  /// No description provided for @reportsBomDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get reportsBomDownloading;

  /// No description provided for @reportsBomError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download the file. Check your connection and try again.'**
  String get reportsBomError;

  /// No description provided for @reportsBomTitle.
  ///
  /// In en, this message translates to:
  /// **'Bill of Materials'**
  String get reportsBomTitle;

  /// No description provided for @reportsInsuranceAddFilter.
  ///
  /// In en, this message translates to:
  /// **'+ Add'**
  String get reportsInsuranceAddFilter;

  /// No description provided for @reportsInsuranceDescription.
  ///
  /// In en, this message translates to:
  /// **'Generate a PDF report of insured items, filtered by location and tags.'**
  String get reportsInsuranceDescription;

  /// No description provided for @reportsInsuranceError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t generate report. Check your connection and try again.'**
  String get reportsInsuranceError;

  /// No description provided for @reportsInsuranceGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate Report'**
  String get reportsInsuranceGenerate;

  /// No description provided for @reportsInsuranceGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating…'**
  String get reportsInsuranceGenerating;

  /// No description provided for @reportsInsuranceInsuredOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Insured items only'**
  String get reportsInsuranceInsuredOnlyLabel;

  /// No description provided for @reportsInsuranceLocationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get reportsInsuranceLocationsLabel;

  /// No description provided for @reportsInsuranceRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get reportsInsuranceRetry;

  /// No description provided for @reportsInsuranceTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get reportsInsuranceTagsLabel;

  /// No description provided for @reportsInsuranceTitle.
  ///
  /// In en, this message translates to:
  /// **'Insurance Report'**
  String get reportsInsuranceTitle;

  /// No description provided for @reportsLabelColumnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get reportsLabelColumnsLabel;

  /// No description provided for @reportsLabelDescription.
  ///
  /// In en, this message translates to:
  /// **'Generate a PNG sheet of QR code labels for a range of asset IDs.'**
  String get reportsLabelDescription;

  /// No description provided for @reportsLabelError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t generate label sheet. Try again.'**
  String get reportsLabelError;

  /// No description provided for @reportsLabelFromId.
  ///
  /// In en, this message translates to:
  /// **'From ID'**
  String get reportsLabelFromId;

  /// No description provided for @reportsLabelGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate Labels'**
  String get reportsLabelGenerate;

  /// No description provided for @reportsLabelGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating…'**
  String get reportsLabelGenerating;

  /// No description provided for @reportsLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Label Sheet'**
  String get reportsLabelTitle;

  /// No description provided for @reportsLabelToId.
  ///
  /// In en, this message translates to:
  /// **'To ID'**
  String get reportsLabelToId;

  /// No description provided for @reportsLabelValidationMaxRange.
  ///
  /// In en, this message translates to:
  /// **'Max 100 labels per sheet'**
  String get reportsLabelValidationMaxRange;

  /// No description provided for @reportsLabelValidationRange.
  ///
  /// In en, this message translates to:
  /// **'Must be ≥ From ID'**
  String get reportsLabelValidationRange;

  /// No description provided for @reportsLabelValidationRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get reportsLabelValidationRequired;

  /// No description provided for @reportsModule.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsModule;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// No description provided for @requiredConfirmPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Confirm your new password.'**
  String get requiredConfirmPasswordError;

  /// No description provided for @requiredCurrentPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password.'**
  String get requiredCurrentPasswordError;

  /// No description provided for @requiredDisplayNameError.
  ///
  /// In en, this message translates to:
  /// **'Enter a display name before saving.'**
  String get requiredDisplayNameError;

  /// No description provided for @requiredEmailError.
  ///
  /// In en, this message translates to:
  /// **'Enter an email address.'**
  String get requiredEmailError;

  /// No description provided for @requiredNewPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Enter a new password.'**
  String get requiredNewPasswordError;

  /// Body sentence on the online-only fallback screen (Phase 162 / ROLLOUT-03)
  ///
  /// In en, this message translates to:
  /// **'This area needs an internet connection to load fresh data from the server.'**
  String get requiresConnectionBody;

  /// Retry button on the online-only fallback screen (Phase 162 / ROLLOUT-03)
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get requiresConnectionRetry;

  /// Heading on the online-only fallback screen for payments/subscription/admin (Phase 162 / ROLLOUT-03)
  ///
  /// In en, this message translates to:
  /// **'Connection required'**
  String get requiresConnectionTitle;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @returnToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Return to Dashboard'**
  String get returnToDashboard;

  /// No description provided for @roleCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get roleCreate;

  /// No description provided for @roleCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Role'**
  String get roleCreateTitle;

  /// No description provided for @roleDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get roleDescription;

  /// No description provided for @roleEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Role'**
  String get roleEditTitle;

  /// Label for role name field
  ///
  /// In en, this message translates to:
  /// **'Role name'**
  String get roleName;

  /// No description provided for @rolePermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get rolePermissions;

  /// No description provided for @roleSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get roleSave;

  /// Validation message when a custom role name is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a role name.'**
  String get roleNameRequired;

  /// No description provided for @rolesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No custom roles yet.'**
  String get rolesEmpty;

  /// No description provided for @rolesEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap + to create a custom role.'**
  String get rolesEmptyHint;

  /// Recoverable error shown when roles fail to load.
  ///
  /// In en, this message translates to:
  /// **'Roles could not be loaded. Pull down to retry.'**
  String get rolesLoadError;

  /// No description provided for @rolesManagePermissionHint.
  ///
  /// In en, this message translates to:
  /// **'Only administrators can manage roles.'**
  String get rolesManagePermissionHint;

  /// No description provided for @rolesReadOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'System roles are read-only. Tap + to create a custom role.'**
  String get rolesReadOnlyHint;

  /// No description provided for @rolesTile.
  ///
  /// In en, this message translates to:
  /// **'Roles'**
  String get rolesTile;

  /// No description provided for @rolesTitle.
  ///
  /// In en, this message translates to:
  /// **'Roles'**
  String get rolesTitle;

  /// No description provided for @routeOpenError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not open that route right now.'**
  String get routeOpenError;

  /// Subtitle shown when async data fetch fails; instructs the user to retry.
  ///
  /// In en, this message translates to:
  /// **'Pull down to retry.'**
  String get safeAsyncBoundaryErrorSubtitle;

  /// Title shown when async data fetch fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this section'**
  String get safeAsyncBoundaryErrorTitle;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveAsTemplateError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not save this template. Try again.'**
  String get saveAsTemplateError;

  /// No description provided for @saveAsTemplateMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Save as Template'**
  String get saveAsTemplateMenuLabel;

  /// No description provided for @saveAsTemplateRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get saveAsTemplateRetry;

  /// No description provided for @saveAsTemplateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Template saved.'**
  String get saveAsTemplateSuccess;

  /// No description provided for @saveItemChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Item Changes'**
  String get saveItemChanges;

  /// No description provided for @saveItemToUploadMedia.
  ///
  /// In en, this message translates to:
  /// **'Save the item to upload queued media.'**
  String get saveItemToUploadMedia;

  /// No description provided for @saveProfileChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveProfileChanges;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @scanAddItemButton.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get scanAddItemButton;

  /// No description provided for @scanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan barcode'**
  String get scanBarcode;

  /// No description provided for @scanInstruction.
  ///
  /// In en, this message translates to:
  /// **'Point camera at a QR code or barcode'**
  String get scanInstruction;

  /// Hint for the manual-entry text field on the scanner
  ///
  /// In en, this message translates to:
  /// **'Enter a barcode or QR value'**
  String get scannerManualEntryHint;

  /// Submit button label for the manual-entry field on the scanner
  ///
  /// In en, this message translates to:
  /// **'Look up'**
  String get scannerManualEntrySubmit;

  /// No description provided for @scannerPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Barcode and QR scanning will appear here after the scanner phase.'**
  String get scannerPlaceholderBody;

  /// No description provided for @scannerPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanner Coming Next'**
  String get scannerPlaceholderTitle;

  /// No description provided for @scanNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not match this code to an existing item.'**
  String get scanNotFoundBody;

  /// No description provided for @scanNotFoundScannedCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Scanned code'**
  String get scanNotFoundScannedCodeLabel;

  /// No description provided for @scanNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Item Not Found'**
  String get scanNotFoundTitle;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanTitle;

  /// No description provided for @scanUnknownCode.
  ///
  /// In en, this message translates to:
  /// **'Unknown code - not a Hoomi item'**
  String get scanUnknownCode;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @securityActiveSessions.
  ///
  /// In en, this message translates to:
  /// **'Active Sessions'**
  String get securityActiveSessions;

  /// No description provided for @securityAuthenticatorApp.
  ///
  /// In en, this message translates to:
  /// **'Authenticator App'**
  String get securityAuthenticatorApp;

  /// No description provided for @securityDangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get securityDangerZone;

  /// No description provided for @securityDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String securityDaysAgo(int days);

  /// No description provided for @securityDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get securityDeleteAccount;

  /// No description provided for @securityDeleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete your account and all associated data. This action cannot be undone.'**
  String get securityDeleteAccountBody;

  /// No description provided for @securityDeleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get securityDeleteAccountConfirm;

  /// No description provided for @securityDeleteAccountConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'your@email.com'**
  String get securityDeleteAccountConfirmHint;

  /// No description provided for @securityDeleteAccountConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Type your email address to confirm:'**
  String get securityDeleteAccountConfirmLabel;

  /// No description provided for @securityDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account?'**
  String get securityDeleteAccountTitle;

  /// No description provided for @securityFailedToLoadEvents.
  ///
  /// In en, this message translates to:
  /// **'Failed to load events'**
  String get securityFailedToLoadEvents;

  /// No description provided for @securityFailedToLoadSessions.
  ///
  /// In en, this message translates to:
  /// **'Failed to load sessions'**
  String get securityFailedToLoadSessions;

  /// No description provided for @securityHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String securityHoursAgo(int hours);

  /// No description provided for @securityLinkedAccountsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get securityLinkedAccountsAdd;

  /// No description provided for @securityLinkedAccountsNone.
  ///
  /// In en, this message translates to:
  /// **'No linked accounts'**
  String get securityLinkedAccountsNone;

  /// No description provided for @securityLinkedAccountsSection.
  ///
  /// In en, this message translates to:
  /// **'Linked Accounts'**
  String get securityLinkedAccountsSection;

  /// No description provided for @securityLinkedAccountsUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get securityLinkedAccountsUnlink;

  /// No description provided for @securityLinkedAccountsUnlinkBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to unlink this account?'**
  String get securityLinkedAccountsUnlinkBody;

  /// No description provided for @securityLinkedAccountsUnlinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlink Account'**
  String get securityLinkedAccountsUnlinkTitle;

  /// No description provided for @securityLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load security settings.'**
  String get securityLoadError;

  /// No description provided for @securityLoadRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get securityLoadRetry;

  /// No description provided for @securityManagePasskeys.
  ///
  /// In en, this message translates to:
  /// **'Manage passkeys'**
  String get securityManagePasskeys;

  /// No description provided for @securityManagePasskeysComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Individual passkey management requires listing credentials — full support coming in a future release.'**
  String get securityManagePasskeysComingSoon;

  /// No description provided for @securityMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String securityMinutesAgo(int minutes);

  /// No description provided for @securityNoActiveSessions.
  ///
  /// In en, this message translates to:
  /// **'No active sessions found.'**
  String get securityNoActiveSessions;

  /// No description provided for @securityNoPasskeys.
  ///
  /// In en, this message translates to:
  /// **'No passkeys registered.'**
  String get securityNoPasskeys;

  /// No description provided for @securityNoRecentEvents.
  ///
  /// In en, this message translates to:
  /// **'No recent security events.'**
  String get securityNoRecentEvents;

  /// No description provided for @securityPasskeysRegistered.
  ///
  /// In en, this message translates to:
  /// **'You have {count} passkey{count, plural, =1 {} other {s}} registered.'**
  String securityPasskeysRegistered(int count);

  /// No description provided for @securityPasskeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Passkey / WebAuthn'**
  String get securityPasskeyTitle;

  /// No description provided for @securityRecentEvents.
  ///
  /// In en, this message translates to:
  /// **'Recent Security Events'**
  String get securityRecentEvents;

  /// No description provided for @securityRegisterPasskey.
  ///
  /// In en, this message translates to:
  /// **'Register passkey'**
  String get securityRegisterPasskey;

  /// No description provided for @securityRegisterPasskeyComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Passkey registration requires device biometrics — full support coming in a future release.'**
  String get securityRegisterPasskeyComingSoon;

  /// No description provided for @securityRemoveAuthenticator.
  ///
  /// In en, this message translates to:
  /// **'Remove Authenticator'**
  String get securityRemoveAuthenticator;

  /// No description provided for @securityRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get securityRevoke;

  /// No description provided for @securitySessionExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String securitySessionExpires(String date);

  /// No description provided for @securityThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get securityThisDevice;

  /// No description provided for @securityTitle.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get securityTitle;

  /// No description provided for @securityTotpCopyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy All'**
  String get securityTotpCopyAll;

  /// No description provided for @securityTotpCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get securityTotpCopyCode;

  /// No description provided for @securityTotpDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable 2FA'**
  String get securityTotpDisable;

  /// No description provided for @securityTotpDisabledBody.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication is not enabled. Add an extra layer of security to your account.'**
  String get securityTotpDisabledBody;

  /// No description provided for @securityTotpEnable.
  ///
  /// In en, this message translates to:
  /// **'Enter Code'**
  String get securityTotpEnable;

  /// No description provided for @securityTotpEnabled.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication is enabled'**
  String get securityTotpEnabled;

  /// No description provided for @securityTotpEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from your authenticator app to verify setup.'**
  String get securityTotpEnterCode;

  /// No description provided for @securityTotpRecoveryCodesRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count} recovery codes remaining'**
  String securityTotpRecoveryCodesRemaining(num count);

  /// No description provided for @securityTotpRecoveryCodesTitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery Codes'**
  String get securityTotpRecoveryCodesTitle;

  /// No description provided for @securityTotpRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate Recovery Codes'**
  String get securityTotpRegenerate;

  /// No description provided for @securityTotpScan.
  ///
  /// In en, this message translates to:
  /// **'Scan this QR code with your authenticator app, or enter the secret key manually.'**
  String get securityTotpScan;

  /// No description provided for @securityTotpSection.
  ///
  /// In en, this message translates to:
  /// **'Two-Factor Authentication'**
  String get securityTotpSection;

  /// No description provided for @securityTotpSetup.
  ///
  /// In en, this message translates to:
  /// **'Enable 2FA'**
  String get securityTotpSetup;

  /// No description provided for @securityUnknownDevice.
  ///
  /// In en, this message translates to:
  /// **'Unknown device'**
  String get securityUnknownDevice;

  /// No description provided for @securityWebAuthnComingSoon.
  ///
  /// In en, this message translates to:
  /// **'WebAuthn registration coming soon'**
  String get securityWebAuthnComingSoon;

  /// No description provided for @securityWebAuthnCount.
  ///
  /// In en, this message translates to:
  /// **'{count} registered keys'**
  String securityWebAuthnCount(Object count);

  /// No description provided for @securityWebAuthnSection.
  ///
  /// In en, this message translates to:
  /// **'Security Keys (WebAuthn)'**
  String get securityWebAuthnSection;

  /// Semantic label for the add-spool-material button
  ///
  /// In en, this message translates to:
  /// **'Add spool material'**
  String get semanticsAddSpoolMaterial;

  /// Semantic label for a bar chart
  ///
  /// In en, this message translates to:
  /// **'Bar chart'**
  String get semanticsBarChart;

  /// Semantic label for a donut chart
  ///
  /// In en, this message translates to:
  /// **'Donut chart'**
  String get semanticsDonutChart;

  /// Semantic label for a line chart
  ///
  /// In en, this message translates to:
  /// **'Line chart'**
  String get semanticsLineChart;

  /// Semantic label for opening the active shopping list
  ///
  /// In en, this message translates to:
  /// **'Open active shopping list'**
  String get semanticsOpenActiveShoppingList;

  /// Semantic label for opening a calendar event
  ///
  /// In en, this message translates to:
  /// **'Open calendar event'**
  String get semanticsOpenCalendarEvent;

  /// Semantic label for opening a maintenance entry
  ///
  /// In en, this message translates to:
  /// **'Open maintenance entry'**
  String get semanticsOpenMaintenanceEntry;

  /// Semantic label for opening a recent item
  ///
  /// In en, this message translates to:
  /// **'Open recent item'**
  String get semanticsOpenRecentItem;

  /// Semantic label for opening a shopping item
  ///
  /// In en, this message translates to:
  /// **'Open shopping item'**
  String get semanticsOpenShoppingItem;

  /// Semantic label for opening a shopping template
  ///
  /// In en, this message translates to:
  /// **'Open shopping template'**
  String get semanticsOpenShoppingTemplate;

  /// Semantic label for opening a stat card
  ///
  /// In en, this message translates to:
  /// **'Open stat card'**
  String get semanticsOpenStatCard;

  /// Semantic label for opening a subscription
  ///
  /// In en, this message translates to:
  /// **'Open subscription'**
  String get semanticsOpenSubscription;

  /// Semantic label for opening a template
  ///
  /// In en, this message translates to:
  /// **'Open template'**
  String get semanticsOpenTemplate;

  /// Semantic label for the pause-subscription action
  ///
  /// In en, this message translates to:
  /// **'Pause subscription'**
  String get semanticsPauseSubscription;

  /// Semantic label for a tag chip
  ///
  /// In en, this message translates to:
  /// **'Select tag'**
  String get semanticsSelectTag;

  /// Semantic label for the collection switcher
  ///
  /// In en, this message translates to:
  /// **'Switch collection'**
  String get semanticsSwitchCollection;

  /// No description provided for @serverNotReachable.
  ///
  /// In en, this message translates to:
  /// **'Server Not Reachable'**
  String get serverNotReachable;

  /// No description provided for @serverUrl.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get serverUrl;

  /// No description provided for @serverUrlHelper.
  ///
  /// In en, this message translates to:
  /// **'Use your Hoomi cloud or self-hosted server URL.'**
  String get serverUrlHelper;

  /// No description provided for @serverUrlInvalidFormat.
  ///
  /// In en, this message translates to:
  /// **'URL must start with http:// or https://'**
  String get serverUrlInvalidFormat;

  /// No description provided for @serverUrlSaved.
  ///
  /// In en, this message translates to:
  /// **'Server URL saved.'**
  String get serverUrlSaved;

  /// No description provided for @serverUrlStubCaption.
  ///
  /// In en, this message translates to:
  /// **'Requires self-hosted plan. Upgrade to configure a custom server.'**
  String get serverUrlStubCaption;

  /// No description provided for @sessionLoading.
  ///
  /// In en, this message translates to:
  /// **'Checking your Hoomi session...'**
  String get sessionLoading;

  /// No description provided for @setPrimaryPhotoTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set as primary photo'**
  String get setPrimaryPhotoTooltip;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Safe generic error shown after a failed settings mutation.
  ///
  /// In en, this message translates to:
  /// **'The action could not be completed. Try again.'**
  String get settingsActionError;

  /// No description provided for @settingsMenuModules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get settingsMenuModules;

  /// No description provided for @settingsMenuNotificationChannels.
  ///
  /// In en, this message translates to:
  /// **'Notification Channels'**
  String get settingsMenuNotificationChannels;

  /// No description provided for @settingsMenuNotificationLog.
  ///
  /// In en, this message translates to:
  /// **'Notification Log'**
  String get settingsMenuNotificationLog;

  /// No description provided for @settingsModulesRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get settingsModulesRetry;

  /// No description provided for @settingsModulesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Pull to retry.'**
  String get settingsModulesSaveFailed;

  /// No description provided for @settingsModulesSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get settingsModulesSaveSuccess;

  /// No description provided for @settingsModulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn modules on or off. Core modules are always on.'**
  String get settingsModulesSubtitle;

  /// No description provided for @settingsModulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get settingsModulesTitle;

  /// No description provided for @settingsPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'App settings and account preferences will appear here after the settings phase.'**
  String get settingsPlaceholderBody;

  /// No description provided for @settingsPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings Coming Next'**
  String get settingsPlaceholderTitle;

  /// No description provided for @settingsSectionAccessControl.
  ///
  /// In en, this message translates to:
  /// **'Access Control'**
  String get settingsSectionAccessControl;

  /// No description provided for @settingsSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsSectionAccount;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get settingsSectionCollection;

  /// Settings screen data section header
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsSectionData;

  /// No description provided for @settingsSectionNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsSectionNotifications;

  /// No description provided for @settingsSectionServer.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get settingsSectionServer;

  /// No description provided for @settingsStorageUsage.
  ///
  /// In en, this message translates to:
  /// **'Storage: {used} MB / {limit} MB'**
  String settingsStorageUsage(String used, String limit);

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure your account, collection, and app preferences.'**
  String get settingsSubtitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @languageGerman.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get languageGerman;

  /// No description provided for @settingUpHoomi.
  ///
  /// In en, this message translates to:
  /// **'Setting up Hoomi...'**
  String get settingUpHoomi;

  /// No description provided for @setupCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'The app foundation is set up. Inventory features will appear as they are added.'**
  String get setupCompleteBody;

  /// No description provided for @setupCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Hoomi is ready'**
  String get setupCompleteTitle;

  /// No description provided for @setupScreenError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not load the setup screen. Try again.'**
  String get setupScreenError;

  /// No description provided for @setupStatusAction.
  ///
  /// In en, this message translates to:
  /// **'Check Setup Status'**
  String get setupStatusAction;

  /// No description provided for @shareCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get shareCreate;

  /// No description provided for @shareExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get shareExpired;

  /// No description provided for @shareExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'Expires in {days} days'**
  String shareExpiresIn(int days);

  /// No description provided for @shareLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard.'**
  String get shareLinkCopied;

  /// No description provided for @shareRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get shareRevoke;

  /// No description provided for @sharesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No share links yet.'**
  String get sharesEmpty;

  /// No description provided for @sharesEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap + to create a share link.'**
  String get sharesEmptyHint;

  /// No description provided for @sharesTile.
  ///
  /// In en, this message translates to:
  /// **'Shared Links'**
  String get sharesTile;

  /// No description provided for @sharesTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared Links'**
  String get sharesTitle;

  /// No description provided for @shoppingActionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get shoppingActionCancel;

  /// No description provided for @shoppingActionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get shoppingActionDelete;

  /// No description provided for @shoppingActionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get shoppingActionRetry;

  /// No description provided for @shoppingActiveListsSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No active lists} =1{1 active list} other{{count} active lists}}'**
  String shoppingActiveListsSummary(int count);

  /// Actual price label
  ///
  /// In en, this message translates to:
  /// **'Actual price'**
  String get shoppingActualPrice;

  /// Actual quantity label
  ///
  /// In en, this message translates to:
  /// **'Actual quantity'**
  String get shoppingActualQuantity;

  /// No description provided for @shoppingActualTotal.
  ///
  /// In en, this message translates to:
  /// **'Actual'**
  String get shoppingActualTotal;

  /// No description provided for @shoppingActualUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit: {unit}'**
  String shoppingActualUnitLabel(String unit);

  /// No description provided for @shoppingAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get shoppingAdd;

  /// No description provided for @shoppingAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get shoppingAddItem;

  /// Tooltip for the FAB that opens the add-item sheet
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get shoppingAddItemTooltip;

  /// No description provided for @shoppingAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get shoppingAddressLabel;

  /// No description provided for @shoppingAddStore.
  ///
  /// In en, this message translates to:
  /// **'Add store'**
  String get shoppingAddStore;

  /// Edit mapping button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get shoppingAisleCategoryMapEdit;

  /// Empty state for aisle category map editor
  ///
  /// In en, this message translates to:
  /// **'No categories to map. Add some first.'**
  String get shoppingAisleCategoryMapEmpty;

  /// No aisle mapped
  ///
  /// In en, this message translates to:
  /// **'(none)'**
  String get shoppingAisleCategoryMapNone;

  /// Save aisle mapping
  ///
  /// In en, this message translates to:
  /// **'Save mapping'**
  String get shoppingAisleCategoryMapSave;

  /// Title for aisle category mapping editor
  ///
  /// In en, this message translates to:
  /// **'Category ↔ Aisle mapping'**
  String get shoppingAisleCategoryMapTitle;

  /// No description provided for @shoppingAisleDeleted.
  ///
  /// In en, this message translates to:
  /// **'Aisle deleted.'**
  String get shoppingAisleDeleted;

  /// No description provided for @shoppingAisleDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete aisle. Try again.'**
  String get shoppingAisleDeleteFailed;

  /// No description provided for @shoppingAisleLabel.
  ///
  /// In en, this message translates to:
  /// **'Aisle {position}'**
  String shoppingAisleLabel(int position);

  /// No description provided for @shoppingAisleMappingDescription.
  ///
  /// In en, this message translates to:
  /// **'Tap a category to assign it to one aisle.'**
  String get shoppingAisleMappingDescription;

  /// No description provided for @shoppingAisleMappingLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories. Try again.'**
  String get shoppingAisleMappingLoadFailed;

  /// No description provided for @shoppingAisleMappingTitle.
  ///
  /// In en, this message translates to:
  /// **'Category ↔ Aisle mapping'**
  String get shoppingAisleMappingTitle;

  /// No description provided for @shoppingAislePositionLabel.
  ///
  /// In en, this message translates to:
  /// **'Position {position}'**
  String shoppingAislePositionLabel(int position);

  /// No description provided for @shoppingAisleReorderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the aisle order. Try again.'**
  String get shoppingAisleReorderFailed;

  /// No description provided for @shoppingAislesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {0 aisles} =1 {1 aisle} other {{count} aisles}}'**
  String shoppingAislesCount(int count);

  /// No description provided for @shoppingAislesTitle.
  ///
  /// In en, this message translates to:
  /// **'Aisles'**
  String get shoppingAislesTitle;

  /// No description provided for @shoppingAnalyticsAverageDays.
  ///
  /// In en, this message translates to:
  /// **'Every {days} days on average'**
  String shoppingAnalyticsAverageDays(String days);

  /// No description provided for @shoppingAnalyticsDonutChartLabel.
  ///
  /// In en, this message translates to:
  /// **'Spending by store chart'**
  String get shoppingAnalyticsDonutChartLabel;

  /// No description provided for @shoppingAnalyticsFrequencyAverageDaysColumn.
  ///
  /// In en, this message translates to:
  /// **'Average days'**
  String get shoppingAnalyticsFrequencyAverageDaysColumn;

  /// No description provided for @shoppingAnalyticsFrequencyCountColumn.
  ///
  /// In en, this message translates to:
  /// **'Purchases'**
  String get shoppingAnalyticsFrequencyCountColumn;

  /// No description provided for @shoppingAnalyticsFrequencyItemColumn.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get shoppingAnalyticsFrequencyItemColumn;

  /// No description provided for @shoppingAnalyticsFrequencyPredictionColumn.
  ///
  /// In en, this message translates to:
  /// **'Next purchase'**
  String get shoppingAnalyticsFrequencyPredictionColumn;

  /// No description provided for @shoppingAnalyticsLastBoughtOn.
  ///
  /// In en, this message translates to:
  /// **'Last bought {date}'**
  String shoppingAnalyticsLastBoughtOn(String date);

  /// No description provided for @shoppingAnalyticsLastBoughtUnknown.
  ///
  /// In en, this message translates to:
  /// **'Last purchase unknown'**
  String get shoppingAnalyticsLastBoughtUnknown;

  /// No description provided for @shoppingAnalyticsLineChartSemantics.
  ///
  /// In en, this message translates to:
  /// **'Spending trend chart. {summary}'**
  String shoppingAnalyticsLineChartSemantics(String summary);

  /// No description provided for @shoppingAnalyticsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading shopping analytics...'**
  String get shoppingAnalyticsLoading;

  /// No description provided for @shoppingAnalyticsNoFrequency.
  ///
  /// In en, this message translates to:
  /// **'No repeat-purchase data is available yet.'**
  String get shoppingAnalyticsNoFrequency;

  /// No description provided for @shoppingAnalyticsNoSeasonal.
  ///
  /// In en, this message translates to:
  /// **'No seasonal suggestions are available for this month.'**
  String get shoppingAnalyticsNoSeasonal;

  /// No description provided for @shoppingAnalyticsNoStores.
  ///
  /// In en, this message translates to:
  /// **'No store breakdown is available for this period.'**
  String get shoppingAnalyticsNoStores;

  /// No description provided for @shoppingAnalyticsNoTopItems.
  ///
  /// In en, this message translates to:
  /// **'No top-item data is available for this period.'**
  String get shoppingAnalyticsNoTopItems;

  /// No description provided for @shoppingAnalyticsNoTotals.
  ///
  /// In en, this message translates to:
  /// **'No spending totals are available for this period.'**
  String get shoppingAnalyticsNoTotals;

  /// No description provided for @shoppingAnalyticsPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Analytics period'**
  String get shoppingAnalyticsPeriodLabel;

  /// No description provided for @shoppingAnalyticsPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get shoppingAnalyticsPeriodMonth;

  /// No description provided for @shoppingAnalyticsPeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get shoppingAnalyticsPeriodWeek;

  /// No description provided for @shoppingAnalyticsPeriodYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get shoppingAnalyticsPeriodYear;

  /// No description provided for @shoppingAnalyticsPredictionInDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1 {In 1 day} other {In {days} days}}'**
  String shoppingAnalyticsPredictionInDays(int days);

  /// No description provided for @shoppingAnalyticsPredictionOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get shoppingAnalyticsPredictionOverdue;

  /// No description provided for @shoppingAnalyticsPredictionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get shoppingAnalyticsPredictionToday;

  /// No description provided for @shoppingAnalyticsPredictionUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get shoppingAnalyticsPredictionUnknown;

  /// No description provided for @shoppingAnalyticsPredictionWithDate.
  ///
  /// In en, this message translates to:
  /// **'{status} · {date}'**
  String shoppingAnalyticsPredictionWithDate(String status, String date);

  /// No description provided for @shoppingAnalyticsPurchaseFrequencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase frequency'**
  String get shoppingAnalyticsPurchaseFrequencyTitle;

  /// No description provided for @shoppingAnalyticsPurchasesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No purchases} =1 {1 purchase} other {{count} purchases}}'**
  String shoppingAnalyticsPurchasesCount(int count);

  /// No description provided for @shoppingAnalyticsRankedItemSemantics.
  ///
  /// In en, this message translates to:
  /// **'Rank {rank}: {label}, {amount}'**
  String shoppingAnalyticsRankedItemSemantics(
    String rank,
    String label,
    String amount,
  );

  /// No description provided for @shoppingAnalyticsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh all'**
  String get shoppingAnalyticsRefresh;

  /// No description provided for @shoppingAnalyticsRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing shopping analytics'**
  String get shoppingAnalyticsRefreshing;

  /// No description provided for @shoppingAnalyticsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get shoppingAnalyticsRetry;

  /// No description provided for @shoppingAnalyticsSeasonalHistory.
  ///
  /// In en, this message translates to:
  /// **'{lastBought} · {yearsBought}'**
  String shoppingAnalyticsSeasonalHistory(
    String lastBought,
    String yearsBought,
  );

  /// No description provided for @shoppingAnalyticsSeasonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Seasonal suggestions'**
  String get shoppingAnalyticsSeasonalTitle;

  /// No description provided for @shoppingAnalyticsSectionLoadError.
  ///
  /// In en, this message translates to:
  /// **'This section could not be loaded. Check the connection and try again.'**
  String get shoppingAnalyticsSectionLoadError;

  /// No description provided for @shoppingAnalyticsSemanticSeparator.
  ///
  /// In en, this message translates to:
  /// **'; '**
  String get shoppingAnalyticsSemanticSeparator;

  /// No description provided for @shoppingAnalyticsSemanticValue.
  ///
  /// In en, this message translates to:
  /// **'{label}, {value}'**
  String shoppingAnalyticsSemanticValue(String label, String value);

  /// No description provided for @shoppingAnalyticsSpendingSection.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get shoppingAnalyticsSpendingSection;

  /// No description provided for @shoppingAnalyticsStaleDataError.
  ///
  /// In en, this message translates to:
  /// **'Latest data could not be loaded. Showing the previous results.'**
  String get shoppingAnalyticsStaleDataError;

  /// No description provided for @shoppingAnalyticsStoreBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'By store'**
  String get shoppingAnalyticsStoreBreakdownTitle;

  /// No description provided for @shoppingAnalyticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See spending patterns, repeat purchases, and seasonal items at a glance.'**
  String get shoppingAnalyticsSubtitle;

  /// No description provided for @shoppingAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping Analytics'**
  String get shoppingAnalyticsTitle;

  /// No description provided for @shoppingAnalyticsTopItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Top items'**
  String get shoppingAnalyticsTopItemsTitle;

  /// No description provided for @shoppingAnalyticsTotalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Spending trend'**
  String get shoppingAnalyticsTotalsTitle;

  /// No description provided for @shoppingAnalyticsYearsBought.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =0 {No yearly history} =1 {Bought in 1 year} other {Bought in {years} years}}'**
  String shoppingAnalyticsYearsBought(int years);

  /// No description provided for @shoppingArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get shoppingArchiveAction;

  /// No description provided for @shoppingBudgetInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid budget.'**
  String get shoppingBudgetInvalid;

  /// No description provided for @shoppingBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get shoppingBudgetLabel;

  /// No description provided for @shoppingBudgetNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Budget cannot be negative.'**
  String get shoppingBudgetNonNegative;

  /// No description provided for @shoppingBudgetOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget (optional)'**
  String get shoppingBudgetOptionalLabel;

  /// No description provided for @shoppingBudgetPrefix.
  ///
  /// In en, this message translates to:
  /// **'budget {amount}'**
  String shoppingBudgetPrefix(String amount);

  /// No description provided for @shoppingBudgetProgressSemantics.
  ///
  /// In en, this message translates to:
  /// **'{spent} spent out of {budget}'**
  String shoppingBudgetProgressSemantics(String spent, String budget);

  /// No description provided for @shoppingBudgetSpentOf.
  ///
  /// In en, this message translates to:
  /// **'{spent} of {budget}'**
  String shoppingBudgetSpentOf(String spent, String budget);

  /// No description provided for @shoppingCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get shoppingCancel;

  /// No description provided for @shoppingCaptureActualsFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not save the actual quantity and price. Try again.'**
  String get shoppingCaptureActualsFailure;

  /// Title for capture-actuals dialog on check-on
  ///
  /// In en, this message translates to:
  /// **'Capture actuals'**
  String get shoppingCaptureActualsTitle;

  /// Save capture actuals
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get shoppingCaptureSave;

  /// Skip capture actuals
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get shoppingCaptureSkip;

  /// No description provided for @shoppingCategoriesLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories. Try again.'**
  String get shoppingCategoriesLoadFailure;

  /// No description provided for @shoppingCategoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get shoppingCategoryFood;

  /// No description provided for @shoppingCategoryMixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get shoppingCategoryMixed;

  /// No description provided for @shoppingCategorySupplies.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get shoppingCategorySupplies;

  /// No description provided for @shoppingChooseStoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select a store to group items by aisle.'**
  String get shoppingChooseStoreSubtitle;

  /// No description provided for @shoppingChooseStoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a store'**
  String get shoppingChooseStoreTitle;

  /// No description provided for @shoppingClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get shoppingClearFilters;

  /// No description provided for @shoppingClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get shoppingClearSearch;

  /// No description provided for @shoppingClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get shoppingClearSelection;

  /// No description provided for @shoppingColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get shoppingColorLabel;

  /// No description provided for @shoppingCompleteAnyway.
  ///
  /// In en, this message translates to:
  /// **'Complete anyway'**
  String get shoppingCompleteAnyway;

  /// Popup menu action that completes the current shopping list
  ///
  /// In en, this message translates to:
  /// **'Complete list'**
  String get shoppingCompleteListAction;

  /// No description provided for @shoppingCompleteListReady.
  ///
  /// In en, this message translates to:
  /// **'All items are checked. This list is ready to complete.'**
  String get shoppingCompleteListReady;

  /// No description provided for @shoppingCompleteListUncheckedWarning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is still unchecked. Completing now will leave it unchecked.} other{{count} items are still unchecked. Completing now will leave them unchecked.}}'**
  String shoppingCompleteListUncheckedWarning(int count);

  /// No description provided for @shoppingCompletionTitle.
  ///
  /// In en, this message translates to:
  /// **'List complete'**
  String get shoppingCompletionTitle;

  /// No description provided for @shoppingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get shoppingContinue;

  /// No description provided for @shoppingContinuedListName.
  ///
  /// In en, this message translates to:
  /// **'{name} (continued)'**
  String shoppingContinuedListName(String name);

  /// No description provided for @shoppingCreateListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Name the list, set an optional budget, or start from a template.'**
  String get shoppingCreateListSubtitle;

  /// No description provided for @shoppingCreateListTitle.
  ///
  /// In en, this message translates to:
  /// **'New shopping list'**
  String get shoppingCreateListTitle;

  /// No description provided for @shoppingCreateListTooltip.
  ///
  /// In en, this message translates to:
  /// **'Create list'**
  String get shoppingCreateListTooltip;

  /// No description provided for @shoppingDefaultCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Default item category (optional)'**
  String get shoppingDefaultCategoryLabel;

  /// No description provided for @shoppingDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get shoppingDelete;

  /// No description provided for @shoppingDeleteAisleContent.
  ///
  /// In en, this message translates to:
  /// **'Items assigned to this aisle will no longer be grouped here. This cannot be undone.'**
  String get shoppingDeleteAisleContent;

  /// No description provided for @shoppingDeleteAisleTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String shoppingDeleteAisleTitle(String name);

  /// Popup menu action that deletes the current shopping list
  ///
  /// In en, this message translates to:
  /// **'Delete list'**
  String get shoppingDeleteListAction;

  /// Delete shopping item photo
  ///
  /// In en, this message translates to:
  /// **'Delete photo'**
  String get shoppingDeletePhoto;

  /// Confirm delete photo body
  ///
  /// In en, this message translates to:
  /// **'The photo will be removed from this item.'**
  String get shoppingDeletePhotoConfirmBody;

  /// Confirm delete photo title
  ///
  /// In en, this message translates to:
  /// **'Delete photo?'**
  String get shoppingDeletePhotoConfirmTitle;

  /// No description provided for @shoppingDeleteStore.
  ///
  /// In en, this message translates to:
  /// **'Delete store'**
  String get shoppingDeleteStore;

  /// No description provided for @shoppingDeleteStoreContent.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get shoppingDeleteStoreContent;

  /// No description provided for @shoppingDeleteStoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String shoppingDeleteStoreTitle(String name);

  /// No description provided for @shoppingDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Food for the weekend'**
  String get shoppingDescriptionHint;

  /// No description provided for @shoppingDescriptionOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get shoppingDescriptionOptionalLabel;

  /// No description provided for @shoppingDetailShowingCachedData.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh this list. Showing the last loaded data.'**
  String get shoppingDetailShowingCachedData;

  /// No description provided for @shoppingDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get shoppingDismiss;

  /// No description provided for @shoppingDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get shoppingDone;

  /// No description provided for @shoppingEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get shoppingEdit;

  /// No description provided for @shoppingEditItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get shoppingEditItemTitle;

  /// No description provided for @shoppingEditStore.
  ///
  /// In en, this message translates to:
  /// **'Edit store'**
  String get shoppingEditStore;

  /// No description provided for @shoppingEditStoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Store'**
  String get shoppingEditStoreTitle;

  /// No description provided for @shoppingEstimatedPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated price (optional)'**
  String get shoppingEstimatedPriceLabel;

  /// No description provided for @shoppingEstimatedTotal.
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get shoppingEstimatedTotal;

  /// No description provided for @shoppingFilterAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get shoppingFilterAllCategories;

  /// No description provided for @shoppingFilterAllStores.
  ///
  /// In en, this message translates to:
  /// **'All stores'**
  String get shoppingFilterAllStores;

  /// No description provided for @shoppingFilterSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get shoppingFilterSort;

  /// No description provided for @shoppingFilterSortCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Order'**
  String get shoppingFilterSortCustom;

  /// No description provided for @shoppingFilterSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get shoppingFilterSortName;

  /// No description provided for @shoppingFilterSortOrigin.
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get shoppingFilterSortOrigin;

  /// No description provided for @shoppingFilterSortQty.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get shoppingFilterSortQty;

  /// No description provided for @shoppingFilterStore.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get shoppingFilterStore;

  /// No description provided for @shoppingGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get shoppingGoBack;

  /// No description provided for @shoppingHeaderCheckedCount.
  ///
  /// In en, this message translates to:
  /// **'{checkedCount} / {itemCount} checked'**
  String shoppingHeaderCheckedCount(int checkedCount, int itemCount);

  /// No description provided for @shoppingInlineAddHint.
  ///
  /// In en, this message translates to:
  /// **'Add to list…'**
  String get shoppingInlineAddHint;

  /// No description provided for @shoppingInlineAddTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get shoppingInlineAddTooltip;

  /// No description provided for @shoppingItemAdded.
  ///
  /// In en, this message translates to:
  /// **'Item added'**
  String get shoppingItemAdded;

  /// No description provided for @shoppingItemAddFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not add item. Try again.'**
  String get shoppingItemAddFailure;

  /// No description provided for @shoppingItemCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get shoppingItemCategoryLabel;

  /// No description provided for @shoppingItemDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the item from the list.'**
  String get shoppingItemDeleteConfirmBody;

  /// No description provided for @shoppingItemDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{itemName}\"?'**
  String shoppingItemDeleteConfirmTitle(String itemName);

  /// No description provided for @shoppingItemDeleted.
  ///
  /// In en, this message translates to:
  /// **'Item deleted'**
  String get shoppingItemDeleted;

  /// No description provided for @shoppingItemDeleteFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not delete item. Try again.'**
  String get shoppingItemDeleteFailure;

  /// No description provided for @shoppingItemLinkSearchFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not search pantry items. Try again.'**
  String get shoppingItemLinkSearchFailure;

  /// No description provided for @shoppingItemMenuDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get shoppingItemMenuDelete;

  /// No description provided for @shoppingItemMenuEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get shoppingItemMenuEdit;

  /// No description provided for @shoppingItemMenuMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get shoppingItemMenuMove;

  /// No description provided for @shoppingItemMenuPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get shoppingItemMenuPhoto;

  /// No description provided for @shoppingItemMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions for {itemName}'**
  String shoppingItemMoreActions(String itemName);

  /// No description provided for @shoppingItemNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Milk'**
  String get shoppingItemNameHint;

  /// No description provided for @shoppingItemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get shoppingItemNameLabel;

  /// No description provided for @shoppingItemNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an item name.'**
  String get shoppingItemNameRequired;

  /// No description provided for @shoppingItemPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Item photo'**
  String get shoppingItemPhotoTitle;

  /// No description provided for @shoppingItemToggleFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not update item status. Try again.'**
  String get shoppingItemToggleFailure;

  /// No description provided for @shoppingItemUpdated.
  ///
  /// In en, this message translates to:
  /// **'Item updated'**
  String get shoppingItemUpdated;

  /// No description provided for @shoppingItemUpdateFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not update item. Try again.'**
  String get shoppingItemUpdateFailure;

  /// No description provided for @shoppingKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get shoppingKeepEditing;

  /// No description provided for @shoppingLinkItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose an existing pantry item to link.'**
  String get shoppingLinkItemSubtitle;

  /// No description provided for @shoppingLinkToFoodItem.
  ///
  /// In en, this message translates to:
  /// **'Link to food item'**
  String get shoppingLinkToFoodItem;

  /// No description provided for @shoppingLinkToSuppliesItem.
  ///
  /// In en, this message translates to:
  /// **'Link to supplies item'**
  String get shoppingLinkToSuppliesItem;

  /// No description provided for @shoppingListArchived.
  ///
  /// In en, this message translates to:
  /// **'List archived'**
  String get shoppingListArchived;

  /// No description provided for @shoppingListArchiveFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not archive. Try again.'**
  String get shoppingListArchiveFailure;

  /// No description provided for @shoppingListCardSemantics.
  ///
  /// In en, this message translates to:
  /// **'{listName}, {status}, {checkedCount} of {itemCount} checked'**
  String shoppingListCardSemantics(
    String listName,
    String status,
    int checkedCount,
    int itemCount,
  );

  /// No description provided for @shoppingListComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete Shopping'**
  String get shoppingListComplete;

  /// No description provided for @shoppingListCompleteFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not complete list. Try again.'**
  String get shoppingListCompleteFailure;

  /// No description provided for @shoppingListCreated.
  ///
  /// In en, this message translates to:
  /// **'List created'**
  String get shoppingListCreated;

  /// No description provided for @shoppingListCreateFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not create list. Try again.'**
  String get shoppingListCreateFailure;

  /// No description provided for @shoppingListDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get shoppingListDeleteConfirmBody;

  /// No description provided for @shoppingListDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{listName}\"?'**
  String shoppingListDeleteConfirmTitle(String listName);

  /// No description provided for @shoppingListDeleted.
  ///
  /// In en, this message translates to:
  /// **'List deleted'**
  String get shoppingListDeleted;

  /// No description provided for @shoppingListDeleteFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not delete list. Try again.'**
  String get shoppingListDeleteFailure;

  /// Empty state title for shopping list detail
  ///
  /// In en, this message translates to:
  /// **'List is empty'**
  String get shoppingListEmpty;

  /// Empty state subtitle for shopping list detail
  ///
  /// In en, this message translates to:
  /// **'Tap + to add your first item.'**
  String get shoppingListEmptySubtitle;

  /// No description provided for @shoppingListItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String shoppingListItemsCount(int count);

  /// No description provided for @shoppingListItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'List Items'**
  String get shoppingListItemsTitle;

  /// No description provided for @shoppingListMarkedComplete.
  ///
  /// In en, this message translates to:
  /// **'List marked complete'**
  String get shoppingListMarkedComplete;

  /// No description provided for @shoppingListNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Weekly groceries'**
  String get shoppingListNameHint;

  /// No description provided for @shoppingListNameLabel.
  ///
  /// In en, this message translates to:
  /// **'List name'**
  String get shoppingListNameLabel;

  /// No description provided for @shoppingListNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a list name.'**
  String get shoppingListNameRequired;

  /// No description provided for @shoppingListNew.
  ///
  /// In en, this message translates to:
  /// **'New List'**
  String get shoppingListNew;

  /// No description provided for @shoppingListNotFound.
  ///
  /// In en, this message translates to:
  /// **'List not found. It may have been deleted.'**
  String get shoppingListNotFound;

  /// No description provided for @shoppingListSaveTemplateFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not save template. Try again.'**
  String get shoppingListSaveTemplateFailure;

  /// No description provided for @shoppingListSaveTemplateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved as \"{templateName}\". Open Templates to rename.'**
  String shoppingListSaveTemplateSuccess(String templateName);

  /// No description provided for @shoppingListsLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not load lists. Check your connection and try again.'**
  String get shoppingListsLoadFailure;

  /// No description provided for @shoppingListsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading lists…'**
  String get shoppingListsLoading;

  /// No description provided for @shoppingListsShowingCachedData.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh lists. Showing the last loaded data.'**
  String get shoppingListsShowingCachedData;

  /// No description provided for @shoppingListsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping Lists'**
  String get shoppingListsTitle;

  /// No description provided for @shoppingListSyncFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not load new items. Try again.'**
  String get shoppingListSyncFailure;

  /// No description provided for @shoppingListSyncNoNewItems.
  ///
  /// In en, this message translates to:
  /// **'No new items to sync.'**
  String get shoppingListSyncNoNewItems;

  /// No description provided for @shoppingListTabActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get shoppingListTabActive;

  /// No description provided for @shoppingListTabArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get shoppingListTabArchived;

  /// No description provided for @shoppingListTabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get shoppingListTabCompleted;

  /// Failure message when initial shopping list fetch errors
  ///
  /// In en, this message translates to:
  /// **'Could not load list. Pull to refresh.'**
  String get shoppingLoadFailure;

  /// No description provided for @shoppingLoadingList.
  ///
  /// In en, this message translates to:
  /// **'Loading list…'**
  String get shoppingLoadingList;

  /// No description provided for @shoppingLoadingRecipes.
  ///
  /// In en, this message translates to:
  /// **'Loading recipes…'**
  String get shoppingLoadingRecipes;

  /// No description provided for @shoppingLoadingStore.
  ///
  /// In en, this message translates to:
  /// **'Loading store...'**
  String get shoppingLoadingStore;

  /// No description provided for @shoppingLoadingStores.
  ///
  /// In en, this message translates to:
  /// **'Loading stores…'**
  String get shoppingLoadingStores;

  /// No description provided for @shoppingLoadingTrip.
  ///
  /// In en, this message translates to:
  /// **'Loading trip…'**
  String get shoppingLoadingTrip;

  /// No description provided for @shoppingMappedCategoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No categories assigned} =1 {1 category assigned} other {{count} categories assigned}}'**
  String shoppingMappedCategoriesCount(int count);

  /// No description provided for @shoppingMappingSaved.
  ///
  /// In en, this message translates to:
  /// **'Mapping saved.'**
  String get shoppingMappingSaved;

  /// No description provided for @shoppingMappingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save mapping.'**
  String get shoppingMappingSaveFailed;

  /// No description provided for @shoppingModule.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get shoppingModule;

  /// No description provided for @shoppingMoneyInputHelper.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount in major units, for example 12.50.'**
  String get shoppingMoneyInputHelper;

  /// No description provided for @shoppingMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get shoppingMoreActions;

  /// Tag for current list in move picker
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get shoppingMoveCurrentList;

  /// No description provided for @shoppingMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get shoppingMoveDown;

  /// No description provided for @shoppingMovedToList.
  ///
  /// In en, this message translates to:
  /// **'Moved to \"{listName}\".'**
  String shoppingMovedToList(String listName);

  /// No description provided for @shoppingMoveItemFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not move item. Try again.'**
  String get shoppingMoveItemFailure;

  /// No description provided for @shoppingMoveItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose another active list for this item.'**
  String get shoppingMoveItemSubtitle;

  /// Move shopping item to another list
  ///
  /// In en, this message translates to:
  /// **'Move to list'**
  String get shoppingMoveToList;

  /// No description provided for @shoppingMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get shoppingMoveUp;

  /// Body for new-items sheet
  ///
  /// In en, this message translates to:
  /// **'These items weren\'t on the original template. Sync them back?'**
  String get shoppingNewItemsBody;

  /// Snackbar showing count of new items
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new items} =1{1 new item since template} other{{count} new items since template}}'**
  String shoppingNewItemsSnackbar(int count);

  /// Sync selected items back to source template
  ///
  /// In en, this message translates to:
  /// **'Sync to template'**
  String get shoppingNewItemsSync;

  /// No description provided for @shoppingNewItemsSynced.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item synced to the template} other{{count} items synced to the template}}'**
  String shoppingNewItemsSynced(int count);

  /// No description provided for @shoppingNewItemsSyncFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not sync the selected items. Try again.'**
  String get shoppingNewItemsSyncFailure;

  /// Title for new-items sheet
  ///
  /// In en, this message translates to:
  /// **'New items since template'**
  String get shoppingNewItemsTitle;

  /// No description provided for @shoppingNoActiveListsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a shopping list to get started.'**
  String get shoppingNoActiveListsSubtitle;

  /// No description provided for @shoppingNoActiveListsTitle.
  ///
  /// In en, this message translates to:
  /// **'No active lists'**
  String get shoppingNoActiveListsTitle;

  /// No description provided for @shoppingNoAislesEditMessage.
  ///
  /// In en, this message translates to:
  /// **'No aisles. Tap \"Add\" to create one.'**
  String get shoppingNoAislesEditMessage;

  /// No description provided for @shoppingNoAislesMessage.
  ///
  /// In en, this message translates to:
  /// **'No aisles yet. Add one to group items by location.'**
  String get shoppingNoAislesMessage;

  /// No description provided for @shoppingNoAislesToMap.
  ///
  /// In en, this message translates to:
  /// **'No aisles to map. Add some first.'**
  String get shoppingNoAislesToMap;

  /// No description provided for @shoppingNoArchivedListsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Archived lists will appear here.'**
  String get shoppingNoArchivedListsSubtitle;

  /// No description provided for @shoppingNoArchivedListsTitle.
  ///
  /// In en, this message translates to:
  /// **'No archived lists'**
  String get shoppingNoArchivedListsTitle;

  /// No description provided for @shoppingNoCompletedListsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Completed lists will appear here.'**
  String get shoppingNoCompletedListsSubtitle;

  /// No description provided for @shoppingNoCompletedListsTitle.
  ///
  /// In en, this message translates to:
  /// **'No completed lists'**
  String get shoppingNoCompletedListsTitle;

  /// No description provided for @shoppingNoFoodItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No food items found.'**
  String get shoppingNoFoodItemsFound;

  /// No description provided for @shoppingNoItemsMatchFilters.
  ///
  /// In en, this message translates to:
  /// **'No items match these filters'**
  String get shoppingNoItemsMatchFilters;

  /// No description provided for @shoppingNoItemsMatchFiltersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clear one or more filters to see the rest of the list.'**
  String get shoppingNoItemsMatchFiltersSubtitle;

  /// No description provided for @shoppingNoMatchingLists.
  ///
  /// In en, this message translates to:
  /// **'No lists match your search.'**
  String get shoppingNoMatchingLists;

  /// No description provided for @shoppingNoNewItemsToSync.
  ///
  /// In en, this message translates to:
  /// **'No new items to sync.'**
  String get shoppingNoNewItemsToSync;

  /// Empty state for move-to-list sheet
  ///
  /// In en, this message translates to:
  /// **'No other lists. Create one first.'**
  String get shoppingNoOtherLists;

  /// No description provided for @shoppingNoStoresSaved.
  ///
  /// In en, this message translates to:
  /// **'No stores saved.'**
  String get shoppingNoStoresSaved;

  /// No description provided for @shoppingNoStoresSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a store to enable trip mode and aisle grouping.'**
  String get shoppingNoStoresSubtitle;

  /// No description provided for @shoppingNoStoresTitle.
  ///
  /// In en, this message translates to:
  /// **'No stores saved'**
  String get shoppingNoStoresTitle;

  /// No description provided for @shoppingNoSuppliesItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No supplies items found.'**
  String get shoppingNoSuppliesItemsFound;

  /// No description provided for @shoppingNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get shoppingNotesLabel;

  /// No description provided for @shoppingNotesOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get shoppingNotesOptionalLabel;

  /// No description provided for @shoppingPhotoDeleted.
  ///
  /// In en, this message translates to:
  /// **'Photo deleted'**
  String get shoppingPhotoDeleted;

  /// No description provided for @shoppingPhotoDeleteFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not delete photo. Try again.'**
  String get shoppingPhotoDeleteFailure;

  /// No description provided for @shoppingPhotoRequirements.
  ///
  /// In en, this message translates to:
  /// **'Choose a JPG, PNG, WebP, HEIC, or HEIF image up to 10 MB.'**
  String get shoppingPhotoRequirements;

  /// No description provided for @shoppingPhotoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Photo is too large. The maximum size is 10 MB.'**
  String get shoppingPhotoTooLarge;

  /// No description provided for @shoppingPhotoUnsupportedType.
  ///
  /// In en, this message translates to:
  /// **'Choose a supported image file.'**
  String get shoppingPhotoUnsupportedType;

  /// No description provided for @shoppingPhotoUploaded.
  ///
  /// In en, this message translates to:
  /// **'Photo uploaded'**
  String get shoppingPhotoUploaded;

  /// No description provided for @shoppingPhotoUploadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not upload photo. Try again.'**
  String get shoppingPhotoUploadFailure;

  /// No description provided for @shoppingPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price.'**
  String get shoppingPriceInvalid;

  /// No description provided for @shoppingPriceNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Price cannot be negative.'**
  String get shoppingPriceNonNegative;

  /// No description provided for @shoppingQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number.'**
  String get shoppingQuantityInvalid;

  /// No description provided for @shoppingQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get shoppingQuantityLabel;

  /// No description provided for @shoppingQuantityMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'Quantity must be greater than zero.'**
  String get shoppingQuantityMustBePositive;

  /// No description provided for @shoppingQuantityNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Quantity cannot be negative.'**
  String get shoppingQuantityNonNegative;

  /// No description provided for @shoppingReorderItem.
  ///
  /// In en, this message translates to:
  /// **'Reorder item'**
  String get shoppingReorderItem;

  /// Replace existing photo
  ///
  /// In en, this message translates to:
  /// **'Replace photo'**
  String get shoppingReplacePhoto;

  /// No description provided for @shoppingRequiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get shoppingRequiredField;

  /// No description provided for @shoppingResolveAddToFood.
  ///
  /// In en, this message translates to:
  /// **'Add to food'**
  String get shoppingResolveAddToFood;

  /// No description provided for @shoppingResolveAddToSupplies.
  ///
  /// In en, this message translates to:
  /// **'Add to supplies'**
  String get shoppingResolveAddToSupplies;

  /// No description provided for @shoppingResolveLinkExisting.
  ///
  /// In en, this message translates to:
  /// **'Link existing'**
  String get shoppingResolveLinkExisting;

  /// No description provided for @shoppingResolveRemainingItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Resolve 1 more item to continue.} other{Resolve {count} more items to continue.}}'**
  String shoppingResolveRemainingItems(int count);

  /// No description provided for @shoppingResolveSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get shoppingResolveSkip;

  /// No description provided for @shoppingRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get shoppingRetry;

  /// No description provided for @shoppingSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get shoppingSave;

  /// Save current shopping list as a reusable template
  ///
  /// In en, this message translates to:
  /// **'Save as template'**
  String get shoppingSaveAsTemplate;

  /// No description provided for @shoppingSaveMapping.
  ///
  /// In en, this message translates to:
  /// **'Save mapping'**
  String get shoppingSaveMapping;

  /// No description provided for @shoppingSearchFoodItems.
  ///
  /// In en, this message translates to:
  /// **'Search food items…'**
  String get shoppingSearchFoodItems;

  /// No description provided for @shoppingSearchListsHint.
  ///
  /// In en, this message translates to:
  /// **'Search lists…'**
  String get shoppingSearchListsHint;

  /// No description provided for @shoppingSearchSuppliesItems.
  ///
  /// In en, this message translates to:
  /// **'Search supplies items…'**
  String get shoppingSearchSuppliesItems;

  /// No description provided for @shoppingSeasonalInSeason.
  ///
  /// In en, this message translates to:
  /// **'In season: {items}'**
  String shoppingSeasonalInSeason(String items);

  /// No description provided for @shoppingSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get shoppingSelectAll;

  /// No description provided for @shoppingSelectedItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items selected} =1{1 item selected} other{{count} items selected}}'**
  String shoppingSelectedItemsCount(int count);

  /// No description provided for @shoppingSelectTemplate.
  ///
  /// In en, this message translates to:
  /// **'Select template'**
  String get shoppingSelectTemplate;

  /// No description provided for @shoppingShareCsv.
  ///
  /// In en, this message translates to:
  /// **'Copy as CSV'**
  String get shoppingShareCsv;

  /// No description provided for @shoppingShareFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not share this list. Try again.'**
  String get shoppingShareFailure;

  /// No description provided for @shoppingShareHeading.
  ///
  /// In en, this message translates to:
  /// **'Share…'**
  String get shoppingShareHeading;

  /// No description provided for @shoppingShareJson.
  ///
  /// In en, this message translates to:
  /// **'Copy as JSON'**
  String get shoppingShareJson;

  /// No description provided for @shoppingShareReady.
  ///
  /// In en, this message translates to:
  /// **'{format} ready ({chars} chars)'**
  String shoppingShareReady(String format, int chars);

  /// No description provided for @shoppingShareText.
  ///
  /// In en, this message translates to:
  /// **'Copy as text'**
  String get shoppingShareText;

  /// No description provided for @shoppingShopAtStore.
  ///
  /// In en, this message translates to:
  /// **'Shop at {storeName}'**
  String shoppingShopAtStore(String storeName);

  /// SSE indicator status while stream is opening
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get shoppingSseConnecting;

  /// SSE indicator status when stream is connected
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get shoppingSseLive;

  /// SSE indicator showing how many users are viewing this list
  ///
  /// In en, this message translates to:
  /// **'{count} online'**
  String shoppingSseOnline(int count);

  /// No description provided for @shoppingSseStatusConnecting.
  ///
  /// In en, this message translates to:
  /// **'Live updates are connecting'**
  String get shoppingSseStatusConnecting;

  /// No description provided for @shoppingSseStatusLive.
  ///
  /// In en, this message translates to:
  /// **'Live updates are connected'**
  String get shoppingSseStatusLive;

  /// No description provided for @shoppingStartFromTemplate.
  ///
  /// In en, this message translates to:
  /// **'Start from a template'**
  String get shoppingStartFromTemplate;

  /// No description provided for @shoppingStartFromTemplateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copy the template items into this new list.'**
  String get shoppingStartFromTemplateSubtitle;

  /// Tooltip for the trip action in shopping list detail
  ///
  /// In en, this message translates to:
  /// **'Start trip'**
  String get shoppingStartTripTooltip;

  /// No description provided for @shoppingStoreAddAisle.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get shoppingStoreAddAisle;

  /// No description provided for @shoppingStoreAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get shoppingStoreAddress;

  /// No description provided for @shoppingStoreAddressHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 123 Main St'**
  String get shoppingStoreAddressHint;

  /// No description provided for @shoppingStoreAisleDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get shoppingStoreAisleDelete;

  /// No description provided for @shoppingStoreAisleNumber.
  ///
  /// In en, this message translates to:
  /// **'Aisle {number}'**
  String shoppingStoreAisleNumber(int number);

  /// No description provided for @shoppingStoreAisles.
  ///
  /// In en, this message translates to:
  /// **'Aisles'**
  String get shoppingStoreAisles;

  /// No description provided for @shoppingStoreAislesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No aisles} =1 {1 aisle} other {{count} aisles}}'**
  String shoppingStoreAislesCount(int count);

  /// No description provided for @shoppingStoreCardSemantics.
  ///
  /// In en, this message translates to:
  /// **'{storeName}, {count, plural, =0{no aisles} =1{1 aisle} other{{count} aisles}}'**
  String shoppingStoreCardSemantics(String storeName, int count);

  /// No description provided for @shoppingStoreColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get shoppingStoreColor;

  /// No description provided for @shoppingStoreCreated.
  ///
  /// In en, this message translates to:
  /// **'Store created'**
  String get shoppingStoreCreated;

  /// No description provided for @shoppingStoreCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not save store. Try again.'**
  String get shoppingStoreCreateError;

  /// No description provided for @shoppingStoreDeleted.
  ///
  /// In en, this message translates to:
  /// **'Store deleted.'**
  String get shoppingStoreDeleted;

  /// No description provided for @shoppingStoreDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete store. Try again.'**
  String get shoppingStoreDeleteFailed;

  /// No description provided for @shoppingStoreDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get shoppingStoreDismiss;

  /// No description provided for @shoppingStoreManageDescription.
  ///
  /// In en, this message translates to:
  /// **'Arrange aisles in the order you walk through the store.'**
  String get shoppingStoreManageDescription;

  /// No description provided for @shoppingStoreName.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get shoppingStoreName;

  /// No description provided for @shoppingStoreNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Carrefour'**
  String get shoppingStoreNameHint;

  /// No description provided for @shoppingStoreNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get shoppingStoreNameLabel;

  /// No description provided for @shoppingStoreNew.
  ///
  /// In en, this message translates to:
  /// **'New Store'**
  String get shoppingStoreNew;

  /// No description provided for @shoppingStoreNoAisles.
  ///
  /// In en, this message translates to:
  /// **'No aisles. Tap \"Add\" to create one.'**
  String get shoppingStoreNoAisles;

  /// No description provided for @shoppingStoreNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get shoppingStoreNotes;

  /// No description provided for @shoppingStoreNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Optional notes'**
  String get shoppingStoreNotesHint;

  /// No description provided for @shoppingStoreNotFound.
  ///
  /// In en, this message translates to:
  /// **'Store not found.'**
  String get shoppingStoreNotFound;

  /// No description provided for @shoppingStoreRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get shoppingStoreRequired;

  /// No description provided for @shoppingStoreSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get shoppingStoreSave;

  /// No description provided for @shoppingStoresDescription.
  ///
  /// In en, this message translates to:
  /// **'Organize stores, aisles, and category mapping.'**
  String get shoppingStoresDescription;

  /// No description provided for @shoppingStoresLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not load stores. Check your connection and try again.'**
  String get shoppingStoresLoadFailure;

  /// No description provided for @shoppingStoresOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Stores (optional)'**
  String get shoppingStoresOptionalLabel;

  /// No description provided for @shoppingStoresTitle.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get shoppingStoresTitle;

  /// No description provided for @shoppingStoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get shoppingStoreTitle;

  /// No description provided for @shoppingStoreUpdated.
  ///
  /// In en, this message translates to:
  /// **'Store updated'**
  String get shoppingStoreUpdated;

  /// No description provided for @shoppingStoreUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update store. Try again.'**
  String get shoppingStoreUpdateFailed;

  /// Push newly added items back to source template
  ///
  /// In en, this message translates to:
  /// **'Sync new items to template'**
  String get shoppingSyncToTemplate;

  /// No description provided for @shoppingTemplateRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a template.'**
  String get shoppingTemplateRequired;

  /// No description provided for @shoppingTemplatesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No templates} =1{1 template} other{{count} templates}}'**
  String shoppingTemplatesCount(int count);

  /// No description provided for @shoppingTemplatesCreatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Created a new list from “{name}”.'**
  String shoppingTemplatesCreatedSnackbar(String name);

  /// No description provided for @shoppingTemplatesCreateFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not create a list from this template. Try again.'**
  String get shoppingTemplatesCreateFailure;

  /// No description provided for @shoppingTemplatesCreatingAction.
  ///
  /// In en, this message translates to:
  /// **'Creating list…'**
  String get shoppingTemplatesCreatingAction;

  /// No description provided for @shoppingTemplatesDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'“{name}” will be permanently removed. Lists already created from it will not change.'**
  String shoppingTemplatesDeleteConfirmBody(String name);

  /// No description provided for @shoppingTemplatesDescription.
  ///
  /// In en, this message translates to:
  /// **'Create reusable starter lists, then turn one into a fresh shopping list whenever you need it.'**
  String get shoppingTemplatesDescription;

  /// No description provided for @shoppingTemplatesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Open any shopping list and choose “Save as template” to create reusable starter lists.'**
  String get shoppingTemplatesEmptyBody;

  /// No description provided for @shoppingTemplatesLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not load templates. Try again.'**
  String get shoppingTemplatesLoadFailure;

  /// No description provided for @shoppingTemplatesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading templates…'**
  String get shoppingTemplatesLoading;

  /// No description provided for @shoppingTemplatesMoreActionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'More template actions'**
  String get shoppingTemplatesMoreActionsTooltip;

  /// No description provided for @shoppingTemplatesRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Templates may be out of date. Pull down to try again.'**
  String get shoppingTemplatesRefreshFailed;

  /// No description provided for @shoppingTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'List Templates'**
  String get shoppingTemplatesTitle;

  /// No description provided for @shoppingTemplatesUseAction.
  ///
  /// In en, this message translates to:
  /// **'Use template'**
  String get shoppingTemplatesUseAction;

  /// No description provided for @shoppingTripAisleItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String shoppingTripAisleItems(int count);

  /// No description provided for @shoppingTripBudgetProgress.
  ///
  /// In en, this message translates to:
  /// **'{spent} of {budget}'**
  String shoppingTripBudgetProgress(String spent, String budget);

  /// No description provided for @shoppingTripChangeStore.
  ///
  /// In en, this message translates to:
  /// **'Change store'**
  String get shoppingTripChangeStore;

  /// No description provided for @shoppingTripChooseStoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select a store to organize this trip by aisle.'**
  String get shoppingTripChooseStoreSubtitle;

  /// No description provided for @shoppingTripChooseStoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a store'**
  String get shoppingTripChooseStoreTitle;

  /// No description provided for @shoppingTripDefaultListName.
  ///
  /// In en, this message translates to:
  /// **'Shopping list'**
  String get shoppingTripDefaultListName;

  /// No description provided for @shoppingTripDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get shoppingTripDone;

  /// No description provided for @shoppingTripEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add items to this list before starting a shopping trip.'**
  String get shoppingTripEmptySubtitle;

  /// No description provided for @shoppingTripEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing on your list'**
  String get shoppingTripEmptyTitle;

  /// No description provided for @shoppingTripItemQuantity.
  ///
  /// In en, this message translates to:
  /// **'{quantity} {unit}'**
  String shoppingTripItemQuantity(String quantity, String unit);

  /// No description provided for @shoppingTripItemSemantic.
  ///
  /// In en, this message translates to:
  /// **'{name}, {quantity}'**
  String shoppingTripItemSemantic(String name, String quantity);

  /// No description provided for @shoppingTripItemUpdating.
  ///
  /// In en, this message translates to:
  /// **'Updating item…'**
  String get shoppingTripItemUpdating;

  /// No description provided for @shoppingTripLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not load the shopping trip. Check your connection and try again.'**
  String get shoppingTripLoadFailure;

  /// No description provided for @shoppingTripNoStores.
  ///
  /// In en, this message translates to:
  /// **'No stores saved. Add a store before starting a trip.'**
  String get shoppingTripNoStores;

  /// No description provided for @shoppingTripRefreshFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh the shopping trip. Check your connection and try again.'**
  String get shoppingTripRefreshFailure;

  /// No description provided for @shoppingTripScanAddFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not add the scanned item. Try again.'**
  String get shoppingTripScanAddFailure;

  /// No description provided for @shoppingTripScanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan barcode'**
  String get shoppingTripScanBarcode;

  /// No description provided for @shoppingTripScanInProgress.
  ///
  /// In en, this message translates to:
  /// **'Adding item…'**
  String get shoppingTripScanInProgress;

  /// No description provided for @shoppingTripStoreLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not load the selected store.'**
  String get shoppingTripStoreLoadFailure;

  /// No description provided for @shoppingTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping Trip'**
  String get shoppingTripTitle;

  /// No description provided for @shoppingTripToggleFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not update the item. Try again.'**
  String get shoppingTripToggleFailure;

  /// No description provided for @shoppingTripTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount}'**
  String shoppingTripTotalAmount(String amount);

  /// No description provided for @shoppingUncheckedCheckAll.
  ///
  /// In en, this message translates to:
  /// **'Check all'**
  String get shoppingUncheckedCheckAll;

  /// No description provided for @shoppingUncheckedCheckAllSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mark every remaining item as checked.'**
  String get shoppingUncheckedCheckAllSubtitle;

  /// No description provided for @shoppingUncheckedIgnore.
  ///
  /// In en, this message translates to:
  /// **'Leave unchecked'**
  String get shoppingUncheckedIgnore;

  /// No description provided for @shoppingUncheckedIgnoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Complete the list without changing these items.'**
  String get shoppingUncheckedIgnoreSubtitle;

  /// No description provided for @shoppingUncheckedItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is still unchecked} other{{count} items are still unchecked}}'**
  String shoppingUncheckedItemsCount(int count);

  /// No description provided for @shoppingUncheckedItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what should happen before the list is completed.'**
  String get shoppingUncheckedItemsSubtitle;

  /// No description provided for @shoppingUncheckedMoveToNew.
  ///
  /// In en, this message translates to:
  /// **'Move to a new list'**
  String get shoppingUncheckedMoveToNew;

  /// No description provided for @shoppingUncheckedMoveToNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a continuation list with the unchecked items.'**
  String get shoppingUncheckedMoveToNewSubtitle;

  /// No description provided for @shoppingUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get shoppingUnitLabel;

  /// No description provided for @shoppingUnitRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a unit.'**
  String get shoppingUnitRequired;

  /// Body for unlinked-items sheet
  ///
  /// In en, this message translates to:
  /// **'These items weren\'t linked to your pantry. Resolve them now.'**
  String get shoppingUnlinkedItemsBody;

  /// Save resolutions for unlinked items
  ///
  /// In en, this message translates to:
  /// **'Save selections'**
  String get shoppingUnlinkedItemsSave;

  /// Skip all unlinked items
  ///
  /// In en, this message translates to:
  /// **'Skip all'**
  String get shoppingUnlinkedItemsSkipAll;

  /// Title for unlinked-items sheet
  ///
  /// In en, this message translates to:
  /// **'Unlinked items'**
  String get shoppingUnlinkedItemsTitle;

  /// Upload a photo for a shopping item
  ///
  /// In en, this message translates to:
  /// **'Upload photo'**
  String get shoppingUploadPhoto;

  /// No description provided for @shortcutsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get shortcutsClose;

  /// No description provided for @shortcutsEscape.
  ///
  /// In en, this message translates to:
  /// **'Close overlay or dialog'**
  String get shortcutsEscape;

  /// No description provided for @shortcutsHelp.
  ///
  /// In en, this message translates to:
  /// **'Show keyboard shortcuts'**
  String get shortcutsHelp;

  /// No description provided for @shortcutsNew.
  ///
  /// In en, this message translates to:
  /// **'Create new item, location, or tag'**
  String get shortcutsNew;

  /// No description provided for @shortcutsSave.
  ///
  /// In en, this message translates to:
  /// **'Save current form'**
  String get shortcutsSave;

  /// No description provided for @shortcutsSearch.
  ///
  /// In en, this message translates to:
  /// **'Open search'**
  String get shortcutsSearch;

  /// No description provided for @shortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Keyboard Shortcuts'**
  String get shortcutsTitle;

  /// No description provided for @showAllFieldsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Show all fields'**
  String get showAllFieldsTooltip;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show Password'**
  String get showPassword;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in...'**
  String get signingIn;

  /// No description provided for @signInInstead.
  ///
  /// In en, this message translates to:
  /// **'Sign In Instead'**
  String get signInInstead;

  /// No description provided for @signInToHoomi.
  ///
  /// In en, this message translates to:
  /// **'Sign In to Hoomi'**
  String get signInToHoomi;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @signOutOfHoomi.
  ///
  /// In en, this message translates to:
  /// **'Sign Out of Hoomi'**
  String get signOutOfHoomi;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @soldDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Sold Date'**
  String get soldDateLabel;

  /// No description provided for @soldDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Sold Details'**
  String get soldDetailsSection;

  /// No description provided for @soldNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Sold Notes'**
  String get soldNotesLabel;

  /// No description provided for @soldPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Sold Price'**
  String get soldPriceLabel;

  /// No description provided for @soldToLabel.
  ///
  /// In en, this message translates to:
  /// **'Sold To'**
  String get soldToLabel;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @subItemsSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Sub-items'**
  String get subItemsSectionLabel;

  /// No description provided for @subscriptionActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get subscriptionActive;

  /// No description provided for @subscriptionBillingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No billing history.'**
  String get subscriptionBillingEmpty;

  /// No description provided for @subscriptionBillingSection.
  ///
  /// In en, this message translates to:
  /// **'Billing History'**
  String get subscriptionBillingSection;

  /// No description provided for @subscriptionBillingViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get subscriptionBillingViewAll;

  /// No description provided for @subscriptionCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel? You will retain access until the end of the billing period.'**
  String get subscriptionCancelBody;

  /// No description provided for @subscriptionCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get subscriptionCancelConfirm;

  /// No description provided for @subscriptionCancelError.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel subscription. Try again.'**
  String get subscriptionCancelError;

  /// No description provided for @subscriptionCancelledLabel.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get subscriptionCancelledLabel;

  /// No description provided for @subscriptionCancelSuccess.
  ///
  /// In en, this message translates to:
  /// **'Subscription cancelled.'**
  String get subscriptionCancelSuccess;

  /// No description provided for @subscriptionCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get subscriptionCancelTitle;

  /// No description provided for @subscriptionCurrentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current Plan'**
  String get subscriptionCurrentPlan;

  /// No description provided for @subscriptionExpiresLabel.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get subscriptionExpiresLabel;

  /// No description provided for @subscriptionInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get subscriptionInactive;

  /// No description provided for @subscriptionLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load subscription details.'**
  String get subscriptionLoadError;

  /// Next: {date}
  ///
  /// In en, this message translates to:
  /// **'Next: {date}'**
  String subscriptionNextBilling(String date);

  /// No description provided for @subscriptionPlanFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get subscriptionPlanFree;

  /// No description provided for @subscriptionPlanPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get subscriptionPlanPremium;

  /// No description provided for @subscriptionPlanSelfHost.
  ///
  /// In en, this message translates to:
  /// **'Self-Host'**
  String get subscriptionPlanSelfHost;

  /// No description provided for @subscriptionRenewsLabel.
  ///
  /// In en, this message translates to:
  /// **'Renews'**
  String get subscriptionRenewsLabel;

  /// No description provided for @subscriptionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get subscriptionRetry;

  /// Add subscription
  ///
  /// In en, this message translates to:
  /// **'Add subscription'**
  String get subscriptionsAdd;

  /// All subscriptions
  ///
  /// In en, this message translates to:
  /// **'All subscriptions'**
  String get subscriptionsAll;

  /// Subtitle shown in the subscription tracker dashboard header.
  ///
  /// In en, this message translates to:
  /// **'Track recurring payments, renewals, and monthly spending.'**
  String get subscriptionsDashboardSubtitle;

  /// Track your recurring payments in one place.
  ///
  /// In en, this message translates to:
  /// **'Track your recurring payments in one place.'**
  String get subscriptionsEmptySubtitle;

  /// No subscriptions yet
  ///
  /// In en, this message translates to:
  /// **'No subscriptions yet'**
  String get subscriptionsEmptyTitle;

  /// Could not load subscriptions. Pull to refresh.
  ///
  /// In en, this message translates to:
  /// **'Could not load subscriptions. Pull to refresh.'**
  String get subscriptionsErrorRefresh;

  /// Expenses
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get subscriptionsExpenses;

  /// Loading subscriptions...
  ///
  /// In en, this message translates to:
  /// **'Loading subscriptions...'**
  String get subscriptionsLoading;

  /// No description provided for @subscriptionsModule.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptionsModule;

  /// Heading above monthly subscription totals grouped by currency.
  ///
  /// In en, this message translates to:
  /// **'Monthly totals by currency'**
  String get subscriptionsMonthlyTotalsByCurrency;

  /// Explanation shown when there are no upcoming renewals.
  ///
  /// In en, this message translates to:
  /// **'Your upcoming subscription renewals will appear here.'**
  String get subscriptionsNoUpcomingSubtitle;

  /// Title for the empty upcoming-renewals section.
  ///
  /// In en, this message translates to:
  /// **'No renewals coming up'**
  String get subscriptionsNoUpcomingTitle;

  /// Screen-reader label for the subscription statistics overview.
  ///
  /// In en, this message translates to:
  /// **'Subscription overview'**
  String get subscriptionsOverviewSemantics;

  /// Title for a non-blocking partial data loading error.
  ///
  /// In en, this message translates to:
  /// **'Some data could not be loaded'**
  String get subscriptionsPartialErrorTitle;

  /// Heading above the subscription dashboard action shortcuts.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get subscriptionsQuickActions;

  /// Label and tooltip for refreshing subscription tracker data.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get subscriptionsRefresh;

  /// Spend by Category
  ///
  /// In en, this message translates to:
  /// **'Spend by Category'**
  String get subscriptionsSpendByCategory;

  /// Screen-reader label for the category spending chart.
  ///
  /// In en, this message translates to:
  /// **'Spending by category chart'**
  String get subscriptionsSpendChartSemantics;

  /// active
  ///
  /// In en, this message translates to:
  /// **'active'**
  String get subscriptionStatusActive;

  /// cancelled
  ///
  /// In en, this message translates to:
  /// **'cancelled'**
  String get subscriptionStatusCancelled;

  /// paused
  ///
  /// In en, this message translates to:
  /// **'paused'**
  String get subscriptionStatusPaused;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptionsTitle;

  /// Upcoming Renewals
  ///
  /// In en, this message translates to:
  /// **'Upcoming Renewals'**
  String get subscriptionsUpcomingRenewals;

  /// Screen-reader label for the upcoming renewals section.
  ///
  /// In en, this message translates to:
  /// **'Upcoming subscription renewals'**
  String get subscriptionsUpcomingSemantics;

  /// Action that opens the complete subscription list.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get subscriptionsViewAll;

  /// Settings screen subscription tile label
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscriptionTile;

  /// No description provided for @subscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscriptionTitle;

  /// No description provided for @subscriptionUpgradeCta.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Plan'**
  String get subscriptionUpgradeCta;

  /// No description provided for @subscriptionUsageItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get subscriptionUsageItems;

  /// No description provided for @subscriptionUsageMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get subscriptionUsageMembers;

  /// No description provided for @subscriptionUsageSection.
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get subscriptionUsageSection;

  /// No description provided for @subscriptionUsageStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get subscriptionUsageStorage;

  /// No description provided for @subscriptionUsageUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get subscriptionUsageUnlimited;

  /// No description provided for @subscriptionUsageValue.
  ///
  /// In en, this message translates to:
  /// **'{used} / {max}'**
  String subscriptionUsageValue(Object used, Object max);

  /// No description provided for @subTrackerActionsHeader.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get subTrackerActionsHeader;

  /// No description provided for @subTrackerActiveCount.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get subTrackerActiveCount;

  /// No description provided for @subTrackerActivityEmpty.
  ///
  /// In en, this message translates to:
  /// **'No activity yet.'**
  String get subTrackerActivityEmpty;

  /// No description provided for @subTrackerActivityHeader.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get subTrackerActivityHeader;

  /// No description provided for @subTrackerAddDocument.
  ///
  /// In en, this message translates to:
  /// **'Add Document'**
  String get subTrackerAddDocument;

  /// No description provided for @subTrackerAdditionalInfo.
  ///
  /// In en, this message translates to:
  /// **'Additional Information'**
  String get subTrackerAdditionalInfo;

  /// No description provided for @subTrackerAddSubscription.
  ///
  /// In en, this message translates to:
  /// **'Add subscription'**
  String get subTrackerAddSubscription;

  /// No description provided for @subTrackerAllSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'All Subscriptions'**
  String get subTrackerAllSubscriptions;

  /// No description provided for @subTrackerAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get subTrackerAmount;

  /// No description provided for @subTrackerAnnualProjection.
  ///
  /// In en, this message translates to:
  /// **'Annual projection:'**
  String get subTrackerAnnualProjection;

  /// No description provided for @subTrackerAutoRenew.
  ///
  /// In en, this message translates to:
  /// **'Auto Renew'**
  String get subTrackerAutoRenew;

  /// No description provided for @subTrackerBillingCycle.
  ///
  /// In en, this message translates to:
  /// **'Billing Cycle'**
  String get subTrackerBillingCycle;

  /// No description provided for @subTrackerBillingDetails.
  ///
  /// In en, this message translates to:
  /// **'Billing Details'**
  String get subTrackerBillingDetails;

  /// No description provided for @subTrackerBudgetAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Budget'**
  String get subTrackerBudgetAdd;

  /// No description provided for @subTrackerBudgetClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear all budgets?'**
  String get subTrackerBudgetClearConfirm;

  /// No description provided for @subTrackerBudgetExceeded.
  ///
  /// In en, this message translates to:
  /// **'Budget exceeded'**
  String get subTrackerBudgetExceeded;

  /// No description provided for @subTrackerBudgetLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get subTrackerBudgetLimit;

  /// No description provided for @subTrackerBudgetMonthlyLimit.
  ///
  /// In en, this message translates to:
  /// **'Monthly limit'**
  String get subTrackerBudgetMonthlyLimit;

  /// No description provided for @subTrackerBudgetsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No budgets yet'**
  String get subTrackerBudgetsEmpty;

  /// No description provided for @subTrackerBudgetSet.
  ///
  /// In en, this message translates to:
  /// **'Set Budget'**
  String get subTrackerBudgetSet;

  /// No description provided for @subTrackerBudgetSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get subTrackerBudgetSpent;

  /// No description provided for @subTrackerBudgetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get subTrackerBudgetsTitle;

  /// No description provided for @subTrackerBulkReminderApply.
  ///
  /// In en, this message translates to:
  /// **'Stamp reminder'**
  String get subTrackerBulkReminderApply;

  /// No description provided for @subTrackerBulkReminderNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get subTrackerBulkReminderNote;

  /// No description provided for @subTrackerBulkReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Bulk Reminder'**
  String get subTrackerBulkReminderTitle;

  /// No description provided for @subTrackerByCurrency.
  ///
  /// In en, this message translates to:
  /// **'By Currency'**
  String get subTrackerByCurrency;

  /// No description provided for @subTrackerCalendarEmpty.
  ///
  /// In en, this message translates to:
  /// **'No renewals this month'**
  String get subTrackerCalendarEmpty;

  /// No description provided for @subTrackerCalendarItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 item} other {{count} items}}'**
  String subTrackerCalendarItems(int count);

  /// No description provided for @subTrackerCalendarNext.
  ///
  /// In en, this message translates to:
  /// **'Next Month'**
  String get subTrackerCalendarNext;

  /// No description provided for @subTrackerCalendarPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous Month'**
  String get subTrackerCalendarPrev;

  /// No description provided for @subTrackerCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Renewal Calendar'**
  String get subTrackerCalendarTitle;

  /// No description provided for @subTrackerCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get subTrackerCancel;

  /// No description provided for @subTrackerCancelBy.
  ///
  /// In en, this message translates to:
  /// **'Cancel By'**
  String get subTrackerCancelBy;

  /// No description provided for @subTrackerCancelConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This marks the subscription as cancelled. You can reactivate it later.'**
  String get subTrackerCancelConfirmBody;

  /// No description provided for @subTrackerCancelConfirmCta.
  ///
  /// In en, this message translates to:
  /// **'Cancel subscription'**
  String get subTrackerCancelConfirmCta;

  /// No description provided for @subTrackerCancelConfirmTitleParam.
  ///
  /// In en, this message translates to:
  /// **'Cancel \"{name}\"?'**
  String subTrackerCancelConfirmTitleParam(String name);

  /// No description provided for @subTrackerCancelledCount.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get subTrackerCancelledCount;

  /// No description provided for @subTrackerCancelledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Subscription cancelled'**
  String get subTrackerCancelledSuccess;

  /// No description provided for @subTrackerCancelReminder.
  ///
  /// In en, this message translates to:
  /// **'Cancel by {date}'**
  String subTrackerCancelReminder(String date);

  /// No description provided for @subTrackerCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get subTrackerCategory;

  /// No description provided for @subTrackerCategoryFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get subTrackerCategoryFitness;

  /// No description provided for @subTrackerCategoryInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get subTrackerCategoryInsurance;

  /// No description provided for @subTrackerCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get subTrackerCategoryOther;

  /// No description provided for @subTrackerCategorySoftware.
  ///
  /// In en, this message translates to:
  /// **'Software'**
  String get subTrackerCategorySoftware;

  /// No description provided for @subTrackerCategoryStreaming.
  ///
  /// In en, this message translates to:
  /// **'Streaming'**
  String get subTrackerCategoryStreaming;

  /// No description provided for @subTrackerCategoryUtilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get subTrackerCategoryUtilities;

  /// No description provided for @subTrackerClearCustomDaysNote.
  ///
  /// In en, this message translates to:
  /// **'Switching off custom cycle — change billing cycle too'**
  String get subTrackerClearCustomDaysNote;

  /// No description provided for @subTrackerClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get subTrackerClearFilters;

  /// No description provided for @subTrackerColumnAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get subTrackerColumnAmount;

  /// No description provided for @subTrackerColumnCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get subTrackerColumnCategory;

  /// No description provided for @subTrackerColumnName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get subTrackerColumnName;

  /// No description provided for @subTrackerColumnNextBilling.
  ///
  /// In en, this message translates to:
  /// **'Next Billing'**
  String get subTrackerColumnNextBilling;

  /// No description provided for @subTrackerColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get subTrackerColumns;

  /// No description provided for @subTrackerColumnStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get subTrackerColumnStatus;

  /// No description provided for @subTrackerConfirmCancel.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this subscription?'**
  String get subTrackerConfirmCancel;

  /// No description provided for @subTrackerConfirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this subscription?'**
  String get subTrackerConfirmDelete;

  /// No description provided for @subTrackerContract2yr.
  ///
  /// In en, this message translates to:
  /// **'2 Years'**
  String get subTrackerContract2yr;

  /// No description provided for @subTrackerContract3yr.
  ///
  /// In en, this message translates to:
  /// **'3 Years'**
  String get subTrackerContract3yr;

  /// No description provided for @subTrackerContractDuration.
  ///
  /// In en, this message translates to:
  /// **'Contract Duration'**
  String get subTrackerContractDuration;

  /// No description provided for @subTrackerContractDurationOptional.
  ///
  /// In en, this message translates to:
  /// **'Contract duration (optional)'**
  String get subTrackerContractDurationOptional;

  /// No description provided for @subTrackerContractsEndingHeader.
  ///
  /// In en, this message translates to:
  /// **'Contracts Ending'**
  String get subTrackerContractsEndingHeader;

  /// No description provided for @subTrackerCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Subscription'**
  String get subTrackerCreateTitle;

  /// No description provided for @subTrackerCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get subTrackerCurrency;

  /// No description provided for @subTrackerCurrencyAED.
  ///
  /// In en, this message translates to:
  /// **'AED — UAE Dirham'**
  String get subTrackerCurrencyAED;

  /// No description provided for @subTrackerCurrencyCNY.
  ///
  /// In en, this message translates to:
  /// **'CNY — Chinese Yuan'**
  String get subTrackerCurrencyCNY;

  /// No description provided for @subTrackerCurrencyEGP.
  ///
  /// In en, this message translates to:
  /// **'EGP — Egyptian Pound'**
  String get subTrackerCurrencyEGP;

  /// No description provided for @subTrackerCurrencyEUR.
  ///
  /// In en, this message translates to:
  /// **'EUR — Euro'**
  String get subTrackerCurrencyEUR;

  /// No description provided for @subTrackerCurrencyGBP.
  ///
  /// In en, this message translates to:
  /// **'GBP — British Pound'**
  String get subTrackerCurrencyGBP;

  /// No description provided for @subTrackerCurrencyINR.
  ///
  /// In en, this message translates to:
  /// **'INR — Indian Rupee'**
  String get subTrackerCurrencyINR;

  /// No description provided for @subTrackerCurrencyJPY.
  ///
  /// In en, this message translates to:
  /// **'JPY — Japanese Yen'**
  String get subTrackerCurrencyJPY;

  /// No description provided for @subTrackerCurrencySAR.
  ///
  /// In en, this message translates to:
  /// **'SAR — Saudi Riyal'**
  String get subTrackerCurrencySAR;

  /// No description provided for @subTrackerCurrencyTRY.
  ///
  /// In en, this message translates to:
  /// **'TRY — Turkish Lira'**
  String get subTrackerCurrencyTRY;

  /// No description provided for @subTrackerCurrencyUSD.
  ///
  /// In en, this message translates to:
  /// **'USD — US Dollar'**
  String get subTrackerCurrencyUSD;

  /// No description provided for @subTrackerCycleCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get subTrackerCycleCustom;

  /// No description provided for @subTrackerCycleMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get subTrackerCycleMonthly;

  /// No description provided for @subTrackerCycleQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get subTrackerCycleQuarterly;

  /// No description provided for @subTrackerCycleWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get subTrackerCycleWeekly;

  /// No description provided for @subTrackerCycleYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get subTrackerCycleYearly;

  /// No description provided for @subTrackerDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subTrackerDashboardTitle;

  /// No description provided for @subTrackerDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Subscription'**
  String get subTrackerDelete;

  /// No description provided for @subTrackerDeleteConfirmTitleParam.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This cannot be undone.'**
  String subTrackerDeleteConfirmTitleParam(String name);

  /// No description provided for @subTrackerDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Subscription deleted'**
  String get subTrackerDeletedSuccess;

  /// No description provided for @subTrackerDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get subTrackerDeleteTooltip;

  /// No description provided for @subTrackerDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription Details'**
  String get subTrackerDetailTitle;

  /// No description provided for @subTrackerDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get subTrackerDismiss;

  /// No description provided for @subTrackerDocumentNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get subTrackerDocumentNotes;

  /// No description provided for @subTrackerDocumentsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 document} other {{count} documents}}'**
  String subTrackerDocumentsCount(int count);

  /// No description provided for @subTrackerDocumentsHeader.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get subTrackerDocumentsHeader;

  /// No description provided for @subTrackerDocumentTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get subTrackerDocumentTitle;

  /// No description provided for @subTrackerDocumentUrl.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get subTrackerDocumentUrl;

  /// No description provided for @subTrackerDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get subTrackerDue;

  /// No description provided for @subTrackerDue30d.
  ///
  /// In en, this message translates to:
  /// **'Next 30 days'**
  String get subTrackerDue30d;

  /// No description provided for @subTrackerDue7d.
  ///
  /// In en, this message translates to:
  /// **'Next 7 days'**
  String get subTrackerDue7d;

  /// No description provided for @subTrackerDueNone.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get subTrackerDueNone;

  /// No description provided for @subTrackerEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Subscription'**
  String get subTrackerEditTitle;

  /// No description provided for @subTrackerEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get subTrackerEditTooltip;

  /// No description provided for @subTrackerEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Track your recurring payments in one place.'**
  String get subTrackerEmptyBody;

  /// No description provided for @subTrackerEmptyBodyFiltered.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters.'**
  String get subTrackerEmptyBodyFiltered;

  /// No description provided for @subTrackerEmptyBodyList.
  ///
  /// In en, this message translates to:
  /// **'Add your first subscription to get started.'**
  String get subTrackerEmptyBodyList;

  /// No description provided for @subTrackerEmptyExpensesBody.
  ///
  /// In en, this message translates to:
  /// **'Add active subscriptions to see your spending history.'**
  String get subTrackerEmptyExpensesBody;

  /// No description provided for @subTrackerEmptyExpensesTitle.
  ///
  /// In en, this message translates to:
  /// **'No expense data yet'**
  String get subTrackerEmptyExpensesTitle;

  /// No description provided for @subTrackerErrorDashboard.
  ///
  /// In en, this message translates to:
  /// **'Could not load subscriptions. Pull to refresh.'**
  String get subTrackerErrorDashboard;

  /// No description provided for @subTrackerErrorDetail.
  ///
  /// In en, this message translates to:
  /// **'Could not load subscription. Try again.'**
  String get subTrackerErrorDetail;

  /// No description provided for @subTrackerErrorExpenses.
  ///
  /// In en, this message translates to:
  /// **'Could not load expenses. Try again.'**
  String get subTrackerErrorExpenses;

  /// No description provided for @subTrackerErrorInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number'**
  String get subTrackerErrorInvalidNumber;

  /// No description provided for @subTrackerErrorList.
  ///
  /// In en, this message translates to:
  /// **'Could not load subscriptions. Try again.'**
  String get subTrackerErrorList;

  /// No description provided for @subTrackerErrorRequired.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get subTrackerErrorRequired;

  /// No description provided for @subTrackerExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get subTrackerExpenses;

  /// No description provided for @subTrackerExpensesTooltip.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get subTrackerExpensesTooltip;

  /// No description provided for @subTrackerExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get subTrackerExportCsv;

  /// No description provided for @subTrackerExportFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get subTrackerExportFormat;

  /// No description provided for @subTrackerExportJson.
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get subTrackerExportJson;

  /// No description provided for @subTrackerExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get subTrackerExportPdf;

  /// No description provided for @subTrackerExportScope.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get subTrackerExportScope;

  /// No description provided for @subTrackerExportScopeAll.
  ///
  /// In en, this message translates to:
  /// **'All (unbounded)'**
  String get subTrackerExportScopeAll;

  /// No description provided for @subTrackerExportScopeCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current view'**
  String get subTrackerExportScopeCurrent;

  /// No description provided for @subTrackerExportScopeSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get subTrackerExportScopeSelected;

  /// No description provided for @subTrackerExportShare.
  ///
  /// In en, this message translates to:
  /// **'Share file'**
  String get subTrackerExportShare;

  /// No description provided for @subTrackerExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get subTrackerExportTitle;

  /// No description provided for @subTrackerExportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get subTrackerExportTooltip;

  /// No description provided for @subTrackerFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get subTrackerFilterActive;

  /// No description provided for @subTrackerFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get subTrackerFilterAll;

  /// No description provided for @subTrackerFilterByCategory.
  ///
  /// In en, this message translates to:
  /// **'Filter by Category'**
  String get subTrackerFilterByCategory;

  /// No description provided for @subTrackerFilterByStatus.
  ///
  /// In en, this message translates to:
  /// **'Filter by Status'**
  String get subTrackerFilterByStatus;

  /// No description provided for @subTrackerFilterCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get subTrackerFilterCancelled;

  /// No description provided for @subTrackerFilterPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get subTrackerFilterPaused;

  /// No description provided for @subTrackerFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter subscriptions'**
  String get subTrackerFilterTooltip;

  /// No description provided for @subTrackerGeneralInfo.
  ///
  /// In en, this message translates to:
  /// **'General Information'**
  String get subTrackerGeneralInfo;

  /// No description provided for @subTrackerImportCommit.
  ///
  /// In en, this message translates to:
  /// **'Commit import'**
  String get subTrackerImportCommit;

  /// No description provided for @subTrackerImportFieldRow.
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get subTrackerImportFieldRow;

  /// No description provided for @subTrackerImportFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File exceeds 5 MB'**
  String get subTrackerImportFileTooLarge;

  /// No description provided for @subTrackerImportHeaderRow.
  ///
  /// In en, this message translates to:
  /// **'CSV column'**
  String get subTrackerImportHeaderRow;

  /// No description provided for @subTrackerImportPickFile.
  ///
  /// In en, this message translates to:
  /// **'Pick CSV file'**
  String get subTrackerImportPickFile;

  /// No description provided for @subTrackerImportPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview mapping'**
  String get subTrackerImportPreview;

  /// No description provided for @subTrackerImportRowError.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: {message}'**
  String subTrackerImportRowError(int row, String message);

  /// No description provided for @subTrackerImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get subTrackerImportTitle;

  /// No description provided for @subTrackerInsightsHeader.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get subTrackerInsightsHeader;

  /// No description provided for @subTrackerInsightsLabel.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get subTrackerInsightsLabel;

  /// No description provided for @subTrackerLastMonthsChart.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get subTrackerLastMonthsChart;

  /// No description provided for @subTrackerLastMonthTotal.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get subTrackerLastMonthTotal;

  /// No description provided for @subTrackerListTooltip.
  ///
  /// In en, this message translates to:
  /// **'All subscriptions'**
  String get subTrackerListTooltip;

  /// No description provided for @subTrackerLoadingDetail.
  ///
  /// In en, this message translates to:
  /// **'Loading subscription...'**
  String get subTrackerLoadingDetail;

  /// No description provided for @subTrackerLoadingExpenses.
  ///
  /// In en, this message translates to:
  /// **'Loading expenses...'**
  String get subTrackerLoadingExpenses;

  /// No description provided for @subTrackerLoadingSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Loading subscriptions...'**
  String get subTrackerLoadingSubscriptions;

  /// No description provided for @subTrackerModule.
  ///
  /// In en, this message translates to:
  /// **'Subscription Tracker'**
  String get subTrackerModule;

  /// No description provided for @subTrackerMonthlyExpensesHeader.
  ///
  /// In en, this message translates to:
  /// **'Monthly Expenses'**
  String get subTrackerMonthlyExpensesHeader;

  /// No description provided for @subTrackerMonthlyHistory.
  ///
  /// In en, this message translates to:
  /// **'Monthly History'**
  String get subTrackerMonthlyHistory;

  /// No description provided for @subTrackerMonthlyTotal.
  ///
  /// In en, this message translates to:
  /// **'Monthly Total'**
  String get subTrackerMonthlyTotal;

  /// No description provided for @subTrackerName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get subTrackerName;

  /// No description provided for @subTrackerNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Netflix'**
  String get subTrackerNameHint;

  /// No description provided for @subTrackerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Subscription name'**
  String get subTrackerNameLabel;

  /// No description provided for @subTrackerNextBilling.
  ///
  /// In en, this message translates to:
  /// **'Next Billing Date'**
  String get subTrackerNextBilling;

  /// No description provided for @subTrackerNextPaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Next:'**
  String get subTrackerNextPaymentLabel;

  /// No description provided for @subTrackerNoMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search or filters.'**
  String get subTrackerNoMatchesBody;

  /// No description provided for @subTrackerNoMatchesTitle.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions found'**
  String get subTrackerNoMatchesTitle;

  /// No description provided for @subTrackerNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching subscriptions'**
  String get subTrackerNoResults;

  /// No description provided for @subTrackerNoSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions found.'**
  String get subTrackerNoSubscriptions;

  /// No description provided for @subTrackerNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get subTrackerNotes;

  /// No description provided for @subTrackerNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get subTrackerNotesOptional;

  /// No description provided for @subTrackerNoUpcoming.
  ///
  /// In en, this message translates to:
  /// **'No upcoming renewals'**
  String get subTrackerNoUpcoming;

  /// No description provided for @subTrackerOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get subTrackerOpenTooltip;

  /// No description provided for @subTrackerPause.
  ///
  /// In en, this message translates to:
  /// **'Pause Subscription'**
  String get subTrackerPause;

  /// No description provided for @subTrackerPauseCta.
  ///
  /// In en, this message translates to:
  /// **'Pause subscription'**
  String get subTrackerPauseCta;

  /// No description provided for @subTrackerPauseError.
  ///
  /// In en, this message translates to:
  /// **'Could not pause subscription. Try again.'**
  String get subTrackerPauseError;

  /// No description provided for @subTrackerPauseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pausing stops billing reminders.'**
  String get subTrackerPauseSubtitle;

  /// No description provided for @subTrackerPauseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Subscription paused'**
  String get subTrackerPauseSuccess;

  /// No description provided for @subTrackerPauseUntil.
  ///
  /// In en, this message translates to:
  /// **'Pause Until'**
  String get subTrackerPauseUntil;

  /// No description provided for @subTrackerPauseUntilToggle.
  ///
  /// In en, this message translates to:
  /// **'Pause until a date'**
  String get subTrackerPauseUntilToggle;

  /// No description provided for @subTrackerPaymentHealthHeader.
  ///
  /// In en, this message translates to:
  /// **'Payment Health'**
  String get subTrackerPaymentHealthHeader;

  /// No description provided for @subTrackerPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get subTrackerPaymentMethod;

  /// No description provided for @subTrackerPeriod1y.
  ///
  /// In en, this message translates to:
  /// **'1 Year'**
  String get subTrackerPeriod1y;

  /// No description provided for @subTrackerPeriod2y.
  ///
  /// In en, this message translates to:
  /// **'2 Years'**
  String get subTrackerPeriod2y;

  /// No description provided for @subTrackerPeriod6m.
  ///
  /// In en, this message translates to:
  /// **'6 Months'**
  String get subTrackerPeriod6m;

  /// No description provided for @subTrackerPerMonth.
  ///
  /// In en, this message translates to:
  /// **'/mo'**
  String get subTrackerPerMonth;

  /// No description provided for @subTrackerPerMonthFull.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get subTrackerPerMonthFull;

  /// No description provided for @subTrackerPriceHistoryCurrency.
  ///
  /// In en, this message translates to:
  /// **'{cycle} • {currency}'**
  String subTrackerPriceHistoryCurrency(String cycle, String currency);

  /// No description provided for @subTrackerPriceHistoryHeader.
  ///
  /// In en, this message translates to:
  /// **'Price History'**
  String get subTrackerPriceHistoryHeader;

  /// No description provided for @subTrackerProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get subTrackerProvider;

  /// No description provided for @subTrackerProviderHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Netflix Inc.'**
  String get subTrackerProviderHint;

  /// No description provided for @subTrackerProviderOptional.
  ///
  /// In en, this message translates to:
  /// **'Provider (optional)'**
  String get subTrackerProviderOptional;

  /// No description provided for @subTrackerReactivate.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get subTrackerReactivate;

  /// No description provided for @subTrackerReactivateButton.
  ///
  /// In en, this message translates to:
  /// **'Reactivate Subscription'**
  String get subTrackerReactivateButton;

  /// No description provided for @subTrackerReactivatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Subscription reactivated'**
  String get subTrackerReactivatedSuccess;

  /// No description provided for @subTrackerRenewalAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} / month'**
  String subTrackerRenewalAmount(String amount);

  /// No description provided for @subTrackerRenewalInDays.
  ///
  /// In en, this message translates to:
  /// **'Renewal in {days} days'**
  String subTrackerRenewalInDays(int days);

  /// No description provided for @subTrackerResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get subTrackerResume;

  /// No description provided for @subTrackerResumeButton.
  ///
  /// In en, this message translates to:
  /// **'Resume Subscription'**
  String get subTrackerResumeButton;

  /// No description provided for @subTrackerResumeDate.
  ///
  /// In en, this message translates to:
  /// **'Resume on'**
  String get subTrackerResumeDate;

  /// No description provided for @subTrackerResumedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Subscription resumed'**
  String get subTrackerResumedSuccess;

  /// No description provided for @subTrackerSavedCreate.
  ///
  /// In en, this message translates to:
  /// **'Subscription added'**
  String get subTrackerSavedCreate;

  /// No description provided for @subTrackerSavedEdit.
  ///
  /// In en, this message translates to:
  /// **'Subscription updated'**
  String get subTrackerSavedEdit;

  /// No description provided for @subTrackerSavedViewsApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get subTrackerSavedViewsApply;

  /// No description provided for @subTrackerSavedViewsSaveAs.
  ///
  /// In en, this message translates to:
  /// **'Save current as…'**
  String get subTrackerSavedViewsSaveAs;

  /// No description provided for @subTrackerSavedViewsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Views'**
  String get subTrackerSavedViewsTitle;

  /// No description provided for @subTrackerSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save subscription. Try again.'**
  String get subTrackerSaveError;

  /// No description provided for @subTrackerSaveSubscription.
  ///
  /// In en, this message translates to:
  /// **'Save Subscription'**
  String get subTrackerSaveSubscription;

  /// No description provided for @subTrackerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search subscriptions...'**
  String get subTrackerSearchHint;

  /// No description provided for @subTrackerSortAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get subTrackerSortAmount;

  /// No description provided for @subTrackerSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get subTrackerSortBy;

  /// No description provided for @subTrackerSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get subTrackerSortName;

  /// No description provided for @subTrackerSortNextBilling.
  ///
  /// In en, this message translates to:
  /// **'Next billing'**
  String get subTrackerSortNextBilling;

  /// No description provided for @subTrackerSpendByCategory.
  ///
  /// In en, this message translates to:
  /// **'Spend by Category'**
  String get subTrackerSpendByCategory;

  /// No description provided for @subTrackerStartedAt.
  ///
  /// In en, this message translates to:
  /// **'Started Date'**
  String get subTrackerStartedAt;

  /// No description provided for @subTrackerStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get subTrackerStatusActive;

  /// No description provided for @subTrackerStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get subTrackerStatusCancelled;

  /// No description provided for @subTrackerStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get subTrackerStatusPaused;

  /// No description provided for @subTrackerSubscriptionsHeader.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subTrackerSubscriptionsHeader;

  /// No description provided for @subTrackerTagAdd.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get subTrackerTagAdd;

  /// No description provided for @subTrackerTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get subTrackerTags;

  /// No description provided for @subTrackerUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Renewals'**
  String get subTrackerUpcoming;

  /// No description provided for @subTrackerUrl.
  ///
  /// In en, this message translates to:
  /// **'Website URL'**
  String get subTrackerUrl;

  /// No description provided for @subTrackerUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'URL must start with http:// or https://'**
  String get subTrackerUrlInvalid;

  /// No description provided for @subTrackerViewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get subTrackerViewAll;

  /// No description provided for @subTrackerViewMode.
  ///
  /// In en, this message translates to:
  /// **'View Mode'**
  String get subTrackerViewMode;

  /// No description provided for @subTrackerVisibilityHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get subTrackerVisibilityHidden;

  /// No description provided for @subTrackerVisibilityHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get subTrackerVisibilityHome;

  /// No description provided for @subTrackerVisibilityShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get subTrackerVisibilityShared;

  /// No description provided for @subTrackerWidgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subTrackerWidgetTitle;

  /// No description provided for @subTrackerYearlyTotal.
  ///
  /// In en, this message translates to:
  /// **'Yearly Total'**
  String get subTrackerYearlyTotal;

  /// No description provided for @suppliesAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add Supplies Item'**
  String get suppliesAddItem;

  /// No description provided for @suppliesCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplies Categories'**
  String get suppliesCategoriesTitle;

  /// No description provided for @suppliesItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplies Items'**
  String get suppliesItemsTitle;

  /// No description provided for @suppliesModule.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get suppliesModule;

  /// No description provided for @suppliesModuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage non-food consumables and household supplies'**
  String get suppliesModuleDescription;

  /// No description provided for @suppliesRestockAction.
  ///
  /// In en, this message translates to:
  /// **'Restock'**
  String get suppliesRestockAction;

  /// No description provided for @tabActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get tabActivity;

  /// No description provided for @tabConditionHistory.
  ///
  /// In en, this message translates to:
  /// **'Condition History'**
  String get tabConditionHistory;

  /// No description provided for @tabDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get tabDetails;

  /// No description provided for @tabLending.
  ///
  /// In en, this message translates to:
  /// **'Lending'**
  String get tabLending;

  /// No description provided for @tabMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get tabMaintenance;

  /// Tooltip / menu label to delete a tag from the tags list
  ///
  /// In en, this message translates to:
  /// **'Delete tag'**
  String get tagsMenuDelete;

  /// Tooltip / menu label to edit a tag from the tags list
  ///
  /// In en, this message translates to:
  /// **'Edit tag'**
  String get tagsMenuEdit;

  /// Label for the new-tag FAB on the tags list
  ///
  /// In en, this message translates to:
  /// **'New tag'**
  String get tagsNewTag;

  /// No description provided for @templatesBadgeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get templatesBadgeAuto;

  /// No description provided for @templatesBadgePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get templatesBadgePaused;

  /// Account name shown on a template card
  ///
  /// In en, this message translates to:
  /// **'{name}'**
  String templatesCardAccount(String name);

  /// Category name shown on a template card
  ///
  /// In en, this message translates to:
  /// **'{name}'**
  String templatesCardCategory(String name);

  /// Comment text shown on a template card
  ///
  /// In en, this message translates to:
  /// **'{comment}'**
  String templatesCardComment(String comment);

  /// Related/destination account for a transfer card
  ///
  /// In en, this message translates to:
  /// **'→ {name}'**
  String templatesCardRelated(String name);

  /// No description provided for @templatesCardScheduleDaily.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get templatesCardScheduleDaily;

  /// No description provided for @templatesCardScheduleEveryN.
  ///
  /// In en, this message translates to:
  /// **'Every {n} days'**
  String templatesCardScheduleEveryN(int n);

  /// No description provided for @templatesCardScheduleMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get templatesCardScheduleMonthly;

  /// No description provided for @templatesCardScheduleNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {date}'**
  String templatesCardScheduleNext(String date);

  /// No description provided for @templatesCardScheduleWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get templatesCardScheduleWeekly;

  /// No description provided for @templatesCardScheduleYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get templatesCardScheduleYearly;

  /// No description provided for @templatesCardTagsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tags'**
  String get templatesCardTagsEmpty;

  /// No description provided for @templatesClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get templatesClearFilters;

  /// No description provided for @templatesCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create template'**
  String get templatesCreateAction;

  /// No description provided for @templatesCreatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Template created'**
  String get templatesCreatedSnackbar;

  /// No description provided for @templatesCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not create template. Try again.'**
  String get templatesCreateError;

  /// No description provided for @templatesCreateItemAction.
  ///
  /// In en, this message translates to:
  /// **'Create item'**
  String get templatesCreateItemAction;

  /// No description provided for @templatesCreateItemError.
  ///
  /// In en, this message translates to:
  /// **'Could not create item from template. Try again.'**
  String get templatesCreateItemError;

  /// No description provided for @templatesCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create template'**
  String get templatesCreateTitle;

  /// No description provided for @templatesDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete template'**
  String get templatesDeleteAction;

  /// No description provided for @templatesDeleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete template'**
  String get templatesDeleteConfirmAction;

  /// No description provided for @templatesDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be permanently removed.'**
  String templatesDeleteConfirmBody(String name);

  /// No description provided for @templatesDeleteConfirmCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep template'**
  String get templatesDeleteConfirmCancel;

  /// No description provided for @templatesDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete template?'**
  String get templatesDeleteConfirmTitle;

  /// No description provided for @templatesDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Template deleted'**
  String get templatesDeletedSnackbar;

  /// No description provided for @templatesDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete template. Try again.'**
  String get templatesDeleteError;

  /// No description provided for @templatesDuplicateAction.
  ///
  /// In en, this message translates to:
  /// **'Duplicate template'**
  String get templatesDuplicateAction;

  /// No description provided for @templatesDuplicatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Template duplicated'**
  String get templatesDuplicatedSnackbar;

  /// No description provided for @templatesDuplicateError.
  ///
  /// In en, this message translates to:
  /// **'Could not duplicate template. Try again.'**
  String get templatesDuplicateError;

  /// No description provided for @templatesEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit template'**
  String get templatesEditAction;

  /// No description provided for @templatesEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit template'**
  String get templatesEditTitle;

  /// No description provided for @templatesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Templates appear here. Create one to reuse item configurations.'**
  String get templatesEmptyBody;

  /// No description provided for @templatesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No templates'**
  String get templatesEmptyTitle;

  /// No description provided for @templatesExportAction.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get templatesExportAction;

  /// No description provided for @templatesExportSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Exported {count} templates'**
  String templatesExportSnackbar(int count);

  /// No description provided for @templatesFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get templatesFieldDescription;

  /// No description provided for @templatesFieldName.
  ///
  /// In en, this message translates to:
  /// **'Template name'**
  String get templatesFieldName;

  /// No description provided for @templatesFieldNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Template name is required.'**
  String get templatesFieldNameRequired;

  /// No description provided for @templatesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get templatesFilterAll;

  /// No description provided for @templatesFilterExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get templatesFilterExpense;

  /// No description provided for @templatesFilterIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get templatesFilterIncome;

  /// No description provided for @templatesFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get templatesFilterLabel;

  /// No description provided for @templatesFilterModifyBalance.
  ///
  /// In en, this message translates to:
  /// **'Adjust balance'**
  String get templatesFilterModifyBalance;

  /// No description provided for @templatesFilterTransferIn.
  ///
  /// In en, this message translates to:
  /// **'Transfer in'**
  String get templatesFilterTransferIn;

  /// No description provided for @templatesFilterTransferOut.
  ///
  /// In en, this message translates to:
  /// **'Transfer out'**
  String get templatesFilterTransferOut;

  /// No description provided for @templatesImportAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get templatesImportAction;

  /// No description provided for @templatesImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed. Check the JSON format.'**
  String get templatesImportFailed;

  /// No description provided for @templatesImportInvalidJson.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON file.'**
  String get templatesImportInvalidJson;

  /// No description provided for @templatesImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Imported {imported} templates, {failed} failed.'**
  String templatesImportSuccess(int imported, int failed);

  /// No description provided for @templatesItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String templatesItemCount(int count);

  /// No description provided for @templatesItemCreatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Item created from template'**
  String get templatesItemCreatedSnackbar;

  /// No description provided for @templatesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load templates. Pull down to retry.'**
  String get templatesLoadError;

  /// No description provided for @templatesLocationPickerBody.
  ///
  /// In en, this message translates to:
  /// **'Location is optional. Skip to create the item without a location.'**
  String get templatesLocationPickerBody;

  /// No description provided for @templatesLocationPickerSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip, no location'**
  String get templatesLocationPickerSkip;

  /// No description provided for @templatesLocationPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a location'**
  String get templatesLocationPickerTitle;

  /// No description provided for @templatesModule.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get templatesModule;

  /// No description provided for @templatesNoMatchBody.
  ///
  /// In en, this message translates to:
  /// **'Adjust your search or filters to see more templates.'**
  String get templatesNoMatchBody;

  /// No description provided for @templatesNoMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'No templates match'**
  String get templatesNoMatchTitle;

  /// No description provided for @templatesSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save template'**
  String get templatesSaveAction;

  /// No description provided for @templatesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search templates'**
  String get templatesSearchHint;

  /// No description provided for @templatesSortAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get templatesSortAmount;

  /// No description provided for @templatesSortAsc.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get templatesSortAsc;

  /// No description provided for @templatesSortDesc.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get templatesSortDesc;

  /// No description provided for @templatesSortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get templatesSortLabel;

  /// No description provided for @templatesSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get templatesSortName;

  /// No description provided for @templatesSortNextRun.
  ///
  /// In en, this message translates to:
  /// **'Next run'**
  String get templatesSortNextRun;

  /// No description provided for @templatesSortTransactionType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get templatesSortTransactionType;

  /// No description provided for @templatesStatAutoExecute.
  ///
  /// In en, this message translates to:
  /// **'Auto-execute'**
  String get templatesStatAutoExecute;

  /// No description provided for @templatesStatNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get templatesStatNormal;

  /// No description provided for @templatesStatPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get templatesStatPaused;

  /// No description provided for @templatesStatScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get templatesStatScheduled;

  /// No description provided for @templatesStatTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get templatesStatTotal;

  /// No description provided for @templatesTabNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get templatesTabNormal;

  /// No description provided for @templatesTabScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get templatesTabScheduled;

  /// No description provided for @templatesUpdatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Template updated'**
  String get templatesUpdatedSnackbar;

  /// No description provided for @templatesUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Could not update template. Try again.'**
  String get templatesUpdateError;

  /// No description provided for @templatesFieldComment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get templatesFieldComment;

  /// No description provided for @templatesFieldTransactionType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get templatesFieldTransactionType;

  /// No description provided for @templatesFieldAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get templatesFieldAmount;

  /// No description provided for @templatesFieldAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Amount is required'**
  String get templatesFieldAmountRequired;

  /// No description provided for @templatesFieldAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get templatesFieldAccount;

  /// No description provided for @templatesFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get templatesFieldCategory;

  /// No description provided for @templatesFieldRelatedAccount.
  ///
  /// In en, this message translates to:
  /// **'Destination account'**
  String get templatesFieldRelatedAccount;

  /// No description provided for @templatesFieldAutoExecute.
  ///
  /// In en, this message translates to:
  /// **'Auto-execute'**
  String get templatesFieldAutoExecute;

  /// No description provided for @templatesFieldIsActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get templatesFieldIsActive;

  /// No description provided for @templatesFieldIsScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get templatesFieldIsScheduled;

  /// No description provided for @templatesFieldScheduleType.
  ///
  /// In en, this message translates to:
  /// **'Schedule type'**
  String get templatesFieldScheduleType;

  /// No description provided for @templatesFieldInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get templatesFieldInterval;

  /// No description provided for @templatesFieldEveryNHelper.
  ///
  /// In en, this message translates to:
  /// **'Repeat every N days'**
  String get templatesFieldEveryNHelper;

  /// No description provided for @templatesFieldDaysOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Days of week'**
  String get templatesFieldDaysOfWeek;

  /// No description provided for @templatesFieldDayOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Day of month'**
  String get templatesFieldDayOfMonth;

  /// No description provided for @templatesFieldMonthAnchor.
  ///
  /// In en, this message translates to:
  /// **'Month anchor'**
  String get templatesFieldMonthAnchor;

  /// No description provided for @templatesFieldDayAnchor.
  ///
  /// In en, this message translates to:
  /// **'Day anchor'**
  String get templatesFieldDayAnchor;

  /// No description provided for @templatesFieldTimezone.
  ///
  /// In en, this message translates to:
  /// **'Timezone'**
  String get templatesFieldTimezone;

  /// No description provided for @templatesFieldStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start date (epoch ms)'**
  String get templatesFieldStartDate;

  /// No description provided for @templatesFieldEndDate.
  ///
  /// In en, this message translates to:
  /// **'End date (epoch ms)'**
  String get templatesFieldEndDate;

  /// No description provided for @templatesFieldOccurrenceCount.
  ///
  /// In en, this message translates to:
  /// **'Occurrence count'**
  String get templatesFieldOccurrenceCount;

  /// No description provided for @templatesFieldNextTime.
  ///
  /// In en, this message translates to:
  /// **'Next run (epoch ms)'**
  String get templatesFieldNextTime;

  /// No description provided for @templatesFieldNextTimeRequired.
  ///
  /// In en, this message translates to:
  /// **'Next run date is required'**
  String get templatesFieldNextTimeRequired;

  /// No description provided for @templatesFieldTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get templatesFieldTagsTitle;

  /// No description provided for @templatesFieldTypeIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get templatesFieldTypeIncome;

  /// No description provided for @templatesFieldTypeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get templatesFieldTypeExpense;

  /// No description provided for @templatesFieldTypeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get templatesFieldTypeTransfer;

  /// No description provided for @templatesFieldTypeModifyBalance.
  ///
  /// In en, this message translates to:
  /// **'Adjust balance'**
  String get templatesFieldTypeModifyBalance;

  /// No description provided for @templatesFieldTypeDaily.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get templatesFieldTypeDaily;

  /// No description provided for @templatesFieldTypeWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get templatesFieldTypeWeekly;

  /// No description provided for @templatesFieldTypeMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get templatesFieldTypeMonthly;

  /// No description provided for @templatesFieldTypeYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get templatesFieldTypeYearly;

  /// No description provided for @templatesFieldTypeEveryN.
  ///
  /// In en, this message translates to:
  /// **'Every {n} days'**
  String templatesFieldTypeEveryN(int n);

  /// No description provided for @templatesErrorAmountMissing.
  ///
  /// In en, this message translates to:
  /// **'Amount is required'**
  String get templatesErrorAmountMissing;

  /// No description provided for @templatesErrorAmountNumeric.
  ///
  /// In en, this message translates to:
  /// **'Amount must be a number'**
  String get templatesErrorAmountNumeric;

  /// No description provided for @templatesErrorAmountNegative.
  ///
  /// In en, this message translates to:
  /// **'Amount cannot be negative'**
  String get templatesErrorAmountNegative;

  /// No description provided for @templatesErrorTransferDest.
  ///
  /// In en, this message translates to:
  /// **'Destination account is required'**
  String get templatesErrorTransferDest;

  /// No description provided for @templatesErrorTransferSame.
  ///
  /// In en, this message translates to:
  /// **'Source and destination must be different'**
  String get templatesErrorTransferSame;

  /// No description provided for @templatesErrorInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval must be a positive number'**
  String get templatesErrorInterval;

  /// No description provided for @templatesFormPreview.
  ///
  /// In en, this message translates to:
  /// **'Schedule preview'**
  String get templatesFormPreview;

  /// No description provided for @templatesWeekdayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get templatesWeekdayMon;

  /// No description provided for @templatesWeekdayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get templatesWeekdayTue;

  /// No description provided for @templatesWeekdayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get templatesWeekdayWed;

  /// No description provided for @templatesWeekdayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get templatesWeekdayThu;

  /// No description provided for @templatesWeekdayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get templatesWeekdayFri;

  /// No description provided for @templatesWeekdaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get templatesWeekdaySat;

  /// No description provided for @templatesWeekdaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get templatesWeekdaySun;

  /// No description provided for @templatesTagsUngrouped.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get templatesTagsUngrouped;

  /// No description provided for @templatesTagsSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{n} selected'**
  String templatesTagsSelectedCount(int n);

  /// No description provided for @termsOfServiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfServiceLabel;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @threeDPrintingModule.
  ///
  /// In en, this message translates to:
  /// **'3D Printing'**
  String get threeDPrintingModule;

  /// No description provided for @toastModuleDisabled.
  ///
  /// In en, this message translates to:
  /// **'Module disabled in Settings → Modules'**
  String get toastModuleDisabled;

  /// No description provided for @toolsBackupExport.
  ///
  /// In en, this message translates to:
  /// **'Export Backup'**
  String get toolsBackupExport;

  /// No description provided for @toolsBackupExportError.
  ///
  /// In en, this message translates to:
  /// **'Backup export failed. Try again.'**
  String get toolsBackupExportError;

  /// No description provided for @toolsBackupExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup export failed.'**
  String get toolsBackupExportFailed;

  /// No description provided for @toolsBackupExporting.
  ///
  /// In en, this message translates to:
  /// **'Exporting backup…'**
  String get toolsBackupExporting;

  /// No description provided for @toolsBackupExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup exported.'**
  String get toolsBackupExportSuccess;

  /// No description provided for @toolsBackupImport.
  ///
  /// In en, this message translates to:
  /// **'Import Backup'**
  String get toolsBackupImport;

  /// No description provided for @toolsBackupImportCta.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get toolsBackupImportCta;

  /// No description provided for @toolsBackupImportError.
  ///
  /// In en, this message translates to:
  /// **'Backup import failed. Try again.'**
  String get toolsBackupImportError;

  /// No description provided for @toolsBackupImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing backup…'**
  String get toolsBackupImporting;

  /// No description provided for @toolsBackupImportStrategy.
  ///
  /// In en, this message translates to:
  /// **'Import strategy'**
  String get toolsBackupImportStrategy;

  /// No description provided for @toolsBackupImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup imported.'**
  String get toolsBackupImportSuccess;

  /// No description provided for @toolsBackupSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get toolsBackupSelectAll;

  /// No description provided for @toolsBackupSelectModules.
  ///
  /// In en, this message translates to:
  /// **'Select modules to export'**
  String get toolsBackupSelectModules;

  /// No description provided for @toolsBackupStrategyMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge (add new, keep existing)'**
  String get toolsBackupStrategyMerge;

  /// No description provided for @toolsBackupStrategyReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace (overwrite existing)'**
  String get toolsBackupStrategyReplace;

  /// No description provided for @toolsBackupStrategySkip.
  ///
  /// In en, this message translates to:
  /// **'Skip duplicates'**
  String get toolsBackupStrategySkip;

  /// No description provided for @toolsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get toolsContinue;

  /// Snackbar shown after a CSV file is imported successfully from Tools.
  ///
  /// In en, this message translates to:
  /// **'CSV file imported.'**
  String get toolsCsvImportSuccess;

  /// No description provided for @toolsDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get toolsDeselectAll;

  /// No description provided for @toolsExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get toolsExport;

  /// No description provided for @toolsImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed.'**
  String get toolsImportFailed;

  /// No description provided for @toolsImportStrategy.
  ///
  /// In en, this message translates to:
  /// **'Import Strategy'**
  String get toolsImportStrategy;

  /// No description provided for @toolsImportStrategyMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge — add new, keep existing'**
  String get toolsImportStrategyMerge;

  /// No description provided for @toolsImportStrategyReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace — overwrite all data'**
  String get toolsImportStrategyReplace;

  /// No description provided for @toolsImportStrategySkip.
  ///
  /// In en, this message translates to:
  /// **'Skip duplicates — only add new'**
  String get toolsImportStrategySkip;

  /// No description provided for @toolsOperationDone.
  ///
  /// In en, this message translates to:
  /// **'Done.'**
  String get toolsOperationDone;

  /// No description provided for @toolsOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed.'**
  String get toolsOperationFailed;

  /// No description provided for @toolsSectionBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get toolsSectionBackup;

  /// No description provided for @toolsSectionCsv.
  ///
  /// In en, this message translates to:
  /// **'CSV Import / Export'**
  String get toolsSectionCsv;

  /// No description provided for @toolsSectionDangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get toolsSectionDangerZone;

  /// No description provided for @toolsSectionUtilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get toolsSectionUtilities;

  /// No description provided for @toolsSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get toolsSelectAll;

  /// No description provided for @toolsSelectModules.
  ///
  /// In en, this message translates to:
  /// **'Select Modules'**
  String get toolsSelectModules;

  /// Settings screen tools tile label
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get toolsTile;

  /// No description provided for @toolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get toolsTitle;

  /// No description provided for @toolsUtilityCreateThumbnails.
  ///
  /// In en, this message translates to:
  /// **'Create Thumbnails'**
  String get toolsUtilityCreateThumbnails;

  /// No description provided for @toolsUtilityEnsureAssetIds.
  ///
  /// In en, this message translates to:
  /// **'Ensure Asset IDs'**
  String get toolsUtilityEnsureAssetIds;

  /// No description provided for @toolsUtilityError.
  ///
  /// In en, this message translates to:
  /// **'Utility failed. Try again.'**
  String get toolsUtilityError;

  /// No description provided for @toolsUtilityRunning.
  ///
  /// In en, this message translates to:
  /// **'Running…'**
  String get toolsUtilityRunning;

  /// No description provided for @toolsUtilitySetPrimaryPhotos.
  ///
  /// In en, this message translates to:
  /// **'Set Primary Photos'**
  String get toolsUtilitySetPrimaryPhotos;

  /// No description provided for @toolsUtilitySuccess.
  ///
  /// In en, this message translates to:
  /// **'Utility completed.'**
  String get toolsUtilitySuccess;

  /// No description provided for @toolsUtilityZeroDatetimes.
  ///
  /// In en, this message translates to:
  /// **'Zero Datetimes'**
  String get toolsUtilityZeroDatetimes;

  /// No description provided for @toolsWipeBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all items, locations, and related data. This cannot be undone.'**
  String get toolsWipeBody;

  /// No description provided for @toolsWipeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Wipe Everything'**
  String get toolsWipeConfirm;

  /// No description provided for @toolsWipeConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm'**
  String get toolsWipeConfirmLabel;

  /// No description provided for @toolsWipeError.
  ///
  /// In en, this message translates to:
  /// **'Wipe failed. Try again.'**
  String get toolsWipeError;

  /// No description provided for @toolsWipeFailed.
  ///
  /// In en, this message translates to:
  /// **'Wipe failed.'**
  String get toolsWipeFailed;

  /// No description provided for @toolsWipeInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory wiped.'**
  String get toolsWipeInventory;

  /// No description provided for @toolsWipeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Inventory wiped.'**
  String get toolsWipeSuccess;

  /// No description provided for @toolsWipeTitle.
  ///
  /// In en, this message translates to:
  /// **'Wipe Inventory'**
  String get toolsWipeTitle;

  /// No description provided for @torchToggleSemanticOff.
  ///
  /// In en, this message translates to:
  /// **'Turn flashlight off'**
  String get torchToggleSemanticOff;

  /// No description provided for @torchToggleSemanticOn.
  ///
  /// In en, this message translates to:
  /// **'Turn flashlight on'**
  String get torchToggleSemanticOn;

  /// No description provided for @totalItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No items} =1 {1 item} other {{count} items}}'**
  String totalItems(int count);

  /// No description provided for @totalValue.
  ///
  /// In en, this message translates to:
  /// **'Total value: {value}'**
  String totalValue(String value);

  /// No description provided for @trashDeleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete Forever'**
  String get trashDeleteForever;

  /// No description provided for @trashDeleteForeverConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Forever'**
  String get trashDeleteForeverConfirm;

  /// No description provided for @trashDeleteForeverConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This item will be permanently deleted and cannot be recovered.'**
  String get trashDeleteForeverConfirmBody;

  /// No description provided for @trashDeleteForeverConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Forever?'**
  String get trashDeleteForeverConfirmTitle;

  /// No description provided for @trashDeleteForeverError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete item. Try again.'**
  String get trashDeleteForeverError;

  /// No description provided for @trashDeleteForeverSuccess.
  ///
  /// In en, this message translates to:
  /// **'Item permanently deleted.'**
  String get trashDeleteForeverSuccess;

  /// No description provided for @trashEmpty.
  ///
  /// In en, this message translates to:
  /// **'Trash is empty.'**
  String get trashEmpty;

  /// No description provided for @trashEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Deleted items appear here and can be restored.'**
  String get trashEmptyHint;

  /// No description provided for @trashLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load trash.'**
  String get trashLoadError;

  /// No description provided for @trashRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get trashRestore;

  /// No description provided for @trashRestoreAll.
  ///
  /// In en, this message translates to:
  /// **'Restore All'**
  String get trashRestoreAll;

  /// No description provided for @trashRestoreAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Restore All'**
  String get trashRestoreAllConfirm;

  /// No description provided for @trashRestoreAllConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'All items in trash will be restored to inventory.'**
  String get trashRestoreAllConfirmBody;

  /// No description provided for @trashRestoreAllConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore All Items?'**
  String get trashRestoreAllConfirmTitle;

  /// No description provided for @trashRestoreError.
  ///
  /// In en, this message translates to:
  /// **'Could not restore item. Try again.'**
  String get trashRestoreError;

  /// No description provided for @trashRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Item restored.'**
  String get trashRestoreSuccess;

  /// No description provided for @trashRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get trashRetry;

  /// Settings screen trash tile label
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get trashTile;

  /// No description provided for @trashTitle.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get trashTitle;

  /// No description provided for @trashViewBin.
  ///
  /// In en, this message translates to:
  /// **'View Trash'**
  String get trashViewBin;

  /// No description provided for @tryLoadingAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Loading Again'**
  String get tryLoadingAgain;

  /// No description provided for @twoFactorBackendError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not verify that code. Check it and try again.'**
  String get twoFactorBackendError;

  /// No description provided for @twoFactorCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Authentication Code'**
  String get twoFactorCodeLabel;

  /// No description provided for @twoFactorCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your verification code'**
  String get twoFactorCodeRequired;

  /// No description provided for @twoFactorLoading.
  ///
  /// In en, this message translates to:
  /// **'Verifying code...'**
  String get twoFactorLoading;

  /// No description provided for @twoFactorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from your authenticator app.'**
  String get twoFactorSubtitle;

  /// No description provided for @twoFactorTitle.
  ///
  /// In en, this message translates to:
  /// **'Two-Factor Verification'**
  String get twoFactorTitle;

  /// Banner above the items list when at least one conflict is unreviewed. Tapping opens the review sheet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unreviewed conflict} other{{count} unreviewed conflicts}}'**
  String unreviewedConflictsBanner(int count);

  /// No description provided for @updatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get updatedAt;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePassword;

  /// Label shown on a stat card when a higher subscription tier is required
  ///
  /// In en, this message translates to:
  /// **'Upgrade to unlock'**
  String get upgradeToUnlock;

  /// No description provided for @useAuthenticatorCode.
  ///
  /// In en, this message translates to:
  /// **'Use Authenticator Code'**
  String get useAuthenticatorCode;

  /// No description provided for @useRecoveryCode.
  ///
  /// In en, this message translates to:
  /// **'Use Recovery Code'**
  String get useRecoveryCode;

  /// Label for the Utilities module in the app drawer / module list
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get utilities;

  /// Floating action button / CTA on the contracts list
  ///
  /// In en, this message translates to:
  /// **'Add Contract'**
  String get utilitiesAddContractCta;

  /// AppBar title for the add-contract screen
  ///
  /// In en, this message translates to:
  /// **'Add Contract'**
  String get utilitiesAddContractTitle;

  /// Tooltip for the add-device icon
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get utilitiesAddDeviceTooltip;

  /// AppBar title for the add-meter screen
  ///
  /// In en, this message translates to:
  /// **'Add Meter'**
  String get utilitiesAddMeterTitle;

  /// Action shown after creating a meter to record its first reading
  ///
  /// In en, this message translates to:
  /// **'Add first reading'**
  String get utilitiesAddFirstReading;

  /// Action shown after creating a meter to attach its first contract
  ///
  /// In en, this message translates to:
  /// **'Add first contract'**
  String get utilitiesAddFirstContract;

  /// Action that closes the post-meter-creation onboarding step
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get utilitiesOnboardingSkip;

  /// Accessible label for the utilities list layout
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get utilitiesViewList;

  /// Accessible label for the utilities grid layout
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get utilitiesViewGrid;

  /// Accessible label for the utilities table layout
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get utilitiesViewTable;

  /// Subtitle in the utilities dashboard viewing area
  ///
  /// In en, this message translates to:
  /// **'Monitor usage, costs, and connected meters.'**
  String get utilitiesDashboardSubtitle;

  /// Description for the basic contract form section
  ///
  /// In en, this message translates to:
  /// **'Identify the provider and contract.'**
  String get utilitiesContractSectionBasicDescription;

  /// Description for the billing-model contract form section
  ///
  /// In en, this message translates to:
  /// **'Choose how charges are calculated.'**
  String get utilitiesContractSectionBillingDescription;

  /// Description for the dates contract form section
  ///
  /// In en, this message translates to:
  /// **'Set the billing cycle and contract term.'**
  String get utilitiesContractSectionDatesDescription;

  /// Description for the rates contract form section
  ///
  /// In en, this message translates to:
  /// **'Enter prices, allowances, and standing charges.'**
  String get utilitiesContractSectionRatesDescription;

  /// Description for the notes contract form section
  ///
  /// In en, this message translates to:
  /// **'Add optional notes for this contract.'**
  String get utilitiesContractSectionOtherDescription;

  /// Title in the payment deletion confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'Remove this payment?'**
  String get utilitiesPaymentDeleteTitle;

  /// Body in the payment deletion confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'This manual payment will be permanently removed.'**
  String get utilitiesPaymentDeleteBody;

  /// Title in the prepayment adjustment deletion confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'Remove this adjustment?'**
  String get utilitiesPrepaymentDeleteTitle;

  /// Body in the prepayment adjustment deletion confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'This prepayment adjustment will be permanently removed.'**
  String get utilitiesPrepaymentDeleteBody;

  /// Example three-letter currency code in the custom currency field
  ///
  /// In en, this message translates to:
  /// **'EUR'**
  String get utilitiesContractCurrencyCodeHint;

  /// Spoken label and value for a utilities statistics metric
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String utilitiesMetricSemantics(String label, String value);

  /// Heading in the post-meter-creation onboarding step
  ///
  /// In en, this message translates to:
  /// **'Meter created'**
  String get utilitiesMeterCreatedTitle;

  /// Instructions in the post-meter-creation onboarding step
  ///
  /// In en, this message translates to:
  /// **'Add a first reading or contract to continue setup.'**
  String get utilitiesMeterCreatedBody;

  /// Tooltip for the add-meter icon button
  ///
  /// In en, this message translates to:
  /// **'Add meter'**
  String get utilitiesAddMeterTooltip;

  /// Sheet title for the add-reading form
  ///
  /// In en, this message translates to:
  /// **'Add reading'**
  String get utilitiesAddReadingTitle;

  /// Tooltip for the add-reading icon
  ///
  /// In en, this message translates to:
  /// **'Add reading'**
  String get utilitiesAddReadingTooltip;

  /// Billing model option: allowance
  ///
  /// In en, this message translates to:
  /// **'Allowance'**
  String get utilitiesBillingModelAllowance;

  /// Description of the allowance billing model
  ///
  /// In en, this message translates to:
  /// **'Fixed allowance with overage above the included units.'**
  String get utilitiesBillingModelAllowanceDesc;

  /// Billing model option: flat rate
  ///
  /// In en, this message translates to:
  /// **'Flat rate'**
  String get utilitiesBillingModelFlatRate;

  /// Description of the flat-rate billing model
  ///
  /// In en, this message translates to:
  /// **'Single flat price for the whole period.'**
  String get utilitiesBillingModelFlatRateDesc;

  /// Billing model option: per unit
  ///
  /// In en, this message translates to:
  /// **'Per unit'**
  String get utilitiesBillingModelPerUnit;

  /// Description of the per-unit billing model
  ///
  /// In en, this message translates to:
  /// **'Charge per unit consumed.'**
  String get utilitiesBillingModelPerUnitDesc;

  /// Meter card balance line, e.g. 'Balance +12.34'
  ///
  /// In en, this message translates to:
  /// **'Balance {value}'**
  String utilitiesCardBalance(String value);

  /// Balance status badge: prepaid balance is comfortably positive
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get utilitiesCardBalanceOk;

  /// Balance status badge: prepaid balance has gone negative
  ///
  /// In en, this message translates to:
  /// **'Shortfall'**
  String get utilitiesCardBalanceShortfall;

  /// Balance status badge: stats not yet loaded
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get utilitiesCardBalanceUnknown;

  /// Balance status badge: prepaid balance is near zero
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get utilitiesCardBalanceWarning;

  /// Meter card consumption line, e.g. '120 kWh'
  ///
  /// In en, this message translates to:
  /// **'{value} {unit}'**
  String utilitiesCardConsumed(String value, String unit);

  /// Meter card cost-to-date line, e.g. 'Cost 12.34'
  ///
  /// In en, this message translates to:
  /// **'Cost {value}'**
  String utilitiesCardCostToDate(String value);

  /// Placeholder text shown on the meter card while stats are loading
  ///
  /// In en, this message translates to:
  /// **'Loading stats…'**
  String get utilitiesCardLoadingStats;

  /// Action that clears active type filters and search on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get utilitiesClearFilters;

  /// Tooltip for the clear-search button on the Utilities dashboard
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get utilitiesClearSearchTooltip;

  /// No description provided for @utilitiesColorPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a Color'**
  String get utilitiesColorPickerTitle;

  /// Numeric delta vs prior period rendered with explicit sign (caller formats).
  ///
  /// In en, this message translates to:
  /// **'{percent}'**
  String utilitiesComparisonDelta(Object percent);

  /// Badge shown on the currently-active contract in the list
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get utilitiesContractActive;

  /// Semantic label for the active contract card
  ///
  /// In en, this message translates to:
  /// **'{provider}, {billingModel}, {cycle}, active'**
  String utilitiesContractActiveBadgeSemantics(
    String provider,
    String billingModel,
    String cycle,
  );

  /// Label for the allowance amount field
  ///
  /// In en, this message translates to:
  /// **'Allowance'**
  String get utilitiesContractAllowanceAmount;

  /// Validator error for allowance amount
  ///
  /// In en, this message translates to:
  /// **'Enter an allowance amount'**
  String get utilitiesContractAllowanceAmountRequired;

  /// Hint for the allowance field
  ///
  /// In en, this message translates to:
  /// **'Units included in the contract (e.g. kWh, m³)'**
  String get utilitiesContractAllowanceHint;

  /// Label for the allowance unit dropdown
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get utilitiesContractAllowanceUnit;

  /// Helper text under the allowance warning slider
  ///
  /// In en, this message translates to:
  /// **'Warn when {percent}% of the allowance is used.'**
  String utilitiesContractAllowanceWarnDesc(int percent);

  /// Label for the allowance warn percent slider/field
  ///
  /// In en, this message translates to:
  /// **'Allowance warning %'**
  String get utilitiesContractAllowanceWarnPercent;

  /// Switch label for the auto-renew option
  ///
  /// In en, this message translates to:
  /// **'Auto-renew'**
  String get utilitiesContractAutoRenew;

  /// No description provided for @utilitiesContractAutoRenewHelp.
  ///
  /// In en, this message translates to:
  /// **'Whether this contract renews automatically when it expires. Example: Check if it automatically extends for another year.'**
  String get utilitiesContractAutoRenewHelp;

  /// Label for the base price field
  ///
  /// In en, this message translates to:
  /// **'Base price'**
  String get utilitiesContractBasePrice;

  /// Helper text under the base price field
  ///
  /// In en, this message translates to:
  /// **'Recurring base price for this contract.'**
  String get utilitiesContractBasePriceDesc;

  /// No description provided for @utilitiesContractBasePriceHelp.
  ///
  /// In en, this message translates to:
  /// **'The fixed basic cost applied for the billing cycle regardless of usage. Example: A fixed 10 USD per month base fee.'**
  String get utilitiesContractBasePriceHelp;

  /// Billing cycle option: annual
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get utilitiesContractBillingAnnual;

  /// Billing cycle option: custom
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get utilitiesContractBillingCustom;

  /// Label for the billing cycle selector
  ///
  /// In en, this message translates to:
  /// **'Billing cycle'**
  String get utilitiesContractBillingCycle;

  /// Validator error for billing cycle
  ///
  /// In en, this message translates to:
  /// **'Select a billing cycle'**
  String get utilitiesContractBillingCycleRequired;

  /// Label for the billing model dropdown
  ///
  /// In en, this message translates to:
  /// **'Billing model'**
  String get utilitiesContractBillingModel;

  /// Validator error for billing model
  ///
  /// In en, this message translates to:
  /// **'Select a billing model'**
  String get utilitiesContractBillingModelRequired;

  /// Billing cycle option: monthly
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get utilitiesContractBillingMonthly;

  /// Billing cycle option: quarterly
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get utilitiesContractBillingQuarterly;

  /// Cancel button on the contract form
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get utilitiesContractCancel;

  /// Label for the cost tier rules editor
  ///
  /// In en, this message translates to:
  /// **'Cost tier rules'**
  String get utilitiesContractCostTierRules;

  /// Label for the contract currency field
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get utilitiesContractCurrency;

  /// Currency preset option for Swiss Franc
  ///
  /// In en, this message translates to:
  /// **'CHF — Swiss Franc'**
  String get utilitiesContractCurrencyChf;

  /// Currency preset option for custom ISO-4217 code
  ///
  /// In en, this message translates to:
  /// **'Other — enter a 3-letter code'**
  String get utilitiesContractCurrencyCustom;

  /// Currency preset option for Euro
  ///
  /// In en, this message translates to:
  /// **'EUR — Euro'**
  String get utilitiesContractCurrencyEur;

  /// Currency preset option for British Pound
  ///
  /// In en, this message translates to:
  /// **'GBP — British Pound'**
  String get utilitiesContractCurrencyGbp;

  /// No description provided for @utilitiesContractCurrencyHelp.
  ///
  /// In en, this message translates to:
  /// **'The currency used for billing. Example: \'USD\' or \'EUR\'.'**
  String get utilitiesContractCurrencyHelp;

  /// Validator error for currency
  ///
  /// In en, this message translates to:
  /// **'Enter a currency code'**
  String get utilitiesContractCurrencyRequired;

  /// Currency preset option for US Dollar
  ///
  /// In en, this message translates to:
  /// **'USD — US Dollar'**
  String get utilitiesContractCurrencyUsd;

  /// Label for the contract end date
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get utilitiesContractEndDate;

  /// Validator error for end date
  ///
  /// In en, this message translates to:
  /// **'End date must be after the start date'**
  String get utilitiesContractEndDateInvalid;

  /// No description provided for @utilitiesContractFieldHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get utilitiesContractFieldHelpTitle;

  /// Badge shown on past or future contracts in the list
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get utilitiesContractInactive;

  /// Semantic label for an inactive contract card
  ///
  /// In en, this message translates to:
  /// **'{provider}, {billingModel}, {cycle}, inactive'**
  String utilitiesContractInactiveBadgeSemantics(
    String provider,
    String billingModel,
    String cycle,
  );

  /// Label for the included units field
  ///
  /// In en, this message translates to:
  /// **'Included units'**
  String get utilitiesContractIncludedUnits;

  /// Helper text under the included units field
  ///
  /// In en, this message translates to:
  /// **'Units included before overage kicks in.'**
  String get utilitiesContractIncludedUnitsDesc;

  /// No description provided for @utilitiesContractIncludedUnitsHelp.
  ///
  /// In en, this message translates to:
  /// **'The amount of usage already included in the base price for each billing cycle. Example: If your billing period is Annually, this might be 1000 kWh per year. If Monthly, 100 kWh per month.'**
  String get utilitiesContractIncludedUnitsHelp;

  /// Error state on the contracts list
  ///
  /// In en, this message translates to:
  /// **'Could not load contracts. Pull to refresh.'**
  String get utilitiesContractLoadError;

  /// Label for the contract notes field
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get utilitiesContractNotes;

  /// No description provided for @utilitiesContractNotesHelp.
  ///
  /// In en, this message translates to:
  /// **'Any additional information or reminders regarding this contract. Example: \'Call support before renewal to get a discount\'.'**
  String get utilitiesContractNotesHelp;

  /// Validation error when notes exceed 500 chars
  ///
  /// In en, this message translates to:
  /// **'Maximum 500 characters'**
  String get utilitiesContractNotesTooLong;

  /// Label for the contract number field
  ///
  /// In en, this message translates to:
  /// **'Contract number'**
  String get utilitiesContractNumber;

  /// No description provided for @utilitiesContractNumberHelp.
  ///
  /// In en, this message translates to:
  /// **'Your account or contract number for this utility. Example: \'ACC-123456789\'.'**
  String get utilitiesContractNumberHelp;

  /// Validation error when contract number exceeds 64 chars
  ///
  /// In en, this message translates to:
  /// **'Maximum 64 characters'**
  String get utilitiesContractNumberTooLong;

  /// Unit rate label when billing model is allowance
  ///
  /// In en, this message translates to:
  /// **'Overage rate'**
  String get utilitiesContractOverageRate;

  /// No description provided for @utilitiesContractOverageRateHelp.
  ///
  /// In en, this message translates to:
  /// **'The cost per unit applied only after you exceed the included units. Example: 0.20 per kWh after the first 100 kWh.'**
  String get utilitiesContractOverageRateHelp;

  /// Label for the period kind dropdown
  ///
  /// In en, this message translates to:
  /// **'Billing period'**
  String get utilitiesContractPeriodKind;

  /// No description provided for @utilitiesContractPeriodKindHelp.
  ///
  /// In en, this message translates to:
  /// **'How often you are billed. Example: Monthly, Quarterly, or Annually.'**
  String get utilitiesContractPeriodKindHelp;

  /// Validator error for period kind
  ///
  /// In en, this message translates to:
  /// **'Select a billing period'**
  String get utilitiesContractPeriodKindRequired;

  /// Label for the period start date field
  ///
  /// In en, this message translates to:
  /// **'Period start'**
  String get utilitiesContractPeriodStart;

  /// No description provided for @utilitiesContractPeriodStartHelp.
  ///
  /// In en, this message translates to:
  /// **'The date when this billing cycle starts. Example: If you are billed on the 15th of every month, pick the 15th.'**
  String get utilitiesContractPeriodStartHelp;

  /// Validator error for period start
  ///
  /// In en, this message translates to:
  /// **'Select a period start date'**
  String get utilitiesContractPeriodStartRequired;

  /// Label for the prepayment toggle
  ///
  /// In en, this message translates to:
  /// **'Prepayment'**
  String get utilitiesContractPrepayment;

  /// Label for the prepayment cycle dropdown
  ///
  /// In en, this message translates to:
  /// **'Prepayment cycle'**
  String get utilitiesContractPrepaymentCycle;

  /// No description provided for @utilitiesContractPrepaymentCycleHelp.
  ///
  /// In en, this message translates to:
  /// **'How often your prepayment is made. Example: Monthly or Quarterly.'**
  String get utilitiesContractPrepaymentCycleHelp;

  /// Helper text under the prepayment field
  ///
  /// In en, this message translates to:
  /// **'Installment amount (Abschlag) paid each cycle.'**
  String get utilitiesContractPrepaymentDesc;

  /// No description provided for @utilitiesContractPrepaymentHelp.
  ///
  /// In en, this message translates to:
  /// **'The estimated amount you pay in advance each cycle. Example: 50 USD paid every month.'**
  String get utilitiesContractPrepaymentHelp;

  /// Label for the contract provider field
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get utilitiesContractProvider;

  /// No description provided for @utilitiesContractProviderHelp.
  ///
  /// In en, this message translates to:
  /// **'The name of the company supplying this utility. Example: \'Pacific Gas & Electric\' or \'Vodafone\'.'**
  String get utilitiesContractProviderHelp;

  /// Validator error for provider
  ///
  /// In en, this message translates to:
  /// **'Enter a provider name'**
  String get utilitiesContractProviderRequired;

  /// Save CTA on the contract form (create)
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get utilitiesContractSave;

  /// Save CTA on the contract form (edit)
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get utilitiesContractSaveChanges;

  /// Snackbar after a contract is created
  ///
  /// In en, this message translates to:
  /// **'Contract saved'**
  String get utilitiesContractSavedSuccess;

  /// Snackbar when the contract save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save contract. Try again.'**
  String get utilitiesContractSaveError;

  /// Submitting indicator on the contract form
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get utilitiesContractSaving;

  ///
  ///
  /// In en, this message translates to:
  /// **'No contracts match your search'**
  String get utilitiesContractSearchEmpty;

  ///
  ///
  /// In en, this message translates to:
  /// **'Search by provider or number...'**
  String get utilitiesContractSearchHint;

  /// No description provided for @utilitiesContractSectionBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get utilitiesContractSectionBasic;

  /// No description provided for @utilitiesContractSectionDates.
  ///
  /// In en, this message translates to:
  /// **'Billing & Dates'**
  String get utilitiesContractSectionDates;

  /// No description provided for @utilitiesContractSectionOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get utilitiesContractSectionOther;

  /// No description provided for @utilitiesContractSectionRates.
  ///
  /// In en, this message translates to:
  /// **'Rates & Allowances'**
  String get utilitiesContractSectionRates;

  /// Empty heading on the contracts list
  ///
  /// In en, this message translates to:
  /// **'No contracts yet'**
  String get utilitiesContractsEmpty;

  /// Empty body on the contracts list
  ///
  /// In en, this message translates to:
  /// **'Add a contract to track rates, allowances, and standing charges for this meter.'**
  String get utilitiesContractsEmptyBody;

  /// Empty state shown inside the contract section on the detail screen
  ///
  /// In en, this message translates to:
  /// **'No contracts attached to this meter.'**
  String get utilitiesContractsEmptyInline;

  /// CTA to open the contracts list/edit screen from the detail screen
  ///
  /// In en, this message translates to:
  /// **'Manage contracts'**
  String get utilitiesContractsManageCta;

  /// Hint inside prepayment/payment sections when the meter has no contract
  ///
  /// In en, this message translates to:
  /// **'No contract selected — adjustments and payments are unavailable until you attach a contract.'**
  String get utilitiesContractsNoContractSelected;

  /// Row label that opens the contracts list for a meter
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get utilitiesContractsRowLabel;

  /// Section header for the contract list on the detail screen
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get utilitiesContractsSectionTitle;

  /// Label for the standing charge field
  ///
  /// In en, this message translates to:
  /// **'Standing charge'**
  String get utilitiesContractStandingCharge;

  /// Label for the standing charge cycle dropdown
  ///
  /// In en, this message translates to:
  /// **'Standing charge cycle'**
  String get utilitiesContractStandingChargeCycle;

  /// No description provided for @utilitiesContractStandingChargeCycleHelp.
  ///
  /// In en, this message translates to:
  /// **'How often the standing charge is calculated. Example: Daily or Monthly.'**
  String get utilitiesContractStandingChargeCycleHelp;

  /// Helper text under the standing charge field
  ///
  /// In en, this message translates to:
  /// **'Recurring fixed fee charged by the provider.'**
  String get utilitiesContractStandingChargeDesc;

  /// No description provided for @utilitiesContractStandingChargeHelp.
  ///
  /// In en, this message translates to:
  /// **'A fixed fee you pay just to have the service active, regardless of how much you actually use. It\'s like a basic subscription or connection fee for the meter. Example: A fixed charge of 0.50 per day or 15 per month.'**
  String get utilitiesContractStandingChargeHelp;

  /// Validator error for standing charge
  ///
  /// In en, this message translates to:
  /// **'Enter a non-negative standing charge'**
  String get utilitiesContractStandingChargeInvalid;

  /// Label for the contract start date
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get utilitiesContractStartDate;

  /// AppBar title for the contracts list screen
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get utilitiesContractsTitle;

  /// Label for the unit rate field
  ///
  /// In en, this message translates to:
  /// **'Unit rate'**
  String get utilitiesContractUnitRate;

  /// Helper text under the unit rate field
  ///
  /// In en, this message translates to:
  /// **'Cost per additional unit (above the allowance).'**
  String get utilitiesContractUnitRateDesc;

  /// No description provided for @utilitiesContractUnitRateHelp.
  ///
  /// In en, this message translates to:
  /// **'The cost per single unit of usage. Example: 0.15 per kWh.'**
  String get utilitiesContractUnitRateHelp;

  /// Snackbar after a contract is updated
  ///
  /// In en, this message translates to:
  /// **'Contract updated'**
  String get utilitiesContractUpdatedSuccess;

  /// Label for the contract valid-from date
  ///
  /// In en, this message translates to:
  /// **'Valid from'**
  String get utilitiesContractValidFrom;

  /// Validation error when validFrom is later than today
  ///
  /// In en, this message translates to:
  /// **'Cannot be in the future'**
  String get utilitiesContractValidFromFutureError;

  /// No description provided for @utilitiesContractValidFromHelp.
  ///
  /// In en, this message translates to:
  /// **'The date this contract becomes active. Example: The day your service was installed.'**
  String get utilitiesContractValidFromHelp;

  /// Validator error for valid-from date
  ///
  /// In en, this message translates to:
  /// **'Select a valid-from date'**
  String get utilitiesContractValidFromRequired;

  /// Label for the contract valid-until date
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get utilitiesContractValidUntil;

  /// No description provided for @utilitiesContractValidUntilHelp.
  ///
  /// In en, this message translates to:
  /// **'The date this contract expires. Example: Dec 31st, 2026. Leave empty if indefinite.'**
  String get utilitiesContractValidUntilHelp;

  /// Validation error when validUntil precedes validFrom
  ///
  /// In en, this message translates to:
  /// **'Cannot be earlier than valid from'**
  String get utilitiesContractValidUntilInPastError;

  /// Legend label for base cost in utility cost breakdown
  ///
  /// In en, this message translates to:
  /// **'Base'**
  String get utilitiesCostBreakdownBase;

  /// Legend label for overage cost in utility cost breakdown
  ///
  /// In en, this message translates to:
  /// **'Overage'**
  String get utilitiesCostBreakdownOverage;

  /// Legend label for standing cost in utility cost breakdown
  ///
  /// In en, this message translates to:
  /// **'Standing'**
  String get utilitiesCostBreakdownStanding;

  /// Center label for total cost in utility cost breakdown
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get utilitiesCostBreakdownTotal;

  /// Label for the consumed amount on the cost engine
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get utilitiesCostEngineConsumed;

  /// Label for the cost on the cost engine
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get utilitiesCostEngineCost;

  /// Days remaining label on the cost engine
  ///
  /// In en, this message translates to:
  /// **'~{days} days remaining'**
  String utilitiesCostEngineDaysRemaining(int days);

  /// Error state on the cost engine screen
  ///
  /// In en, this message translates to:
  /// **'Could not load cost engine. Pull to refresh.'**
  String get utilitiesCostEngineLoadError;

  /// Label for the prepay balance on the cost engine
  ///
  /// In en, this message translates to:
  /// **'Prepay balance'**
  String get utilitiesCostEnginePrepayBalance;

  /// Label for the projected total on the cost engine
  ///
  /// In en, this message translates to:
  /// **'Projected'**
  String get utilitiesCostEngineProjection;

  /// Row label that opens the cost engine screen for a meter
  ///
  /// In en, this message translates to:
  /// **'Cost engine'**
  String get utilitiesCostEngineRowLabel;

  /// AppBar title for the cost engine screen
  ///
  /// In en, this message translates to:
  /// **'Cost engine'**
  String get utilitiesCostEngineTitle;

  /// No description provided for @utilitiesCreateAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Create and add another'**
  String get utilitiesCreateAddAnother;

  /// Action label for the CSV export button
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get utilitiesCsvExportAction;

  /// Snackbar when the CSV export fails
  ///
  /// In en, this message translates to:
  /// **'Could not export CSV. Try again.'**
  String get utilitiesCsvExportError;

  /// Secondary action button label inside the CSV import sheet
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get utilitiesCsvImportCancelAction;

  /// Action that downloads a CSV template to the device
  ///
  /// In en, this message translates to:
  /// **'Download template'**
  String get utilitiesCsvImportDownloadTemplate;

  /// Snackbar after a CSV import fails
  ///
  /// In en, this message translates to:
  /// **'Could not import CSV. Try again.'**
  String get utilitiesCsvImportFailure;

  /// Inline header-validation error inside the CSV import sheet
  ///
  /// In en, this message translates to:
  /// **'Header is missing required column(s): {columns}'**
  String utilitiesCsvImportHeaderMissing(String columns);

  /// Inline header-validation success message
  ///
  /// In en, this message translates to:
  /// **'Header looks good'**
  String get utilitiesCsvImportHeaderValid;

  /// Hint text inside the CSV import sheet describing the expected header
  ///
  /// In en, this message translates to:
  /// **'Paste CSV with header row: readingAt,value,readingType,source,deviceId,note'**
  String get utilitiesCsvImportHint;

  /// Loading label while parsing/validating pasted CSV
  ///
  /// In en, this message translates to:
  /// **'Validating…'**
  String get utilitiesCsvImportParsing;

  /// Label above the CSV paste textarea
  ///
  /// In en, this message translates to:
  /// **'Paste CSV'**
  String get utilitiesCsvImportPasteLabel;

  /// Title of the preview table inside the CSV import sheet
  ///
  /// In en, this message translates to:
  /// **'Preview (first 10 rows)'**
  String get utilitiesCsvImportPreviewTitle;

  /// Heading for the per-row error list in the CSV import result block
  ///
  /// In en, this message translates to:
  /// **'Errors'**
  String get utilitiesCsvImportResultErrorsTitle;

  /// Failed count in the CSV import result block
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No failures} =1{1 failed row} other{{count} failed rows}}'**
  String utilitiesCsvImportResultFailed(int count);

  /// Imported count in the CSV import result block
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No rows imported} =1{1 row imported} other{{count} rows imported}}'**
  String utilitiesCsvImportResultImported(int count);

  /// Summary of total CSV row count
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =0{No rows} =1{1 row} other{{total} rows}}'**
  String utilitiesCsvImportRowSummary(int total);

  /// Primary action button label inside the CSV import sheet
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get utilitiesCsvImportSubmitAction;

  /// Loading label while the import POST is in-flight
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get utilitiesCsvImportSubmitting;

  /// Snackbar after a successful CSV import
  ///
  /// In en, this message translates to:
  /// **'Readings imported'**
  String get utilitiesCsvImportSuccess;

  /// Title of the CSV import bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Import CSV readings'**
  String get utilitiesCsvImportTitle;

  /// Body for the delete-contract confirmation
  ///
  /// In en, this message translates to:
  /// **'This contract will be permanently removed.'**
  String get utilitiesDeleteContractBody;

  /// Cancel action label for the delete-contract dialog
  ///
  /// In en, this message translates to:
  /// **'Keep contract'**
  String get utilitiesDeleteContractCancel;

  /// Confirm action label for the delete-contract dialog
  ///
  /// In en, this message translates to:
  /// **'Delete contract'**
  String get utilitiesDeleteContractConfirm;

  /// Snackbar when the contract delete fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete contract. Try again.'**
  String get utilitiesDeleteContractError;

  /// Title for the delete-contract confirmation
  ///
  /// In en, this message translates to:
  /// **'Delete contract?'**
  String get utilitiesDeleteContractTitle;

  /// Body for the delete-device confirmation
  ///
  /// In en, this message translates to:
  /// **'This device will be permanently removed.'**
  String get utilitiesDeleteDeviceBody;

  /// Cancel action label for the delete-device dialog
  ///
  /// In en, this message translates to:
  /// **'Keep device'**
  String get utilitiesDeleteDeviceCancel;

  /// Confirm action label for the delete-device dialog
  ///
  /// In en, this message translates to:
  /// **'Delete device'**
  String get utilitiesDeleteDeviceConfirm;

  /// Snackbar when the device delete fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete device. Try again.'**
  String get utilitiesDeleteDeviceError;

  /// Title for the delete-device confirmation
  ///
  /// In en, this message translates to:
  /// **'Delete device?'**
  String get utilitiesDeleteDeviceTitle;

  /// Confirmation body for the delete-meter dialog
  ///
  /// In en, this message translates to:
  /// **'This meter and all its readings, devices, and contracts will be permanently removed. This cannot be undone.'**
  String get utilitiesDeleteMeterBody;

  /// Cancel action label for the delete-meter dialog
  ///
  /// In en, this message translates to:
  /// **'Keep meter'**
  String get utilitiesDeleteMeterCancel;

  /// Confirm action label for the delete-meter dialog
  ///
  /// In en, this message translates to:
  /// **'Delete meter'**
  String get utilitiesDeleteMeterConfirm;

  /// Snackbar when the meter delete fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete meter. Try again.'**
  String get utilitiesDeleteMeterError;

  /// Snackbar after a meter is deleted
  ///
  /// In en, this message translates to:
  /// **'Meter deleted'**
  String get utilitiesDeleteMeterSuccess;

  /// Tooltip for the delete-meter action
  ///
  /// In en, this message translates to:
  /// **'Delete meter'**
  String get utilitiesDeleteMeterTooltip;

  /// Loading label inside a section on the meter detail screen
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get utilitiesDetailLoading;

  /// Switch label for the device active toggle
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get utilitiesDeviceActiveLabel;

  /// Dialog title for the add-device form
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get utilitiesDeviceAddTitle;

  /// Hint for the device external id field
  ///
  /// In en, this message translates to:
  /// **'Optional HomeAssistant entity id or similar'**
  String get utilitiesDeviceExternalIdHint;

  /// Label for the device external id field
  ///
  /// In en, this message translates to:
  /// **'External ID'**
  String get utilitiesDeviceExternalIdLabel;

  /// Hint for the device name field
  ///
  /// In en, this message translates to:
  /// **'e.g. Fridge'**
  String get utilitiesDeviceNameHint;

  /// Label for the device name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get utilitiesDeviceNameLabel;

  /// Validator error when the device name is empty
  ///
  /// In en, this message translates to:
  /// **'Enter a device name'**
  String get utilitiesDeviceNameRequired;

  /// Hint for the device notes field
  ///
  /// In en, this message translates to:
  /// **'Anything worth remembering about this device'**
  String get utilitiesDeviceNotesHint;

  /// Label for the device notes field
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get utilitiesDeviceNotesLabel;

  /// Hint for the device power field
  ///
  /// In en, this message translates to:
  /// **'Typical power draw in watts'**
  String get utilitiesDevicePowerHint;

  /// Label for the device power field
  ///
  /// In en, this message translates to:
  /// **'Power (W)'**
  String get utilitiesDevicePowerLabel;

  /// Dialog title for the rename-device form
  ///
  /// In en, this message translates to:
  /// **'Rename device'**
  String get utilitiesDeviceRenameTitle;

  /// Save CTA on the device form
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get utilitiesDeviceSave;

  /// Snackbar when the device save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save device. Try again.'**
  String get utilitiesDeviceSaveError;

  /// Empty heading on the devices list
  ///
  /// In en, this message translates to:
  /// **'No devices yet'**
  String get utilitiesDevicesEmpty;

  /// Empty body on the devices list
  ///
  /// In en, this message translates to:
  /// **'Add devices attached to this meter to track their power draw.'**
  String get utilitiesDevicesEmptyBody;

  /// Empty state shown inside the device section on the detail screen
  ///
  /// In en, this message translates to:
  /// **'No devices yet — devices will appear once added.'**
  String get utilitiesDevicesEmptyInline;

  /// Error state on the devices list
  ///
  /// In en, this message translates to:
  /// **'Could not load devices. Pull to refresh.'**
  String get utilitiesDevicesLoadError;

  /// Row label that opens the devices list for a meter
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get utilitiesDevicesRowLabel;

  /// Section header for the device breakdown list on the detail screen
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get utilitiesDevicesSectionTitle;

  /// AppBar title for the devices list screen
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get utilitiesDevicesTitle;

  /// Button that triggers CSV export of the meter readings via SharePlus
  ///
  /// In en, this message translates to:
  /// **'Download CSV'**
  String get utilitiesDownloadCsvAction;

  /// AppBar title for the edit-contract screen
  ///
  /// In en, this message translates to:
  /// **'Edit Contract'**
  String get utilitiesEditContractTitle;

  /// Edit button label in the meter header
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get utilitiesEditMeterLabel;

  /// AppBar title for the edit-meter screen
  ///
  /// In en, this message translates to:
  /// **'Edit Meter'**
  String get utilitiesEditMeterTitle;

  /// Tooltip for the edit-meter action
  ///
  /// In en, this message translates to:
  /// **'Edit meter'**
  String get utilitiesEditMeterTooltip;

  /// Empty state body on the Utilities dashboard
  ///
  /// In en, this message translates to:
  /// **'Add a meter to start tracking your electricity, gas, water, and heating usage.'**
  String get utilitiesEmptyBody;

  /// Empty state CTA on the Utilities dashboard
  ///
  /// In en, this message translates to:
  /// **'Add Meter'**
  String get utilitiesEmptyCta;

  /// Empty state heading on the Utilities dashboard
  ///
  /// In en, this message translates to:
  /// **'No meters yet'**
  String get utilitiesEmptyHeading;

  /// Error state message on the Utilities dashboard
  ///
  /// In en, this message translates to:
  /// **'Could not load utilities. Pull to refresh.'**
  String get utilitiesErrorState;

  /// Semantics label for the meter-type FilterChip row on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Filter by type'**
  String get utilitiesFilterByType;

  /// No description provided for @utilitiesFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter Utilities'**
  String get utilitiesFilterTooltip;

  /// Section header for the Home Assistant integration on the meter detail screen
  ///
  /// In en, this message translates to:
  /// **'Home Assistant'**
  String get utilitiesHaSectionTitle;

  /// No description provided for @utilitiesIconOverrideHint.
  ///
  /// In en, this message translates to:
  /// **'Emoji or icon key'**
  String get utilitiesIconOverrideHint;

  /// No description provided for @utilitiesIconOverrideLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon Override'**
  String get utilitiesIconOverrideLabel;

  /// Button that opens the CSV import bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get utilitiesImportCsvAction;

  /// Generic add action label
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get utilitiesInlineAddAction;

  /// Amount label used in the prepayment/payment inline-add forms
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get utilitiesInlineAmountLabel;

  /// Generic cancel action label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get utilitiesInlineCancelAction;

  /// Date label used in the prepayment/payment inline-add forms
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get utilitiesInlineDateLabel;

  /// Generic delete-row tooltip used in prepayment/payment rows
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get utilitiesInlineDeleteTooltip;

  /// Generic edit-row tooltip used in prepayment/payment rows
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get utilitiesInlineEditTooltip;

  /// Note label used in the prepayment/payment inline-add forms
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get utilitiesInlineNoteLabel;

  /// Loading message on the Utilities dashboard
  ///
  /// In en, this message translates to:
  /// **'Loading meters…'**
  String get utilitiesLoadingMeters;

  /// Semantics label for the meter card
  ///
  /// In en, this message translates to:
  /// **'{meterName}, {meterType}, {meterUnit}'**
  String utilitiesMeterCardSemantics(
    String meterName,
    String meterType,
    String meterUnit,
  );

  /// No description provided for @utilitiesMeterColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Meter Color'**
  String get utilitiesMeterColorLabel;

  /// Body of the meter delete confirm sheet
  ///
  /// In en, this message translates to:
  /// **'This permanently removes the meter and all its readings, contracts, devices, prepayments, and payments.'**
  String get utilitiesMeterDeleteBody;

  /// No description provided for @utilitiesMeterEmojiPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick an Emoji'**
  String get utilitiesMeterEmojiPickerTitle;

  /// Tooltip + button label that opens the meter deletion confirm sheet
  ///
  /// In en, this message translates to:
  /// **'Delete meter'**
  String get utilitiesMeterHeaderDelete;

  /// Title above the meter delete confirm body
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String utilitiesMeterHeaderDeleteTitle(String name);

  /// Detail row label for the meter type
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get utilitiesMeterIconDetailLabel;

  /// No description provided for @utilitiesMeterIconHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose an icon or emoji for this meter'**
  String get utilitiesMeterIconHelp;

  /// Hint for the meter name field
  ///
  /// In en, this message translates to:
  /// **'e.g. Kitchen electricity'**
  String get utilitiesMeterNameHint;

  /// Label for the meter name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get utilitiesMeterNameLabel;

  /// Validator error when the meter name is empty
  ///
  /// In en, this message translates to:
  /// **'Enter a meter name'**
  String get utilitiesMeterNameRequired;

  /// Detail row label for notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get utilitiesMeterNotesDetailLabel;

  /// Hint for the meter notes field
  ///
  /// In en, this message translates to:
  /// **'Anything worth remembering about this meter'**
  String get utilitiesMeterNotesHint;

  /// Label for the meter notes field
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get utilitiesMeterNotesLabel;

  /// No description provided for @utilitiesMeterNumberErrorLength.
  ///
  /// In en, this message translates to:
  /// **'Meter number must be 64 characters or less'**
  String get utilitiesMeterNumberErrorLength;

  /// No description provided for @utilitiesMeterNumberHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. E-123456'**
  String get utilitiesMeterNumberHint;

  /// No description provided for @utilitiesMeterNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Meter number'**
  String get utilitiesMeterNumberLabel;

  /// Snackbar after a meter is created
  ///
  /// In en, this message translates to:
  /// **'Meter saved'**
  String get utilitiesMeterSavedSuccess;

  /// Snackbar when the meter save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save meter. Try again.'**
  String get utilitiesMeterSaveError;

  /// No description provided for @utilitiesMeterSelectColor.
  ///
  /// In en, this message translates to:
  /// **'Select Color'**
  String get utilitiesMeterSelectColor;

  /// No description provided for @utilitiesMeterSelectIcon.
  ///
  /// In en, this message translates to:
  /// **'Select Icon'**
  String get utilitiesMeterSelectIcon;

  /// Validator error when the meter type is unset
  ///
  /// In en, this message translates to:
  /// **'Select a meter type'**
  String get utilitiesMeterTypeRequired;

  /// Detail row label for the unit
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get utilitiesMeterUnitDetailLabel;

  /// Hint for the meter unit field
  ///
  /// In en, this message translates to:
  /// **'e.g. kWh, m³, L'**
  String get utilitiesMeterUnitHint;

  /// Label for the meter unit field
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get utilitiesMeterUnitLabel;

  /// Validator error when the meter unit is empty
  ///
  /// In en, this message translates to:
  /// **'Enter a unit'**
  String get utilitiesMeterUnitRequired;

  /// Snackbar after a meter is updated
  ///
  /// In en, this message translates to:
  /// **'Meter updated'**
  String get utilitiesMeterUpdatedSuccess;

  /// Fallback timestamp label when a meter has no readings
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get utilitiesNever;

  /// Empty state body when filters/search produce no results
  ///
  /// In en, this message translates to:
  /// **'Try clearing filters or adjusting your search.'**
  String get utilitiesNoMatchesBody;

  /// Empty state title when filters/search produce no results
  ///
  /// In en, this message translates to:
  /// **'No matching meters'**
  String get utilitiesNoMatchesTitle;

  /// Add-button label inside the payment inline-add form
  ///
  /// In en, this message translates to:
  /// **'Add payment'**
  String get utilitiesPaymentAddCta;

  /// Snackbar after payment add fails
  ///
  /// In en, this message translates to:
  /// **'Could not add payment. Try again.'**
  String get utilitiesPaymentAddError;

  /// Snackbar after payment delete fails
  ///
  /// In en, this message translates to:
  /// **'Could not remove payment. Try again.'**
  String get utilitiesPaymentDeleteError;

  /// Snackbar after a manual payment is deleted
  ///
  /// In en, this message translates to:
  /// **'Payment removed'**
  String get utilitiesPaymentDeleteSuccess;

  /// Empty state inside the payments section on the detail screen
  ///
  /// In en, this message translates to:
  /// **'No manual payments yet.'**
  String get utilitiesPaymentEmptyInline;

  /// Section header for manual payments list on the detail screen
  ///
  /// In en, this message translates to:
  /// **'Manual payments'**
  String get utilitiesPaymentSectionTitle;

  /// Label for the running total at the top of the payments section
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get utilitiesPaymentTotalLabel;

  /// Snackbar after payment update fails
  ///
  /// In en, this message translates to:
  /// **'Could not update payment. Try again.'**
  String get utilitiesPaymentUpdateError;

  /// Add-button label inside the prepayment inline-add form
  ///
  /// In en, this message translates to:
  /// **'Add adjustment'**
  String get utilitiesPrepaymentAddCta;

  /// Snackbar after prepayment add fails
  ///
  /// In en, this message translates to:
  /// **'Could not add adjustment. Try again.'**
  String get utilitiesPrepaymentAddError;

  /// Snackbar after prepayment delete fails
  ///
  /// In en, this message translates to:
  /// **'Could not remove adjustment. Try again.'**
  String get utilitiesPrepaymentDeleteError;

  /// Snackbar after a prepayment adjustment is deleted
  ///
  /// In en, this message translates to:
  /// **'Adjustment removed'**
  String get utilitiesPrepaymentDeleteSuccess;

  /// Empty state inside the prepayment section on the detail screen
  ///
  /// In en, this message translates to:
  /// **'No prepayment adjustments yet.'**
  String get utilitiesPrepaymentEmptyInline;

  /// Section header for the prepayment adjustments list on the detail screen
  ///
  /// In en, this message translates to:
  /// **'Prepayment adjustments'**
  String get utilitiesPrepaymentSectionTitle;

  /// Snackbar after prepayment update fails
  ///
  /// In en, this message translates to:
  /// **'Could not update adjustment. Try again.'**
  String get utilitiesPrepaymentUpdateError;

  /// Strip title above the prior-period consumption/cost deltas
  ///
  /// In en, this message translates to:
  /// **'vs prior period'**
  String get utilitiesPriorPeriodStripTitle;

  /// Body of the reading-delete confirm dialog
  ///
  /// In en, this message translates to:
  /// **'Reading value {value} on {date} will be removed permanently.'**
  String utilitiesReadingDeleteBody(String value, String date);

  /// Snackbar after reading deletion fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete reading. Try again.'**
  String get utilitiesReadingDeleteError;

  /// Snackbar after a reading is successfully deleted
  ///
  /// In en, this message translates to:
  /// **'Reading deleted'**
  String get utilitiesReadingDeleteSuccess;

  /// Title of the reading-delete confirm dialog
  ///
  /// In en, this message translates to:
  /// **'Delete this reading?'**
  String get utilitiesReadingDeleteTitle;

  /// Snackbar shown when reading edit save fails
  ///
  /// In en, this message translates to:
  /// **'Could not update reading. Try again.'**
  String get utilitiesReadingEditError;

  /// Title of the bottom sheet used to edit a single reading value/timestamp
  ///
  /// In en, this message translates to:
  /// **'Edit reading'**
  String get utilitiesReadingEditTitle;

  /// Segment label for reading mode toggle
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get utilitiesReadingMode;

  /// Reading mode option: cumulative
  ///
  /// In en, this message translates to:
  /// **'Cumulative'**
  String get utilitiesReadingModeCumulative;

  /// Reading mode option: delta
  ///
  /// In en, this message translates to:
  /// **'Delta'**
  String get utilitiesReadingModeDelta;

  /// Label for the reading notes field
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get utilitiesReadingNotes;

  /// Hint for the reading notes field
  ///
  /// In en, this message translates to:
  /// **'Anything worth remembering about this reading'**
  String get utilitiesReadingNotesHint;

  /// Tooltip + accessibility label on the reading row delete button
  ///
  /// In en, this message translates to:
  /// **'Delete reading'**
  String get utilitiesReadingRowDeleteTooltip;

  /// Tooltip + accessibility label on the reading row edit button
  ///
  /// In en, this message translates to:
  /// **'Edit reading'**
  String get utilitiesReadingRowEditTooltip;

  /// Save button on the add-reading form
  ///
  /// In en, this message translates to:
  /// **'Save reading'**
  String get utilitiesReadingSave;

  /// Save button label inside the reading edit sheet
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get utilitiesReadingSaveChanges;

  /// Snackbar when the reading save fails
  ///
  /// In en, this message translates to:
  /// **'Could not save reading. Try again.'**
  String get utilitiesReadingSaveError;

  /// Empty heading on the readings list
  ///
  /// In en, this message translates to:
  /// **'No readings yet'**
  String get utilitiesReadingsEmpty;

  /// Empty body on the readings list
  ///
  /// In en, this message translates to:
  /// **'Record your first reading to start tracking consumption for this meter.'**
  String get utilitiesReadingsEmptyBody;

  /// Empty state shown inside the readings section on the detail screen
  ///
  /// In en, this message translates to:
  /// **'No readings recorded yet for this meter.'**
  String get utilitiesReadingsEmptyInline;

  /// Error state on the readings list
  ///
  /// In en, this message translates to:
  /// **'Could not load readings. Pull to refresh.'**
  String get utilitiesReadingsLoadError;

  /// Load-more action on the readings list
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get utilitiesReadingsLoadingMore;

  /// Dropdown label for reading source
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get utilitiesReadingSource;

  /// ReadingSource enum label: api
  ///
  /// In en, this message translates to:
  /// **'API'**
  String get utilitiesReadingSourceApi;

  /// ReadingSource enum label: homeassistant
  ///
  /// In en, this message translates to:
  /// **'HomeAssistant'**
  String get utilitiesReadingSourceHomeAssistant;

  /// ReadingSource enum label: import
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get utilitiesReadingSourceImport;

  /// ReadingSource enum label: manual
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get utilitiesReadingSourceManual;

  /// Next-page button on the readings pagination control
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get utilitiesReadingsPageNext;

  /// Previous-page button on the readings pagination control
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get utilitiesReadingsPagePrev;

  /// No description provided for @utilitiesReadingsPagination.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pages}'**
  String utilitiesReadingsPagination(Object page, Object pages);

  /// Row label that opens the readings list for a meter
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get utilitiesReadingsRowLabel;

  /// Section header for the readings list on the detail screen
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get utilitiesReadingsSectionTitle;

  /// AppBar title for the readings list screen
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get utilitiesReadingsTitle;

  /// Label for the reading timestamp field
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get utilitiesReadingTimestamp;

  /// Label for the reading value field
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get utilitiesReadingValue;

  /// Hint for the reading value field
  ///
  /// In en, this message translates to:
  /// **'0.00'**
  String get utilitiesReadingValueHint;

  /// Validator error when the value is empty
  ///
  /// In en, this message translates to:
  /// **'Enter a value'**
  String get utilitiesReadingValueRequired;

  /// No description provided for @utilitiesRefreshAction.
  ///
  /// In en, this message translates to:
  /// **'Refresh Utilities'**
  String get utilitiesRefreshAction;

  /// Refresh error snackbar on the Utilities dashboard
  ///
  /// In en, this message translates to:
  /// **'Could not refresh utilities. Try again.'**
  String get utilitiesRefreshError;

  /// Save button on the meter form when editing
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get utilitiesSaveChanges;

  /// Save button on the meter form when creating
  ///
  /// In en, this message translates to:
  /// **'Add Meter'**
  String get utilitiesSaveMeter;

  /// Hint text for the search field on the Utilities dashboard
  ///
  /// In en, this message translates to:
  /// **'Search meters'**
  String get utilitiesSearchHint;

  /// Section header for electricity meters
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get utilitiesSectionElectricity;

  /// Section header for gas meters
  ///
  /// In en, this message translates to:
  /// **'Gas'**
  String get utilitiesSectionGas;

  /// Section header for heating meters
  ///
  /// In en, this message translates to:
  /// **'Heating'**
  String get utilitiesSectionHeating;

  /// Section header for other meters
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get utilitiesSectionOther;

  /// Section header for water meters
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get utilitiesSectionWater;

  /// Label for ascending sort toggle in utilities
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get utilitiesSortAscending;

  /// No description provided for @utilitiesSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Utilities'**
  String get utilitiesSortBy;

  /// Standing charge cycle option: daily
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get utilitiesStandingChargeCycleDaily;

  /// Standing charge cycle option: none
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get utilitiesStandingChargeCycleNone;

  /// Badge text for the anomalies section showing the count
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No anomalies} =1{1 anomaly} other{{count} anomalies}}'**
  String utilitiesStatsAnomaliesBadge(int count);

  /// Section header for the anomalies list on the stats screen
  ///
  /// In en, this message translates to:
  /// **'Anomalies'**
  String get utilitiesStatsAnomaliesHeading;

  /// No description provided for @utilitiesStatsAnomalyPlusMinus.
  ///
  /// In en, this message translates to:
  /// **'±'**
  String get utilitiesStatsAnomalyPlusMinus;

  /// No description provided for @utilitiesStatsAnomalySigma.
  ///
  /// In en, this message translates to:
  /// **'σ'**
  String get utilitiesStatsAnomalySigma;

  /// Tile label for average consumption per bucket
  ///
  /// In en, this message translates to:
  /// **'Average per bucket'**
  String get utilitiesStatsAverageBucket;

  /// Stats tile: prepayment balance
  ///
  /// In en, this message translates to:
  /// **'Prepayment balance'**
  String get utilitiesStatsBalanceTile;

  /// Caption below the chart showing the number of time-series buckets
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No buckets} =1{1 bucket} other{{count} buckets}}'**
  String utilitiesStatsBucketCount(int count);

  /// Toggle label for prior-period comparison
  ///
  /// In en, this message translates to:
  /// **'Compare to prior period'**
  String get utilitiesStatsComparePrior;

  /// Stats tile: consumed this period
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get utilitiesStatsConsumedTile;

  /// Apply button label in custom range dialog
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get utilitiesStatsCustomApply;

  /// Label for the from-date field in custom range dialog
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get utilitiesStatsCustomFrom;

  /// Validation error for custom range dialog
  ///
  /// In en, this message translates to:
  /// **'From must be before To and not in the future'**
  String get utilitiesStatsCustomInvalid;

  /// Title of the custom date range dialog
  ///
  /// In en, this message translates to:
  /// **'Custom date range'**
  String get utilitiesStatsCustomRangeTitle;

  /// Label for the to-date field in custom range dialog
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get utilitiesStatsCustomTo;

  /// Label for the consumption delta strip in prior-period comparison
  ///
  /// In en, this message translates to:
  /// **'Consumption vs prior'**
  String get utilitiesStatsDeltaConsumption;

  /// Label for the cost delta strip in prior-period comparison
  ///
  /// In en, this message translates to:
  /// **'Cost vs prior'**
  String get utilitiesStatsDeltaCost;

  /// Section header for per-device consumption breakdown
  ///
  /// In en, this message translates to:
  /// **'Device breakdown'**
  String get utilitiesStatsDeviceBreakdown;

  /// Empty state on the stats screen
  ///
  /// In en, this message translates to:
  /// **'No readings in this period'**
  String get utilitiesStatsEmpty;

  /// No description provided for @utilitiesStatsFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Chart Settings'**
  String get utilitiesStatsFilterTitle;

  /// No description provided for @utilitiesStatsGranularityAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get utilitiesStatsGranularityAuto;

  /// Granularity option for daily buckets
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get utilitiesStatsGranularityDay;

  /// Label describing the active granularity selection
  ///
  /// In en, this message translates to:
  /// **'Granularity: {value}'**
  String utilitiesStatsGranularityLabel(String value);

  /// Granularity option for monthly buckets
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get utilitiesStatsGranularityMonth;

  /// Granularity option for quarterly buckets
  ///
  /// In en, this message translates to:
  /// **'Quarter'**
  String get utilitiesStatsGranularityQuarter;

  /// Granularity option for weekly buckets
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get utilitiesStatsGranularityWeek;

  /// Granularity option for yearly buckets
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get utilitiesStatsGranularityYear;

  /// No description provided for @utilitiesStatsInstructionCompare.
  ///
  /// In en, this message translates to:
  /// **'Enable \'Compare to prior period\' to see how your current consumption and costs stack up against the preceding date range.'**
  String get utilitiesStatsInstructionCompare;

  /// No description provided for @utilitiesStatsInstructionCost.
  ///
  /// In en, this message translates to:
  /// **'Enable \'Show cost\' to display your estimated monetary cost alongside your consumption usage.'**
  String get utilitiesStatsInstructionCost;

  /// No description provided for @utilitiesStatsInstructionCumulative.
  ///
  /// In en, this message translates to:
  /// **'Show a running total that always goes up, instead of delta spikes.'**
  String get utilitiesStatsInstructionCumulative;

  /// No description provided for @utilitiesStatsInstructionGranularity.
  ///
  /// In en, this message translates to:
  /// **'Configure your chart\'s period and data grouping (granularity). Adjusting granularity changes how the data is grouped (e.g. daily vs monthly bars).'**
  String get utilitiesStatsInstructionGranularity;

  /// No description provided for @utilitiesStatsIsCumulative.
  ///
  /// In en, this message translates to:
  /// **'Cumulative Chart'**
  String get utilitiesStatsIsCumulative;

  /// Error label when the stats fetch fails on the detail screen
  ///
  /// In en, this message translates to:
  /// **'Could not load meter stats.'**
  String get utilitiesStatsLoadError;

  /// Stats tile: month-to-date cost-to-date
  ///
  /// In en, this message translates to:
  /// **'MTD cost'**
  String get utilitiesStatsMtdCostTile;

  /// Empty state for the anomalies list on the stats screen
  ///
  /// In en, this message translates to:
  /// **'No anomalies detected in this period'**
  String get utilitiesStatsNoAnomalies;

  /// Empty state for the device breakdown panel
  ///
  /// In en, this message translates to:
  /// **'No device breakdown available'**
  String get utilitiesStatsNoDevices;

  /// Semantic label for the peak usage tile including date
  ///
  /// In en, this message translates to:
  /// **'Peak: {value} on {date}'**
  String utilitiesStatsPeakOn(String value, String date);

  /// Tile label for peak bucket consumption
  ///
  /// In en, this message translates to:
  /// **'Peak usage'**
  String get utilitiesStatsPeakUsage;

  /// Tab label for 1-day period
  ///
  /// In en, this message translates to:
  /// **'1D'**
  String get utilitiesStatsPeriod1d;

  /// Tab label for 1-month period
  ///
  /// In en, this message translates to:
  /// **'1M'**
  String get utilitiesStatsPeriod1m;

  /// Tab label for 1-year period
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get utilitiesStatsPeriod1y;

  /// Tab label for 3-month period
  ///
  /// In en, this message translates to:
  /// **'3M'**
  String get utilitiesStatsPeriod3m;

  /// Tab label for 7-day period
  ///
  /// In en, this message translates to:
  /// **'7D'**
  String get utilitiesStatsPeriod7d;

  /// Tab label for custom date range
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get utilitiesStatsPeriodCustom;

  /// Tab label for maximum available period
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get utilitiesStatsPeriodMax;

  /// Semantic label for an individual period tab
  ///
  /// In en, this message translates to:
  /// **'{label} period'**
  String utilitiesStatsPeriodTabSemantics(String label);

  /// Semantic label for the period tabs row
  ///
  /// In en, this message translates to:
  /// **'Period selector'**
  String get utilitiesStatsPeriodTabsSemantics;

  /// Tab label for calendar year period
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get utilitiesStatsPeriodYear;

  /// Stats tile: prepaid-to-date
  ///
  /// In en, this message translates to:
  /// **'Prepaid-to-date'**
  String get utilitiesStatsPrepaidTile;

  /// Stats tile: projected settlement from projection
  ///
  /// In en, this message translates to:
  /// **'Projected settlement'**
  String get utilitiesStatsProjectionTile;

  /// Row label that opens the stats screen for a meter
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get utilitiesStatsRowLabel;

  /// Section header for the stats summary tiles on the meter detail screen
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get utilitiesStatsSectionTitle;

  /// Toggle label for the cost overlay on the chart
  ///
  /// In en, this message translates to:
  /// **'Show cost'**
  String get utilitiesStatsShowCost;

  /// AppBar title for the stats screen
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get utilitiesStatsTitle;

  /// Tile label for total consumption in the selected period
  ///
  /// In en, this message translates to:
  /// **'Total usage'**
  String get utilitiesStatsTotalUsage;

  /// No description provided for @utilitiesTableBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get utilitiesTableBalance;

  /// No description provided for @utilitiesTableConsumed.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get utilitiesTableConsumed;

  /// No description provided for @utilitiesTableCost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get utilitiesTableCost;

  /// AppBar title for the Utilities dashboard screen
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get utilitiesTitle;

  /// Meter type label for electricity
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get utilitiesTypeElectricity;

  /// Meter type label for gas
  ///
  /// In en, this message translates to:
  /// **'Gas'**
  String get utilitiesTypeGas;

  /// Meter type label for heat pump / district heating
  ///
  /// In en, this message translates to:
  /// **'Heat'**
  String get utilitiesTypeHeat;

  /// Meter type label for heating
  ///
  /// In en, this message translates to:
  /// **'Heating'**
  String get utilitiesTypeHeating;

  /// Semantics label for the meter type icon
  ///
  /// In en, this message translates to:
  /// **'{meterType} meter'**
  String utilitiesTypeIconSemantics(String meterType);

  /// No description provided for @utilitiesTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get utilitiesTypeLabel;

  /// Meter type label for other
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get utilitiesTypeOther;

  /// Meter type label for solar generation
  ///
  /// In en, this message translates to:
  /// **'Solar'**
  String get utilitiesTypeSolar;

  /// Meter type label for water
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get utilitiesTypeWater;

  /// Section header for the usage chart on the detail screen
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get utilitiesUsageSectionTitle;

  /// Dashboard widget title for utility cost breakdown doughnut
  ///
  /// In en, this message translates to:
  /// **'Cost Breakdown'**
  String get utilitiesWidgetBreakdownTitle;

  /// Badge for meters with a reading in the last 24 hours
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get utilitiesWidgetFresh;

  /// Dashboard widget title for utility ingestion freshness
  ///
  /// In en, this message translates to:
  /// **'Ingestion Health'**
  String get utilitiesWidgetHealthTitle;

  /// Label for a meter's last reading timestamp in the ingestion health widget
  ///
  /// In en, this message translates to:
  /// **'Last reading'**
  String get utilitiesWidgetLastReading;

  /// Empty state text for utility dashboard widgets with no chart data
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get utilitiesWidgetNoData;

  /// Section header for the Utilities widget on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get utilitiesWidgetSectionHeader;

  /// Badge for meters with no reading in the last 24 hours
  ///
  /// In en, this message translates to:
  /// **'Stale > 24h'**
  String get utilitiesWidgetStale;

  /// Dashboard widget title for the multi-meter utilities summary
  ///
  /// In en, this message translates to:
  /// **'Multi-Meter Summary'**
  String get utilitiesWidgetSummaryTitle;

  /// Dashboard widget title for utility consumption sparkline trends
  ///
  /// In en, this message translates to:
  /// **'Consumption Trend'**
  String get utilitiesWidgetTrendTitle;

  /// No description provided for @verifyCode.
  ///
  /// In en, this message translates to:
  /// **'Verify Code'**
  String get verifyCode;

  /// No description provided for @verifyLoginCode.
  ///
  /// In en, this message translates to:
  /// **'Verify Login Code'**
  String get verifyLoginCode;

  /// No description provided for @viewAllFoodItems.
  ///
  /// In en, this message translates to:
  /// **'View all food items'**
  String get viewAllFoodItems;

  /// No description provided for @wardrobeModule.
  ///
  /// In en, this message translates to:
  /// **'Wardrobe'**
  String get wardrobeModule;

  /// No description provided for @wardrobeHomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track what you own, what you\'re wearing, and what\'s on loan.'**
  String get wardrobeHomeSubtitle;

  /// No description provided for @wardrobeHomeStatusHeading.
  ///
  /// In en, this message translates to:
  /// **'Wardrobe overview'**
  String get wardrobeHomeStatusHeading;

  /// No description provided for @wardrobeHomeStatusBody.
  ///
  /// In en, this message translates to:
  /// **'This is your Wardrobe home. Use the quick actions and destinations below to get around — the full item, look, and calendar workflows arrive in upcoming phases.'**
  String get wardrobeHomeStatusBody;

  /// No description provided for @wardrobeReadOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'You have read-only access to Wardrobe in this group. Ask an owner for edit access.'**
  String get wardrobeReadOnlyNotice;

  /// No description provided for @wardrobeAddItemAction.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get wardrobeAddItemAction;

  /// No description provided for @wardrobeEditItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get wardrobeEditItemTitle;

  /// No description provided for @wardrobeItemDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get wardrobeItemDetailTitle;

  /// No description provided for @wardrobeTodayAction.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get wardrobeTodayAction;

  /// No description provided for @wardrobeLooksAction.
  ///
  /// In en, this message translates to:
  /// **'Looks'**
  String get wardrobeLooksAction;

  /// No description provided for @wardrobeLookDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Look'**
  String get wardrobeLookDetailTitle;

  /// No description provided for @wardrobeLookEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Look'**
  String get wardrobeLookEditTitle;

  /// No description provided for @wardrobeCalendarAction.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get wardrobeCalendarAction;

  /// No description provided for @wardrobeLendingAction.
  ///
  /// In en, this message translates to:
  /// **'Lending'**
  String get wardrobeLendingAction;

  /// No description provided for @wardrobeReportsAction.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get wardrobeReportsAction;

  /// No description provided for @wardrobeDestinationsHeading.
  ///
  /// In en, this message translates to:
  /// **'Browse Wardrobe'**
  String get wardrobeDestinationsHeading;

  /// No description provided for @wardrobeItemsDestinationLabel.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get wardrobeItemsDestinationLabel;

  /// No description provided for @wardrobeItemsDestinationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first item — full browsing arrives in a later phase.'**
  String get wardrobeItemsDestinationSubtitle;

  /// No description provided for @wardrobeLooksDestinationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan outfits from the items you own.'**
  String get wardrobeLooksDestinationSubtitle;

  /// No description provided for @wardrobeCalendarDestinationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See what you planned to wear, by day.'**
  String get wardrobeCalendarDestinationSubtitle;

  /// No description provided for @wardrobeLendingDestinationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track items you lent out or borrowed.'**
  String get wardrobeLendingDestinationSubtitle;

  /// No description provided for @wardrobeReportsDestinationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep, repair, sell, donate, replace, or buy — at a glance.'**
  String get wardrobeReportsDestinationSubtitle;

  /// No description provided for @warrantyAlertDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Warranty Alert Days'**
  String get warrantyAlertDaysLabel;

  /// No description provided for @warrantyExpiresLabel.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get warrantyExpiresLabel;

  /// No description provided for @warrantySection.
  ///
  /// In en, this message translates to:
  /// **'Warranty'**
  String get warrantySection;

  /// No description provided for @wsConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get wsConnected;

  /// No description provided for @wsDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Connection lost. Data may be outdated.'**
  String get wsDisconnected;

  /// No description provided for @wsReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting...'**
  String get wsReconnecting;

  /// No description provided for @wsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get wsRetry;

  /// No description provided for @subTrackerBudgetEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Set a monthly limit for each currency you use.'**
  String get subTrackerBudgetEmptyBody;

  /// No description provided for @subTrackerBudgetsError.
  ///
  /// In en, this message translates to:
  /// **'Budgets could not be loaded. Try again.'**
  String get subTrackerBudgetsError;

  /// No description provided for @subTrackerBudgetSpentOf.
  ///
  /// In en, this message translates to:
  /// **'{spent} spent of {limit}'**
  String subTrackerBudgetSpentOf(String spent, String limit);

  /// No description provided for @subTrackerGeneralInfoDescription.
  ///
  /// In en, this message translates to:
  /// **'Name the subscription and choose the category used for reporting.'**
  String get subTrackerGeneralInfoDescription;

  /// No description provided for @subTrackerBillingDetailsDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the recurring amount, currency, cycle, and next billing date.'**
  String get subTrackerBillingDetailsDescription;

  /// No description provided for @subTrackerAdditionalInfoDescription.
  ///
  /// In en, this message translates to:
  /// **'Add optional notes that help identify this subscription.'**
  String get subTrackerAdditionalInfoDescription;

  /// No description provided for @subTrackerSelectNextBillingDate.
  ///
  /// In en, this message translates to:
  /// **'Select next billing date'**
  String get subTrackerSelectNextBillingDate;

  /// No description provided for @subTrackerMutationError.
  ///
  /// In en, this message translates to:
  /// **'The change could not be saved. Try again.'**
  String get subTrackerMutationError;

  /// No description provided for @subTrackerYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get subTrackerYes;

  /// No description provided for @subTrackerNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get subTrackerNo;

  /// No description provided for @subTrackerViewList.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get subTrackerViewList;

  /// No description provided for @subTrackerViewGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get subTrackerViewGrid;

  /// No description provided for @subTrackerViewTable.
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get subTrackerViewTable;

  /// No description provided for @subTrackerCustomDateRange.
  ///
  /// In en, this message translates to:
  /// **'Custom date range'**
  String get subTrackerCustomDateRange;

  /// No description provided for @subTrackerSelectStartDate.
  ///
  /// In en, this message translates to:
  /// **'Select start date'**
  String get subTrackerSelectStartDate;

  /// No description provided for @subTrackerSelectEndDate.
  ///
  /// In en, this message translates to:
  /// **'Select end date'**
  String get subTrackerSelectEndDate;

  /// No description provided for @subTrackerInvalidDateRange.
  ///
  /// In en, this message translates to:
  /// **'The end date must be on or after the start date.'**
  String get subTrackerInvalidDateRange;

  /// No description provided for @subTrackerApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get subTrackerApplyFilters;

  /// No description provided for @subTrackerPauseDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a resume date or turn off the date option.'**
  String get subTrackerPauseDateRequired;

  /// No description provided for @subTrackerImportPathUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This platform cannot provide a file path for importing. Try the desktop or mobile app.'**
  String get subTrackerImportPathUnavailable;

  /// No description provided for @subTrackerImportPreviewError.
  ///
  /// In en, this message translates to:
  /// **'The CSV preview could not be created. Check the file and try again.'**
  String get subTrackerImportPreviewError;

  /// No description provided for @subTrackerImportPreviewIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The preview does not contain every row, so it cannot be imported safely.'**
  String get subTrackerImportPreviewIncomplete;

  /// No description provided for @subTrackerImportMappingIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Every row must map a valid name, category, positive amount, currency, billing cycle, next billing date, and start date.'**
  String get subTrackerImportMappingIncomplete;

  /// No description provided for @subTrackerImportCommitError.
  ///
  /// In en, this message translates to:
  /// **'The subscriptions could not be imported. No successful result was confirmed.'**
  String get subTrackerImportCommitError;

  /// No description provided for @subTrackerImportDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a CSV file up to 5 MB, review every detected column, then import.'**
  String get subTrackerImportDescription;

  /// No description provided for @subTrackerImportUnmapped.
  ///
  /// In en, this message translates to:
  /// **'Not mapped'**
  String get subTrackerImportUnmapped;

  /// No description provided for @subTrackerImportRows.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No rows detected} =1{1 row detected} other{{count} rows detected}}'**
  String subTrackerImportRows(int count);

  /// No description provided for @subTrackerImportResult.
  ///
  /// In en, this message translates to:
  /// **'{created, plural, =0{No subscriptions imported} =1{1 subscription imported} other{{created} subscriptions imported}}. {failed, plural, =0{No rows failed} =1{1 row failed} other{{failed} rows failed}}.'**
  String subTrackerImportResult(int created, int failed);

  /// No description provided for @subTrackerBillingCycleSemantics.
  ///
  /// In en, this message translates to:
  /// **'Billing cycle: {cycle}'**
  String subTrackerBillingCycleSemantics(String cycle);

  /// No description provided for @subTrackerApplyColumns.
  ///
  /// In en, this message translates to:
  /// **'Apply columns'**
  String get subTrackerApplyColumns;

  /// No description provided for @subTrackerCategorySpendSemantics.
  ///
  /// In en, this message translates to:
  /// **'{category}: {amount} per month'**
  String subTrackerCategorySpendSemantics(String category, String amount);

  /// No description provided for @subTrackerDocumentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents attached'**
  String get subTrackerDocumentsEmpty;

  /// No description provided for @subTrackerDocumentsError.
  ///
  /// In en, this message translates to:
  /// **'Documents could not be loaded.'**
  String get subTrackerDocumentsError;

  /// No description provided for @subTrackerExportReady.
  ///
  /// In en, this message translates to:
  /// **'{filename} is ready to share.'**
  String subTrackerExportReady(String filename);

  /// No description provided for @adminAddSupportLink.
  ///
  /// In en, this message translates to:
  /// **'Add link'**
  String get adminAddSupportLink;

  /// No description provided for @adminAuthCallbackUrl.
  ///
  /// In en, this message translates to:
  /// **'Callback URL'**
  String get adminAuthCallbackUrl;

  /// No description provided for @adminAuthClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get adminAuthClientId;

  /// No description provided for @adminAuthClientSecret.
  ///
  /// In en, this message translates to:
  /// **'Client secret'**
  String get adminAuthClientSecret;

  /// No description provided for @adminAuthProviderName.
  ///
  /// In en, this message translates to:
  /// **'Provider name'**
  String get adminAuthProviderName;

  /// No description provided for @adminBackupCronExpression.
  ///
  /// In en, this message translates to:
  /// **'Cron expression'**
  String get adminBackupCronExpression;

  /// No description provided for @adminBackupCronHint.
  ///
  /// In en, this message translates to:
  /// **'For example, 0 2 * * *'**
  String get adminBackupCronHint;

  /// No description provided for @adminBackupExportConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Export all instance data to a backup file?'**
  String get adminBackupExportConfirmBody;

  /// No description provided for @adminBackupScheduleLabel.
  ///
  /// In en, this message translates to:
  /// **'Schedule name'**
  String get adminBackupScheduleLabel;

  /// No description provided for @adminBackupStrategyMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get adminBackupStrategyMerge;

  /// No description provided for @adminBackupStrategyReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get adminBackupStrategyReplace;

  /// No description provided for @adminBrandingIdentityDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the public name shown for this Hoomi instance.'**
  String get adminBrandingIdentityDescription;

  /// No description provided for @adminBrandingIdentitySection.
  ///
  /// In en, this message translates to:
  /// **'App identity'**
  String get adminBrandingIdentitySection;

  /// No description provided for @adminBrandingLinksDescription.
  ///
  /// In en, this message translates to:
  /// **'Provide secure links for support and privacy information.'**
  String get adminBrandingLinksDescription;

  /// No description provided for @adminBrandingLoadError.
  ///
  /// In en, this message translates to:
  /// **'Branding settings could not be loaded.'**
  String get adminBrandingLoadError;

  /// No description provided for @adminBrandingLogoDescription.
  ///
  /// In en, this message translates to:
  /// **'Upload the image used to identify this instance.'**
  String get adminBrandingLogoDescription;

  /// No description provided for @adminBrandingLogoSection.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get adminBrandingLogoSection;

  /// No description provided for @adminCollectionMemberCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No members} =1{1 member} other{{count} members}}'**
  String adminCollectionMemberCount(int count);

  /// No description provided for @adminCollectionMembersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No members in this collection.'**
  String get adminCollectionMembersEmpty;

  /// No description provided for @adminCollectionMembersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Collection members could not be loaded.'**
  String get adminCollectionMembersLoadError;

  /// No description provided for @adminCollectionsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Collections could not be loaded.'**
  String get adminCollectionsLoadError;

  /// No description provided for @adminDefaultCurrency.
  ///
  /// In en, this message translates to:
  /// **'Default currency'**
  String get adminDefaultCurrency;

  /// No description provided for @adminDefaultCurrencyHint.
  ///
  /// In en, this message translates to:
  /// **'USD'**
  String get adminDefaultCurrencyHint;

  /// No description provided for @adminDefaultTimezone.
  ///
  /// In en, this message translates to:
  /// **'Default time zone'**
  String get adminDefaultTimezone;

  /// No description provided for @adminDefaultTimezoneHint.
  ///
  /// In en, this message translates to:
  /// **'UTC'**
  String get adminDefaultTimezoneHint;

  /// No description provided for @adminDeleteLogoBody.
  ///
  /// In en, this message translates to:
  /// **'The current instance logo will be removed.'**
  String get adminDeleteLogoBody;

  /// No description provided for @adminDeleteLogoTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete logo?'**
  String get adminDeleteLogoTitle;

  /// No description provided for @adminDocumentationUrl.
  ///
  /// In en, this message translates to:
  /// **'Documentation URL'**
  String get adminDocumentationUrl;

  /// No description provided for @adminGracePeriodHours.
  ///
  /// In en, this message translates to:
  /// **'Grace period in hours'**
  String get adminGracePeriodHours;

  /// No description provided for @adminHelpLinksSection.
  ///
  /// In en, this message translates to:
  /// **'Help links'**
  String get adminHelpLinksSection;

  /// No description provided for @adminInstanceFeaturesSection.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get adminInstanceFeaturesSection;

  /// No description provided for @adminInstanceLimitsSection.
  ///
  /// In en, this message translates to:
  /// **'Limits'**
  String get adminInstanceLimitsSection;

  /// No description provided for @adminInstanceLocalizationSection.
  ///
  /// In en, this message translates to:
  /// **'Localization'**
  String get adminInstanceLocalizationSection;

  /// No description provided for @adminInstanceRegistrationSection.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get adminInstanceRegistrationSection;

  /// No description provided for @adminInstanceSettingsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Instance settings could not be loaded.'**
  String get adminInstanceSettingsLoadError;

  /// No description provided for @adminInstanceSettingsSaveError.
  ///
  /// In en, this message translates to:
  /// **'Instance settings could not be saved.'**
  String get adminInstanceSettingsSaveError;

  /// No description provided for @adminInstanceSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Instance settings saved.'**
  String get adminInstanceSettingsSaved;

  /// No description provided for @adminInstanceSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Instance settings'**
  String get adminInstanceSettingsTitle;

  /// No description provided for @adminInviteOnly.
  ///
  /// In en, this message translates to:
  /// **'Invite only'**
  String get adminInviteOnly;

  /// No description provided for @adminLandingPageEnabled.
  ///
  /// In en, this message translates to:
  /// **'Landing page enabled'**
  String get adminLandingPageEnabled;

  /// No description provided for @adminLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get adminLinkLabel;

  /// No description provided for @adminLinkUrl.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get adminLinkUrl;

  /// No description provided for @adminMaxCollectionsPerUser.
  ///
  /// In en, this message translates to:
  /// **'Maximum collections per user'**
  String get adminMaxCollectionsPerUser;

  /// No description provided for @adminMaxMembersPerCollection.
  ///
  /// In en, this message translates to:
  /// **'Maximum members per collection'**
  String get adminMaxMembersPerCollection;

  /// No description provided for @adminMcpAccessSettings.
  ///
  /// In en, this message translates to:
  /// **'MCP access settings'**
  String get adminMcpAccessSettings;

  /// No description provided for @adminMcpAccessSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Configure the server-provided MCP options for this instance.'**
  String get adminMcpAccessSettingsDescription;

  /// No description provided for @adminMcpConfigurationTitle.
  ///
  /// In en, this message translates to:
  /// **'MCP configuration'**
  String get adminMcpConfigurationTitle;

  /// No description provided for @adminMemberEmailRole.
  ///
  /// In en, this message translates to:
  /// **'{email} · {role}'**
  String adminMemberEmailRole(String email, String role);

  /// No description provided for @adminNoConfigurableSettings.
  ///
  /// In en, this message translates to:
  /// **'No configurable settings are available.'**
  String get adminNoConfigurableSettings;

  /// No description provided for @adminOwnerRoleManagementEnabled.
  ///
  /// In en, this message translates to:
  /// **'Owner role management enabled'**
  String get adminOwnerRoleManagementEnabled;

  /// No description provided for @adminRegistrationEnabled.
  ///
  /// In en, this message translates to:
  /// **'Registration enabled'**
  String get adminRegistrationEnabled;

  /// No description provided for @adminRemoveMemberAction.
  ///
  /// In en, this message translates to:
  /// **'Remove member'**
  String get adminRemoveMemberAction;

  /// No description provided for @adminRemoveMemberBody.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from this collection?'**
  String adminRemoveMemberBody(String name);

  /// No description provided for @adminRemoveMemberTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove member?'**
  String get adminRemoveMemberTitle;

  /// No description provided for @adminRemoveSupportLink.
  ///
  /// In en, this message translates to:
  /// **'Remove link'**
  String get adminRemoveSupportLink;

  /// No description provided for @adminReportBugUrl.
  ///
  /// In en, this message translates to:
  /// **'Report bug URL'**
  String get adminReportBugUrl;

  /// No description provided for @adminRequestFeatureUrl.
  ///
  /// In en, this message translates to:
  /// **'Request feature URL'**
  String get adminRequestFeatureUrl;

  /// No description provided for @adminRequireTwoFactor.
  ///
  /// In en, this message translates to:
  /// **'Require two-factor authentication'**
  String get adminRequireTwoFactor;

  /// No description provided for @adminSelfSelectFreeTier.
  ///
  /// In en, this message translates to:
  /// **'Allow users to select the free tier'**
  String get adminSelfSelectFreeTier;

  /// No description provided for @adminStorageLimit.
  ///
  /// In en, this message translates to:
  /// **'Storage limit'**
  String get adminStorageLimit;

  /// No description provided for @adminSubscriptionsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions enabled'**
  String get adminSubscriptionsEnabled;

  /// No description provided for @adminSupportIconCoffee.
  ///
  /// In en, this message translates to:
  /// **'Coffee'**
  String get adminSupportIconCoffee;

  /// No description provided for @adminSupportIconHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart'**
  String get adminSupportIconHeart;

  /// No description provided for @adminSupportIconLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get adminSupportIconLink;

  /// No description provided for @adminSupportIconStar.
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get adminSupportIconStar;

  /// No description provided for @adminSupportLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'Support links'**
  String get adminSupportLinksTitle;

  /// No description provided for @adminTierLimitsHint.
  ///
  /// In en, this message translates to:
  /// **'Example: itemLimit 100, memberLimit 5'**
  String get adminTierLimitsHint;

  /// No description provided for @adminTierLimitsJsonError.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON. Check the entered limits.'**
  String get adminTierLimitsJsonError;

  /// No description provided for @adminTierLimitsObjectError.
  ///
  /// In en, this message translates to:
  /// **'Limits must be a JSON object.'**
  String get adminTierLimitsObjectError;

  /// No description provided for @adminTiersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Subscription tiers could not be loaded.'**
  String get adminTiersLoadError;

  /// No description provided for @adminUnblockOptionalReason.
  ///
  /// In en, this message translates to:
  /// **'Optional reason'**
  String get adminUnblockOptionalReason;

  /// No description provided for @adminUserSubscriptionsLoadError.
  ///
  /// In en, this message translates to:
  /// **'User subscriptions could not be loaded.'**
  String get adminUserSubscriptionsLoadError;

  /// No description provided for @adminUsersSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No users selected} =1{1 user selected} other{{count} users selected}}'**
  String adminUsersSelected(int count);

  /// No description provided for @apiKeyCreatedMetadata.
  ///
  /// In en, this message translates to:
  /// **'Created {date} · {lastUsed}'**
  String apiKeyCreatedMetadata(String date, String lastUsed);

  /// No description provided for @appearanceGeneralSection.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get appearanceGeneralSection;

  /// No description provided for @comingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'This feature is coming in a future update.'**
  String get comingSoonMessage;

  /// No description provided for @copyLinkTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLinkTooltip;

  /// No description provided for @createdOn.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String createdOn(String date);

  /// No description provided for @deleteInvitationAction.
  ///
  /// In en, this message translates to:
  /// **'Delete invitation'**
  String get deleteInvitationAction;

  /// No description provided for @deleteInvitationBody.
  ///
  /// In en, this message translates to:
  /// **'This invitation link will stop working immediately.'**
  String get deleteInvitationBody;

  /// No description provided for @deleteInvitationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete invitation?'**
  String get deleteInvitationTitle;

  /// No description provided for @deleteInvitationTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete invitation'**
  String get deleteInvitationTooltip;

  /// No description provided for @editProfileSectionDescription.
  ///
  /// In en, this message translates to:
  /// **'Update the name and email address associated with your account.'**
  String get editProfileSectionDescription;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed. Try again.'**
  String get exportFailed;

  /// No description provided for @invalidEmailError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmailError;

  /// No description provided for @invitationLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Invitation link'**
  String get invitationLinkLabel;

  /// No description provided for @inviteRoleDefault.
  ///
  /// In en, this message translates to:
  /// **'Use the default role'**
  String get inviteRoleDefault;

  /// No description provided for @inviteRoleEditor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get inviteRoleEditor;

  /// No description provided for @inviteRoleOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get inviteRoleOwner;

  /// No description provided for @inviteRoleViewer.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get inviteRoleViewer;

  /// No description provided for @invitesEmptyAction.
  ///
  /// In en, this message translates to:
  /// **'Create an invitation to add someone.'**
  String get invitesEmptyAction;

  /// No description provided for @invitesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Invitations could not be loaded.'**
  String get invitesLoadError;

  /// No description provided for @mcpConfigSaveError.
  ///
  /// In en, this message translates to:
  /// **'MCP configuration could not be saved.'**
  String get mcpConfigSaveError;

  /// No description provided for @memberDefaultRole.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get memberDefaultRole;

  /// No description provided for @nonNegativeIntegerError.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number that is zero or greater.'**
  String get nonNegativeIntegerError;

  /// No description provided for @nonNegativeNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter a number that is zero or greater.'**
  String get nonNegativeNumberError;

  /// No description provided for @notificationLogAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get notificationLogAllStatuses;

  /// No description provided for @notificationLogAllTopics.
  ///
  /// In en, this message translates to:
  /// **'All topics'**
  String get notificationLogAllTopics;

  /// No description provided for @notificationLogClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get notificationLogClearAll;

  /// No description provided for @notificationLogClearBody.
  ///
  /// In en, this message translates to:
  /// **'All notification history will be permanently deleted. This cannot be undone.'**
  String get notificationLogClearBody;

  /// No description provided for @notificationLogClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get notificationLogClearHistory;

  /// No description provided for @notificationLogClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear notification history?'**
  String get notificationLogClearTitle;

  /// No description provided for @notificationLogDeliveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Delivery failed. Technical details are available in secure diagnostics.'**
  String get notificationLogDeliveryFailed;

  /// No description provided for @notificationLogEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notification history'**
  String get notificationLogEmpty;

  /// No description provided for @notificationLogEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Notifications sent to your configured notifiers will appear here.'**
  String get notificationLogEmptyBody;

  /// No description provided for @notificationLogFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get notificationLogFailed;

  /// No description provided for @notificationLogLoadError.
  ///
  /// In en, this message translates to:
  /// **'Notification history could not be loaded.'**
  String get notificationLogLoadError;

  /// No description provided for @notificationLogNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching entries'**
  String get notificationLogNoMatches;

  /// No description provided for @notificationLogNoMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different topic or status filter.'**
  String get notificationLogNoMatchesBody;

  /// No description provided for @notificationLogRetryError.
  ///
  /// In en, this message translates to:
  /// **'Failed notifications could not be retried.'**
  String get notificationLogRetryError;

  /// No description provided for @notificationLogSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get notificationLogSent;

  /// No description provided for @notifierAppToken.
  ///
  /// In en, this message translates to:
  /// **'App token'**
  String get notifierAppToken;

  /// No description provided for @notifierBotToken.
  ///
  /// In en, this message translates to:
  /// **'Bot token'**
  String get notifierBotToken;

  /// No description provided for @notifierChannelId.
  ///
  /// In en, this message translates to:
  /// **'Channel ID'**
  String get notifierChannelId;

  /// No description provided for @notifierChatId.
  ///
  /// In en, this message translates to:
  /// **'Chat ID'**
  String get notifierChatId;

  /// No description provided for @notifierChatIdHelp.
  ///
  /// In en, this message translates to:
  /// **'User, group, or channel'**
  String get notifierChatIdHelp;

  /// No description provided for @notifierDiscordTokenHelp.
  ///
  /// In en, this message translates to:
  /// **'Copy this value from the Discord webhook URL.'**
  String get notifierDiscordTokenHelp;

  /// No description provided for @notifierGenericUrlHelp.
  ///
  /// In en, this message translates to:
  /// **'Use the full Shoutrrr URL for your endpoint.'**
  String get notifierGenericUrlHelp;

  /// No description provided for @notifierHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get notifierHost;

  /// No description provided for @notifierHostHelp.
  ///
  /// In en, this message translates to:
  /// **'For example, gotify.example.com'**
  String get notifierHostHelp;

  /// No description provided for @notifierSlackWebhookHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste the complete Slack webhook URL.'**
  String get notifierSlackWebhookHelp;

  /// No description provided for @notifierSlackWebhookUrl.
  ///
  /// In en, this message translates to:
  /// **'Slack webhook URL'**
  String get notifierSlackWebhookUrl;

  /// No description provided for @notifierTelegramTokenHelp.
  ///
  /// In en, this message translates to:
  /// **'Copy this value from BotFather.'**
  String get notifierTelegramTokenHelp;

  /// No description provided for @notifierType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get notifierType;

  /// No description provided for @notifierTypeDiscord.
  ///
  /// In en, this message translates to:
  /// **'Discord'**
  String get notifierTypeDiscord;

  /// No description provided for @notifierTypeGeneric.
  ///
  /// In en, this message translates to:
  /// **'Generic'**
  String get notifierTypeGeneric;

  /// No description provided for @notifierTypeGotify.
  ///
  /// In en, this message translates to:
  /// **'Gotify'**
  String get notifierTypeGotify;

  /// No description provided for @notifierTypeSlack.
  ///
  /// In en, this message translates to:
  /// **'Slack'**
  String get notifierTypeSlack;

  /// No description provided for @notifierTypeTelegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get notifierTypeTelegram;

  /// No description provided for @notifierWebhookToken.
  ///
  /// In en, this message translates to:
  /// **'Webhook token'**
  String get notifierWebhookToken;

  /// No description provided for @requiredFieldError.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get requiredFieldError;

  /// No description provided for @roleDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete role'**
  String get roleDeleteAction;

  /// No description provided for @roleDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The role {name} will be permanently deleted.'**
  String roleDeleteBody(String name);

  /// No description provided for @roleDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete role?'**
  String get roleDeleteTitle;

  /// No description provided for @roleDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete role'**
  String get roleDeleteTooltip;

  /// No description provided for @roleEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit role'**
  String get roleEditTooltip;

  /// No description provided for @roleMemberCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No members} =1{1 member} other{{count} members}}'**
  String roleMemberCount(int count);

  /// No description provided for @roleSystemLabel.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get roleSystemLabel;

  /// No description provided for @securityRevokeSessionBody.
  ///
  /// In en, this message translates to:
  /// **'This device will be signed out of your account.'**
  String get securityRevokeSessionBody;

  /// No description provided for @securityRevokeSessionDeviceBody.
  ///
  /// In en, this message translates to:
  /// **'This will sign out {device}.'**
  String securityRevokeSessionDeviceBody(String device);

  /// No description provided for @securityRevokeSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke session?'**
  String get securityRevokeSessionTitle;

  /// No description provided for @securityRevokeSessionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Revoke session'**
  String get securityRevokeSessionTooltip;

  /// No description provided for @securitySessionRevoked.
  ///
  /// In en, this message translates to:
  /// **'Session revoked.'**
  String get securitySessionRevoked;

  /// No description provided for @shareCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create share link'**
  String get shareCreateTitle;

  /// No description provided for @shareExpiresOn.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String shareExpiresOn(String date);

  /// No description provided for @shareExpiryHint.
  ///
  /// In en, this message translates to:
  /// **'Select an optional expiry date.'**
  String get shareExpiryHint;

  /// No description provided for @shareNoExpiry.
  ///
  /// In en, this message translates to:
  /// **'No expiry'**
  String get shareNoExpiry;

  /// No description provided for @shareRevokeAction.
  ///
  /// In en, this message translates to:
  /// **'Revoke share'**
  String get shareRevokeAction;

  /// No description provided for @shareRevokeBody.
  ///
  /// In en, this message translates to:
  /// **'Anyone using this link will immediately lose access.'**
  String get shareRevokeBody;

  /// No description provided for @shareRevokeTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke share link?'**
  String get shareRevokeTitle;

  /// No description provided for @shareRevokeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Revoke share'**
  String get shareRevokeTooltip;

  /// No description provided for @sharesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Share links could not be loaded.'**
  String get sharesLoadError;

  /// No description provided for @signOutConfirmationBody.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to access your account.'**
  String get signOutConfirmationBody;

  /// No description provided for @syncDiagnosticsSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review pending changes, attachments, and conflicts.'**
  String get syncDiagnosticsSettingsSubtitle;

  /// No description provided for @syncDiagnosticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync diagnostics'**
  String get syncDiagnosticsTitle;

  /// No description provided for @toolsBackupExportDescription.
  ///
  /// In en, this message translates to:
  /// **'Download all data as a backup file.'**
  String get toolsBackupExportDescription;

  /// No description provided for @toolsBackupImportDescription.
  ///
  /// In en, this message translates to:
  /// **'Restore data from a backup file.'**
  String get toolsBackupImportDescription;

  /// No description provided for @toolsCsvExport.
  ///
  /// In en, this message translates to:
  /// **'Export as CSV'**
  String get toolsCsvExport;

  /// No description provided for @toolsCsvExportDescription.
  ///
  /// In en, this message translates to:
  /// **'Download items as a spreadsheet.'**
  String get toolsCsvExportDescription;

  /// No description provided for @toolsCsvImport.
  ///
  /// In en, this message translates to:
  /// **'Import from CSV'**
  String get toolsCsvImport;

  /// No description provided for @toolsCsvImportDescription.
  ///
  /// In en, this message translates to:
  /// **'Upload a CSV file to add items.'**
  String get toolsCsvImportDescription;

  /// No description provided for @toolsUtilityEnsureImportReferences.
  ///
  /// In en, this message translates to:
  /// **'Ensure import references'**
  String get toolsUtilityEnsureImportReferences;

  /// No description provided for @toolsUtilityEnsureImportReferencesDescription.
  ///
  /// In en, this message translates to:
  /// **'Backfill missing import source identifiers.'**
  String get toolsUtilityEnsureImportReferencesDescription;

  /// No description provided for @validHttpsUrlError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid HTTP or HTTPS URL.'**
  String get validHttpsUrlError;

  /// No description provided for @syncDiagnosticsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get syncDiagnosticsRefresh;

  /// No description provided for @syncDiagnosticsOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get syncDiagnosticsOnline;

  /// No description provided for @syncDiagnosticsOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get syncDiagnosticsOffline;

  /// No description provided for @syncDiagnosticsIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get syncDiagnosticsIdle;

  /// No description provided for @syncDiagnosticsPushing.
  ///
  /// In en, this message translates to:
  /// **'Pushing changes'**
  String get syncDiagnosticsPushing;

  /// No description provided for @syncDiagnosticsPulling.
  ///
  /// In en, this message translates to:
  /// **'Pulling updates'**
  String get syncDiagnosticsPulling;

  /// No description provided for @syncDiagnosticsError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get syncDiagnosticsError;

  /// No description provided for @syncDiagnosticsLastSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Last successful sync'**
  String get syncDiagnosticsLastSuccessful;

  /// No description provided for @syncDiagnosticsNotSyncedYet.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syncDiagnosticsNotSyncedYet;

  /// No description provided for @syncDiagnosticsLastSynced.
  ///
  /// In en, this message translates to:
  /// **'Last synced {relativeTime}'**
  String syncDiagnosticsLastSynced(String relativeTime);

  /// No description provided for @syncDiagnosticsLastError.
  ///
  /// In en, this message translates to:
  /// **'Last error'**
  String get syncDiagnosticsLastError;

  /// No description provided for @syncDiagnosticsSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncDiagnosticsSyncNow;

  /// No description provided for @syncDiagnosticsRetryFailed.
  ///
  /// In en, this message translates to:
  /// **'Retry failed'**
  String get syncDiagnosticsRetryFailed;

  /// No description provided for @syncDiagnosticsConnectionLost.
  ///
  /// In en, this message translates to:
  /// **'Connection lost. We’ll retry automatically.'**
  String get syncDiagnosticsConnectionLost;

  /// No description provided for @syncDiagnosticsServerRejected.
  ///
  /// In en, this message translates to:
  /// **'The server rejected the change. We’ll retry automatically.'**
  String get syncDiagnosticsServerRejected;

  /// No description provided for @syncDiagnosticsRetryNextCycle.
  ///
  /// In en, this message translates to:
  /// **'Sync will retry on the next cycle.'**
  String get syncDiagnosticsRetryNextCycle;

  /// No description provided for @syncDiagnosticsGenericError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t sync just now. Use Sync now to try again.'**
  String get syncDiagnosticsGenericError;

  /// No description provided for @syncDiagnosticsChanges.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get syncDiagnosticsChanges;

  /// No description provided for @syncDiagnosticsChangesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No changes are waiting to sync.'**
  String get syncDiagnosticsChangesEmpty;

  /// No description provided for @syncDiagnosticsAttachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get syncDiagnosticsAttachments;

  /// No description provided for @syncDiagnosticsAttachmentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No attachments are waiting to upload.'**
  String get syncDiagnosticsAttachmentsEmpty;

  /// No description provided for @syncDiagnosticsConflicts.
  ///
  /// In en, this message translates to:
  /// **'Conflicts'**
  String get syncDiagnosticsConflicts;

  /// No description provided for @syncDiagnosticsConflictsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conflicts need review.'**
  String get syncDiagnosticsConflictsEmpty;

  /// No description provided for @syncDiagnosticsModules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get syncDiagnosticsModules;

  /// No description provided for @syncDiagnosticsModulesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No cached data yet.'**
  String get syncDiagnosticsModulesEmpty;

  /// No description provided for @syncDiagnosticsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get syncDiagnosticsRetry;

  /// No description provided for @syncDiagnosticsMarkReviewed.
  ///
  /// In en, this message translates to:
  /// **'Mark as reviewed'**
  String get syncDiagnosticsMarkReviewed;

  /// No description provided for @syncDiagnosticsAttachmentsUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading {completed} of {total} attachments'**
  String syncDiagnosticsAttachmentsUploading(int completed, int total);

  /// No description provided for @syncDiagnosticsAttachmentsWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No attachments waiting} =1{1 attachment waiting} other{{count} attachments waiting}}'**
  String syncDiagnosticsAttachmentsWaiting(int count);

  /// No description provided for @syncDiagnosticsAttachmentsFailed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No failed attachments} =1{1 attachment failed} other{{count} attachments failed}}'**
  String syncDiagnosticsAttachmentsFailed(int count);

  /// No description provided for @syncDiagnosticsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get syncDiagnosticsCreate;

  /// No description provided for @syncDiagnosticsUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get syncDiagnosticsUpdate;

  /// No description provided for @syncDiagnosticsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get syncDiagnosticsDelete;

  /// No description provided for @syncDiagnosticsMutation.
  ///
  /// In en, this message translates to:
  /// **'{operation} {entity}'**
  String syncDiagnosticsMutation(String operation, String entity);

  /// No description provided for @syncDiagnosticsQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued {relativeTime}'**
  String syncDiagnosticsQueued(String relativeTime);

  /// No description provided for @syncDiagnosticsFailedAttempts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Failed before the first retry} =1{Failed after 1 attempt} other{Failed after {count} attempts}}'**
  String syncDiagnosticsFailedAttempts(int count);

  /// No description provided for @syncDiagnosticsConflictResolved.
  ///
  /// In en, this message translates to:
  /// **'{entity} conflict resolved ({kind})'**
  String syncDiagnosticsConflictResolved(String entity, String kind);

  /// No description provided for @syncDiagnosticsConflictWinner.
  ///
  /// In en, this message translates to:
  /// **'Resolved {relativeTime} · {winner} won'**
  String syncDiagnosticsConflictWinner(String relativeTime, String winner);

  /// No description provided for @syncDiagnosticsEntityItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get syncDiagnosticsEntityItem;

  /// No description provided for @syncDiagnosticsEntitySpoolUse.
  ///
  /// In en, this message translates to:
  /// **'Spool use'**
  String get syncDiagnosticsEntitySpoolUse;

  /// No description provided for @syncDiagnosticsEntitySpoolWeight.
  ///
  /// In en, this message translates to:
  /// **'Spool weight'**
  String get syncDiagnosticsEntitySpoolWeight;

  /// No description provided for @syncDiagnosticsEntityMeterReading.
  ///
  /// In en, this message translates to:
  /// **'Meter reading'**
  String get syncDiagnosticsEntityMeterReading;

  /// No description provided for @syncDiagnosticsEntityMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get syncDiagnosticsEntityMaintenance;

  /// No description provided for @syncDiagnosticsEntityRecipe.
  ///
  /// In en, this message translates to:
  /// **'Recipe'**
  String get syncDiagnosticsEntityRecipe;

  /// No description provided for @syncDiagnosticsEntityTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get syncDiagnosticsEntityTemplate;

  /// No description provided for @syncDiagnosticsConflictServerNewer.
  ///
  /// In en, this message translates to:
  /// **'server newer'**
  String get syncDiagnosticsConflictServerNewer;

  /// No description provided for @syncDiagnosticsConflictLocalNewer.
  ///
  /// In en, this message translates to:
  /// **'local newer'**
  String get syncDiagnosticsConflictLocalNewer;

  /// No description provided for @syncDiagnosticsConflictServerRemoved.
  ///
  /// In en, this message translates to:
  /// **'server removed'**
  String get syncDiagnosticsConflictServerRemoved;

  /// No description provided for @syncDiagnosticsConflictLocalRemoved.
  ///
  /// In en, this message translates to:
  /// **'local removed'**
  String get syncDiagnosticsConflictLocalRemoved;

  /// No description provided for @syncDiagnosticsConflictMerged.
  ///
  /// In en, this message translates to:
  /// **'merged'**
  String get syncDiagnosticsConflictMerged;

  /// No description provided for @syncDiagnosticsJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get syncDiagnosticsJustNow;

  /// No description provided for @syncDiagnosticsMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute ago} other{{count} minutes ago}}'**
  String syncDiagnosticsMinutesAgo(int count);

  /// No description provided for @syncDiagnosticsHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour ago} other{{count} hours ago}}'**
  String syncDiagnosticsHoursAgo(int count);

  /// No description provided for @syncDiagnosticsDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String syncDiagnosticsDaysAgo(int count);

  /// No description provided for @notifierTestAction.
  ///
  /// In en, this message translates to:
  /// **'Test notifier'**
  String get notifierTestAction;

  /// No description provided for @notifierIsInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get notifierIsInactive;

  /// No description provided for @adminSupportIconGithub.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get adminSupportIconGithub;

  /// No description provided for @adminSupportIconPaypal.
  ///
  /// In en, this message translates to:
  /// **'PayPal'**
  String get adminSupportIconPaypal;

  /// No description provided for @adminAiSaveError.
  ///
  /// In en, this message translates to:
  /// **'The AI configuration could not be saved.'**
  String get adminAiSaveError;

  /// No description provided for @adminAiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review and update the server-provided AI and MCP options.'**
  String get adminAiSubtitle;

  /// No description provided for @adminAuthActionError.
  ///
  /// In en, this message translates to:
  /// **'The authentication provider change could not be completed.'**
  String get adminAuthActionError;

  /// No description provided for @adminAuthProviderMetadata.
  ///
  /// In en, this message translates to:
  /// **'{clientId} · {status}'**
  String adminAuthProviderMetadata(String clientId, String status);

  /// No description provided for @adminAuthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage the OIDC providers available for instance sign-in.'**
  String get adminAuthSubtitle;

  /// No description provided for @adminBackToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Back to dashboard'**
  String get adminBackToDashboard;

  /// No description provided for @adminBackupActionError.
  ///
  /// In en, this message translates to:
  /// **'The backup action could not be completed.'**
  String get adminBackupActionError;

  /// No description provided for @adminBackupFileMetadata.
  ///
  /// In en, this message translates to:
  /// **'{size} · {date}'**
  String adminBackupFileMetadata(String size, String date);

  /// No description provided for @adminBackupLoadError.
  ///
  /// In en, this message translates to:
  /// **'Backup files could not be loaded.'**
  String get adminBackupLoadError;

  /// No description provided for @adminBackupNoNextRun.
  ///
  /// In en, this message translates to:
  /// **'No next run scheduled'**
  String get adminBackupNoNextRun;

  /// No description provided for @adminBackupSchedulesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a schedule to create backups automatically.'**
  String get adminBackupSchedulesEmptyBody;

  /// No description provided for @adminBackupSchedulesEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No backup schedules'**
  String get adminBackupSchedulesEmptyHeading;

  /// No description provided for @adminBackupSchedulesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Backup schedules could not be loaded.'**
  String get adminBackupSchedulesLoadError;

  /// No description provided for @adminBackupSizeMegabytes.
  ///
  /// In en, this message translates to:
  /// **'{value} MB'**
  String adminBackupSizeMegabytes(String value);

  /// No description provided for @adminBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Export, restore, and schedule protected instance snapshots.'**
  String get adminBackupSubtitle;

  /// No description provided for @adminBrandingLogoReady.
  ///
  /// In en, this message translates to:
  /// **'The selected logo will be uploaded when you save.'**
  String get adminBrandingLogoReady;

  /// No description provided for @adminBrandingLogoSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Current instance logo'**
  String get adminBrandingLogoSemanticLabel;

  /// No description provided for @adminBrandingSaveError.
  ///
  /// In en, this message translates to:
  /// **'The branding settings could not be saved.'**
  String get adminBrandingSaveError;

  /// No description provided for @adminBrandingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Control the public identity, links, and logo for this instance.'**
  String get adminBrandingSubtitle;

  /// No description provided for @adminCollectionActionError.
  ///
  /// In en, this message translates to:
  /// **'The collection change could not be completed.'**
  String get adminCollectionActionError;

  /// No description provided for @adminCollectionMetadata.
  ///
  /// In en, this message translates to:
  /// **'{owner} · {members}'**
  String adminCollectionMetadata(String owner, String members);

  /// No description provided for @adminCollectionOwnerUnknown.
  ///
  /// In en, this message translates to:
  /// **'Owner unavailable'**
  String get adminCollectionOwnerUnknown;

  /// No description provided for @adminCollectionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review instance collections, membership, and data removal.'**
  String get adminCollectionsSubtitle;

  /// No description provided for @adminFileUploadUnavailable.
  ///
  /// In en, this message translates to:
  /// **'File upload is not available on this platform.'**
  String get adminFileUploadUnavailable;

  /// No description provided for @adminHelpLinksDescription.
  ///
  /// In en, this message translates to:
  /// **'Set the destinations used for documentation, bug reports, and feature requests.'**
  String get adminHelpLinksDescription;

  /// No description provided for @adminInstanceFeaturesDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose which instance-wide product capabilities are available.'**
  String get adminInstanceFeaturesDescription;

  /// No description provided for @adminInstanceLimitsDescription.
  ///
  /// In en, this message translates to:
  /// **'Set non-negative limits enforced for new and existing accounts.'**
  String get adminInstanceLimitsDescription;

  /// No description provided for @adminInstanceLocalizationDescription.
  ///
  /// In en, this message translates to:
  /// **'Set the default currency and time zone used by the instance.'**
  String get adminInstanceLocalizationDescription;

  /// No description provided for @adminInstanceRegistrationDescription.
  ///
  /// In en, this message translates to:
  /// **'Control who can register and which sign-in safeguards are required.'**
  String get adminInstanceRegistrationDescription;

  /// No description provided for @adminInstanceSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage registration, defaults, limits, and instance-wide capabilities.'**
  String get adminInstanceSettingsSubtitle;

  /// No description provided for @adminInstanceSubscriptionsDescription.
  ///
  /// In en, this message translates to:
  /// **'Enable subscriptions and set the account grace period.'**
  String get adminInstanceSubscriptionsDescription;

  /// No description provided for @adminLandingPageSaveError.
  ///
  /// In en, this message translates to:
  /// **'The landing page could not be saved.'**
  String get adminLandingPageSaveError;

  /// No description provided for @adminLandingPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Edit the public HTML shown before users sign in.'**
  String get adminLandingPageSubtitle;

  /// No description provided for @adminLinkIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get adminLinkIcon;

  /// No description provided for @adminMcpAccessLevelDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the highest operation level granted to MCP clients.'**
  String get adminMcpAccessLevelDescription;

  /// No description provided for @adminMcpAdminOperationsDescription.
  ///
  /// In en, this message translates to:
  /// **'Allow MCP clients to request instance administration operations.'**
  String get adminMcpAdminOperationsDescription;

  /// No description provided for @adminMcpConfigurationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Control runtime access for the instance MCP service.'**
  String get adminMcpConfigurationSubtitle;

  /// No description provided for @adminMcpRuntimeDescription.
  ///
  /// In en, this message translates to:
  /// **'Turn the instance MCP service on or off.'**
  String get adminMcpRuntimeDescription;

  /// No description provided for @adminMcpRuntimeSection.
  ///
  /// In en, this message translates to:
  /// **'MCP service'**
  String get adminMcpRuntimeSection;

  /// No description provided for @adminModuleActionError.
  ///
  /// In en, this message translates to:
  /// **'The module state could not be changed.'**
  String get adminModuleActionError;

  /// No description provided for @adminModulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Control which server modules are active for this instance.'**
  String get adminModulesSubtitle;

  /// No description provided for @adminRemoveMemberError.
  ///
  /// In en, this message translates to:
  /// **'The member could not be removed from the collection.'**
  String get adminRemoveMemberError;

  /// No description provided for @adminRoleEditor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get adminRoleEditor;

  /// No description provided for @adminRoleOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get adminRoleOwner;

  /// No description provided for @adminRoleViewer.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get adminRoleViewer;

  /// No description provided for @adminSubscriptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription tiers and assign them to users.'**
  String get adminSubscriptionsSubtitle;

  /// No description provided for @adminSupportLinksDescription.
  ///
  /// In en, this message translates to:
  /// **'Add the public support destinations displayed throughout the app.'**
  String get adminSupportLinksDescription;

  /// No description provided for @adminSupportLinksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No support links have been added.'**
  String get adminSupportLinksEmpty;

  /// No description provided for @adminSupportLinksLoadError.
  ///
  /// In en, this message translates to:
  /// **'Support links could not be loaded.'**
  String get adminSupportLinksLoadError;

  /// No description provided for @adminSupportLinksSaveError.
  ///
  /// In en, this message translates to:
  /// **'The support links could not be saved.'**
  String get adminSupportLinksSaveError;

  /// No description provided for @adminSupportLinksSaved.
  ///
  /// In en, this message translates to:
  /// **'Support links saved.'**
  String get adminSupportLinksSaved;

  /// No description provided for @adminSupportLinksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage help and support destinations for this instance.'**
  String get adminSupportLinksSubtitle;

  /// No description provided for @adminTierActionError.
  ///
  /// In en, this message translates to:
  /// **'The subscription tier change could not be completed.'**
  String get adminTierActionError;

  /// No description provided for @adminTierMonthlyPrice.
  ///
  /// In en, this message translates to:
  /// **'{price} per month'**
  String adminTierMonthlyPrice(String price);

  /// No description provided for @adminUnblockActionError.
  ///
  /// In en, this message translates to:
  /// **'The unblock request could not be completed.'**
  String get adminUnblockActionError;

  /// No description provided for @adminUnblockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review blocked-account requests and record a decision.'**
  String get adminUnblockSubtitle;

  /// No description provided for @adminUserActionError.
  ///
  /// In en, this message translates to:
  /// **'The user account change could not be completed.'**
  String get adminUserActionError;

  /// No description provided for @adminUserMetadata.
  ///
  /// In en, this message translates to:
  /// **'{email} · {role}'**
  String adminUserMetadata(String email, String role);

  /// No description provided for @adminUserSubscriptionActionError.
  ///
  /// In en, this message translates to:
  /// **'The user subscription change could not be completed.'**
  String get adminUserSubscriptionActionError;

  /// No description provided for @adminUsersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find users and manage their access and instance role.'**
  String get adminUsersSubtitle;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @profileEditDescription.
  ///
  /// In en, this message translates to:
  /// **'Update your display name and email address.'**
  String get profileEditDescription;

  /// No description provided for @profileSecurityDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage sign-in methods, sessions, and account security.'**
  String get profileSecurityDescription;

  /// No description provided for @profileAccountOverviewSemantics.
  ///
  /// In en, this message translates to:
  /// **'Account for {name}, {email}'**
  String profileAccountOverviewSemantics(String name, String email);

  /// No description provided for @securityPageDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage how you sign in, review account activity, and protect your data.'**
  String get securityPageDescription;

  /// No description provided for @securityAuthenticationSection.
  ///
  /// In en, this message translates to:
  /// **'Sign-in security'**
  String get securityAuthenticationSection;

  /// No description provided for @securityActivitySection.
  ///
  /// In en, this message translates to:
  /// **'Activity and account'**
  String get securityActivitySection;

  /// No description provided for @securityActionError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not complete that security action. Check the connection and try again.'**
  String get securityActionError;

  /// No description provided for @securitySessionsRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload sessions'**
  String get securitySessionsRetry;

  /// No description provided for @securityEventsRetry.
  ///
  /// In en, this message translates to:
  /// **'Reload events'**
  String get securityEventsRetry;

  /// No description provided for @securityEventLoginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Successful sign-in'**
  String get securityEventLoginSuccess;

  /// No description provided for @securityEventUnknown.
  ///
  /// In en, this message translates to:
  /// **'Security activity'**
  String get securityEventUnknown;

  /// No description provided for @securityPasskeyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Passkey management is not available in this app yet.'**
  String get securityPasskeyUnavailable;

  /// No description provided for @securityDeleteAccountEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Account email'**
  String get securityDeleteAccountEmailLabel;

  /// No description provided for @securityDeleteAccountError.
  ///
  /// In en, this message translates to:
  /// **'Hoomi could not delete your account. Your account and data were not changed.'**
  String get securityDeleteAccountError;

  /// No description provided for @securityDisableTotpTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove authenticator app?'**
  String get securityDisableTotpTitle;

  /// No description provided for @securityDisableTotpBody.
  ///
  /// In en, this message translates to:
  /// **'You will no longer be able to use authenticator codes to sign in. Make sure another sign-in method is available.'**
  String get securityDisableTotpBody;

  /// No description provided for @securityDisableTotpConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove authenticator'**
  String get securityDisableTotpConfirm;

  /// No description provided for @securityCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard.'**
  String get securityCopied;

  /// Form section title for basic details
  ///
  /// In en, this message translates to:
  /// **'Basic Details'**
  String get utilitiesMeterFormSectionBasicTitle;

  /// Form section description for basic details
  ///
  /// In en, this message translates to:
  /// **'Core information about this meter.'**
  String get utilitiesMeterFormSectionBasicDesc;

  /// Form section title for identification
  ///
  /// In en, this message translates to:
  /// **'Identification'**
  String get utilitiesMeterFormSectionIdTitle;

  /// Form section description for identification
  ///
  /// In en, this message translates to:
  /// **'Optional details to identify this specific meter.'**
  String get utilitiesMeterFormSectionIdDesc;

  /// Form section title for customization
  ///
  /// In en, this message translates to:
  /// **'Customization'**
  String get utilitiesMeterFormSectionCustomTitle;

  /// Form section description for customization
  ///
  /// In en, this message translates to:
  /// **'Appearance and personal notes.'**
  String get utilitiesMeterFormSectionCustomDesc;

  /// Dropdown label for the template selector at the top of the transaction form
  ///
  /// In en, this message translates to:
  /// **'Use template'**
  String get expensesFormTemplateSelector;

  /// Placeholder shown when no template is selected
  ///
  /// In en, this message translates to:
  /// **'Start from a template'**
  String get expensesFormTemplateNone;

  /// Placeholder shown when no source account is selected
  ///
  /// In en, this message translates to:
  /// **'Choose an account'**
  String get expensesFormAccountNone;

  /// Placeholder for the no-category option
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get expensesFormCategoryNone;

  /// Label for the destination account dropdown on transfer transactions
  ///
  /// In en, this message translates to:
  /// **'Destination account'**
  String get expensesFormDestAccountLabel;

  /// Label for the destination amount field on cross-currency transfers
  ///
  /// In en, this message translates to:
  /// **'Destination amount'**
  String get expensesFormDestAmountLabel;

  /// Label for the date/time picker on the transaction form
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get expensesFormDateTimeLabel;

  /// Label for the time picker step
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get expensesFormTimeLabel;

  /// Label for the tags section
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get expensesFormTagsLabel;

  /// Button to open the tag picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get expensesFormTagsAddAction;

  /// Placeholder shown when no tags are selected
  ///
  /// In en, this message translates to:
  /// **'No tags assigned'**
  String get expensesFormTagsEmpty;

  /// No description provided for @expensesFormLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get expensesFormLocationTitle;

  /// Badge shown next to a populated lat/lng pair
  ///
  /// In en, this message translates to:
  /// **'Location set'**
  String get expensesFormLocationSet;

  /// Label for the latitude input
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get expensesFormLocationLatitudeLabel;

  /// Label for the longitude input
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get expensesFormLocationLongitudeLabel;

  /// Label for the location name input
  ///
  /// In en, this message translates to:
  /// **'Location name'**
  String get expensesFormLocationNameLabel;

  /// Tooltip for the button that clears the lat/lng
  ///
  /// In en, this message translates to:
  /// **'Clear location'**
  String get expensesFormLocationClear;

  /// Character counter for the comment field
  ///
  /// In en, this message translates to:
  /// **'{count}/1000'**
  String expensesFormCommentCounter(int count);

  /// Toggle to enable split-transaction mode
  ///
  /// In en, this message translates to:
  /// **'Split transaction'**
  String get expensesFormSplitToggle;

  /// Button to add a split line
  ///
  /// In en, this message translates to:
  /// **'Add split'**
  String get expensesFormSplitAddLine;

  /// Button to remove a split line
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get expensesFormSplitRemove;

  /// Label for the remaining-amount badge in the split editor
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get expensesFormSplitRemaining;

  /// Warning when split lines do not sum to the parent amount
  ///
  /// In en, this message translates to:
  /// **'Split amounts must equal the total amount'**
  String get expensesFormSplitInvalidSum;

  /// Toast after save when some queued pictures failed to upload
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No pictures uploaded.} =1{1 picture could not be uploaded.} other{{count} pictures could not be uploaded.}}'**
  String expensesFormPicturesQueueUploadError(int count);

  /// Submit-bar button that saves the current transaction and resets the form for the next entry
  ///
  /// In en, this message translates to:
  /// **'Save and add another'**
  String get expensesFormSaveAndAddAnother;

  /// Validation error when the selected account is not a leaf account
  ///
  /// In en, this message translates to:
  /// **'Choose a valid transaction account.'**
  String get expensesFormErrorAccountInvalid;

  /// Validation error when source and destination accounts match
  ///
  /// In en, this message translates to:
  /// **'Destination account must be different from the source account.'**
  String get expensesFormErrorDestAccountSame;

  /// Validation error when destination amount is missing or non-positive on cross-currency transfers
  ///
  /// In en, this message translates to:
  /// **'Enter the destination amount for the receiving currency.'**
  String get expensesFormErrorDestAmountInvalid;

  /// Validation error when the date/time is missing or unparseable
  ///
  /// In en, this message translates to:
  /// **'Choose a valid transaction date and time.'**
  String get expensesFormErrorDateInvalid;

  /// No description provided for @expensesCategoryTypeBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get expensesCategoryTypeBoth;

  /// No description provided for @expensesCategoryTypeIncome.
  ///
  /// In en, this message translates to:
  /// **'Income only'**
  String get expensesCategoryTypeIncome;

  /// No description provided for @expensesCategoryTypeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense only'**
  String get expensesCategoryTypeExpense;

  /// No description provided for @expensesCategoryTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Applies to'**
  String get expensesCategoryTypeLabel;

  /// No description provided for @expensesFormTagsAddNew.
  ///
  /// In en, this message translates to:
  /// **'Add new tag…'**
  String get expensesFormTagsAddNew;

  /// No description provided for @expensesFormTagsCreateError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create tag'**
  String get expensesFormTagsCreateError;

  /// No description provided for @expensesFormTagsNewTagHint.
  ///
  /// In en, this message translates to:
  /// **'New tag name'**
  String get expensesFormTagsNewTagHint;

  /// No description provided for @expensesFormLocationUseGps.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get expensesFormLocationUseGps;

  /// No description provided for @expensesFormLocationPickOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pick on map'**
  String get expensesFormLocationPickOnMap;

  /// No description provided for @expensesFormLocationPickOnMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to set location'**
  String get expensesFormLocationPickOnMapTitle;

  /// No description provided for @expensesFormLocationConfirmSelection.
  ///
  /// In en, this message translates to:
  /// **'Use this location'**
  String get expensesFormLocationConfirmSelection;

  /// No description provided for @expensesFormLocationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get expensesFormLocationPermissionDenied;

  /// No description provided for @expensesFormLocationPermissionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get expensesFormLocationPermissionOpenSettings;

  /// No description provided for @expensesFormLocationGpsError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location'**
  String get expensesFormLocationGpsError;

  /// No description provided for @expensesFormLocationGpsServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services'**
  String get expensesFormLocationGpsServiceOff;

  /// No description provided for @expensesFormLocationNotPicked.
  ///
  /// In en, this message translates to:
  /// **'Not picked'**
  String get expensesFormLocationNotPicked;

  /// No description provided for @expensesTransactionsAllApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get expensesTransactionsAllApply;

  /// No description provided for @expensesTransactionsAllCalendarView.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get expensesTransactionsAllCalendarView;

  /// No description provided for @expensesTransactionsAllClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get expensesTransactionsAllClear;

  /// No description provided for @expensesTransactionsAllDateRangeError.
  ///
  /// In en, this message translates to:
  /// **'End date must be after start date. Date filter is not applied until fixed.'**
  String get expensesTransactionsAllDateRangeError;

  /// No description provided for @expensesTransactionsAllDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the selected transactions?'**
  String get expensesTransactionsAllDeleteBody;

  /// No description provided for @expensesTransactionsAllDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete. Try again.'**
  String get expensesTransactionsAllDeleteError;

  /// No description provided for @expensesTransactionsAllDeleteSelected.
  ///
  /// In en, this message translates to:
  /// **'Delete ({count})'**
  String expensesTransactionsAllDeleteSelected(int count);

  /// No description provided for @expensesTransactionsAllDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete transactions'**
  String get expensesTransactionsAllDeleteTitle;

  /// No description provided for @expensesTransactionsAllEmptyHeading.
  ///
  /// In en, this message translates to:
  /// **'No transactions match'**
  String get expensesTransactionsAllEmptyHeading;

  /// No description provided for @expensesTransactionsAllExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get expensesTransactionsAllExport;

  /// No description provided for @expensesExportConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Export all matching transactions to CSV?'**
  String get expensesExportConfirmBody;

  /// No description provided for @expensesExportConfirmSelectedBody.
  ///
  /// In en, this message translates to:
  /// **'Export {count} selected transactions to CSV?'**
  String expensesExportConfirmSelectedBody(int count);

  /// No description provided for @expensesTagPickerMore.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String expensesTagPickerMore(int count);

  /// No description provided for @expensesTransactionsAllFilteredNet.
  ///
  /// In en, this message translates to:
  /// **'Filtered net'**
  String get expensesTransactionsAllFilteredNet;

  /// No description provided for @expensesTransactionsAllFiltersTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get expensesTransactionsAllFiltersTitle;

  /// No description provided for @expensesTransactionsAllListView.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get expensesTransactionsAllListView;

  /// No description provided for @expensesTransactionsAllPageSize.
  ///
  /// In en, this message translates to:
  /// **'{count} / page'**
  String expensesTransactionsAllPageSize(int count);

  /// No description provided for @expensesTransactionsAllReset.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get expensesTransactionsAllReset;

  /// No description provided for @expensesTransactionsAllSearch.
  ///
  /// In en, this message translates to:
  /// **'Search transactions'**
  String get expensesTransactionsAllSearch;

  /// No description provided for @expensesTransactionsAllSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String expensesTransactionsAllSelected(int count);

  /// No description provided for @expensesTransactionsAllSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get expensesTransactionsAllSelectedCount;

  /// No description provided for @expensesTransactionsAllShowing.
  ///
  /// In en, this message translates to:
  /// **'Showing {start}-{end} of {total}'**
  String expensesTransactionsAllShowing(int start, int end, int total);

  /// No description provided for @expensesTransactionsAllSortAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expensesTransactionsAllSortAmount;

  /// No description provided for @expensesTransactionsAllSortAsc.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get expensesTransactionsAllSortAsc;

  /// No description provided for @expensesTransactionsAllSortDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get expensesTransactionsAllSortDate;

  /// No description provided for @expensesTransactionsAllSortDesc.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get expensesTransactionsAllSortDesc;

  /// No description provided for @expensesTransactionsAllSortType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expensesTransactionsAllSortType;

  /// No description provided for @expensesTransactionsAllTagExcludeAll.
  ///
  /// In en, this message translates to:
  /// **'Exclude all selected tags'**
  String get expensesTransactionsAllTagExcludeAll;

  /// No description provided for @expensesTransactionsAllTagExcludeAny.
  ///
  /// In en, this message translates to:
  /// **'Exclude matching tags'**
  String get expensesTransactionsAllTagExcludeAny;

  /// No description provided for @expensesTransactionsAllTagMatchAll.
  ///
  /// In en, this message translates to:
  /// **'Match all tags'**
  String get expensesTransactionsAllTagMatchAll;

  /// No description provided for @expensesTransactionsAllTagMatchAny.
  ///
  /// In en, this message translates to:
  /// **'Match any tag'**
  String get expensesTransactionsAllTagMatchAny;

  /// No description provided for @expensesTransactionsAllViewMode.
  ///
  /// In en, this message translates to:
  /// **'View mode'**
  String get expensesTransactionsAllViewMode;

  /// No description provided for @expensesFilterAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get expensesFilterAccountLabel;

  /// No description provided for @expensesFilterAccountAll.
  ///
  /// In en, this message translates to:
  /// **'All accounts'**
  String get expensesFilterAccountAll;

  /// No description provided for @expensesFilterCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expensesFilterCategoryLabel;

  /// No description provided for @expensesFilterCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get expensesFilterCategoryAll;

  /// No description provided for @expensesFilterTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expensesFilterTypeLabel;

  /// No description provided for @expensesFilterTypeAll.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get expensesFilterTypeAll;

  /// No description provided for @expensesFilterDateAll.
  ///
  /// In en, this message translates to:
  /// **'All dates'**
  String get expensesFilterDateAll;

  /// No description provided for @expensesTotalsIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get expensesTotalsIncome;

  /// No description provided for @expensesTotalsExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expensesTotalsExpense;

  /// No description provided for @expensesTotalsNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get expensesTotalsNet;

  /// No description provided for @expensesTableCommentColumn.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get expensesTableCommentColumn;

  /// No description provided for @expensesTableAccountColumn.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get expensesTableAccountColumn;

  /// No description provided for @expensesTableActionsColumn.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get expensesTableActionsColumn;

  /// No description provided for @expensesPaginationPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get expensesPaginationPrevious;

  /// No description provided for @expensesPaginationNext.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get expensesPaginationNext;

  /// No description provided for @expensesFormDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get expensesFormDetailsSection;

  /// No description provided for @templatesToolsImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import templates'**
  String get templatesToolsImportTitle;

  /// No description provided for @templatesToolsExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export templates'**
  String get templatesToolsExportTitle;

  /// No description provided for @templatesToolsPickFile.
  ///
  /// In en, this message translates to:
  /// **'Pick JSON file'**
  String get templatesToolsPickFile;

  /// No description provided for @templatesToolsNoFileSelected.
  ///
  /// In en, this message translates to:
  /// **'No file selected.'**
  String get templatesToolsNoFileSelected;

  /// No description provided for @templatesToolsExportShared.
  ///
  /// In en, this message translates to:
  /// **'Export ready to share'**
  String get templatesToolsExportShared;

  /// No description provided for @templatesToolsRuleBuilderTitle.
  ///
  /// In en, this message translates to:
  /// **'Import rules'**
  String get templatesToolsRuleBuilderTitle;

  /// No description provided for @templatesToolsRulePatternLabel.
  ///
  /// In en, this message translates to:
  /// **'Payee pattern'**
  String get templatesToolsRulePatternLabel;

  /// No description provided for @templatesToolsRulePatternHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. *amazon*'**
  String get templatesToolsRulePatternHint;

  /// No description provided for @templatesToolsRulePatternRequired.
  ///
  /// In en, this message translates to:
  /// **'Payee pattern is required.'**
  String get templatesToolsRulePatternRequired;

  /// No description provided for @templatesToolsRuleCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category (optional)'**
  String get templatesToolsRuleCategoryLabel;

  /// No description provided for @templatesToolsRulePriorityLabel.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get templatesToolsRulePriorityLabel;

  /// No description provided for @templatesToolsRuleAdd.
  ///
  /// In en, this message translates to:
  /// **'Add rule'**
  String get templatesToolsRuleAdd;

  /// No description provided for @templatesToolsRuleEmpty.
  ///
  /// In en, this message translates to:
  /// **'No rules yet.'**
  String get templatesToolsRuleEmpty;

  /// No description provided for @templatesToolsRuleDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete rule'**
  String get templatesToolsRuleDelete;

  /// No description provided for @templatesToolsPresetTitle.
  ///
  /// In en, this message translates to:
  /// **'Tag presets'**
  String get templatesToolsPresetTitle;

  /// No description provided for @templatesToolsPresetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create suggested tags for a category'**
  String get templatesToolsPresetSubtitle;

  /// No description provided for @templatesToolsPresetFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get templatesToolsPresetFood;

  /// No description provided for @templatesToolsPresetTransportation.
  ///
  /// In en, this message translates to:
  /// **'Transportation'**
  String get templatesToolsPresetTransportation;

  /// No description provided for @templatesToolsPresetHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get templatesToolsPresetHealth;

  /// No description provided for @templatesToolsPresetEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get templatesToolsPresetEntertainment;

  /// No description provided for @templatesToolsPresetHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get templatesToolsPresetHome;

  /// No description provided for @templatesToolsPresetCreate.
  ///
  /// In en, this message translates to:
  /// **'Create preset'**
  String get templatesToolsPresetCreate;

  /// No description provided for @templatesToolsPresetCreated.
  ///
  /// In en, this message translates to:
  /// **'{n} tags created'**
  String templatesToolsPresetCreated(int n);

  /// No description provided for @templatesToolsPresetAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'All tags already exist for this preset.'**
  String get templatesToolsPresetAlreadyExists;

  /// No description provided for @templatesToolsPresetGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Target tag group'**
  String get templatesToolsPresetGroupLabel;

  /// No description provided for @templatesToolsPresetGroupRequired.
  ///
  /// In en, this message translates to:
  /// **'Pick a tag group first.'**
  String get templatesToolsPresetGroupRequired;

  /// No description provided for @templatesToolsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get templatesToolsClose;

  /// Tag search field placeholder
  ///
  /// In en, this message translates to:
  /// **'Search tags...'**
  String get expensesTagsSearchHint;

  /// Tag group search field placeholder
  ///
  /// In en, this message translates to:
  /// **'Search tag groups...'**
  String get expensesTagGroupsSearchHint;

  /// Empty tag group body notice
  ///
  /// In en, this message translates to:
  /// **'No tags in this group.'**
  String get expensesTagGroupNoTags;

  /// Tag deletion modal confirmation body
  ///
  /// In en, this message translates to:
  /// **'This tag will be permanently deleted and removed from associated items.'**
  String get expensesDeleteTagBody;

  /// Tag view mode toggle list option
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get expensesTagViewModeList;

  /// Tag view mode toggle grid option
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get expensesTagViewModeGrid;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

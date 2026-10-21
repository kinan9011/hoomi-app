// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get expensesFormHideAmount => 'إخفاء المبلغ';

  @override
  String get expensesFormHideAmountHint => 'يظهر •••• في القوائم حتى تنقر عليه';

  @override
  String get amountHiddenLabel => 'المبلغ مخفي';

  @override
  String get amountRevealHint => 'إظهار المبلغ';

  @override
  String get syncBannerOffline => 'غير متصل — يتم عرض البيانات المحفوظة';

  @override
  String syncBannerOfflinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'غير متصل — $count تغيير بانتظار المزامنة',
      many: 'غير متصل — $count تغييرًا بانتظار المزامنة',
      few: 'غير متصل — $count تغييرات بانتظار المزامنة',
      two: 'غير متصل — تغييران بانتظار المزامنة',
      one: 'غير متصل — تغيير واحد بانتظار المزامنة',
    );
    return '$_temp0';
  }

  @override
  String syncBannerSyncing(int completed, int total) {
    return 'جارٍ المزامنة $completed من $total';
  }

  @override
  String get syncBannerError => 'المزامنة متوقفة — اضغط للمراجعة';

  @override
  String get syncBannerReview => 'مراجعة';

  @override
  String get syncBannerRetry => 'إعادة محاولة المزامنة';

  @override
  String get forceUpdateTitle => 'التحديث مطلوب';

  @override
  String forceUpdateBody(String version) {
    return 'يلزم الإصدار $version أو أحدث. يرجى تحديث Hoomi للمتابعة.';
  }

  @override
  String get forceUpdateAppStore => 'التحديث من App Store';

  @override
  String get forceUpdatePlayStore => 'التحديث من Google Play';

  @override
  String get aboutTitle => 'حول';

  @override
  String get actions => 'الإجراءات';

  @override
  String get actionSearch => 'بحث...';

  @override
  String get activeShoppingListEmpty => 'لا توجد قائمة تسوق نشطة';

  @override
  String get activeShoppingListTitle => 'قائمة التسوق';

  @override
  String get activityAllLoaded => 'تم تحميل جميع النشاط.';

  @override
  String get activityEmptyBody =>
      'ستظهر هنا الإجراءات المتخذة على هذا العنصر بمرور الوقت.';

  @override
  String get activityEmptyTitle => 'لا يوجد نشاط بعد';

  @override
  String get activityFilterAll => 'الكل';

  @override
  String get activityFilterConditionChanges => 'تغييرات الحالة';

  @override
  String get activityFilterFieldChanges => 'تغييرات الحقول';

  @override
  String get activityFilterMoves => 'التنقلات';

  @override
  String get activityLoadError =>
      'تعذر على هومي تحميل النشاط. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get activityLoadingMore => 'جارٍ تحميل المزيد من النشاط...';

  @override
  String get activityLoadMoreAction => 'تحميل المزيد من النشاط';

  @override
  String get activityReloadAction => 'إعادة تحميل النشاط';

  @override
  String get addCategory => 'إضافة فئة';

  @override
  String get addFoodItemTooltip => 'إضافة عنصر غذائي';

  @override
  String get addItemAttachmentTooltip => 'إضافة مرفق';

  @override
  String get addItemPhoto => 'إضافة صورة للعنصر';

  @override
  String get addItemPhotoTooltip => 'إضافة صورة';

  @override
  String get addSupplyCategory => 'إضافة فئة';

  @override
  String get addSupplyCategoryTooltip => 'إضافة فئة للمستلزمات';

  @override
  String get addSupplyItemTooltip => 'إضافة عنصر مستلزمات';

  @override
  String get adminAddTier => 'إضافة مستوى';

  @override
  String get adminAiLoadError => 'فشل تحميل إعدادات الذكاء الاصطناعي.';

  @override
  String get adminAiTitle => 'الذكاء الاصطناعي / MCP';

  @override
  String get adminApply => 'تطبيق';

  @override
  String get adminAppName => 'اسم التطبيق';

  @override
  String get adminApprove => 'موافقة';

  @override
  String get adminAssign => 'تعيين';

  @override
  String get adminAssignRoleTitle => 'تعيين دور';

  @override
  String get adminAssignTier => 'تعيين المستوى';

  @override
  String get adminAuthAddProvider => 'إضافة موفر';

  @override
  String get adminAuthDeleteBody =>
      'سيؤدي هذا إلى إزالة موفر OIDC. لن يتمكن المستخدمون الذين سجلوا دخولهم عبر هذا الموفر من تسجيل الدخول.';

  @override
  String get adminAuthDeleteTitle => 'حذف الموفر؟';

  @override
  String get adminAuthEditProvider => 'تعديل الموفر';

  @override
  String get adminAuthEmptyBody => 'أضف موفر OIDC لتفعيل تسجيل الدخول الموحد.';

  @override
  String get adminAuthEmptyHeading => 'لا يوجد موفرو مصادقة';

  @override
  String get adminAuthEnabled => 'مفعّل';

  @override
  String get adminAuthLoadError => 'فشل تحميل موفري المصادقة.';

  @override
  String get adminAuthTitle => 'موفرو المصادقة';

  @override
  String get adminBackupAddSchedule => 'إضافة جدول';

  @override
  String get adminBackupDeleteBody =>
      'سيتم حذف ملف النسخة الاحتياطية هذا نهائياً.';

  @override
  String get adminBackupDeleteScheduleBody =>
      'سيتم إزالة هذه النسخة الاحتياطية المجدولة.';

  @override
  String get adminBackupDeleteScheduleTitle => 'حذف الجدول؟';

  @override
  String get adminBackupDeleteTitle => 'حذف النسخة الاحتياطية؟';

  @override
  String get adminBackupDownload => 'تنزيل';

  @override
  String get adminBackupEditSchedule => 'تعديل الجدول';

  @override
  String get adminBackupEmptyBody => 'قم بتصدير نسخة احتياطية لإنشاء أول لقطة.';

  @override
  String get adminBackupEmptyHeading => 'لا توجد نسخ احتياطية بعد';

  @override
  String get adminBackupExport => 'تصدير نسخة احتياطية';

  @override
  String get adminBackupExporting => 'جاري التصدير…';

  @override
  String get adminBackupFilesTab => 'الملفات';

  @override
  String get adminBackupImport => 'استيراد نسخة احتياطية';

  @override
  String get adminBackupImportBody =>
      'حدد ملف النسخة الاحتياطية واختر استراتيجية الاستعادة.';

  @override
  String get adminBackupImportTitle => 'استيراد نسخة احتياطية';

  @override
  String get adminBackupSchedulesTab => 'الجداول الزمنية';

  @override
  String get adminBackupSelectFile => 'اختر ملفاً…';

  @override
  String get adminBackupStartImport => 'بدء الاستيراد';

  @override
  String get adminBackupStrategy => 'استراتيجية الاستعادة';

  @override
  String get adminBackupTitle => 'النسخ الاحتياطي';

  @override
  String get adminBlock => 'حظر';

  @override
  String get adminBlockUserBody => 'سيفقد الوصول حتى يتم رفع الحظر.';

  @override
  String get adminBlockUserTitle => 'حظر هذا المستخدم؟';

  @override
  String get adminBrandingTitle => 'العلامة التجارية';

  @override
  String get adminBulkAssign => 'تعيين مجمّع';

  @override
  String get adminCollectionsEmptyBody =>
      'ستظهر هنا المجموعات التي أنشأها المستخدمون.';

  @override
  String get adminCollectionsEmptyHeading => 'لا توجد مجموعات';

  @override
  String get adminCollectionsTitle => 'المجموعات';

  @override
  String get adminDelete => 'حذف';

  @override
  String get adminDeleteCollection => 'حذف المجموعة';

  @override
  String get adminDeleteCollectionConfirm =>
      'ستُحذف هذه المجموعة وجميع بياناتها نهائيًا.';

  @override
  String get adminDeleteLogo => 'حذف الشعار';

  @override
  String get adminDeleteTier => 'حذف المستوى';

  @override
  String get adminDeleteTierConfirm => 'سيتم حذف هذا المستوى نهائيًا.';

  @override
  String get adminDeleteUserBody => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get adminDeleteUserTitle => 'حذف هذا المستخدم؟';

  @override
  String get adminDeny => 'رفض';

  @override
  String get adminDenyTitle => 'رفض طلب رفع الحظر';

  @override
  String get adminDiscard => 'تجاهل';

  @override
  String get adminDrawerLabel => 'الإدارة';

  @override
  String get adminEditTier => 'تعديل المستوى';

  @override
  String get adminLandingPageHtmlHelper =>
      'أدخل كود HTML للصفحة الرئيسية العامة. يمكن معاينتها على الواجهة الأمامية.';

  @override
  String get adminLandingPageHtmlLabel => 'محتوى HTML';

  @override
  String get adminLandingPageLoadError =>
      'فشل تحميل الصفحة الرئيسية. اسحب للمحاولة مجدداً.';

  @override
  String get adminLandingPageTitle => 'الصفحة الرئيسية';

  @override
  String get adminModulesEmptyBody => 'لا توجد وحدات قابلة للتكوين.';

  @override
  String get adminModulesEmptyHeading => 'لا توجد وحدات';

  @override
  String get adminModulesLoadError => 'فشل تحميل الوحدات.';

  @override
  String get adminModulesTitle => 'الوحدات';

  @override
  String get adminPanelTitle => 'لوحة الإدارة';

  @override
  String get adminShellGroupPeople => 'الأشخاص والفوترة';

  @override
  String get adminShellGroupContent => 'المحتوى';

  @override
  String get adminShellGroupInstance => 'المثيل';

  @override
  String get adminPrivacyUrl => 'رابط الخصوصية';

  @override
  String get adminSave => 'حفظ';

  @override
  String get adminSaveChanges => 'حفظ التغييرات';

  @override
  String get adminSubscriptionsTitle => 'الاشتراكات';

  @override
  String get adminSupportUrl => 'رابط الدعم';

  @override
  String get adminTierLimits => 'الحدود (JSON)';

  @override
  String get adminTierName => 'الاسم';

  @override
  String get adminTierPrice => 'السعر';

  @override
  String get adminTiersEmptyBody => 'أضف مستوى للبدء.';

  @override
  String get adminTiersEmptyHeading => 'لا توجد مستويات اشتراك';

  @override
  String get adminTiersTab => 'المستويات';

  @override
  String get adminTierStripeLink => 'رابط Stripe';

  @override
  String get adminUnblock => 'رفع الحظر';

  @override
  String get adminUnblockEmptyBody => 'تمت معالجة جميع طلبات رفع الحظر.';

  @override
  String get adminUnblockEmptyHeading => 'لا توجد طلبات معلّقة';

  @override
  String get adminUnblockLoadError =>
      'فشل تحميل الطلبات. اسحب للمحاولة مجدداً.';

  @override
  String get adminUnblockTitle => 'طلبات رفع الحظر';

  @override
  String get adminUnsavedBody =>
      'لديك تغييرات غير محفوظة. هل تريد المغادرة دون حفظ؟';

  @override
  String get adminUnsavedTitle => 'تغييرات غير محفوظة';

  @override
  String get adminUploadLogo => 'رفع الشعار';

  @override
  String get adminUsersEmptyBody => 'جرّب كلمة بحث مختلفة.';

  @override
  String get adminUsersEmptyHeading => 'لا يوجد مستخدمون';

  @override
  String get adminUsersLoadError =>
      'فشل تحميل المستخدمين. اسحب للمحاولة مجدداً.';

  @override
  String get adminUsersSearch => 'ابحث عن مستخدمين...';

  @override
  String get adminUsersTab => 'المستخدمون';

  @override
  String get adminUsersTabEmptyBody => 'لم يتم تعيين أي اشتراكات.';

  @override
  String get adminUsersTabEmptyHeading => 'لا توجد اشتراكات للمستخدمين';

  @override
  String get adminUsersTitle => 'المستخدمون';

  @override
  String get all => 'الكل';

  @override
  String get allFood => 'كل المواد الغذائية';

  @override
  String get allModules => 'كل الوحدات';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get alreadyHaveAccountPrompt => 'لديك حساب بالفعل؟';

  @override
  String get analytics => 'التحليلات';

  @override
  String get analyticsCategoryEmpty => 'لا توجد بيانات';

  @override
  String get analyticsCategoryValueTitle => 'القيمة حسب الفئة';

  @override
  String get analyticsLentItemsTitle => 'العناصر المُعارة';

  @override
  String get analyticsLocationEmpty => 'لا توجد بيانات';

  @override
  String get analyticsLocationValueTitle => 'القيمة حسب الموقع';

  @override
  String get analyticsMaintenanceCostsEmpty => 'لا توجد تكاليف صيانة مسجّلة';

  @override
  String get analyticsMaintenanceCostsTitle => 'تكاليف الصيانة';

  @override
  String get analyticsPeriod1M => 'شهر';

  @override
  String get analyticsPeriod1Y => 'سنة';

  @override
  String get analyticsPeriod3M => '3 أشهر';

  @override
  String get analyticsPeriod6M => '6 أشهر';

  @override
  String get analyticsPeriodAll => 'الكل';

  @override
  String get analyticsPlaceholderBody =>
      'ستظهر المخططات ورؤى المخزون هنا بعد اكتمال عمل التحليلات.';

  @override
  String get analyticsPlaceholderTitle => 'التحليلات قريبًا';

  @override
  String get analyticsRefreshing => 'جارٍ تحديث التحليلات';

  @override
  String get analyticsSectionError => 'تعذّر تحميل هذا القسم';

  @override
  String get analyticsSectionRetry => 'إعادة المحاولة';

  @override
  String get analyticsTitle => 'التحليلات';

  @override
  String get analyticsTopItemsEmpty => 'لا توجد عناصر';

  @override
  String get analyticsTopItemsTitle => 'أغلى العناصر';

  @override
  String get analyticsTotalLabel => 'الإجمالي';

  @override
  String get analyticsTotalValueOverTimeTitle => 'إجمالي القيمة عبر الزمن';

  @override
  String get analyticsValueOverTimeEmpty => 'لا توجد بيانات لهذه الفترة';

  @override
  String get analyticsViewAllLent => 'عرض الكل';

  @override
  String get analyticsWarrantyExpiringEmpty => 'لا توجد ضمانات تنتهي قريبًا';

  @override
  String get analyticsWarrantyExpiringSubtitle => 'تنتهي خلال 30 يومًا';

  @override
  String get analyticsWarrantyExpiringTitle => 'الضمانات القادمة';

  @override
  String get apiKeyCopiedHint =>
      'احتفظ بهذا المفتاح سرًّا — تعامل معه كلمة مرور.';

  @override
  String get apiKeyCopyAndClose => 'نسخ وإغلاق';

  @override
  String get apiKeyCreate => 'إنشاء مفتاح API';

  @override
  String get apiKeyCreatedBody => 'انسخ هذا المفتاح الآن — لن يُعرض مرة أخرى.';

  @override
  String get apiKeyCreatedTitle => 'تم إنشاء مفتاح API';

  @override
  String get apiKeyCreateError => 'تعذّر إنشاء مفتاح API. حاول مرة أخرى.';

  @override
  String get apiKeyCreateTitle => 'مفتاح API جديد';

  @override
  String get apiKeyDeleteBody =>
      'سيتوقف هذا المفتاح عن العمل فورًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get apiKeyDeleteConfirm => 'حذف';

  @override
  String get apiKeyDeleteError => 'تعذّر حذف هذا المفتاح. حاول مرة أخرى.';

  @override
  String get apiKeyDeleteTitle => 'حذف مفتاح API؟';

  @override
  String get apiKeyEmptyBody => 'أنشئ مفتاح API للتكامل مع الخدمات الخارجية.';

  @override
  String get apiKeyEmptyTitle => 'لا توجد مفاتيح API بعد';

  @override
  String apiKeyLastUsed(String date) {
    return 'آخر استخدام $date';
  }

  @override
  String get apiKeyLastUsedNever => 'لم يُستخدم قط';

  @override
  String get apiKeyLoadError => 'تعذّر تحميل مفاتيح API. حاول مرة أخرى.';

  @override
  String get apiKeyNameHint => 'مثال: تكامل تطبيقي';

  @override
  String get apiKeyNameLabel => 'اسم المفتاح';

  @override
  String get apiKeyNameRequired => 'اسم المفتاح مطلوب';

  @override
  String get apiKeyScreenTitle => 'مفاتيح API';

  @override
  String get apiKeySettingsTile => 'مفاتيح API';

  @override
  String get apiKeySettingsTileSubtitle =>
      'إدارة مفاتيح API للتكاملات الخارجية';

  @override
  String get appearance => 'المظهر';

  @override
  String get appearanceAccentPalette => 'لون التمييز';

  @override
  String get appearanceCardElevated => 'مرتفع';

  @override
  String get appearanceCardFlat => 'مسطح';

  @override
  String get appearanceCardOutlined => 'محدد';

  @override
  String get appearanceCardStyle => 'نمط البطاقة';

  @override
  String get appearanceBottomBarStyle => 'نمط الشريط السفلي';

  @override
  String get appearanceBottomBarNotched => 'مُقطّب';

  @override
  String get appearanceBottomBarFlat => 'مسطّح';

  @override
  String get appearanceBottomBarLiquidGlass => 'زجاج سائل';

  @override
  String get appearanceCustomAccentDefault => 'اللوحة الافتراضية';

  @override
  String get appearanceCustomAccentReset => 'إعادة تعيين';

  @override
  String get appearanceCustomAccentTitle => 'لون تمييز مخصص';

  @override
  String get appearanceDensity => 'الكثافة';

  @override
  String get appearanceDensityComfortable => 'مريح';

  @override
  String get appearanceDensityCompact => 'مضغوط';

  @override
  String get appearanceDensityCozy => 'دافئ';

  @override
  String get appearancePaletteForest => 'غابة';

  @override
  String get appearancePaletteGraphite => 'جرافيت';

  @override
  String get appearancePaletteIndigo => 'نيلي';

  @override
  String get appearancePaletteTan => 'بيج';

  @override
  String get appearancePaletteTerracotta => 'تراكوتا';

  @override
  String get appearanceHuePink => 'وردي';

  @override
  String get appearanceHueCoral => 'مرجاني';

  @override
  String get appearanceHueAmber => 'كهرماني';

  @override
  String get appearanceHueGreen => 'أخضر';

  @override
  String get appearanceHueTeal => 'فيروزي';

  @override
  String get appearanceHueBlue => 'أزرق';

  @override
  String get appearanceHueViolet => 'بنفسجي';

  @override
  String get appearanceCardGlass => 'زجاجي';

  @override
  String get appearanceCardSolid => 'مصمت';

  @override
  String get appearanceCardOutline => 'محدد';

  @override
  String get appearanceBarFloating => 'عائم';

  @override
  String get appearanceBarDocked => 'مثبت';

  @override
  String get appearanceTextSize => 'حجم النص';

  @override
  String get appearanceTextSizeStandard => 'عادي';

  @override
  String get appearanceTextSizeLarge => 'كبير';

  @override
  String get appearanceTextSizeLargest => 'الأكبر';

  @override
  String get appearanceSubtitle => 'تظهر التغييرات فورًا.';

  @override
  String get appearanceStartFromStyle => 'ابدأ من نمط';

  @override
  String get appearancePresetFrost => 'صقيع';

  @override
  String get appearancePresetAurora => 'شفق';

  @override
  String get appearancePresetDaylight => 'ضوء النهار';

  @override
  String get appearanceColours => 'الألوان';

  @override
  String get appearanceMainColour => 'اللون الرئيسي';

  @override
  String get appearanceFineTuneColour => 'ضبط اللون بدقة';

  @override
  String get appearanceCustomColour => 'لون مخصص…';

  @override
  String get appearanceBackground => 'الخلفية';

  @override
  String get appearanceBgBlobs => 'فقاعات';

  @override
  String get appearanceBgGradient => 'تدرّج';

  @override
  String get appearanceBgPlain => 'سادة';

  @override
  String get appearanceGlassCards => 'الزجاج والبطاقات';

  @override
  String get appearanceBlur => 'التمويه';

  @override
  String get appearanceBlurOff => 'إيقاف';

  @override
  String get appearanceCardCover => 'تغطية البطاقة';

  @override
  String get appearanceGlassColour => 'لون الزجاج';

  @override
  String get appearanceTintNeutral => 'محايد';

  @override
  String get appearanceTintTinted => 'ملوّن';

  @override
  String get appearanceCornerRoundness => 'استدارة الزوايا';

  @override
  String get appearanceCornerSharp => 'حادة';

  @override
  String get appearanceCornerSoft => 'ناعمة';

  @override
  String get appearanceCornerRound => 'مستديرة';

  @override
  String get appearanceTextSample => 'هكذا سيظهر النص في كل أنحاء Hoomi.';

  @override
  String get appearanceSpacing => 'المسافات';

  @override
  String get appearanceHomeScreen => 'الشاشة الرئيسية';

  @override
  String get appearanceHomeHint =>
      'امزج أيقونات التطبيقات والأدوات كما تحب. ابدأ من تخطيط ثم عدّله.';

  @override
  String get appearanceHomeSetIcons => 'تم ضبط الرئيسية على الأيقونات';

  @override
  String get appearanceHomeSetWidgets => 'تم ضبط الرئيسية على الأدوات';

  @override
  String get appearanceHomeSetMix => 'تم ضبط الرئيسية على مزيج';

  @override
  String get appearanceGoToHomeEdit => 'انتقل إلى الرئيسية واضغط تعديل';

  @override
  String get appearanceBottomBar => 'الشريط السفلي';

  @override
  String get appearanceShortcuts => 'الاختصارات (حتى 3)';

  @override
  String get appearanceShortcutsNote =>
      'الرئيسية والمسح والمزيد موجودة دائمًا في الشريط.';

  @override
  String appearanceShortcutMoveEarlier(String name) {
    return 'تقديم $name';
  }

  @override
  String appearanceShortcutRemove(String name) {
    return 'إزالة $name';
  }

  @override
  String get appearanceAddShortcut => 'إضافة اختصار';

  @override
  String get appearanceMenuSidebar => 'القائمة والشريط الجانبي';

  @override
  String get appearanceResetTitle => 'إعادة التعيين إلى الافتراضي؟';

  @override
  String get appearanceResetBody =>
      'سيعيد هذا نمط الصقيع والرئيسية والشريط السفلي والقائمة الافتراضية.';

  @override
  String get appearanceResetConfirm => 'إعادة تعيين';

  @override
  String get appearanceResetDone => 'تمت العودة إلى المظهر الافتراضي';

  @override
  String get apply => 'تطبيق';

  @override
  String get appTitle => 'هومي';

  @override
  String get appVersionLabel => 'الإصدار';

  @override
  String get attachmentCategoryAttachment => 'مرفق';

  @override
  String get attachmentCategoryManual => 'دليل الاستخدام';

  @override
  String get attachmentCategoryPhoto => 'صورة';

  @override
  String get attachmentCategoryReceipt => 'إيصال';

  @override
  String get attachmentCategorySheetTitle => 'اختر الفئة';

  @override
  String get attachmentCategoryWarranty => 'ضمان';

  @override
  String get attachmentDeleteError => 'تعذر حذف المرفق. حاول مجدداً.';

  @override
  String get attachmentDeleteTooltip => 'حذف المرفق';

  @override
  String get attachmentPendingBadge => 'في الانتظار';

  @override
  String get attachmentRemovedSnackbar => 'تمت إزالة المرفق.';

  @override
  String get attachmentRemovedUndo => 'تراجع';

  @override
  String get attachmentRenameError => 'تعذر إعادة تسمية المرفق. حاول مجدداً.';

  @override
  String get attachmentRenameHint => 'اسم الملف';

  @override
  String get attachmentReorderTooltip => 'إعادة الترتيب';

  @override
  String get attachmentSectionManuals => 'الأدلة';

  @override
  String get attachmentSectionOther => 'أخرى';

  @override
  String get attachmentSectionPhotos => 'الصور';

  @override
  String get attachmentSectionReceipts => 'الإيصالات';

  @override
  String get attachmentSectionWarranty => 'الضمان';

  @override
  String get attachmentsEmptyBody =>
      'أضف مرفقًا من نموذج العنصر أو من إجراءات الوسائط في شاشة التفاصيل.';

  @override
  String get attachmentsEmptySection =>
      'لا توجد مرفقات بعد. انقر على \"إضافة مرفق\" لرفع الصور والإيصالات أو المستندات.';

  @override
  String get attachmentSourceCamera => 'التقاط صورة';

  @override
  String get attachmentSourceFile => 'اختيار ملف';

  @override
  String get attachmentSourceGallery => 'الاختيار من المعرض';

  @override
  String attachmentSourceSheetTitle(String categoryName) {
    return 'إضافة $categoryName';
  }

  @override
  String get attachmentsSection => 'المرفقات';

  @override
  String get attachmentsTitle => 'المرفقات';

  @override
  String attachmentUploadError(String filename) {
    return 'تعذر رفع $filename. انقر للمحاولة مجدداً.';
  }

  @override
  String get attachmentUploadFailedHint => 'فشل الرفع — انقر للمحاولة مجدداً';

  @override
  String get auditLog => 'سجل التغييرات';

  @override
  String get authenticatedBody =>
      'تم ربط حساب هومي الخاص بك. ستصل شاشات الجرد في المرحلة التالية.';

  @override
  String get authenticatedHeading => 'تم تسجيل دخولك';

  @override
  String authRetryInSeconds(int seconds) {
    return 'حاول مجددًا بعد $seconds ث';
  }

  @override
  String get authErrorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get authErrorInvalidCode =>
      'هذا الرمز غير صالح. تحقق منه وحاول مرة أخرى.';

  @override
  String get authErrorLocalLoginDisabled =>
      'تسجيل الدخول بكلمة المرور معطّل على هذا الخادم.';

  @override
  String get authErrorRegistrationDisabled =>
      'هذا الخادم لا يقبل تسجيلات جديدة. اطلب رمز دعوة من المسؤول.';

  @override
  String get authErrorAccessDenied =>
      'لا يمكن لهذا الحساب تسجيل الدخول حاليًا. تواصل مع المسؤول.';

  @override
  String get authErrorRateLimited =>
      'محاولات كثيرة جدًا. انتظر قليلًا ثم حاول مرة أخرى.';

  @override
  String get authErrorNetwork =>
      'تعذّر الوصول إلى الخادم. تحقق من رابط الخادم ومن اتصالك.';

  @override
  String get authBackToSignIn => 'العودة إلى تسجيل الدخول';

  @override
  String get authTwoFactorUseRecovery => 'استخدم رمز استرداد بدلًا من ذلك';

  @override
  String get authTwoFactorUseAuthenticator =>
      'استخدم تطبيق المصادقة بدلًا من ذلك';

  @override
  String get authTwoFactorRecoverySubtitle =>
      'أدخل أحد رموز الاسترداد التي حفظتها عند تفعيل المصادقة الثنائية.';

  @override
  String get authBlockedCheckStatus => 'تحقق من الحالة';

  @override
  String get authBlockedDeniedNoReason =>
      'تم رفض طلبك. يمكنك إرسال طلب جديد أدناه.';

  @override
  String get authBlockedApprovedTitle => 'تمت الموافقة على الطلب';

  @override
  String get authBlockedApprovedBody =>
      'وافق المسؤول على طلبك. اضغط على «تحقق من الحالة» للمتابعة.';

  @override
  String get authGroupTokenHelper =>
      'اختياري. الصق رمز دعوة للانضمام إلى مجموعة موجودة.';

  @override
  String get backupsModule => 'النسخ الاحتياطية';

  @override
  String get blockedBody =>
      'تم حظر حسابك. أرسل طلبًا إلى المسؤول لاستعادة الوصول.';

  @override
  String blockedDeniedBody(String reason) {
    return 'تم رفض طلبك: $reason\n\nيمكنك إرسال طلب جديد أدناه.';
  }

  @override
  String get blockedDeniedTitle => 'تم رفض الطلب';

  @override
  String get blockedError =>
      'تعذّر على هومي إرسال طلبك. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get blockedHeading => 'الحساب محظور';

  @override
  String get blockedPendingBody =>
      'طلب رفع الحظر الخاص بك قيد المراجعة. سنُعلمك فور اتخاذ القرار.';

  @override
  String get blockedPendingTitle => 'تم إرسال الطلب';

  @override
  String get blockedReasonLabel => 'سبب طلب رفع الحظر';

  @override
  String get blockedReasonRequired => 'أدخل سببًا قبل الإرسال.';

  @override
  String get blockedSubmit => 'إرسال الطلب';

  @override
  String get blockedSubmitting => 'جارٍ الإرسال…';

  @override
  String get blockedSuccessBody => 'تم إرسال طلب رفع الحظر. سيراجعه المسؤول.';

  @override
  String get blockedSuccessTitle => 'تم إرسال الطلب';

  @override
  String cachedDataAsOf(String timestamp) {
    return 'بيانات مخزنة — في $timestamp';
  }

  @override
  String get calendarEmptyBody => 'لا توجد أحداث مجدولة لهذا الشهر';

  @override
  String get calendarEmptyTitle => 'لا شيء مجدول';

  @override
  String get calendarEventCompleted => 'مكتمل';

  @override
  String get calendarEventScheduled => 'مجدول';

  @override
  String calendarEventsForDay(String date) {
    return 'الأحداث في $date';
  }

  @override
  String get calendarLoadError => 'تعذّر تحميل أحداث التقويم';

  @override
  String get calendarLoading => 'جارٍ تحميل الأحداث';

  @override
  String get calendarModule => 'التقويم';

  @override
  String get calendarSwitchToListView => 'التبديل إلى عرض القائمة';

  @override
  String get calendarGoToToday => 'الانتقال إلى اليوم';

  @override
  String get calendarPreviousMonth => 'الشهر السابق';

  @override
  String get calendarNextMonth => 'الشهر التالي';

  @override
  String get calendarFilterAll => 'الكل';

  @override
  String get calendarFilterMaintenance => 'الصيانة';

  @override
  String get calendarFilterSubscriptions => 'الاشتراكات';

  @override
  String get calendarFilterWardrobe => 'خزانة الملابس';

  @override
  String get calendarEventOverdue => 'متأخر';

  @override
  String get calendarEventPlanned => 'مخطط';

  @override
  String get calendarWardrobePlanUntitled => 'إطلالة مخططة';

  @override
  String calendarRepeatsEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يتكرر كل $count يومًا',
      few: 'يتكرر كل $count أيام',
      two: 'يتكرر كل يومين',
      one: 'يتكرر يوميًا',
    );
    return '$_temp0';
  }

  @override
  String calendarMonthLoadError(String month) {
    return 'تعذّر تحميل أحداث $month';
  }

  @override
  String calendarEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدثًا',
      few: '$count أحداث',
      two: 'حدثان',
      one: 'حدث واحد',
    );
    return '$_temp0';
  }

  @override
  String calendarNoDayEvents(String date) {
    return 'لا أحداث في $date';
  }

  @override
  String get calendarRetry => 'حاول مجددًا';

  @override
  String get calendarSwitchToMonthView => 'التبديل إلى عرض الشهر';

  @override
  String get calendarGlassSubtitle => 'كل ما حان موعده، من كل التطبيقات';

  @override
  String get calendarDayToday => 'اليوم';

  @override
  String get calendarDayTomorrow => 'غدًا';

  @override
  String calendarMoreEvents(int count) {
    return '+$count';
  }

  @override
  String get cameraPermissionBody =>
      'يحتاج هومي إلى الوصول إلى الكاميرا لمسح الرموز. امنح الإذن من الإعدادات.';

  @override
  String get cameraPermissionCta => 'فتح الإعدادات';

  @override
  String get cameraPermissionTitle => 'يلزم الوصول إلى الكاميرا';

  @override
  String get cancel => 'إلغاء';

  @override
  String get categories => 'التصنيفات';

  @override
  String get category => 'الفئة';

  @override
  String get changeItemPhoto => 'تغيير صورة العنصر';

  @override
  String get changePasswordAction => 'تغيير كلمة المرور';

  @override
  String get changePasswordError =>
      'تعذر على هومي تغيير كلمة مرورك. تحقق من كلمة مرورك الحالية وحاول مرة أخرى.';

  @override
  String get changePasswordTileLabel => 'تغيير كلمة المرور';

  @override
  String get changePasswordTitle => 'تغيير كلمة المرور';

  @override
  String get checkServerConnection => 'تحقق من اتصال الخادم';

  @override
  String get choresModule => 'المهام المنزلية';

  @override
  String get closeAttachments => 'إغلاق المرفقات';

  @override
  String get closeScannerSemantic => 'إغلاق الماسح';

  @override
  String get collectionCurrencyLabel => 'العملة';

  @override
  String get collectionCurrencyRequired => 'اختر عملة.';

  @override
  String get collectionLoadError =>
      'تعذّر تحميل إعدادات المجموعة. اسحب إلى الأسفل لإعادة المحاولة.';

  @override
  String get collectionNameLabel => 'اسم المجموعة';

  @override
  String get collectionNameRequired => 'أدخل اسم المجموعة.';

  @override
  String get collectionSaveButton => 'حفظ';

  @override
  String get collectionSaveSuccess => 'تم حفظ إعدادات المجموعة.';

  @override
  String get collectionSettingsTile => 'المجموعة';

  @override
  String get collectionSettingsTitle => 'إعدادات المجموعة';

  @override
  String get collectionWarrantyDaysRange => 'أدخل رقمًا من 0 إلى 365.';

  @override
  String get collectionsModule => 'المجموعات';

  @override
  String get currencyAed => 'AED — درهم إماراتي';

  @override
  String get currencyCny => 'CNY — يوان صيني';

  @override
  String get currencyEgp => 'EGP — جنيه مصري';

  @override
  String get currencyEur => 'EUR — يورو';

  @override
  String get currencyGbp => 'GBP — جنيه إسترليني';

  @override
  String get currencyInr => 'INR — روبية هندية';

  @override
  String get currencyJpy => 'JPY — ين ياباني';

  @override
  String get currencySar => 'SAR — ريال سعودي';

  @override
  String get currencyTry => 'TRY — ليرة تركية';

  @override
  String get currencyUsd => 'USD — دولار أمريكي';

  @override
  String get columns => 'الأعمدة';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonClear => 'مسح';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonCopied => 'تم النسخ';

  @override
  String get commonCopy => 'نسخ';

  @override
  String get commonLoading => 'جارٍ التحميل...';

  @override
  String get commonMore => 'المزيد';

  @override
  String get commonOptional => 'اختياري';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonActionFailed => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get commonSave => 'حفظ';

  @override
  String get conditionFair => 'مقبول';

  @override
  String get conditionGood => 'جيد';

  @override
  String get conditionHistoryEmptyBody =>
      'ستظهر هنا تغييرات حالة هذا العنصر عند تسجيلها.';

  @override
  String get conditionHistoryEmptyTitle => 'لا يوجد سجل للحالة بعد';

  @override
  String get conditionHistoryLoadError =>
      'تعذر على هومي تحميل سجل الحالة. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get conditionHistoryReloadAction => 'إعادة تحميل سجل الحالة';

  @override
  String get conditionNew => 'جديد';

  @override
  String get conditionPoor => 'سيئ';

  @override
  String get confirmNewPasswordLabel => 'تأكيد كلمة المرور الجديدة';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get conflictKindAdditiveMerge => 'دمج إضافي';

  @override
  String get conflictKindIdempotencyConflict => 'تم تسجيل المزامنة بشكل مختلف';

  @override
  String get conflictKindLocalDeletedServerEdited =>
      'محذوف محلياً، معدَّل على الخادم';

  @override
  String get conflictKindLwwLocalNewer => 'النسخة المحلية أحدث';

  @override
  String get conflictKindLwwServerNewer => 'نسخة الخادم أحدث';

  @override
  String get conflictKindServerDeletedLocalEdited =>
      'محذوف من الخادم، معدَّل محلياً';

  @override
  String get conflictResolvedBadge => 'تم حل التعارض';

  @override
  String get conflictReviewLocalLabel => 'محلي';

  @override
  String get conflictReviewMarkReviewed => 'وضع علامة تمت المراجعة';

  @override
  String get conflictReviewOutboxKeyLabel => 'مفتاح الصادر';

  @override
  String get conflictReviewResolvedLabel => 'تم الحل';

  @override
  String get conflictReviewServerLabel => 'الخادم';

  @override
  String get conflictReviewSheetEmptyBody => 'المزامنة محدّثة. لا يوجد جديد.';

  @override
  String get conflictReviewSheetEmptyTitle => 'لا توجد تعارضات غير مراجَعة';

  @override
  String get conflictReviewSheetError =>
      'تعذّر تحميل التعارضات. أعد الفتح للمحاولة مجدداً.';

  @override
  String get conflictReviewSheetTitle => 'مراجعة التعارضات';

  @override
  String get conflictReviewShowMore => 'عرض المزيد';

  @override
  String get conflictReviewSnapshotDialogTitle => 'تتبع التعارض';

  @override
  String get conflictReviewWinnerLabel => 'الفائز';

  @override
  String get connected => 'متصل';

  @override
  String get connectionChecking => 'جارٍ التحقق من اتصال الخادم...';

  @override
  String get copyItemLinkTooltip => 'نسخ رابط العنصر';

  @override
  String get couldNotLoadCalendarEvents =>
      'تعذّر تحميل أحداث التقويم. اسحب للتحديث.';

  @override
  String get couldNotLoadLocation => 'تعذّر تحميل الموقع. اسحب للتحديث.';

  @override
  String get couldNotLoadTags => 'تعذّر تحميل الوسوم. اسحب للتحديث.';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get createAccountCta => 'إنشاء حساب';

  @override
  String get createdAt => 'تم الإنشاء';

  @override
  String get createSubItemMenuLabel => 'إنشاء عنصر فرعي';

  @override
  String get currenciesBootstrapErrorBody =>
      'نحتاج إلى تحميل قائمة العملات قبل المتابعة. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get currenciesBootstrapErrorTitle => 'تعذّر تحميل العملات';

  @override
  String get currenciesBootstrapLoading => 'جارٍ تحميل العملات...';

  @override
  String get currentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get customFieldsSection => 'الحقول المخصصة';

  @override
  String get dashboard => 'لوحة التحكم';

  @override
  String get dashboard3dPrinting => 'الطباعة ثلاثية الأبعاد';

  @override
  String get dashboardComingSoon => 'قريبًا';

  @override
  String get dashboardError =>
      'تعذر على هومي تحميل لوحة التحكم. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get dashboardGreetingWithoutUser => 'صباح الخير';

  @override
  String dashboardGreetingWithUser(String firstName) {
    return 'صباح الخير، $firstName';
  }

  @override
  String get dashboardHomeInventory => 'مخزون المنزل';

  @override
  String get dashboardHomePulse => 'نبض المنزل';

  @override
  String get dashboardHeroTotalValue => 'القيمة الإجمالية';

  @override
  String dashboardHeroValueCaption(String currency) {
    return 'مجموع أسعار الشراء · $currency';
  }

  @override
  String get dashboardTagsStat => 'العلامات';

  @override
  String get dashboardInventorySnapshot => 'لقطة المخزون';

  @override
  String get dashboardLoading => 'جارٍ تحميل لوحة التحكم...';

  @override
  String get dashboardLocations => 'المواقع';

  @override
  String dashboardMaintenanceAlertSemantics(String itemName, String status) {
    return 'تنبيه صيانة لـ $itemName. الحالة: $status.';
  }

  @override
  String get dashboardMaintenanceCostsLabel => 'تكاليف الصيانة';

  @override
  String get dashboardMaintenanceDue => 'الصيانة المستحقة';

  @override
  String get dashboardMaintenanceEmptyBody =>
      'ستظهر العناصر التي تحتاج إلى صيانة هنا عندما يحين وقتها.';

  @override
  String get dashboardMaintenanceEmptyTitle => 'لا توجد صيانة مستحقة';

  @override
  String get dashboardMaintenanceError =>
      'تعذر تحميل تنبيهات الصيانة. حاول تحديث هذا القسم.';

  @override
  String get dashboardMaintenanceRetry => 'إعادة تحميل تنبيهات الصيانة';

  @override
  String get dashboardMaintenanceStatusOverdue => 'متأخر';

  @override
  String get dashboardMaintenanceStatusUpcoming => 'قادم';

  @override
  String get dashboardMaintenanceTitle => 'تنبيهات الصيانة';

  @override
  String get dashboardMoreActions => 'المزيد من الإجراءات';

  @override
  String get dashboardNoActiveShoppingList => 'لا توجد قائمة تسوق نشطة';

  @override
  String get dashboardPantryExpiryEmpty =>
      'لا شيء تنتهي صلاحيته خلال الأيام السبعة القادمة';

  @override
  String dashboardShoppingProgress(int checked, int total) {
    return 'تم شطب $checked من $total عنصر';
  }

  @override
  String get dashboardShoppingQuickAddHint => 'أضف عنصرًا…';

  @override
  String dashboardUtilitiesLastReading(String date) {
    return 'آخر قراءة: $date';
  }

  @override
  String get dashboardPantryExpiryTitle => 'صلاحية المؤن';

  @override
  String get dashboardPantrySnapshot => 'لقطة المؤن';

  @override
  String get dashboardPlaceholderBody =>
      'سيظهر ملخص مخزون منزلك هنا بعد مرحلة لوحة التحكم.';

  @override
  String get dashboardPlaceholderTitle => 'لوحة التحكم قريبًا';

  @override
  String get dashboardRecentEmptyBody =>
      'ستظهر عناصر المخزون الجديدة هنا بعد إضافتها.';

  @override
  String get dashboardRecentEmptyTitle => 'لا توجد عناصر حديثة بعد';

  @override
  String get dashboardRecentError =>
      'تعذر تحميل العناصر الحديثة. حاول تحديث هذا القسم.';

  @override
  String get dashboardRecentItems => 'العناصر الحديثة';

  @override
  String get dashboardRecentRetry => 'إعادة تحميل العناصر الحديثة';

  @override
  String get dashboardRefresh => 'تحديث لوحة التحكم';

  @override
  String get dashboardRefreshing => 'جارٍ تحديث بيانات لوحة التحكم';

  @override
  String get dashboardSeeAll => 'عرض الكل';

  @override
  String get dashboardExpensesLoadError => 'تعذّر تحميل مصروفاتك.';

  @override
  String dashboardBudgetUsedSemantics(String name, String percent) {
    return '$name: تم استخدام $percent من الميزانية';
  }

  @override
  String get dashboardBudgetOverLimit => 'تجاوزت الميزانية';

  @override
  String get dashboardBudgetNoProgress => 'التقدّم غير متاح';

  @override
  String dashboardTransactionSemantics(
    String payee,
    String amount,
    String date,
  ) {
    return '$payee، $amount، $date';
  }

  @override
  String dashboardDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count يوم',
      many: 'منذ $count يومًا',
      few: 'منذ $count أيام',
      two: 'منذ يومين',
      one: 'منذ يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String dashboardLowBalanceSemantics(String account, String amount) {
    return '$account: الرصيد $amount';
  }

  @override
  String dashboardWarrantyDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متبقٍ $count يوم',
      many: 'متبقٍ $count يومًا',
      few: 'متبقٍ $count أيام',
      two: 'متبقٍ يومان',
      one: 'متبقٍ يوم واحد',
      zero: 'ينتهي اليوم',
    );
    return '$_temp0';
  }

  @override
  String get dashboardWarrantyExpired => 'منتهي الصلاحية';

  @override
  String get dashboardChartOther => 'أخرى';

  @override
  String dashboardChartMoreValues(int count) {
    return 'و$count أخرى';
  }

  @override
  String dashboardLentCountSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر معار',
      many: '$count عنصرًا معارًا',
      few: '$count عناصر معارة',
      two: 'عنصران معاران',
      one: 'عنصر واحد معار',
      zero: 'لا توجد عناصر معارة',
    );
    return '$_temp0';
  }

  @override
  String dashboardLentDueBack(String date) {
    return 'الإرجاع بحلول $date';
  }

  @override
  String get dashboardMaintenanceNoDate => 'بدون تاريخ';

  @override
  String get dashboardRetry => 'إعادة تحميل لوحة التحكم';

  @override
  String dashboardShoppingListItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عناصر',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get dashboardStatsError =>
      'تعذر تحميل إحصاءات المخزون. حاول تحديث لوحة التحكم.';

  @override
  String get dashboardStatsRetry => 'إعادة تحميل إحصاءات لوحة التحكم';

  @override
  String get dashboardTitle => 'لوحة التحكم';

  @override
  String get dashboardTopValueAssets => 'الأصول الأعلى قيمة';

  @override
  String get dashboardTotalItems => 'إجمالي العناصر';

  @override
  String get dashboardTotalValue => 'القيمة الإجمالية';

  @override
  String get dashboardUpcomingMaintenanceLabel => 'الصيانة القادمة';

  @override
  String get dashboardWarrantyPulse => 'نبض الضمان';

  @override
  String get dashboardWelcomeBack => 'مرحبًا بعودتك';

  @override
  String get days => 'أيام';

  @override
  String get decreaseQuantityTooltip => 'تقليل الكمية';

  @override
  String get delete => 'حذف';

  @override
  String get deleteAttachment => 'حذف المرفق';

  @override
  String get deleteItemAction => 'حذف العنصر';

  @override
  String get deleteItemBody =>
      'هل تريد حذف هذا العنصر من مخزونك؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get deleteItemError => 'تعذر حذف العنصر';

  @override
  String get deleteItemSuccess => 'تم حذف العنصر';

  @override
  String deleteItemTitle(String itemName) {
    return 'حذف $itemName';
  }

  @override
  String get description => 'الوصف';

  @override
  String get desktopLookupButton => 'بحث';

  @override
  String get desktopLookupEmptyValidation => 'أدخل قيمة باركود أو QR للمتابعة.';

  @override
  String get desktopLookupNoMatch => 'لم يتم العثور على عنصر مطابق لهذا الرمز.';

  @override
  String get desktopScannerBody =>
      'استخدم البحث اليدوي على سطح المكتب بإدخال قيمة باركود أو QR.';

  @override
  String get desktopScannerTitle => 'المسح بالكاميرا متاح على الأجهزة المحمولة';

  @override
  String get dismiss => 'إخفاء';

  @override
  String get displayNameLabel => 'الاسم المعروض';

  @override
  String get downloadAttachment => 'تنزيل المرفق';

  @override
  String get drawerSubAccounts => 'الحسابات';

  @override
  String get drawerSubBudgets => 'الميزانيات';

  @override
  String get drawerSubCategories => 'الفئات';

  @override
  String get drawerSubExpensesSub => 'المصروفات';

  @override
  String get drawerSubFormat => 'التنسيق';

  @override
  String get drawerSubLocations => 'المواقع';

  @override
  String get drawerSubManufacturers => 'المصنعون';

  @override
  String get drawerSubMap => 'الخريطة';

  @override
  String get drawerSubMaterials => 'المواد';

  @override
  String get drawerSubOverview => 'نظرة عامة';

  @override
  String get drawerSubPrinters => 'الطابعات';

  @override
  String get drawerSubSettings => 'الإعدادات';

  @override
  String get drawerSubSpools => 'البكرات / الزجاجات';

  @override
  String get drawerSubStatistics => 'الإحصائيات';

  @override
  String get drawerSubSubscriptions => 'الاشتراكات';

  @override
  String get drawerSubTags => 'الوسوم';

  @override
  String get drawerSubTemplates => 'القوالب';

  @override
  String get drawerSubTransactions => 'المعاملات';

  @override
  String get duplicateItemConfirm => 'تكرار';

  @override
  String get duplicateItemCopyAttachments => 'نسخ المرفقات';

  @override
  String get duplicateItemCopyChildren => 'نسخ العناصر الفرعية';

  @override
  String get duplicateItemCopyCustomFields => 'نسخ الحقول المخصصة';

  @override
  String get duplicateItemCopyMaintenance => 'نسخ سجلات الصيانة';

  @override
  String get duplicateItemDialogBody => 'اختر ما تريد نسخه إلى العنصر الجديد.';

  @override
  String get duplicateItemDialogTitle => 'تكرار العنصر';

  @override
  String get duplicateItemKeepOriginal => 'الاحتفاظ بالأصل';

  @override
  String get duplicateItemMenuLabel => 'تكرار العنصر';

  @override
  String get duplicateItemNameSuffix => 'لاحقة الاسم';

  @override
  String get duplicateItemQuantityBehavior => 'الكمية';

  @override
  String get duplicateItemQuantityKeep => 'الاحتفاظ بالكمية الأصلية';

  @override
  String get duplicateItemQuantityReset => 'إعادة الضبط إلى 1';

  @override
  String get edit => 'تعديل';

  @override
  String get editProfileAction => 'تعديل';

  @override
  String get editProfileError =>
      'تعذّر على هومي تحديث ملفك الشخصي. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get editProfileTitle => 'تعديل الملف الشخصي';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailAddressLabel => 'البريد الإلكتروني';

  @override
  String get emailInvalidFormat => 'أدخل عنوان بريد إلكتروني صالح';

  @override
  String get emptyInventoryScreensBody =>
      'الأساس جاهز. ستظهر شاشات الميزات في المراحل التالية.';

  @override
  String get emptyInventoryScreensTitle => 'لا توجد شاشات مخزون بعد';

  @override
  String get equipmentModule => 'المعدات';

  @override
  String get error => 'خطأ';

  @override
  String get expensesAddCategoryCta => 'إضافة فئة';

  @override
  String get expensesAddCategoryTitle => 'إضافة فئة';

  @override
  String get expensesAddCategoryTooltip => 'إضافة فئة';

  @override
  String get expensesAddExplorerCta => 'مستكشف جديد';

  @override
  String get expensesAddTagCta => 'إضافة وسم';

  @override
  String get expensesAddTagGroupCta => 'إضافة مجموعة';

  @override
  String get expensesAddTemplateCta => 'إضافة قالب';

  @override
  String get expensesAddWalletCta => 'إضافة محفظة';

  @override
  String get expensesAddWalletTitle => 'إضافة محفظة';

  @override
  String get expensesAddWalletTooltip => 'إضافة محفظة';

  @override
  String get expensesArchivedBadge => 'مؤرشفة';

  @override
  String get expensesArchiveWalletBody =>
      'المحافظ المؤرشفة مخفية من العروض النشطة. يمكنك إلغاء الأرشفة في أي وقت.';

  @override
  String get expensesArchiveWalletCancel => 'الاحتفاظ بالمحفظة';

  @override
  String get expensesArchiveWalletConfirm => 'أرشفة المحفظة';

  @override
  String get expensesArchiveWalletError => 'تعذّر أرشفة المحفظة. حاول مجدداً.';

  @override
  String get expensesArchiveWalletTitle => 'أرشفة المحفظة؟';

  @override
  String get expensesArchiveWalletTooltip => 'أرشفة المحفظة';

  @override
  String get expensesBudgetAddTitle => 'ميزانية جديدة';

  @override
  String get expensesBudgetAlertThresholdHint => 'مثال: 0.75 لـ 75%';

  @override
  String get expensesBudgetAlertThresholdLabel => 'تنبيه عند';

  @override
  String get expensesBudgetAmountInvalid => 'أدخل مبلغاً موجباً صحيحاً';

  @override
  String get expensesBudgetAmountLabel => 'المبلغ';

  @override
  String get expensesBudgetCategoryLabel => 'الفئة';

  @override
  String get expensesBudgetCategoryRequired => 'اختر فئة';

  @override
  String get expensesBudgetCurrencyLabel => 'العملة';

  @override
  String get expensesBudgetDeleteBody => 'سيؤدي ذلك إلى حذف الميزانية نهائياً.';

  @override
  String get expensesBudgetDeleteCancel => 'إبقاء';

  @override
  String get expensesBudgetDeleteConfirm => 'حذف';

  @override
  String get expensesBudgetDeletedSuccess => 'تم حذف الميزانية';

  @override
  String get expensesBudgetDeleteError => 'تعذّر حذف الميزانية. حاول مجدداً.';

  @override
  String get expensesBudgetDeleteTitle => 'حذف الميزانية';

  @override
  String get expensesBudgetEditTitle => 'تعديل الميزانية';

  @override
  String get expensesBudgetEndDateLabel => 'تاريخ النهاية';

  @override
  String get expensesBudgetLimitInvalid => 'أدخل مبلغاً صحيحاً وموجباً';

  @override
  String get expensesBudgetLimitLabel => 'حد الإنفاق';

  @override
  String get expensesBudgetLimitRequired => 'حد الإنفاق مطلوب';

  @override
  String get expensesBudgetListEmpty => 'لا توجد ميزانيات بعد';

  @override
  String get expensesBudgetListEmptyBody => 'أنشئ ميزانية لبدء تتبع إنفاقك.';

  @override
  String get expensesBudgetListLoadError =>
      'تعذّر تحميل الميزانيات. حاول مجدداً.';

  @override
  String get expensesBudgetNameLabel => 'اسم الميزانية';

  @override
  String get expensesBudgetNameRequired => 'الاسم مطلوب';

  @override
  String get expensesBudgetPeriodCustom => 'مخصص';

  @override
  String get expensesBudgetPeriodEndLabel => 'نهاية الفترة (YYYY-MM-DD)';

  @override
  String get expensesBudgetPeriodLabel => 'الفترة';

  @override
  String get expensesBudgetPeriodMonthly => 'شهري';

  @override
  String get expensesBudgetPeriodStartLabel => 'بداية الفترة (YYYY-MM-DD)';

  @override
  String get expensesBudgetPeriodWeekly => 'أسبوعي';

  @override
  String expensesBudgetProgressLabel(String percent) {
    return '$percent% مستخدم';
  }

  @override
  String expensesBudgetProgressOf(String current, String limit) {
    return '$current من $limit';
  }

  @override
  String get expensesBudgetRepeatCycleLabel => 'التكرار';

  @override
  String get expensesBudgetRolloverLabel => 'ترحيل الميزانية غير المستخدمة';

  @override
  String get expensesBudgetSave => 'حفظ الميزانية';

  @override
  String get expensesBudgetSavedSuccess => 'تم حفظ الميزانية';

  @override
  String get expensesBudgetSaveError => 'تعذّر حفظ الميزانية. حاول مجدداً.';

  @override
  String get expensesBudgetsEmpty => 'لا توجد ميزانيات نشطة.';

  @override
  String get expensesBudgetsManage => 'إدارة';

  @override
  String get expensesBudgetStartDateLabel => 'تاريخ البداية';

  @override
  String get expensesBudgetsTitle => 'الميزانيات';

  @override
  String get expensesBudgetTitle => 'الميزانيات';

  @override
  String get expensesBudgetUpdatedSuccess => 'تم تحديث الميزانية';

  @override
  String get expensesCalculatorConfirm => 'استخدام النتيجة';

  @override
  String get expensesCalculatorTitle => 'الحاسبة';

  @override
  String get expensesCategoriesEmpty => 'لا توجد فئات بعد';

  @override
  String get expensesCategoriesEmptyBody => 'أضف فئات لتنظيم نفقاتك.';

  @override
  String get expensesCategoriesLoadError => 'تعذّر تحميل الفئات. حاول مجدداً.';

  @override
  String get expensesCategoriesTitle => 'الفئات';

  @override
  String expensesCategoryChildCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئات فرعية',
      one: 'فئة فرعية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get expensesCategoryColorLabel => 'اللون';

  @override
  String get expensesCategoryIconLabel => 'الأيقونة';

  @override
  String get expensesCategoryInvalidParent =>
      'لا يمكن تعيين هذه الفئة كفئة أم لنفسها';

  @override
  String get expensesCategoryNameHint => 'مثال: البقالة';

  @override
  String get expensesCategoryNameLabel => 'الاسم';

  @override
  String get expensesCategoryNameRequired => 'الاسم مطلوب';

  @override
  String get expensesCategoryNoParent => 'لا شيء (فئة رئيسية)';

  @override
  String get expensesCategoryParentLabel => 'الفئة الأم';

  @override
  String get expensesCategoryReorderEmpty => 'لا توجد فئات لإعادة ترتيبها';

  @override
  String get expensesCategoryReorderTitle => 'إعادة ترتيب الفئات';

  @override
  String get expensesCategoryResetDefaults => 'إعادة التعيين إلى الافتراضي';

  @override
  String get expensesCategoryResetDefaultsConfirm =>
      'سيؤدي ذلك إلى استبدال جميع الفئات بالمجموعة الافتراضية. هل تريد المتابعة؟';

  @override
  String get expensesCategorySave => 'حفظ الفئة';

  @override
  String get expensesCategorySaveChanges => 'حفظ التغييرات';

  @override
  String get expensesCategorySavedSuccess => 'تم حفظ الفئة';

  @override
  String get expensesCategorySaveError => 'تعذّر حفظ الفئة. حاول مجدداً.';

  @override
  String get expensesCategoryUpdatedSuccess => 'تم حفظ التغييرات';

  @override
  String get expensesDashboardActiveBudgets => 'الميزانيات';

  @override
  String get expensesDashboardEmpty =>
      'لا توجد مصروفات بعد — اضغط + لإضافة معاملة.';

  @override
  String get expensesDashboardLowestBalance => 'أدنى رصيد';

  @override
  String get expensesDashboardNetThisMonth => 'هذا الشهر';

  @override
  String get expensesDashboardRetry => 'إعادة المحاولة';

  @override
  String get expensesDashboardSeeAll => 'عرض الكل';

  @override
  String get expensesDashboardTitle => 'المصروفات';

  @override
  String get expensesDebtAddTitle => 'دين جديد';

  @override
  String get expensesDebtAmountInvalid => 'أدخل مبلغاً صحيحاً وموجباً';

  @override
  String get expensesDebtAmountLabel => 'المبلغ';

  @override
  String get expensesDebtAmountRequired => 'المبلغ مطلوب';

  @override
  String get expensesDebtCounterpartyHint => 'اسم الشخص أو المنظمة';

  @override
  String get expensesDebtCounterpartyLabel => 'الطرف المقابل';

  @override
  String get expensesDebtCounterpartyRequired => 'اسم الطرف المقابل مطلوب';

  @override
  String get expensesDebtCurrencyLabel => 'العملة';

  @override
  String get expensesDebtCurrencyRequired => 'العملة مطلوبة';

  @override
  String get expensesDebtDeleteBody => 'سيؤدي ذلك إلى حذف سجل الدين نهائياً.';

  @override
  String get expensesDebtDeleteConfirm => 'حذف';

  @override
  String get expensesDebtDeletedSuccess => 'تم حذف الدين';

  @override
  String get expensesDebtDeleteError => 'تعذّر حذف الدين. حاول مجدداً.';

  @override
  String get expensesDebtDeleteTitle => 'حذف الدين';

  @override
  String get expensesDebtDirectionIOwe => 'أنا مدين';

  @override
  String get expensesDebtDirectionLabel => 'الاتجاه';

  @override
  String get expensesDebtDirectionOwedToMe => 'مستحق لي';

  @override
  String get expensesDebtDueDateLabel => 'تاريخ الاستحقاق';

  @override
  String get expensesDebtEditTitle => 'تعديل الدين';

  @override
  String get expensesDebtListEmpty => 'لا توجد ديون مسجّلة';

  @override
  String get expensesDebtListEmptyBody =>
      'تتبع الأموال التي تدين بها أو المستحقة لك.';

  @override
  String get expensesDebtListLoadError => 'تعذّر تحميل الديون. حاول مجدداً.';

  @override
  String get expensesDebtNotesLabel => 'ملاحظات';

  @override
  String get expensesDebtSave => 'حفظ الدين';

  @override
  String get expensesDebtSavedSuccess => 'تم حفظ الدين';

  @override
  String get expensesDebtSaveError => 'تعذّر حفظ الدين. حاول مجدداً.';

  @override
  String get expensesDebtSettleBody => 'تأكيد تسوية هذا الدين.';

  @override
  String get expensesDebtSettleCancel => 'إلغاء';

  @override
  String get expensesDebtSettleConfirm => 'تسوية';

  @override
  String get expensesDebtSettledSuccess => 'تم تسجيل تسوية الدين';

  @override
  String get expensesDebtSettleError => 'تعذّر تسوية الدين. حاول مجدداً.';

  @override
  String get expensesDebtSettleTitle => 'تسجيل التسوية';

  @override
  String get expensesDebtStatusOutstanding => 'قائم';

  @override
  String get expensesDebtStatusSettled => 'مسوّى';

  @override
  String get expensesDebtTitle => 'الديون';

  @override
  String get expensesDebtUpdatedSuccess => 'تم تحديث الدين';

  @override
  String get expensesDeleteCategoryBody => 'لا يمكن التراجع عن هذا.';

  @override
  String get expensesDeleteCategoryBodyWithTransactions =>
      'لا يمكن التراجع عن هذا. ستصبح المعاملات الموجودة بدون فئة.';

  @override
  String get expensesDeleteCategoryCancel => 'الاحتفاظ بالفئة';

  @override
  String get expensesDeleteCategoryConfirm => 'حذف الفئة';

  @override
  String get expensesDeleteCategoryError => 'تعذّر حذف الفئة. حاول مجدداً.';

  @override
  String get expensesDeleteCategorySuccess => 'تم حذف الفئة';

  @override
  String get expensesDeleteCategoryTitle => 'حذف الفئة؟';

  @override
  String get expensesDeleteTagCancel => 'إبقاء الوسم';

  @override
  String get expensesDeleteTagConfirm => 'حذف الوسم';

  @override
  String get expensesDeleteTagGroupBody =>
      'ستبقى الوسوم داخل المجموعة لكنها تصبح غير مرتبطة.';

  @override
  String get expensesDeleteTagGroupCancel => 'إبقاء المجموعة';

  @override
  String get expensesDeleteTagGroupConfirm => 'حذف المجموعة';

  @override
  String get expensesDeleteTagGroupTitle => 'حذف مجموعة الوسوم؟';

  @override
  String get expensesDeleteTagTitle => 'حذف الوسم؟';

  @override
  String get expensesDeleteWalletBody =>
      'لا يمكن التراجع عن هذا. ستُحذف جميع بيانات المحفظة.';

  @override
  String get expensesDeleteWalletCancel => 'الاحتفاظ بالمحفظة';

  @override
  String get expensesDeleteWalletConfirm => 'حذف المحفظة';

  @override
  String get expensesDeleteWalletTitle => 'حذف المحفظة؟';

  @override
  String get expensesDeleteWalletTooltip => 'حذف المحفظة';

  @override
  String get expensesEditCategoryTitle => 'تعديل الفئة';

  @override
  String get expensesEditTemplateCta => 'تعديل القالب';

  @override
  String get expensesEditWalletTitle => 'تعديل المحفظة';

  @override
  String get expensesEditWalletTooltip => 'تعديل المحفظة';

  @override
  String get expensesEventAddTitle => 'حدث جديد';

  @override
  String get expensesEventDeleteBody =>
      'سيتم حذف الحدث. لن تُحذف المعاملات المرتبطة به.';

  @override
  String get expensesEventDeleteConfirm => 'حذف';

  @override
  String get expensesEventDeletedSuccess => 'تم حذف الحدث';

  @override
  String get expensesEventDeleteError => 'تعذّر حذف الحدث. حاول مجدداً.';

  @override
  String get expensesEventDeleteTitle => 'حذف الحدث';

  @override
  String get expensesEventDescriptionLabel => 'الوصف';

  @override
  String get expensesEventEditTitle => 'تعديل الحدث';

  @override
  String get expensesEventEndDateLabel => 'تاريخ النهاية';

  @override
  String get expensesEventLinkedTransactionsEmpty =>
      'لا توجد معاملات مرتبطة بعد';

  @override
  String get expensesEventLinkedTransactionsLabel => 'المعاملات المرتبطة';

  @override
  String get expensesEventLinkError => 'تعذّر ربط المعاملة. حاول مجدداً.';

  @override
  String get expensesEventLinkSuccess => 'تم ربط المعاملة';

  @override
  String get expensesEventLinkTransactionsDone => 'تم';

  @override
  String get expensesEventLinkTransactionsTitle => 'ربط المعاملات';

  @override
  String get expensesEventListEmpty => 'لا توجد أحداث بعد';

  @override
  String get expensesEventListEmptyBody =>
      'أنشئ حدثاً لتجميع المعاملات ذات الصلة.';

  @override
  String get expensesEventListLoadError => 'تعذّر تحميل الأحداث. حاول مجدداً.';

  @override
  String get expensesEventNameLabel => 'اسم الحدث';

  @override
  String get expensesEventNameRequired => 'اسم الحدث مطلوب';

  @override
  String get expensesEventSave => 'حفظ الحدث';

  @override
  String get expensesEventSavedSuccess => 'تم حفظ الحدث';

  @override
  String get expensesEventSaveError => 'تعذّر حفظ الحدث. حاول مجدداً.';

  @override
  String get expensesEventStartDateLabel => 'تاريخ البداية';

  @override
  String get expensesEventTitle => 'الأحداث المالية';

  @override
  String get expensesEventTotalSpendLabel => 'إجمالي الإنفاق';

  @override
  String get expensesEventUnlinkError =>
      'تعذّر إلغاء ربط المعاملة. حاول مجدداً.';

  @override
  String get expensesEventUnlinkSuccess => 'تم إلغاء ربط المعاملة';

  @override
  String get expensesEventUpdatedSuccess => 'تم تحديث الحدث';

  @override
  String get expensesExchangeRateHistoryCta => 'السجل';

  @override
  String get expensesExchangeRateHistoryEmpty => 'لا يوجد سجل بعد';

  @override
  String get expensesExchangeRateHistoryTitle => 'سعر الصرف السابق';

  @override
  String get expensesExchangeRateLoadError => 'تعذّر تحميل أسعار الصرف.';

  @override
  String get expensesExchangeRateRangeChip1Y => 'سنة';

  @override
  String get expensesExchangeRateRangeChip24H => '٢٤س';

  @override
  String get expensesExchangeRateRangeChip30D => '٣٠ي';

  @override
  String get expensesExchangeRateRangeChip7D => '٧ي';

  @override
  String get expensesExchangeRateRangeChip90D => '٩٠ي';

  @override
  String get expensesExchangeRateRefreshCta => 'تحديث';

  @override
  String get expensesExchangeRateRefreshError =>
      'تعذّر التحديث من المصدر. حاول لاحقاً.';

  @override
  String expensesExchangeRateRefreshSuccess(int count, String s) {
    return 'تم التحديث من $count مصدر$s';
  }

  @override
  String get expensesExchangeRatesEmpty => 'لا توجد أسعار صرف بعد';

  @override
  String get expensesExchangeRatesEmptyBody =>
      'حدّث الأسعار بعد إضافة حسابات بعملات مختلفة.';

  @override
  String get expensesExchangeRateSetCancel => 'إلغاء';

  @override
  String get expensesExchangeRateSetCta => 'تخصيص';

  @override
  String get expensesExchangeRateSetDialogTitle => 'تخصيص سعر الصرف';

  @override
  String get expensesExchangeRateSetFromLabel => 'من';

  @override
  String get expensesExchangeRateSetRateHint => 'مثال: 1.10';

  @override
  String get expensesExchangeRateSetRateLabel => 'السعر';

  @override
  String get expensesExchangeRateSetRequired => 'الحقول من وإلى والسعر مطلوبة.';

  @override
  String get expensesExchangeRateSetSave => 'حفظ';

  @override
  String get expensesExchangeRateSetSaved => 'تم حفظ السعر المخصص';

  @override
  String get expensesExchangeRateSetSaveError => 'تعذّر حفظ السعر المخصص.';

  @override
  String get expensesExchangeRateSetToLabel => 'إلى';

  @override
  String get expensesExchangeRateSourceCustom => 'مخصص';

  @override
  String get expensesExchangeRatesTitle => 'أسعار الصرف';

  @override
  String get expensesExplorerCancel => 'إلغاء';

  @override
  String get expensesExplorerChartTypeAsset => 'اتجاهات الأصول';

  @override
  String get expensesExplorerChartTypeCategory => 'توزيع الفئات';

  @override
  String get expensesExplorerChartTypeHeatmap => 'خريطة النشاط الحرارية';

  @override
  String get expensesExplorerChartTypeLabel => 'نوع الرسم البياني';

  @override
  String get expensesExplorerChartTypeSankey => 'تدفق الدخل → المصروف';

  @override
  String get expensesExplorerChartTypeTrend => 'الاتجاه الشهري';

  @override
  String get expensesExplorerDeleteConfirmBody =>
      'سيؤدي ذلك إلى إزالة المستكشف ونتائجه نهائيًا.';

  @override
  String get expensesExplorerDeleteConfirmTitle => 'حذف المستكشف؟';

  @override
  String get expensesExplorerDeleteCta => 'حذف';

  @override
  String get expensesExplorerDescriptionLabel => 'الوصف (اختياري)';

  @override
  String get expensesExplorerDisplayOrderLabel => 'ترتيب العرض';

  @override
  String get expensesExplorerEndTimeLabel => 'تاريخ الانتهاء';

  @override
  String get expensesExplorerFavoriteLabel => 'وضع علامة كمفضلة';

  @override
  String get expensesExplorerFormCreateTitle => 'مستكشف جديد';

  @override
  String get expensesExplorerFormEditTitle => 'تعديل المستكشف';

  @override
  String get expensesExplorerNameLabel => 'الاسم';

  @override
  String get expensesExplorerPinnedLabel => 'تثبيت في الأعلى';

  @override
  String get expensesExplorerResultsColumnCount => 'العدد';

  @override
  String get expensesExplorerResultsColumnDimension => 'البُعد';

  @override
  String get expensesExplorerResultsColumnExpense => 'المصروف';

  @override
  String get expensesExplorerResultsColumnIncome => 'الدخل';

  @override
  String get expensesExplorerResultsColumnNet => 'الصافي';

  @override
  String get expensesExplorerResultsEmpty => 'لا توجد نتائج بعد';

  @override
  String get expensesExplorerResultsEmptyBody =>
      'أعد تشغيل هذا المستكشف لملء الصفوف.';

  @override
  String get expensesExplorerResultsLoadError => 'تعذّر تحميل النتائج.';

  @override
  String get expensesExplorerResultsRerun => 'إعادة التشغيل';

  @override
  String get expensesExplorerResultsTitle => 'نتائج المستكشف';

  @override
  String get expensesExplorerSave => 'حفظ';

  @override
  String get expensesExplorerSaveError => 'تعذّر حفظ المستكشف.';

  @override
  String get expensesExplorersEmpty => 'لا توجد مستكشفات بعد';

  @override
  String get expensesExplorersEmptyBody =>
      'احفظ استعلام إحصاءات كمستشف وأعد تشغيله من هنا في أي وقت.';

  @override
  String get expensesExplorersLoadError => 'تعذّر تحميل المستكشفات.';

  @override
  String get expensesExplorerStartTimeLabel => 'تاريخ البدء';

  @override
  String get expensesExplorersTitle => 'المستكشفات';

  @override
  String get expensesExplorerTypeLabel => 'نوع المعاملة';

  @override
  String get expensesFormatCalendarGregorian => 'ميلادي';

  @override
  String get expensesFormatCalendarJalali => 'هجري شمسي';

  @override
  String get expensesFormatCalendarLabel => 'نظام التقويم';

  @override
  String get expensesFormatCalendarLunar => 'تعليق قمري';

  @override
  String get expensesFormatDateFormatHelper => 'مثال: yyyy-MM-dd أو dd/MM/yyyy';

  @override
  String get expensesFormatDateFormatLabel => 'تنسيق التاريخ';

  @override
  String get expensesFormatDateSection => 'التاريخ والوقت';

  @override
  String get expensesFormatDecimalPrecisionLabel => 'دقة الكسور العشرية';

  @override
  String get expensesFormatFirstDayLabel => 'أول يوم في الأسبوع';

  @override
  String get expensesFormatFirstDayMonday => 'الإثنين';

  @override
  String get expensesFormatFirstDaySunday => 'الأحد';

  @override
  String get expensesFormatFiscalYearNone => 'غير محدد';

  @override
  String get expensesFormatFiscalYearSection => 'السنة المالية';

  @override
  String get expensesFormatFiscalYearStartLabel => 'شهر بداية السنة المالية';

  @override
  String get expensesFormatFiscalYearLabel => 'مالي';

  @override
  String get expensesClustersTitle => 'مجموعات التجار';

  @override
  String get expensesClustersEmpty => 'لا توجد مجموعات بانتظار المراجعة.';

  @override
  String get expensesClustersStatusFilter => 'الحالة';

  @override
  String get expensesClusterAcceptTitle => 'قبول المجموعة';

  @override
  String get expensesClusterAcceptCanonicalNameLabel => 'الاسم الموحّد';

  @override
  String get expensesClusterAcceptCanonicalNameRequired =>
      'الاسم الموحّد مطلوب';

  @override
  String get expensesClusterAcceptCategoryOptional => 'معرّف التصنيف (اختياري)';

  @override
  String expensesClusterMembers(int memberCount, int transactionCount) {
    return '$memberCount أعضاء · $transactionCount معاملة';
  }

  @override
  String get expensesClusterAlreadyProcessed =>
      'تمت معالجة هذه المجموعة بالفعل.';

  @override
  String get expensesClusterNotFound => 'المجموعة غير موجودة.';

  @override
  String get expensesNormalizationRulesTitle => 'قواعد التطبيع';

  @override
  String get expensesNormalizationRulesEmpty => 'لا توجد قواعد تطبيع بعد.';

  @override
  String get expensesNormalizationRulesActiveToggle => 'نشطة';

  @override
  String get expensesNormalizationRulesColPattern => 'النمط المصدر';

  @override
  String get expensesNormalizationRulesColReplacement => 'الاستبدال';

  @override
  String get expensesNormalizationRulesColTarget => 'الحقل المستهدف';

  @override
  String get expensesEnvelopesTitle => 'المظاريف';

  @override
  String moneyCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة',
      many: '$count فئة',
      few: '$count فئات',
      two: 'فئتان',
      one: 'فئة واحدة',
      zero: 'لا توجد فئات',
    );
    return '$_temp0';
  }

  @override
  String moneyEnvelopesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مظروف',
      many: '$count مظروفاً',
      few: '$count مظاريف',
      two: 'مظروفان',
      one: 'مظروف واحد',
      zero: 'لا مظاريف',
    );
    return '$_temp0';
  }

  @override
  String moneyTagsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعة',
      many: '$count مجموعة',
      few: '$count مجموعات',
      two: 'مجموعتان',
      one: 'مجموعة واحدة',
      zero: 'لا مجموعات',
    );
    return '$_temp0';
  }

  @override
  String get expensesEnvelopesEmpty =>
      'لا توجد مظاريف بعد. أنشئ واحداً لبدء الميزانية.';

  @override
  String get expensesEnvelopesAdd => 'مظروف جديد';

  @override
  String get expensesEnvelopeStatusFilter => 'الحالة';

  @override
  String get expensesEnvelopeShowArchived => 'عرض المؤرشف';

  @override
  String get expensesEnvelopeKindGoal => 'هدف';

  @override
  String get expensesEnvelopeKindExpense => 'مصروف';

  @override
  String get expensesEnvelopeCadenceMonthly => 'شهري';

  @override
  String get expensesEnvelopeCadenceBiweekly => 'كل أسبوعين';

  @override
  String get expensesEnvelopeCadenceWeekly => 'أسبوعي';

  @override
  String get expensesEnvelopeFormNameLabel => 'الاسم';

  @override
  String get expensesEnvelopeFormTargetLabel => 'المبلغ المستهدف (سنت)';

  @override
  String get expensesEnvelopeFormCurrencyLabel => 'العملة (ISO 4217)';

  @override
  String get expensesEnvelopeFormFundingAccountLabel => 'معرّف حساب التمويل';

  @override
  String get expensesEnvelopeFormDueDateLabel => 'تاريخ الاستحقاق';

  @override
  String get expensesEnvelopeFormRolloverLabel => 'ترحيل الفائض';

  @override
  String get expensesEnvelopeFormNotesLabel => 'ملاحظات';

  @override
  String get expensesEnvelopeFormValidationRequired => 'مطلوب';

  @override
  String get expensesEnvelopeForecastTitle => 'التوقع';

  @override
  String get expensesEnvelopeForecastBehind => 'متأخر';

  @override
  String get expensesEnvelopeForecastOnTrack => 'في المسار';

  @override
  String get expensesEnvelopeForecastAhead => 'متقدم';

  @override
  String get expensesEnvelopeFundingEventsTitle => 'أحداث التمويل';

  @override
  String get expensesEnvelopeFundingEventApplied => 'مُطبَّق';

  @override
  String get expensesEnvelopeFundingEventSkipped => 'تم التخطي';

  @override
  String get expensesEnvelopeFundingEventPending => 'قيد الانتظار';

  @override
  String get expensesEnvelopeArchiveTitle => 'أرشفة المظروف';

  @override
  String get expensesEnvelopeArchiveBody =>
      'هذه أرشفة ناعمة في اتجاه واحد. سيتم إخفاء المظروف من القائمة الافتراضية.';

  @override
  String get expensesEnvelopeCurrentBalance => 'الرصيد الحالي';

  @override
  String get expensesEnvelopeTargetAmount => 'الهدف';

  @override
  String get expensesEnvelopeSavedSuccess => 'تم حفظ المظروف';

  @override
  String get expensesEnvelopeArchivedSuccess => 'تمت أرشفة المظروف';

  @override
  String get expensesFormatLoadError => 'تعذّر تحميل تفضيلات التنسيق.';

  @override
  String get expensesFormatNegativeFormatLabel => 'تنسيق الأرقام السالبة';

  @override
  String get expensesFormatNegativeMinus => '-10';

  @override
  String get expensesFormatNegativeNone => '10';

  @override
  String get expensesFormatNegativeParens => '(10)';

  @override
  String get expensesFormatNumberFormatHelper => 'مثال: 1,234.56';

  @override
  String get expensesFormatNumberFormatLabel => 'تنسيق الأرقام';

  @override
  String get expensesFormatNumberSection => 'الأرقام';

  @override
  String get expensesFormatSavedSuccess => 'تم حفظ تفضيلات التنسيق';

  @override
  String get expensesFormatSaveError => 'تعذّر حفظ تفضيلات التنسيق.';

  @override
  String get expensesFormatTime12h => '12 ساعة';

  @override
  String get expensesFormatTime24h => '24 ساعة';

  @override
  String get expensesFormatTimeFormatLabel => 'تنسيق الوقت';

  @override
  String get expensesFormatTitle => 'تفضيلات التنسيق';

  @override
  String get expensesFormatSubtitle =>
      'تخصيص تنسيقات التاريخ والوقت والأرقام والسنة المالية لمجموعتك.';

  @override
  String get expensesFormatPreviewSection => 'معاينة مباشرة للتنسيق';

  @override
  String get expensesFormatPreviewSubtitle =>
      'عرض توضيحي لخيارات التنسيق الحالية';

  @override
  String get expensesFormatPreviewDate => 'تاريخ توضيحي';

  @override
  String get expensesFormatPreviewTime => 'وقت توضيحي';

  @override
  String get expensesFormatPreviewNumber => 'رقم توضيحي';

  @override
  String get expensesFormatPreviewNegative => 'رقم سالب توضيحي';

  @override
  String get expensesFormatReset => 'إعادة ضبط المسودة';

  @override
  String get expensesFormatPresetsLabel => 'نماذج شائعة';

  @override
  String get expensesFormatRetry => 'إعادة المحاولة';

  @override
  String get expensesFormatMonthJan => 'يناير (1)';

  @override
  String get expensesFormatMonthFeb => 'فبراير (2)';

  @override
  String get expensesFormatMonthMar => 'مارس (3)';

  @override
  String get expensesFormatMonthApr => 'أبريل (4)';

  @override
  String get expensesFormatMonthMay => 'مايو (5)';

  @override
  String get expensesFormatMonthJun => 'يونيو (6)';

  @override
  String get expensesFormatMonthJul => 'يوليو (7)';

  @override
  String get expensesFormatMonthAug => 'أغسطس (8)';

  @override
  String get expensesFormatMonthSep => 'سبتمبر (9)';

  @override
  String get expensesFormatMonthOct => 'أكتوبر (10)';

  @override
  String get expensesFormatMonthNov => 'نوفمبر (11)';

  @override
  String get expensesFormatMonthDec => 'ديسمبر (12)';

  @override
  String get expensesSettingsTitle => 'الإعدادات';

  @override
  String get expensesSettingsTabTags => 'الوسوم';

  @override
  String get expensesSettingsTabTemplates => 'القوالب';

  @override
  String get expensesSettingsTabExchangeRates => 'أسعار الصرف';

  @override
  String get expensesSettingsTabExplorer => 'المستكشفات';

  @override
  String get expensesSettingsTabImport => 'الاستيراد';

  @override
  String get expensesSettingsTabPreferences => 'التفضيلات';

  @override
  String get expensesSettingsSaveCta => 'حفظ';

  @override
  String get expensesImportAccountIdLabel => 'معرّف الحساب';

  @override
  String get expensesImportBatchesEmpty => 'لا توجد دفعات استيراد بعد.';

  @override
  String get expensesImportBatchesLoadError => 'تعذّر تحميل دفعات الاستيراد.';

  @override
  String get expensesImportConfirmError => 'تعذّر تنفيذ الاستيراد.';

  @override
  String get expensesImportEmptyPreview =>
      'لا توجد معاينة بعد. اختر ملفاً ثم اضغط معاينة.';

  @override
  String get expensesImportFormatLabel => 'الصيغة';

  @override
  String get expensesImportPickFile => 'اختر ملفاً';

  @override
  String get expensesImportPickFileHint => 'اختر ملف CSV / OFX / QIF من جهازك.';

  @override
  String get expensesImportPreviewError => 'تعذّر معاينة الملف.';

  @override
  String expensesImportResultSummary(
    Object failed,
    Object inserted,
    Object skipped,
  ) {
    return 'تم استيراد $inserted، تم تخطي $skipped، فشل $failed';
  }

  @override
  String get expensesImportJobQueued => 'تم إدراج الاستيراد في قائمة الانتظار';

  @override
  String get expensesImportJobProcessing => 'جارٍ المعالجة…';

  @override
  String get expensesImportJobCompleted => 'اكتمل الاستيراد';

  @override
  String get expensesImportJobFailed => 'فشل الاستيراد';

  @override
  String get expensesImportJobCancelled => 'تم إلغاء الاستيراد';

  @override
  String get expensesImportJobStalled =>
      'تعطّل الاستيراد — الخادم لا يُحرز تقدماً. حاول مجدداً.';

  @override
  String get expensesImportJobRetry => 'إعادة المحاولة';

  @override
  String expensesImportJobProgress(
    int rowsProcessed,
    int totalRows,
    int inserted,
    int skipped,
    int failed,
  ) {
    return 'تمت معالجة $rowsProcessed/$totalRows · مُدرج $inserted، تم التخطي $skipped، فشل $failed';
  }

  @override
  String get expensesImportRollback => 'استعادة';

  @override
  String get expensesImportRollbackConfirm =>
      'هل تريد التراجع عن دفعة الاستيراد هذه؟';

  @override
  String expensesImportRollbackDone(Object count) {
    return 'تم التراجع عن $count معاملة.';
  }

  @override
  String get expensesImportRuleCancel => 'إلغاء';

  @override
  String get expensesImportRuleCategoryLabel => 'معرّف التصنيف (اختياري)';

  @override
  String get expensesImportRuleDelete => 'حذف';

  @override
  String get expensesImportRuleDeleted => 'تم حذف القاعدة';

  @override
  String get expensesImportRuleEdit => 'تعديل القاعدة';

  @override
  String get expensesImportRuleNew => 'قاعدة جديدة';

  @override
  String get expensesImportRulePatternHint => 'مثال: *amazon*';

  @override
  String get expensesImportRulePatternLabel => 'نمط المستفيد';

  @override
  String get expensesImportRulePriorityLabel => 'الأولوية';

  @override
  String get expensesImportRuleSave => 'حفظ';

  @override
  String get expensesImportRuleSaved => 'تم حفظ القاعدة';

  @override
  String get expensesImportRuleSaveError => 'تعذّر حفظ القاعدة.';

  @override
  String get expensesImportRulesEmpty => 'لا توجد قواعد استيراد بعد.';

  @override
  String get expensesImportRulesLoadError => 'تعذّر تحميل قواعد الاستيراد.';

  @override
  String get expensesImportRunConfirm => 'تأكيد الاستيراد';

  @override
  String get expensesImportRunPreview => 'معاينة';

  @override
  String get expensesImportTabBatches => 'الدفعات';

  @override
  String get expensesImportTabPreview => 'معاينة';

  @override
  String get expensesImportTabRules => 'القواعد';

  @override
  String get expensesImportTabClusters => 'المجموعات';

  @override
  String get expensesImportClustersHeading => 'مجموعات التجار المعلّقة';

  @override
  String get expensesImportClustersDescription =>
      'كل ملخّص يجمع أوصاف تجار متشابهة. اقبل لترقية أحدها إلى قاعدة تطبيع، أو ارفضه للإبقاء على الأصول كما هي.';

  @override
  String get expensesImportClustersStatusPending => 'معلّق';

  @override
  String get expensesImportClustersStatusAccepted => 'مقبول';

  @override
  String get expensesImportClustersStatusRejected => 'مرفوض';

  @override
  String get expensesImportClustersAccept => 'قبول';

  @override
  String get expensesImportClustersReject => 'رفض';

  @override
  String get expensesImportClustersNoCanonical => '(لا يوجد اسم مقترح)';

  @override
  String get expensesImportClustersMembers => 'عناصر';

  @override
  String get expensesImportNormalizationRulesHeading => 'قواعد التطبيع النشطة';

  @override
  String get expensesImportNormalizationRulesDescription =>
      'قواعد تمت ترقيتها من المجموعات المقبولة. كل واحدة تعيد كتابة عمود التاجر لكل عنصر محتفظ به في الدفعة الأصلية.';

  @override
  String get expensesImportNormalizationRulesEmpty =>
      'لا توجد قواعد تطبيع بعد. اقبل مجموعة لإنشاء واحدة.';

  @override
  String get expensesImportClusterAcceptSuccess =>
      'تم قبول المجموعة — تم إنشاء قاعدة تطبيع.';

  @override
  String get expensesImportClusterRejectSuccess =>
      'تم رفض المجموعة — لم تُنشأ أي قاعدة تطبيع.';

  @override
  String get expensesImportTemplateDownload => 'تنزيل قالب CSV';

  @override
  String get expensesImportTitle => 'استيراد';

  @override
  String get expensesImportSubtitle =>
      'استورد المعاملات من ملفات CSV أو OFX أو QIF، وادر الدفعات، وقم بإعداد قواعد المستفيدين.';

  @override
  String expensesImportPreviewSummary(int totalRows, int showingRows) {
    return 'الإجمالي: $totalRows · المعروض: $showingRows';
  }

  @override
  String get expensesImportColumnDate => 'التاريخ';

  @override
  String get expensesImportColumnAmount => 'المبلغ';

  @override
  String get expensesImportColumnCurrency => 'العملة';

  @override
  String get expensesImportColumnDescription => 'الوصف';

  @override
  String get expensesImportColumnType => 'النوع';

  @override
  String get expensesImportColumnCategory => 'التصنيف';

  @override
  String get expensesImportBatchStatusCompleted => 'مكتمل';

  @override
  String expensesImportBatchDetails(
    String format,
    int rowCount,
    String importedAt,
  ) {
    return '$format · $rowCount صفوف · $importedAt';
  }

  @override
  String get expensesImportRuleDeleteConfirmTitle => 'هل تريد حذف هذه القاعدة؟';

  @override
  String get expensesImportRuleDeleteConfirmBody =>
      'سيتم حذف هذه القاعدة نهائياً ولن تُطبق على الاستيرادات المستقبلية.';

  @override
  String expensesImportRuleDetails(String category, int priority) {
    return 'التصنيف: $category · الأولوية $priority';
  }

  @override
  String expensesImportTemplateReady(int length) {
    return 'القالب جاهز ($length حرف)';
  }

  @override
  String get expensesImportTemplateEmpty => 'قالب فارغ';

  @override
  String get expensesImportRollbackSuccess => 'تم التراجع عن دفعة الاستيراد';

  @override
  String get expensesImportDismiss => 'إغلاق';

  @override
  String get expensesImportRetry => 'إعادة المحاولة';

  @override
  String get expensesSettingsSubtitle =>
      'إدارة إعدادات المصاريف والوسوم والقوالب وأسعار الصرف والمكتشفين وخيارات الاستيراد.';

  @override
  String get expensesLowBalanceTitle => 'رصيد منخفض';

  @override
  String get expensesMapLoadError => 'تعذّر تحميل نقاط الخريطة.';

  @override
  String get expensesMapOpenExternal => 'فتح في OpenStreetMap';

  @override
  String get expensesMapPointsEmpty => 'لا توجد معاملات جغرافية بعد.';

  @override
  String get expensesMapTitle => 'عرض الخريطة';

  @override
  String get expensesMcpCapabilitiesSection => 'الإمكانات';

  @override
  String get expensesMcpConnectHelpBody =>
      'أرسل طلبات JSON-RPC 2.0 POST مع رمز Bearer في ترويسة Authorization. استخدم \'tools/list\' لاكتشاف الأدوات و\'tools/call\' لتنفيذها.';

  @override
  String get expensesMcpCopyEndpoint => 'نسخ نقطة النهاية';

  @override
  String get expensesMcpEndpointSection => 'نقطة النهاية';

  @override
  String get expensesMcpHowToConnectSection => 'كيفية الاتصال';

  @override
  String get expensesMcpNoTools => 'لا توجد أدوات يُبلّغ عنها الخادم.';

  @override
  String get expensesMcpProtocolSection => 'البروتوكول';

  @override
  String get expensesMcpProtocolVersion => 'إصدار JSON-RPC';

  @override
  String get expensesMcpSampleRequest => 'طلب نموذجي';

  @override
  String get expensesMcpTitle => 'MCP (مساعدو الذكاء الاصطناعي)';

  @override
  String get expensesModule => 'المصروفات';

  @override
  String get expensesPictureDeleteBody => 'سيتم حذف هذه الصورة نهائيًا.';

  @override
  String get expensesPictureDeleteCancel => 'إلغاء';

  @override
  String get expensesPictureDeleteConfirm => 'حذف';

  @override
  String get expensesPictureDeleteError => 'تعذّر حذف الصورة. حاول مجدداً.';

  @override
  String get expensesPictureDeleteTitle => 'إزالة الصورة';

  @override
  String get expensesPicturesAddCamera => 'التقاط صورة';

  @override
  String get expensesPicturesAddGallery => 'إضافة من المعرض';

  @override
  String get expensesPicturesEmpty => 'لا توجد صور بعد';

  @override
  String get expensesPicturesLoadError => 'تعذّر تحميل الصور. حاول مجدداً.';

  @override
  String get expensesPicturesTitle => 'الصور';

  @override
  String get expensesPictureUploadError => 'تعذّر رفع الصورة. حاول مجدداً.';

  @override
  String get expensesReceiptScan => 'مسح الإيصال';

  @override
  String get expensesReceiptScanError => 'تعذّر قراءة الإيصال. حاول مجدداً.';

  @override
  String get expensesReceiptScanned => 'تم تعبئة حقول الإيصال مسبقًا';

  @override
  String get expensesReceiptScanning => 'جارٍ قراءة الإيصال…';

  @override
  String get expensesRecentEmpty => 'لا توجد معاملات بعد.';

  @override
  String get expensesRecentTitle => 'الأخيرة';

  @override
  String get expensesRecurringAddTitle => 'قاعدة جديدة';

  @override
  String get expensesRecurringAmountInvalid => 'أدخل مبلغاً صحيحاً وموجباً';

  @override
  String get expensesRecurringAmountLabel => 'المبلغ';

  @override
  String get expensesRecurringAmountRequired => 'المبلغ مطلوب';

  @override
  String get expensesRecurringCategoryLabel => 'الفئة';

  @override
  String get expensesRecurringDeleteBody =>
      'سيؤدي ذلك إلى حذف القاعدة المتكررة نهائياً.';

  @override
  String get expensesRecurringDeleteConfirm => 'حذف';

  @override
  String get expensesRecurringDeletedSuccess => 'تم حذف القاعدة';

  @override
  String get expensesRecurringDeleteError => 'تعذّر حذف القاعدة. حاول مجدداً.';

  @override
  String get expensesRecurringDeleteTitle => 'حذف القاعدة';

  @override
  String get expensesRecurringEditTitle => 'تعديل القاعدة';

  @override
  String get expensesRecurringListEmpty => 'لا توجد قواعد متكررة بعد';

  @override
  String get expensesRecurringListEmptyBody =>
      'أنشئ قاعدة لترحيل المعاملات تلقائياً وفق جدول زمني.';

  @override
  String get expensesRecurringListLoadError =>
      'تعذّر تحميل القواعد المتكررة. حاول مجدداً.';

  @override
  String get expensesRecurringNextRunLabel => 'التشغيل التالي';

  @override
  String get expensesRecurringNotesLabel => 'ملاحظات';

  @override
  String get expensesRecurringPause => 'إيقاف مؤقت';

  @override
  String get expensesRecurringPausedSuccess => 'تم إيقاف القاعدة مؤقتاً';

  @override
  String get expensesRecurringPauseError =>
      'تعذّر تحديث حالة القاعدة. حاول مجدداً.';

  @override
  String get expensesRecurringPayeeLabel => 'الدافع/المستفيد';

  @override
  String get expensesRecurringResume => 'استئناف';

  @override
  String get expensesRecurringResumedSuccess => 'تم استئناف القاعدة';

  @override
  String get expensesRecurringSave => 'حفظ القاعدة';

  @override
  String get expensesRecurringSavedSuccess => 'تم حفظ القاعدة';

  @override
  String get expensesRecurringSaveError => 'تعذّر حفظ القاعدة. حاول مجدداً.';

  @override
  String get expensesRecurringScheduleDaily => 'يومي';

  @override
  String get expensesRecurringScheduleLabel => 'الجدول الزمني';

  @override
  String get expensesRecurringScheduleMonthly => 'شهري';

  @override
  String get expensesRecurringScheduleWeekly => 'أسبوعي';

  @override
  String get expensesRecurringScheduleYearly => 'سنوي';

  @override
  String get expensesRecurringStatusActive => 'نشط';

  @override
  String get expensesRecurringStatusPaused => 'موقوف مؤقتاً';

  @override
  String get expensesRecurringTitle => 'القواعد المتكررة';

  @override
  String get expensesRecurringTypeLabel => 'نوع المعاملة';

  @override
  String get expensesRecurringUpdatedSuccess => 'تم تحديث القاعدة';

  @override
  String get expensesRecurringWalletLabel => 'المحفظة';

  @override
  String get expensesRecurringWalletRequired => 'اختر محفظة';

  @override
  String get expensesStatisticsAmountsEmpty =>
      'لا توجد بيانات مبالغ لهذا التصفية.';

  @override
  String get expensesStatisticsAmountsTitle => 'المبالغ';

  @override
  String get expensesStatisticsAssetTrendsEmpty =>
      'لا توجد بيانات اتجاه الأصول لهذا التصفية.';

  @override
  String get expensesStatisticsAssetTrendsTitle => 'اتجاه الأصول';

  @override
  String get expensesStatisticsCategoriesEmpty =>
      'لا توجد بيانات فئات لهذا التصفية.';

  @override
  String get expensesStatisticsCategoriesTitle => 'حسب الفئة';

  @override
  String get expensesStatisticsGroupByAccount => 'حسب الحساب';

  @override
  String get expensesStatisticsGroupByCategory => 'حسب الفئة';

  @override
  String get expensesStatisticsGroupByTag => 'حسب الوسم';

  @override
  String get expensesStatisticsHeatmapEmpty =>
      'لا توجد بيانات نشاط لهذا التصفية.';

  @override
  String get expensesStatisticsHeatmapTitle => 'خريطة النشاط الحرارية';

  @override
  String get expensesStatisticsLoadError => 'تعذّر تحميل الإحصاءات.';

  @override
  String get expensesStatisticsMonthlyEmpty =>
      'لا توجد بيانات شهرية لهذا التصفية.';

  @override
  String get expensesStatisticsMonthlyLegendExpense => 'المصروف';

  @override
  String get expensesStatisticsMonthlyLegendIncome => 'الإيراد';

  @override
  String get expensesStatisticsMonthlyTitle => 'الاتجاه الشهري';

  @override
  String get expensesStatisticsSankeyEmpty =>
      'لا توجد بيانات تدفق لهذا التصفية.';

  @override
  String get expensesStatisticsSankeyTitle => 'تدفق الإيرادات إلى المصروفات';

  @override
  String get expensesStatisticsTitle => 'الإحصاءات';

  @override
  String get expensesStatisticsTypeAll => 'كل الأنواع';

  @override
  String get expensesStatisticsTypeExpense => 'المصروفات';

  @override
  String get expensesStatisticsTypeIncome => 'الإيرادات';

  @override
  String get expensesStatisticsTypeTransfer => 'التحويلات';

  @override
  String get expensesTagColorLabel => 'اللون';

  @override
  String expensesTagCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وسم',
      many: '$count وسماً',
      few: '$count وسوم',
      two: 'وسمان',
      one: 'وسم واحد',
      zero: 'لا وسوم',
    );
    return '$_temp0';
  }

  @override
  String get expensesTagGroupNameLabel => 'اسم المجموعة';

  @override
  String get expensesTagGroupNameRequired => 'اسم المجموعة مطلوب';

  @override
  String get expensesTagGroupSaved => 'تم حفظ مجموعة الوسوم';

  @override
  String get expensesTagGroupSaveError =>
      'تعذّر حفظ مجموعة الوسوم. حاول مجدداً.';

  @override
  String get expensesTagGroupsEmpty => 'لا توجد مجموعات وسوم';

  @override
  String get expensesTagGroupsEmptyBody =>
      'اجمع الوسوم المتشابهة لتسهيل التصفية.';

  @override
  String get expensesTagGroupsLoadError =>
      'تعذّر تحميل مجموعات الوسوم. حاول مجدداً.';

  @override
  String get expensesTagGroupsTitle => 'مجموعات الوسوم';

  @override
  String get expensesTagNameLabel => 'اسم الوسم';

  @override
  String get expensesTagNameRequired => 'اسم الوسم مطلوب';

  @override
  String get expensesTagSaved => 'تم حفظ الوسم';

  @override
  String get expensesTagSaveError => 'تعذّر حفظ الوسم. حاول مجدداً.';

  @override
  String get expensesTagsEmpty => 'لا توجد وسوم بعد';

  @override
  String get expensesTagsEmptyBody => 'أضف وسومًا لتنظيم معاملاتك وتصفيتها.';

  @override
  String get expensesTagsLoadError => 'تعذّر تحميل الوسوم. حاول مجدداً.';

  @override
  String get expensesTagsTitle => 'الوسوم';

  @override
  String get expensesTemplateAmountLabel => 'المبلغ';

  @override
  String get expensesTemplateCommentLabel => 'تعليق';

  @override
  String get expensesTemplateDeleteCancel => 'إلغاء';

  @override
  String get expensesTemplateDeleteConfirm => 'حذف';

  @override
  String get expensesTemplateDeleteTitle => 'حذف القالب؟';

  @override
  String expensesTemplateIntervalLabel(String unit) {
    return 'كل $unit';
  }

  @override
  String get expensesTemplateLoadError => 'تعذّر تحميل القوالب. حاول مجدداً.';

  @override
  String get expensesTemplateMatchEmpty => 'لا توجد قوالب مطابقة';

  @override
  String get expensesTemplateMatchHint => 'الصق اسم المستفيد أو الوصف';

  @override
  String get expensesTemplateMatchLoadError => 'تعذّر البحث في القوالب.';

  @override
  String get expensesTemplateMatchTitle => 'مطابقة قالب';

  @override
  String get expensesTemplateNameLabel => 'اسم القالب';

  @override
  String get expensesTemplateNameRequired => 'اسم القالب مطلوب';

  @override
  String get expensesTemplateSave => 'حفظ القالب';

  @override
  String get expensesTemplateSaved => 'تم حفظ القالب';

  @override
  String get expensesTemplateSaveError => 'تعذّر حفظ القالب. حاول مجدداً.';

  @override
  String get expensesTemplateScheduleLabel => 'الجدولة';

  @override
  String get expensesTemplatesEmpty => 'لا توجد قوالب';

  @override
  String get expensesTemplatesEmptyBody =>
      'تساعدك القوالب على إنشاء معاملات متكررة بسرعة للإيجار أو الراتب.';

  @override
  String get expensesTemplatesTitle => 'القوالب';

  @override
  String get expensesTransactionAddTitle => 'إضافة معاملة';

  @override
  String get expensesTransactionAmountInvalid => 'أدخل مبلغاً صحيحاً وموجباً';

  @override
  String get expensesTransactionAmountLabel => 'المبلغ';

  @override
  String get expensesTransactionAmountRequired => 'المبلغ مطلوب';

  @override
  String get expensesTransactionAttachmentDeleteConfirm => 'إزالة المرفق';

  @override
  String get expensesTransactionAttachmentLabel => 'المرفق';

  @override
  String get expensesTransactionAttachmentPickCamera => 'التقط صورة';

  @override
  String get expensesTransactionAttachmentPickFile => 'اختر مستنداً';

  @override
  String get expensesTransactionAttachmentPickImage => 'اختر من المعرض';

  @override
  String get expensesTransactionAttachmentUploadError =>
      'تعذّر رفع المرفق. حاول مجدداً.';

  @override
  String get expensesTransactionAttachmentUploading => 'جارٍ رفع الإيصال…';

  @override
  String get expensesTransactionCategoryLabel => 'الفئة';

  @override
  String get expensesTransactionCategoryOptional => 'الفئة (اختياري)';

  @override
  String get expensesTransactionDateLabel => 'التاريخ';

  @override
  String get expensesTransactionDeleteBody =>
      'سيؤدي ذلك إلى حذف المعاملة نهائياً.';

  @override
  String get expensesTransactionDeleteCancel => 'إبقاء';

  @override
  String get expensesTransactionDeleteConfirm => 'حذف';

  @override
  String get expensesTransactionDeletedSuccess => 'تم حذف المعاملة';

  @override
  String get expensesTransactionDeleteError =>
      'تعذّر حذف المعاملة. حاول مجدداً.';

  @override
  String get expensesTransactionDeleteTitle => 'حذف المعاملة';

  @override
  String get expensesTransactionDestWalletLabel => 'محفظة الوجهة';

  @override
  String get expensesTransactionDestWalletRequired => 'اختر محفظة الوجهة';

  @override
  String get expensesTransactionDetailTitle => 'تفاصيل المعاملة';

  @override
  String get txDetailDetails => 'التفاصيل';

  @override
  String get txDetailPaidFrom => 'دُفع من';

  @override
  String get txDetailPaidInto => 'أُودع في';

  @override
  String get txDetailBudget => 'الميزانية';

  @override
  String get txDetailReceipt => 'الإيصال';

  @override
  String get txDetailReceiptEmpty => 'صوّر إيصالًا أو أضفه من المعرض';

  @override
  String get txDetailNote => 'ملاحظة';

  @override
  String get txDetailNoteSave => 'حفظ الملاحظة';

  @override
  String get txDetailNoteSaved => 'تم حفظ الملاحظة';

  @override
  String get txDetailNoteTooLong => 'اجعل الملاحظة 255 حرفًا أو أقل.';

  @override
  String get expensesTransactionEditTitle => 'تعديل المعاملة';

  @override
  String get expensesTransactionFxAddTitle => 'تحويل عبر العملات';

  @override
  String get expensesTransactionFxDestAmount => 'مبلغ الوجهة';

  @override
  String expensesTransactionFxRateDisplay(
    String source,
    String rate,
    String dest,
  ) {
    return '1 $source = $rate $dest';
  }

  @override
  String get expensesTransactionFxRateHint => 'مثال: 3.67';

  @override
  String get expensesTransactionFxRateInvalid => 'أدخل سعراً صحيحاً وموجباً';

  @override
  String get expensesTransactionFxRateLabel => 'سعر الصرف';

  @override
  String get expensesTransactionFxRateRequired => 'سعر الصرف مطلوب';

  @override
  String get expensesTransactionFxSave => 'إنشاء تحويل العملات';

  @override
  String get expensesTransactionFxSavedSuccess => 'تم إنشاء تحويل العملات';

  @override
  String get expensesTransactionFxSaveError =>
      'تعذّر إنشاء تحويل العملات. حاول مجدداً.';

  @override
  String get expensesTransactionFxSourceAmount => 'مبلغ المصدر';

  @override
  String get expensesTransactionListEmpty => 'لا توجد معاملات بعد';

  @override
  String get expensesTransactionListEmptyBody => 'سجّل معاملتك الأولى للبدء.';

  @override
  String get expensesTransactionListLoadError =>
      'تعذّر تحميل المعاملات. حاول مجدداً.';

  @override
  String get expensesTransactionLoadError =>
      'تعذّر تحميل المعاملة. حاول مجدداً.';

  @override
  String get expensesTransactionNotesHint => 'ملاحظات اختيارية';

  @override
  String get expensesTransactionNotesLabel => 'ملاحظات';

  @override
  String get expensesTransactionPayeeHint => 'من دفع أو استلم؟';

  @override
  String get expensesTransactionPayeeLabel => 'الدافع/المستفيد';

  @override
  String get expensesTransactionSave => 'حفظ المعاملة';

  @override
  String get expensesTransactionSaveChanges => 'حفظ التغييرات';

  @override
  String get expensesTransactionSavedSuccess => 'تم حفظ المعاملة';

  @override
  String get expensesTransactionSaveError => 'تعذّر حفظ المعاملة. حاول مجدداً.';

  @override
  String get expensesTransactionsTitle => 'كل المعاملات';

  @override
  String get expensesTransactionTitle => 'المعاملات';

  @override
  String get expensesTransactionToday => 'اليوم';

  @override
  String get expensesTransactionTypeExpense => 'مصروف';

  @override
  String get expensesTransactionTypeFxTransfer => 'تحويل عملات';

  @override
  String get expensesTransactionTypeIncome => 'دخل';

  @override
  String get expensesTransactionTypeLabel => 'النوع';

  @override
  String get expensesTransactionTypeModifyBalance => 'تعديل الرصيد';

  @override
  String get expensesTransactionTypeLockedHint => 'مقفل أثناء التعديل';

  @override
  String get expensesTransactionTypeTransfer => 'تحويل';

  @override
  String get expensesTransactionUpdatedSuccess => 'تم حفظ التغييرات';

  @override
  String get expensesTransactionViewTransactions => 'عرض المعاملات';

  @override
  String get expensesTransactionWalletLabel => 'المحفظة';

  @override
  String get expensesTransactionWalletRequired => 'اختر محفظة';

  @override
  String get expensesTransactionYesterday => 'أمس';

  @override
  String get expensesUnarchiveWalletTooltip => 'إلغاء أرشفة المحفظة';

  @override
  String get expensesWalletArchivedSuccess => 'تمت أرشفة المحفظة';

  @override
  String get expensesWalletAccountTypeSingle => 'حساب واحد';

  @override
  String get expensesWalletAccountTypeMulti => 'حساب متعدد الفروع';

  @override
  String get expensesWalletBalanceLabel => 'الرصيد';

  @override
  String get expensesWalletCurrencyHint => 'USD، EUR، SYP…';

  @override
  String get expensesWalletCurrencyInvalid => 'أدخل رمز عملة صحيح من 3 أحرف';

  @override
  String get expensesWalletCurrencyLabel => 'العملة';

  @override
  String get expensesWalletColorLabel => 'اللون';

  @override
  String get expensesWalletDeletedSuccess => 'تم حذف المحفظة';

  @override
  String get expensesWalletDeleteError => 'تعذّر حذف المحفظة. حاول مجدداً.';

  @override
  String get expensesWalletLoadError => 'تعذّر تحميل المحفظة. حاول مجدداً.';

  @override
  String get expensesWalletNameHint => 'مثال: الحساب الرئيسي';

  @override
  String get expensesWalletNameLabel => 'الاسم';

  @override
  String get expensesWalletInitialBalanceLabel => 'الرصيد الافتتاحي';

  @override
  String get expensesWalletInitialBalanceHint => 'مثال: 0.00';

  @override
  String get expensesWalletParentLabel => 'المحفظة الأب';

  @override
  String get expensesWalletParentNone => 'بدون أب';

  @override
  String get expensesWalletNameRequired => 'الاسم مطلوب';

  @override
  String get expensesWalletNotesHint => 'ملاحظات اختيارية';

  @override
  String get expensesWalletNotesLabel => 'ملاحظات';

  @override
  String get expensesWalletsArchivedEmpty => 'لا توجد محافظ مؤرشفة';

  @override
  String get expensesWalletsArchivedEmptyBody => 'ستظهر المحافظ المؤرشفة هنا.';

  @override
  String get expensesWalletSave => 'حفظ المحفظة';

  @override
  String get expensesWalletSaveChanges => 'حفظ التغييرات';

  @override
  String get expensesWalletSavedSuccess => 'تم حفظ المحفظة';

  @override
  String get expensesWalletSaveError => 'تعذّر حفظ المحفظة. حاول مجدداً.';

  @override
  String get expensesWalletsEmpty => 'لا توجد محافظ بعد';

  @override
  String get expensesWalletsEmptyBody => 'أضف محفظة لبدء تتبع أموالك.';

  @override
  String get expensesWalletsLoadError => 'تعذّر تحميل المحافظ. حاول مجدداً.';

  @override
  String get expensesWalletsTabActive => 'نشطة';

  @override
  String get expensesWalletsTabArchived => 'مؤرشفة';

  @override
  String get expensesWalletStatusLabel => 'الحالة';

  @override
  String get expensesWalletStatusActive => 'نشطة';

  @override
  String get expensesWalletStatusArchived => 'مؤرشفة';

  @override
  String get expensesWalletStatusClosed => 'مغلقة';

  @override
  String get expensesWalletTypeLabel => 'النوع';

  @override
  String get expensesWalletsTitle => 'المحافظ';

  @override
  String get expensesWalletsFilterAll => 'الكل';

  @override
  String get expensesWalletsSearchHint => 'البحث في المحافظ…';

  @override
  String get expensesWalletsSearchTooltip => 'البحث في المحافظ';

  @override
  String get expensesWalletsSummaryTotal => 'إجمالي الرصيد';

  @override
  String expensesWalletsSummaryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محفظة نشطة',
      many: '$count محفظة نشطة',
      few: '$count محافظ نشطة',
      two: 'محفظتان نشطتان',
      one: 'محفظة نشطة واحدة',
      zero: 'لا يوجد محافظ نشطة',
    );
    return '$_temp0';
  }

  @override
  String get expensesWalletDetailsSection => 'تفاصيل المحفظة';

  @override
  String get expensesWalletQuickActions => 'إجراءات سريعة';

  @override
  String get expensesWalletNoSearchResults => 'لا توجد محافظ تطابق بحثك';

  @override
  String get expensesWalletUnarchivedSuccess => 'تم إلغاء أرشفة المحفظة';

  @override
  String get expensesWalletUpdatedSuccess => 'تم حفظ التغييرات';

  @override
  String get expiry => 'تاريخ الانتهاء';

  @override
  String get featureComingNext => 'الميزة قادمة لاحقًا';

  @override
  String get fileTooLargeAttachment => 'المرفق كبير جداً. حاول ملفاً أصغر.';

  @override
  String get fileTooLargeCsv =>
      'ملف CSV كبير جداً. حاول تقسيمه إلى ملفات أصغر.';

  @override
  String get filter => 'تصفية';

  @override
  String foodActiveFiltersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عامل تصفية نشط',
      few: '$count عوامل تصفية نشطة',
      two: 'عاملا تصفية نشطان',
      one: 'عامل تصفية نشط واحد',
    );
    return '$_temp0';
  }

  @override
  String get foodAddBatch => 'إضافة دفعة';

  @override
  String get foodAddItem => 'إضافة عنصر طعام';

  @override
  String get foodAuditActionColumn => 'الإجراء';

  @override
  String get foodAuditActionConsumed => 'تم الاستهلاك';

  @override
  String get foodAuditActionCreated => 'تم الإنشاء';

  @override
  String get foodAuditActionDeleted => 'تم الحذف';

  @override
  String get foodAuditActionMoved => 'تم النقل';

  @override
  String get foodAuditActionRestocked => 'تمت إعادة التعبئة';

  @override
  String get foodAuditActionUpdated => 'تم التحديث';

  @override
  String get foodAuditByLocation => 'حسب الموقع';

  @override
  String get foodAuditClearFilters => 'مسح البحث وعوامل التصفية';

  @override
  String get foodAuditClearSearch => 'مسح بحث سجل التدقيق';

  @override
  String get foodAuditDateColumn => 'التاريخ والوقت';

  @override
  String get foodAuditEmpty => 'لا توجد سجلات تدقيق بعد.';

  @override
  String foodAuditEntrySemantics(
    String item,
    String action,
    String quantity,
    String date,
  ) {
    return '$item، $action، $quantity، $date';
  }

  @override
  String get foodAuditFilterAction => 'الإجراء';

  @override
  String get foodAuditFilterAllActions => 'كل الإجراءات';

  @override
  String get foodAuditFilteredEmptyBody =>
      'غيّر البحث أو الإجراء أو الفترة الزمنية لعرض المزيد من السجلات.';

  @override
  String get foodAuditFilteredEmptyTitle => 'لا توجد سجلات تدقيق مطابقة';

  @override
  String get foodAuditFilterPeriod => 'الفترة الزمنية';

  @override
  String get foodAuditGlobal => 'سجل التدقيق';

  @override
  String get foodAuditHideFilters => 'إخفاء عوامل التصفية';

  @override
  String get foodAuditItemColumn => 'العنصر';

  @override
  String get foodAuditItemTitle => 'سجل تدقيق العنصر';

  @override
  String get foodAuditLoadError =>
      'تعذّر تحميل سجل التدقيق. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get foodAuditLoading => 'جارٍ تحميل سجل التدقيق…';

  @override
  String get foodAuditLoadMore => 'تحميل المزيد';

  @override
  String get foodAuditNotAvailable => 'غير متوفر';

  @override
  String get foodAuditPeriodAll => 'كل الوقت';

  @override
  String get foodAuditPeriodLastSevenDays => 'آخر 7 أيام';

  @override
  String get foodAuditPeriodLastThirtyDays => 'آخر 30 يومًا';

  @override
  String get foodAuditPeriodToday => 'اليوم';

  @override
  String get foodAuditRefreshError =>
      'تعذّر تحديث سجل التدقيق. ما زالت السجلات المحمّلة سابقًا معروضة.';

  @override
  String get foodAuditRefreshTooltip => 'تحديث سجل التدقيق';

  @override
  String foodAuditResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سجل ظاهر',
      many: '$count سجلًا ظاهرًا',
      few: '$count سجلات ظاهرة',
      two: 'سجلان ظاهران',
      one: 'سجل واحد ظاهر',
      zero: 'لا توجد سجلات ظاهرة',
    );
    return '$_temp0';
  }

  @override
  String get foodAuditSearchHint =>
      'ابحث في العناصر أو الإجراءات أو الفئات أو المواقع…';

  @override
  String get foodAuditSearchLabel => 'البحث في سجل التدقيق';

  @override
  String get foodAuditShowFilters => 'إظهار عوامل التصفية';

  @override
  String get foodAuditSortAction => 'الإجراء';

  @override
  String get foodAuditSortItem => 'اسم العنصر';

  @override
  String get foodAuditSortNewest => 'الأحدث أولًا';

  @override
  String get foodAuditSortOldest => 'الأقدم أولًا';

  @override
  String get foodAuditSortTooltip => 'ترتيب سجلات التدقيق';

  @override
  String get foodAuditTitle => 'سجل تدقيق الطعام';

  @override
  String get foodAuditUnknownAction => 'تغيير آخر';

  @override
  String get foodAuditViewGridTooltip => 'عرض الشبكة';

  @override
  String get foodAuditViewListTooltip => 'عرض القائمة';

  @override
  String get foodAuditViewTableTooltip => 'عرض الجدول';

  @override
  String get foodBarcodeFilled => 'تم ملء تفاصيل العنصر من الباركود';

  @override
  String get foodBarcodeHint => 'امسح الباركود أو أدخله';

  @override
  String get foodBarcodeManualEntry => 'أدخل البيانات يدويًا';

  @override
  String get foodBarcodeScannerCameraErrorBody =>
      'تعذر تشغيل الكاميرا. تحقق مما إذا كان تطبيق آخر يستخدمها، ثم حاول مرة أخرى.';

  @override
  String get foodBarcodeScannerCameraErrorTitle => 'الكاميرا غير متاحة';

  @override
  String get foodBarcodeScannerHelp =>
      'ضع باركوداً واحداً في وسط الإطار. سيتم المسح تلقائياً.';

  @override
  String get foodBarcodeScannerManualBody =>
      'اكتب أو الصق القيمة المطبوعة أسفل الباركود.';

  @override
  String get foodBarcodeScannerManualTitle => 'إدخال الباركود';

  @override
  String get foodBarcodeScannerPermissionBody =>
      'اسمح بالوصول إلى الكاميرا للمسح، أو أدخل الباركود يدوياً.';

  @override
  String get foodBarcodeScannerProcessing => 'تم اكتشاف الباركود';

  @override
  String get foodBarcodeScannerSwitchCamera => 'تبديل الكاميرا';

  @override
  String get foodBarcodeScanning => 'وجّه الكاميرا نحو الباركود';

  @override
  String get foodBatchConsumed => 'مستهلكة';

  @override
  String get foodBatchesTitle => 'الدفعات';

  @override
  String get foodBatchExpired => 'منتهية الصلاحية';

  @override
  String foodBatchExpiresInDays(int count) {
    return 'تنتهي خلال $count أيام';
  }

  @override
  String foodBatchExpiresOn(String date) {
    return 'تنتهي في $date';
  }

  @override
  String get foodBatchExpiresToday => 'تنتهي اليوم';

  @override
  String get foodBatchExpiresTomorrow => 'تنتهي غدًا';

  @override
  String get foodBatchExpiryLabel => 'تاريخ الانتهاء';

  @override
  String get foodBatchFormAddTitle => 'إضافة دفعة غذائية';

  @override
  String get foodBatchFormEditTitle => 'تعديل دفعة غذائية';

  @override
  String get foodBatchLotLabel => 'رقم التشغيلة';

  @override
  String get foodBatchManufacturerLabel => 'الشركة المصنعة';

  @override
  String get foodBatchNotesLabel => 'ملاحظات الدفعة';

  @override
  String get foodBatchNumberLabel => 'رقم الدفعة';

  @override
  String get foodBatchPriceInvalid => 'أدخل سعرًا يساوي 0 أو أكثر';

  @override
  String get foodBatchPriceLabel => 'السعر';

  @override
  String get foodBatchPurchaseDateLabel => 'تاريخ الشراء';

  @override
  String foodBatchPurchasedOn(String date) {
    return 'تم الشراء في $date';
  }

  @override
  String get foodBatchQuantityInvalid => 'أدخل كمية أكبر من 0';

  @override
  String get foodBatchQuantityLabel => 'الكمية';

  @override
  String get foodBatchUnnamed => 'دفعة بلا اسم';

  @override
  String get foodByLocationClearSearch => 'مسح البحث في المواقع';

  @override
  String get foodByLocationEmpty => 'لا توجد مواقع مستخدمة بعد.';

  @override
  String get foodByLocationError => 'تعذّر تحميل المواقع.';

  @override
  String get foodByLocationFilterAll => 'كل المواقع';

  @override
  String get foodByLocationFilterAssigned => 'بموقع';

  @override
  String get foodByLocationFilterUnassigned => 'بدون موقع';

  @override
  String foodByLocationItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get foodByLocationItemsHeader => 'العناصر';

  @override
  String get foodByLocationLoading => 'جارٍ تحميل المواقع…';

  @override
  String foodByLocationLocationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موقع',
      many: '$count موقعًا',
      few: '$count مواقع',
      two: 'موقعان',
      one: 'موقع واحد',
      zero: 'لا توجد مواقع',
    );
    return '$_temp0';
  }

  @override
  String get foodByLocationNoLocation => 'بدون موقع';

  @override
  String get foodByLocationNoResultsBody =>
      'غيّر البحث أو عوامل التصفية لعرض مواقع أخرى.';

  @override
  String get foodByLocationNoResultsTitle => 'لا توجد مواقع مطابقة';

  @override
  String get foodByLocationOpen => 'فتح الموقع';

  @override
  String get foodByLocationRefreshTooltip => 'تحديث المواقع';

  @override
  String foodByLocationResultsCount(int shown, int total) {
    return 'عرض $shown من $total موقعًا';
  }

  @override
  String get foodByLocationRetry => 'إعادة المحاولة';

  @override
  String get foodByLocationSearchHint => 'البحث في المواقع';

  @override
  String get foodByLocationSortAscending => 'ترتيب تصاعدي';

  @override
  String get foodByLocationSortDescending => 'ترتيب تنازلي';

  @override
  String get foodByLocationSortItemCount => 'عدد العناصر';

  @override
  String get foodByLocationSortName => 'الاسم';

  @override
  String get foodByLocationSortTooltip => 'ترتيب المواقع';

  @override
  String get foodByLocationSubtitle => 'تصفّح مخزون الطعام حسب موقع التخزين.';

  @override
  String get foodByLocationTitle => 'عناصر حسب الموقع';

  @override
  String get foodCategoriesClearSearch => 'مسح البحث';

  @override
  String foodCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة',
      many: '$count فئة',
      few: '$count فئات',
      two: 'فئتان',
      one: 'فئة واحدة',
      zero: 'لا توجد فئات',
    );
    return '$_temp0';
  }

  @override
  String get foodCategoriesEmpty => 'لا توجد فئات بعد';

  @override
  String get foodCategoriesEmptyBody => 'أضف فئات لتنظيم المواد الغذائية.';

  @override
  String get foodCategoriesError => 'تعذّر تحميل الفئات.';

  @override
  String get foodCategoriesFilterAll => 'الكل';

  @override
  String get foodCategoriesFilteredEmpty =>
      'لا توجد فئات مطابقة لعوامل التصفية';

  @override
  String get foodCategoriesFilteredEmptyBody =>
      'جرّب بحثًا آخر أو غيّر عامل تصفية الوصف.';

  @override
  String get foodCategoriesFiltersTooltip => 'تصفية الفئات';

  @override
  String get foodCategoriesFilterWithDescription => 'مع وصف';

  @override
  String get foodCategoriesFilterWithoutDescription => 'بلا وصف';

  @override
  String get foodCategoriesLoading => 'جارٍ تحميل الفئات…';

  @override
  String get foodCategoriesManage => 'إدارة الفئات';

  @override
  String foodCategoriesNoResults(String query) {
    return 'لا توجد فئات تطابق \"$query\"';
  }

  @override
  String get foodCategoriesRefresh => 'تحديث الفئات';

  @override
  String get foodCategoriesSearchHint => 'ابحث عن فئة';

  @override
  String get foodCategoriesSortAscending => 'ترتيب من أ إلى ي';

  @override
  String get foodCategoriesSortByName => 'ترتيب حسب الاسم';

  @override
  String get foodCategoriesSortDescending => 'ترتيب من ي إلى أ';

  @override
  String get foodCategoriesTitle => 'فئات الطعام';

  @override
  String get foodCategoriesViewTooltip => 'تغيير طريقة عرض الفئات';

  @override
  String get foodCategoryCreateSuccess => 'تمت إضافة الفئة';

  @override
  String get foodCategoryDelete => 'حذف الفئة';

  @override
  String get foodCategoryDeleteCancel => 'الاحتفاظ بالفئة';

  @override
  String foodCategoryDeleteDescription(String name) {
    return 'هل تريد حذف «$name»؟ ستصبح العناصر الموجودة في هذه الفئة بلا فئة.';
  }

  @override
  String get foodCategoryDeleteError => 'تعذّر حذف الفئة. حاول مرة أخرى.';

  @override
  String get foodCategoryDeleteSuccess => 'تم حذف الفئة';

  @override
  String get foodCategoryDeleteTitle => 'حذف الفئة';

  @override
  String get foodCategoryEdit => 'تعديل';

  @override
  String get foodCategoryNameRequired => 'أدخل اسم الفئة.';

  @override
  String get foodCategoryNoDescription => 'لا يوجد وصف';

  @override
  String get foodCategoryNone => 'بدون فئة';

  @override
  String get foodCategorySaveError => 'تعذّر حفظ الفئة. حاول مرة أخرى.';

  @override
  String get foodCategoryUpdateSuccess => 'تم تحديث الفئة';

  @override
  String get foodClearDate => 'مسح التاريخ';

  @override
  String get foodClearFilters => 'مسح البحث وإعادة ضبط عوامل التصفية';

  @override
  String get foodClearIcon => 'إزالة الرمز';

  @override
  String get foodColumnsDescription => 'اختر المعلومات التي تظهر في الجدول.';

  @override
  String get foodColumnsNameRequired => 'يظهر اسم العنصر دائمًا.';

  @override
  String get foodColumnsTitle => 'أعمدة الجدول';

  @override
  String get foodConsumeAction => 'استهلاك';

  @override
  String get foodConsumeCancel => 'الاحتفاظ بالدفعة';

  @override
  String get foodConsumeCta => 'تأكيد الاستهلاك';

  @override
  String get foodConsumeError => 'تعذر تسجيل الاستهلاك. حاول مرة أخرى.';

  @override
  String get foodConsumeQuantityLabel => 'الكمية المراد استهلاكها';

  @override
  String get foodConsumeSuccess => 'تم استهلاك المخزون';

  @override
  String get foodConsumeTitle => 'استهلاك الدفعة';

  @override
  String foodConsumeValidationError(num available) {
    return 'أدخل كمية بين 1 و$available.';
  }

  @override
  String get foodCreateBatchSection => 'الدفعة الأولى (اختياري)';

  @override
  String get foodCreateBatchSectionBody =>
      'سجّل كمية الدفعة الأولى وسعرها وتواريخها الآن، أو أضف دفعة لاحقًا.';

  @override
  String get foodCreateCta => 'إضافة عنصر غذائي';

  @override
  String get foodCreateError => 'تعذر إضافة العنصر. حاول مرة أخرى.';

  @override
  String get foodCreateNotesSectionBody =>
      'أضف أي تفاصيل تساعد على التعرف على العنصر أو استخدامه.';

  @override
  String get foodCreateNotesSectionTitle => 'ملاحظات';

  @override
  String get foodCreateProductSectionBody =>
      'أضف الاسم والباركود والصورة والوصف.';

  @override
  String get foodCreateProductSectionTitle => 'تفاصيل العنصر';

  @override
  String get foodCreateStorageSectionBody =>
      'اختر مكان العنصر وحد التنبيه عند انخفاض المخزون.';

  @override
  String get foodCreateStorageSectionTitle => 'التخزين والمخزون';

  @override
  String get foodCreateSuccess => 'تمت إضافة العنصر الغذائي';

  @override
  String foodCreateSuccessWithWarnings(int count) {
    return 'تمت إضافة العنصر — $count تحذير سلامة';
  }

  @override
  String get foodCreateTitle => 'إضافة عنصر غذائي';

  @override
  String get foodDashboardEmpty => 'مخزن المؤن فارغ';

  @override
  String get foodDashboardEmptyBody =>
      'ابدأ بإضافة المواد الغذائية لتتبع تواريخ الانتهاء ومستويات المخزون.';

  @override
  String get foodDashboardEmptyCta => 'إضافة عنصر غذائي';

  @override
  String get foodDashboardError => 'تعذر تحميل المؤن. حاول مرة أخرى.';

  @override
  String get foodDashboardLoading => 'جارٍ تحميل المؤن…';

  @override
  String get foodDashboardRefreshing => 'جارٍ تحديث المؤن';

  @override
  String get foodDashboardSubtitle =>
      'تتبّع المخزون وتواريخ الانتهاء والمواقع وسلامة الغذاء في مكان واحد.';

  @override
  String get foodDashboardTitle => 'المؤن';

  @override
  String get foodDateNotSet => 'غير محدد';

  @override
  String get foodDeleteError => 'تعذر حذف العنصر. حاول مرة أخرى.';

  @override
  String get foodDeleteItemDescription =>
      'هل تريد حذف هذا العنصر وكل دفعاته؟ لا يمكن التراجع عن ذلك.';

  @override
  String get foodDeleteItemMenu => 'حذف العنصر';

  @override
  String get foodDeleteItemTitle => 'حذف العنصر الغذائي';

  @override
  String get foodDeleteSuccess => 'تم حذف العنصر الغذائي';

  @override
  String get foodDescriptionLabel => 'الوصف';

  @override
  String get foodDetailAddBatch => 'إضافة دفعة';

  @override
  String get foodDetailAddBatchSuccess => 'تمت إضافة الدفعة';

  @override
  String get foodDetailAddQuantityLabel => 'كمية الدفعة';

  @override
  String get foodDetailAddStock => 'إضافة مخزون';

  @override
  String get foodDetailBatchDeleteError => 'تعذر حذف الدفعة. حاول مرة أخرى.';

  @override
  String get foodDetailBatchesSection => 'الدفعات';

  @override
  String get foodDetailBatchSaveError => 'تعذر حفظ الدفعة. حاول مرة أخرى.';

  @override
  String get foodDetailConsumeQuantityLabel => 'الكمية المراد استهلاكها';

  @override
  String get foodDetailConsumeStock => 'استهلاك';

  @override
  String get foodDetailDeleteBatchSuccess => 'تم حذف الدفعة';

  @override
  String get foodDetailDeleteError => 'تعذر حذف العنصر. حاول مرة أخرى.';

  @override
  String get foodDetailDeleteItem => 'حذف العنصر';

  @override
  String get foodDetailEditItem => 'تعديل العنصر';

  @override
  String get foodDetailError => 'تعذر تحميل العنصر.';

  @override
  String get foodDetailGoBack => 'رجوع';

  @override
  String get foodDetailLoading => 'جارٍ تحميل العنصر…';

  @override
  String get foodDetailLowStock => 'المخزون منخفض';

  @override
  String get foodDetailNoBatches => 'لم تُسجل دفعات بعد.';

  @override
  String get foodDetailNoLocation => 'بدون موقع';

  @override
  String get foodDetailNoPriceHistory => 'لا يوجد سجل أسعار بعد.';

  @override
  String get foodDetailNoStockToConsume => 'أضف دفعة قبل استهلاك المخزون.';

  @override
  String get foodDetailNotFound => 'العنصر غير موجود';

  @override
  String get foodDetailNotFoundBody => 'ربما تم حذف هذا العنصر الغذائي.';

  @override
  String get foodDetailPriceHistory => 'سجل الأسعار';

  @override
  String get foodDetailQuantityLabel => 'الكمية';

  @override
  String get foodDetailQuantityRequired => 'أدخل كمية صحيحة';

  @override
  String get foodDetailQuantityTooLarge => 'الكمية تتجاوز المخزون المتاح';

  @override
  String get foodDetailRefreshError =>
      'تعذر تحديث العنصر. اسحب لإعادة المحاولة.';

  @override
  String get foodDetailStockActionsSection => 'إجراءات المخزون';

  @override
  String foodDetailStockThreshold(int threshold, String unit) {
    return 'تنبيه عند الانخفاض عن $threshold $unit';
  }

  @override
  String foodDetailTotalBatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعات',
      two: 'دفعتان',
      one: 'دفعة واحدة',
      zero: 'لا توجد دفعات',
    );
    return '$_temp0';
  }

  @override
  String get foodDetailTotalStock => 'إجمالي المخزون';

  @override
  String get foodDetailUpdateBatchSuccess => 'تم تحديث الدفعة';

  @override
  String get foodDetailViewHistory => 'عرض السجل';

  @override
  String get foodDetailUsedIt => 'استخدمته';

  @override
  String get foodDetailBuyMore => 'اشترِ المزيد';

  @override
  String get foodDetailMove => 'نقل';

  @override
  String get foodDetailThrowAway => 'تخلّص منه';

  @override
  String get foodDetailHowMuchLeft => 'الكمية المتبقية';

  @override
  String get foodDetailDetailsSection => 'التفاصيل';

  @override
  String get foodDetailBestBefore => 'يُفضّل قبل';

  @override
  String get foodDetailKeptIn => 'مكان الحفظ';

  @override
  String get foodDetailBought => 'تاريخ الشراء';

  @override
  String get foodDetailRunningLowAt => 'تنبيه النفاد عند';

  @override
  String get foodDetailPacks => 'العبوات';

  @override
  String get foodDetailCookIt => 'اطبخ به';

  @override
  String get foodDetailExpiredTitle => 'انتهت صلاحيته';

  @override
  String get foodDetailExpiredBody => 'افحصه قبل الأكل';

  @override
  String get foodDetailUseItToday => 'استخدمه اليوم';

  @override
  String get foodDetailUseItTomorrow => 'استخدمه غدًا';

  @override
  String foodDetailUseItInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استخدمه خلال $count يوم',
      many: 'استخدمه خلال $count يومًا',
      few: 'استخدمه خلال $count أيام',
      two: 'استخدمه خلال يومين',
      one: 'استخدمه خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خلال $count يوم',
      many: 'خلال $count يومًا',
      few: 'خلال $count أيام',
      two: 'خلال يومين',
      one: 'خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خلال $count أسبوع',
      many: 'خلال $count أسبوعًا',
      few: 'خلال $count أسابيع',
      two: 'خلال أسبوعين',
      one: 'خلال أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خلال $count شهر',
      many: 'خلال $count شهرًا',
      few: 'خلال $count أشهر',
      two: 'خلال شهرين',
      one: 'خلال شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String foodDetailUsedUp(String name) {
    return 'نفد $name';
  }

  @override
  String foodDetailThrownAway(String name) {
    return 'تم التخلص من $name';
  }

  @override
  String get foodDetailAddToShopping => 'أضف إلى التسوق';

  @override
  String get foodDetailThrowAwayTitle => 'التخلص من الكمية المتبقية؟';

  @override
  String foodDetailThrowAwayBody(String quantity) {
    return 'يُخرج هذا الكمية المتبقية ($quantity) من المخزون. يبقى العنصر لتتمكن من إعادة تخزينه لاحقًا.';
  }

  @override
  String foodDetailMovedTo(String location) {
    return 'نُقل إلى $location';
  }

  @override
  String get foodFormWhatIsIt => 'ما هو؟';

  @override
  String get foodFormWhereKept => 'أين يُحفظ؟';

  @override
  String get foodFormAnythingElse => 'هل من شيء آخر؟';

  @override
  String get foodEditTitle => 'تعديل عنصر غذائي';

  @override
  String get foodExpiredWarning => 'منتهي الصلاحية';

  @override
  String get pantryExpiryToday => 'اليوم';

  @override
  String get pantryExpiryTomorrow => 'غدًا';

  @override
  String pantryExpiryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String pantryExpiryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوع',
      many: '$count أسبوعًا',
      few: '$count أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String pantryExpiryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شهر',
      many: '$count شهرًا',
      few: '$count أشهر',
      two: 'شهران',
      one: 'شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String get foodExpiringSoon => 'تنتهي قريبًا';

  @override
  String get foodExpiringWarning => 'ينتهي قريباً';

  @override
  String get foodExpiryLabel => 'تاريخ الانتهاء';

  @override
  String foodExpiryStatsExpired(int count) {
    return 'منتهية: $count';
  }

  @override
  String foodExpiryStatsSoon(int count) {
    return 'قريباً: $count';
  }

  @override
  String get foodFilterAllCategories => 'كل الفئات';

  @override
  String get foodFilterAllLocations => 'كل المواقع';

  @override
  String get foodFilterAllStatuses => 'كل الحالات';

  @override
  String get foodFilterApply => 'تطبيق عوامل التصفية';

  @override
  String get foodFilterApplyError => 'تعذر تطبيق عوامل التصفية. حاول مرة أخرى.';

  @override
  String get foodFilterCategory => 'الفئة';

  @override
  String get foodFilterClearError =>
      'تم مسح البحث، ولكن تعذر إعادة ضبط عوامل التصفية.';

  @override
  String get foodFilterExpired => 'منتهي الصلاحية';

  @override
  String get foodFilterExpiringSoon => 'ينتهي قريبًا';

  @override
  String get foodFilterFresh => 'طازج';

  @override
  String get foodFilterItemsTooltip => 'تصفية عناصر الطعام';

  @override
  String get foodFilterLocation => 'الموقع';

  @override
  String get foodFilterLocationsError => 'تعذر تحميل المواقع.';

  @override
  String get foodFilterLocationsLoading => 'جارٍ تحميل المواقع…';

  @override
  String get foodFilterLowStock => 'مخزون منخفض';

  @override
  String get foodFilterNoCategories => 'لا توجد فئات متاحة.';

  @override
  String get foodFilterReset => 'إعادة ضبط عوامل التصفية';

  @override
  String get foodFilterStatus => 'الحالة';

  @override
  String get foodFilterTitle => 'عوامل التصفية';

  @override
  String get foodIconPickerTitle => 'اختر رمزًا';

  @override
  String get foodImageRemoveTooltip => 'إزالة صورة المنتج';

  @override
  String get foodItemOptions => 'خيارات العنصر';

  @override
  String get foodInventorySubtitle =>
      'ابحث وصفِّ ورتّب وبدّل طرق العرض من لوحة التحكم نفسها.';

  @override
  String get foodInventoryTitle => 'مخزون المؤن';

  @override
  String get foodItemsEmpty => 'لا توجد عناصر طعام بعد';

  @override
  String get foodItemsEmptyBody => 'أضف أول عنصر طعام إلى مخزونك.';

  @override
  String get foodItemsError =>
      'تعذر تحميل عناصر الطعام. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get foodItemsFilteredEmpty => 'لا توجد عناصر مطابقة';

  @override
  String get foodItemsFilteredEmptyBody =>
      'غيّر البحث أو عوامل التصفية أو أعد ضبطها.';

  @override
  String get foodItemsLoading => 'جارٍ تحميل عناصر الطعام…';

  @override
  String get foodItemsSearchHint => 'ابحث في المواد الغذائية…';

  @override
  String get foodItemsSearchLabel => 'البحث في المواد الغذائية';

  @override
  String foodItemsShowingCount(int shown, int total) {
    return 'عرض $shown من $total';
  }

  @override
  String get foodItemsSubtitle => 'ابحث في مخزون الطعام وصفِّه وأدِره بسهولة.';

  @override
  String get foodItemsTitle => 'عناصر الطعام';

  @override
  String suppliesCatItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String foodListSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طعام في المنزل',
      many: '$count طعامًا في المنزل',
      few: '$count أطعمة في المنزل',
      two: 'طعامان في المنزل',
      one: 'طعام واحد في المنزل',
      zero: 'لا يوجد طعام في المنزل',
    );
    return '$_temp0';
  }

  @override
  String foodItemsVisibleCount(int count) {
    return '$count معروض';
  }

  @override
  String get foodLocationNone => 'بدون موقع';

  @override
  String get foodLocationSearchHint => 'ابحث في المواقع';

  @override
  String get foodLocationsEmpty => 'لا توجد مواقع تطابق البحث.';

  @override
  String get foodLowStockThresholdInvalid =>
      'أدخل عددًا صحيحًا يساوي 0 أو أكثر';

  @override
  String get foodLowStockThresholdLabel => 'حد انخفاض المخزون';

  @override
  String get foodLowStockWarning => 'مخزون منخفض';

  @override
  String get foodMarkConsumedError =>
      'تعذر وضع علامة على العنصر كمستهلك. حاول مرة أخرى.';

  @override
  String get foodMarkConsumedNothingLeft =>
      'لا يوجد ما يُستهلك: جميع الدفعات مستهلكة بالفعل.';

  @override
  String get pantryBatchNumberTaken => 'لهذا العنصر دفعة بهذا الرقم بالفعل.';

  @override
  String get foodMarkConsumedSuccess => 'تم وضع علامة على العنصر كمستهلك.';

  @override
  String get foodModule => 'الطعام';

  @override
  String get foodModuleDescription =>
      'تتبع مخزون الطعام وتواريخ الانتهاء والاستهلاك';

  @override
  String get foodNameLabel => 'الاسم';

  @override
  String get foodNameRequired => 'أدخل اسمًا';

  @override
  String get foodNoCategory => 'بدون فئة';

  @override
  String get foodNoExpiry => 'بدون تاريخ انتهاء';

  @override
  String get foodNoExpiryDate => 'لا يوجد تاريخ انتهاء';

  @override
  String get foodNoExpiryItems => 'لا توجد مواد غذائية لها تاريخ انتهاء.';

  @override
  String get foodNoPrice => 'بدون سعر';

  @override
  String get foodNotesLabel => 'ملاحظات';

  @override
  String get foodQuickAll => 'كل العناصر';

  @override
  String get foodRecentItems => 'العناصر الحديثة';

  @override
  String get foodRefreshError => 'تعذر تحديث المواد الغذائية. حاول مرة أخرى.';

  @override
  String get foodRefreshTooltip => 'تحديث المواد الغذائية';

  @override
  String get foodRefreshWarnings => 'إعادة فحص التنبيهات';

  @override
  String get foodRefreshWarningsFailed => 'تعذر تحديث التنبيهات.';

  @override
  String get foodSaveChanges => 'حفظ التغييرات';

  @override
  String get foodScannedProduct => 'منتج ممسوح ضوئيًا';

  @override
  String get foodSearchClearTooltip => 'مسح البحث';

  @override
  String get foodSeeAll => 'عرض الكل';

  @override
  String get foodSelectCategory => 'اختر فئة';

  @override
  String get foodSelectIcon => 'اختر رمزًا للطعام';

  @override
  String get foodSelectLocation => 'اختر موقعًا';

  @override
  String get foodSortAscending => 'تصاعدي';

  @override
  String get foodSortBy => 'ترتيب المواد الغذائية';

  @override
  String get foodSortDescending => 'تنازلي';

  @override
  String get foodSortTitle => 'ترتيب العناصر';

  @override
  String get foodStatsExpiringSoon => 'تنتهي قريبًا';

  @override
  String get foodStatsHealthScore => 'صحة المخزون';

  @override
  String get foodStatsStockValue => 'قيمة المخزون';

  @override
  String get foodStatsTotalItems => 'إجمالي العناصر';

  @override
  String get foodUnitLabel => 'الوحدة';

  @override
  String foodUnitName(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'piece': 'قطعة',
      'gram': 'غ',
      'kilogram': 'كغ',
      'milligram': 'ملغ',
      'ounce': 'أونصة',
      'pound': 'رطل',
      'liter': 'لتر',
      'milliliter': 'مل',
      'cup': 'كوب',
      'tablespoon': 'ملعقة كبيرة',
      'teaspoon': 'ملعقة صغيرة',
      'fluidOunce': 'أونصة سائلة',
      'can': 'علبة',
      'package': 'عبوة',
      'bunch': 'حزمة',
      'pinch': 'رشة',
      'dash': 'رشة',
      'slice': 'شريحة',
      'clove': 'فص',
      'stick': 'قطعة',
      'handful': 'حفنة',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String get foodUpdateError => 'تعذر تحديث العنصر. حاول مرة أخرى.';

  @override
  String get foodUpdateSuccess => 'تم تحديث العنصر الغذائي';

  @override
  String get foodViewGrid => 'شبكة';

  @override
  String get foodViewHistory => 'عرض السجل';

  @override
  String get foodViewList => 'قائمة';

  @override
  String get foodViewTable => 'جدول';

  @override
  String get foodWarningRecheck => 'إعادة فحص التحذيرات';

  @override
  String get foodWarningSafetyTitle => 'تحذير سلامة';

  @override
  String get foodWarningsRefreshError => 'تعذر تحديث تحذيرات المواد الغذائية.';

  @override
  String foodWarningViewAll(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get forceOfflineTileLabel => 'فرض وضع التغيب عن الإنترنت (developer)';

  @override
  String get forceOfflineTileSubtitle =>
      'تجاوز المطور: تصرف كأن الجهاز غير متصل. استخدمه لاختبار سلوك التغيب عن الإنترنت.';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get forgotPasswordBody =>
      'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة تعيين.';

  @override
  String get forgotPasswordEmailInvalid => 'أدخل عنوان بريد إلكتروني صالح';

  @override
  String get forgotPasswordEmailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get forgotPasswordError =>
      'تعذّر على هومي إرسال رابط إعادة التعيين. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get forgotPasswordHeading => 'هل نسيت كلمة المرور؟';

  @override
  String get forgotPasswordUnavailable =>
      'إعادة تعيين كلمة المرور غير متاحة حالياً. تواصل مع المسؤول لإعادة تعيين كلمتك.';

  @override
  String get forgotPasswordSendAgain => 'إرسال مجددًا';

  @override
  String get forgotPasswordSubmit => 'إرسال رابط إعادة التعيين';

  @override
  String get forgotPasswordSubmitting => 'جارٍ الإرسال…';

  @override
  String get forgotPasswordSuccessBody =>
      'إذا كان هناك حساب مرتبط بهذا البريد، فقد أُرسل رابط إعادة تعيين.';

  @override
  String get forgotPasswordSuccessTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get generateQrLabel => 'إنشاء ملصق QR';

  @override
  String get globalSearchClearRecent => 'مسح الأخيرة';

  @override
  String get globalSearchError => 'تعذّر تحميل النتائج. حاول مجددًا.';

  @override
  String get globalSearchHint => 'ابحث في كل شيء';

  @override
  String get globalSearchHintBody =>
      'ابحث عن العناصر والمؤن والتسوق والمصروفات والشاشات والمزيد';

  @override
  String get globalSearchNoResults => 'لا توجد نتائج';

  @override
  String get globalSearchNoResultsBody => 'جرّب مصطلح بحث مختلف';

  @override
  String get globalSearchPlaceholder => 'ابحث…';

  @override
  String get globalSearchRecent => 'الأخيرة';

  @override
  String get globalSearchScreensSection => 'الشاشات';

  @override
  String get globalSearchTooltip => 'بحث';

  @override
  String searchMinCharsHint(int count) {
    return 'اكتب $count أحرف على الأقل للبحث';
  }

  @override
  String searchShortcutTip(String shortcut) {
    return 'تلميح: اضغط $shortcut في أي مكان لفتح البحث';
  }

  @override
  String get searchOfflineError => 'أنت غير متصل. اتصل بالإنترنت للبحث.';

  @override
  String get searchPartialError => 'تعذّر تحميل بعض النتائج.';

  @override
  String get groupLoadError => 'تعذّر تحميل المجموعات. حاول مرة أخرى.';

  @override
  String get groupNoOthers => 'لا توجد مجموعات أخرى';

  @override
  String groupSwitchedSuccess(String name) {
    return 'تم التبديل إلى $name';
  }

  @override
  String get groupSwitcherTitle => 'تبديل المجموعة';

  @override
  String get groupTokenHelper => 'رمز دعوة اختياري من أسرتك.';

  @override
  String get groupTokenLabel => 'رمز المجموعة';

  @override
  String get hideEmptyFieldsTooltip => 'إخفاء الحقول الفارغة';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get home => 'الرئيسية';

  @override
  String get homeSettings => 'إعدادات المنزل';

  @override
  String get imageViewerCloseTooltip => 'إغلاق';

  @override
  String get imageViewerDownloaded => 'تم الحفظ في المعرض';

  @override
  String get imageViewerDownloadFailed => 'تعذر حفظ الصورة';

  @override
  String get imageViewerDownloadTooltip => 'حفظ في الجهاز';

  @override
  String get imageViewerEditConfirm => 'تم';

  @override
  String get imageViewerEditFailed => 'تعذر فتح المحرر';

  @override
  String get imageViewerEditSynced => 'تم حفظ تعديلات الصورة';

  @override
  String get imageViewerEditSyncFailed => 'تعذر حفظ تعديلات الصورة';

  @override
  String get imageViewerEditTooltip => 'قص / تدوير';

  @override
  String imageViewerPageLabel(int index, int total) {
    return 'الصورة $index من $total';
  }

  @override
  String get importsExportAction => 'تصدير CSV';

  @override
  String get importsExportDescription => 'حمّل عناصر كملف CSV.';

  @override
  String get importsExportError => 'فشل التصدير. حاول مرة أخرى.';

  @override
  String get importsExportSuccess => 'تم تصدير العناصر.';

  @override
  String get importsExportTitle => 'تصدير العناصر';

  @override
  String get importsHint =>
      'تستخدم عملية الاستيراد نفس تنسيق CSV الخاص بالتصدير.';

  @override
  String get importsImportAction => 'اختر ملف CSV';

  @override
  String get importsImportDescription =>
      'ارفع ملف CSV لإضافة العناصر أو دمجها.';

  @override
  String get importsImportError =>
      'فشل الاستيراد. تحقق من الملف وحاول مرة أخرى.';

  @override
  String importsImportSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count عناصر.',
      one: 'تم استيراد عنصر واحد.',
      zero: 'لم يتم استيراد عناصر.',
    );
    return '$_temp0';
  }

  @override
  String get importsImportTitle => 'استيراد العناصر';

  @override
  String get importsTile => 'الاستيراد / التصدير';

  @override
  String get importsTitle => 'الاستيراد / التصدير';

  @override
  String get increaseQuantityTooltip => 'زيادة الكمية';

  @override
  String get insecureHttpWarning =>
      'يستخدم هذا الخادم HTTP. استخدمه فقط مع خوادم التطوير المحلية أو الموثوقة.';

  @override
  String get insuranceCoverageEndLabel => 'نهاية التغطية';

  @override
  String get insuranceCoverageStartLabel => 'بداية التغطية';

  @override
  String get insuranceNotesLabel => 'ملاحظات التأمين';

  @override
  String get insurancePolicyNumberLabel => 'رقم الوثيقة';

  @override
  String get insuranceSection => 'التأمين';

  @override
  String get invalidServerUrlError =>
      'أدخل رابط خادم صالحًا يبدأ بـ http:// أو https://.';

  @override
  String get inventoryModule => 'المخزون';

  @override
  String get inviteCreate => 'إنشاء دعوة';

  @override
  String get inviteCreateDiscard => 'إلغاء';

  @override
  String get inviteCreateTitle => 'دعوة جديدة';

  @override
  String get inviteExpired => 'منتهية الصلاحية';

  @override
  String inviteExpiresIn(int days) {
    return 'تنتهي خلال $days أيام';
  }

  @override
  String get inviteLinkCopied => 'تم نسخ رابط الدعوة.';

  @override
  String get inviteRole => 'الدور (اختياري)';

  @override
  String get invitesEmpty => 'لا توجد دعوات نشطة.';

  @override
  String get invitesTile => 'الدعوات';

  @override
  String get invitesTitle => 'الدعوات';

  @override
  String itemAssetId(String assetId) {
    return 'معرّف الأصل: $assetId';
  }

  @override
  String get itemBackToInventory => 'العودة إلى المخزون';

  @override
  String get itemConditionFair => 'مقبول';

  @override
  String get itemConditionGood => 'جيد';

  @override
  String get itemConditionNew => 'جديد';

  @override
  String get itemConditionPoor => 'رديء';

  @override
  String itemCreatedAt(String dateTime) {
    return 'تم الإنشاء في $dateTime';
  }

  @override
  String get itemDeleteTooltip => 'حذف العنصر';

  @override
  String get itemDetailLoadError => 'تعذر على هومي تحميل هذا العنصر.';

  @override
  String get itemDetailLoading => 'جارٍ تحميل تفاصيل العنصر...';

  @override
  String get itemDetailNotFoundBody => 'لم يعد هذا العنصر متاحًا.';

  @override
  String get itemDetailNotFoundTitle => 'العنصر غير موجود';

  @override
  String get itemDetailRetry => 'إعادة تحميل تفاصيل العنصر';

  @override
  String get itemDetailsNoLocation => 'لا يوجد موقع';

  @override
  String get itemDetailsNoValue => 'لا توجد قيمة';

  @override
  String get itemDetailStaleWarning =>
      'قد تكون تفاصيل العنصر غير محدثة. اسحب للتحديث مرة أخرى.';

  @override
  String get itemEditTooltip => 'تعديل العنصر';

  @override
  String get itemForm409Conflict => 'يوجد عنصر بهذا المعرف بالفعل.';

  @override
  String get itemForm409ViewItem => 'عرض العنصر';

  @override
  String get itemFormAddAttachment => 'إضافة مرفق';

  @override
  String get itemFormAddField => 'إضافة حقل';

  @override
  String get itemFormArchivedLabel => 'مؤرشف';

  @override
  String get itemFormArchivedSubtitle => 'إخفاء هذا العنصر من المخزون النشط';

  @override
  String get itemFormAssetIdHint => 'مثال: SN-00123';

  @override
  String get itemFormAssetIdLabel => 'معرف الأصل';

  @override
  String get itemFormAttachmentsHelp =>
      'تُفتح المرفقات من ورقة وسائط التفاصيل.';

  @override
  String get itemFormBarcodeLabel => 'الباركود';

  @override
  String get itemFormConditionLabel => 'الحالة';

  @override
  String get itemFormCoverageEndHint => 'اختر تاريخاً';

  @override
  String get itemFormCoverageEndLabel => 'نهاية التغطية';

  @override
  String get itemFormCoverageStartHint => 'اختر تاريخاً';

  @override
  String get itemFormCoverageStartLabel => 'بداية التغطية';

  @override
  String get itemFormCustomFieldEditingSoon =>
      'سيظهر تعديل الحقول المخصصة هنا.';

  @override
  String get itemFormCustomFieldRemoved => 'تمت إزالة الحقل المخصص.';

  @override
  String get itemFormCustomFieldsEmpty => 'لا توجد حقول مخصصة بعد.';

  @override
  String get itemFormCustomFieldsSection => 'الحقول المخصصة';

  @override
  String get itemFormCustomFieldUndo => 'تراجع';

  @override
  String get itemFormDateClearTooltip => 'مسح التاريخ';

  @override
  String get itemFormDescriptionLabel => 'الوصف';

  @override
  String get itemFormFieldDone => 'تم';

  @override
  String get itemFormFieldNameHint => 'مثال: الرقم التسلسلي';

  @override
  String get itemFormFieldNameLabel => 'اسم الحقل';

  @override
  String get itemFormFieldTypeLabel => 'النوع';

  @override
  String get itemFormFieldTypeNumber => 'رقم';

  @override
  String get itemFormFieldTypeText => 'نص';

  @override
  String get itemFormFieldValueHintNumber => '0';

  @override
  String get itemFormFieldValueHintText => 'أدخل قيمة';

  @override
  String get itemFormFieldValueLabel => 'القيمة';

  @override
  String get itemFormInsuranceNotesLabel => 'ملاحظات التأمين';

  @override
  String get itemFormInsuranceProviderLabel => 'مزوّد التأمين';

  @override
  String get itemFormInsuranceValueLabel => 'قيمة التأمين';

  @override
  String get itemFormInsuredLabel => 'مؤمَّن';

  @override
  String get itemFormLifetimeWarrantyLabel => 'ضمان مدى الحياة';

  @override
  String get itemFormLoadError => 'تعذر على هومي تحميل نموذج هذا العنصر.';

  @override
  String get itemFormLoading => 'جارٍ تحميل نموذج العنصر...';

  @override
  String get itemFormLocationLabel => 'الموقع';

  @override
  String itemFormLockedParentBanner(String parentItemName) {
    return 'عنصر فرعي من: $parentItemName';
  }

  @override
  String get itemFormLowStockThresholdLabel => 'حد انخفاض المخزون';

  @override
  String get itemFormManufacturerLabel => 'الشركة المصنّعة';

  @override
  String get itemFormModelNumberLabel => 'رقم الطراز';

  @override
  String get itemFormNoLocationSelected => 'لم يتم تحديد موقع';

  @override
  String get itemFormNoTagsSelected => 'لم يتم تحديد وسوم';

  @override
  String get itemFormNotesLabel => 'الملاحظات';

  @override
  String get itemFormParentItemClearTooltip => 'إزالة العنصر الأب';

  @override
  String get itemFormParentItemHint => 'لا يوجد عنصر أب';

  @override
  String get itemFormParentItemLabel => 'العنصر الأب';

  @override
  String get itemFormParentItemTapHint => 'انقر للاختيار';

  @override
  String get itemFormParentSearchEmpty => 'لم يتم العثور على عناصر.';

  @override
  String get itemFormParentSearchEmptyBody => 'جرب مصطلح بحث مختلف.';

  @override
  String get itemFormParentSearchHint => 'ابحث عن عناصر…';

  @override
  String get itemFormPolicyNumberLabel => 'رقم الوثيقة';

  @override
  String get itemFormPurchaseDateHint => 'اختر تاريخاً';

  @override
  String get itemFormPurchaseDateLabel => 'تاريخ الشراء';

  @override
  String get itemFormPurchaseFromLabel => 'تم الشراء من';

  @override
  String get itemFormQuantityLabel => 'الكمية';

  @override
  String get itemFormSaveError =>
      'تعذر على Hoomi حفظ هذا العنصر. حاول مرة أخرى.';

  @override
  String get itemFormSaveRetry => 'إعادة المحاولة';

  @override
  String get itemFormSelectParentTitle => 'اختر العنصر الأب';

  @override
  String get itemFormSerialNumberLabel => 'الرقم التسلسلي';

  @override
  String get itemFormSoldDateHint => 'اختر تاريخاً';

  @override
  String get itemFormSoldDateLabel => 'تاريخ البيع';

  @override
  String get itemFormSoldDetailsSection => 'تفاصيل البيع';

  @override
  String get itemFormSoldNotesHint => 'أي ملاحظات حول عملية البيع';

  @override
  String get itemFormSoldNotesLabel => 'ملاحظات البيع';

  @override
  String get itemFormSoldPriceHint => '0.00';

  @override
  String get itemFormSoldPriceLabel => 'سعر البيع';

  @override
  String get itemFormSoldToHint => 'اسم المشتري أو الجهة';

  @override
  String get itemFormSoldToLabel => 'بيع إلى';

  @override
  String get itemFormStatusSection => 'الحالة';

  @override
  String get itemFormSyncChildLocationsLabel => 'مزامنة مواقع العناصر الفرعية';

  @override
  String get itemFormSyncChildLocationsSubtitle =>
      'تحديث العناصر الفرعية عند تغيير موقع هذا العنصر';

  @override
  String get itemFormTagsLabel => 'الوسوم';

  @override
  String get itemFormTitleCreate => 'إنشاء عنصر';

  @override
  String get itemFormTitleEdit => 'تعديل العنصر';

  @override
  String get itemFormTypeConsumable => 'مستهلك';

  @override
  String get itemFormTypeDurable => 'متين';

  @override
  String get itemFormTypeLabel => 'نوع العنصر';

  @override
  String get itemFormTypeNone => 'بلا';

  @override
  String get itemFormValueLabel => 'القيمة';

  @override
  String get itemFormWarrantyDetailsLabel => 'تفاصيل الضمان';

  @override
  String get itemFormWarrantyExpiresHint => 'اختر تاريخ الانتهاء';

  @override
  String get itemFormWarrantyExpiresLabel => 'انتهاء الضمان';

  @override
  String get itemInformationSection => 'معلومات العنصر';

  @override
  String itemInsuranceCoverageLabel(String value) {
    return 'التغطية: $value';
  }

  @override
  String itemInsuranceProviderLabel(String value) {
    return 'المزوّد: $value';
  }

  @override
  String get itemLocationSection => 'موقع العنصر';

  @override
  String itemManufacturerLabel(String value) {
    return 'الشركة المصنّعة: $value';
  }

  @override
  String get itemMediaMutationFailure =>
      'فشلت تغييرات الوسائط، لكن تفاصيل العنصر المحفوظة لا تزال ظاهرة.';

  @override
  String itemModelLabel(String value) {
    return 'الطراز: $value';
  }

  @override
  String get itemNameLabel => 'اسم العنصر';

  @override
  String get itemPartialMediaFailure =>
      'تم حفظ العنصر، لكن بعض الوسائط ما زالت بحاجة إلى معالجة.';

  @override
  String itemPhotosQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة في الانتظار',
      many: '$count صورة في الانتظار',
      few: '$count صور في الانتظار',
      two: 'صورتان في الانتظار',
      one: 'صورة واحدة في الانتظار',
      zero: 'لا توجد صور في الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get itemPhotosSection => 'صور العنصر';

  @override
  String itemPurchaseFromLabel(String value) {
    return 'من: $value';
  }

  @override
  String get itemQrCardPrintButton => 'طباعة';

  @override
  String itemQuantityChip(int count) {
    return 'الكمية $count';
  }

  @override
  String get items => 'العناصر';

  @override
  String get itemsAddCustomFieldFilter => 'إضافة عامل تصفية للحقل';

  @override
  String get itemsAddFilterValue => 'إضافة';

  @override
  String get itemsAllShown => 'تم عرض جميع عناصر المخزون المطابقة';

  @override
  String get itemsAppendError =>
      'تعذر تحميل المزيد من عناصر المخزون. لا تزال النتائج الحالية متاحة.';

  @override
  String get itemsApplyFilters => 'تطبيق فلاتر العناصر';

  @override
  String itemsAssetIdNotFound(String id) {
    return 'لم يتم العثور على عنصر بمعرف الأصل #$id';
  }

  @override
  String get itemSaveFailure => 'تعذر حفظ العنصر. لا تزال تغييراتك موجودة.';

  @override
  String get itemsBulkActionTitle => 'تعديل العناصر جماعيًا';

  @override
  String get itemsBulkAddTags => 'إضافة وسوم إلى العناصر';

  @override
  String get itemsBulkApply => 'تطبيق التعديل الجماعي';

  @override
  String get itemsBulkChooseAction => 'اختر إجراء التعديل الجماعي';

  @override
  String get itemsBulkExportSelected => 'تصدير العناصر المحددة';

  @override
  String get itemsBulkFailure => 'تعذر إكمال التعديل الجماعي.';

  @override
  String itemsBulkPartialSuccess(int updatedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      updatedCount,
      locale: localeName,
      other: 'تم تحديث $updatedCount عنصر مع بعض الأخطاء',
      many: 'تم تحديث $updatedCount عنصرًا مع بعض الأخطاء',
      few: 'تم تحديث $updatedCount عناصر مع بعض الأخطاء',
      two: 'تم تحديث عنصرين مع بعض الأخطاء',
      one: 'تم تحديث عنصر واحد مع بعض الأخطاء',
      zero: 'اكتمل التعديل الجماعي مع أخطاء',
    );
    return '$_temp0';
  }

  @override
  String get itemsBulkRemoveTags => 'إزالة وسوم من العناصر';

  @override
  String get itemsBulkSetField => 'تعيين حقل مخصص';

  @override
  String get itemsBulkSetLocation => 'تعيين موقع العنصر';

  @override
  String get itemsBulkSubmitting => 'جارٍ تطبيق التعديل الجماعي...';

  @override
  String itemsBulkSuccess(int updatedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      updatedCount,
      locale: localeName,
      other: 'تم تحديث $updatedCount عنصر بنجاح',
      many: 'تم تحديث $updatedCount عنصرًا بنجاح',
      few: 'تم تحديث $updatedCount عناصر بنجاح',
      two: 'تم تحديث عنصرين بنجاح',
      one: 'تم تحديث عنصر واحد بنجاح',
      zero: 'لم يتم تحديث أي عنصر',
    );
    return '$_temp0';
  }

  @override
  String get itemsClearAllFilters => 'مسح الكل';

  @override
  String get itemsClearSearch => 'مسح بحث العناصر';

  @override
  String get itemsClearSelection => 'مسح تحديد العناصر';

  @override
  String get itemsCustomFieldName => 'حقل مخصص';

  @override
  String get itemsCustomFieldValue => 'القيمة';

  @override
  String get itemsEmptyBody => 'ستظهر عناصر المخزون هنا بعد إضافتها.';

  @override
  String get itemsEmptyTitle => 'لا يوجد مخزون بعد';

  @override
  String itemSerialLabel(String value) {
    return 'الرقم التسلسلي: $value';
  }

  @override
  String get itemsError =>
      'تعذر على هومي تحميل المخزون. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get itemsExcludeSelectedTags => 'استبعاد الوسوم المحددة';

  @override
  String get itemsExportCsv => 'تصدير CSV';

  @override
  String get itemsExportError => 'فشل التصدير. تحقق من اتصالك وأعد المحاولة.';

  @override
  String get itemsFilterAssignedModulesLabel => 'الوحدات';

  @override
  String get itemsFilterItemTypesLabel => 'أنواع العناصر';

  @override
  String get itemsFilterTitle => 'تطبيق فلاتر العناصر';

  @override
  String get itemsFilterTooltip => 'فتح فلاتر العناصر';

  @override
  String get itemShareTooltip => 'مشاركة العنصر';

  @override
  String itemStatusLentTo(String name) {
    return 'مُعار إلى $name';
  }

  @override
  String get itemStatusServiceDue => 'الصيانة مستحقة';

  @override
  String get itemStatusWarrantySoon => 'الضمان ينتهي قريبًا';

  @override
  String get itemsHasPhotos => 'تحتوي على صور';

  @override
  String get itemsImportCsv => 'استيراد CSV';

  @override
  String get itemsImportError =>
      'فشل الاستيراد. تحقق من تنسيق ملف CSV وأعد المحاولة.';

  @override
  String get itemsImporting => 'جارٍ الاستيراد…';

  @override
  String itemsImportSuccess(int count) {
    return 'اكتمل الاستيراد — تمت إضافة $count عنصر';
  }

  @override
  String get itemsIncludeArchived => 'تضمين العناصر المؤرشفة';

  @override
  String get itemsInvalidId => 'أدخل معرفًا صالحًا قبل إضافة هذا الفلتر.';

  @override
  String get itemsInventoryTitle => 'المخزون';

  @override
  String get itemsLoading => 'جارٍ تحميل المخزون...';

  @override
  String get itemsLoadingMore => 'جارٍ تحميل المزيد من عناصر المخزون...';

  @override
  String get itemsLoadMore => 'تحميل المزيد من العناصر';

  @override
  String get itemsLocationChipPrefix => 'موقع';

  @override
  String get itemsLocationIdsLabel => 'المواقع';

  @override
  String get itemsNoLocation => 'لا يوجد موقع';

  @override
  String get itemsNoLocations => 'لم يتم تحديد مواقع';

  @override
  String get itemsNoResultsBody =>
      'جرّب تغيير البحث أو الفلاتر أو الترتيب لرؤية المزيد من المخزون.';

  @override
  String get itemsNoResultsTitle => 'لا توجد عناصر مخزون مطابقة';

  @override
  String get itemsNoTags => 'لا توجد وسوم';

  @override
  String get itemsNoValue => 'لا توجد قيمة';

  @override
  String get itemsPerPageLabel => 'عدد العناصر في الصفحة';

  @override
  String itemsPerPageValue(int count) {
    return '$count لكل صفحة';
  }

  @override
  String get itemsPhotoFilterAny => 'الكل';

  @override
  String get itemsPhotoFilterLabel => 'وجود صور';

  @override
  String get itemsPlaceholderBody =>
      'سيظهر البحث والفلاتر وقوائم المخزون هنا بعد مرحلة العناصر.';

  @override
  String get itemsPlaceholderTitle => 'العناصر قريبًا';

  @override
  String get itemsQuantityFieldHelper =>
      'حقل التخصيص المدعوم في المرحلة 5 هو quantity فقط.';

  @override
  String get itemsQuantityFieldLabel => 'الكمية';

  @override
  String itemsQuantityValue(int count) {
    return 'الكمية: $count';
  }

  @override
  String get itemsQueryError =>
      'تعذر تحديث نتائج المخزون. لا تزال النتائج الحالية متاحة.';

  @override
  String get itemsRefreshing => 'جارٍ تحديث المخزون';

  @override
  String get itemsRetry => 'إعادة تحميل المخزون';

  @override
  String get itemsRetryLoadMore => 'إعادة محاولة تحميل المزيد';

  @override
  String get itemsSearchHint => 'البحث في العناصر، العلامات، المواقع';

  @override
  String get itemsSearchTipsAssetId =>
      'ابدأ بـ # للانتقال مباشرة إلى عنصر عبر معرف الأصل — مثال: #ABC-001';

  @override
  String get itemsSearchTipsFilter =>
      'اضغط على أيقونة التصفية للتصفية حسب الموقع أو الفئة أو العلامة';

  @override
  String get itemsSearchTipsKeyword =>
      'اكتب أي كلمة للبحث بالاسم أو الملاحظات أو الوصف';

  @override
  String get itemsSearchTipsTitle => 'نصائح البحث';

  @override
  String itemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count عنصر',
      many: 'تم تحديد $count عنصرًا',
      few: 'تم تحديد $count عناصر',
      two: 'تم تحديد عنصرين',
      one: 'تم تحديد عنصر واحد',
      zero: 'لا توجد عناصر محددة',
    );
    return '$_temp0';
  }

  @override
  String itemsShownCount(int shownCount, int totalCount) {
    return 'تم عرض $shownCount من أصل $totalCount عنصر';
  }

  @override
  String get itemsSortName => 'الاسم';

  @override
  String get itemsSortNewest => 'الأحدث';

  @override
  String get itemsSortTooltip => 'ترتيب نتائج المخزون';

  @override
  String get itemsSortUpdated => 'المحدثة مؤخرًا';

  @override
  String get itemsSortValueHigh => 'السعر: من الأعلى إلى الأقل';

  @override
  String get itemsSortValueLow => 'السعر: من الأقل إلى الأعلى';

  @override
  String get itemsTableColCategory => 'الفئة';

  @override
  String get itemsTableColCondition => 'الحالة';

  @override
  String get itemsTableColLocation => 'الموقع';

  @override
  String get itemsTableColName => 'الاسم';

  @override
  String get itemsTableColValue => 'السعر';

  @override
  String get itemsTagChipPrefix => 'وسم';

  @override
  String get itemsTagIdsLabel => 'الوسوم';

  @override
  String get itemsTaxonomyFiltersUpdated =>
      'تمت إزالة بعض فلاتر التصنيف المحفوظة لأنها لم تعد موجودة.';

  @override
  String get itemsViewToggleGrid => 'عرض الشبكة';

  @override
  String get itemsViewToggleTable => 'عرض الجدول';

  @override
  String get itemsWithoutPhotos => 'بدون صور';

  @override
  String get itemTagsSection => 'Item Tags';

  @override
  String itemUpdatedAt(String dateTime) {
    return 'تم التحديث في $dateTime';
  }

  @override
  String get itemValidationLocationRequired =>
      'اختر موقعًا قبل حفظ هذا العنصر.';

  @override
  String get itemValidationNameRequired => 'أدخل اسم العنصر قبل الحفظ.';

  @override
  String get itemValidationQuantityRequired => 'أدخل كمية قبل حفظ هذا العنصر.';

  @override
  String get itemValidationValueRequired => 'أدخل قيمة قبل حفظ هذا العنصر.';

  @override
  String itemValueLabel(String value) {
    return 'القيمة: $value';
  }

  @override
  String get keepMeSignedIn => 'إبقني مسجلاً للدخول';

  @override
  String get labelMakerDialogDescription => 'عاين الملصق، ثم نزّله أو اطبعه.';

  @override
  String get labelMakerDialogTitle => 'طباعة الملصق';

  @override
  String get labelMakerDownloadAction => 'تنزيل PNG';

  @override
  String get labelMakerDownloadError => 'تعذّر حفظ الملصق.';

  @override
  String get labelMakerDownloadSuccess => 'تم حفظ الملصق.';

  @override
  String get labelMakerLoadError => 'تعذّر تحميل الملصق.';

  @override
  String get labelMakerLoading => 'جارٍ تحميل الملصق…';

  @override
  String get labelMakerPrintAction => 'طباعة';

  @override
  String get labelMakerServerPrintAction => 'إرسال إلى الطابعة';

  @override
  String get labelMakerServerPrintError => 'تعذّر الإرسال إلى الطابعة.';

  @override
  String get labelMakerServerPrintSuccess => 'تم الإرسال إلى الطابعة.';

  @override
  String get labelTabLabel => 'ملصق';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'الإنجليزية';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get lendingBorrowerNameLabel => 'اسم المستعير';

  @override
  String get lendingBorrowerNameRequired => 'أدخل اسم المستعير قبل الحفظ.';

  @override
  String get lendingDeleteAction => 'حذف سجل الإعارة';

  @override
  String get lendingDeleteConfirmAction => 'حذف سجل الإعارة';

  @override
  String lendingDeleteDialogBody(String borrowerName) {
    return 'حذف سجل الإعارة الخاص بـ $borrowerName؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String get lendingDeleteDialogTitle => 'حذف سجل الإعارة';

  @override
  String get lendingDeleteError =>
      'تعذر على هومي حذف سجل الإعارة. حاول مرة أخرى.';

  @override
  String get lendingEmptyBody =>
      'تتبع من استعار هذا العنصر. اضغط على إعارة العنصر لتسجيل إعارة.';

  @override
  String get lendingEmptyTitle => 'لا توجد سجلات إعارة بعد';

  @override
  String get lendingExpectedReturnLabel => 'تاريخ الإعادة المتوقع';

  @override
  String get lendingLendAction => 'إعارة العنصر';

  @override
  String get lendingLentDateLabel => 'تاريخ الإعارة';

  @override
  String get lendingLentDateRequired => 'أدخل تاريخ الإعارة قبل الحفظ.';

  @override
  String get lendingLoadError =>
      'تعذر على هومي تحميل سجلات الإعارة. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get lendingMarkReturnedAction => 'تمييز كمُعاد';

  @override
  String get lendingNoActiveLoans => 'لا توجد إعارات نشطة';

  @override
  String get lendingNoHistory => 'لا يوجد سجل إعارات';

  @override
  String get lendingNotesLabel => 'ملاحظات';

  @override
  String get lendingReloadAction => 'إعادة تحميل الإعارة';

  @override
  String get lendingReturnError =>
      'تعذر على هومي تمييز هذا العنصر كمُعاد. حاول مرة أخرى.';

  @override
  String get lendingReturnSuccess => 'تم التمييز كمُعاد.';

  @override
  String get lendingSaveAction => 'حفظ الإعارة';

  @override
  String get lendingSaveError =>
      'تعذر على هومي حفظ سجل الإعارة. راجع الحقول وحاول مرة أخرى.';

  @override
  String get lendingSectionActive => 'نشط';

  @override
  String get lendingSectionHistory => 'السجل';

  @override
  String get lendingSheetTitle => 'إعارة هذا العنصر';

  @override
  String get lendingStatusActive => 'نشط';

  @override
  String get lendingStatusReturned => 'مُعاد';

  @override
  String get lifetimeWarrantyLabel => 'ضمان مدى الحياة';

  @override
  String get location => 'الموقع';

  @override
  String get locationBreadcrumbLabel => 'المسار';

  @override
  String get locationBulkCancel => 'إلغاء';

  @override
  String locationBulkDeleteConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count عناصر؟',
      one: 'حذف عنصر واحد؟',
    );
    return '$_temp0';
  }

  @override
  String get locationBulkDeleteDescription =>
      'سيؤدي ذلك إلى إزالة العناصر المحددة نهائيًا.';

  @override
  String locationBulkDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم معالجة $count عناصر',
      one: 'تم معالجة عنصر واحد',
    );
    return '$_temp0';
  }

  @override
  String locationBulkDuplicateApply(int count) {
    return 'تكرار $count عناصر';
  }

  @override
  String get locationBulkDuplicateCountLabel => 'كم نسخة لكل عنصر؟';

  @override
  String get locationBulkDuplicateDefaultSuffix => ' (نسخة)';

  @override
  String get locationBulkDuplicateSuffixLabel => 'لاحقة الاسم (اختياري)';

  @override
  String get locationBulkDuplicateTitle => 'تكرار العناصر';

  @override
  String get locationBulkFailed => 'تعذر إكمال الإجراء المجمع.';

  @override
  String locationBulkMaintenanceApply(int count) {
    return 'تطبيق على $count عناصر';
  }

  @override
  String get locationBulkMaintenanceCost => 'التكلفة';

  @override
  String get locationBulkMaintenanceName => 'اسم المهمة';

  @override
  String get locationBulkMaintenanceNotes => 'ملاحظات';

  @override
  String get locationBulkMaintenanceScheduled => 'تاريخ الجدولة';

  @override
  String get locationBulkMaintenanceTitle => 'إنشاء مهمة صيانة';

  @override
  String locationBulkPartial(int done, int failed) {
    return 'نجح $done وفشل $failed';
  }

  @override
  String locationBulkProgressLabel(int done, int total) {
    return '$done من $total';
  }

  @override
  String get locationFilterTooltip => 'تصفية';

  @override
  String locationItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عناصر',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get locationLabelAction => 'طباعة ملصق الموقع';

  @override
  String get locationLabelDialogTitle => 'ملصق الموقع';

  @override
  String get locationLabelPrintAction => 'طباعة';

  @override
  String get locationLabelShareAction => 'مشاركة';

  @override
  String get locations => 'مواقع التخزين';

  @override
  String get locationsAddMarker => 'إضافة علامة';

  @override
  String get locationsAddTooltip => 'إضافة موقع';

  @override
  String get locationsCatalogEmptyHint => 'الكتالوج غير متوفر';

  @override
  String get locationsCatalogFilterAllLabel => 'الكل';

  @override
  String get locationsCatalogFilterItemTypesLabel => 'تصفية حسب نوع العنصر';

  @override
  String get locationsCatalogFilterModulesLabel => 'تصفية حسب الوحدة';

  @override
  String get locationsCatalogStoresLabel => 'ما يخزنه هذا الموقع';

  @override
  String get locationsCatalogTypeFoodHeader => 'طعام';

  @override
  String get locationsCatalogTypeOtherHeader => 'أخرى';

  @override
  String get locationsCatalogTypeSuppliesHeader => 'مستلزمات';

  @override
  String get locationsCatalogUsedByLabel => 'مستخدم من قبل الوحدات';

  @override
  String get locationsCollapseAll => 'طي الكل';

  @override
  String get locationsDeleteFloorPlan => 'حذف مخطط الطابق';

  @override
  String get locationsDeleteFloorPlanBody =>
      'سيؤدي هذا إلى حذف صورة مخطط الطابق وجميع العلامات نهائياً.';

  @override
  String get locationsDeleteFloorPlanConfirm => 'حذف';

  @override
  String get locationsDeleteFloorPlanDismiss => 'الاحتفاظ بمخطط الطابق';

  @override
  String get locationsDeleteFloorPlanTitle => 'حذف مخطط الطابق؟';

  @override
  String get locationSearchHint => 'ابحث في عناصر هذا الموقع';

  @override
  String get locationsExpandAll => 'توسيع الكل';

  @override
  String get locationsFloorPlan => 'مخطط الطابق';

  @override
  String get locationsFloorPlanEmpty => 'لا يوجد مخطط طابق بعد';

  @override
  String get locationsFloorPlanEmptyBody =>
      'قم بتحميل صورة لتحديد أماكن وجود العناصر في هذا الموقع.';

  @override
  String get locationsFloorPlanFallbackTitle => 'مخطط الطابق';

  @override
  String get locationsFloorPlanLoadError =>
      'تعذّر على هومي تحميل مخطط الطابق. تحقق من الاتصال وأعد المحاولة.';

  @override
  String get locationsFloorPlanSaveError =>
      'تعذّر على هومي حفظ تغييرات العلامات. أعد المحاولة.';

  @override
  String locationsFloorPlanTitle(String locationName) {
    return '$locationName — مخطط الطابق';
  }

  @override
  String get locationsFloorPlanUploadError =>
      'تعذّر على هومي تحميل مخطط الطابق. تحقق من الاتصال وأعد المحاولة.';

  @override
  String get locationsItemSearchEmpty =>
      'لا توجد عناصر تطابق بحثك — جرّب مصطلحاً مختلفاً.';

  @override
  String get locationsItemSearchHint => 'البحث في العناصر...';

  @override
  String get locationsItemSearchTitle => 'اختر عنصراً';

  @override
  String get locationsLoadError =>
      'تعذر على Hoomi تحميل المواقع. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get locationsLoading => 'جارٍ تحميل المواقع...';

  @override
  String get locationsMarkerPlacementHint =>
      'انقر في أي مكان على مخطط الطابق لوضع علامة.';

  @override
  String get locationsModule => 'المواقع';

  @override
  String get locationsMoreOptions => 'المزيد من الخيارات';

  @override
  String get locationSortTooltip => 'ترتيب';

  @override
  String get locationsRefreshError => 'تعذر تحديث المواقع. تحقق من اتصالك.';

  @override
  String get locationsReloadAction => 'إعادة تحميل المواقع';

  @override
  String locationsRemoveMarkerBody(String itemName) {
    return 'سيؤدي هذا إلى إزالة علامة \"$itemName\" من مخطط الطابق.';
  }

  @override
  String get locationsRemoveMarkerConfirm => 'إزالة';

  @override
  String get locationsRemoveMarkerDismiss => 'الاحتفاظ بالعلامة';

  @override
  String get locationsRemoveMarkerTitle => 'إزالة العلامة؟';

  @override
  String get locationsShowItems => 'إظهار العناصر';

  @override
  String get locationsUploadFloorPlan => 'تحميل مخطط الطابق';

  @override
  String get locationViewToggleGrid => 'عرض شبكي';

  @override
  String get locationViewToggleTable => 'عرض جدولي';

  @override
  String get loginBackendError =>
      'تعذر على هومي تسجيل دخولك. تحقق من بياناتك وحاول مرة أخرى.';

  @override
  String get loginBody =>
      'سجّل الدخول إلى خادم هومي الخاص بك. تبقى بياناتك في مكان استضافتها.';

  @override
  String get loginEmailInvalid => 'أدخل عنوان بريد إلكتروني صالح';

  @override
  String get loginEmailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get loginHeading => 'مرحبًا بعودتك';

  @override
  String get loginPasswordRequired => 'كلمة المرور مطلوبة';

  @override
  String loginServerRow(String host) {
    return 'الخادم: $host';
  }

  @override
  String get loginServerChange => 'تغيير';

  @override
  String get maintenanceAddAction => 'إضافة صيانة';

  @override
  String get maintenanceCompletedToggleLabel => 'تمييز كمكتملة';

  @override
  String get maintenanceCostLabel => 'التكلفة';

  @override
  String get maintenanceDeleteAction => 'حذف الصيانة';

  @override
  String get maintenanceDeleteConfirmAction => 'حذف الصيانة';

  @override
  String maintenanceDeleteConfirmBody(String name) {
    return 'سيتم حذف \"$name\" نهائياً.';
  }

  @override
  String get maintenanceDeleteConfirmCancel => 'الاحتفاظ بالإدخال';

  @override
  String get maintenanceDeleteConfirmTitle => 'حذف إدخال الصيانة؟';

  @override
  String maintenanceDeleteDialogBody(String maintenanceName) {
    return 'حذف $maintenanceName؟ سيتم إزالة هذا السجل نهائياً.';
  }

  @override
  String get maintenanceDeleteDialogTitle => 'حذف الصيانة';

  @override
  String get maintenanceDeletedSnackbar => 'تم حذف الإدخال';

  @override
  String get maintenanceDeleteError =>
      'تعذر على هومي حذف سجل الصيانة. حاول مرة أخرى.';

  @override
  String get maintenanceDeleteErrorSnackbar =>
      'تعذّر حذف الإدخال. حاول مرة أخرى.';

  @override
  String get maintenanceEditAction => 'تعديل الصيانة';

  @override
  String get maintenanceEmptyBody =>
      'جدول وتتبع صيانة هذا العنصر. اضغط على إضافة صيانة للبدء.';

  @override
  String get maintenanceEmptyCompletedBody => 'ستظهر الإدخالات المكتملة هنا.';

  @override
  String get maintenanceEmptyCompletedTitle => 'لا توجد صيانة مكتملة';

  @override
  String get maintenanceEmptyScheduledBody =>
      'اضغط على + لجدولة صيانة لأحد عناصرك.';

  @override
  String get maintenanceEmptyScheduledTitle => 'لا يوجد صيانة مجدولة';

  @override
  String get maintenanceEmptyTitle => 'لا توجد سجلات صيانة بعد';

  @override
  String get maintenanceHistoryTitle => 'سجل الصيانة';

  @override
  String get maintenanceLoadError =>
      'تعذر على هومي تحميل سجلات الصيانة. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get maintenanceMarkCompleteAction => 'تمييز كمكتملة';

  @override
  String get maintenanceMarkCompleteError =>
      'تعذر على هومي تحديث هذا السجل. حاول مرة أخرى.';

  @override
  String get maintenanceMarkCompleteErrorSnackbar =>
      'تعذّر وضع علامة مكتمل. حاول مرة أخرى.';

  @override
  String get maintenanceMarkCompleteSuccess => 'تم التمييز كمكتملة.';

  @override
  String get maintenanceMarkedCompleteSnackbar => 'تم وضع علامة مكتمل';

  @override
  String get maintenanceUndoCompleteAction => 'تراجع';

  @override
  String get maintenanceCompletionUndoneSnackbar => 'أُعيدت إلى غير منجزة';

  @override
  String get maintenanceUndoCompleteErrorSnackbar =>
      'تعذّر التراجع. حاول مرة أخرى.';

  @override
  String get maintenanceModule => 'الصيانة';

  @override
  String get maintenanceNameLabel => 'اسم الصيانة';

  @override
  String get maintenanceNameRequired => 'أدخل اسم الصيانة قبل الحفظ.';

  @override
  String get maintenanceNotesLabel => 'ملاحظات';

  @override
  String get maintenanceReloadAction => 'إعادة تحميل الصيانة';

  @override
  String get maintenanceSaveAction => 'حفظ الصيانة';

  @override
  String get maintenanceSaveError =>
      'تعذر على هومي حفظ سجل الصيانة. راجع الحقول وحاول مرة أخرى.';

  @override
  String get maintenanceScheduledDateLabel => 'التاريخ المجدول';

  @override
  String get maintenanceSheetTitleCreate => 'إضافة سجل صيانة';

  @override
  String get maintenanceSheetTitleEdit => 'تعديل سجل الصيانة';

  @override
  String get maintenanceStatusCompleted => 'مكتمل';

  @override
  String get maintenanceStatusPending => 'معلق';

  @override
  String get maintenanceStatusScheduled => 'مجدولة';

  @override
  String get maintenanceTabCompleted => 'مكتملة';

  @override
  String get maintenanceTabScheduled => 'مجدولة';

  @override
  String get markConsumed => 'تحديد كمستهلك';

  @override
  String get mcpConfigAccessAdmin => 'مسؤول';

  @override
  String get mcpConfigAccessLevel => 'مستوى الوصول';

  @override
  String get mcpConfigAccessRead => 'قراءة';

  @override
  String get mcpConfigAccessWrite => 'كتابة';

  @override
  String get mcpConfigAdminOperations => 'السماح بعمليات المسؤول';

  @override
  String get mcpConfigEnabled => 'تفعيل MCP';

  @override
  String get mcpConfigLoadError => 'تعذّر تحميل إعدادات MCP.';

  @override
  String get mcpConfigSaved => 'تم حفظ إعدادات MCP';

  @override
  String get mcpConfigTitle => 'إعدادات MCP';

  @override
  String mealPlanAddToShoppingButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إضافة $count وصفة إلى قائمة التسوق',
      many: 'إضافة $count وصفة إلى قائمة التسوق',
      few: 'إضافة $count وصفات إلى قائمة التسوق',
      two: 'إضافة وصفتين إلى قائمة التسوق',
      one: 'إضافة وصفة واحدة إلى قائمة التسوق',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanAssignFailure => 'تعذّرت إضافة الوجبة. حاول مرة أخرى.';

  @override
  String get mealPlanAssignSuccess => 'تمت إضافة الوجبة إلى الخطة.';

  @override
  String get mealPlanBulkBody => 'اختر نطاقًا زمنيًا. تُضاف كل وصفة مرة واحدة.';

  @override
  String mealPlanBulkDone(int count, int created, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت معالجة $count وصفة',
      many: 'تمت معالجة $count وصفة',
      few: 'تمت معالجة $count وصفات',
      two: 'تمت معالجة وصفتين',
      one: 'تمت معالجة وصفة واحدة',
      zero: 'لم تتم معالجة أي وصفة',
    );
    return '$_temp0: تمت إضافة $created عنصر، وتخطي $skipped.';
  }

  @override
  String mealPlanBulkFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّرت إضافة $count وصفة.',
      many: 'تعذّرت إضافة $count وصفة.',
      few: 'تعذّرت إضافة $count وصفات.',
      two: 'تعذّرت إضافة وصفتين.',
      one: 'تعذّرت إضافة وصفة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String mealPlanBulkProgress(int done, int total) {
    return '$done من $total';
  }

  @override
  String get mealPlanBulkTitle => 'إضافة الوصفات المخططة إلى قائمة';

  @override
  String get mealPlanDaySheetAddMeal => 'إضافة وجبة';

  @override
  String get mealPlanDaySheetAssign => 'تعيين الوجبة';

  @override
  String get mealPlanDaySheetRouteName => 'يوم في خطة الوجبات';

  @override
  String get mealPlanDaySheetSubtitle => 'راجع اليوم أو أضف وصفة أخرى.';

  @override
  String get mealPlanEmptyInRange => 'لا توجد وصفات مخططة ضمن هذا النطاق.';

  @override
  String get mealPlanLegendTitle => 'أنواع الوجبات';

  @override
  String get mealPlanLoadErrorBody =>
      'لا يزال التقويم متاحًا. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get mealPlanLoadErrorTitle => 'تعذّر تحميل هذا الشهر';

  @override
  String get mealPlanLoading => 'جارٍ تحميل خطة الوجبات';

  @override
  String mealPlanMealsForDate(String date) {
    return 'وجبات $date';
  }

  @override
  String get mealPlanMealTypeLabel => 'نوع الوجبة';

  @override
  String mealPlanMoreMealsShort(int count) {
    return '+$count';
  }

  @override
  String get mealPlanNextMonth => 'الشهر التالي';

  @override
  String get mealPlanNoActiveList => 'أنشئ قائمة تسوق أولًا.';

  @override
  String get mealPlanNoMealsForDay => 'لا توجد وجبات مخططة لهذا اليوم.';

  @override
  String get mealPlanNoMealsThisMonth => 'لا توجد وجبات مخططة لهذا الشهر';

  @override
  String get mealPlanNoMealsThisMonthBody =>
      'اختر يومًا من التقويم لإضافة أول وجبة.';

  @override
  String get mealPlanNoRecipes => 'أنشئ وصفة قبل إضافتها إلى خطة الوجبات.';

  @override
  String get mealPlanNotesLabel => 'ملاحظات (اختياري)';

  @override
  String get mealPlanPickEndDate => 'اختيار تاريخ الانتهاء';

  @override
  String get mealPlanPickStartDate => 'اختيار تاريخ البدء';

  @override
  String get mealPlanPlannedMeals => 'الوجبات المخططة';

  @override
  String get mealPlanPreviousMonth => 'الشهر السابق';

  @override
  String get mealPlanRangeFrom => 'من';

  @override
  String get mealPlanRangeTo => 'إلى';

  @override
  String get mealPlanRecipeLabel => 'الوصفة';

  @override
  String get mealPlanRecipeRequired => 'اختر وصفة.';

  @override
  String mealPlanRecipesInRange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وصفة في هذا النطاق',
      many: '$count وصفة في هذا النطاق',
      few: '$count وصفات في هذا النطاق',
      two: 'وصفتان في هذا النطاق',
      one: 'وصفة واحدة في هذا النطاق',
      zero: 'لا توجد وصفات في هذا النطاق',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanRecipesLoadFailure =>
      'تعذّر تحميل الوصفات. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get mealPlanRecipesLoading => 'جارٍ تحميل الوصفات…';

  @override
  String get mealPlanRemoveAction => 'إزالة الوجبة';

  @override
  String mealPlanRemoveBody(String recipeName) {
    return 'هل تريد إزالة $recipeName من هذا اليوم؟';
  }

  @override
  String get mealPlanRemoveFailure => 'تعذّرت إزالة الوجبة. حاول مرة أخرى.';

  @override
  String get mealPlanRemoveSuccess => 'تمت إزالة الوجبة من الخطة.';

  @override
  String get mealPlanRemoveTitle => 'إزالة الوجبة المخططة؟';

  @override
  String mealPlanRemoveTooltip(String recipeName) {
    return 'إزالة $recipeName';
  }

  @override
  String get mealPlanRetry => 'حاول مرة أخرى';

  @override
  String get mealPlanSubtitle =>
      'خطط للوجبات حسب اليوم، ثم أضف الوصفات التي تحتاجها إلى قائمة التسوق.';

  @override
  String get mealPlanTitle => 'خطة الوجبات';

  @override
  String get mealPlanToday => 'اليوم';

  @override
  String get mealSlotBreakfast => 'الإفطار';

  @override
  String get mealSlotDinner => 'العشاء';

  @override
  String get mealSlotLunch => 'الغداء';

  @override
  String get mealSlotSnack => 'وجبة خفيفة';

  @override
  String get mealPlanPreviousWeek => 'الأسبوع السابق';

  @override
  String get mealPlanNextWeek => 'الأسبوع التالي';

  @override
  String get mealPlanShowWeek => 'عرض الأسبوع';

  @override
  String get mealPlanShowMonth => 'عرض الشهر';

  @override
  String get mealPlanAddMeal => 'خطّط لوجبة';

  @override
  String get mealPlanNoMealsThisWeek => 'لا توجد وجبات مخطط لها هذا الأسبوع';

  @override
  String get mealPlanLoadErrorPeriod => 'تعذّر تحميل خطة الوجبات';

  @override
  String mealPlanDayMealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وجبة مخطط لها',
      few: '$count وجبات مخطط لها',
      two: 'وجبتان مخطط لهما',
      one: 'وجبة واحدة مخطط لها',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanOpenRecipe => 'فتح الوصفة';

  @override
  String mealPlanEntryActions(String recipeName) {
    return 'مزيد من الإجراءات لـ $recipeName';
  }

  @override
  String get mealPlanEditEntry => 'تعديل الوجبة';

  @override
  String get mealPlanDateLabel => 'التاريخ';

  @override
  String get mealPlanEditSuccess => 'تم تحديث الوجبة.';

  @override
  String get mealPlanEditFailure => 'تعذّر تحديث الوجبة. حاول مرة أخرى.';

  @override
  String mealPlanRemovedUndo(String recipeName) {
    return 'تمت إزالة $recipeName.';
  }

  @override
  String get mealPlanUndo => 'تراجع';

  @override
  String get mealPlanUndoFailure => 'تعذّرت استعادة الوجبة.';

  @override
  String get mealPlanDuplicateEntry =>
      'هذه الوصفة مخطط لها بالفعل لهذه الوجبة.';

  @override
  String mealPlanBulkSummary(int count, int created, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $count وصفات: أُضيف $created عنصر، وتم تخطي $skipped.',
      one: 'تمت إضافة وصفة واحدة: أُضيف $created عنصر، وتم تخطي $skipped.',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanBulkBodyScaled =>
      'اختر نطاقًا زمنيًا. تُضبط كميات المكونات حسب عدد مرات تخطيط كل وصفة.';

  @override
  String get mealPlanRangeLabel => 'النطاق الزمني';

  @override
  String get mealPlanPickRange => 'اختر النطاق الزمني';

  @override
  String get mealPlanBulkAllFailed => 'تعذّرت إضافة الوصفات. حاول مرة أخرى.';

  @override
  String get memberRemove => 'إزالة العضو';

  @override
  String get memberRemoveBody => 'سيفقد هذا العضو الوصول إلى المجموعة.';

  @override
  String get memberRemoveCancel => 'إلغاء';

  @override
  String get memberRemoveConfirm => 'إزالة العضو';

  @override
  String memberRemoveTitle(String name) {
    return 'إزالة $name؟';
  }

  @override
  String get membersEmpty => 'لا يوجد أعضاء حتى الآن.';

  @override
  String get membersEmptyHint => 'ادعُ شخصاً من شاشة الدعوات.';

  @override
  String get membersLoadError =>
      'تعذّر تحميل الأعضاء. اسحب إلى الأسفل لإعادة المحاولة.';

  @override
  String get membersSearchHint => 'ابحث في الأعضاء…';

  @override
  String get membersTile => 'الأعضاء';

  @override
  String get membersTitle => 'الأعضاء';

  @override
  String get modulePlaceholderBody =>
      'مسار هذه الوحدة جاهز الآن، وستصل تجربتها الكاملة في مرحلة لاحقة.';

  @override
  String get modulePlaceholderTitle => 'الوحدة قريبًا';

  @override
  String get more => 'المزيد';

  @override
  String moreProfileRole(String collection, String role) {
    return '$collection · $role';
  }

  @override
  String get moreHousehold => 'المنزل';

  @override
  String get moreInviteSomeone => 'دعوة شخص';

  @override
  String get moreInviteSomeoneSub => 'أرسل رابطًا أو رمزًا';

  @override
  String get moreSwitchHousehold => 'تبديل المنزل';

  @override
  String get moreCollectionSettings => 'إعدادات المجموعة';

  @override
  String get moreMakeItYours => 'اجعله على ذوقك';

  @override
  String get moreLookAndFeelSub => 'الألوان، الزجاج، حجم النص';

  @override
  String get moreYourAppsSub => 'تشغيل التطبيقات أو إيقافها';

  @override
  String get moreAllAppsSub => 'افتح أيًّا من تطبيقاتك';

  @override
  String get moreAccessData => 'الوصول والبيانات';

  @override
  String moreNotificationsNew(int count) {
    return '$count جديدة';
  }

  @override
  String get moreNotificationsNone => 'لا جديد';

  @override
  String get moreSecurity => 'الأمان وتسجيل الدخول';

  @override
  String get moreSecuritySub => 'التحقق بخطوتين، مفاتيح المرور، الجلسات';

  @override
  String get moreSyncBackup => 'المزامنة والنسخ الاحتياطي';

  @override
  String get moreHelp => 'المساعدة';

  @override
  String get moreHelpTips => 'المساعدة والنصائح';

  @override
  String get moreHelpTipsSub => 'أدلة وروابط الدعم';

  @override
  String get moreHelpDocs => 'التوثيق';

  @override
  String get moreHelpReportBug => 'الإبلاغ عن خطأ';

  @override
  String get moreHelpRequestFeature => 'طلب ميزة';

  @override
  String get moreShowWelcome => 'عرض الترحيب مجددًا';

  @override
  String get moreShowWelcomeSub => 'أعد الخطوات الأولى';

  @override
  String get moreAdvanced => 'متقدم';

  @override
  String get moreAdvancedSub => 'عنوان الخادم وخيارات المطوّر';

  @override
  String get name => 'الاسم';

  @override
  String get nameLabel => 'الاسم';

  @override
  String get navTags => 'العلامات';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get newToHoomi => 'جديد على هومي؟';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get noAttachments => 'لا توجد مرفقات';

  @override
  String get noCustomFields => 'لا توجد حقول مخصصة';

  @override
  String get noDate => 'لا يوجد تاريخ';

  @override
  String get noItemPhotosYet => 'لا توجد صور لهذا العنصر بعد';

  @override
  String get noMaintenanceHistoryBody => 'ستظهر سجلات الصيانة لهذا العنصر هنا.';

  @override
  String get noMaintenanceHistoryTitle => 'لا يوجد سجل صيانة بعد';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get noSubItems => 'لا توجد عناصر فرعية';

  @override
  String get notesAttachmentsSection => 'الملاحظات والمرفقات';

  @override
  String get notifBell => 'الإشعارات';

  @override
  String get notifDeleteError => 'تعذّر حذف الإشعار. حاول مرة أخرى.';

  @override
  String get notifEmptyBody => 'لا توجد إشعارات حتى الآن. تحقق لاحقًا.';

  @override
  String get notifEmptyTitle => 'لا يوجد جديد';

  @override
  String get notificationChannelsEmailDigest => 'ملخص البريد الإلكتروني';

  @override
  String get notificationChannelsLoadError => 'تعذّر تحميل إعدادات القنوات.';

  @override
  String get notificationChannelsPushEnabled => 'الإشعارات الفورية';

  @override
  String get notificationChannelsQuietHours => 'ساعات الصمت';

  @override
  String get notificationChannelsQuietHoursEnd => 'النهاية';

  @override
  String get notificationChannelsQuietHoursOff => 'إيقاف';

  @override
  String get notificationChannelsQuietHoursStart => 'البدء';

  @override
  String get notificationChannelsSaved => 'تم حفظ إعدادات القنوات';

  @override
  String get notificationChannelsTitle => 'قنوات الإشعارات';

  @override
  String get notificationLogExportCsv => 'تصدير CSV';

  @override
  String notificationLogRetried(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُعيدت محاولة $count إشعار.',
      many: 'أُعيدت محاولة $count إشعارًا.',
      few: 'أُعيدت محاولة $count إشعارات.',
      two: 'أُعيدت محاولة إشعارين.',
      one: 'أُعيدت محاولة إشعار واحد.',
      zero: 'لا توجد إشعارات فاشلة لإعادة المحاولة.',
    );
    return '$_temp0';
  }

  @override
  String get notificationLogRetryFailed => 'إعادة محاولة الفاشلة';

  @override
  String get notificationsModule => 'الإشعارات';

  @override
  String get notificationsToggleDescription =>
      'يعرض شريطًا عند وصول إشعار أثناء فتح Hoomi.';

  @override
  String get notificationsToggleLabel => 'التنبيهات داخل التطبيق';

  @override
  String get notifierCreate => 'إضافة';

  @override
  String get notifierCreateTitle => 'إشعار جديد';

  @override
  String get notifierDelete => 'حذف';

  @override
  String get notifierEditTitle => 'تعديل الإشعار';

  @override
  String get notifierIsActive => 'نشط';

  @override
  String get notifierName => 'الاسم';

  @override
  String get notifierSave => 'حفظ';

  @override
  String get notifiersEmpty => 'لا توجد إشعارات ويب هوك بعد.';

  @override
  String get notifiersEmptyHint =>
      'أضف واحدًا لإرسال التنبيهات إلى Discord وSlack وTelegram وغيرها.';

  @override
  String get notifiersLoadError =>
      'تعذّر تحميل إشعارات الويب هوك. اسحب إلى الأسفل لإعادة المحاولة.';

  @override
  String get notifiersTile => 'إشعارات الويب هوك';

  @override
  String get notifiersTitle => 'إشعارات الويب هوك';

  @override
  String get notifierTestFailed => 'فشل الاختبار.';

  @override
  String get notifierTestSuccess => 'تم إرسال الإشعار التجريبي.';

  @override
  String get notifierUrl => 'رابط Shoutrrr';

  @override
  String get notifierUrlHint => 'مثال: ntfy://topic';

  @override
  String get notifLoadError => 'تعذّر تحميل الإشعارات. اسحب للتحديث.';

  @override
  String get notifMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get notifMarkAllReadError => 'تعذّر تحديد الكل كمقروء. حاول مرة أخرى.';

  @override
  String get notifPrefEmailLabel => 'إشعارات البريد الإلكتروني';

  @override
  String get notifPreferencesTitle => 'تفضيلات الإشعارات';

  @override
  String get notifPrefInAppLabel => 'الإشعارات داخل التطبيق';

  @override
  String get notifPrefPushLabel => 'الإشعارات الفورية';

  @override
  String get notifScreenTitle => 'الإشعارات';

  @override
  String notifNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جديد',
      many: '$count جديدًا',
      few: '$count جديدة',
      two: '2 جديدان',
      one: '1 جديد',
      zero: 'لا جديد',
    );
    return '$_temp0';
  }

  @override
  String get notifNothingToOpen => 'لا يوجد ما يمكن فتحه لهذا الإشعار';

  @override
  String get notifPrefOtherGroup => 'أخرى';

  @override
  String get nullFieldPlaceholder => '—';

  @override
  String get ocrFailureSnackbar =>
      'تعذر قراءة الإيصال — يرجى ملء الحقول يدوياً.';

  @override
  String get ocrSuccessBannerDismiss => 'إغلاق';

  @override
  String get ocrSuccessBannerText => 'تم مسح الإيصال — تم ملء الحقول تلقائياً.';

  @override
  String get ocrSuccessBannerUndo => 'تراجع';

  @override
  String get onboardingCommonBack => 'السابق';

  @override
  String get onboardingCommonFinish => 'إنهاء';

  @override
  String get onboardingCommonNext => 'التالي';

  @override
  String get onboardingStepCurrencySubtitle => 'تُستخدم للأسعار والتقارير.';

  @override
  String get onboardingStepCurrencyTitle => 'اختر عملتك';

  @override
  String get onboardingStepDashboardBody =>
      'سنختار الأدوات بناءً على ما اخترت.';

  @override
  String get onboardingStepDashboardCta => 'استخدام الافتراضي';

  @override
  String get onboardingStepDashboardSkip => 'تخطّي';

  @override
  String get onboardingStepDashboardTitle => 'لوحتك';

  @override
  String get onboardingStepDashboardWhereToFind =>
      'ستجدها في القائمة أو ضمن المزيد › الوحدات.';

  @override
  String get onboardingStepLanguageSubtitle => 'سنُترجم التطبيق بالكامل.';

  @override
  String get onboardingStepLanguageTitle => 'اختر لغتك';

  @override
  String get onboardingStepModulesClear => 'إلغاء الاختياري';

  @override
  String get onboardingStepModulesCoreLocked => 'مفعّل دائمًا';

  @override
  String onboardingStepModulesCount(int n, int total) {
    return '$n من $total مختار';
  }

  @override
  String get onboardingStepModulesSelectAll => 'اختر الكل (الاختياري)';

  @override
  String get onboardingStepModulesSubtitle =>
      'أطفئ ما لا تحتاجه — يمكنك التغيير لاحقًا.';

  @override
  String get onboardingStepModulesTitle => 'اختر ما ستتابعه';

  @override
  String get onboardingWelcomeBody => 'منزلك، منظَّم بطريقتك.';

  @override
  String get onboardingWelcomeCta => 'ابدأ';

  @override
  String get onboardingWelcomeTitle => 'مرحبًا بك في Hoomi';

  @override
  String get onboardingWelcomeLead =>
      'تابع كل ما في منزلك: أغراضك وطعامك وفواتيرك والمزيد. كل شيء في مكان واحد، ومشترك مع عائلتك.';

  @override
  String get onboardingLangCurrencyTitle => 'اللغة والعملة';

  @override
  String get onboardingLangCurrencySubtitle =>
      'اختر اللغة التي يحدّثك بها Hoomi وطريقة عرض الأسعار.';

  @override
  String get onboardingLanguage => 'اللغة';

  @override
  String get onboardingCurrency => 'العملة';

  @override
  String get onboardingAppsTitle => 'ما الذي تريد متابعته؟';

  @override
  String onboardingAppsSubtitle(String items, String rooms) {
    return 'اختر ما تشاء. $items و$rooms مضمّنة دائمًا.';
  }

  @override
  String get onboardingLookTitle => 'اختر مظهرًا';

  @override
  String get onboardingLookSubtitle =>
      'يمكنك تغيير الألوان والزجاج وحجم النص لاحقًا من «المظهر».';

  @override
  String get onboardingContinue => 'متابعة';

  @override
  String get onboardingContinueToSignIn => 'المتابعة إلى تسجيل الدخول';

  @override
  String get onboardingDone => 'تم';

  @override
  String get onboardingFinishError =>
      'تعذّر إكمال الإعداد. يُرجى المحاولة مرة أخرى.';

  @override
  String get onboardingSkip => 'تخطٍّ';

  @override
  String onboardingStepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get splashWordmark => 'هومي';

  @override
  String get splashTagline => 'منزلك، منظَّم.';

  @override
  String get openModuleDrawer => 'افتح درج الوحدات';

  @override
  String get openSourceLicensesLabel => 'تراخيص المصدر المفتوح';

  @override
  String get orContinueWith => 'أو تابع بـ';

  @override
  String get pantryAddToShoppingListAction => 'إضافة إلى القائمة';

  @override
  String get pantryAddToShoppingListSuccess => 'أُضيف إلى قائمة التسوق';

  @override
  String get pantryAddToShoppingListTitle => 'إضافة إلى قائمة تسوق';

  @override
  String pantryFoodCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صنف طعام في المنزل',
      many: '$count صنف طعام في المنزل',
      few: '$count أصناف طعام في المنزل',
      two: 'صنفا طعام في المنزل',
      one: 'صنف طعام واحد في المنزل',
      zero: 'لا أطعمة في المنزل',
    );
    return '$_temp0';
  }

  @override
  String get pantryUseSoon => 'استخدمها قريبًا';

  @override
  String pantryGoodFor(String duration) {
    return 'صالح لمدة $duration';
  }

  @override
  String get pantryGoodForToday => 'صالح لليوم فقط';

  @override
  String get pantryGoodForTomorrow => 'صالح حتى الغد';

  @override
  String pantryUseOne(String name) {
    return 'استخدام واحد من $name';
  }

  @override
  String pantryAddOne(String name) {
    return 'إضافة واحد من $name';
  }

  @override
  String pantryUsedUp(String name) {
    return 'نفد $name';
  }

  @override
  String pantryRunningLow(String amount) {
    return 'يوشك على النفاد · المتبقي $amount';
  }

  @override
  String pantryAmountLeft(String amount) {
    return 'المتبقي $amount';
  }

  @override
  String get pantryBuy => 'شراء';

  @override
  String get pantryAtAGlance => 'نظرة سريعة';

  @override
  String get pantryStockLevel => 'مستوى المخزون';

  @override
  String get pantryBatchDeleteAction => 'حذف';

  @override
  String get pantryBatchDeleteDescription => 'ستُحذف هذه الدفعة نهائيًا.';

  @override
  String get pantryBatchDeleteSuccess => 'تم حذف الدفعة';

  @override
  String get pantryBatchDeleteTitle => 'حذف الدفعة؟';

  @override
  String get pantryBatchEditAction => 'تعديل';

  @override
  String get pantryBatchesClearFilters => 'مسح عوامل التصفية';

  @override
  String get pantryBatchesEmptyBody => 'أضف دفعة لتتبع المخزون والصلاحية.';

  @override
  String get pantryBatchesEmptyCta => 'إضافة أول دفعة';

  @override
  String get pantryBatchesEmptyTitle => 'لا توجد دفعات بعد';

  @override
  String get pantryBatchesError => 'تعذر تحميل الدفعات.';

  @override
  String get pantryBatchesFilterActive => 'نشطة';

  @override
  String get pantryBatchesFilterAll => 'الكل';

  @override
  String get pantryBatchesFilterConsumed => 'مستهلكة';

  @override
  String get pantryBatchesFilterExpired => 'منتهية';

  @override
  String get pantryBatchesFilterExpiringSoon => 'تنتهي قريبًا';

  @override
  String get pantryBatchesLoading => 'جارٍ تحميل الدفعات...';

  @override
  String get pantryBatchesNoResultsBody =>
      'غيّر البحث أو عوامل التصفية لعرض دفعات أخرى.';

  @override
  String get pantryBatchesNoResultsTitle => 'لا توجد دفعات مطابقة';

  @override
  String pantryBatchesQuantityValue(String quantity) {
    return 'الكمية: $quantity';
  }

  @override
  String get pantryBatchesSearchHint =>
      'ابحث في الدفعات أو التشغيلات أو المصنّعين أو الملاحظات';

  @override
  String pantryBatchesShowingCount(int shown, int total) {
    return 'عرض $shown من $total';
  }

  @override
  String get pantryBatchesSortApply => 'تطبيق الترتيب';

  @override
  String get pantryBatchesSortAscending => 'تصاعدي';

  @override
  String get pantryBatchesSortButton => 'ترتيب';

  @override
  String get pantryBatchesSortBy => 'ترتيب الدفعات حسب';

  @override
  String get pantryBatchesSortDescending => 'تنازلي';

  @override
  String get pantryBatchesSummaryActive => 'الدفعات النشطة';

  @override
  String get pantryBatchesSummaryExpired => 'الدفعات المنتهية';

  @override
  String get pantryBatchesSummaryExpiring => 'تنتهي قريبًا';

  @override
  String get pantryBatchesSummaryTotal => 'إجمالي الدفعات';

  @override
  String get pantryBatchesTitle => 'الدفعات';

  @override
  String get pantryBatchesViewGrid => 'شبكة';

  @override
  String get pantryBatchesViewList => 'قائمة';

  @override
  String get pantryBatchesViewTable => 'جدول';

  @override
  String get pantryBatchExpiryDateLabel => 'تاريخ انتهاء الصلاحية (اختياري)';

  @override
  String get pantryBatchExpiryDateNotSet => 'غير محدد';

  @override
  String get pantryBatchFormAddTitle => 'إضافة مخزون';

  @override
  String get pantryBatchFormEditTitle => 'تعديل الدفعة';

  @override
  String get pantryBatchLotLabel => 'التشغيلة';

  @override
  String get pantryBatchManufacturerLabel => 'المُصنِّع';

  @override
  String get pantryBatchNotesLabel => 'ملاحظات';

  @override
  String get pantryBatchNumberLabel => 'رقم الدفعة';

  @override
  String get pantryBatchPriceInvalid => 'أدخل سعرًا صحيحًا';

  @override
  String get pantryBatchPriceLabel => 'السعر';

  @override
  String get pantryBatchPurchaseDateLabel => 'تاريخ الشراء (اختياري)';

  @override
  String get pantryBatchPurchaseDateNotSet => 'غير محدد';

  @override
  String pantryBatchPurchasedOn(String date) {
    return 'تم الشراء في $date';
  }

  @override
  String get pantryBatchQtyLabel => 'الكمية';

  @override
  String get pantryBatchQtyMustBePositive => 'يجب أن تكون الكمية أكبر من صفر';

  @override
  String get pantryBatchQtyRequired => 'الكمية مطلوبة';

  @override
  String get pantryBatchUpdated => 'تم تحديث الدفعة';

  @override
  String get pantryCategoriesClearSearch => 'مسح البحث';

  @override
  String get pantryCategoriesEmpty => 'لا توجد فئات بعد';

  @override
  String get pantryCategoriesEmptyBody => 'أنشئ فئة لتنظيم مستلزماتك.';

  @override
  String get pantryCategoriesError => 'تعذر تحميل الفئات. حاول مرة أخرى.';

  @override
  String get pantryCategoriesLoading => 'جارٍ تحميل الفئات…';

  @override
  String pantryCategoriesNoResults(String query) {
    return 'لا توجد فئات تطابق «$query»';
  }

  @override
  String get pantryCategoriesSearchHint => 'البحث في الفئات';

  @override
  String get pantryCategoriesSortByName => 'الترتيب حسب الاسم';

  @override
  String get pantryCategoriesTitle => 'فئات المستلزمات';

  @override
  String pantryCategoryDeleteDescription(String name) {
    return 'ستتم إزالة «$name». وستصبح العناصر في هذه الفئة بلا فئة.';
  }

  @override
  String get pantryCategoryDeleteSuccess => 'تم حذف الفئة';

  @override
  String get pantryCategoryDeleteTitle => 'حذف الفئة؟';

  @override
  String get pantryCategoryEdit => 'تعديل الفئة';

  @override
  String get pantryExpiryEmpty => 'لا توجد عناصر تنتهي قريبًا';

  @override
  String get pantryExpiryWidgetTitle => 'تنتهي قريبًا';

  @override
  String get pantryModule => 'المؤن';

  @override
  String get pantrySnapshotTitle => 'لقطة المؤن';

  @override
  String pantrySuppliesActiveFilters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عامل تصفية نشط',
      many: '$count عامل تصفية نشط',
      few: '$count عوامل تصفية نشطة',
      two: 'عاملا تصفية نشطان',
      one: 'عامل تصفية نشط واحد',
      zero: 'لا توجد عوامل تصفية نشطة',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesBatchesEmptyBody =>
      'أضف دفعة لتتبع الكميات والأسعار وأرقام التشغيلات والمصنّعين.';

  @override
  String get pantrySuppliesBatchesEmptyTitle => 'لا توجد دفعات مستلزمات بعد';

  @override
  String get pantrySuppliesBatchesFilterAll => 'الكل';

  @override
  String get pantrySuppliesBatchesFilterPriced => 'بسعر';

  @override
  String get pantrySuppliesBatchesFilterUnpriced => 'بدون سعر';

  @override
  String get pantrySuppliesBatchesFilterWithLot => 'مع رقم تشغيلة';

  @override
  String get pantrySuppliesBatchesFilterWithManufacturer => 'مع مصنّع';

  @override
  String get pantrySuppliesBatchesSummaryPriced => 'دفعات مسعّرة';

  @override
  String get pantrySuppliesBatchesSummaryTotal => 'إجمالي الدفعات';

  @override
  String get pantrySuppliesBatchesSummaryWithLot => 'مع رقم تشغيلة';

  @override
  String get pantrySuppliesBatchesSummaryWithManufacturer => 'مع مصنّع';

  @override
  String pantrySuppliesBatchSemantics(String name, String quantity) {
    return '$name، الكمية $quantity';
  }

  @override
  String get pantrySuppliesBatchUnnamed => 'دفعة بلا اسم';

  @override
  String get pantrySuppliesCategoriesAction => 'الفئات';

  @override
  String pantrySuppliesCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة',
      many: '$count فئة',
      few: '$count فئات',
      two: 'فئتان',
      one: 'فئة واحدة',
      zero: 'لا توجد فئات',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesCategoriesFilterAll => 'الكل';

  @override
  String get pantrySuppliesCategoriesFilteredEmpty =>
      'لا توجد فئات تطابق عوامل التصفية';

  @override
  String get pantrySuppliesCategoriesFilteredEmptyBody =>
      'جرّب بحثًا آخر أو غيّر عامل تصفية الوصف.';

  @override
  String get pantrySuppliesCategoriesFiltersTooltip => 'تصفية الفئات';

  @override
  String get pantrySuppliesCategoriesFilterWithDescription => 'مع وصف';

  @override
  String get pantrySuppliesCategoriesFilterWithoutDescription => 'بدون وصف';

  @override
  String get pantrySuppliesCategoriesRefresh => 'تحديث الفئات';

  @override
  String get pantrySuppliesCategoriesSortAscending => 'الترتيب من أ إلى ي';

  @override
  String get pantrySuppliesCategoriesSortDescending => 'الترتيب من ي إلى أ';

  @override
  String get pantrySuppliesCategoriesViewTooltip => 'تغيير عرض الفئات';

  @override
  String get pantrySuppliesCategoryCreateSuccess => 'تمت إضافة الفئة';

  @override
  String get pantrySuppliesCategoryDeleteError =>
      'تعذر حذف الفئة. حاول مرة أخرى.';

  @override
  String get pantrySuppliesCategoryLabel => 'الفئة';

  @override
  String get pantrySuppliesCategoryNameRequired => 'أدخل اسم الفئة.';

  @override
  String get pantrySuppliesCategoryNoDescription => 'لا يوجد وصف';

  @override
  String get pantrySuppliesCategorySaveError =>
      'تعذر حفظ الفئة. حاول مرة أخرى.';

  @override
  String get pantrySuppliesCategoryUpdateSuccess => 'تم تحديث الفئة';

  @override
  String get pantrySuppliesClearFilters => 'مسح البحث وعوامل التصفية';

  @override
  String get pantrySuppliesClearSearch => 'مسح بحث المستلزمات';

  @override
  String get pantrySuppliesConsumeCta => 'استهلاك';

  @override
  String get pantrySuppliesConsumeError => 'تعذر استهلاك المخزون';

  @override
  String get pantrySuppliesConsumeQtyLabel => 'الكمية';

  @override
  String get pantrySuppliesConsumeQtyRequired => 'أدخل كمية صحيحة';

  @override
  String get pantrySuppliesConsumeQtyTooLarge => 'الكمية تتجاوز المخزون المتاح';

  @override
  String get pantrySuppliesConsumeSuccess => 'تم استهلاك المخزون';

  @override
  String get pantrySuppliesCreateBatchSection =>
      'إضافة المخزون الأولي (اختياري)';

  @override
  String get pantrySuppliesCreateCta => 'إضافة مستلزم';

  @override
  String get pantrySuppliesCreateError =>
      'تعذر حفظ عنصر المستلزمات. حاول مرة أخرى.';

  @override
  String get pantrySuppliesCreateItemSectionBody =>
      'سمِّ العنصر وأضف التفاصيل التي تساعد على التعرف عليه.';

  @override
  String get pantrySuppliesCreateItemSectionTitle => 'تفاصيل المستلزم';

  @override
  String get pantrySuppliesCreateNotesSectionBody =>
      'أضف تفاصيل الشراء أو الاستخدام أو التخزين الخاصة بالمنزل.';

  @override
  String get pantrySuppliesCreateNotesSectionTitle => 'ملاحظات';

  @override
  String get pantrySuppliesCreateStockHint =>
      'تُضاف الكميات من شاشة تفاصيل العنصر بعد إنشائه.';

  @override
  String get pantrySuppliesCreateStockSectionTitle => 'المخزون الابتدائي';

  @override
  String get pantrySuppliesCreateStorageSectionBody =>
      'اختر مكان العنصر وحدد متى يظهر تنبيه انخفاض المخزون.';

  @override
  String get pantrySuppliesCreateStorageSectionTitle => 'التخزين والتتبع';

  @override
  String get pantrySuppliesCreateSuccess => 'تمت إضافة عنصر المستلزمات';

  @override
  String get pantrySuppliesCreateTitle => 'مستلزم جديد';

  @override
  String get pantrySuppliesDeleteError =>
      'تعذر حذف عنصر المستلزمات. حاول مرة أخرى.';

  @override
  String get pantrySuppliesDeleteItemDescription =>
      'سيؤدي هذا إلى حذف العنصر وسجل مخزونه بالكامل. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get pantrySuppliesDeleteItemMenu => 'حذف العنصر';

  @override
  String get pantrySuppliesDeleteItemTitle => 'حذف عنصر المستلزمات؟';

  @override
  String get pantrySuppliesDeleteSuccess => 'تم حذف عنصر المستلزمات';

  @override
  String get pantrySuppliesDescriptionLabel => 'الوصف';

  @override
  String get pantrySuppliesDetailAddBatch => 'إضافة دفعة';

  @override
  String get pantrySuppliesDetailBatchesSection => 'دفعات المخزون';

  @override
  String get pantrySuppliesDetailError =>
      'تعذر تحميل هذا العنصر. حاول مرة أخرى.';

  @override
  String get pantrySuppliesDetailGoBack => 'رجوع';

  @override
  String get pantrySuppliesDetailLastConsumed => 'آخر استهلاك';

  @override
  String get pantrySuppliesDetailLastRestocked => 'آخر إعادة تخزين';

  @override
  String get pantrySuppliesDetailLoading => 'جارٍ تحميل تفاصيل العنصر…';

  @override
  String get pantrySuppliesDetailNever => 'أبدًا';

  @override
  String get pantrySuppliesDetailNoBatches => 'لم تُسجّل دفعات مخزون.';

  @override
  String get pantrySuppliesDetailNoLocation => 'بدون موقع';

  @override
  String get supplyDetailHowMuchLeft => 'الكمية المتبقية';

  @override
  String get supplyDetailDetails => 'التفاصيل';

  @override
  String get supplyDetailKeptIn => 'مكان الحفظ';

  @override
  String get supplyDetailRunningLowAt => 'ينفد عند';

  @override
  String get supplyDetailNextExpiry => 'أقرب انتهاء صلاحية';

  @override
  String get supplyDetailStockLevel => 'مستوى المخزون';

  @override
  String supplyDetailUsedUp(String name) {
    return 'نفد $name';
  }

  @override
  String get pantrySuppliesDetailNoNotes => 'بدون ملاحظات';

  @override
  String get pantrySuppliesDetailNotFound => 'العنصر غير موجود';

  @override
  String get pantrySuppliesDetailNotFoundBody => 'ربما تم حذف هذا العنصر.';

  @override
  String get pantrySuppliesDetailRefresh => 'تحديث تفاصيل العنصر';

  @override
  String get pantrySuppliesDetailStockActionsSection => 'إجراءات المخزون';

  @override
  String pantrySuppliesDetailStockThreshold(int threshold, String unit) {
    return 'تنبيه عند انخفاض المخزون عن $threshold $unit';
  }

  @override
  String pantrySuppliesDetailTotalBatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعات',
      one: 'دفعة واحدة',
      zero: 'لا توجد دفعات',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesEditItemMenu => 'تعديل العنصر';

  @override
  String get pantrySuppliesEditItemTitle => 'تعديل المستلزم';

  @override
  String get pantrySuppliesEditSuccess => 'تم تحديث العنصر';

  @override
  String get pantrySuppliesEmpty => 'لا توجد مستلزمات بعد';

  @override
  String get pantrySuppliesEmptyBody =>
      'أضف أول عنصر مستلزمات لبدء تتبع المخزون.';

  @override
  String get pantrySuppliesError => 'تعذر تحميل المستلزمات. حاول مرة أخرى.';

  @override
  String get pantrySuppliesExpiryLabel => 'تاريخ الانتهاء';

  @override
  String get pantrySuppliesFilterApply => 'تطبيق عوامل التصفية';

  @override
  String get pantrySuppliesFilterApplyError =>
      'تعذر تطبيق عوامل التصفية. حاول مرة أخرى.';

  @override
  String get pantrySuppliesFilterCategory => 'الفئة';

  @override
  String get pantrySuppliesFilterClearError =>
      'تم مسح البحث، لكن تعذر إعادة ضبط عوامل التصفية.';

  @override
  String get pantrySuppliesFilteredEmpty => 'لا توجد عناصر تطابق عوامل التصفية';

  @override
  String get pantrySuppliesFilteredEmptyBody =>
      'امسح بعض عوامل التصفية أو عدّل البحث.';

  @override
  String get pantrySuppliesFilterLocation => 'الموقع';

  @override
  String get pantrySuppliesFilterLowStockOnly => 'المخزون المنخفض فقط';

  @override
  String get pantrySuppliesFilterReset => 'إعادة ضبط عوامل التصفية';

  @override
  String get pantrySuppliesFilterSortBy => 'الترتيب حسب';

  @override
  String get pantrySuppliesFilterSortCategory => 'الفئة';

  @override
  String get pantrySuppliesFilterSortExpiry => 'تاريخ الانتهاء';

  @override
  String get pantrySuppliesFilterSortLastRestocked => 'آخر إعادة تخزين';

  @override
  String get pantrySuppliesFilterSortName => 'الاسم';

  @override
  String get pantrySuppliesFilterSortPrice => 'السعر';

  @override
  String get pantrySuppliesFilterSortQuantity => 'الكمية';

  @override
  String get pantrySuppliesFilterTitle => 'عوامل التصفية';

  @override
  String get pantrySuppliesFilterTooltip => 'تصفية المستلزمات';

  @override
  String pantrySuppliesIconOption(int index) {
    return 'خيار الأيقونة $index';
  }

  @override
  String get pantrySuppliesLoading => 'جارٍ تحميل المستلزمات…';

  @override
  String get pantrySuppliesLocationLabel => 'الموقع';

  @override
  String get pantrySuppliesLocationsError =>
      'تعذر تحميل المواقع. حاول مرة أخرى.';

  @override
  String get pantrySuppliesLocationsLoading => 'جارٍ تحميل المواقع…';

  @override
  String get pantrySuppliesLowStockChip => 'مخزون منخفض';

  @override
  String get pantrySuppliesLowStockThresholdInvalid =>
      'يجب أن تكون العتبة صفرًا أو أكبر';

  @override
  String get pantrySuppliesLowStockThresholdLabel => 'حد انخفاض المخزون';

  @override
  String get pantrySuppliesNameLabel => 'الاسم';

  @override
  String get pantrySuppliesNameRequired => 'الاسم مطلوب';

  @override
  String get pantrySuppliesNoIcon => 'لم تُحدد أيقونة';

  @override
  String get pantrySuppliesNoLocations => 'لا توجد مواقع متاحة';

  @override
  String get pantrySuppliesNoStockToConsume => 'لا يوجد مخزون متاح للاستهلاك.';

  @override
  String get pantrySuppliesNotesLabel => 'ملاحظات';

  @override
  String get pantrySuppliesPriceLabel => 'السعر';

  @override
  String get pantrySuppliesQuantityLabel => 'الكمية';

  @override
  String pantrySuppliesQuantityWithUnit(String quantity, String unit) {
    return '$quantity $unit';
  }

  @override
  String get pantrySuppliesQuickFilterAll => 'الكل';

  @override
  String get pantrySuppliesRefreshError =>
      'تعذر تحديث المستلزمات. حاول مرة أخرى.';

  @override
  String get pantrySuppliesRestockDialogTitle => 'إضافة مخزون';

  @override
  String get pantrySuppliesRestockError =>
      'تعذرت إضافة المخزون. حاول مرة أخرى.';

  @override
  String get pantrySuppliesRestockSuccess => 'تمت إضافة المخزون';

  @override
  String get pantrySuppliesSaveChanges => 'حفظ التغييرات';

  @override
  String get pantrySuppliesSearchHint => 'البحث في المستلزمات…';

  @override
  String get pantrySuppliesSearchLabel => 'البحث في المستلزمات';

  @override
  String get pantrySuppliesSelectIcon => 'اختيار أيقونة للمستلزم';

  @override
  String pantrySuppliesStatsLowStockLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر منخفض المخزون',
      many: '$count عنصرًا منخفض المخزون',
      few: '$count عناصر منخفضة المخزون',
      two: 'عنصران منخفضا المخزون',
      one: 'عنصر واحد منخفض المخزون',
      zero: 'لا عناصر منخفضة المخزون',
    );
    return '$_temp0';
  }

  @override
  String pantrySuppliesStatsTotalLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا عناصر',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesSubtitle =>
      'ابحث عن المستلزمات المنزلية وقم بتصفيتها وإدارتها.';

  @override
  String get pantrySuppliesTitle => 'المستلزمات';

  @override
  String get pantrySuppliesBatchAdded => 'تمت إضافة الدفعة';

  @override
  String get pantrySuppliesBatchDeleteError =>
      'تعذّر حذف الدفعة. حاول مرة أخرى.';

  @override
  String get pantrySuppliesNameTaken => 'يوجد مستلزم بهذا الاسم بالفعل.';

  @override
  String get pantrySuppliesCategoryNameTaken => 'توجد فئة بهذا الاسم بالفعل.';

  @override
  String get pantrySuppliesInitialQuantityLabel =>
      'الكمية الابتدائية (اختياري)';

  @override
  String get pantrySuppliesInitialQuantityHelper =>
      'تُنشئ دفعة أولى. أضف الأسعار وتواريخ الانتهاء ودفعات أخرى من صفحة العنصر.';

  @override
  String get pantrySuppliesEditStockHint =>
      'يتغيّر المخزون من صفحة العنصر: إعادة التخزين أو الاستهلاك أو تعديل دفعة.';

  @override
  String get pantrySuppliesTotalCategoryNone => 'بلا فئة';

  @override
  String get pantrySuppliesTotalStock => 'إجمالي المخزون';

  @override
  String get pantrySuppliesUnitLabel => 'الوحدة';

  @override
  String get pantrySuppliesViewGrid => 'عرض شبكي';

  @override
  String get pantrySuppliesViewList => 'عرض قائمة';

  @override
  String get pantrySuppliesViewTable => 'عرض جدول';

  @override
  String pantrySuppliesVisibleCount(int count) {
    return '$count ظاهرة';
  }

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordMismatchError =>
      'كلمة المرور الجديدة وتأكيدها غير متطابقتين.';

  @override
  String get passwordTooShort => 'يجب أن تكون كلمة المرور 8 أحرف على الأقل';

  @override
  String get passwordUpdatedNote => 'تم تغيير كلمة المرور بنجاح.';

  @override
  String get payActivating => 'جارٍ تفعيل اشتراكك…';

  @override
  String get payChoosePlan => 'اختر خطتك';

  @override
  String payDeepLinkSuccessToast(String tier) {
    return 'تم الشراء بنجاح. مرحباً بك في $tier!';
  }

  @override
  String get payFeatureCustomServer => 'اتصال بخادم مخصص';

  @override
  String get payFeatureDashboard => 'رؤى لوحة التحكم';

  @override
  String get payFeatureIncludedSemantic => 'ميزة متاحة';

  @override
  String get payFeatureInventory => 'إدارة المخزون';

  @override
  String get payFeatureModules => 'الوحدات';

  @override
  String get payFeatureNotIncludedSemantic => 'ميزة غير متاحة';

  @override
  String get payFeaturePremiumModules => 'الوحدات المميزة';

  @override
  String get payFeatureRestorePurchases => 'استعادة المشتريات';

  @override
  String get payFeatureServerUrl => 'خادم مخصص';

  @override
  String get payGuardLockIconSemantic => 'الميزة مقفلة';

  @override
  String get payGuardUpgrade => 'ترقية';

  @override
  String payGuardUpgradeSemantics(String tier, String featureName) {
    return 'ترقِّ إلى $tier للوصول إلى $featureName';
  }

  @override
  String get payPaywallError => 'تعذر على هومي تحميل خطط الاشتراك.';

  @override
  String get payPaywallLoading => 'جارٍ تحميل الخطط...';

  @override
  String get payPaywallRetry => 'إعادة المحاولة';

  @override
  String get payPaywallSubheading =>
      'اختر الاشتراك الذي يناسب طريقة إدارتك لمخزون المنزل.';

  @override
  String get payPurchaseError =>
      'تعذر بدء عملية الشراء. حاول مرة أخرى بعد قليل.';

  @override
  String get payRestoreAction => 'استعادة المشتريات';

  @override
  String get payRestoreError => 'تعذر على هومي استعادة المشتريات الآن.';

  @override
  String get payRestoreLoading => 'جارٍ الاستعادة...';

  @override
  String get payRestoreSuccess => 'تمت استعادة المشتريات.';

  @override
  String get payTierCtaCurrentPlan => 'الخطة الحالية';

  @override
  String get payTierCtaFreeGetStarted => 'ابدأ الآن';

  @override
  String get payTierCtaPremiumGet => 'احصل على بريميوم';

  @override
  String get payTierCtaSelfHostGet => 'احصل على الاستضافة الذاتية';

  @override
  String get payTierFree => 'مجاني';

  @override
  String get payTierPremium => 'بريميوم';

  @override
  String get payTierPriceFree => 'مجاني دائماً';

  @override
  String get payTierPricePremium => '4.99\$ / شهرياً';

  @override
  String get payTierPriceSelfHostOnetime => '149\$ دفعة واحدة';

  @override
  String get payTierRecommended => 'موصى به';

  @override
  String get payTierSelfHost => 'استضافة ذاتية';

  @override
  String get payWizardFinishSuccessNote =>
      'تم حفظ خادم الاستضافة الذاتية بنجاح.';

  @override
  String get payWizardStep1CtaDesktop => 'افتح صفحة الدفع';

  @override
  String get payWizardStep1CtaMobile => 'شراء ترخيص الاستضافة الذاتية';

  @override
  String get payWizardStep1Error => 'تعذر بدء شراء الاستضافة الذاتية.';

  @override
  String get payWizardStep1Label => 'اشترِ ترخيص الاستضافة الذاتية';

  @override
  String get payWizardStep2Cta => 'متابعة';

  @override
  String get payWizardStep2ErrorEmpty => 'أدخل رابط الخادم قبل المتابعة.';

  @override
  String get payWizardStep2ErrorFormat =>
      'أدخل عنواناً كاملاً، مثل https://hoomi.example.com';

  @override
  String get payWizardStep2FieldHelper =>
      'استخدم العنوان الكامل متضمناً http:// أو https://';

  @override
  String get payWizardStep2FieldLabel => 'رابط الخادم';

  @override
  String get payWizardStep2Label => 'أدخل رابط الخادم';

  @override
  String get payWizardStep3Back => 'رجوع';

  @override
  String get payWizardStep3Checking => 'جارٍ التحقق من الخادم...';

  @override
  String get payWizardStep3FailureMsg => 'تعذر على هومي الوصول إلى هذا الخادم.';

  @override
  String get payWizardStep3Finish => 'إنهاء';

  @override
  String get payWizardStep3Label => 'تحقق من الخادم';

  @override
  String get payWizardStep3Retry => 'إعادة المحاولة';

  @override
  String get payWizardStep3SuccessMsg =>
      'الخادم متاح الآن. يمكنك إكمال الإعداد.';

  @override
  String get payWizardTitle => 'إعداد الاستضافة الذاتية';

  @override
  String get peopleAndRoles => 'الأشخاص والأدوار';

  @override
  String get pinnedModules => 'الوحدات المثبتة';

  @override
  String get previewAttachment => 'معاينة المرفق';

  @override
  String get price => 'السعر';

  @override
  String get primaryPhoto => 'الصورة الأساسية';

  @override
  String get primaryPhotoAlreadySet => 'هي الصورة الأساسية بالفعل';

  @override
  String get primaryPhotoTooltip => 'الصورة الأساسية';

  @override
  String get printingActiveSpoolsSection => 'البكرات النشطة';

  @override
  String get printingAddJob => 'إضافة مهمة طباعة';

  @override
  String get printingAddJobTooltip => 'إضافة مهمة';

  @override
  String get printingAddMaterialFabTooltip => 'إضافة مادة';

  @override
  String get printingAddMaterialTooltip => 'إضافة مادة';

  @override
  String get printingAddSpoolTooltip => 'إضافة بكرة';

  @override
  String get printingAdjustWeight => 'تعديل الوزن';

  @override
  String get printingAdjustWeightTooltip => 'ضبط الوزن';

  @override
  String get printingAnalytics => 'التحليلات';

  @override
  String get printingAnalyticsMaterialsLabel => 'مواد';

  @override
  String get printingAutoArchiveEmpty => 'أرشفة الملفات الفارغة تلقائياً';

  @override
  String get printingAutoArchiveExplanation =>
      'عند نفاد الملف، يتم أرشفته تلقائياً. يمكنك إلغاء الأرشفة يدوياً.';

  @override
  String get printingBackupExportButton => 'تصدير النسخة الاحتياطية';

  @override
  String get printingBackupExportFailed =>
      'فشل تصدير النسخة الاحتياطية. حاول مجدداً.';

  @override
  String get printingBackupExporting => 'جارٍ تصدير النسخة الاحتياطية…';

  @override
  String get printingBackupExportSection => 'تصدير';

  @override
  String get printingBackupExportSuccess => 'تم تصدير النسخة الاحتياطية';

  @override
  String get printingBackupFileTooLarge =>
      'الملف كبير جداً (الحد الأقصى 25 ميغابايت)';

  @override
  String get printingBackupImportButton => 'استيراد النسخة الاحتياطية';

  @override
  String printingBackupImportConfirmBody(int count) {
    return 'سيتم تجاهل العناصر المكررة (نفس المعرّف) بصمت. سيتم دمج $count عنصراً.';
  }

  @override
  String get printingBackupImportConfirmTitle =>
      'استيراد هذه النسخة الاحتياطية؟';

  @override
  String get printingBackupImportCta => 'استيراد';

  @override
  String printingBackupImportErrors(int count) {
    return '$count أخطاء';
  }

  @override
  String get printingBackupImportFailed =>
      'فشل استيراد النسخة الاحتياطية. حاول مجدداً.';

  @override
  String get printingBackupImporting => 'جارٍ استيراد النسخة الاحتياطية…';

  @override
  String get printingBackupImportSection => 'استيراد';

  @override
  String printingBackupImportSkipped(int skipped) {
    return '$skipped تم تجاهلها';
  }

  @override
  String printingBackupImportSuccess(int imported) {
    return 'تم دمج ما يقارب $imported عنصراً';
  }

  @override
  String printingBackupPreviewExtraFieldDefs(int count) {
    return 'حقول إضافية: $count';
  }

  @override
  String printingBackupPreviewFilaments(int count) {
    return 'الخيوط: $count';
  }

  @override
  String printingBackupPreviewManufacturers(int count) {
    return 'المصنّعون: $count';
  }

  @override
  String printingBackupPreviewPrintJobs(int count) {
    return 'مهام الطباعة: $count';
  }

  @override
  String get printingBackupPreviewSettings => 'الإعدادات مضمّنة';

  @override
  String printingBackupPreviewSpools(int count) {
    return 'البكرات: $count';
  }

  @override
  String get printingBackupSettingsSheetEntry => 'النسخ الاحتياطي والاستعادة';

  @override
  String get printingBackupTitle => 'النسخ الاحتياطي';

  @override
  String get printingBatchCreateAddRow => 'إضافة صف';

  @override
  String get printingBatchCreateCapReached =>
      'تم بلوغ الحد الأقصى وهو 50 صفًا.';

  @override
  String get printingBatchCreateError => 'تعذّر إنشاء البكرات. حاول مرة أخرى.';

  @override
  String get printingBatchCreateRemoveRow => 'إزالة الصف';

  @override
  String printingBatchCreateSubmitCta(int count) {
    return 'إنشاء $count بكرة';
  }

  @override
  String printingBatchCreateSuccess(int count) {
    return 'تم إنشاء $count بكرة';
  }

  @override
  String get printingBatchCreateTitle => 'إنشاء بكرات دفعةً واحدة';

  @override
  String get printingBatchCreateTooltip => 'إنشاء دفعة';

  @override
  String get printingBatchSpoolFilamentRequired => 'اختر فتيلاً';

  @override
  String get printingBatchSpoolWeightRequired => 'أدخل الوزن الابتدائي';

  @override
  String get printingBedTempMax => 'أقصى حرارة السرير (°م)';

  @override
  String get printingBedTempMin => 'أدنى حرارة السرير (°م)';

  @override
  String get printingBottomExposureTime => 'تعريض القاعدة (ث)';

  @override
  String get printingBulkActionArchive => 'أرشفة';

  @override
  String get printingBulkActionDelete => 'حذف';

  @override
  String get printingBulkActionPastArchive => 'أرشفة';

  @override
  String get printingBulkActionPastDelete => 'حذف';

  @override
  String get printingBulkActionPastUnarchive => 'إلغاء أرشفة';

  @override
  String printingBulkActionResult(String action, int affected, int total) {
    return 'تم $action $affected من $total.';
  }

  @override
  String printingBulkActionResultAll(String action, int affected) {
    return 'تم $action $affected بكرة/بكرات.';
  }

  @override
  String printingBulkActionsCount(int count) {
    return 'إجراءات ($count)';
  }

  @override
  String get printingBulkActionUnarchive => 'إلغاء الأرشفة';

  @override
  String printingBulkDeleteAction(int count) {
    return 'حذف ($count)';
  }

  @override
  String get printingBulkDeleteCancel => 'إلغاء';

  @override
  String printingBulkDeleteConfirm(int count) {
    return 'حذف $count بكرة؟ لا يمكن التراجع.';
  }

  @override
  String printingBulkDeleteDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'هل تريد حذف هذه البكرات البالغ عددها $count نهائياً؟ لا يمكن التراجع عن هذا الإجراء.',
      one: 'هل تريد حذف هذه البكرة نهائياً؟ لا يمكن التراجع عن هذا الإجراء.',
    );
    return '$_temp0';
  }

  @override
  String printingBulkDeleteSnackbarAll(int count) {
    return 'تمت إزالة $count بكرة';
  }

  @override
  String printingBulkDeleteSnackbarPartial(int affected, int total) {
    return 'تمت إزالة $affected من $total';
  }

  @override
  String get printingByMaterialSection => 'حسب المادة';

  @override
  String get printingCatalogBrowseSemantic => 'تصفّح الكتالوج';

  @override
  String get printingCatalogBulkImport => 'استيراد المحدد';

  @override
  String printingCatalogBulkImportFailed(String error) {
    return 'فشل الاستيراد الجماعي: $error';
  }

  @override
  String get printingCatalogBulkResultClose => 'تم';

  @override
  String get printingCatalogBulkResultErrors => 'أخطاء';

  @override
  String get printingCatalogBulkResultImported => 'تم الاستيراد';

  @override
  String get printingCatalogBulkResults => 'نتائج الاستيراد الجماعي';

  @override
  String get printingCatalogBulkResultSkipped => 'تم التجاوز';

  @override
  String printingCatalogBulkResultTruncate(Object count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get printingCatalogClearSelection => 'مسح التحديد';

  @override
  String get printingCatalogColumns => 'الأعمدة';

  @override
  String get printingCatalogDiameterAny => 'أي قطر';

  @override
  String get printingCatalogDisabledBody =>
      'تصفّح SpoolmanDB واستورد المرشحين بعد تفعيل هذا من إعدادات الطباعة.';

  @override
  String get printingCatalogDisabledEnable => 'افتح إعدادات الطباعة';

  @override
  String get printingCatalogDisabledTitle => 'كتالوج خارجي معطل';

  @override
  String printingCatalogEmptyFilterBody(String q) {
    return 'لم يُرجع البحث عن $q أي نتائج في الكتالوج.';
  }

  @override
  String get printingCatalogEmptyFilterTitle => 'لا توجد نتائج';

  @override
  String get printingCatalogEmptyInitialBody =>
      'الكتالوج الخارجي المخزّن مؤقتاً فارغ. اسحب للتحديث ثم أعد المحاولة.';

  @override
  String get printingCatalogEmptyInitialTitle =>
      'لا توجد عناصر في الكتالوج بعد';

  @override
  String get printingCatalogError =>
      'تعذّر تحميل الكتالوج. اسحب للتحديث أو أعد المحاولة.';

  @override
  String get printingCatalogFilterApply => 'تطبيق الفلاتر';

  @override
  String get printingCatalogFilterClear => 'مسح الفلاتر';

  @override
  String get printingCatalogFilterDiameter => 'القطر (مم)';

  @override
  String get printingCatalogFilterManufacturer => 'الشركة المصنعة';

  @override
  String get printingCatalogFilterMaterial => 'المادة';

  @override
  String get printingCatalogFilterTitle => 'فلترة الكتالوج';

  @override
  String get printingCatalogJsonPreview => 'استيراد رابط JSON';

  @override
  String get printingCatalogJsonPreviewBack => 'العودة إلى الكتالوج الرسمي';

  @override
  String get printingCatalogJsonPreviewInvalidUrl =>
      'أدخل رابط HTTPS (بدون بيانات اعتماد وبدون مضيفي شبكات خاصة).';

  @override
  String printingCatalogJsonPreviewLoadFailed(Object message) {
    return 'فشل المعاينة: $message';
  }

  @override
  String get printingCatalogJsonPreviewSource => 'معاينة';

  @override
  String get printingCatalogJsonPreviewSubmit => 'معاينة المرشحين';

  @override
  String get printingCatalogJsonPreviewTitle => 'استيراد رابط JSON';

  @override
  String get printingCatalogJsonPreviewUrlLabel => 'رابط JSON عام';

  @override
  String get printingCatalogLoading => 'جارٍ تحميل الكتالوج…';

  @override
  String get printingCatalogNoFilters => 'لا توجد فلاتر مفعّلة';

  @override
  String get printingCatalogOptInBody =>
      'هذا يزامن ذاكرة SpoolmanDB لهذه المجموعة. التصفح والاستيراد من الكتالوج العام يحتاجان اتصالاً بالشبكة.';

  @override
  String get printingCatalogOptInCancel => 'إلغاء';

  @override
  String get printingCatalogOptInEnable => 'تفعيل ومزامنة';

  @override
  String printingCatalogOptInSyncFailed(Object message) {
    return 'فشل المزامنة: $message. الإعداد مفعّل — أعد المحاولة لاحقاً.';
  }

  @override
  String get printingCatalogOptInTitle => 'تفعيل الكتالوج الخارجي؟';

  @override
  String printingCatalogPageIndicator(int page, int totalPages) {
    return 'الصفحة $page من $totalPages';
  }

  @override
  String get printingCatalogPaginationNext => 'الصفحة التالية';

  @override
  String get printingCatalogPaginationPrev => 'الصفحة السابقة';

  @override
  String get printingCatalogRefreshSemantic => 'تحديث الكتالوج';

  @override
  String get printingCatalogSearchClear => 'مسح البحث';

  @override
  String get printingCatalogSearchHint => 'ابحث عن فتائل أو مواد';

  @override
  String get printingCatalogSelectAll => 'تحديد كل الظاهر';

  @override
  String printingCatalogSelectedCount(Object count) {
    return 'المحدد: $count';
  }

  @override
  String get printingCatalogTitle => 'الكتالوج الخارجي';

  @override
  String get printingCatalogViewGrid => 'عرض شبكي';

  @override
  String get printingCatalogViewList => 'عرض قائمة';

  @override
  String get printingCatalogViewTable => 'عرض جدول';

  @override
  String get printingCompletedJobs => 'مكتملة';

  @override
  String get printingConsumption => 'الاستهلاك';

  @override
  String get printingConsumptionChartSemantics =>
      'مخطط شريطي للاستهلاك الشهري للفتيل';

  @override
  String get printingConsumptionChartTitle => 'الاستهلاك الشهري (غ)';

  @override
  String get printingConsumptionFirstUsed => 'أول استخدام';

  @override
  String get printingConsumptionLastUsed => 'آخر استخدام';

  @override
  String get printingConsumptionNotYetUsed => 'لم يُستخدم بعد';

  @override
  String get printingConsumptionSection => 'الاستهلاك';

  @override
  String get printingCreateSpool => 'إضافة بكرة';

  @override
  String get printingDashboard => 'لوحة الطباعة';

  @override
  String get printingDashboardConfigError =>
      'تعذّر تحميل التخطيط. حاول مجدداً.';

  @override
  String get printingDashboardConfigLoading => 'جارٍ تحميل التخطيط…';

  @override
  String get printingDashboardConfigSaveError =>
      'تعذّر حفظ التخطيط. حاول مجدداً.';

  @override
  String get printingDashboardConfigTitle => 'عناصر لوحة المعلومات';

  @override
  String get printingDashboardOverviewDescription =>
      'أدر مخزون البكرات، وراقب استهلاك المواد، وصل إلى أدوات الطباعة من مكان واحد.';

  @override
  String get printingDashboardTitle => 'طباعة ثلاثية الأبعاد';

  @override
  String printingDeleteFilamentConfirm(String name) {
    return 'حذف \"$name\"؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get printingDeleteSpoolConfirm =>
      'حذف هذه البكرة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get printingDeleteSpoolMenu => 'حذف البكرة';

  @override
  String get printingDetailInitial => 'الأولي';

  @override
  String get printingDetailLocation => 'الموقع';

  @override
  String get printingDetailOpened => 'تاريخ الفتح';

  @override
  String get printingDetailPrice => 'السعر';

  @override
  String get printingDetailPurchased => 'تاريخ الشراء';

  @override
  String get printingDetailRemaining => 'المتبقي';

  @override
  String get printingEditLocation => 'تعديل الموقع';

  @override
  String get printingEditSpoolTitle => 'تعديل البكرة';

  @override
  String get printingEditSpoolTooltip => 'تعديل البكرة';

  @override
  String get printingEmptyBody => 'أضف أول بكرة لبدء تتبع استخدام الفتيل.';

  @override
  String get printingEmptyCta => 'إضافة بكرة';

  @override
  String get printingEmptyHeading => 'لا توجد بكرات بعد';

  @override
  String get printingEmptyJobs => 'لا توجد مهام بعد. اضغط + للإضافة.';

  @override
  String get printingErrorState =>
      'تعذّر تحميل بيانات الطباعة. اسحب لإعادة المحاولة.';

  @override
  String printingEventSpoolEmptyBody(String name) {
    return '$name فارغة';
  }

  @override
  String get printingEventSpoolEmptyTitle => 'البكرة فارغة';

  @override
  String printingEventSpoolLowBody(String name, String percent) {
    return '$name: $percent٪ متبقي';
  }

  @override
  String get printingEventSpoolLowTitle => 'البكرة منخفضة';

  @override
  String get printingExposureTime => 'وقت التعريض (ث)';

  @override
  String get printingExternalId => 'المعرّف الخارجي';

  @override
  String get printingExternalIdDuplicate => 'مستخدم بالفعل في هذه المجموعة';

  @override
  String get printingExternalIdHint => 'مرجع الكتالوج (اختياري)';

  @override
  String get printingExternalIdTooLong => '255 حرفًا كحد أقصى';

  @override
  String get printingExtraFieldsAddAction => 'إضافة حقل';

  @override
  String printingExtraFieldsChoicesSuffix(int count) {
    return '$count خيارات';
  }

  @override
  String printingExtraFieldsCountLabel(int count) {
    return 'عرض $count';
  }

  @override
  String get printingExtraFieldsDeleteAction => 'حذف';

  @override
  String printingExtraFieldsDeleteConfirmBody(String name) {
    return 'هل تريد حذف \'$name\'؟ ستبقى القيم الحالية.';
  }

  @override
  String get printingExtraFieldsDeleteConfirmTitle => 'حذف الحقل';

  @override
  String get printingExtraFieldsDeleteFailed => 'فشل في حذف الحقل.';

  @override
  String printingExtraFieldsDeleteSuccess(String name) {
    return 'تم حذف الحقل \'$name\'.';
  }

  @override
  String get printingExtraFieldsEditAction => 'تعديل';

  @override
  String get printingExtraFieldsEntityFilament => 'الخيوط';

  @override
  String get printingExtraFieldsEntityManufacturer => 'الشركات المصنعة';

  @override
  String get printingExtraFieldsEntitySpool => 'البكرات';

  @override
  String get printingExtraFieldsError => 'تعذر تحميل الحقول الإضافية.';

  @override
  String get printingExtraFieldsLoading => 'جاري تحميل الحقول الإضافية...';

  @override
  String printingExtraFieldsNoDataSubtitle(String entity) {
    return 'أضف حقولًا تظهر في نموذج $entity.';
  }

  @override
  String get printingExtraFieldsNoDataTitle => 'لا توجد حقول مخصصة';

  @override
  String get printingFabTooltip => 'إضافة بكرة';

  @override
  String get printingFailedJobs => 'فاشلة';

  @override
  String get printingFilamentColor => 'اللون';

  @override
  String get printingFilamentColorHex => 'كود اللون';

  @override
  String get printingFilamentDeletedSnackbar => 'تم حذف المادة';

  @override
  String get printingFilamentDensity => 'الكثافة (غ/سم3)';

  @override
  String get printingFilamentDiameter => 'القطر (مم)';

  @override
  String get printingFilamentFormCancel => 'إغلاق';

  @override
  String get printingFilamentFormColorLabel => 'اللون (اختياري)';

  @override
  String get printingFilamentFormCtaCreate => 'إنشاء مادة';

  @override
  String get printingFilamentFormCtaEdit => 'حفظ المادة';

  @override
  String get printingFilamentFormError => 'تعذّر حفظ المادة. حاول مجدداً.';

  @override
  String get printingFilamentFormManufacturerLabel =>
      'الشركة المصنعة (اختياري)';

  @override
  String get printingFilamentFormMaterialLabel => 'نوع المادة (مثال: PLA, ABS)';

  @override
  String get printingFilamentFormNameLabel => 'الاسم';

  @override
  String get printingFilamentFormNotesLabel => 'ملاحظات (اختياري)';

  @override
  String get printingFilamentFormSuccessCreate => 'تمت إضافة المادة';

  @override
  String get printingFilamentFormSuccessEdit => 'تم تحديث المادة';

  @override
  String get printingFilamentFormTitleCreate => 'مادة جديدة';

  @override
  String get printingFilamentFormTitleEdit => 'تعديل المادة';

  @override
  String get printingFilamentFormTypeFilament => 'فتيل';

  @override
  String get printingFilamentFormTypeResin => 'راتنج';

  @override
  String get printingFilamentManufacturer => 'الشركة المصنعة';

  @override
  String get printingFilamentMaterial => 'نوع المادة';

  @override
  String get printingFilamentName => 'اسم المادة';

  @override
  String get printingFilamentPickerEmpty => 'لم يتم العثور على مواد';

  @override
  String get printingFilamentPickerSearchHint => 'ابحث عن فتائل…';

  @override
  String get printingFilamentPickerTitle => 'اختر فتيلاً';

  @override
  String get printingFilamentType => 'النوع';

  @override
  String get printingFilamentTypeFilament => 'فيلامنت';

  @override
  String get printingFilamentTypeResin => 'راتنج';

  @override
  String get printingFinish => 'التشطيب';

  @override
  String get printingFinishGlossy => 'لامع';

  @override
  String get printingFinishMatte => 'مطفي';

  @override
  String get printingGlow => 'متوهج';

  @override
  String get printingImportDuplicateCta => 'عرض المادة الحالية';

  @override
  String get printingImportDuplicateProblem =>
      'عنصر الكتالوج هذا مرتبط بالفعل بمادة';

  @override
  String get printingImportDuplicateSolution =>
      'افتح المادة الحالية أو اختر عنصراً آخر من الكتالوج.';

  @override
  String get printingImportFromCatalog => 'استيراد من الكتالوج';

  @override
  String get printingImportNameConflictBody =>
      'يحمل عنصر الكتالوج هذا نفس اسم مادة موجودة. افتح المادة الحالية أو استورد هذا العنصر باسم مختلف.';

  @override
  String get printingImportNameConflictImportAsNew => 'استيراد كعنصر جديد';

  @override
  String get printingImportNameConflictOpenExisting => 'فتح الموجود';

  @override
  String printingImportNameConflictTitle(String existingName) {
    return '$existingName موجودة بالفعل في هذه المجموعة';
  }

  @override
  String get printingImportSheetCancel => 'تجاهل الاستيراد';

  @override
  String get printingImportSheetColorHelper =>
      'استبدل لون الكتالوج — اتركه فارغاً للاحتفاظ به';

  @override
  String get printingImportSheetOverrideHeader => 'تجاوز القيم الافتراضية';

  @override
  String get printingImportSheetOverrideHelper =>
      'اترك الحقول فارغة للاحتفاظ بقيم الكتالوج';

  @override
  String get printingImportSheetPreviewLabel => 'معاينة الكتالوج';

  @override
  String get printingImportSheetSubmit => 'استيراد المادة';

  @override
  String get printingImportSheetSubmitting => 'جارٍ استيراد المادة…';

  @override
  String printingImportSheetSubtitle(String manufacturer, String material) {
    return 'من $manufacturer · $material';
  }

  @override
  String get printingImportSheetTitle => 'استيراد مادة';

  @override
  String get printingImportStaleCta => 'تحديث الكتالوج';

  @override
  String get printingImportStaleProblem => 'لم يعد عنصر الكتالوج هذا متاحاً';

  @override
  String get printingImportStaleSolution =>
      'حدّث الكتالوج واختر العنصر مجدداً قبل الاستيراد.';

  @override
  String printingImportSuccessSnackbar(String name) {
    return 'تم استيراد $name';
  }

  @override
  String get printingInitialWeightLabel => 'الوزن الأولي (غ)';

  @override
  String get printingInventoryArchivedEmpty => 'لا توجد بكرات مؤرشفة.';

  @override
  String printingInventoryArchivedSection(int count) {
    return 'مؤرشفة ($count)';
  }

  @override
  String printingInventoryArchiveSnackbarAll(int count) {
    return 'تمت أرشفة $count بكرة';
  }

  @override
  String printingInventoryArchiveSnackbarPartial(int affected, int total) {
    return 'تمت أرشفة $affected من $total';
  }

  @override
  String get printingInventoryChipAll => 'الكل';

  @override
  String get printingInventoryChipBottles => 'الزجاجات';

  @override
  String get printingInventoryChipLow => 'مخزون منخفض';

  @override
  String get printingInventoryChipSpools => 'البكرات';

  @override
  String get printingInventoryClearFilters => 'مسح الفلاتر';

  @override
  String printingInventoryCountOf(int visible, int total) {
    return 'عرض $visible من $total';
  }

  @override
  String get printingInventoryEmptyFiltered =>
      'لا توجد بكرات تطابق الفلاتر الحالية.';

  @override
  String get printingInventorySearchHint =>
      'ابحث في البكرات أو المواد أو الملاحظات…';

  @override
  String get printingInventoryStatActive => 'نشطة';

  @override
  String get printingInventoryStatLow => 'منخفض';

  @override
  String get printingInventoryStatTotal => 'الإجمالي';

  @override
  String get printingInventoryStatWeight => 'المتبقي';

  @override
  String get printingInventoryTitle => 'البكرات / الزجاجات';

  @override
  String printingInventoryUnarchiveSnackbarAll(int count) {
    return 'تم إلغاء أرشفة $count بكرة';
  }

  @override
  String printingInventoryUnarchiveSnackbarPartial(int affected, int total) {
    return 'تم إلغاء أرشفة $affected من $total';
  }

  @override
  String printingItemDragLabel(String name) {
    return 'اسحب $name إلى موقع آخر';
  }

  @override
  String get printingItemMove => 'نقل العنصر';

  @override
  String printingItemMoveTo(String name) {
    return 'نقل إلى $name';
  }

  @override
  String printingItemOpenDetails(String name) {
    return 'فتح تفاصيل $name';
  }

  @override
  String get printingItemTypeBottle => 'زجاجة راتنج';

  @override
  String get printingItemTypeFilament => 'بكرة فيلامنت';

  @override
  String get printingJobDeleteConfirm =>
      'حذف هذه المهمة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get printingJobDeletedSnackbar => 'تم حذف المهمة';

  @override
  String get printingJobDeleteMenu => 'حذف المهمة';

  @override
  String get printingJobDuration => 'المدة (دقيقة)';

  @override
  String get printingJobEditMenu => 'تعديل المهمة';

  @override
  String get printingJobFormCtaCreate => 'إضافة مهمة';

  @override
  String get printingJobFormCtaEdit => 'حفظ المهمة';

  @override
  String get printingJobFormDismiss => 'إغلاق';

  @override
  String get printingJobFormDurationLabel => 'المدة (دقائق)';

  @override
  String get printingJobFormError => 'تعذّر حفظ المهمة. حاول مجدداً.';

  @override
  String get printingJobFormNameLabel => 'اسم المهمة';

  @override
  String get printingJobFormNotesLabel => 'ملاحظات (اختياري)';

  @override
  String get printingJobFormStatusChangeBody =>
      'تغيير الحالة من أو إلى \"مكتملة\" يُعدّل الوزن المستهلك للبكرة الأم. سيتطابق الوزن المتبقي للبكرة مع ذلك.';

  @override
  String get printingJobFormStatusChangeTitle => 'تغيير حالة المهمة؟';

  @override
  String get printingJobFormSuccessCreate => 'تمت إضافة المهمة';

  @override
  String get printingJobFormSuccessEdit => 'تم تحديث المهمة';

  @override
  String get printingJobFormTitleCreate => 'مهمة طباعة جديدة';

  @override
  String get printingJobFormTitleEdit => 'تعديل المهمة';

  @override
  String get printingJobFormWeightLabel => 'الوزن المستخدم (غ)';

  @override
  String get printingJobName => 'اسم المهمة';

  @override
  String get printingJobPrintedAt => 'طُبعت في';

  @override
  String get printingJobPrinterName => 'اسم الطابعة';

  @override
  String get printingJobs => 'مهام الطباعة';

  @override
  String get printingJobStatus => 'الحالة';

  @override
  String get printingJobStatusCancelled => 'ملغاة';

  @override
  String get printingJobStatusCompleted => 'مكتملة';

  @override
  String get printingJobStatusFailed => 'فاشلة';

  @override
  String get printingJobStatusInProgress => 'قيد التنفيذ';

  @override
  String get printingJobWeight => 'الوزن المستخدم (غ)';

  @override
  String get printingKanbanFilter => 'فلترة';

  @override
  String get printingKanbanSearchHint => 'ابحث عن المواقع والعناصر...';

  @override
  String get printingLabelPresetColumns => 'الأعمدة';

  @override
  String get printingLabelPresetCustomDimsRequired =>
      'العرض والارتفاع مطلوبان لحجم الورق المخصص.';

  @override
  String get printingLabelPresetDeleteBody =>
      'سيتم إزالة هذا القالب لجميع أعضاء هذه المجموعة. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get printingLabelPresetDeleteCta => 'حذف القالب';

  @override
  String get printingLabelPresetDeleteTitle => 'حذف القالب؟';

  @override
  String get printingLabelPresetEdit => 'تعديل القالب';

  @override
  String get printingLabelPresetHeightMm => 'الارتفاع (مم)';

  @override
  String get printingLabelPresetMarginBottom => 'الهامش السفلي (مم)';

  @override
  String get printingLabelPresetMarginLeft => 'الهامش الأيسر (مم)';

  @override
  String get printingLabelPresetMarginRequired => 'يجب أن يكون الهامش ≥ 0.';

  @override
  String get printingLabelPresetMarginRight => 'الهامش الأيمن (مم)';

  @override
  String get printingLabelPresetMarginTop => 'الهامش العلوي (مم)';

  @override
  String get printingLabelPresetNameLabel => 'الاسم';

  @override
  String get printingLabelPresetNameRequired => 'الاسم مطلوب.';

  @override
  String get printingLabelPresetPaperSize62mm => '62 مم';

  @override
  String get printingLabelPresetPaperSizeA4 => 'A4';

  @override
  String get printingLabelPresetPaperSizeCustom => 'مخصص';

  @override
  String get printingLabelPresetPaperSizeLabel => 'حجم الورق';

  @override
  String get printingLabelPresetPaperSizeLetter => 'Letter';

  @override
  String get printingLabelPresetPerItemCopies => 'عدد النسخ لكل عنصر';

  @override
  String get printingLabelPresetQrModeBoth => 'كلاهما';

  @override
  String get printingLabelPresetQrModeLabel => 'وضع عرض رمز QR';

  @override
  String get printingLabelPresetQrModeNone => 'بلا';

  @override
  String get printingLabelPresetQrModeUrl => 'URL';

  @override
  String get printingLabelPresetQrModeWebscheme => 'مخطط الويب';

  @override
  String get printingLabelPresetRows => 'الصفوف';

  @override
  String get printingLabelPresetSaveError => 'تعذّر حفظ القالب.';

  @override
  String get printingLabelPresetsCreated => 'تم إنشاء القالب.';

  @override
  String printingLabelPresetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قالب',
      many: '$count قالباً',
      few: '$count قوالب',
      two: 'قالبان',
      one: 'قالب واحد',
      zero: 'لا قوالب',
    );
    return '$_temp0';
  }

  @override
  String get printingLabelPresetsDeleted => 'تم حذف القالب.';

  @override
  String get printingLabelPresetsListEmpty =>
      'لا توجد قوالب بعد — أنشئ واحداً للبدء.';

  @override
  String get printingLabelPresetsListError => 'تعذّر تحميل قوالب الملصقات.';

  @override
  String get printingLabelPresetsNew => 'قالب جديد';

  @override
  String get printingLabelPresetsSettingsLink => 'قوالب الملصقات';

  @override
  String get printingLabelPresetsTitle => 'قوالب الملصقات';

  @override
  String get printingLabelPresetsUpdated => 'تم تحديث القالب.';

  @override
  String get printingLabelPresetTemplate => 'القالب';

  @override
  String get printingLabelPresetTemplateTooLong =>
      'يجب ألا يتجاوز اسم القالب 50 حرفاً.';

  @override
  String get printingLabelPresetWidthMm => 'العرض (مم)';

  @override
  String get printingLoadingMaterials => 'جارٍ تحميل المواد...';

  @override
  String get printingLoadingSpool => 'جارٍ تحميل البكرة...';

  @override
  String get printingLoadingSpools => 'جارٍ تحميل البكرات...';

  @override
  String get printingLocationColor => 'لون الموقع';

  @override
  String printingLocationColorOption(int index) {
    return 'خيار اللون $index';
  }

  @override
  String printingLocationEditTooltip(String name) {
    return 'تخصيص $name';
  }

  @override
  String get printingLocationEmptyDescription =>
      'لا توجد مواد في هذا الموقع. انقل عنصرًا إليه أو حدّث الصفحة.';

  @override
  String get printingLocationFieldLabel => 'الموقع (اختياري)';

  @override
  String get printingLocationIcon => 'أيقونة الموقع';

  @override
  String printingLocationIconOption(int index) {
    return 'خيار الأيقونة $index';
  }

  @override
  String printingLocationItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get printingLocationPickerClear => 'مسح الموقع';

  @override
  String get printingLocationPickerEmpty => 'لا توجد مواقع بعد';

  @override
  String get printingLocationPickerTitle => 'اختر موقعاً';

  @override
  String printingLocationReorderTooltip(String name) {
    return 'إعادة ترتيب $name';
  }

  @override
  String get printingLocationResetCustomization => 'إعادة تعيين';

  @override
  String get printingLocationsBack => 'رجوع';

  @override
  String get printingLocationsClearFilters => 'مسح الفلاتر';

  @override
  String get printingLocationsClearSearch => 'مسح البحث';

  @override
  String get printingLocationsEmptyDescription =>
      'ستظهر المواقع هنا بعد إنشائها أو مزامنتها.';

  @override
  String get printingLocationsEmptyTitle => 'لا توجد مواقع طباعة بعد';

  @override
  String printingLocationsFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فلتر مفعّل',
      many: '$count فلترًا مفعّلًا',
      few: '$count فلاتر مفعّلة',
      two: 'فلتران مفعّلان',
      one: 'فلتر واحد مفعّل',
      zero: 'لا توجد فلاتر مفعّلة',
    );
    return '$_temp0';
  }

  @override
  String get printingLocationsNoResultsDescription =>
      'غيّر البحث أو امسح الفلاتر المفعّلة لعرض نتائج إضافية.';

  @override
  String get printingLocationsNoResultsTitle => 'لا توجد مواقع أو مواد مطابقة';

  @override
  String get printingLocationsPartialLoadError =>
      'قد تكون بعض بيانات المواقع قديمة لأن آخر عملية تحديث فشلت.';

  @override
  String get printingLocationsRefresh => 'تحديث مواقع الطباعة';

  @override
  String printingLocationsResultsSummary(int locationCount, int itemCount) {
    return '$locationCount مواقع · $itemCount عناصر';
  }

  @override
  String get printingLocationsSearchHint => 'ابحث باسم الموقع أو المادة';

  @override
  String get printingLocationsSearchLabel => 'البحث في المواقع والمواد';

  @override
  String get printingLocationsSubtitle =>
      'نظّم مواد الطباعة حسب الموقع وانقلها عند الحاجة.';

  @override
  String get printingLocationsTitle => 'المواقع';

  @override
  String get printingLowStock => 'مخزون منخفض';

  @override
  String printingLowStockAmount(String amount) {
    return '${amount}g متبقي قليل';
  }

  @override
  String get printingLowStockSection => 'تنبيهات المخزون المنخفض';

  @override
  String get printingManufacturersAddBtn => 'إضافة شركة مصنعة';

  @override
  String get printingManufacturersAddTooltip => 'إضافة شركة مصنعة';

  @override
  String get printingManufacturersDelete => 'حذف';

  @override
  String printingManufacturersDeleteConfirm(String name) {
    return 'هل تريد حذف \"$name\"؟ يجب إزالة الخيوط المرتبطة أولاً.';
  }

  @override
  String get printingManufacturersDeleteErrorGeneric =>
      'فشل حذف الشركة المصنعة. حاول مرة أخرى.';

  @override
  String get printingManufacturersDeleteErrorLinked =>
      'لا يمكن الحذف: لا تزال هناك خيوط تشير إلى هذه الشركة المصنعة.';

  @override
  String printingManufacturersDeleteSuccess(String name) {
    return 'تم حذف الشركة المصنعة \"$name\".';
  }

  @override
  String get printingManufacturersDeleteTitle => 'حذف الشركة المصنعة';

  @override
  String get printingManufacturersDialogCommentLabel => 'ملاحظة';

  @override
  String get printingManufacturersDialogCreate => 'إنشاء';

  @override
  String get printingManufacturersDialogCreateError =>
      'فشل إنشاء الشركة المصنعة. حاول مرة أخرى.';

  @override
  String get printingManufacturersDialogCreateSuccess =>
      'تم إنشاء الشركة المصنعة.';

  @override
  String get printingManufacturersDialogCreateTitle => 'إنشاء شركة مصنعة';

  @override
  String get printingManufacturersDialogDismiss => 'إلغاء';

  @override
  String get printingManufacturersDialogEditTitle => 'تعديل الشركة المصنعة';

  @override
  String get printingManufacturersDialogNameLabel => 'الاسم';

  @override
  String get printingManufacturersDialogNameRequired => 'الاسم مطلوب';

  @override
  String get printingManufacturersDialogSave => 'حفظ';

  @override
  String get printingManufacturersDialogUpdateError =>
      'فشل تحديث الشركة المصنعة. حاول مرة أخرى.';

  @override
  String get printingManufacturersDialogUpdateSuccess =>
      'تم تحديث الشركة المصنعة.';

  @override
  String get printingManufacturersDialogWeightLabel =>
      'وزن البكرة الفارغة (جرام، اختياري)';

  @override
  String get printingManufacturersEdit => 'تعديل';

  @override
  String printingManufacturersEmptySearchSubtitle(String query) {
    return 'لم يتم العثور على شركات مصنعة تطابق \"$query\".';
  }

  @override
  String get printingManufacturersEmptySearchTitle => 'لم يتم العثور على نتائج';

  @override
  String get printingManufacturersEmptyStateSubtitle =>
      'أضف الشركات المصنعة للخيوط/الطابعات هنا. يمكن ربط البكرات بها.';

  @override
  String get printingManufacturersEmptyStateTitle => 'لا توجد شركات مصنعة بعد';

  @override
  String get printingManufacturersHeaderActions => 'الإجراءات';

  @override
  String get printingManufacturersHeaderComment => 'الملاحظة';

  @override
  String get printingManufacturersHeaderName => 'الاسم';

  @override
  String get printingManufacturersLoadError => 'تعذر تحميل الشركات المصنعة.';

  @override
  String get printingManufacturersLoading => 'جاري تحميل الشركات المصنعة...';

  @override
  String get printingManufacturersSearchHint => 'البحث عن الشركات المصنعة...';

  @override
  String get printingManufacturersTitle => 'الشركات المصنعة';

  @override
  String get printingManufacturersViewGrid => 'عرض الشبكة';

  @override
  String get printingManufacturersViewList => 'عرض القائمة';

  @override
  String get printingManufacturersViewTable => 'عرض الجدول';

  @override
  String get printingMaterialBreakdown => 'تفصيل المواد';

  @override
  String get printingMaterialDonutGramsTotal => 'غ الإجمالي';

  @override
  String get printingMaterialDonutSemantics =>
      'مخطط دائري للاستخدام حسب نوع المادة';

  @override
  String get printingMaterialFieldLabel => 'المادة / الفتيل';

  @override
  String get printingMaterials => 'المواد';

  @override
  String get printingMaterialsEmptyBody =>
      'أضف الفتائل والراتنجات للاستخدام عند إنشاء البكرات.';

  @override
  String get printingMaterialsEmptyCta => 'إضافة مادة';

  @override
  String get printingMaterialsEmptyHeading => 'لا توجد مواد بعد';

  @override
  String printingMaterialsEmptySearchSubtitle(String query) {
    return 'لا توجد مواد تطابق بحثك \"$query\".';
  }

  @override
  String get printingMaterialsEmptySearchTitle => 'لم يتم العثور على مواد';

  @override
  String get printingMaterialsErrorState => 'تعذّر تحميل المواد. حاول مجدداً.';

  @override
  String get printingMaterialsFilterClear => 'مسح الفلاتر';

  @override
  String get printingMaterialsFilterManufacturer => 'الشركة المصنعة';

  @override
  String get printingMaterialsFilterMaterial => 'نوع المادة';

  @override
  String get printingMaterialsFilterTitle => 'تصفية المواد';

  @override
  String get printingMaterialsFilterType => 'النوع';

  @override
  String get printingMaterialsManufacturersTooltip => 'الشركات المصنعة';

  @override
  String get printingMaterialsSearchHint => 'البحث عن المواد...';

  @override
  String get printingMaterialsTitle => 'المواد';

  @override
  String get printingMaterialsTooltip => 'المواد';

  @override
  String get printingMaterialsViewGrid => 'عرض الشبكة';

  @override
  String get printingMaterialsViewList => 'عرض القائمة';

  @override
  String get printingMetadataSection => 'البيانات الوصفية';

  @override
  String get printingMultiColorDirection => 'اتجاه تعدد الألوان';

  @override
  String get printingMultiColorDirectionCoaxial => 'متحد المحور';

  @override
  String get printingMultiColorDirectionLongitudinal => 'طولي';

  @override
  String get printingMultiColorDirectionTooltip => 'يتطلب لونين على الأقل';

  @override
  String get printingNewSpoolTitle => 'بكرة جديدة';

  @override
  String get printingNotesFieldLabel => 'ملاحظات (اختياري)';

  @override
  String get printingOpenedFieldLabel => 'تاريخ الفتح';

  @override
  String get printingPartialErrorMessage =>
      'تعذّر تحديث بعض بيانات الطباعة. لا تزال المعلومات المحمّلة سابقاً معروضة.';

  @override
  String get printingPattern => 'النقش';

  @override
  String get printingPatternMarble => 'رخامي';

  @override
  String get printingPatternSparkle => 'متلألئ';

  @override
  String get printingPriceFieldLabel => 'السعر (اختياري)';

  @override
  String get printingPrinterApiKeyClear => 'مسح';

  @override
  String get printingPrinterApiKeyClearConfirm =>
      'هل تريد مسح مفتاح API الحالي؟';

  @override
  String get printingPrinterApiKeyKeep => 'الاحتفاظ بالحالي';

  @override
  String get printingPrinterApiKeyNotSet => 'غير مضبوط';

  @override
  String get printingPrinterApiKeySet => 'تعيين مفتاح جديد';

  @override
  String get printingPrinterApiKeySetHint =>
      'تعيين مفتاح API جديد (ترويسة X-Api-Key)';

  @override
  String get printingPrinterApiKeyStored => 'مخزّن';

  @override
  String get printingPrinterCreatedSnackbar => 'تمت إضافة الطابعة';

  @override
  String printingPrinterDeleteConfirm(String name) {
    return 'حذف \"$name\"؟ سيؤدي ذلك إلى إيقاف مراقبة هذه الطابعة.';
  }

  @override
  String get printingPrinterDeletedSnackbar => 'تم حذف الطابعة';

  @override
  String get printingPrinterDeleteTooltip => 'حذف';

  @override
  String get printingPrinterDetailFallbackTitle => 'تفاصيل الطابعة';

  @override
  String get printingPrinterEditTooltip => 'تعديل';

  @override
  String get printingPrinterErrorState => 'تعذر تحميل الطابعات. حاول مرة أخرى.';

  @override
  String get printingPrinterFieldActiveSpool => 'البكرة النشطة';

  @override
  String get printingPrinterFieldApiKey => 'مفتاح API';

  @override
  String get printingPrinterFieldName => 'الاسم';

  @override
  String get printingPrinterFieldUrl => 'رابط Moonraker';

  @override
  String get printingPrinterFormCreateTitle => 'إضافة طابعة';

  @override
  String get printingPrinterFormEditTitle => 'تعديل الطابعة';

  @override
  String get printingPrinterLoading => 'جاري تحميل الطابعة...';

  @override
  String get printingPrinterNameRequired => 'الاسم مطلوب';

  @override
  String get printingPrinterNoActiveSpool => 'لا توجد بكرة نشطة';

  @override
  String get printingPrinterNoSpoolsAvailable => 'لا توجد بكرات متاحة';

  @override
  String get printingPrinterNotFound => 'الطابعة غير موجودة.';

  @override
  String get printingPrinterNotFoundAction => 'العودة';

  @override
  String get printingPrinterPickSpool => 'اختر بكرة';

  @override
  String get printingPrinterRestartBanner =>
      'سيؤدي التعديل إلى إعادة تشغيل اتصال WebSocket.';

  @override
  String get printingPrintersAddTooltip => 'إضافة طابعة';

  @override
  String get printingPrinterSaveErrorSnackbar =>
      'تعذر حفظ الطابعة. حاول مرة أخرى.';

  @override
  String get printingPrinterSectionActions => 'الإجراءات';

  @override
  String get printingPrinterSectionActiveSpool => 'البكرة النشطة';

  @override
  String get printingPrinterSectionConnection => 'الاتصال';

  @override
  String get printingPrinterSectionMonitoring => 'المراقبة';

  @override
  String get printingPrintersEmptyBody =>
      'أضف طابعة Klipper/Moonraker لبدء تتبع المهام.';

  @override
  String get printingPrintersEmptyCta => 'إضافة طابعة';

  @override
  String get printingPrintersEmptyHeading => 'لا توجد طابعات بعد';

  @override
  String get printingPrintersLoading => 'جاري تحميل الطابعات...';

  @override
  String get printingPrinterStatusConnecting => 'تتجه للاتصال';

  @override
  String get printingPrinterStatusDisconnected => 'غير متصلة';

  @override
  String get printingPrinterStatusError => 'خطأ';

  @override
  String get printingPrinterStatusPaused => 'متوقفة';

  @override
  String get printingPrinterStatusPrinting => 'تطبع';

  @override
  String get printingPrinterStatusReady => 'جاهزة';

  @override
  String get printingPrintersTitle => 'الطابعات';

  @override
  String printingPrintersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طابعة',
      many: '$count طابعة',
      few: '$count طابعات',
      two: 'طابعتان',
      one: 'طابعة واحدة',
      zero: 'لا توجد طابعات',
    );
    return '$_temp0';
  }

  @override
  String printingPrintersPrintingCount(int count) {
    return '$count تطبع الآن';
  }

  @override
  String printingPrinterLoadedSpool(String name) {
    return 'المحمّل: $name';
  }

  @override
  String get printingPrinterMoreActions => 'المزيد من الإجراءات';

  @override
  String printingMaterialsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مادة',
      many: '$count مادة',
      few: '$count مواد',
      two: 'مادتان',
      one: 'مادة واحدة',
      zero: 'لا توجد مواد',
    );
    return '$_temp0';
  }

  @override
  String get printingMaterialsMoreActions => 'المزيد من الإجراءات';

  @override
  String printingManufacturersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شركة مصنعة',
      many: '$count شركة مصنعة',
      few: '$count شركات مصنعة',
      two: 'شركتان مصنعتان',
      one: 'شركة مصنعة واحدة',
      zero: 'لا توجد شركات مصنعة',
    );
    return '$_temp0';
  }

  @override
  String printingCatalogCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خيط',
      many: '$count خيطًا',
      few: '$count خيوط',
      two: 'خيطان',
      one: 'خيط واحد',
      zero: 'لا توجد خيوط',
    );
    return '$_temp0';
  }

  @override
  String get printingPrintersTooltip => 'الطابعات';

  @override
  String get printingPrinterTestConnectionButton => 'اختبار الاتصال';

  @override
  String get printingPrinterTestFailure => 'فشل الاختبار';

  @override
  String printingPrinterTestSuccess(String version) {
    return 'تم الاتصال بنجاح ($version)';
  }

  @override
  String get printingPrinterTestSuccessNoVersion => 'تم الاتصال بنجاح';

  @override
  String get printingPrinterTestTooltip => 'اختبار الاتصال';

  @override
  String get printingPrinterToggleFailedSnackbar =>
      'تعذر تبديل المراقبة. حاول مرة أخرى.';

  @override
  String get printingPrinterToggleMonitoring => 'تفعيل المراقبة';

  @override
  String get printingPrinterUnassignSpool => 'إلغاء تعيين البكرة';

  @override
  String get printingPrinterUnassignSpoolConfirm =>
      'هل تريد إلغاء تعيين البكرة النشطة؟';

  @override
  String get printingPrinterUpdatedSnackbar => 'تم تحديث الطابعة';

  @override
  String get printingPrinterUrlRequired => 'الرابط مطلوب';

  @override
  String get printingPrintJobsSection => 'مهام الطباعة';

  @override
  String get printingPrintLabel => 'طباعة الملصق';

  @override
  String get printingPrintTempMax => 'أقصى حرارة طباعة (°م)';

  @override
  String get printingPrintTempMin => 'أدنى حرارة طباعة (°م)';

  @override
  String get printingPurchasedFieldLabel => 'تاريخ الشراء';

  @override
  String get printingQrMissingBaseUrl =>
      'اضبط رابط الخادم في الإعدادات لعرض رمز QR هذا.';

  @override
  String get printingQuickActionsSection => 'إجراءات سريعة';

  @override
  String get printingRefreshTooltip => 'تحديث لوحة الطباعة';

  @override
  String printingRemaining(Object percent) {
    return 'المتبقي $percent%';
  }

  @override
  String get printingRemainingWeightHint => 'اتركه فارغًا لبكرة جديدة ممتلئة';

  @override
  String get printingRemainingWeightLabel => 'الوزن المتبقي (غ)';

  @override
  String get printingSaveSpoolAction => 'حفظ البكرة';

  @override
  String get printingScanSpoolCloseSemantic => 'إغلاق الماسح';

  @override
  String printingScanSpoolDesktopHelper(Object id) {
    return 'الصق بيانات رمز QR لبكرة Hoomi — `WEB+HOOMI:S-$id` أو رابط /printing/spools/$id';
  }

  @override
  String get printingScanSpoolDesktopTitle => 'بحث يدوي عن بكرة';

  @override
  String get printingScanSpoolFabTooltip => 'مسح بكرة';

  @override
  String get printingScanSpoolFallbackAction => 'ابحث عن بكرة Hoomi';

  @override
  String get printingScanSpoolInstruction =>
      'وجّه الكاميرا نحو ملصق بكرة Hoomi';

  @override
  String get printingScanSpoolInvalidCode => 'هذا الرمز لا يشير إلى بكرة Hoomi';

  @override
  String get printingScanSpoolInvalidCta => 'مسح بكرة أخرى';

  @override
  String get printingScanSpoolManualHint => 'أو الصق رابط بكرة';

  @override
  String get printingScanSpoolManualSubmit => 'البحث عن البكرة';

  @override
  String get printingScanSpoolTitle => 'مسح رمز QR للبكرة';

  @override
  String get printingSeeAll => 'عرض الكل';

  @override
  String printingHomeSubtitle(int count, int low) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بكرة',
      many: '$count بكرة',
      few: '$count بكرات',
      two: 'بكرتان',
      one: 'بكرة واحدة',
      zero: 'لا بكرات',
    );
    return '$_temp0 · $low على وشك النفاد';
  }

  @override
  String get printingHomeRunningLow => 'على وشك النفاد';

  @override
  String printingHomePercentLeft(String percent) {
    return 'متبقٍ $percent٪';
  }

  @override
  String printingHomeGramsLeft(String brand, String grams) {
    return '$brand · متبقٍ $grams غ';
  }

  @override
  String printingHomeGramsLeftNoBrand(String grams) {
    return 'متبقٍ $grams غ';
  }

  @override
  String printingHomeLoaded(String spool) {
    return 'المحمّلة: $spool';
  }

  @override
  String get printingHomeScanLabel => 'امسح ملصق بكرة';

  @override
  String get printingHomePrintInProgress => 'الطباعة جارية';

  @override
  String printingSpoolRingOf(String total) {
    return 'من $total غ متبقية';
  }

  @override
  String printingSpoolGrams(String grams) {
    return '$grams غ';
  }

  @override
  String printingSpoolDiameterValue(String mm) {
    return '$mm مم';
  }

  @override
  String printingSpoolTempRange(String min, String max) {
    return '$min–$max °م';
  }

  @override
  String printingSpoolTemp(String value) {
    return '$value °م';
  }

  @override
  String printingSpoolLowBannerBody(String grams) {
    return 'تبقّى $grams غ من الخيط';
  }

  @override
  String get printingSpoolBuyMore => 'اشترِ المزيد';

  @override
  String get printingSpoolPrintLabel => 'اطبع الملصق';

  @override
  String get printingSpoolLoad => 'حمّل';

  @override
  String get printingSpoolLoadTitle => 'حمّل في طابعة';

  @override
  String printingSpoolLoaded(String printer) {
    return 'حُمّلت في $printer';
  }

  @override
  String get printingSpoolLoadError =>
      'تعذّر تحميل هذه البكرة. تحقّق من الاتصال وحاول مرة أخرى.';

  @override
  String get printingSpoolPrintSettings => 'إعدادات الطباعة';

  @override
  String get printingSpoolNozzle => 'الفوهة';

  @override
  String get printingSpoolBed => 'السرير';

  @override
  String get printingSpoolDiameter => 'القطر';

  @override
  String get printingSpoolDetailsSection => 'التفاصيل';

  @override
  String get printingSpoolUsedFor => 'استُخدمت في';

  @override
  String get printingSpoolMoreActions => 'إجراءات أخرى';

  @override
  String get printingWeighTitle => 'زِن البكرة';

  @override
  String printingWeighBody(String grams) {
    return 'ضع البكرة على ميزان مطبخ واكتب ما يظهر. يطرح Hoomi وزن البكرة الفارغة ($grams غ).';
  }

  @override
  String get printingWeighBodyNoTare =>
      'ضع البكرة على ميزان مطبخ واكتب ما يظهر. لم يُحدَّد وزن البكرة الفارغة، لذا تُحتسب القراءة كلها خيطاً.';

  @override
  String get printingWeighHint => 'مثلاً 1070';

  @override
  String get printingWeighFieldLabel => 'قراءة الميزان بالغرام';

  @override
  String printingWeighBelowEmpty(String grams) {
    return 'هذا أقل من وزن البكرة الفارغة ($grams غ).';
  }

  @override
  String get printingWeighInvalid => 'اكتب الوزن بالغرام.';

  @override
  String printingSelectionModeSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وضع التحديد. تم تحديد $count بكرة.',
      one: 'وضع التحديد. تم تحديد بكرة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get printingSettingsBackupNote =>
      'تشمل التصديرات جميع البكرات والخيوط والمصنّعين ووظائف الطباعة والحقول المخصصة والإعدادات.';

  @override
  String get printingSettingsCatalogToggleHelper =>
      'عند التفعيل، قد يقوم الخادم بتحديث الكتالوج المخزّن مؤقتاً. يظل التصفح والاستيراد يعملان عند التعطيل.';

  @override
  String get printingSettingsCatalogToggleLabel => 'مزامنة الكتالوج الخارجي';

  @override
  String get printingSettingsDashboardHint =>
      'اسحب العناصر لإعادة الترتيب. فعّل المفتاح للتحكم في الظهور.';

  @override
  String get printingSettingsError => 'تعذّر تحميل الإعدادات. حاول مجدداً.';

  @override
  String get printingSettingsExtraFieldsLabel => 'حقول مخصصة';

  @override
  String get printingSettingsFieldAnalyticsWindow =>
      'نافذة التحليلات (بالأشهر)';

  @override
  String get printingSettingsFieldLowStock => 'حد المخزون المنخفض';

  @override
  String get printingSettingsFieldRetention => 'مدة الاحتفاظ بالسجل (بالأشهر)';

  @override
  String get printingSettingsGeneralSectionAnalytics => 'التحليلات والسجل';

  @override
  String get printingSettingsGeneralSectionIntegrations => 'التكاملات';

  @override
  String get printingSettingsGeneralSectionStock => 'إدارة المخزون';

  @override
  String get printingSettingsLoading => 'جارٍ تحميل الإعدادات…';

  @override
  String get printingSettingsLowStockHelper =>
      'يتم وضع علامة «منخفض» على البكرات التي تنخفض عن هذه النسبة (يولّد تنبيه printing.spool.low).';

  @override
  String get printingSettingsMonthsRange => 'أدخل قيمة بين 1 و 120';

  @override
  String get printingSettingsMonthsRequired => 'أدخل عدد الأشهر';

  @override
  String get printingSettingsQuickLinks => 'روابط سريعة';

  @override
  String get printingSettingsSave => 'حفظ';

  @override
  String get printingSettingsSavedSnackbar => 'تم حفظ الإعدادات';

  @override
  String get printingSettingsSaveError => 'تعذّر حفظ الإعدادات. حاول مجدداً.';

  @override
  String get printingSettingsSheetDashboardEntry => 'عناصر لوحة المعلومات';

  @override
  String get printingSettingsSheetSettingsEntry => 'إعدادات الوحدة';

  @override
  String get printingSettingsSheetTitle => 'إعدادات الطباعة';

  @override
  String get printingSettingsTitle => 'إعدادات الطباعة';

  @override
  String get printingSettingsTooltip => 'الإعدادات';

  @override
  String get printingSettingsUnsavedBanner => 'لديك تغييرات غير محفوظة';

  @override
  String get printingSettingsUnsavedDiscard => 'تجاهل';

  @override
  String get printingSpendByQuarter => 'الإنفاق بالربع';

  @override
  String get printingSpendChartSemantics => 'مخطط خطي للإنفاق الفصلي';

  @override
  String get printingSpendChartTitle => 'الإنفاق الفصلي';

  @override
  String get printingSpendSection => 'الإنفاق';

  @override
  String get printingSpoolAddedSnackbar => 'تمت إضافة البكرة';

  @override
  String get printingSpoolArchived => 'مؤرشفة';

  @override
  String printingSpoolAutoArchivedSnackbar(String name) {
    return 'الملف \"$name\" مؤرشف تلقائياً (فارغ)';
  }

  @override
  String get printingSpoolCardAutoArchived => 'مؤرشف تلقائياً';

  @override
  String get printingSpoolCardAutoArchivedTooltip =>
      'تمت أرشفة البكرة تلقائياً عند نفاذها';

  @override
  String printingSpoolCardSemanticsRemaining(Object name, Object remaining) {
    return '$name، $remainingغ متبقية';
  }

  @override
  String get printingSpoolCardUserArchived => 'مؤرشف';

  @override
  String get printingSpoolCardUserArchivedTooltip => 'تمت أرشفة البكرة يدوياً';

  @override
  String get printingSpoolDeletedSnackbar => 'تم حذف البكرة';

  @override
  String get printingSpoolDetail => 'تفاصيل البكرة';

  @override
  String get printingSpoolDetailFallbackTitle => 'تفاصيل البكرة';

  @override
  String get printingSpoolEditMenu => 'تعديل البكرة';

  @override
  String get printingSpoolEditTooltip => 'تعديل هذه البكرة';

  @override
  String get printingSpoolLabelLoadError => 'تعذّر تحميل الملصق';

  @override
  String get printingSpoolLabelLoading => 'جارٍ تحميل الملصق…';

  @override
  String get printingSpoolLabelMenu => 'ملصق البكرة';

  @override
  String get printingSpoolLabelPrint => 'طباعة';

  @override
  String get printingSpoolLabelPrintError => 'تعذّر الإرسال إلى الطابعة';

  @override
  String get printingSpoolLabelPrintSent => 'تم الإرسال إلى الطابعة الافتراضية';

  @override
  String get printingSpoolLabelSave => 'حفظ';

  @override
  String get printingSpoolLabelSaveError => 'تعذّر حفظ الملصق';

  @override
  String get printingSpoolLabelTitle => 'ملصق البكرة';

  @override
  String get printingSpoolLocation => 'الموقع';

  @override
  String get printingSpoolLotNumber => 'رقم الدفعة';

  @override
  String get printingSpoolLowStock => 'مخزون منخفض';

  @override
  String get printingNotifSpoolLowTitle => 'البكرة على وشك النفاد';

  @override
  String printingNotifSpoolLowBody(String name, String percent) {
    return '$name: متبقٍ $percent%';
  }

  @override
  String get printingNotifSpoolEmptyTitle => 'البكرة فارغة';

  @override
  String printingNotifSpoolEmptyBody(String name) {
    return '$name فارغة';
  }

  @override
  String get printingCatalogImportErrorValidation =>
      'بيانات الكتالوج ناقصة أو غير صالحة';

  @override
  String get printingCatalogImportErrorInvalid => 'بيانات الخيط غير صالحة';

  @override
  String get printingCatalogImportErrorFailed => 'فشل الاستيراد';

  @override
  String get printingSpoolNotes => 'ملاحظات';

  @override
  String get printingSpoolNotFound => 'البكرة غير موجودة.';

  @override
  String get printingSpoolNotFoundAction => 'الرجوع';

  @override
  String get printingSpoolOpenedAt => 'تاريخ الفتح';

  @override
  String get printingSpoolPercentRemaining => 'المتبقي';

  @override
  String get printingSpoolPrice => 'السعر';

  @override
  String get printingSpoolPurchaseDate => 'تاريخ الشراء';

  @override
  String get printingSpools => 'البكرات';

  @override
  String get printingSpoolSaveErrorSnackbar => 'تعذّر حفظ البكرة. حاول مجدداً.';

  @override
  String get printingSpoolsWidgetEmpty => 'لا توجد بكرات نشطة.';

  @override
  String get printingSpoolsWidgetError =>
      'فشل تحميل البكرات النشطة. انقر لإعادة المحاولة.';

  @override
  String get printingSpoolsWidgetHeader => 'طباعة ثلاثية الأبعاد';

  @override
  String get printingSpoolsWidgetViewAll => 'عرض الكل';

  @override
  String get printingSpoolUnknownFilament => 'خيط غير معروف';

  @override
  String get printingSpoolUpdatedSnackbar => 'تم تحديث البكرة';

  @override
  String get printingSpoolVolume => 'الحجم (مل)';

  @override
  String get printingSpoolWeight => 'الوزن الإجمالي (غ)';

  @override
  String get printingSpoolWeightRemaining => 'الوزن المتبقي (غ)';

  @override
  String get printingSpoolWeightUsed => 'الوزن المستخدم (غ)';

  @override
  String get printingStatsActive => 'نشط';

  @override
  String get printingStatsSuccessRate => 'معدل النجاح';

  @override
  String get printingStatsTotalSpend => 'إجمالي الإنفاق';

  @override
  String get printingStatsTotalSpools => 'إجمالي البكرات';

  @override
  String get printingStatsWeightUsed => 'الوزن المستخدم';

  @override
  String get printingSuccessRate => 'نسبة النجاح';

  @override
  String get printingTotalJobs => 'إجمالي المهام';

  @override
  String get printingTotalSpend => 'إجمالي الإنفاق';

  @override
  String get printingTranslucent => 'شبه شفاف';

  @override
  String get printingTriStateNotSet => 'غير محدد';

  @override
  String get printingUnknownMaterial => 'مادة غير معروفة';

  @override
  String get printingValidationNoMaterial => 'اختر فتيلاً';

  @override
  String get printingValidationNoWeight => 'أدخل الوزن الأولي';

  @override
  String get printingValidationWeightExceeds => 'يجب ألا يتجاوز الوزن الأولي';

  @override
  String get printingViewKanban => 'عرض كانبان';

  @override
  String get printingViewList => 'عرض القائمة';

  @override
  String get printingViscosity => 'اللزوجة';

  @override
  String get printingWavelength => 'الطول الموجي (نم)';

  @override
  String printingWeightAdjustCapacityHint(
    String max,
    String total,
    String used,
  ) {
    return 'السعة المتبقية: $max غ (من إجمالي $total غ، مستهلك $used غ)';
  }

  @override
  String get printingWeightAdjustDismiss => 'إغلاق';

  @override
  String get printingWeightAdjustError => 'تعذّر تحديث الوزن. حاول مجدداً.';

  @override
  String get printingWeightAdjustErrorBelowTare =>
      'يجب أن يتجاوز الوزن الإجمالي وزن الملف الفارغ';

  @override
  String get printingWeightAdjustErrorChooseOne =>
      'اختر واحدًا من: الوزن أو الطول';

  @override
  String get printingWeightAdjustErrorConflict =>
      'تم تعديل الملف من قبل عملية أخرى. إعادة المحاولة؟';

  @override
  String get printingWeightAdjustErrorConflictFinal =>
      'تعذر تطبيق التغيير. أغلق الورقة وحاول مرة أخرى.';

  @override
  String get printingWeightAdjustErrorGeneric =>
      'قيمة غير صالحة. تحقق من الإدخال وحاول مرة أخرى.';

  @override
  String get printingWeightAdjustErrorNegative =>
      'يجب أن تكون القيمة غير سالبة';

  @override
  String get printingWeightAdjustFieldGrossWeight => 'الوزن الإجمالي (غ)';

  @override
  String get printingWeightAdjustFieldLabel => 'الوزن الجديد (غ)';

  @override
  String get printingWeightAdjustFieldLengthUsed => 'الطول المستخدم (مم)';

  @override
  String get printingWeightAdjustFieldWeightUsed => 'الوزن المستخدم (غ)';

  @override
  String printingWeightAdjustHelperDensity(String density, String diameter) {
    return 'كثافة الفيلامنت: $density غ/سم³، القطر: $diameter مم';
  }

  @override
  String printingWeightAdjustHelperTare(String tare) {
    return 'وزن الملف الفارغ: $tare غ';
  }

  @override
  String get printingWeightAdjustModeByLength => 'بالطول';

  @override
  String get printingWeightAdjustModeByWeight => 'بالوزن (مستخدم)';

  @override
  String get printingWeightAdjustModeFromScale => 'من الميزان';

  @override
  String get printingWeightAdjustNotesLabel => 'ملاحظات (اختياري)';

  @override
  String printingWeightAdjustOverCapSnackbar(String max) {
    return 'الوزن المتبقي الأقصى هو $max غ';
  }

  @override
  String get printingWeightAdjustRetry => 'إعادة المحاولة';

  @override
  String get printingWeightAdjustSave => 'حفظ الوزن';

  @override
  String get printingWeightAdjustSubmitRecord => 'تسجيل القراءة';

  @override
  String printingWeightAdjustSubmitUse(String mode) {
    return 'استخدم $mode';
  }

  @override
  String get printingWeightAdjustSuccess => 'تم تحديث الوزن';

  @override
  String get printingWeightAdjustTitle => 'ضبط الوزن';

  @override
  String printingWeightAdjustValidationCap(
    String max,
    String used,
    String total,
  ) {
    return 'الحد الأقصى $max غ (مستهلك $used من $total)';
  }

  @override
  String get printingWeightAdjustValidationPositive => 'أدخل رقماً موجباً';

  @override
  String get printingWeightAdjustValidationRequired => 'أدخل وزناً';

  @override
  String printingWeightGaugeSemantics(String remaining, String initial) {
    return 'مقياس الوزن: $remainingغ من $initialغ متبقٍ';
  }

  @override
  String get printingWeightHistoryEmpty =>
      'لا توجد تغييرات في الوزن لهذه البكرة بعد.';

  @override
  String get printingWeightHistoryError => 'تعذّر تحميل السجل. حاول مرة أخرى.';

  @override
  String get printingWeightHistoryLoading => 'جارٍ تحميل السجل…';

  @override
  String get printingWeightHistoryLoadMore => 'تحميل المزيد';

  @override
  String printingWeightHistoryResultingWeight(String g) {
    return '$g غ';
  }

  @override
  String get printingWeightHistorySourceAutoTrack => 'تتبع تلقائي';

  @override
  String get printingWeightHistorySourceManual => 'يدوي';

  @override
  String get printingWeightHistorySourcePrintJob => 'مهمة طباعة';

  @override
  String get printingWeightHistoryTitle => 'سجل الوزن';

  @override
  String get printingWeightHistoryTooltip => 'سجل الوزن';

  @override
  String get printingWeightRemaining => 'الوزن المتبقي';

  @override
  String get printingWidgetConsumptionTitle => 'الاستهلاك الشهري';

  @override
  String get printingWidgetCostByMaterialTitle => 'تكلفة الغرام حسب المادة';

  @override
  String get printingWidgetSpendTitle => 'الإنفاق الفصلي';

  @override
  String get printingWidgetStatCardsTitle => 'إحصائيات ملخّصة';

  @override
  String get printingWidgetTimeByMaterialTitle => 'وقت الطباعة حسب المادة';

  @override
  String get printingWidgetTimeByPrinterNoCompleted =>
      'لا توجد مطبوعات مكتملة بعد';

  @override
  String get printingWidgetTimeByPrinterNoPrinters =>
      'لا توجد طابعات مسجلة بعد';

  @override
  String get printingWidgetTimeByPrinterTitle => 'وقت الطباعة حسب الطابعة';

  @override
  String get printingWidgetUsageByTypeTitle => 'البكرات حسب المادة';

  @override
  String get printLabelTooltip => 'طباعة الملصق';

  @override
  String get printQrTooltip => 'طباعة ملصق QR';

  @override
  String get privacyPolicyLabel => 'سياسة الخصوصية';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get profileError =>
      'تعذّر على هومي تحميل ملفك الشخصي. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get profileLoading => 'جارٍ تحميل الملف الشخصي...';

  @override
  String get profilePlaceholderBody =>
      'ستظهر تفاصيل الملف الشخصي وعناصر التحكم بالحساب هنا بعد مرحلة الملف الشخصي.';

  @override
  String get profilePlaceholderTitle => 'الملف الشخصي قريبًا';

  @override
  String get profileRetry => 'إعادة تحميل الملف الشخصي';

  @override
  String get profileSavedNote => 'تم تحديث الملف الشخصي بنجاح.';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get purchaseDateLabel => 'تاريخ الشراء';

  @override
  String get purchaseSection => 'الشراء';

  @override
  String qrCodeSemantic(String itemName) {
    return 'رمز QR لـ $itemName';
  }

  @override
  String get qrLabelSaveError => 'تعذر حفظ الملصق. تحقّق من أذونات التخزين.';

  @override
  String get qrLabelSaveSuccess => 'تم حفظ ملصق QR في المعرض';

  @override
  String get qrLabelSaveToGallery => 'حفظ في المعرض';

  @override
  String get qrLabelShare => 'مشاركة';

  @override
  String get qrLabelShareError => 'تعذر مشاركة الملصق.';

  @override
  String get qrLabelTitle => 'ملصق QR';

  @override
  String get qrPrintError => 'تعذر فتح نافذة الطباعة. حاول مرة أخرى.';

  @override
  String get quantity => 'الكمية';

  @override
  String get quantityPatchError =>
      'تعذر تحديث الكمية. تم التراجع عن التغييرات.';

  @override
  String get quickActionsTitle => 'إجراءات سريعة';

  @override
  String get quickCreateItem => 'عنصر جديد';

  @override
  String get quickCreateLocation => 'موقع جديد';

  @override
  String get quickCreateMeterReading => 'قراءة عداد جديدة';

  @override
  String get quickCreatePantryFood => 'طعام جديد';

  @override
  String get quickCreatePantrySupplies => 'مستلزمات جديدة';

  @override
  String get quickCreateRecipe => 'وصفة جديدة';

  @override
  String get quickCreateShoppingList => 'قائمة تسوق جديدة';

  @override
  String get quickCreateSpool => 'بكرة جديدة';

  @override
  String get quickCreateSubscription => 'اشتراك جديد';

  @override
  String get quickCreateTag => 'وسم جديد';

  @override
  String get quickCreateTitle => 'إنشاء جديد';

  @override
  String get quickCreateTransaction => 'معاملة جديدة';

  @override
  String get quickCreateWardrobeItem => 'قطعة ملابس جديدة';

  @override
  String get recipeAddToListAction => 'إضافة إلى القائمة';

  @override
  String get recipeAddToListAll => 'كل المكونات';

  @override
  String get recipeAddToListFailure =>
      'تعذرت إضافة المكونات. راجع القيم وحاول مرة أخرى.';

  @override
  String get recipeAddToListIngredientsLabel => 'المكونات';

  @override
  String get recipeAddToListMissing => 'المفقودة فقط';

  @override
  String get recipeAddToListModeLabel => 'ما الذي تريد إضافته؟';

  @override
  String get recipeAddToListNoActiveLists =>
      'لا توجد قوائم تسوق نشطة. أنشئ قائمة أولًا.';

  @override
  String get recipeAddToListQuantityInvalid => 'أدخل صفرًا أو رقمًا موجبًا.';

  @override
  String get recipeAddToListQuantityLabel => 'الكمية';

  @override
  String get recipeAddToListSelected => 'المحددة فقط';

  @override
  String get recipeAddToListServingsInvalid => 'أدخل عددًا صحيحًا أكبر من صفر.';

  @override
  String get recipeAddToListServingsLabel => 'الحصص';

  @override
  String get recipeAddToListShoppingListLabel => 'قائمة التسوق';

  @override
  String recipeAddToListSummary(int created, int skipped) {
    return 'تمت إضافة $created وتخطي $skipped';
  }

  @override
  String get recipeAddToListTitle => 'إضافة المكونات إلى قائمة تسوق';

  @override
  String get recipeAddToShoppingList => 'إضافة إلى قائمة التسوق';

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
    return '$percent% في المؤن';
  }

  @override
  String get recipeCreateCancel => 'إلغاء';

  @override
  String get recipeCreateCategoryLoadFailed =>
      'تعذر تحميل الفئات. سيبقى اختيارك الحالي محفوظًا.';

  @override
  String get recipeCreateCategoryLoading => 'جارٍ تحميل الفئات…';

  @override
  String get recipeCreateCategoryNone => 'بدون فئة';

  @override
  String get recipeCreateCategoryUnavailable => 'الفئة الحالية';

  @override
  String get recipeCreateDeleteIngredientAction => 'حذف المكوّن';

  @override
  String get recipeCreateDeleteIngredientBody =>
      'سيُزال هذا المكوّن من الوصفة. لا يمكن التراجع عن ذلك.';

  @override
  String get recipeCreateDeleteIngredientTitle => 'حذف المكوّن؟';

  @override
  String get recipeCreateDeleteIngredientTooltip => 'حذف المكوّن';

  @override
  String get recipeCreateDeleteStepAction => 'حذف الخطوة';

  @override
  String get recipeCreateDeleteStepBody =>
      'ستُزال هذه الخطوة من الوصفة. لا يمكن التراجع عن ذلك.';

  @override
  String get recipeCreateDeleteStepTitle => 'حذف الخطوة؟';

  @override
  String get recipeCreateDeleteStepTooltip => 'حذف الخطوة';

  @override
  String get recipeCreateEditIngredientTooltip => 'تعديل المكوّن';

  @override
  String get recipeCreateEditStepTooltip => 'تعديل الخطوة';

  @override
  String get recipeCreateEditSubtitle =>
      'حدّث تفاصيل الوصفة وأدر مكوناتها وخطواتها وصورها.';

  @override
  String get recipeCreateEditSuccess => 'تم تحديث الوصفة.';

  @override
  String get recipeCreateFieldCalories => 'السعرات الحرارية (كيلوكالوري)';

  @override
  String get recipeCreateFieldCaloriesHint => 'مثل: 450';

  @override
  String get recipeCreateFieldCarbs => 'الكربوهيدرات (غ)';

  @override
  String get recipeCreateFieldCategory => 'الفئة';

  @override
  String get recipeCreateFieldCook => 'وقت الطهي (دقيقة)';

  @override
  String get recipeCreateFieldCuisine => 'المطبخ';

  @override
  String get recipeCreateFieldCuisineHint => 'مثل: إيطالي';

  @override
  String get recipeCreateFieldDescription => 'الوصف';

  @override
  String get recipeCreateFieldFat => 'الدهون (غ)';

  @override
  String get recipeCreateFieldFiber => 'الألياف (غ)';

  @override
  String get recipeCreateFieldInstructions => 'طريقة التحضير';

  @override
  String get recipeCreateFieldInstructionsHint =>
      'اكتب خطوات التحضير بالتفصيل…';

  @override
  String get recipeCreateFieldName => 'الاسم';

  @override
  String get recipeCreateFieldNoCategory => 'بلا فئة';

  @override
  String get recipeCreateFieldNotes => 'ملاحظات ونصائح';

  @override
  String get recipeCreateFieldNotesHint => 'أضف ملاحظات أو بدائل أو تنويعات…';

  @override
  String get recipeCreateFieldNutrition => 'القيم الغذائية (لكل حصة)';

  @override
  String get recipeCreateFieldPrep => 'وقت التحضير (دقيقة)';

  @override
  String get recipeCreateFieldProtein => 'البروتين (غ)';

  @override
  String get recipeCreateFieldServings => 'عدد الحصص';

  @override
  String get recipeCreateFieldSodium => 'الصوديوم (ملغ)';

  @override
  String get recipeCreateFieldSugar => 'السكر (غ)';

  @override
  String get recipeCreateImportFailed => 'فشل الاستيراد. حاول مرة أخرى.';

  @override
  String get recipeCreateImporting => 'جارٍ الاستيراد…';

  @override
  String get recipeCreateImportJsonAction => 'استيراد';

  @override
  String get recipeCreateImportJsonHint => 'ألصق بيانات JSON للوصفة هنا…';

  @override
  String get recipeCreateImportPreview => 'معاينة';

  @override
  String get recipeCreateImportRecipe => 'استيراد الوصفة';

  @override
  String get recipeCreateImportUrl => 'رابط الوصفة';

  @override
  String get recipeCreateImportUrlHint => 'ألصق رابط الوصفة…';

  @override
  String get recipeCreateImportUrlInvalid => 'أدخل رابط HTTP أو HTTPS صالحًا.';

  @override
  String get recipeCreateIngredientName => 'الاسم';

  @override
  String get recipeCreateIngredientQty => 'الكمية';

  @override
  String get recipeCreateIngredientUnit => 'الوحدة';

  @override
  String get recipeCreateInstructionsRequired => 'التعليمات مطلوبة.';

  @override
  String get recipeCreateJsonEmpty => 'ألصق بيانات JSON للوصفة قبل الاستيراد.';

  @override
  String get recipeCreateJsonInvalid =>
      'بيانات JSON غير صالحة أو لا تطابق تنسيق استيراد الوصفة.';

  @override
  String get recipeCreateJsonLabel => 'JSON الوصفة';

  @override
  String get recipeCreateJsonSectionBody =>
      'ألصق كائن استيراد وصفة يطابق عقد الخادم الحالي.';

  @override
  String get recipeCreateJsonSectionTitle => 'استيراد بيانات وصفة منظمة';

  @override
  String get recipeCreateKeep => 'إبقاء';

  @override
  String get recipeCreateMoreActions => 'إجراءات إضافية';

  @override
  String get recipeCreatePickIngredient => 'إضافة مكوّن';

  @override
  String get recipeCreatePreviewing => 'جارٍ جلب المعاينة…';

  @override
  String get recipeCreatePreviewPartialBody =>
      'تمكنا من جلب العنوان والصورة فقط تلقائيًا. أكمل المكونات والخطوات أدناه.';

  @override
  String get recipeCreatePreviewPartialWarning => 'استخراج جزئي — راجع بعناية';

  @override
  String get recipeCreateRemoveIngredient => 'إزالة المكوّن';

  @override
  String get recipeCreateReorderStepTooltip => 'اسحب لإعادة ترتيب الخطوة';

  @override
  String get recipeCreateRequired => 'مطلوب';

  @override
  String get recipeCreateRequiredFieldSemantics => 'حقل مطلوب';

  @override
  String get recipeCreateSave => 'حفظ الوصفة';

  @override
  String get recipeCreateSaveFailed => 'تعذر حفظ التغييرات. حاول مرة أخرى.';

  @override
  String get recipeCreateSaving => 'جارٍ الحفظ…';

  @override
  String get recipeCreateScrapeFailed =>
      'تعذر جلب الوصفة من هذا الرابط. تحقق من الرابط وحاول مرة أخرى.';

  @override
  String get recipeCreateSectionBasics => 'تفاصيل الوصفة';

  @override
  String get recipeCreateSectionBasicsBody =>
      'أضف الاسم والوصف وتعليمات الطهي.';

  @override
  String get recipeCreateSectionClassification => 'التصنيف';

  @override
  String get recipeCreateSectionClassificationBody =>
      'نظّم الوصفة حسب الفئة والمطبخ.';

  @override
  String get recipeCreateSectionDetails => 'تفاصيل الوصفة';

  @override
  String get recipeCreateSectionNotesBody =>
      'أضف البدائل أو التنويعات أو أي ملاحظات مفيدة.';

  @override
  String get recipeCreateSectionNutritionBody => 'قيم غذائية اختيارية لكل حصة.';

  @override
  String get recipeCreateSectionTiming => 'الحصص والوقت';

  @override
  String get recipeCreateSectionTimingBody =>
      'حدّد عدد الحصص ووقت التحضير ووقت الطهي.';

  @override
  String get recipeCreateStepsEmpty => 'لا توجد خطوات بعد.';

  @override
  String get recipeCreateSubtitle =>
      'أضف المعلومات الأساسية أولًا، ثم حسّن المكونات والخطوات والصور لاحقًا.';

  @override
  String get recipeCreateTabImportJson => 'استيراد JSON';

  @override
  String get recipeCreateTabImportUrl => 'استيراد من رابط';

  @override
  String get recipeCreateTabManual => 'إدخال يدوي';

  @override
  String get recipeCreateTagAdd => 'إضافة وسم…';

  @override
  String get recipeCreateTagAddAction => 'إضافة وسم';

  @override
  String get recipeCreateTagChip => 'الوسوم';

  @override
  String get recipeCreateTitle => 'وصفة جديدة';

  @override
  String get recipeCreateUpdatedSuccess => 'تم تحديث الوصفة.';

  @override
  String get recipeCreateUrlInvalid => 'أدخل رابط HTTP أو HTTPS صالحًا.';

  @override
  String get recipeCreateUrlSectionBody =>
      'ألصق رابط وصفة عامًا، وراجع التفاصيل المستخرجة، ثم استورد الوصفة.';

  @override
  String get recipeCreateUrlSectionTitle => 'الاستيراد من صفحة وصفة';

  @override
  String get recipeCreateValidationNonNegative => 'أدخل صفرًا أو رقمًا موجبًا.';

  @override
  String get recipeCreateValidationNonNegativeNumber =>
      'أدخل رقمًا يساوي 0 أو أكثر.';

  @override
  String get recipeCreateValidationNonNegativeWholeNumber =>
      'أدخل عددًا صحيحًا يساوي 0 أو أكثر.';

  @override
  String get recipeCreateValidationNumber => 'أدخل رقمًا صالحًا.';

  @override
  String get recipeCreateValidationPositive => 'أدخل رقمًا أكبر من صفر.';

  @override
  String get recipeCreateValidationPositiveWholeNumber =>
      'أدخل عددًا صحيحًا أكبر من 0.';

  @override
  String get recipeCreateValidationWholeNumber => 'أدخل عددًا صحيحًا.';

  @override
  String get recipeFormDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get recipeFormDiscardBody =>
      'لديك تغييرات غير محفوظة. إذا غادرت الآن فستفقدها.';

  @override
  String get recipeFormKeepEditing => 'متابعة التعديل';

  @override
  String get recipeFormDiscard => 'تجاهل';

  @override
  String get recipeFormSaveChanges => 'حفظ التغييرات';

  @override
  String recipeFormTooLong(int max) {
    return 'استخدم $max حرفًا أو أقل.';
  }

  @override
  String get recipeFormNameHint => 'مثال: لازانيا الجدة';

  @override
  String get recipeFormInstructionsHelp =>
      'اختياري. يمكنك أيضًا إضافة خطوات التحضير بعد الحفظ.';

  @override
  String get recipeFormQuantityHint => 'مثال: 1.5 أو 1/2';

  @override
  String get recipeFormIngredientNameHint => 'مثال: طحين';

  @override
  String get recipeFormManageInstantSave =>
      'تُحفظ التغييرات على المكونات والخطوات والصور فورًا.';

  @override
  String get recipeFormReorderFailed =>
      'تعذّرت إعادة ترتيب الخطوات. حاول مرة أخرى.';

  @override
  String get recipeFormDeleteFailed => 'تعذّر الحذف. حاول مرة أخرى.';

  @override
  String get recipeFormFixErrors => 'تحقّق من الحقول المميّزة.';

  @override
  String get recipeScrapeNameLabel => 'اسم الوصفة';

  @override
  String recipeScrapeServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حصة',
      few: '$count حصص',
      two: 'حصتان',
      one: 'حصة واحدة',
    );
    return '$_temp0';
  }

  @override
  String recipeScrapePrepTime(int minutes) {
    return 'التحضير $minutes د';
  }

  @override
  String recipeScrapeCookTime(int minutes) {
    return 'الطهي $minutes د';
  }

  @override
  String recipeScrapeRemoveTag(String tag) {
    return 'إزالة الوسم $tag';
  }

  @override
  String get recipeScrapePaste => 'لصق';

  @override
  String get recipeDetailActions => 'إجراءات الوصفة';

  @override
  String get recipeDetailAdd => 'إضافة';

  @override
  String get recipeDetailAddToPlan => 'إضافة إلى خطة الوجبات';

  @override
  String get recipeDetailAddToPlanDialogDesc =>
      'جدول هذه الوصفة لتاريخ ووجبة محددين.';

  @override
  String get recipeDetailAddToPlanDialogTitle => 'إضافة إلى خطة الوجبات';

  @override
  String get recipeDetailAddToPlanError =>
      'تعذرت إضافة الوصفة إلى خطة الوجبات. حاول مرة أخرى.';

  @override
  String get recipeDetailAddToPlanSuccess => 'تمت الإضافة إلى خطة الوجبات';

  @override
  String get recipeDetailCancel => 'إلغاء';

  @override
  String get recipeDetailCarbs => 'الكربوهيدرات (غ)';

  @override
  String get recipeDetailCook => 'الطهي';

  @override
  String get recipeDetailCoverPlaceholder => 'لا توجد صورة غلاف';

  @override
  String get recipeDetailDelete => 'حذف';

  @override
  String get recipeDetailDeletedSuccess => 'تم حذف الوصفة';

  @override
  String get recipeDetailDeleteFailed => 'تعذر حذف الوصفة. حاول مرة أخرى.';

  @override
  String recipeDetailDeleteIngredientBody(String name) {
    return 'ستتم إزالة «$name» من هذه الوصفة.';
  }

  @override
  String get recipeDetailDeleteIngredientConfirm => 'حذف المكوّن';

  @override
  String recipeDetailDeleteIngredientTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String recipeDetailDeleteIngredientTooltip(String name) {
    return 'حذف $name';
  }

  @override
  String get recipeDetailDeleteRecipe => 'حذف الوصفة';

  @override
  String get recipeDetailDeleteRecipeBody =>
      'سيؤدي هذا إلى حذف الوصفة وجميع بياناتها نهائيًا. لا يمكن التراجع عن ذلك.';

  @override
  String get recipeDetailDeleteRecipeConfirm => 'حذف الوصفة';

  @override
  String get recipeDetailDeleteRecipeKeep => 'الاحتفاظ بالوصفة';

  @override
  String recipeDetailDeleteStepBody(int number) {
    return 'ستتم إزالة الخطوة $number من هذه الوصفة.';
  }

  @override
  String get recipeDetailDeleteStepConfirm => 'حذف الخطوة';

  @override
  String recipeDetailDeleteStepTitle(int number) {
    return 'حذف الخطوة $number؟';
  }

  @override
  String recipeDetailDeleteStepTooltip(int number) {
    return 'حذف الخطوة $number';
  }

  @override
  String recipeDetailDragStep(int number) {
    return 'إعادة ترتيب الخطوة $number';
  }

  @override
  String get recipeDetailEdit => 'تعديل';

  @override
  String recipeDetailEditIngredientTooltip(String name) {
    return 'تعديل $name';
  }

  @override
  String get recipeDetailEditNotes => 'تعديل الملاحظات';

  @override
  String recipeDetailEditStepTooltip(int number) {
    return 'تعديل الخطوة $number';
  }

  @override
  String get recipeDetailError => 'تعذر تحميل الوصفة.';

  @override
  String get recipeDetailFat => 'الدهون (غ)';

  @override
  String get recipeDetailFavoriteAdd => 'إضافة إلى المفضلة';

  @override
  String get recipeDetailFavoriteRemove => 'إزالة من المفضلة';

  @override
  String get recipeDetailFiber => 'الألياف (غ)';

  @override
  String get recipeDetailIngredientAvailable => 'متوفر';

  @override
  String get recipeDetailIngredientLinkFood => 'مرتبط بعنصر غذائي';

  @override
  String get recipeDetailIngredientLinkSupplies => 'مرتبط بعنصر من المستلزمات';

  @override
  String get recipeDetailIngredientMissing => 'مفقود';

  @override
  String get recipeDetailIngredientOptional => 'اختياري';

  @override
  String get recipeDetailIngredientPartial => 'متوفر جزئيًا';

  @override
  String get recipeDetailIngredients => 'المكونات';

  @override
  String get recipeDetailIngredientsEmpty => 'لا توجد مكونات بعد.';

  @override
  String get recipeDetailInstructions => 'التعليمات';

  @override
  String get recipeDetailKeep => 'إبقاء';

  @override
  String get recipeDetailLoading => 'جارٍ تحميل الوصفة…';

  @override
  String get recipeDetailMealPlanDate => 'التاريخ';

  @override
  String get recipeDetailMealPlanMeal => 'الوجبة';

  @override
  String get recipeDetailMealPlanNotes => 'ملاحظات (اختياري)';

  @override
  String get recipeDetailMealPlanNotesHint => 'مثال: استخدام بقايا الدجاج';

  @override
  String get recipeDetailNotes => 'ملاحظات ونصائح';

  @override
  String get recipeDetailNotesEmpty => 'لا توجد ملاحظات بعد.';

  @override
  String get recipeDetailNotesSaveFailed =>
      'تعذر حفظ الملاحظات. ما زالت تعديلاتك موجودة.';

  @override
  String get recipeDetailNotesSaveSuccess => 'تم حفظ الملاحظات';

  @override
  String get recipeDetailNutritionFacts => 'القيم الغذائية';

  @override
  String get recipeDetailOpenCoverPhoto => 'فتح صورة الغلاف';

  @override
  String recipeDetailOpenRelatedRecipe(String name) {
    return 'فتح الوصفة المرتبطة $name';
  }

  @override
  String recipeDetailOpenStepPhoto(int number) {
    return 'فتح صورة الخطوة $number';
  }

  @override
  String get recipeDetailPrep => 'التحضير';

  @override
  String get recipeDetailProtein => 'البروتين (غ)';

  @override
  String get recipeDetailRefreshError =>
      'تعذر تحديث بعض بيانات الوصفة. ما زالت المعلومات المحمّلة سابقًا معروضة.';

  @override
  String get recipeDetailRelatedEmpty => 'لا توجد وصفات مرتبطة بعد.';

  @override
  String get recipeDetailRelatedRecipes => 'وصفات مرتبطة';

  @override
  String get recipeDetailRetry => 'إعادة المحاولة';

  @override
  String get recipeDetailSave => 'حفظ';

  @override
  String get recipeDetailSaveNotes => 'حفظ الملاحظات';

  @override
  String get recipeDetailServings => 'الحصص';

  @override
  String get recipeDetailSodium => 'الصوديوم (ملغ)';

  @override
  String get recipeDetailSourceImported => 'مستوردة';

  @override
  String get recipeDetailSourceManual => 'يدوية';

  @override
  String get recipeDetailSourceUrl => 'من رابط';

  @override
  String get recipeDetailStatCalories => 'سعرة';

  @override
  String get recipeDetailStatCuisine => 'المطبخ';

  @override
  String get recipeDetailStatTotalTime => 'الوقت الإجمالي';

  @override
  String recipeDetailStepNumber(int number) {
    return 'الخطوة $number';
  }

  @override
  String get recipeDetailSteps => 'الخطوات';

  @override
  String get recipeDetailStepsEmpty => 'لا توجد خطوات بعد.';

  @override
  String get recipeDetailSugar => 'السكر (غ)';

  @override
  String get recipeDetailTags => 'الوسوم';

  @override
  String get recipeDetailIngredientUnitMismatch => 'الوحدة غير متطابقة';

  @override
  String get recipeDetailIngredientUnlinked => 'غير مرتبط بالمخزن';

  @override
  String recipeDetailIngredientsInStock(int available, int total) {
    return '$available من $total متوفر';
  }

  @override
  String recipeDetailItemActions(String name) {
    return 'إجراءات لـ $name';
  }

  @override
  String get recipeDetailServingsDecrease => 'حصص أقل';

  @override
  String get recipeDetailServingsIncrease => 'حصص أكثر';

  @override
  String recipeDetailServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حصة',
      many: '$count حصة',
      few: '$count حصص',
      two: 'حصتان',
      one: 'حصة واحدة',
      zero: 'لا حصص',
    );
    return '$_temp0';
  }

  @override
  String recipeDetailServingsReset(int count) {
    return 'إعادة إلى $count';
  }

  @override
  String get recipeDetailCookStart => 'ابدأ الطهي';

  @override
  String get recipeDetailCookStop => 'إنهاء الطهي';

  @override
  String get recipeDetailCookModeBanner =>
      'وضع الطهي: تبقى الشاشة مضاءة. اضغط على المكونات والخطوات لتحديدها كمنجزة.';

  @override
  String get recipeDetailCookToggleStepHint =>
      'يحدد الخطوة كمنجزة أو غير منجزة';

  @override
  String recipeDetailStepsProgress(int done, int total) {
    return 'تم إنجاز $done من $total خطوات';
  }

  @override
  String recipeDetailTimerStart(int minutes) {
    return 'بدء مؤقت لمدة $minutes دقيقة';
  }

  @override
  String get recipeDetailTimerCancel => 'إلغاء المؤقت';

  @override
  String recipeDetailTimerDone(int number) {
    return 'انتهى مؤقت الخطوة $number';
  }

  @override
  String get recipeDetailShare => 'مشاركة الوصفة';

  @override
  String recipeDetailOpenSource(String source) {
    return 'فتح المصدر: $source';
  }

  @override
  String get recipeDetailNotFoundTitle => 'الوصفة غير موجودة';

  @override
  String get recipeDetailNotFoundBody =>
      'ربما تم حذفها أو أنها تنتمي إلى مجموعة أخرى.';

  @override
  String get recipeDetailBackToRecipes => 'العودة إلى الوصفات';

  @override
  String get recipeDetailAddToListOpenList => 'فتح القائمة';

  @override
  String get recipeDetailAddToListLoadingLists => 'جارٍ تحميل قوائم التسوق…';

  @override
  String get recipeDetailAddToListListsError => 'تعذّر تحميل قوائم التسوق.';

  @override
  String recipeDetailAddToListSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اختيار $count مكون',
      many: 'تم اختيار $count مكونًا',
      few: 'تم اختيار $count مكونات',
      two: 'تم اختيار مكونين',
      one: 'تم اختيار مكون واحد',
      zero: 'لم يتم اختيار أي مكون',
    );
    return '$_temp0';
  }

  @override
  String get recipeDetailAddToListRoundingHint =>
      'تُقرَّب الكميات إلى وحدات كاملة في قائمة التسوق.';

  @override
  String get recipeDetailAddToListUnsupportedUnit =>
      'لا يمكن استخدام هذه الوحدة في قوائم التسوق';

  @override
  String get recipeEditSubtitle =>
      'حدّث تفاصيل الوصفة وأدر مكوناتها وخطواتها ومعرض صورها.';

  @override
  String get recipeEditTitle => 'تعديل الوصفة';

  @override
  String get recipeFavoriteAction => 'المفضلة';

  @override
  String get recipeGalleryAdd => 'إضافة صورة';

  @override
  String get recipeGalleryCancel => 'إلغاء';

  @override
  String get recipeGalleryCaptionHint => 'وصف الصورة (اختياري)';

  @override
  String get recipeGalleryCaptionSaveFailed =>
      'تعذر حفظ وصف الصورة. حاول مرة أخرى.';

  @override
  String get recipeGalleryConfirmDeleteBody =>
      'سيتم حذف هذه الصورة من معرض الوصفة.';

  @override
  String get recipeGalleryConfirmDeleteTitle => 'حذف الصورة؟';

  @override
  String get recipeGalleryCover => 'غلاف';

  @override
  String get recipeGalleryDelete => 'حذف الصورة';

  @override
  String get recipeGalleryDeleteFailed => 'تعذر حذف الصورة. حاول مرة أخرى.';

  @override
  String get recipeGalleryEditCaption => 'تعديل الوصف';

  @override
  String get recipeGalleryMoveEarlier => 'نقل إلى موضع أسبق';

  @override
  String get recipeGalleryMoveLater => 'نقل إلى موضع لاحق';

  @override
  String get recipeGalleryMoveNext => 'نقل الصورة إلى الأمام';

  @override
  String get recipeGalleryMovePrevious => 'نقل الصورة إلى الخلف';

  @override
  String get recipeGalleryPhotoActions => 'إجراءات الصورة';

  @override
  String recipeGalleryPhotoLabel(int number) {
    return 'صورة الوصفة $number';
  }

  @override
  String recipeGalleryPhotoSemantics(int index) {
    return 'صورة الوصفة $index';
  }

  @override
  String get recipeGalleryReorderHint =>
      'اضغط مطولاً للقائمة، استخدم الأسهم للترتيب';

  @override
  String get recipeGalleryReplaceFailed =>
      'تعذر استبدال الصورة. حاول مرة أخرى.';

  @override
  String get recipeGalleryReplaceImage => 'استبدال الصورة';

  @override
  String get recipeGalleryReplaceSuccess => 'تم استبدال الصورة';

  @override
  String get recipeGallerySave => 'حفظ';

  @override
  String get recipeGallerySetCover => 'تعيين كغلاف';

  @override
  String get recipeGallerySetCoverFailed => 'تعذر تعيين صورة الغلاف.';

  @override
  String get recipeGalleryTitle => 'المعرض';

  @override
  String get recipeGalleryUploadFailed => 'تعذر رفع الصورة. حاول مرة أخرى.';

  @override
  String get recipeGalleryUploadSuccess => 'تم رفع الصورة';

  @override
  String get recipeIngredientAdd => 'إضافة';

  @override
  String get recipeIngredientAddTitle => 'إضافة مكوّن';

  @override
  String get recipeIngredientAvailabilityAvailable => 'متوفر';

  @override
  String get recipeIngredientAvailabilityMissing => 'غير متوفر';

  @override
  String get recipeIngredientAvailabilityPartial => 'متوفر جزئيًا';

  @override
  String get recipeIngredientChangeLink => 'تغيير';

  @override
  String get recipeIngredientEditCancel => 'إلغاء';

  @override
  String get recipeIngredientEditChange => 'تغيير';

  @override
  String get recipeIngredientEditClearSearch => 'مسح البحث';

  @override
  String get recipeIngredientEditFood => 'طعام';

  @override
  String get recipeIngredientEditLinkFoodTitle => 'ربط عنصر غذائي';

  @override
  String get recipeIngredientEditLinkSuppliesTitle => 'ربط عنصر من المستلزمات';

  @override
  String get recipeIngredientEditLinkTitle => 'الربط بالمخزون';

  @override
  String get recipeIngredientEditName => 'الاسم';

  @override
  String get recipeIngredientEditNoItemSelected => 'لم يتم تحديد عنصر';

  @override
  String get recipeIngredientEditNoMatches => 'لم يتم العثور على عناصر مطابقة.';

  @override
  String get recipeIngredientEditNone => 'بدون';

  @override
  String get recipeIngredientEditOptional => 'اختياري';

  @override
  String get recipeIngredientEditPick => 'اختيار';

  @override
  String get recipeIngredientEditQuantity => 'الكمية';

  @override
  String get recipeIngredientEditQuantityInvalid => 'أدخل كمية أكبر من 0.';

  @override
  String get recipeIngredientEditSaveAndAddAnother => 'حفظ وإضافة آخر';

  @override
  String get recipeIngredientEditSaveFailed =>
      'تعذر حفظ المكوّن. حاول مرة أخرى.';

  @override
  String get recipeIngredientEditSearchFailed => 'تعذر البحث في عناصر المخزون.';

  @override
  String get recipeIngredientEditSearchFoodHint => 'ابحث في المواد الغذائية…';

  @override
  String get recipeIngredientEditSearchPrompt =>
      'أدخل اسمًا للبحث في عناصر المخزون.';

  @override
  String get recipeIngredientEditSearchSuppliesHint => 'ابحث في المستلزمات…';

  @override
  String get recipeIngredientEditSupplies => 'مستلزمات';

  @override
  String get recipeIngredientEditTitle => 'تعديل المكوّن';

  @override
  String get recipeIngredientEditTitleAdd => 'إضافة مكوّن';

  @override
  String get recipeIngredientEditTitleEdit => 'تعديل المكوّن';

  @override
  String get recipeIngredientEditUnit => 'الوحدة';

  @override
  String get recipeIngredientEditUnlink => 'إلغاء الربط';

  @override
  String get recipeIngredientEditUnlinkedHelp =>
      'غير مرتبط. ستوضح جاهزية الوصفة أن الربط مطلوب.';

  @override
  String get recipeIngredientLinkFoodTitle => 'ربط عنصر غذائي';

  @override
  String get recipeIngredientLinkNoMatches => 'لا توجد عناصر مطابقة.';

  @override
  String get recipeIngredientLinkSearchFailed =>
      'تعذر البحث في عناصر المخزون. حاول مرة أخرى.';

  @override
  String get recipeIngredientLinkSearching => 'جارٍ البحث في العناصر';

  @override
  String get recipeIngredientLinkSearchPrompt => 'ابحث باسم العنصر.';

  @override
  String get recipeIngredientLinkSuppliesTitle => 'ربط عنصر من المستلزمات';

  @override
  String get recipeIngredientLinkTitle => 'الربط بالمخزون';

  @override
  String get recipeIngredientNameLabel => 'الاسم';

  @override
  String get recipeIngredientNameRequired => 'أدخل اسم المكوّن.';

  @override
  String get recipeIngredientNoLinkedItem => 'لم يتم اختيار عنصر';

  @override
  String get recipeIngredientPickLink => 'اختيار';

  @override
  String get recipeIngredientQuantityInvalid => 'أدخل صفرًا أو رقمًا موجبًا.';

  @override
  String get recipeIngredientQuantityLabel => 'الكمية';

  @override
  String get recipeIngredientSave => 'حفظ';

  @override
  String get recipeIngredientSaveFailed => 'تعذر حفظ المكوّن. حاول مرة أخرى.';

  @override
  String get recipeIngredientSearchFoodHint => 'البحث في المواد الغذائية…';

  @override
  String get recipeIngredientSearchSuppliesHint => 'البحث في المستلزمات…';

  @override
  String recipeIngredientsShort(int n) {
    return '$n عناصر';
  }

  @override
  String get recipeIngredientsTitle => 'المكونات';

  @override
  String get recipeIngredientUnitLabel => 'الوحدة';

  @override
  String get recipeIngredientUnlinkedHelp =>
      'هذا المكوّن غير مرتبط بالمخزون، لذلك قد تتطلب الجاهزية مراجعة يدوية.';

  @override
  String get recipeLinksAdd => 'إضافة رابط';

  @override
  String get recipeLinksClearSearch => 'مسح البحث';

  @override
  String get recipeLinksEmpty => 'لا توجد وصفات';

  @override
  String get recipeLinksLinkError => 'تعذر ربط هذه الوصفة. حاول مرة أخرى.';

  @override
  String get recipeLinksPickerSearchHint => 'بحث عن وصفات…';

  @override
  String get recipeLinksPickerTitle => 'ربط وصفة أخرى';

  @override
  String get recipeLinksSearchError => 'تعذر البحث في الوصفات. حاول مرة أخرى.';

  @override
  String get recipeLinksSearching => 'جارٍ البحث في الوصفات';

  @override
  String get recipeLinksSearchPrompt => 'ابحث باسم الوصفة لإضافة رابط.';

  @override
  String get recipeLinksUnlink => 'إلغاء الربط';

  @override
  String get recipeListClearSearch => 'مسح البحث';

  @override
  String get recipeListEmpty => 'لا توجد وصفات بعد';

  @override
  String get recipeListEmptyBody => 'أضف أول وصفة لك للبدء.';

  @override
  String get recipeListEmptyCta => 'إضافة وصفة';

  @override
  String get recipeListFilterApply => 'تطبيق';

  @override
  String get recipeListFilterApplyFailed =>
      'تعذّر تطبيق عوامل التصفية. حاول مجدداً.';

  @override
  String get recipeListFilterApplying => 'جارٍ التطبيق…';

  @override
  String get recipeListFilterCategoriesFailed => 'تعذّر تحميل الفئات.';

  @override
  String get recipeListFilterCategoriesLoading => 'جارٍ تحميل الفئات…';

  @override
  String get recipeListFilterCategory => 'الفئة';

  @override
  String get recipeListFilterCategoryAll => 'جميع الفئات';

  @override
  String get recipeListFilterClose => 'إغلاق عوامل التصفية';

  @override
  String get recipeListFilteredEmpty => 'لا توجد نتائج مطابقة';

  @override
  String get recipeListFilteredEmptyBody =>
      'جرّب تغيير البحث أو عوامل التصفية.';

  @override
  String get recipeListFilteredEmptyCta => 'مسح البحث وعوامل التصفية';

  @override
  String get recipeListFilterFavorites => 'المفضلة فقط';

  @override
  String get recipeListFilterReadiness => 'الجاهزية';

  @override
  String get recipeListFilterReadinessAll => 'جميع مستويات الجاهزية';

  @override
  String get recipeListFilterReset => 'إعادة تعيين';

  @override
  String get recipeListFilterSort => 'ترتيب';

  @override
  String get recipeListFilterSortRecent => 'الأحدث';

  @override
  String get recipeListFilterSortStocked => 'الأكثر توفرًا';

  @override
  String get recipeListFilterTagsEmpty => 'لا توجد وسوم متاحة.';

  @override
  String get recipeListFilterTagsFailed => 'تعذّر تحميل الوسوم.';

  @override
  String get recipeListFilterTagsLoading => 'جارٍ تحميل الوسوم…';

  @override
  String get recipeListFilterTitle => 'تصفية الوصفات';

  @override
  String get recipeListFilterTooltip => 'تصفية';

  @override
  String get recipeListLoadFailed =>
      'تعذّر تحميل الوصفات. تحقق من اتصالك وحاول مجدداً.';

  @override
  String get recipeListLoading => 'جارٍ تحميل الوصفات…';

  @override
  String get recipeListMealPlanTooltip => 'فتح خطة الوجبات';

  @override
  String get recipeListQueryFailed => 'تعذّر تحديث البحث أو عوامل التصفية.';

  @override
  String get recipeListRefreshFailed =>
      'تعذّر تحديث الوصفات. لا تزال النتائج السابقة معروضة.';

  @override
  String get recipeListRefreshing => 'جارٍ تحديث الوصفات…';

  @override
  String recipeListResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وصفة',
      one: 'وصفة واحدة',
      zero: 'لا توجد وصفات',
    );
    return '$_temp0';
  }

  @override
  String get recipeListSearchHint => 'البحث عن وصفات…';

  @override
  String get recipeListSubtitle => 'ابحث عن وصفة، خطط مسبقًا، وابدأ الطهي.';

  @override
  String get recipeListTagsTooltip => 'إدارة وسوم الوصفات';

  @override
  String get recipeListTitle => 'الوصفات';

  @override
  String get recipeListViewGrid => 'عرض شبكي';

  @override
  String get recipeListViewList => 'عرض قائمة';

  @override
  String get recipeListFilterAll => 'الكل';

  @override
  String get recipeListMissingFew => 'ينقصها بعض الأشياء';

  @override
  String recipeListMissingCount(int count) {
    return 'ينقص $count';
  }

  @override
  String get recipeListAddToList => 'أضف إلى القائمة';

  @override
  String get recipeListFoodPhoto => 'صورة الطبق';

  @override
  String get recipeDetailTickOff => 'التأشير أثناء الطهي';

  @override
  String recipeDetailMissingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ينقصك $count شيء',
      many: 'ينقصك $count شيئًا',
      few: 'ينقصك $count أشياء',
      two: 'ينقصك شيئان',
      one: 'ينقصك شيء واحد',
    );
    return '$_temp0';
  }

  @override
  String get recipeDetailHaveEverything => 'لديك كل شيء';

  @override
  String get recipeDetailHaveEverythingSub => 'كل المكونات موجودة في المؤن';

  @override
  String get recipeDetailInPantry => 'في المؤن';

  @override
  String get recipeDetailNotAtHome => 'غير موجود في المنزل';

  @override
  String get recipeDetailCookingFor => 'الطهي لـ';

  @override
  String recipeDetailPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص',
      many: '$count شخصًا',
      few: '$count أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
    );
    return '$_temp0';
  }

  @override
  String get cookStop => 'إيقاف';

  @override
  String get cookNextStep => 'الخطوة التالية';

  @override
  String get cookFinished => 'انتهيت';

  @override
  String get cookEnjoyMeal => 'بالهناء والشفاء';

  @override
  String cookStartTimer(int minutes) {
    return 'ابدأ مؤقت $minutes دقيقة';
  }

  @override
  String cookProgress(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String recipeMinutesShort(int n) {
    return '$n د';
  }

  @override
  String recipeMissingLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر مفقود',
      one: 'عنصر واحد مفقود',
      zero: 'لا يوجد مفقود',
    );
    return '$_temp0';
  }

  @override
  String get recipePhotosTitle => 'الصور';

  @override
  String recipeReadinessBadgeText(int availableCount, int requiredCount) {
    return 'الجاهزية: يتوفر $availableCount من أصل $requiredCount من المكونات';
  }

  @override
  String get recipeReadinessMissing => 'مكونات مفقودة';

  @override
  String get recipeReadinessNeedsLinking => 'يحتاج ربطاً';

  @override
  String get recipeReadinessPartial => 'جاهز جزئياً';

  @override
  String get recipeReadinessReady => 'جاهز للطهي';

  @override
  String get recipesCategoriesTitle => 'فئات الوصفات';

  @override
  String get recipeScrapePartialWarning => 'سحب جزئي — راجع بعناية';

  @override
  String get recipeScrapeSaveButton => 'حفظ الوصفة';

  @override
  String recipeServingsShort(int n) {
    return '$n حصة';
  }

  @override
  String get recipesModule => 'الوصفات';

  @override
  String get recipesNew => 'وصفة جديدة';

  @override
  String get recipeSourceImport => 'مستورد';

  @override
  String get recipeSourceManual => 'يدوي';

  @override
  String get recipeSourceUrl => 'من URL';

  @override
  String get recipesTagsTitle => 'وسوم الوصفات';

  @override
  String get recipeStepAdd => 'إضافة';

  @override
  String get recipeStepAddSubStep => 'إضافة خطوة فرعية';

  @override
  String get recipeStepAddTitle => 'إضافة خطوة';

  @override
  String get recipeStepDurationInvalid => 'أدخل صفرًا أو عددًا صحيحًا موجبًا.';

  @override
  String get recipeStepDurationLabel => 'المدة (بالدقائق)';

  @override
  String get recipeStepEditCancel => 'إلغاء';

  @override
  String get recipeStepEditDuration => 'المدة (بالدقائق)';

  @override
  String get recipeStepEditInstructions => 'التعليمات أو الخطوات الفرعية';

  @override
  String get recipeStepEditNoPhoto => 'لا توجد صورة مرفقة بالخطوة.';

  @override
  String get recipeStepEditPhotoAttached => 'توجد صورة مرفقة بالخطوة.';

  @override
  String get recipeStepEditPhotoUploaded => 'تم رفع صورة الخطوة.';

  @override
  String get recipeStepEditPhotoUploadFailed => 'تعذر رفع صورة الخطوة.';

  @override
  String get recipeStepEditProvideInstructions =>
      'أضف تعليمات أو خطوة فرعية واحدة على الأقل.';

  @override
  String get recipeStepEditRemoveSubStep => 'إزالة الخطوة الفرعية';

  @override
  String get recipeStepEditSaveAndAddAnother => 'حفظ وإضافة أخرى';

  @override
  String get recipeStepEditSaveFailed => 'تعذر حفظ الخطوة. حاول مرة أخرى.';

  @override
  String get recipeStepEditSubSteps => 'الخطوات الفرعية';

  @override
  String get recipeStepEditSubStepsEmpty => 'لم تتم إضافة خطوات فرعية.';

  @override
  String get recipeStepEditTitle => 'تعديل الخطوة';

  @override
  String get recipeStepEditTitleAdd => 'إضافة خطوة';

  @override
  String get recipeStepEditTitleEdit => 'تعديل الخطوة';

  @override
  String get recipeStepEditTitleOptional => 'العنوان (اختياري)';

  @override
  String get recipeStepInstructionsHelp =>
      'اختياري عند إضافة خطوة فرعية واحدة على الأقل.';

  @override
  String get recipeStepInstructionsLabel => 'التعليمات';

  @override
  String get recipeStepPhotoAttached => 'توجد صورة مرفقة بهذه الخطوة.';

  @override
  String get recipeStepPhotoUploadFailed =>
      'تعذر رفع صورة الخطوة. حاول مرة أخرى.';

  @override
  String get recipeStepPhotoUploadSuccess => 'تم رفع صورة الخطوة';

  @override
  String recipeStepRemoveSubStep(int number) {
    return 'إزالة الخطوة الفرعية $number';
  }

  @override
  String get recipeStepSave => 'حفظ';

  @override
  String get recipeStepSaveFailed => 'تعذر حفظ الخطوة. حاول مرة أخرى.';

  @override
  String recipeStepsShort(int n) {
    return '$n خطوات';
  }

  @override
  String get recipeStepsTitle => 'الخطوات';

  @override
  String get recipeStepSubStepHint => 'نص الخطوة الفرعية';

  @override
  String recipeStepSubStepNumber(int number) {
    return 'الخطوة الفرعية $number';
  }

  @override
  String get recipeStepSubStepsTitle => 'الخطوات الفرعية';

  @override
  String get recipeStepTitleLabel => 'العنوان (اختياري)';

  @override
  String get recipeStepUploadPhoto => 'رفع صورة';

  @override
  String get recipesTitle => 'الوصفات';

  @override
  String get recipeTagsAdd => 'Tag hinzufügen';

  @override
  String recipeTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tags',
      one: '1 Tag',
      zero: 'Keine Tags',
    );
    return '$_temp0';
  }

  @override
  String get recipeTagsCreateAction => 'Erstellen';

  @override
  String recipeTagsCreated(String name) {
    return '„$name“ wurde erstellt.';
  }

  @override
  String get recipeTagsCreateError =>
      'Das Tag konnte nicht erstellt werden. Versuche es erneut.';

  @override
  String get recipeTagsDelete => 'Löschen';

  @override
  String recipeTagsDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dieses Tag wird aus $count Rezepten entfernt. Die Rezepte werden nicht gelöscht.',
      one:
          'Dieses Tag wird aus 1 Rezept entfernt. Das Rezept wird nicht gelöscht.',
      zero:
          'Dieses Tag wird von keinem Rezept verwendet. Das Löschen kann nicht rückgängig gemacht werden.',
    );
    return '$_temp0';
  }

  @override
  String get recipeTagsDeleteConfirm => 'Tag löschen';

  @override
  String recipeTagsDeleted(String name) {
    return '„$name“ wurde gelöscht.';
  }

  @override
  String get recipeTagsDeleteError =>
      'Das Tag konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get recipeTagsDeleteKeep => 'Tag behalten';

  @override
  String recipeTagsDeleteTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get recipeTagsDescription =>
      'Erstelle und verwalte Tags, um Rezepte zu ordnen und schneller zu finden.';

  @override
  String get recipeTagsEditHelper =>
      'Die Namensänderung wird überall übernommen, wo dieses Tag verwendet wird.';

  @override
  String get recipeTagsEditTitle => 'Tag umbenennen';

  @override
  String get recipeTagsEmptyBody =>
      'Füge ein Tag hinzu, um deine Rezepte zu organisieren.';

  @override
  String get recipeTagsEmptyTitle => 'Keine Rezept-Tags';

  @override
  String get recipeTagsListHeading => 'Deine Tags';

  @override
  String get recipeTagsLoadError =>
      'Rezept-Tags konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get recipeTagsLoading => 'Rezept-Tags werden geladen…';

  @override
  String recipeTagsMoreActions(String name) {
    return 'Weitere Aktionen für $name';
  }

  @override
  String get recipeTagsNameHint => 'Zum Beispiel: Unter der Woche';

  @override
  String get recipeTagsNameLabel => 'Tag-Name';

  @override
  String get recipeTagsNameRequired => 'Gib einen Tag-Namen ein.';

  @override
  String get recipeTagsNewHelper =>
      'Verwende einen kurzen, eindeutigen Namen, der in Rezeptfiltern verständlich ist.';

  @override
  String get recipeTagsNewTitle => 'Neues Tag';

  @override
  String recipeTagsRecipeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Rezepten verwendet',
      one: 'In 1 Rezept verwendet',
      zero: 'In keinem Rezept verwendet',
    );
    return '$_temp0';
  }

  @override
  String get recipeTagsRename => 'Umbenennen';

  @override
  String recipeTagsRenamed(String name) {
    return 'In „$name“ umbenannt.';
  }

  @override
  String get recipeTagsRenameError =>
      'Das Tag konnte nicht umbenannt werden. Versuche es erneut.';

  @override
  String get recipeTagsSaveAction => 'Speichern';

  @override
  String recipeTagsUpdatingSemantics(String name) {
    return '$name wird aktualisiert';
  }

  @override
  String get recoveryCodeLabel => 'رمز الاسترداد';

  @override
  String get registerBackendError =>
      'تعذر على هومي إنشاء الحساب. راجع الحقول المميزة وحاول مرة أخرى.';

  @override
  String get registerBody => 'قم بإعداد الوصول إلى خادم جرد المنزل الخاص بك.';

  @override
  String get registerConfirmPasswordRequired => 'يرجى تأكيد كلمة المرور';

  @override
  String get registerEmailInvalid => 'أدخل عنوان بريد إلكتروني صالح';

  @override
  String get registerEmailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get registerHeading => 'أنشئ حساب هومي الخاص بك';

  @override
  String get registerLoading => 'جارٍ إنشاء الحساب...';

  @override
  String get registerNameRequired => 'الاسم مطلوب';

  @override
  String get registerPasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get registerPasswordRequired => 'كلمة المرور مطلوبة';

  @override
  String get registerSuccess => 'تم إنشاء الحساب. سجّل الدخول للمتابعة.';

  @override
  String get registerTermsLabel => 'أوافق على شروط الخدمة';

  @override
  String get registerTermsPrefix => 'أوافق على ';

  @override
  String get registerTermsRequired => 'يجب قبول شروط الخدمة للمتابعة';

  @override
  String get replaceLabelBrandingHint =>
      'استبدل الملصق الحالي لتحديث علامته التجارية.';

  @override
  String get reportGenerateRequiresConnection =>
      'لا يمكن إنشاء تقرير جديد أثناء غياب الاتصال. أعد الاتصال وحاول مرة أخرى.';

  @override
  String get reportsBomDescription =>
      'نزّل ملف CSV بجميع عناصرك مع معرّفات الأصول والمواقع والكميات والأسعار والأرقام التسلسلية وأرقام الطرازات.';

  @override
  String get reportsBomDownload => 'تنزيل CSV';

  @override
  String get reportsBomDownloading => 'جارٍ التنزيل…';

  @override
  String get reportsBomTitle => 'قائمة المواد';

  @override
  String get reportsInsuranceAddFilter => 'إضافة';

  @override
  String get reportsInsuranceDescription =>
      'أنشئ ملف PDF بعناصرك وقيمتها المؤمَّن عليها لشركة التأمين. يشمل الموقع مواقعه الفرعية أيضًا. اترك عوامل التصفية فارغة لتضمين كل شيء.';

  @override
  String get reportsInsuranceGenerate => 'إنشاء التقرير';

  @override
  String get reportsInsuranceGenerating => 'جارٍ الإنشاء…';

  @override
  String get reportsInsuranceInsuredOnlyLabel => 'العناصر المؤمنة فقط';

  @override
  String get reportsInsuranceLocationsLabel => 'المواقع';

  @override
  String get reportsInsuranceRetry => 'أعد المحاولة';

  @override
  String get reportsInsuranceTagsLabel => 'العلامات';

  @override
  String get reportsInsuranceTitle => 'تقرير التأمين';

  @override
  String get reportsLabelColumnsLabel => 'الأعمدة';

  @override
  String get reportsLabelDescription =>
      'أنشئ ملف PDF جاهزًا للطباعة يضم ملصقات رموز QR لنطاق من معرّفات الأصول.';

  @override
  String get reportsLabelFromId => 'من المعرّف';

  @override
  String get reportsLabelGenerate => 'إنشاء الملصقات';

  @override
  String get reportsLabelGenerating => 'جارٍ الإنشاء…';

  @override
  String get reportsLabelTitle => 'ورقة الملصقات';

  @override
  String get reportsLabelToId => 'إلى المعرّف';

  @override
  String reportsLabelValidationMaxRange(int max) {
    return 'بحد أقصى $max ملصق في المرة الواحدة';
  }

  @override
  String get reportsLabelValidationRange => 'يجب أن يكون ≥ من المعرّف';

  @override
  String get reportsLabelValidationRequired => 'مطلوب';

  @override
  String get reportsModule => 'التقارير';

  @override
  String get reportsTitle => 'التقارير';

  @override
  String get requiredConfirmPasswordError => 'أكّد كلمة مرورك الجديدة.';

  @override
  String get requiredCurrentPasswordError => 'أدخل كلمة مرورك الحالية.';

  @override
  String get requiredDisplayNameError => 'أدخل اسمًا معروضًا قبل الحفظ.';

  @override
  String get requiredEmailError => 'أدخل عنوان بريد إلكتروني.';

  @override
  String get requiredNewPasswordError => 'أدخل كلمة مرور جديدة.';

  @override
  String get requiresConnectionBody =>
      'هذه المنطقة تحتاج إلى اتصال بالإنترنت لتحميل بيانات حديثة من الخادم.';

  @override
  String get requiresConnectionRetry => 'إعادة المحاولة';

  @override
  String get requiresConnectionTitle => 'يلزم اتصال بالإنترنت';

  @override
  String get resetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get returnToDashboard => 'العودة إلى لوحة التحكم';

  @override
  String get roleCreate => 'إنشاء';

  @override
  String get roleCreateTitle => 'إنشاء دور';

  @override
  String get roleDescription => 'الوصف';

  @override
  String get roleEditTitle => 'تعديل الدور';

  @override
  String get roleName => 'اسم الدور';

  @override
  String get rolePermissions => 'الصلاحيات';

  @override
  String get roleSave => 'حفظ';

  @override
  String get roleNameRequired => 'أدخل اسم الدور.';

  @override
  String get rolesEmpty => 'لا توجد أدوار مخصصة بعد.';

  @override
  String get rolesEmptyHint =>
      'أنشئ دورًا مخصصًا لتحديد ما يمكن للأعضاء فعله بدقة.';

  @override
  String get rolesLoadError =>
      'تعذّر تحميل الأدوار. اسحب إلى الأسفل لإعادة المحاولة.';

  @override
  String get rolesManagePermissionHint => 'يمكن للمسؤولين فقط إدارة الأدوار.';

  @override
  String get rolesReadOnlyHint =>
      'أدوار النظام للقراءة فقط. أنشئ دورًا مخصصًا لتحديد ما يمكن للأعضاء فعله بدقة.';

  @override
  String get rolesTile => 'الأدوار';

  @override
  String get rolesTitle => 'الأدوار';

  @override
  String get routeOpenError => 'تعذر على هومي فتح هذا المسار الآن.';

  @override
  String get safeAsyncBoundaryErrorSubtitle => 'اسحب للأسفل لإعادة المحاولة.';

  @override
  String get safeAsyncBoundaryErrorTitle => 'تعذّر تحميل هذا القسم';

  @override
  String get save => 'حفظ';

  @override
  String get saveAsTemplateError =>
      'تعذر على هومي حفظ هذا القالب. حاول مرة أخرى.';

  @override
  String get saveAsTemplateMenuLabel => 'حفظ كقالب';

  @override
  String get saveAsTemplateRetry => 'إعادة المحاولة';

  @override
  String get saveAsTemplateSuccess => 'تم حفظ القالب.';

  @override
  String get saveItemChanges => 'حفظ تغييرات العنصر';

  @override
  String get saveItemToUploadMedia =>
      'احفظ العنصر لرفع الوسائط الموجودة في الانتظار.';

  @override
  String get saveProfileChanges => 'حفظ التغييرات';

  @override
  String get scan => 'المسح';

  @override
  String get scanAddItemButton => 'إضافة عنصر';

  @override
  String get scanBarcode => 'مسح الباركود';

  @override
  String get scanInstruction => 'وجّه الكاميرا إلى رمز QR أو باركود';

  @override
  String get scannerManualEntryHint => 'أدخل رمز باركود أو QR';

  @override
  String get scannerManualEntrySubmit => 'بحث';

  @override
  String get scannerPlaceholderBody =>
      'سيظهر مسح الباركود ورموز QR هنا بعد مرحلة الماسح.';

  @override
  String get scannerPlaceholderTitle => 'الماسح قريبًا';

  @override
  String get scanNotFoundBody =>
      'تعذر على هومي مطابقة هذا الرمز مع عنصر موجود.';

  @override
  String get scanNotFoundScannedCodeLabel => 'الرمز الممسوح';

  @override
  String get scanNotFoundTitle => 'العنصر غير موجود';

  @override
  String get scanTitle => 'المسح';

  @override
  String get scanUnknownCode => 'رمز غير معروف - ليس عنصرًا من هومي';

  @override
  String get search => 'بحث';

  @override
  String get securityActiveSessions => 'الجلسات النشطة';

  @override
  String get securityAuthenticatorApp => 'تطبيق المصادقة';

  @override
  String get securityStatusOn => 'مفعّل';

  @override
  String get securityStatusOff => 'متوقف';

  @override
  String get securityDangerZone => 'منطقة الخطر';

  @override
  String securityDaysAgo(int days) {
    return 'قبل $days يوم';
  }

  @override
  String get securityDeleteAccount => 'حذف الحساب';

  @override
  String get securityDeleteAccountBody =>
      'حذف حسابك وجميع البيانات المرتبطة به نهائيًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get securityDeleteAccountConfirm => 'حذف الحساب';

  @override
  String get securityDeleteAccountConfirmHint => 'your@email.com';

  @override
  String get securityDeleteAccountConfirmLabel =>
      'اكتب عنوان بريدك الإلكتروني للتأكيد:';

  @override
  String get securityDeleteAccountTitle => 'حذف الحساب؟';

  @override
  String get securityFailedToLoadEvents => 'تعذّر تحميل الأحداث';

  @override
  String get securityFailedToLoadSessions => 'تعذّر تحميل الجلسات';

  @override
  String securityHoursAgo(int hours) {
    return 'قبل $hours ساعة';
  }

  @override
  String get securityLinkedAccountsAdd => 'إضافة حساب';

  @override
  String get securityLinkedAccountsNone => 'لا توجد حسابات مرتبطة';

  @override
  String get securityLinkedAccountsSection => 'الحسابات المرتبطة';

  @override
  String get securityLinkedAccountsUnlink => 'إلغاء الربط';

  @override
  String get securityLinkedAccountsUnlinkBody =>
      'هل أنت متأكد أنك تريد إلغاء ربط هذا الحساب؟';

  @override
  String get securityLinkedAccountsUnlinkTitle => 'إلغاء ربط الحساب';

  @override
  String get securityLoadError => 'فشل تحميل إعدادات الأمان.';

  @override
  String get securityLoadRetry => 'إعادة المحاولة';

  @override
  String get securityManagePasskeys => 'إدارة مفاتيح المرور';

  @override
  String get securityManagePasskeysComingSoon =>
      'تتطلب إدارة مفاتيح المرور الفردية سرد بيانات الاعتماد — الدعم الكامل قادم في إصدار مستقبلي.';

  @override
  String securityMinutesAgo(int minutes) {
    return 'قبل $minutes دقيقة';
  }

  @override
  String get securityNoActiveSessions => 'لم يتم العثور على جلسات نشطة.';

  @override
  String get securityNoPasskeys => 'لا توجد مفاتيح مرور مسجّلة.';

  @override
  String get securityNoRecentEvents => 'لا توجد أحداث أمان حديثة.';

  @override
  String securityPasskeysRegistered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك $count مفتاح مرور مسجّل.',
      many: 'لديك $count مفتاح مرور مسجّلًا.',
      few: 'لديك $count مفاتيح مرور مسجّلة.',
      two: 'لديك مفتاحا مرور مسجّلان.',
      one: 'لديك مفتاح مرور واحد مسجّل.',
      zero: 'لا توجد مفاتيح مرور مسجّلة.',
    );
    return '$_temp0';
  }

  @override
  String get securityPasskeyTitle => 'مفتاح المرور / WebAuthn';

  @override
  String get securityRecentEvents => 'أحداث الأمان الأخيرة';

  @override
  String get securityRegisterPasskey => 'تسجيل مفتاح مرور';

  @override
  String get securityRegisterPasskeyComingSoon =>
      'يتطلب تسجيل مفتاح المرور القياسات الحيوية للجهاز — الدعم الكامل قادم في إصدار مستقبلي.';

  @override
  String get securityRemoveAuthenticator => 'إزالة تطبيق المصادقة';

  @override
  String get securityRevoke => 'إلغاء';

  @override
  String securitySessionExpires(String date) {
    return 'تنتهي في $date';
  }

  @override
  String get securityThisDevice => 'هذا الجهاز';

  @override
  String get securityTitle => 'الأمان';

  @override
  String get securityTotpCopyAll => 'نسخ الكل';

  @override
  String get securityTotpCopyCode => 'نسخ الرمز';

  @override
  String get securityTotpDisable => 'تعطيل المصادقة الثنائية';

  @override
  String get securityTotpDisabledBody =>
      'المصادقة الثنائية غير مفعّلة. أضف طبقة حماية إضافية لحسابك.';

  @override
  String get securityTotpEnable => 'إدخال الرمز';

  @override
  String get securityTotpEnabled => 'المصادقة الثنائية مفعّلة';

  @override
  String get securityTotpEnterCode =>
      'أدخل الرمز المكوّن من 6 أرقام من تطبيق المصادقة للتحقق من الإعداد.';

  @override
  String securityTotpRecoveryCodesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رمز استرداد متبقٍ',
      many: '$count رمز استرداد متبقيًا',
      few: '$count رموز استرداد متبقية',
      two: 'رمزا استرداد متبقيان',
      one: 'رمز استرداد واحد متبقٍ',
      zero: 'لا توجد رموز استرداد متبقية',
    );
    return '$_temp0';
  }

  @override
  String get securityTotpRecoveryCodesTitle => 'رموز الاسترداد';

  @override
  String get securityTotpRegenerate => 'إعادة إنشاء رموز الاسترداد';

  @override
  String get securityTotpScan =>
      'امسح رمز QR هذا بتطبيق المصادقة أو أدخل المفتاح السري يدويًا.';

  @override
  String get securityTotpSection => 'المصادقة الثنائية';

  @override
  String get securityTotpSetup => 'تفعيل المصادقة الثنائية';

  @override
  String get securityUnknownDevice => 'جهاز غير معروف';

  @override
  String get securityWebAuthnComingSoon => 'تسجيل WebAuthn قريبًا';

  @override
  String securityWebAuthnCount(Object count) {
    return '$count مفاتيح مسجّلة';
  }

  @override
  String get securityWebAuthnSection => 'مفاتيح الأمان (WebAuthn)';

  @override
  String get semanticsAddSpoolMaterial => 'إضافة مادة البكرة';

  @override
  String get semanticsBarChart => 'مخطط شريطي';

  @override
  String get semanticsDonutChart => 'مخطط دائري';

  @override
  String get semanticsLineChart => 'مخطط خطي';

  @override
  String get semanticsOpenActiveShoppingList => 'فتح قائمة التسوق النشطة';

  @override
  String get semanticsOpenCalendarEvent => 'فتح حدث التقويم';

  @override
  String get semanticsOpenMaintenanceEntry => 'فتح سجل الصيانة';

  @override
  String get semanticsOpenRecentItem => 'فتح العنصر الأخير';

  @override
  String get semanticsOpenShoppingItem => 'فتح عنصر التسوق';

  @override
  String get semanticsOpenShoppingTemplate => 'فتح قالب التسوق';

  @override
  String get semanticsOpenStatCard => 'فتح بطاقة الإحصائية';

  @override
  String get semanticsOpenSubscription => 'فتح الاشتراك';

  @override
  String get semanticsPauseSubscription => 'إيقاف الاشتراك مؤقتاً';

  @override
  String get semanticsSelectTag => 'اختر الوسم';

  @override
  String get semanticsSwitchCollection => 'تبديل المجموعة';

  @override
  String get serverNotReachable => 'الخادم غير متاح';

  @override
  String get serverUrl => 'رابط الخادم';

  @override
  String get serverUrlHelper =>
      'استخدم رابط هومي السحابي أو رابط خادمك المستضاف ذاتيًا.';

  @override
  String get serverUrlInvalidFormat =>
      'يجب أن يبدأ الرابط بـ http:// أو https://';

  @override
  String get serverUrlSaved => 'تم حفظ عنوان الخادم.';

  @override
  String get serverUrlStubCaption =>
      'يتطلب خطة استضافة ذاتية. قم بالترقية لتهيئة خادم مخصص.';

  @override
  String get sessionLoading => 'جارٍ التحقق من جلسة هومي الخاصة بك...';

  @override
  String get setPrimaryPhotoTooltip => 'تعيين كصورة أساسية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get settingsActionError => 'تعذّر إكمال الإجراء. حاول مرة أخرى.';

  @override
  String get settingsMenuModules => 'الوحدات';

  @override
  String get settingsMenuNotificationChannels => 'قنوات الإشعارات';

  @override
  String get settingsMenuNotificationLog => 'سجل الإشعارات';

  @override
  String get settingsModulesRetry => 'إعادة المحاولة';

  @override
  String get settingsModulesSaveFailed => 'تعذّر الحفظ. اسحب لإعادة المحاولة.';

  @override
  String get settingsModulesSaveSuccess => 'تم الحفظ';

  @override
  String get settingsModulesSubtitle =>
      'فعّل الوحدات أو عطّلها. الوحدات الأساسية مفعّلة دائمًا.';

  @override
  String get settingsModulesTitle => 'الوحدات';

  @override
  String get modulesYourAppsTitle => 'تطبيقاتك';

  @override
  String get modulesYourAppsSubtitle =>
      'فعّل ما تحتاجه فقط. يمكنك التغيير في أي وقت.';

  @override
  String modulesTurnedOn(String name) {
    return 'تم تفعيل $name';
  }

  @override
  String modulesTurnedOff(String name) {
    return 'تم إيقاف $name';
  }

  @override
  String get settingsPlaceholderBody =>
      'ستظهر إعدادات التطبيق وتفضيلات الحساب هنا بعد مرحلة الإعدادات.';

  @override
  String get settingsPlaceholderTitle => 'الإعدادات قريبًا';

  @override
  String get settingsSectionAccessControl => 'التحكم في الوصول';

  @override
  String get settingsSectionAccount => 'الحساب';

  @override
  String get settingsSectionAppearance => 'المظهر';

  @override
  String get settingsSectionCollection => 'المجموعة';

  @override
  String get settingsSectionData => 'البيانات';

  @override
  String get settingsSectionNotifications => 'الإشعارات';

  @override
  String get settingsSectionServer => 'الخادم';

  @override
  String settingsStorageUsed(String used) {
    return 'المساحة المستخدمة: $used ميغابايت';
  }

  @override
  String settingsStorageUsage(String used, String limit) {
    return 'التخزين: $used ميغابايت / $limit ميغابايت';
  }

  @override
  String get settingsSubtitle => 'تكوين حسابك، والمجموعة، وتفضيلات التطبيق.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get languageGerman => 'الألمانية';

  @override
  String get settingUpHoomi => 'جاري إعداد هومي...';

  @override
  String get setupCompleteBody =>
      'تم إعداد أساس التطبيق. ستظهر ميزات المخزون عند إضافتها.';

  @override
  String get setupCompleteTitle => 'هومي جاهز';

  @override
  String get setupScreenError =>
      'تعذر على هومي تحميل شاشة الإعداد. حاول مرة أخرى.';

  @override
  String get setupStatusAction => 'تحقق من حالة الإعداد';

  @override
  String get shareCreate => 'إنشاء';

  @override
  String get shareExpired => 'منتهية الصلاحية';

  @override
  String shareExpiresIn(int days) {
    return 'تنتهي خلال $days أيام';
  }

  @override
  String get shareLinkCopied => 'تم نسخ الرابط إلى الحافظة.';

  @override
  String get shareRevoke => 'إلغاء';

  @override
  String get sharesEmpty => 'لا توجد روابط مشتركة بعد.';

  @override
  String get sharesEmptyHint =>
      'أنشئ رابطًا ليتمكن أي شخص من تصفح هذه المجموعة.';

  @override
  String get sharesTile => 'الروابط المشتركة';

  @override
  String get sharesTitle => 'الروابط المشتركة';

  @override
  String get shoppingActionCancel => 'إلغاء';

  @override
  String get shoppingActionDelete => 'حذف';

  @override
  String get shoppingActionRetry => 'إعادة المحاولة';

  @override
  String shoppingActiveListsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قائمة نشطة',
      many: '$count قائمة نشطة',
      few: '$count قوائم نشطة',
      two: 'قائمتان نشطتان',
      one: 'قائمة نشطة واحدة',
      zero: 'لا توجد قوائم نشطة',
    );
    return '$_temp0';
  }

  @override
  String get shoppingActualPrice => 'السعر الفعلي';

  @override
  String get shoppingActualQuantity => 'الكمية الفعلية';

  @override
  String get shoppingActualTotal => 'الفعلي';

  @override
  String shoppingActualUnitLabel(String unit) {
    return 'الوحدة: $unit';
  }

  @override
  String get shoppingAdd => 'إضافة';

  @override
  String get shoppingAddItem => 'إضافة عنصر';

  @override
  String get shoppingAddItemTooltip => 'إضافة عنصر';

  @override
  String get shoppingAddressLabel => 'العنوان';

  @override
  String get shoppingAddStore => 'إضافة متجر';

  @override
  String get shoppingAisleCategoryMapEdit => 'تعديل';

  @override
  String get shoppingAisleCategoryMapEmpty =>
      'لا توجد فئات للربط. أضف بعض الفئات أولاً.';

  @override
  String get shoppingAisleCategoryMapNone => '(بدون)';

  @override
  String get shoppingAisleCategoryMapSave => 'حفظ الربط';

  @override
  String get shoppingAisleCategoryMapTitle => 'ربط الفئة بالممر';

  @override
  String get shoppingAisleDeleted => 'تم حذف الممر.';

  @override
  String get shoppingAisleDeleteFailed => 'تعذّر حذف الممر. حاول مرة أخرى.';

  @override
  String shoppingAisleLabel(int position) {
    return 'الممر $position';
  }

  @override
  String get shoppingAisleMappingDescription =>
      'اضغط على فئة لربطها بممر واحد فقط.';

  @override
  String get shoppingAisleMappingLoadFailed =>
      'تعذّر تحميل الفئات. حاول مرة أخرى.';

  @override
  String get shoppingAisleMappingTitle => 'ربط الفئة بالممر';

  @override
  String shoppingAislePositionLabel(int position) {
    return 'الموضع $position';
  }

  @override
  String get shoppingAisleReorderFailed =>
      'تعذّر حفظ ترتيب الممرات. حاول مرة أخرى.';

  @override
  String shoppingAisleReorderHandle(String aisleName) {
    return 'إعادة ترتيب $aisleName';
  }

  @override
  String shoppingAislesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ممر',
      many: '$count ممرًا',
      few: '$count ممرات',
      two: 'ممران',
      one: 'ممر واحد',
      zero: '0 ممر',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAislesTitle => 'الممرات';

  @override
  String shoppingAnalyticsAverageDays(String days) {
    return 'بمتوسط مرة كل $days يومًا';
  }

  @override
  String get shoppingAnalyticsDonutChartLabel => 'مخطط الإنفاق حسب المتجر';

  @override
  String shoppingAnalyticsEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'كل $days يوم تقريبًا',
      many: 'كل $days يومًا تقريبًا',
      few: 'كل $days أيام تقريبًا',
      two: 'كل يومين تقريبًا',
      one: 'كل يوم تقريبًا',
      zero: 'يُشترى في اليوم نفسه',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAnalyticsFrequencyAverageDaysColumn => 'متوسط الأيام';

  @override
  String get shoppingAnalyticsFrequencyCountColumn => 'المشتريات';

  @override
  String get shoppingAnalyticsFrequencyItemColumn => 'العنصر';

  @override
  String get shoppingAnalyticsFrequencyPredictionColumn => 'الشراء التالي';

  @override
  String shoppingAnalyticsLastBoughtOn(String date) {
    return 'آخر شراء في $date';
  }

  @override
  String get shoppingAnalyticsLastBoughtUnknown => 'تاريخ آخر شراء غير معروف';

  @override
  String shoppingAnalyticsLineChartSemantics(String summary) {
    return 'مخطط اتجاه الإنفاق. $summary';
  }

  @override
  String get shoppingAnalyticsLoading => 'جارٍ تحميل تحليلات التسوق...';

  @override
  String get shoppingAnalyticsNoFrequency =>
      'لا تتوفر بيانات للمشتريات المتكررة بعد.';

  @override
  String get shoppingAnalyticsNoSeasonal =>
      'لا تتوفر اقتراحات موسمية لهذا الشهر.';

  @override
  String get shoppingAnalyticsNoStoreName => 'بدون متجر';

  @override
  String get shoppingAnalyticsNoStores =>
      'لا يتوفر توزيع للإنفاق حسب المتجر لهذه الفترة.';

  @override
  String get shoppingAnalyticsNoTopItems =>
      'لا تتوفر بيانات لأكثر العناصر شراءً لهذه الفترة.';

  @override
  String get shoppingAnalyticsNoTotals =>
      'لا تتوفر إجماليات إنفاق لهذه الفترة.';

  @override
  String get shoppingAnalyticsPeriodLabel => 'فترة التحليل';

  @override
  String get shoppingAnalyticsPeriodMonth => 'شهر';

  @override
  String get shoppingAnalyticsPeriodWeek => 'أسبوع';

  @override
  String get shoppingAnalyticsPeriodYear => 'سنة';

  @override
  String shoppingAnalyticsPredictionInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'خلال $days يوم',
      many: 'خلال $days يومًا',
      few: 'خلال $days أيام',
      two: 'خلال يومين',
      one: 'خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAnalyticsPredictionOverdue => 'متأخر';

  @override
  String get shoppingAnalyticsPredictionToday => 'اليوم';

  @override
  String get shoppingAnalyticsPredictionUnknown => 'غير معروف';

  @override
  String shoppingAnalyticsPredictionWithDate(String status, String date) {
    return '$status · $date';
  }

  @override
  String get shoppingAnalyticsPurchaseFrequencyTitle => 'تكرار الشراء';

  @override
  String shoppingAnalyticsPurchasesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عملية شراء',
      many: '$count عملية شراء',
      few: '$count عمليات شراء',
      two: 'عمليتا شراء',
      one: 'عملية شراء واحدة',
      zero: 'لا توجد مشتريات',
    );
    return '$_temp0';
  }

  @override
  String shoppingAnalyticsRangeLastMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'آخر $months شهر',
      many: 'آخر $months شهرًا',
      few: 'آخر $months أشهر',
      two: 'آخر شهرين',
      one: 'الشهر الماضي',
    );
    return '$_temp0';
  }

  @override
  String shoppingAnalyticsRankedItemSemantics(
    String rank,
    String label,
    String amount,
  ) {
    return 'الترتيب $rank: $label، $amount';
  }

  @override
  String get shoppingAnalyticsRefresh => 'تحديث الكل';

  @override
  String get shoppingAnalyticsRefreshing => 'جارٍ تحديث تحليلات التسوق';

  @override
  String get shoppingAnalyticsRetry => 'إعادة المحاولة';

  @override
  String shoppingAnalyticsSeasonalHistory(
    String lastBought,
    String yearsBought,
  ) {
    return '$lastBought · $yearsBought';
  }

  @override
  String shoppingAnalyticsSeasonalSubtitle(String month) {
    return 'منتجات تشتريها عادةً في $month ولم تشترها بعد هذا العام.';
  }

  @override
  String get shoppingAnalyticsSeasonalTitle => 'اقتراحات موسمية';

  @override
  String get shoppingAnalyticsSectionLoadError =>
      'تعذر تحميل هذا القسم. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get shoppingAnalyticsSemanticSeparator => '، ';

  @override
  String shoppingAnalyticsSemanticValue(String label, String value) {
    return '$label، $value';
  }

  @override
  String get shoppingAnalyticsSpendingSection => 'الإنفاق';

  @override
  String get shoppingAnalyticsStaleDataError =>
      'تعذر تحميل أحدث البيانات. يتم عرض النتائج السابقة.';

  @override
  String get shoppingAnalyticsStoreBreakdownTitle => 'حسب المتجر';

  @override
  String get shoppingAnalyticsSubtitle =>
      'اطّلع على أنماط الإنفاق والمشتريات المتكررة والعناصر الموسمية بسرعة.';

  @override
  String get shoppingAnalyticsTitle => 'تحليلات التسوق';

  @override
  String get shoppingAnalyticsTopItemsTitle => 'أكثر العناصر شراءً';

  @override
  String get shoppingAnalyticsTotalSpent => 'إجمالي الإنفاق';

  @override
  String get shoppingAnalyticsTotalsTitle => 'اتجاه الإنفاق';

  @override
  String shoppingAnalyticsWeekLabel(String week) {
    return 'أسبوع $week';
  }

  @override
  String shoppingAnalyticsYearsBought(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'تم شراؤه في $years سنة',
      many: 'تم شراؤه في $years سنة',
      few: 'تم شراؤه في $years سنوات',
      two: 'تم شراؤه في سنتين',
      one: 'تم شراؤه في سنة واحدة',
      zero: 'لا يوجد سجل سنوي',
    );
    return '$_temp0';
  }

  @override
  String get shoppingArchiveAction => 'أرشفة';

  @override
  String get shoppingBudgetInvalid => 'أدخل ميزانية صالحة.';

  @override
  String get shoppingBudgetLabel => 'الميزانية';

  @override
  String get shoppingBudgetNonNegative => 'لا يمكن أن تكون الميزانية سالبة.';

  @override
  String get shoppingBudgetOptionalLabel => 'الميزانية (اختياري)';

  @override
  String shoppingBudgetPrefix(String amount) {
    return 'budget $amount';
  }

  @override
  String shoppingBudgetProgressSemantics(String spent, String budget) {
    return 'تم إنفاق $spent من $budget';
  }

  @override
  String shoppingBudgetSpentOf(String spent, String budget) {
    return '$spent من $budget';
  }

  @override
  String get shoppingCancel => 'إلغاء';

  @override
  String get shoppingCaptureActualsFailure =>
      'تعذر حفظ الكمية والسعر الفعليين. حاول مرة أخرى.';

  @override
  String get shoppingCaptureActualsTitle => 'تسجيل الكميات الفعلية';

  @override
  String get shoppingCaptureSave => 'حفظ';

  @override
  String get shoppingCaptureSkip => 'تخطي';

  @override
  String get shoppingCategoriesLoadFailure =>
      'تعذر تحميل الفئات. حاول مرة أخرى.';

  @override
  String get shoppingCategoryFood => 'طعام';

  @override
  String get shoppingCategoryMixed => 'مختلط';

  @override
  String get shoppingCategorySupplies => 'مستلزمات';

  @override
  String get shoppingChooseStoreSubtitle =>
      'اختر متجرًا لتجميع العناصر حسب الممر.';

  @override
  String get shoppingChooseStoreTitle => 'اختر متجرًا';

  @override
  String get shoppingClearFilters => 'مسح عوامل التصفية';

  @override
  String get shoppingClearSearch => 'مسح البحث';

  @override
  String get shoppingClearSelection => 'مسح التحديد';

  @override
  String get shoppingColorLabel => 'اللون';

  @override
  String get shoppingCompleteAnyway => 'إكمال على أي حال';

  @override
  String get shoppingCompleteListAction => 'إكمال القائمة';

  @override
  String get shoppingCompleteListReady =>
      'تم تحديد جميع العناصر. القائمة جاهزة للإكمال.';

  @override
  String shoppingCompleteListUncheckedWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لا يزال $count عنصر غير محدد. ستبقى غير محددة عند الإكمال الآن.',
      many: 'لا يزال $count عنصرًا غير محدد. ستبقى غير محددة عند الإكمال الآن.',
      few: 'لا تزال $count عناصر غير محددة. ستبقى غير محددة عند الإكمال الآن.',
      two: 'لا يزال عنصران غير محددين. سيبقيان غير محددين عند الإكمال الآن.',
      one: 'لا يزال عنصر واحد غير محدد. سيبقى غير محدد عند الإكمال الآن.',
    );
    return '$_temp0';
  }

  @override
  String get shoppingCompletionTitle => 'اكتملت القائمة';

  @override
  String get shoppingContinue => 'متابعة';

  @override
  String shoppingContinuedListName(String name) {
    return '$name (متابعة)';
  }

  @override
  String get shoppingCreateListSubtitle =>
      'سمِّ القائمة وحدد ميزانية اختيارية أو ابدأ من قالب.';

  @override
  String get shoppingCreateListTitle => 'قائمة تسوق جديدة';

  @override
  String get shoppingCreateListTooltip => 'Create list';

  @override
  String get shoppingDefaultCategoryLabel => 'فئة العناصر الافتراضية (اختياري)';

  @override
  String get shoppingDelete => 'حذف';

  @override
  String get shoppingDeleteAisleContent =>
      'لن تُجمع العناصر المرتبطة بهذا الممر هنا بعد الآن. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String shoppingDeleteAisleTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String get shoppingDeleteListAction => 'حذف القائمة';

  @override
  String get shoppingDeletePhoto => 'حذف الصورة';

  @override
  String get shoppingDeletePhotoConfirmBody =>
      'ستتم إزالة الصورة من هذا العنصر.';

  @override
  String get shoppingDeletePhotoConfirmTitle => 'حذف الصورة؟';

  @override
  String get shoppingDeleteStore => 'حذف المتجر';

  @override
  String get shoppingDeleteStoreContent => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String shoppingDeleteStoreTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String get shoppingDescriptionHint => 'مثال: طعام لعطلة نهاية الأسبوع';

  @override
  String get shoppingDescriptionOptionalLabel => 'الوصف (اختياري)';

  @override
  String get shoppingDetailShowingCachedData =>
      'تعذر تحديث هذه القائمة. يتم عرض آخر بيانات تم تحميلها.';

  @override
  String get shoppingDiscard => 'تجاهل';

  @override
  String get shoppingDiscardChangesBody => 'ستفقد التغييرات التي أجريتها.';

  @override
  String get shoppingDiscardChangesTitle => 'تجاهل التغييرات؟';

  @override
  String get shoppingDismiss => 'إغلاق';

  @override
  String get shoppingDone => 'تم';

  @override
  String get shoppingEdit => 'تعديل';

  @override
  String get shoppingEditItemTitle => 'تعديل العنصر';

  @override
  String get shoppingEditStore => 'تعديل المتجر';

  @override
  String get shoppingEditStoreTitle => 'تعديل المتجر';

  @override
  String get shoppingEstimatedPriceLabel => 'السعر التقديري (اختياري)';

  @override
  String get shoppingEstimatedTotal => 'التقديري';

  @override
  String get shoppingFilterAllCategories => 'كل الفئات';

  @override
  String get shoppingFilterAllStores => 'كل المتاجر';

  @override
  String get shoppingFilterSort => 'ترتيب';

  @override
  String get shoppingFilterSortCustom => 'ترتيب مخصص';

  @override
  String get shoppingFilterSortName => 'الاسم';

  @override
  String get shoppingFilterSortOrigin => 'المصدر';

  @override
  String get shoppingFilterSortQty => 'الكمية';

  @override
  String get shoppingFilterStore => 'المتجر';

  @override
  String get shoppingGoBack => 'رجوع';

  @override
  String shoppingHeaderCheckedCount(int checkedCount, int itemCount) {
    return 'تم تحديد $checkedCount من $itemCount';
  }

  @override
  String get shoppingInlineAddHint => 'إضافة إلى القائمة…';

  @override
  String get shoppingInlineAddTooltip => 'إضافة';

  @override
  String shopHomeToBuy(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر للشراء',
      many: '$count عنصرًا للشراء',
      few: '$count عناصر للشراء',
      two: 'عنصران للشراء',
      one: 'عنصر واحد للشراء',
      zero: 'لا شيء للشراء',
    );
    return '$_temp0';
  }

  @override
  String get shopHomeAllDone => 'تم كل شيء';

  @override
  String shopHomeInCart(int done, int total) {
    return '$done من $total في السلة';
  }

  @override
  String get shopHomeOftenBuy => 'تشتريها غالبًا';

  @override
  String get shopHomeRunningOut => 'على وشك النفاد في المنزل';

  @override
  String shopHomeExpires(String when) {
    return 'تنتهي الصلاحية: $when';
  }

  @override
  String shopListToGo(int count) {
    return '$count متبقية';
  }

  @override
  String shopListInCart(int count) {
    return 'في السلة ($count)';
  }

  @override
  String get shopListHide => 'إخفاء';

  @override
  String get shopListShow => 'إظهار';

  @override
  String get shopListFinishTrip => 'إنهاء رحلة التسوق';

  @override
  String get shopListAllInCart => 'كل شيء في السلة';

  @override
  String get shopListOtherGroup => 'أخرى';

  @override
  String get shoppingItemAdded => 'تمت إضافة العنصر';

  @override
  String get shoppingItemAddFailure => 'تعذر إضافة العنصر. حاول مرة أخرى.';

  @override
  String get shoppingItemCategoryLabel => 'الفئة';

  @override
  String get shoppingItemDeleteConfirmBody => 'سيتم حذف العنصر من القائمة.';

  @override
  String shoppingItemDeleteConfirmTitle(String itemName) {
    return 'حذف «$itemName»؟';
  }

  @override
  String get shoppingItemDeleted => 'تم حذف العنصر';

  @override
  String get shoppingItemDeleteFailure => 'تعذر حذف العنصر. حاول مرة أخرى.';

  @override
  String get shoppingItemLinkSearchFailure =>
      'تعذر البحث في عناصر المخزون. حاول مرة أخرى.';

  @override
  String get shoppingItemMenuDelete => 'حذف';

  @override
  String get shoppingItemMenuEdit => 'تعديل';

  @override
  String get shoppingItemMenuMove => 'نقل';

  @override
  String get shoppingItemMenuPhoto => 'صورة';

  @override
  String shoppingItemMoreActions(String itemName) {
    return 'إجراءات إضافية للعنصر $itemName';
  }

  @override
  String get shoppingItemNameHint => 'مثال: حليب';

  @override
  String get shoppingItemNameLabel => 'اسم العنصر';

  @override
  String get shoppingItemNameRequired => 'أدخل اسم العنصر.';

  @override
  String get shoppingItemPhotoTitle => 'صورة العنصر';

  @override
  String get shoppingCheckAllFailure => 'تعذر تحديد كل العناصر. حاول مرة أخرى.';

  @override
  String get shoppingEditListAction => 'تعديل القائمة';

  @override
  String get shoppingItemDuplicateWarning =>
      'هذا العنصر موجود بالفعل في القائمة.';

  @override
  String get shoppingItemHasPhotoSemantics => 'يحتوي على صورة';

  @override
  String get shoppingItemLinkedSemantics => 'مرتبط بعنصر في المخزن';

  @override
  String get shoppingItemMenuRecordPrice => 'تسجيل السعر المدفوع';

  @override
  String shoppingItemPriceEstimate(String price) {
    return 'تقديري $price';
  }

  @override
  String shoppingItemPricePaid(String price) {
    return 'مدفوع $price';
  }

  @override
  String shoppingItemQuantityBumped(String name, int quantity) {
    return '$name موجود بالفعل في القائمة. الكمية الآن $quantity.';
  }

  @override
  String get shoppingItemRestoreFailure =>
      'تعذرت استعادة العنصر. حاول مرة أخرى.';

  @override
  String get shoppingItemRestoredWithoutPhoto =>
      'تمت استعادة العنصر، لكن تعذرت استعادة صورته.';

  @override
  String get shoppingListUpdated => 'تم تحديث القائمة';

  @override
  String get shoppingListUpdateFailure => 'تعذر تحديث القائمة. حاول مرة أخرى.';

  @override
  String get shoppingMoveToNewListFailure =>
      'تعذر نقل العناصر إلى قائمة جديدة. حاول مرة أخرى.';

  @override
  String get shoppingPhotoLoadFailure => 'تعذر تحميل الصورة.';

  @override
  String get shoppingQuantityDecrease => 'تقليل الكمية';

  @override
  String get shoppingQuantityIncrease => 'زيادة الكمية';

  @override
  String get shoppingItemToggleFailure =>
      'تعذر تحديث حالة العنصر. حاول مرة أخرى.';

  @override
  String get shoppingItemUpdated => 'تم تحديث العنصر';

  @override
  String get shoppingItemUpdateFailure => 'تعذر تحديث العنصر. حاول مرة أخرى.';

  @override
  String get shoppingKeepEditing => 'متابعة التعديل';

  @override
  String get shoppingLinkItemSubtitle =>
      'اختر عنصرًا موجودًا في المخزون لربطه.';

  @override
  String get shoppingLinkToFoodItem => 'ربط بعنصر طعام';

  @override
  String get shoppingLinkToSuppliesItem => 'ربط بعنصر مستلزمات';

  @override
  String get shoppingListArchived => 'تمت أرشفة القائمة';

  @override
  String get shoppingListArchiveFailure =>
      'تعذرت أرشفة القائمة. حاول مرة أخرى.';

  @override
  String shoppingListCardSemantics(
    String listName,
    String status,
    int checkedCount,
    int itemCount,
  ) {
    return '$listName، $status، تم تحديد $checkedCount من $itemCount';
  }

  @override
  String get shoppingListComplete => 'إتمام التسوق';

  @override
  String get shoppingListCompleteFailure =>
      'تعذر إكمال القائمة. حاول مرة أخرى.';

  @override
  String get shoppingListCreated => 'تم إنشاء القائمة';

  @override
  String get shoppingListCreateFailure => 'تعذر إنشاء القائمة. حاول مرة أخرى.';

  @override
  String get shoppingListDeleteConfirmBody => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String shoppingListDeleteConfirmTitle(String listName) {
    return 'حذف «$listName»؟';
  }

  @override
  String get shoppingListDeleted => 'تم حذف القائمة';

  @override
  String get shoppingListDeleteFailure => 'تعذر حذف القائمة. حاول مرة أخرى.';

  @override
  String get shoppingListEmpty => 'القائمة فارغة';

  @override
  String get shoppingListEmptySubtitle => 'اضغط على + لإضافة أول عنصر.';

  @override
  String shoppingListItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get shoppingListItemsTitle => 'عناصر القائمة';

  @override
  String get shoppingListMarkedComplete => 'تم وضع علامة مكتملة على القائمة';

  @override
  String get shoppingListNameHint => 'مثال: مشتريات الأسبوع';

  @override
  String get shoppingListNameFromTemplateHelper =>
      'اتركه فارغًا لاستخدام اسم القالب.';

  @override
  String get shoppingListNameLabel => 'اسم القائمة';

  @override
  String get shoppingListNameRequired => 'أدخل اسم القائمة.';

  @override
  String get shoppingListNew => 'قائمة جديدة';

  @override
  String get shoppingListNotFound =>
      'لم يتم العثور على القائمة. ربما تم حذفها.';

  @override
  String get shoppingListSaveTemplateFailure =>
      'تعذر حفظ القالب. حاول مرة أخرى.';

  @override
  String shoppingListSaveTemplateSuccess(String templateName) {
    return 'تم الحفظ باسم «$templateName». افتح القوالب لإعادة التسمية.';
  }

  @override
  String get shoppingListsLoadFailure =>
      'Could not load lists. Check your connection and try again.';

  @override
  String get shoppingListsLoading => 'Loading lists…';

  @override
  String get shoppingListsShowingCachedData =>
      'تعذر تحديث القوائم. يتم عرض آخر بيانات تم تحميلها.';

  @override
  String get shoppingListsTitle => 'قوائم التسوق';

  @override
  String get shoppingListSyncFailure =>
      'تعذر تحميل العناصر الجديدة. حاول مرة أخرى.';

  @override
  String get shoppingListSyncNoNewItems => 'لا توجد عناصر جديدة للمزامنة.';

  @override
  String get shoppingListTabActive => 'Active';

  @override
  String get shoppingListTabArchived => 'Archived';

  @override
  String get shoppingListTabCompleted => 'Completed';

  @override
  String get shoppingLoadFailure => 'تعذر تحميل القائمة. اسحب للأسفل للتحديث.';

  @override
  String get shoppingLoadingList => 'جارٍ تحميل القائمة…';

  @override
  String get shoppingLoadingRecipes => 'جارٍ تحميل الوصفات…';

  @override
  String get shoppingLoadingStore => 'جارٍ تحميل المتجر…';

  @override
  String get shoppingLoadingStores => 'جارٍ تحميل المتاجر…';

  @override
  String get shoppingLoadingTrip => 'جارٍ تحميل رحلة التسوق…';

  @override
  String get shoppingLogExpenseAction => 'تسجيل كمصروف';

  @override
  String shoppingMappedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة مرتبطة',
      many: '$count فئة مرتبطة',
      few: '$count فئات مرتبطة',
      two: 'فئتان مرتبطتان',
      one: 'فئة واحدة مرتبطة',
      zero: 'لا توجد فئات مرتبطة',
    );
    return '$_temp0';
  }

  @override
  String get shoppingMappingSaved => 'تم حفظ الربط.';

  @override
  String get shoppingMappingSaveFailed => 'تعذّر حفظ الربط.';

  @override
  String get shoppingModule => 'التسوق';

  @override
  String get shoppingMoneyInputHelper =>
      'أدخل المبلغ بالوحدة الأساسية، مثل 12.50.';

  @override
  String get shoppingMoreActions => 'إجراءات إضافية';

  @override
  String get shoppingMoveCurrentList => 'الحالية';

  @override
  String get shoppingMoveDown => 'نقل لأسفل';

  @override
  String shoppingMovedToList(String listName) {
    return 'تم النقل إلى «$listName».';
  }

  @override
  String get shoppingMoveItemFailure => 'تعذر نقل العنصر. حاول مرة أخرى.';

  @override
  String get shoppingMoveItemSubtitle => 'اختر قائمة نشطة أخرى لهذا العنصر.';

  @override
  String get shoppingMoveToList => 'نقل إلى قائمة';

  @override
  String get shoppingMoveUp => 'نقل لأعلى';

  @override
  String get shoppingNewItemsBody =>
      'لم تكن هذه العناصر في القالب الأصلي. هل تريد مزامنتها؟';

  @override
  String shoppingNewItemsSnackbar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عناصر جديدة منذ القالب',
      two: 'عنصران جديدان منذ القالب',
      one: 'عنصر جديد منذ القالب',
      zero: 'لا توجد عناصر جديدة',
    );
    return '$_temp0';
  }

  @override
  String get shoppingNewItemsSync => 'مزامنة مع القالب';

  @override
  String shoppingNewItemsSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت مزامنة $count عنصر مع القالب',
      many: 'تمت مزامنة $count عنصرًا مع القالب',
      few: 'تمت مزامنة $count عناصر مع القالب',
      two: 'تمت مزامنة عنصرين مع القالب',
      one: 'تمت مزامنة عنصر واحد مع القالب',
    );
    return '$_temp0';
  }

  @override
  String get shoppingNewItemsSyncFailure =>
      'تعذرت مزامنة العناصر المحددة. حاول مرة أخرى.';

  @override
  String get shoppingNewItemsTitle => 'عناصر جديدة منذ القالب';

  @override
  String get shoppingNoActiveListsSubtitle =>
      'Create a shopping list to get started.';

  @override
  String get shoppingNoActiveListsTitle => 'No active lists';

  @override
  String get shoppingNoAislesEditMessage =>
      'لا توجد ممرات بعد. اضغط على «إضافة» لإنشاء ممر.';

  @override
  String get shoppingNoAislesMessage =>
      'لا توجد ممرات بعد. أضف ممرًا لتجميع العناصر حسب موقعها.';

  @override
  String get shoppingNoAislesToMap => 'لا توجد ممرات للربط. أضف ممرات أولًا.';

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
  String get shoppingNoFoodItemsFound => 'لم يتم العثور على عناصر طعام.';

  @override
  String get shoppingNoItemsMatchFilters => 'لا توجد عناصر تطابق عوامل التصفية';

  @override
  String get shoppingNoItemsMatchFiltersSubtitle =>
      'امسح عامل تصفية واحدًا أو أكثر لرؤية بقية القائمة.';

  @override
  String get shoppingNoMatchingLists => 'لا توجد قوائم تطابق البحث.';

  @override
  String get shoppingNoNewItemsToSync => 'لا توجد عناصر جديدة للمزامنة.';

  @override
  String get shoppingNoOtherLists => 'لا توجد قوائم أخرى. أنشئ قائمة أولاً.';

  @override
  String get shoppingNoStoresSaved => 'لا توجد متاجر محفوظة.';

  @override
  String get shoppingNoStoresSubtitle =>
      'أضف متجرًا لاستخدام وضع التسوق وتجميع العناصر حسب الممر.';

  @override
  String get shoppingNoStoresTitle => 'لا توجد متاجر محفوظة';

  @override
  String get shoppingNoSuppliesItemsFound =>
      'لم يتم العثور على عناصر مستلزمات.';

  @override
  String get shoppingNotesLabel => 'ملاحظات';

  @override
  String get shoppingNotesOptionalLabel => 'ملاحظات (اختياري)';

  @override
  String get shoppingPhotoDeleted => 'تم حذف الصورة';

  @override
  String get shoppingPhotoDeleteFailure => 'تعذر حذف الصورة. حاول مرة أخرى.';

  @override
  String get shoppingPhotoRequirements =>
      'اختر صورة JPG أو PNG أو WebP أو GIF بحجم لا يتجاوز 10 م.ب.';

  @override
  String get shoppingPhotoTooLarge =>
      'الصورة كبيرة جدًا. الحد الأقصى للحجم هو 10 م.ب.';

  @override
  String get shoppingPhotoUnsupportedType => 'اختر ملف صورة مدعومًا.';

  @override
  String get shoppingPhotoUploaded => 'تم رفع الصورة';

  @override
  String get shoppingPhotoUploadFailure => 'تعذر رفع الصورة. حاول مرة أخرى.';

  @override
  String get shoppingPriceInvalid => 'أدخل سعرًا صالحًا.';

  @override
  String get shoppingPriceNonNegative => 'لا يمكن أن يكون السعر سالبًا.';

  @override
  String get shoppingQuantityInvalid => 'أدخل عددًا صحيحًا.';

  @override
  String get shoppingQuantityLabel => 'الكمية';

  @override
  String get shoppingQuantityMustBePositive =>
      'يجب أن تكون الكمية أكبر من صفر.';

  @override
  String get shoppingQuantityNonNegative => 'لا يمكن أن تكون الكمية سالبة.';

  @override
  String get shoppingReorderItem => 'إعادة ترتيب العنصر';

  @override
  String get shoppingReplacePhoto => 'استبدال الصورة';

  @override
  String get shoppingRequiredField => 'مطلوب';

  @override
  String get shoppingResolveAddToFood => 'إضافة إلى الطعام';

  @override
  String get shoppingResolveAddToSupplies => 'إضافة إلى المستلزمات';

  @override
  String get shoppingResolveLinkExisting => 'ربط بموجود';

  @override
  String shoppingResolveRemainingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عالج $count عنصر إضافي للمتابعة.',
      many: 'عالج $count عنصرًا إضافيًا للمتابعة.',
      few: 'عالج $count عناصر إضافية للمتابعة.',
      two: 'عالج عنصرين إضافيين للمتابعة.',
      one: 'عالج عنصرًا واحدًا إضافيًا للمتابعة.',
    );
    return '$_temp0';
  }

  @override
  String get shoppingResolveSkip => 'تخطي';

  @override
  String get shoppingRetry => 'إعادة المحاولة';

  @override
  String get shoppingSave => 'حفظ';

  @override
  String get shoppingSaveAsTemplate => 'حفظ كقالب';

  @override
  String get shoppingSaveMapping => 'حفظ الربط';

  @override
  String get shoppingSearchFoodItems => 'البحث في عناصر الطعام…';

  @override
  String get shoppingSearchListsHint => 'البحث في القوائم…';

  @override
  String get shoppingSearchSuppliesItems => 'البحث في عناصر المستلزمات…';

  @override
  String shoppingSeasonalInSeason(String items) {
    return 'في الموسم: $items';
  }

  @override
  String get shoppingSelectAll => 'تحديد الكل';

  @override
  String shoppingSelectedItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count عنصر',
      many: 'تم تحديد $count عنصرًا',
      few: 'تم تحديد $count عناصر',
      two: 'تم تحديد عنصرين',
      one: 'تم تحديد عنصر واحد',
      zero: 'لم يتم تحديد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get shoppingSelectTemplate => 'اختيار قالب';

  @override
  String get shoppingShareCsv => 'مشاركة بصيغة CSV';

  @override
  String get shoppingShareFailure => 'تعذرت مشاركة هذه القائمة. حاول مرة أخرى.';

  @override
  String get shoppingShareHeading => 'مشاركة…';

  @override
  String get shoppingShareJson => 'مشاركة بصيغة JSON';

  @override
  String shoppingShareReady(String format, int chars) {
    return '$format جاهز ($chars حرف)';
  }

  @override
  String get shoppingShareText => 'مشاركة كنص';

  @override
  String shoppingShopAtStore(String storeName) {
    return 'التسوق في $storeName';
  }

  @override
  String get shoppingSseConnecting => 'جارٍ الاتصال';

  @override
  String get shoppingSseLive => 'مباشر';

  @override
  String shoppingSseOnline(int count) {
    return '$count متصل';
  }

  @override
  String get shoppingSseStatusConnecting => 'جارٍ توصيل التحديثات المباشرة';

  @override
  String get shoppingSseStatusLive => 'التحديثات المباشرة متصلة';

  @override
  String get shoppingStartFromTemplate => 'البدء من قالب';

  @override
  String get shoppingStartFromTemplateSubtitle =>
      'نسخ عناصر القالب إلى هذه القائمة الجديدة.';

  @override
  String get shoppingStartTripTooltip => 'بدء رحلة التسوق';

  @override
  String get shoppingStoreAddAisle => 'إضافة';

  @override
  String get shoppingStoreAddress => 'العنوان';

  @override
  String get shoppingStoreAddressHint => 'مثال: شارع الملك 123';

  @override
  String get shoppingStoreAisleDelete => 'حذف';

  @override
  String shoppingStoreAisleNumber(int number) {
    return 'الممر $number';
  }

  @override
  String get shoppingStoreAisles => 'الممرات';

  @override
  String shoppingStoreAislesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ممر',
      many: '$count ممرًا',
      few: '$count ممرات',
      two: 'ممران',
      one: 'ممر واحد',
      zero: 'لا توجد ممرات',
    );
    return '$_temp0';
  }

  @override
  String shoppingStoreCardSemantics(String storeName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ممر',
      many: '$count ممرًا',
      few: '$count ممرات',
      two: 'ممران',
      one: 'ممر واحد',
      zero: 'لا توجد ممرات',
    );
    return '$storeName، $_temp0';
  }

  @override
  String get shoppingStoreColor => 'اللون';

  @override
  String get shoppingStoreCreated => 'تم إنشاء المتجر.';

  @override
  String get shoppingStoreCreateError => 'تعذّر حفظ المتجر. حاول مرة أخرى.';

  @override
  String get shoppingStoreDeleted => 'تم حذف المتجر.';

  @override
  String get shoppingStoreDeleteFailed => 'تعذّر حذف المتجر. حاول مرة أخرى.';

  @override
  String get shoppingStoreDismiss => 'إغلاق';

  @override
  String get shoppingStoreManageDescription =>
      'رتّب الممرات حسب مسارك داخل المتجر.';

  @override
  String get shoppingStoreName => 'اسم المتجر';

  @override
  String get shoppingStoreNameHint => 'مثال: كارفور';

  @override
  String get shoppingStoreNameLabel => 'اسم المتجر';

  @override
  String get shoppingStoreNew => 'متجر جديد';

  @override
  String get shoppingStoreNoAisles =>
      'لا توجد ممرات بعد. اضغط على «إضافة» لإنشاء ممر.';

  @override
  String get shoppingStoreNotes => 'ملاحظات';

  @override
  String get shoppingStoreNotesHint => 'ملاحظات اختيارية';

  @override
  String get shoppingStoreNotFound => 'لم يتم العثور على المتجر.';

  @override
  String get shoppingStoreRequired => 'مطلوب';

  @override
  String get shoppingStoreSave => 'حفظ';

  @override
  String get shoppingStoresDescription => 'نظّم المتاجر والممرات وربط الفئات.';

  @override
  String get shoppingStoresLoadFailure =>
      'تعذّر تحميل المتاجر. تحقّق من الاتصال وحاول مرة أخرى.';

  @override
  String get shoppingStoresOptionalLabel => 'المتاجر (اختياري)';

  @override
  String get shoppingStoresTitle => 'المتاجر';

  @override
  String get shoppingStoreTitle => 'المتجر';

  @override
  String get shoppingStoreUpdated => 'تم تحديث المتجر.';

  @override
  String get shoppingStoreUpdateFailed => 'تعذّر تحديث المتجر. حاول مرة أخرى.';

  @override
  String get shoppingSyncToTemplate => 'مزامنة العناصر الجديدة مع القالب';

  @override
  String get shoppingTemplateRequired => 'اختر قالبًا.';

  @override
  String shoppingTemplatesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قالب',
      many: '$count قالبًا',
      few: '$count قوالب',
      two: 'قالبان',
      one: 'قالب واحد',
      zero: 'لا توجد قوالب',
    );
    return '$_temp0';
  }

  @override
  String shoppingTemplatesCreatedSnackbar(String name) {
    return 'تم إنشاء قائمة جديدة من «$name».';
  }

  @override
  String get shoppingTemplatesCreateFailure =>
      'تعذّر إنشاء قائمة من هذا القالب. حاول مرة أخرى.';

  @override
  String get shoppingTemplatesCreatingAction => 'جارٍ إنشاء القائمة…';

  @override
  String shoppingTemplatesDeleteConfirmBody(String name) {
    return 'سيتم حذف «$name» نهائيًا. لن تتغير القوائم التي أُنشئت منه سابقًا.';
  }

  @override
  String get shoppingTemplatesDescription =>
      'أنشئ قوائم بداية قابلة لإعادة الاستخدام، ثم حوّل أي قالب إلى قائمة تسوق جديدة عند الحاجة.';

  @override
  String get shoppingTemplatesEmptyBody =>
      'افتح أي قائمة تسوق واختر «حفظ كقالب» لإنشاء قوائم بداية قابلة لإعادة الاستخدام.';

  @override
  String get shoppingTemplatesLoadFailure =>
      'تعذر تحميل القوالب. حاول مرة أخرى.';

  @override
  String get shoppingTemplatesGoToLists => 'الانتقال إلى قوائم التسوق';

  @override
  String get shoppingTemplatesLoading => 'جارٍ تحميل القوالب…';

  @override
  String get shoppingTemplatesMoreActionsTooltip => 'المزيد من إجراءات القالب';

  @override
  String get shoppingTemplatesRefreshFailed =>
      'قد لا تكون القوالب محدّثة. اسحب للأسفل للمحاولة مرة أخرى.';

  @override
  String get shoppingTemplatesTitle => 'قوالب القوائم';

  @override
  String get shoppingTemplatesUseAction => 'استخدام القالب';

  @override
  String shoppingTripAisleItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String shoppingTripBudgetProgress(String spent, String budget) {
    return 'تم إنفاق $spent من $budget';
  }

  @override
  String get shoppingTripChangeStore => 'تغيير المتجر';

  @override
  String get shoppingTripChooseStoreSubtitle =>
      'اختر متجرًا لترتيب هذه الرحلة حسب الممرات.';

  @override
  String get shoppingTripChooseStoreTitle => 'اختر متجرًا';

  @override
  String get shoppingTripDefaultListName => 'قائمة التسوق';

  @override
  String get shoppingTripDone => 'تم';

  @override
  String get shoppingTripFinish => 'إنهاء رحلة التسوق';

  @override
  String get shoppingTripEmptySubtitle =>
      'أضف عناصر إلى هذه القائمة قبل بدء رحلة التسوق.';

  @override
  String get shoppingTripEmptyTitle => 'لا توجد عناصر في قائمتك';

  @override
  String shoppingTripItemQuantity(String quantity, String unit) {
    return '$quantity $unit';
  }

  @override
  String shoppingTripItemSemantic(String name, String quantity) {
    return '$name، $quantity';
  }

  @override
  String get shoppingTripItemUpdating => 'جارٍ تحديث العنصر…';

  @override
  String get shoppingTripLoadFailure =>
      'تعذر تحميل رحلة التسوق. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get shoppingTripNoStores =>
      'لا توجد متاجر محفوظة. أضف متجرًا قبل بدء رحلة التسوق.';

  @override
  String get shoppingTripNotAtStore => 'غير متوفر في هذا المتجر';

  @override
  String get shoppingTripOtherItems => 'عناصر أخرى';

  @override
  String get shoppingTripRefreshFailure =>
      'تعذر تحديث رحلة التسوق. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get shoppingTripScanAddFailure =>
      'تعذر إضافة العنصر الممسوح. حاول مرة أخرى.';

  @override
  String get shoppingTripScanBarcode => 'مسح الرمز الشريطي';

  @override
  String get shoppingTripScanInProgress => 'جارٍ إضافة العنصر…';

  @override
  String get shoppingTripStoreLoadFailure => 'تعذر تحميل المتجر المحدد.';

  @override
  String get shoppingTripTitle => 'رحلة التسوق';

  @override
  String get shoppingUndo => 'تراجع';

  @override
  String get shoppingRestoreListAction => 'استعادة';

  @override
  String get shoppingListRestored => 'تمت استعادة القائمة';

  @override
  String get shoppingListRestoreFailure =>
      'تعذّرت استعادة القائمة. حاول مرة أخرى.';

  @override
  String shoppingNewItemsSyncPartial(int created, int failed) {
    return 'تمت مزامنة $created مع القالب، وتعذّرت مزامنة $failed';
  }

  @override
  String get shoppingListStoreLabel => 'المتجر (اختياري)';

  @override
  String get shoppingListNoStore => 'بدون متجر';

  @override
  String get shoppingListNoColor => 'بدون لون';

  @override
  String get shoppingStoreListsTitle => 'قوائم هذا المتجر';

  @override
  String get shoppingStoreListsEmpty => 'لا توجد قوائم مفتوحة لهذا المتجر.';

  @override
  String get shoppingTripToggleFailure => 'تعذر تحديث العنصر. حاول مرة أخرى.';

  @override
  String shoppingTripTotalAmount(String amount) {
    return 'الإجمالي: $amount';
  }

  @override
  String get shoppingUncheckedCheckAll => 'تحديد الكل';

  @override
  String get shoppingUncheckedCheckAllSubtitle =>
      'وضع علامة محدد على كل العناصر المتبقية.';

  @override
  String get shoppingUncheckedIgnore => 'تركها غير محددة';

  @override
  String get shoppingUncheckedIgnoreSubtitle =>
      'إكمال القائمة دون تغيير هذه العناصر.';

  @override
  String shoppingUncheckedItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لا يزال $count عنصر غير محدد',
      many: 'لا يزال $count عنصرًا غير محدد',
      few: 'لا تزال $count عناصر غير محددة',
      two: 'لا يزال عنصران غير محددين',
      one: 'لا يزال عنصر واحد غير محدد',
    );
    return '$_temp0';
  }

  @override
  String get shoppingUncheckedItemsSubtitle =>
      'اختر ما يجب أن يحدث قبل إكمال القائمة.';

  @override
  String get shoppingUncheckedMoveToNew => 'نقل إلى قائمة جديدة';

  @override
  String get shoppingUncheckedMoveToNewSubtitle =>
      'إنشاء قائمة متابعة تحتوي على العناصر غير المحددة.';

  @override
  String get shoppingUnitLabel => 'الوحدة';

  @override
  String get shoppingUnitRequired => 'أدخل وحدة.';

  @override
  String get shoppingUnlinkedItemsBody =>
      'لم يتم ربط هذه العناصر بمخزونك. عالجها الآن.';

  @override
  String get shoppingUnlinkedItemsSave => 'حفظ التحديدات';

  @override
  String get shoppingUnlinkedItemsSkipAll => 'تخطي الكل';

  @override
  String get shoppingUnlinkedItemsTitle => 'عناصر غير مربوطة';

  @override
  String get shoppingUploadPhoto => 'رفع صورة';

  @override
  String get shortcutsClose => 'إغلاق';

  @override
  String get shortcutsEscape => 'إغلاق النافذة المنبثقة أو الحوار';

  @override
  String get shortcutsHelp => 'عرض اختصارات لوحة المفاتيح';

  @override
  String get shortcutsNew => 'إنشاء عنصر أو موقع أو وسم جديد';

  @override
  String get shortcutsSave => 'حفظ النموذج الحالي';

  @override
  String get shortcutsSearch => 'فتح البحث';

  @override
  String get shortcutsTitle => 'اختصارات لوحة المفاتيح';

  @override
  String get showAllFieldsTooltip => 'عرض جميع الحقول';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signingIn => 'جارٍ تسجيل الدخول...';

  @override
  String get signInInstead => 'العودة لتسجيل الدخول';

  @override
  String get signInToHoomi => 'سجّل الدخول إلى هومي';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get signOutOfHoomi => 'تسجيل الخروج من هومي';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get soldDateLabel => 'تاريخ البيع';

  @override
  String get soldDetailsSection => 'تفاصيل البيع';

  @override
  String get soldNotesLabel => 'ملاحظات البيع';

  @override
  String get soldPriceLabel => 'سعر البيع';

  @override
  String get soldToLabel => 'بيع إلى';

  @override
  String get sort => 'ترتيب';

  @override
  String get subItemsSectionLabel => 'العناصر الفرعية';

  @override
  String get subscriptionActive => 'نشط';

  @override
  String get subscriptionBillingEmpty => 'لا يوجد سجل فواتير.';

  @override
  String get subscriptionBillingSection => 'سجل الفواتير';

  @override
  String get subscriptionBillingViewAll => 'عرض الكل';

  @override
  String get subscriptionCancelBody =>
      'هل أنت متأكد من رغبتك في الإلغاء؟ ستحتفظ بالوصول حتى نهاية دورة الفوترة.';

  @override
  String get subscriptionCancelConfirm => 'إلغاء الاشتراك';

  @override
  String get subscriptionCancelError => 'تعذّر إلغاء الاشتراك. حاول مجددًا.';

  @override
  String get subscriptionCancelledLabel => 'ملغى في';

  @override
  String get subscriptionCancelSuccess => 'تم إلغاء الاشتراك.';

  @override
  String get subscriptionCancelTitle => 'إلغاء الاشتراك';

  @override
  String get subscriptionCurrentPlan => 'الخطة الحالية';

  @override
  String get subscriptionExpiresLabel => 'تنتهي في';

  @override
  String get subscriptionInactive => 'غير نشط';

  @override
  String get subscriptionLoadError => 'تعذّر تحميل تفاصيل الاشتراك.';

  @override
  String subscriptionNextBilling(String date) {
    return 'التالي: $date';
  }

  @override
  String get subscriptionPlanFree => 'مجانية';

  @override
  String get subscriptionPlanPremium => 'مميزة';

  @override
  String get subscriptionPlanSelfHost => 'استضافة ذاتية';

  @override
  String get subscriptionRenewsLabel => 'تجديد في';

  @override
  String get subscriptionRetry => 'إعادة المحاولة';

  @override
  String get subscriptionsAdd => 'إضافة اشتراك';

  @override
  String get subscriptionsAll => 'كل الاشتراكات';

  @override
  String get subscriptionsDashboardSubtitle =>
      'تتبّع المدفوعات المتكررة والتجديدات والإنفاق الشهري.';

  @override
  String get subscriptionsEmptySubtitle =>
      'تتبع مدفوعاتك المتكررة في مكان واحد.';

  @override
  String get subscriptionsEmptyTitle => 'لا توجد اشتراكات بعد';

  @override
  String get subscriptionsErrorRefresh =>
      'تعذر تحميل الاشتراكات. اسحب للتحديث.';

  @override
  String get subscriptionsExpenses => 'المصروفات';

  @override
  String get subscriptionsLoading => 'جاري تحميل الاشتراكات...';

  @override
  String get subscriptionsModule => 'الاشتراكات';

  @override
  String get subscriptionsMonthlyTotalsByCurrency =>
      'الإجماليات الشهرية حسب العملة';

  @override
  String get subscriptionsNoUpcomingSubtitle =>
      'ستظهر تجديدات اشتراكاتك القادمة هنا.';

  @override
  String get subscriptionsNoUpcomingTitle => 'لا توجد تجديدات قادمة';

  @override
  String get subscriptionsOverviewSemantics => 'نظرة عامة على الاشتراكات';

  @override
  String get subscriptionsPartialErrorTitle => 'تعذر تحميل بعض البيانات';

  @override
  String get subscriptionsQuickActions => 'إجراءات سريعة';

  @override
  String get subscriptionsRefresh => 'تحديث';

  @override
  String get subscriptionsSpendByCategory => 'الإنفاق حسب الفئة';

  @override
  String get subscriptionsSpendChartSemantics => 'مخطط الإنفاق حسب الفئة';

  @override
  String get subscriptionStatusActive => 'نشط';

  @override
  String get subscriptionStatusCancelled => 'ملغى';

  @override
  String get subscriptionStatusPaused => 'متوقف مؤقتا';

  @override
  String get subscriptionsTitle => 'الاشتراكات';

  @override
  String get subscriptionsUpcomingRenewals => 'التجديدات القادمة';

  @override
  String get subscriptionsUpcomingSemantics => 'تجديدات الاشتراكات القادمة';

  @override
  String get subscriptionsViewAll => 'عرض الكل';

  @override
  String get subscriptionTile => 'الاشتراك';

  @override
  String get subscriptionTitle => 'الاشتراك';

  @override
  String get subscriptionUpgradeCta => 'ترقية الخطة';

  @override
  String get subscriptionUsageItems => 'العناصر';

  @override
  String get subscriptionUsageMembers => 'الأعضاء';

  @override
  String get subscriptionUsageSection => 'الاستخدام';

  @override
  String get subscriptionUsageStorage => 'التخزين';

  @override
  String get subscriptionUsageUnlimited => 'غير محدود';

  @override
  String subscriptionUsageValue(Object used, Object max) {
    return '$used / $max';
  }

  @override
  String get subTrackerActionsHeader => 'الإجراءات';

  @override
  String get subTrackerActiveCount => 'نشط';

  @override
  String get subTrackerActivityEmpty => 'لا يوجد نشاط بعد.';

  @override
  String get subTrackerActivityHeader => 'النشاط';

  @override
  String get subTrackerAddDocument => 'إضافة مستند';

  @override
  String get subTrackerAdditionalInfo => 'معلومات إضافية';

  @override
  String get subTrackerAddSubscription => 'إضافة اشتراك';

  @override
  String get subTrackerAllSubscriptions => 'جميع الاشتراكات';

  @override
  String get subTrackerAmount => 'المبلغ';

  @override
  String get subTrackerAnnualProjection => 'التوقع السنوي:';

  @override
  String get subTrackerAutoRenew => 'تجديد تلقائي';

  @override
  String get subTrackerBillingCycle => 'دورة الفوترة';

  @override
  String get subTrackerBillingDetails => 'تفاصيل الفاتورة';

  @override
  String get subTrackerBudgetAdd => 'إضافة ميزانية';

  @override
  String get subTrackerBudgetClearConfirm => 'مسح جميع الميزانيات؟';

  @override
  String get subTrackerBudgetExceeded => 'تم تجاوز الميزانية';

  @override
  String get subTrackerBudgetLimit => 'الحد';

  @override
  String get subTrackerBudgetMonthlyLimit => 'الحد الشهري';

  @override
  String get subTrackerBudgetsEmpty => 'لا توجد ميزانيات بعد';

  @override
  String get subTrackerBudgetSet => 'تعيين الميزانية';

  @override
  String get subTrackerBudgetSpent => 'المُنفَق';

  @override
  String get subTrackerBudgetsTitle => 'الميزانيات';

  @override
  String get subTrackerBulkReminderApply => 'تعيين التذكير';

  @override
  String get subTrackerBulkReminderNote => 'ملاحظة (اختياري)';

  @override
  String get subTrackerBulkReminderTitle => 'تذكير جماعي';

  @override
  String get subTrackerByCurrency => 'حسب العملة';

  @override
  String get subTrackerCalendarEmpty => 'لا توجد تجديدات هذا الشهر';

  @override
  String subTrackerCalendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصراً',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get subTrackerCalendarNext => 'الشهر التالي';

  @override
  String get subTrackerCalendarPrev => 'الشهر السابق';

  @override
  String get subTrackerCalendarTitle => 'تقويم التجديد';

  @override
  String get subTrackerCancel => 'إلغاء الاشتراك';

  @override
  String get subTrackerCancelBy => 'إلغاء قبل';

  @override
  String get subTrackerCancelConfirmBody =>
      'سيُعلَّم الاشتراك بأنه ملغى. يمكنك إعادة تفعيله لاحقاً.';

  @override
  String get subTrackerCancelConfirmCta => 'إلغاء الاشتراك';

  @override
  String subTrackerCancelConfirmTitleParam(String name) {
    return 'إلغاء \"$name\"؟';
  }

  @override
  String get subTrackerCancelledCount => 'ملغي';

  @override
  String get subTrackerCancelledSuccess => 'تم إلغاء الاشتراك';

  @override
  String subTrackerCancelReminder(String date) {
    return 'الإلغاء قبل $date';
  }

  @override
  String get subTrackerCategory => 'الفئة';

  @override
  String get subTrackerCategoryFitness => 'اللياقة';

  @override
  String get subTrackerCategoryInsurance => 'التأمين';

  @override
  String get subTrackerCategoryOther => 'أخرى';

  @override
  String get subTrackerCategorySoftware => 'البرامج';

  @override
  String get subTrackerCategoryStreaming => 'البث';

  @override
  String get subTrackerCategoryUtilities => 'الخدمات';

  @override
  String get subTrackerClearCustomDaysNote =>
      'إيقاف الدورة المخصصة — غيّر دورة الفوترة أيضاً';

  @override
  String get subTrackerClearFilters => 'مسح عوامل التصفية';

  @override
  String get subTrackerColumnAmount => 'المبلغ';

  @override
  String get subTrackerColumnCategory => 'الفئة';

  @override
  String get subTrackerColumnName => 'الاسم';

  @override
  String get subTrackerColumnNextBilling => 'الفوترة التالية';

  @override
  String get subTrackerColumns => 'الأعمدة';

  @override
  String get subTrackerColumnStatus => 'الحالة';

  @override
  String get subTrackerConfirmCancel =>
      'هل أنت متأكد من رغبتك في إلغاء هذا الاشتراك؟';

  @override
  String get subTrackerConfirmDelete =>
      'هل أنت متأكد من رغبتك في حذف هذا الاشتراك؟';

  @override
  String get subTrackerContract2yr => 'سنتان';

  @override
  String get subTrackerContract3yr => '3 سنوات';

  @override
  String get subTrackerContractDuration => 'مدة العقد';

  @override
  String get subTrackerContractDurationOptional => 'مدة العقد (اختياري)';

  @override
  String get subTrackerContractsEndingHeader => 'العقود المنتهية';

  @override
  String get subTrackerCreateTitle => 'إضافة اشتراك';

  @override
  String get subTrackerCurrency => 'العملة';

  @override
  String get subTrackerCurrencyAED => 'درهم إماراتي';

  @override
  String get subTrackerCurrencyCNY => 'يوان صيني';

  @override
  String get subTrackerCurrencyEGP => 'جنيه مصري';

  @override
  String get subTrackerCurrencyEUR => 'يورو';

  @override
  String get subTrackerCurrencyGBP => 'جنيه إسترليني';

  @override
  String get subTrackerCurrencyINR => 'روبية هندية';

  @override
  String get subTrackerCurrencyJPY => 'ين ياباني';

  @override
  String get subTrackerCurrencySAR => 'ريال سعودي';

  @override
  String get subTrackerCurrencyTRY => 'ليرة تركية';

  @override
  String get subTrackerCurrencyUSD => 'دولار أمريكي';

  @override
  String get subTrackerCycleCustom => 'مخصص';

  @override
  String get subTrackerCycleMonthly => 'شهري';

  @override
  String get subTrackerCycleQuarterly => 'ربع سنوي';

  @override
  String get subTrackerCycleWeekly => 'أسبوعي';

  @override
  String get subTrackerCycleYearly => 'سنوي';

  @override
  String get subTrackerDashboardTitle => 'الاشتراكات';

  @override
  String get subTrackerDelete => 'حذف الاشتراك';

  @override
  String subTrackerDeleteConfirmTitleParam(String name) {
    return 'حذف \"$name\"؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String get subTrackerDeletedSuccess => 'تم حذف الاشتراك';

  @override
  String get subTrackerDeleteTooltip => 'حذف';

  @override
  String get subTrackerDetailTitle => 'تفاصيل الاشتراك';

  @override
  String get subTrackerDismiss => 'تجاهل';

  @override
  String get subTrackerDocumentNotes => 'ملاحظات';

  @override
  String subTrackerDocumentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مستند',
      many: '$count مستنداً',
      few: '$count مستندات',
      two: 'مستندان',
      one: 'مستند واحد',
      zero: 'لا توجد مستندات',
    );
    return '$_temp0';
  }

  @override
  String get subTrackerDocumentsHeader => 'المستندات';

  @override
  String get subTrackerDocumentTitle => 'العنوان';

  @override
  String get subTrackerDocumentUrl => 'عنوان URL';

  @override
  String get subTrackerDue => 'مستحق';

  @override
  String get subTrackerDue30d => 'الأيام الـ30 القادمة';

  @override
  String get subTrackerDue7d => 'الأيام الـ7 القادمة';

  @override
  String get subTrackerDueNone => 'أي وقت';

  @override
  String get subTrackerEditTitle => 'تعديل الاشتراك';

  @override
  String get subTrackerEditTooltip => 'تعديل';

  @override
  String get subTrackerEmptyBody => 'تتبّع مدفوعاتك المتكررة في مكان واحد.';

  @override
  String get subTrackerEmptyBodyFiltered => 'حاول تعديل الفلاتر.';

  @override
  String get subTrackerEmptyBodyList => 'أضف اشتراكك الأول للبدء.';

  @override
  String get subTrackerEmptyExpensesBody =>
      'أضف اشتراكات نشطة لعرض سجل إنفاقك.';

  @override
  String get subTrackerEmptyExpensesTitle => 'لا توجد بيانات مصاريف بعد';

  @override
  String get subTrackerErrorDashboard =>
      'تعذّر تحميل الاشتراكات. اسحب للتحديث.';

  @override
  String get subTrackerErrorDetail => 'تعذّر تحميل الاشتراك. حاول مجدداً.';

  @override
  String get subTrackerErrorExpenses => 'تعذّر تحميل المصاريف. حاول مجدداً.';

  @override
  String get subTrackerErrorInvalidNumber => 'الرجاء إدخال رقم صحيح';

  @override
  String get subTrackerErrorList => 'تعذّر تحميل الاشتراكات. حاول مجدداً.';

  @override
  String get subTrackerErrorRequired => 'حقل مطلوب';

  @override
  String get subTrackerExpenses => 'المصاريف';

  @override
  String get subTrackerExpensesTooltip => 'المصاريف';

  @override
  String get subTrackerExportCsv => 'تصدير CSV';

  @override
  String get subTrackerExportFormat => 'التنسيق';

  @override
  String get subTrackerExportJson => 'تصدير JSON';

  @override
  String get subTrackerExportPdf => 'تصدير PDF';

  @override
  String get subTrackerExportScope => 'النطاق';

  @override
  String get subTrackerExportScopeAll => 'الكل (دون حد)';

  @override
  String get subTrackerExportScopeCurrent => 'العرض الحالي';

  @override
  String get subTrackerExportScopeSelected => 'المحدد';

  @override
  String get subTrackerExportShare => 'مشاركة الملف';

  @override
  String get subTrackerExportTitle => 'تصدير';

  @override
  String get subTrackerExportTooltip => 'تصدير';

  @override
  String get subTrackerFilterActive => 'نشط';

  @override
  String get subTrackerFilterAll => 'الكل';

  @override
  String get subTrackerFilterByCategory => 'التصفية حسب الفئة';

  @override
  String get subTrackerFilterByStatus => 'التصفية حسب الحالة';

  @override
  String get subTrackerFilterCancelled => 'ملغي';

  @override
  String get subTrackerFilterPaused => 'متوقف';

  @override
  String get subTrackerFilterTooltip => 'تصفية الاشتراكات';

  @override
  String get subTrackerGeneralInfo => 'معلومات عامة';

  @override
  String get subTrackerImportCommit => 'تنفيذ الاستيراد';

  @override
  String get subTrackerImportFieldRow => 'الحقل';

  @override
  String get subTrackerImportFileTooLarge => 'يتجاوز حجم الملف 5 ميغابايت';

  @override
  String get subTrackerImportHeaderRow => 'عمود CSV';

  @override
  String get subTrackerImportPickFile => 'اختيار ملف CSV';

  @override
  String get subTrackerImportPreview => 'معاينة التعيين';

  @override
  String subTrackerImportRowError(int row, String message) {
    return 'الصف $row: $message';
  }

  @override
  String get subTrackerImportTitle => 'استيراد CSV';

  @override
  String get subTrackerInsightsHeader => 'الرؤى';

  @override
  String get subTrackerInsightsLabel => 'الرؤى';

  @override
  String get subTrackerLastMonthsChart => 'آخر 12 شهراً';

  @override
  String get subTrackerLastMonthTotal => 'الشهر الماضي';

  @override
  String get subTrackerListTooltip => 'كل الاشتراكات';

  @override
  String get subTrackerLoadingDetail => 'جارٍ تحميل الاشتراك...';

  @override
  String get subTrackerLoadingExpenses => 'جارٍ تحميل المصاريف...';

  @override
  String get subTrackerLoadingSubscriptions => 'جارٍ تحميل الاشتراكات...';

  @override
  String get subTrackerLogExpenseTooltip => 'تسجيل كمصروف';

  @override
  String get subTrackerModule => 'تتبع الاشتراكات';

  @override
  String get subTrackerMonthlyExpensesHeader => 'المصاريف الشهرية';

  @override
  String get subTrackerMonthlyHistory => 'السجل الشهري';

  @override
  String get subTrackerMonthlyTotal => 'الإجمالي الشهري';

  @override
  String get subTrackerName => 'الاسم';

  @override
  String get subTrackerNameHint => 'مثال: Netflix';

  @override
  String get subTrackerNameLabel => 'اسم الاشتراك';

  @override
  String get subTrackerNextBilling => 'تاريخ الفاتورة التالية';

  @override
  String get subTrackerNextPaymentLabel => 'التالي:';

  @override
  String get subTrackerNoMatchesBody => 'جرّب تعديل البحث أو عوامل التصفية.';

  @override
  String get subTrackerNoMatchesTitle => 'لم يتم العثور على اشتراكات';

  @override
  String get subTrackerNoResults => 'لا توجد اشتراكات مطابقة';

  @override
  String get subTrackerNoSubscriptions => 'لا توجد اشتراكات بعد';

  @override
  String get subTrackerNotes => 'ملاحظات';

  @override
  String get subTrackerNotesOptional => 'ملاحظات (اختياري)';

  @override
  String get subTrackerNoUpcoming => 'لا توجد تجديدات قادمة';

  @override
  String get subTrackerOpenTooltip => 'فتح';

  @override
  String get subTrackerPause => 'إيقاف الاشتراك';

  @override
  String get subTrackerPauseCta => 'إيقاف الاشتراك مؤقتاً';

  @override
  String get subTrackerPauseError =>
      'تعذّر إيقاف الاشتراك مؤقتاً. حاول مجدداً.';

  @override
  String get subTrackerPauseSubtitle => 'الإيقاف المؤقت يوقف تذكيرات الفوترة.';

  @override
  String get subTrackerPauseSuccess => 'تم إيقاف الاشتراك مؤقتاً';

  @override
  String get subTrackerPauseUntil => 'إيقاف حتى';

  @override
  String get subTrackerPauseUntilToggle => 'إيقاف مؤقت حتى تاريخ';

  @override
  String get subTrackerPaymentHealthHeader => 'حالة الدفع';

  @override
  String get subTrackerPaymentMethod => 'طريقة الدفع';

  @override
  String get subTrackerPeriod1y => 'سنة واحدة';

  @override
  String get subTrackerPeriod2y => 'سنتان';

  @override
  String get subTrackerPeriod6m => '6 أشهر';

  @override
  String get subTrackerPerMonth => '/شهر';

  @override
  String get subTrackerPerMonthFull => '/ شهر';

  @override
  String subTrackerPriceHistoryCurrency(String cycle, String currency) {
    return '$cycle • $currency';
  }

  @override
  String get subTrackerPriceHistoryHeader => 'سجل الأسعار';

  @override
  String get subTrackerProvider => 'المزود';

  @override
  String get subTrackerProviderHint => 'مثال: Netflix Inc.';

  @override
  String get subTrackerProviderOptional => 'المزوّد (اختياري)';

  @override
  String get subTrackerReactivate => 'إعادة تفعيل';

  @override
  String get subTrackerReactivateButton => 'إعادة تفعيل الاشتراك';

  @override
  String get subTrackerReactivatedSuccess => 'تم إعادة تفعيل الاشتراك';

  @override
  String subTrackerRenewalAmount(String amount) {
    return '$amount / شهرياً';
  }

  @override
  String subTrackerRenewalInDays(int days) {
    return 'التجديد خلال $days أيام';
  }

  @override
  String get subTrackerResume => 'استئناف';

  @override
  String get subTrackerResumeButton => 'استئناف الاشتراك';

  @override
  String get subTrackerResumeDate => 'الاستئناف في';

  @override
  String get subTrackerResumedSuccess => 'تم استئناف الاشتراك';

  @override
  String get subTrackerSavedCreate => 'تمت إضافة الاشتراك';

  @override
  String get subTrackerSavedEdit => 'تم تحديث الاشتراك';

  @override
  String get subTrackerSavedViewsApply => 'تطبيق';

  @override
  String get subTrackerSavedViewsSaveAs => 'حفظ الحالي باسم…';

  @override
  String get subTrackerSavedViewsTitle => 'العروض المحفوظة';

  @override
  String get subTrackerSaveError => 'تعذّر حفظ الاشتراك. حاول مجدداً.';

  @override
  String get subTrackerSaveSubscription => 'حفظ الاشتراك';

  @override
  String get subTrackerSearchHint => 'البحث في الاشتراكات...';

  @override
  String get subTrackerSortAmount => 'المبلغ (الأعلى)';

  @override
  String get subTrackerSortBy => 'الترتيب حسب';

  @override
  String get subTrackerSortName => 'الاسم أ–ي';

  @override
  String get subTrackerSortNextBilling => 'الفوترة التالية (الأقرب)';

  @override
  String get subTrackerSpendByCategory => 'الإنفاق حسب الفئة';

  @override
  String get subTrackerStartedAt => 'تاريخ البدء';

  @override
  String get subTrackerStatusActive => 'نشط';

  @override
  String get subTrackerStatusCancelled => 'ملغى';

  @override
  String get subTrackerStatusPaused => 'موقوف مؤقتاً';

  @override
  String get subTrackerSubscriptionsHeader => 'الاشتراكات';

  @override
  String get subTrackerTagAdd => 'إضافة وسم';

  @override
  String get subTrackerTags => 'الوسوم';

  @override
  String get subTrackerUpcoming => 'التجديدات القادمة';

  @override
  String get subTrackerUrl => 'رابط الموقع';

  @override
  String get subTrackerUrlInvalid =>
      'يجب أن يبدأ عنوان URL بـ http:// أو https://';

  @override
  String get subTrackerViewAll => 'عرض الكل';

  @override
  String get subTrackerViewMode => 'View Mode (AR)';

  @override
  String get subTrackerVisibilityHidden => 'مخفي';

  @override
  String get subTrackerVisibilityHome => 'الرئيسية';

  @override
  String get subTrackerVisibilityShared => 'مشترك';

  @override
  String get subTrackerWidgetTitle => 'الاشتراكات';

  @override
  String get subTrackerYearlyTotal => 'الإجمالي السنوي';

  @override
  String get suppliesAddItem => 'إضافة عنصر مستلزمات';

  @override
  String get suppliesCategoriesTitle => 'فئات المستلزمات';

  @override
  String get suppliesItemsTitle => 'عناصر المستلزمات';

  @override
  String get suppliesModule => 'المستلزمات';

  @override
  String get suppliesModuleDescription =>
      'إدارة المواد الاستهلاكية غير الغذائية ومستلزمات المنزل';

  @override
  String get suppliesRestockAction => 'إعادة التخزين';

  @override
  String get tabActivity => 'النشاط';

  @override
  String get tabConditionHistory => 'سجل الحالة';

  @override
  String get tabDetails => 'التفاصيل';

  @override
  String get tabLending => 'الإعارة';

  @override
  String get tabMaintenance => 'الصيانة';

  @override
  String get tagsMenuDelete => 'حذف العلامة';

  @override
  String get tagsMenuEdit => 'تعديل العلامة';

  @override
  String tagsMoreActions(String name) {
    return 'المزيد من الإجراءات لـ$name';
  }

  @override
  String get tagsNewTag => 'علامة جديدة';

  @override
  String get templatesBadgeAuto => 'تلقائي';

  @override
  String get templatesBadgePaused => 'متوقّف';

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
  String get templatesCardScheduleDaily => 'يوميًا';

  @override
  String templatesCardScheduleEveryN(int n) {
    return 'كل $n أيام';
  }

  @override
  String get templatesCardScheduleMonthly => 'شهريًا';

  @override
  String templatesCardScheduleNext(String date) {
    return 'التالي: $date';
  }

  @override
  String get templatesCardScheduleWeekly => 'أسبوعيًا';

  @override
  String get templatesCardScheduleYearly => 'سنويًا';

  @override
  String get templatesCardTagsEmpty => 'لا توجد وسوم';

  @override
  String get templatesClearFilters => 'مسح الفلاتر';

  @override
  String get templatesCreateAction => 'إنشاء قالب';

  @override
  String get templatesNewTemplate => 'قالب جديد';

  @override
  String get templatesUse => 'استخدام';

  @override
  String get templatesCreatedSnackbar => 'تم إنشاء القالب';

  @override
  String get templatesCreateError => 'تعذّر إنشاء القالب. أعد المحاولة.';

  @override
  String get templatesCreateItemAction => 'إنشاء عنصر';

  @override
  String get templatesCreateItemError =>
      'تعذّر إنشاء عنصر من القالب. أعد المحاولة.';

  @override
  String get templatesCreateTitle => 'إنشاء قالب';

  @override
  String get templatesDeleteAction => 'حذف القالب';

  @override
  String get templatesDeleteConfirmAction => 'حذف القالب';

  @override
  String templatesDeleteConfirmBody(String name) {
    return 'سيتم حذف \"$name\" نهائياً.';
  }

  @override
  String get templatesDeleteConfirmCancel => 'الاحتفاظ بالقالب';

  @override
  String get templatesDeleteConfirmTitle => 'حذف القالب؟';

  @override
  String get templatesDeletedSnackbar => 'تم حذف القالب';

  @override
  String get templatesDeleteError => 'تعذّر حذف القالب. أعد المحاولة.';

  @override
  String get templatesDuplicateAction => 'تكرار القالب';

  @override
  String get templatesDuplicatedSnackbar => 'تم تكرار القالب';

  @override
  String get templatesDuplicateError => 'تعذّر تكرار القالب. أعد المحاولة.';

  @override
  String get templatesEditAction => 'تعديل القالب';

  @override
  String get templatesEditTitle => 'تعديل القالب';

  @override
  String get templatesEmptyBody =>
      'تظهر القوالب هنا. أنشئ قالباً لإعادة استخدام إعدادات العناصر.';

  @override
  String get templatesEmptyTitle => 'لا توجد قوالب';

  @override
  String get templatesExportAction => 'تصدير';

  @override
  String templatesExportSnackbar(int count) {
    return 'تم تصدير $count قالبًا';
  }

  @override
  String get templatesFieldDescription => 'الوصف';

  @override
  String get templatesFieldName => 'اسم القالب';

  @override
  String get templatesFieldNameRequired => 'اسم القالب مطلوب.';

  @override
  String get templatesFilterAll => 'الكل';

  @override
  String get templatesFilterExpense => 'مصروف';

  @override
  String get templatesFilterIncome => 'دخل';

  @override
  String get templatesFilterLabel => 'تصفية';

  @override
  String get templatesFilterModifyBalance => 'تعديل الرصيد';

  @override
  String get templatesFilterTransferIn => 'تحويل وارد';

  @override
  String get templatesFilterTransferOut => 'تحويل صادر';

  @override
  String get templatesImportAction => 'استيراد';

  @override
  String get templatesImportFailed => 'فشل الاستيراد. تحقق من تنسيق JSON.';

  @override
  String get templatesImportInvalidJson => 'ملف JSON غير صالح.';

  @override
  String templatesImportSuccess(int imported, int failed) {
    return 'تم استيراد $imported قالبًا، وفشل $failed.';
  }

  @override
  String templatesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get templatesItemCreatedSnackbar => 'تم إنشاء عنصر من القالب';

  @override
  String get templatesLoadError =>
      'تعذّر تحميل القوالب. اسحب للأسفل للمحاولة مجدداً.';

  @override
  String get templatesModule => 'القوالب';

  @override
  String get templatesNoMatchBody =>
      'عدّل البحث أو الفلاتر لرؤية مزيد من القوالب.';

  @override
  String get templatesNoMatchTitle => 'لا توجد قوالب مطابقة';

  @override
  String get templatesSaveAction => 'حفظ القالب';

  @override
  String get templatesSearchHint => 'بحث في القوالب';

  @override
  String get templatesSortAmount => 'المبلغ';

  @override
  String get templatesSortAsc => 'تصاعدي';

  @override
  String get templatesSortDesc => 'تنازلي';

  @override
  String get templatesSortLabel => 'ترتيب';

  @override
  String get templatesSortName => 'الاسم';

  @override
  String get templatesSortNextRun => 'التشغيل التالي';

  @override
  String get templatesSortTransactionType => 'النوع';

  @override
  String get templatesStatAutoExecute => 'تنفيذ تلقائي';

  @override
  String get templatesStatNormal => 'عادي';

  @override
  String get templatesStatPaused => 'متوقّف';

  @override
  String get templatesStatScheduled => 'مجدول';

  @override
  String get templatesStatTotal => 'الإجمالي';

  @override
  String get templatesTabNormal => 'عادي';

  @override
  String get templatesTabScheduled => 'مجدول';

  @override
  String get templatesUpdatedSnackbar => 'تم تحديث القالب';

  @override
  String get templatesUpdateError => 'تعذّر تحديث القالب. أعد المحاولة.';

  @override
  String get templatesFieldComment => 'تعليق';

  @override
  String get templatesFieldTransactionType => 'النوع';

  @override
  String get templatesFieldAmount => 'المبلغ';

  @override
  String get templatesFieldAmountRequired => 'المبلغ مطلوب';

  @override
  String get templatesFieldAccount => 'الحساب';

  @override
  String get templatesFieldCategory => 'الفئة';

  @override
  String get templatesFieldRelatedAccount => 'الحساب الوجهة';

  @override
  String get templatesFieldAutoExecute => 'تنفيذ تلقائي';

  @override
  String get templatesFieldIsActive => 'نشط';

  @override
  String get templatesFieldIsScheduled => 'مجدول';

  @override
  String get templatesFieldScheduleType => 'نوع الجدولة';

  @override
  String get templatesFieldInterval => 'الفاصل';

  @override
  String get templatesFieldEveryNHelper => 'تكرار كل N يوم';

  @override
  String get templatesFieldDaysOfWeek => 'أيام الأسبوع';

  @override
  String get templatesFieldDayOfMonth => 'يوم الشهر';

  @override
  String get templatesFieldMonthAnchor => 'مرساة الشهر';

  @override
  String get templatesFieldDayAnchor => 'مرساة اليوم';

  @override
  String get templatesFieldTimezone => 'المنطقة الزمنية';

  @override
  String get templatesFieldStartDate => 'تاريخ البدء (epoch ms)';

  @override
  String get templatesFieldEndDate => 'تاريخ الانتهاء (epoch ms)';

  @override
  String get templatesFieldOccurrenceCount => 'عدد مرات التكرار';

  @override
  String get templatesFieldNextTime => 'التشغيل التالي (epoch ms)';

  @override
  String get templatesFieldNextTimeRequired => 'تاريخ التشغيل التالي مطلوب';

  @override
  String get templatesFieldTagsTitle => 'الوسوم';

  @override
  String get templatesFieldTypeIncome => 'دخل';

  @override
  String get templatesFieldTypeExpense => 'مصروف';

  @override
  String get templatesFieldTypeTransfer => 'تحويل';

  @override
  String get templatesFieldTypeModifyBalance => 'تعديل الرصيد';

  @override
  String get templatesFieldTypeDaily => 'يومياً';

  @override
  String get templatesFieldTypeWeekly => 'أسبوعياً';

  @override
  String get templatesFieldTypeMonthly => 'شهرياً';

  @override
  String get templatesFieldTypeYearly => 'سنوياً';

  @override
  String templatesFieldTypeEveryN(int n) {
    return 'كل $n أيام';
  }

  @override
  String get templatesErrorAmountMissing => 'المبلغ مطلوب';

  @override
  String get templatesErrorAmountNumeric => 'يجب أن يكون المبلغ رقماً';

  @override
  String get templatesErrorAmountNegative => 'لا يمكن أن يكون المبلغ سالباً';

  @override
  String get templatesErrorTransferDest => 'الحساب الوجهة مطلوب';

  @override
  String get templatesErrorTransferSame =>
      'يجب أن يكون حساب المصدر مختلفاً عن الوجهة';

  @override
  String get templatesErrorInterval => 'يجب أن يكون الفاصل رقماً موجباً';

  @override
  String get templatesFormPreview => 'معاينة الجدولة';

  @override
  String get templatesWeekdayMon => 'الإثنين';

  @override
  String get templatesWeekdayTue => 'الثلاثاء';

  @override
  String get templatesWeekdayWed => 'الأربعاء';

  @override
  String get templatesWeekdayThu => 'الخميس';

  @override
  String get templatesWeekdayFri => 'الجمعة';

  @override
  String get templatesWeekdaySat => 'السبت';

  @override
  String get templatesWeekdaySun => 'الأحد';

  @override
  String get templatesTagsUngrouped => 'أخرى';

  @override
  String templatesTagsSelectedCount(int n) {
    return '$n مختار';
  }

  @override
  String get termsOfServiceLabel => 'شروط الخدمة';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeLabel => 'المظهر';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeSystem => 'النظام';

  @override
  String get threeDPrintingModule => 'الطباعة ثلاثية الأبعاد';

  @override
  String get toastModuleDisabled => 'تم تعطيل الوحدة في الإعدادات → الوحدات';

  @override
  String get toolsBackupExport => 'تصدير نسخة احتياطية';

  @override
  String get toolsBackupExportError =>
      'فشل تصدير النسخة الاحتياطية. حاول مجددًا.';

  @override
  String get toolsBackupExportFailed => 'فشل تصدير النسخة الاحتياطية.';

  @override
  String get toolsBackupExporting => 'جارٍ التصدير…';

  @override
  String get toolsBackupExportSuccess => 'تم تصدير النسخة الاحتياطية.';

  @override
  String get toolsBackupImport => 'استيراد نسخة احتياطية';

  @override
  String get toolsBackupImportCta => 'استيراد';

  @override
  String get toolsBackupImportError =>
      'فشل استيراد النسخة الاحتياطية. حاول مجددًا.';

  @override
  String get toolsBackupImporting => 'جارٍ الاستيراد…';

  @override
  String get toolsBackupImportStrategy => 'استراتيجية الاستيراد';

  @override
  String get toolsBackupImportSuccess => 'تم استيراد النسخة الاحتياطية.';

  @override
  String get toolsBackupSelectAll => 'تحديد الكل';

  @override
  String get toolsBackupSelectModules => 'اختر الوحدات للتصدير';

  @override
  String get toolsBackupStrategyMerge => 'دمج (إضافة جديد، الاحتفاظ بالموجود)';

  @override
  String get toolsBackupStrategyReplace => 'استبدال (الكتابة فوق الموجود)';

  @override
  String get toolsBackupStrategySkip => 'تخطي المكررات';

  @override
  String get toolsContinue => 'متابعة';

  @override
  String get toolsCsvImportSuccess => 'تم استيراد ملف CSV.';

  @override
  String get toolsDeselectAll => 'إلغاء تحديد الكل';

  @override
  String get toolsExport => 'تصدير';

  @override
  String get toolsImportFailed => 'فشل الاستيراد.';

  @override
  String get toolsImportStrategy => 'استراتيجية الاستيراد';

  @override
  String get toolsImportStrategyMerge =>
      'دمج — إضافة الجديد والاحتفاظ بالموجود';

  @override
  String get toolsImportStrategyReplace =>
      'استبدال — الكتابة فوق جميع البيانات';

  @override
  String get toolsImportStrategySkip => 'تخطي المكررات — إضافة الجديد فقط';

  @override
  String get toolsOperationDone => 'تم.';

  @override
  String get toolsOperationFailed => 'فشلت العملية.';

  @override
  String get toolsSectionBackup => 'النسخ الاحتياطي';

  @override
  String get toolsSectionCsv => 'استيراد / تصدير CSV';

  @override
  String get toolsSectionDangerZone => 'منطقة الخطر';

  @override
  String get toolsSectionUtilities => 'الأدوات المساعدة';

  @override
  String get toolsSelectAll => 'تحديد الكل';

  @override
  String get toolsSelectModules => 'تحديد الوحدات';

  @override
  String get toolsTile => 'الأدوات';

  @override
  String get toolsTitle => 'الأدوات';

  @override
  String get toolsUtilityCreateThumbnails => 'إنشاء الصور المصغرة';

  @override
  String get toolsUtilityEnsureAssetIds => 'ضمان معرّفات الأصول';

  @override
  String get toolsUtilityError => 'فشلت الأداة المساعدة. حاول مجددًا.';

  @override
  String get toolsUtilityRunning => 'جارٍ التشغيل…';

  @override
  String get toolsUtilitySetPrimaryPhotos => 'تعيين الصور الأساسية';

  @override
  String get toolsUtilitySuccess => 'اكتملت الأداة المساعدة.';

  @override
  String get toolsUtilityZeroDatetimes => 'إعادة ضبط التواريخ';

  @override
  String get toolsWipeBody => 'يحذف جميع عناصر هذه المجموعة نهائيًا.';

  @override
  String get toolsWipeConfirm => 'حذف جميع العناصر';

  @override
  String get toolsWipeConfirmLabel => 'اكتب DELETE للتأكيد';

  @override
  String get toolsWipeError => 'فشل المسح. حاول مجددًا.';

  @override
  String get toolsWipeFailed => 'فشل المسح.';

  @override
  String get toolsWipeInventory => 'تم مسح المخزون.';

  @override
  String get toolsWipeSuccess => 'تم مسح المخزون.';

  @override
  String get toolsWipeTitle => 'مسح المخزون';

  @override
  String get torchToggleSemanticOff => 'إيقاف المصباح';

  @override
  String get torchToggleSemanticOn => 'تشغيل المصباح';

  @override
  String totalItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String totalValue(String value) {
    return 'القيمة الإجمالية: $value';
  }

  @override
  String get trashDeleteForever => 'حذف نهائي';

  @override
  String get trashDeleteForeverConfirm => 'حذف نهائي';

  @override
  String get trashDeleteForeverConfirmBody =>
      'سيُحذف هذا العنصر نهائيًا ولا يمكن استرجاعه.';

  @override
  String get trashDeleteForeverConfirmTitle => 'حذف نهائي؟';

  @override
  String get trashDeleteForeverError => 'تعذّر حذف العنصر. حاول مجددًا.';

  @override
  String get trashDeleteForeverSuccess => 'تم الحذف النهائي للعنصر.';

  @override
  String get trashEmpty => 'المهملات فارغة.';

  @override
  String get trashEmptyHint => 'تظهر العناصر المحذوفة هنا ويمكن استعادتها.';

  @override
  String get trashLoadError => 'تعذّر تحميل المهملات.';

  @override
  String get trashRestore => 'استعادة';

  @override
  String get trashRestoreAll => 'استعادة الكل';

  @override
  String get trashRestoreAllConfirm => 'استعادة الكل';

  @override
  String get trashRestoreAllConfirmBody =>
      'سيتم استعادة جميع العناصر في المهملات إلى المخزون.';

  @override
  String get trashRestoreAllConfirmTitle => 'استعادة جميع العناصر؟';

  @override
  String get trashRestoreError => 'تعذّرت استعادة العنصر. حاول مجددًا.';

  @override
  String get trashRestoreSuccess => 'تم استعادة العنصر.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count يومًا',
      few: 'بقيت $count أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
      zero: 'اليوم الأخير',
    );
    return '$_temp0';
  }

  @override
  String get trashRetry => 'إعادة المحاولة';

  @override
  String get trashTile => 'المهملات';

  @override
  String get trashTitle => 'المهملات';

  @override
  String get trashViewBin => 'عرض المهملات';

  @override
  String get tryLoadingAgain => 'حاول التحميل مرة أخرى';

  @override
  String get twoFactorBackendError =>
      'تعذر على هومي التحقق من هذا الرمز. افحصه وحاول مرة أخرى.';

  @override
  String get twoFactorCodeLabel => 'رمز المصادقة';

  @override
  String get twoFactorCodeRequired => 'يرجى إدخال رمز المصادقة';

  @override
  String get twoFactorLoading => 'جارٍ التحقق من الرمز...';

  @override
  String get twoFactorSubtitle =>
      'أدخل الرمز المكون من 6 أرقام من تطبيق المصادقة.';

  @override
  String get twoFactorTitle => 'التحقق بخطوتين';

  @override
  String unreviewedConflictsBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعارضات غير مُراجَعة',
      one: 'تعارض واحد غير مُراجَع',
    );
    return '$_temp0';
  }

  @override
  String get updatedAt => 'تم التحديث';

  @override
  String get updatePassword => 'تحديث كلمة المرور';

  @override
  String get upgradeToUnlock => 'ترقية لفتح';

  @override
  String get useAuthenticatorCode => 'استخدم رمز تطبيق المصادقة';

  @override
  String get useRecoveryCode => 'استخدم رمز الاسترداد';

  @override
  String get utilities => 'المرافق';

  @override
  String get utilitiesAddContractCta => 'إضافة عقد';

  @override
  String get utilitiesAddContractTitle => 'إضافة عقد';

  @override
  String get utilitiesAddDeviceTooltip => 'إضافة جهاز';

  @override
  String get utilitiesAddMeterTitle => 'إضافة عدّاد';

  @override
  String get utilitiesAddFirstReading => 'إضافة القراءة الأولى';

  @override
  String get utilitiesAddFirstContract => 'إضافة العقد الأول';

  @override
  String get utilitiesOnboardingSkip => 'التخطي الآن';

  @override
  String get utilitiesViewList => 'عرض القائمة';

  @override
  String get utilitiesViewGrid => 'عرض الشبكة';

  @override
  String get utilitiesViewTable => 'عرض الجدول';

  @override
  String get utilitiesDashboardSubtitle =>
      'راقب الاستهلاك والتكاليف والعدّادات المتصلة.';

  @override
  String get utilitiesGlassReading => 'قراءة';

  @override
  String utilitiesGlassAddReadingFor(String name) {
    return 'أضف قراءة لـ $name';
  }

  @override
  String utilitiesGlassCostSoFar(String cost) {
    return 'حوالي $cost حتى الآن';
  }

  @override
  String utilitiesGlassChangeLess(int percent, String period) {
    return 'أقل بنسبة $percent٪ من $period';
  }

  @override
  String utilitiesGlassChangeMore(int percent, String period) {
    return 'أكثر بنسبة $percent٪ من $period';
  }

  @override
  String utilitiesGlassChangeSame(String period) {
    return 'بنفس مستوى $period';
  }

  @override
  String get utilitiesGlassPreviousPeriod => 'الفترة السابقة';

  @override
  String get utilitiesGlassUsedThisPeriod => 'الاستهلاك في هذه الفترة';

  @override
  String get utilitiesGlassRecentMonths => 'الأشهر الأخيرة';

  @override
  String get utilitiesGlassReadingSheetTitle => 'أضف قراءة عدّاد';

  @override
  String get utilitiesGlassTakePhoto => 'التقط صورة للعدّاد';

  @override
  String get utilitiesGlassOrType => 'أو اكتب الرقم';

  @override
  String utilitiesGlassFoundInPhoto(String value) {
    return 'تم العثور على $value في الصورة';
  }

  @override
  String get utilitiesGlassViewAllReadings => 'عرض كل القراءات';

  @override
  String get utilitiesGlassReadingSaved => 'تم حفظ القراءة';

  @override
  String get utilitiesGlassYourContract => 'عقدك';

  @override
  String utilitiesGlassPerUnit(String price, String unit) {
    return '$price لكل $unit';
  }

  @override
  String get utilitiesContractSectionBasicDescription => 'حدّد المزوّد والعقد.';

  @override
  String get utilitiesContractSectionBillingDescription =>
      'اختر كيفية احتساب الرسوم.';

  @override
  String get utilitiesContractSectionDatesDescription =>
      'حدّد دورة الفوترة ومدة العقد.';

  @override
  String get utilitiesContractSectionRatesDescription =>
      'أدخل الأسعار والحصص والرسوم الثابتة.';

  @override
  String get utilitiesContractSectionOtherDescription =>
      'أضف ملاحظات اختيارية لهذا العقد.';

  @override
  String get utilitiesPaymentDeleteTitle => 'إزالة هذه الدفعة؟';

  @override
  String get utilitiesPaymentDeleteBody => 'ستُزال هذه الدفعة اليدوية نهائياً.';

  @override
  String get utilitiesPrepaymentDeleteTitle => 'إزالة هذا التعديل؟';

  @override
  String get utilitiesPrepaymentDeleteBody =>
      'سيُزال تعديل الدفعة المقدمة نهائياً.';

  @override
  String get utilitiesContractCurrencyCodeHint => 'EUR';

  @override
  String utilitiesMetricSemantics(String label, String value) {
    return '$label: $value';
  }

  @override
  String get utilitiesMeterCreatedTitle => 'تم إنشاء العدّاد';

  @override
  String get utilitiesMeterCreatedBody =>
      'أضف قراءة أولى أو عقداً لمتابعة الإعداد.';

  @override
  String get utilitiesAddMeterTooltip => 'إضافة عدّاد';

  @override
  String get utilitiesAddReadingTitle => 'إضافة قراءة';

  @override
  String get utilitiesAddReadingTooltip => 'إضافة قراءة';

  @override
  String get utilitiesBillingModelAllowance => 'بدل';

  @override
  String get utilitiesBillingModelAllowanceDesc =>
      'بدل ثابت مع رسوم على الزيادة فوق الحد المشمول.';

  @override
  String get utilitiesBillingModelFlatRate => 'سعر موحّد';

  @override
  String get utilitiesBillingModelFlatRateDesc => 'سعر موحّد لكامل الدورة.';

  @override
  String get utilitiesBillingModelPerUnit => 'لكل وحدة';

  @override
  String get utilitiesBillingModelPerUnitDesc => 'فوترة لكل وحدة مستهلكة.';

  @override
  String utilitiesCardBalance(String value) {
    return 'الرصيد $value';
  }

  @override
  String get utilitiesCardBalanceOk => 'ضمن المسار';

  @override
  String get utilitiesCardBalanceShortfall => 'عجز';

  @override
  String get utilitiesCardBalanceUnknown => '—';

  @override
  String get utilitiesCardBalanceWarning => 'منخفض';

  @override
  String utilitiesCardConsumed(String value, String unit) {
    return '$value $unit';
  }

  @override
  String utilitiesCardCostToDate(String value) {
    return 'التكلفة $value';
  }

  @override
  String get utilitiesCardLoadingStats => 'جارٍ تحميل الإحصائيات…';

  @override
  String get utilitiesClearFilters => 'مسح عوامل التصفية';

  @override
  String get utilitiesClearSearchTooltip => 'مسح البحث';

  @override
  String get utilitiesColorPickerTitle => 'اختر لوناً';

  @override
  String utilitiesComparisonDelta(Object percent) {
    return '$percent';
  }

  @override
  String get utilitiesContractActive => 'نشط';

  @override
  String utilitiesContractActiveBadgeSemantics(
    String provider,
    String billingModel,
    String cycle,
  ) {
    return '$provider، $billingModel، $cycle، نشط';
  }

  @override
  String get utilitiesContractAllowanceAmount => 'البدل';

  @override
  String get utilitiesContractAllowanceAmountRequired => 'أدخل مبلغ البدل';

  @override
  String get utilitiesContractAllowanceHint =>
      'الوحدات المشمولة في العقد (مثال: كيلوواط/ساعة، م³)';

  @override
  String get utilitiesContractAllowanceUnit => 'الوحدة';

  @override
  String utilitiesContractAllowanceWarnDesc(int percent) {
    return 'تنبيه عند استخدام $percent% من البدل.';
  }

  @override
  String get utilitiesContractAllowanceWarnPercent => 'نسبة تنبيه البدل %';

  @override
  String get utilitiesContractAutoRenew => 'تجديد تلقائي';

  @override
  String get utilitiesContractAutoRenewHelp =>
      'يحدد ما إذا كان العقد يتجدد تلقائياً عند انتهائه. مثال: تحقق مما إذا كان يمتد تلقائياً لسنة أخرى.';

  @override
  String get utilitiesContractBasePrice => 'السعر الأساسي';

  @override
  String get utilitiesContractBasePriceDesc =>
      'السعر الأساسي المتكرر لهذا العقد.';

  @override
  String get utilitiesContractBasePriceHelp =>
      'التكلفة الأساسية الثابتة لكل دورة فوترة بغض النظر عن الاستهلاك. مثال: رسم أساسي ثابت قدره 10 دولارات شهرياً.';

  @override
  String get utilitiesContractBillingAnnual => 'سنوي';

  @override
  String get utilitiesContractBillingCustom => 'مخصص';

  @override
  String get utilitiesContractBillingCycle => 'دورة الفوترة';

  @override
  String get utilitiesContractBillingCycleRequired => 'اختر دورة فوترة';

  @override
  String get utilitiesContractBillingModel => 'نموذج الفوترة';

  @override
  String get utilitiesContractBillingModelRequired => 'اختر نموذج الفوترة';

  @override
  String get utilitiesContractBillingMonthly => 'شهري';

  @override
  String get utilitiesContractBillingQuarterly => 'ربعي';

  @override
  String get utilitiesContractCancel => 'إلغاء';

  @override
  String get utilitiesContractCostTierRules => 'قواعد شرائح التكلفة';

  @override
  String get utilitiesContractCurrency => 'العملة';

  @override
  String get utilitiesContractCurrencyChf => 'CHF — فرنك سويسري';

  @override
  String get utilitiesContractCurrencyCustom => 'أخرى — أدخل رمزاً من 3 أحرف';

  @override
  String get utilitiesContractCurrencyEur => 'EUR — يورو';

  @override
  String get utilitiesContractCurrencyGbp => 'GBP — جنيه إسترليني';

  @override
  String get utilitiesContractCurrencyHelp =>
      'العملة المستخدمة للفوترة. مثال: «USD» أو «EUR».';

  @override
  String get utilitiesContractCurrencyRequired => 'أدخل رمز العملة';

  @override
  String get utilitiesContractCurrencyUsd => 'USD — دولار أمريكي';

  @override
  String get utilitiesContractEndDate => 'تاريخ الانتهاء';

  @override
  String get utilitiesContractEndDateInvalid =>
      'يجب أن يكون تاريخ الانتهاء بعد تاريخ البدء';

  @override
  String get utilitiesContractFieldHelpTitle => 'مساعدة';

  @override
  String get utilitiesContractInactive => 'غير نشط';

  @override
  String utilitiesContractInactiveBadgeSemantics(
    String provider,
    String billingModel,
    String cycle,
  ) {
    return '$provider، $billingModel، $cycle، غير نشط';
  }

  @override
  String get utilitiesContractIncludedUnits => 'الوحدات المشمولة';

  @override
  String get utilitiesContractIncludedUnitsDesc =>
      'الوحدات المشمولة قبل احتساب الزيادة.';

  @override
  String get utilitiesContractIncludedUnitsHelp =>
      'كمية الاستهلاك المشمولة في السعر الأساسي لكل دورة فوترة. مثال: 1000 كيلوواط ساعة سنوياً أو 100 كيلوواط ساعة شهرياً.';

  @override
  String get utilitiesContractLoadError => 'تعذّر تحميل العقود. اسحب للتحديث.';

  @override
  String get utilitiesContractNotes => 'ملاحظات';

  @override
  String get utilitiesContractNotesHelp =>
      'أي معلومات أو تذكيرات إضافية بشأن هذا العقد. مثال: «اتصل بالدعم قبل التجديد لطلب خصم».';

  @override
  String get utilitiesContractNotesTooLong => 'الحد الأقصى 500 حرف';

  @override
  String get utilitiesContractNumber => 'رقم العقد';

  @override
  String get utilitiesContractNumberHelp =>
      'رقم حسابك أو عقدك لدى مزود الخدمة. مثال: «ACC-123456789».';

  @override
  String get utilitiesContractNumberTooLong => 'الحد الأقصى 64 حرفاً';

  @override
  String get utilitiesContractOverageRate => 'سعر الزيادة';

  @override
  String get utilitiesContractOverageRateHelp =>
      'تكلفة الوحدة التي تُطبق بعد تجاوز الوحدات المشمولة فقط. مثال: 0.20 لكل كيلوواط ساعة بعد أول 100 كيلوواط ساعة.';

  @override
  String get utilitiesContractPeriodKind => 'دورة الفوترة';

  @override
  String get utilitiesContractPeriodKindHelp =>
      'وتيرة إصدار الفاتورة. مثال: شهرياً أو كل ثلاثة أشهر أو سنوياً.';

  @override
  String get utilitiesContractPeriodKindRequired => 'اختر دورة الفوترة';

  @override
  String get utilitiesContractPeriodStart => 'بداية الدورة';

  @override
  String get utilitiesContractPeriodStartHelp =>
      'تاريخ بدء دورة الفوترة. مثال: إذا كانت الفاتورة تصدر في اليوم الخامس عشر من كل شهر، فاختر اليوم 15.';

  @override
  String get utilitiesContractPeriodStartRequired => 'اختر تاريخ بداية الدورة';

  @override
  String get utilitiesContractPrepayment => 'الدفع المسبق';

  @override
  String get utilitiesContractPrepaymentCycle => 'دورة الدفع المسبق';

  @override
  String get utilitiesContractPrepaymentCycleHelp =>
      'وتيرة دفع الدفعة المقدمة. مثال: شهرياً أو كل ثلاثة أشهر.';

  @override
  String get utilitiesContractPrepaymentDesc =>
      'قيمة القسط (Abschlag) المدفوع في كل دورة.';

  @override
  String get utilitiesContractPrepaymentHelp =>
      'المبلغ التقديري الذي تدفعه مقدماً في كل دورة. مثال: 50 دولاراً شهرياً.';

  @override
  String get utilitiesContractProvider => 'المزوّد';

  @override
  String get utilitiesContractProviderHelp =>
      'اسم الشركة المزودة للخدمة. مثال: شركة الكهرباء المحلية أو «Vodafone».';

  @override
  String get utilitiesContractProviderRequired => 'أدخل اسم المزوّد';

  @override
  String get utilitiesContractSave => 'حفظ';

  @override
  String get utilitiesContractSaveChanges => 'حفظ التغييرات';

  @override
  String get utilitiesContractSavedSuccess => 'تم حفظ العقد';

  @override
  String get utilitiesContractSaveError => 'تعذّر حفظ العقد. حاول مجدداً.';

  @override
  String get utilitiesContractSaving => 'جارٍ الحفظ…';

  @override
  String get utilitiesContractSearchEmpty => 'لا توجد عقود تطابق بحثك';

  @override
  String get utilitiesContractSearchHint => 'البحث عن طريق المزود أو الرقم...';

  @override
  String get utilitiesContractSectionBasic => 'المعلومات الأساسية';

  @override
  String get utilitiesContractSectionDates => 'الفوترة والتواريخ';

  @override
  String get utilitiesContractSectionOther => 'معلومات أخرى';

  @override
  String get utilitiesContractSectionRates => 'الأسعار والحصص';

  @override
  String get utilitiesContractsEmpty => 'لا توجد عقود بعد';

  @override
  String get utilitiesContractsEmptyBody =>
      'أضف عقداً لتتبع الأسعار والبدلات والرسوم الثابتة لهذا العدّاد.';

  @override
  String get utilitiesContractsEmptyInline =>
      'لا توجد عقود مرتبطة بهذا العدّاد.';

  @override
  String get utilitiesContractsManageCta => 'إدارة العقود';

  @override
  String get utilitiesContractsNoContractSelected =>
      'لم يُحدَّد عقد — التعديلات والدفعات غير متاحة حتى تُرفق عقداً.';

  @override
  String get utilitiesContractsRowLabel => 'العقود';

  @override
  String get utilitiesContractsSectionTitle => 'العقود';

  @override
  String get utilitiesContractStandingCharge => 'الرسوم الثابتة';

  @override
  String get utilitiesContractStandingChargeCycle => 'دورة الرسوم الثابتة';

  @override
  String get utilitiesContractStandingChargeCycleHelp =>
      'وتيرة احتساب الرسم الثابت. مثال: يومياً أو شهرياً.';

  @override
  String get utilitiesContractStandingChargeDesc =>
      'رسم ثابت متكرر يفرضه المزوّد.';

  @override
  String get utilitiesContractStandingChargeHelp =>
      'رسم ثابت تدفعه مقابل إبقاء الخدمة فعالة بغض النظر عن مقدار الاستهلاك. مثال: 0.50 يومياً أو 15 شهرياً.';

  @override
  String get utilitiesContractStandingChargeInvalid =>
      'أدخل رسوماً ثابتة غير سالبة';

  @override
  String get utilitiesContractStartDate => 'تاريخ البدء';

  @override
  String get utilitiesContractsTitle => 'العقود';

  @override
  String get utilitiesContractUnitRate => 'سعر الوحدة';

  @override
  String get utilitiesContractUnitRateDesc =>
      'تكلفة كل وحدة إضافية (فوق البدل).';

  @override
  String get utilitiesContractUnitRateHelp =>
      'تكلفة وحدة الاستهلاك الواحدة. مثال: 0.15 لكل كيلوواط ساعة.';

  @override
  String get utilitiesContractUpdatedSuccess => 'تم تحديث العقد';

  @override
  String get utilitiesContractValidFrom => 'صالح من';

  @override
  String get utilitiesContractValidFromFutureError =>
      'لا يمكن أن يكون في المستقبل';

  @override
  String get utilitiesContractValidFromHelp =>
      'التاريخ الذي يبدأ فيه سريان العقد. مثال: يوم تركيب الخدمة.';

  @override
  String get utilitiesContractValidFromRequired => 'اختر تاريخ السريان';

  @override
  String get utilitiesContractValidUntil => 'صالح حتى';

  @override
  String get utilitiesContractValidUntilHelp =>
      'التاريخ الذي ينتهي فيه العقد. مثال: 31 ديسمبر 2026. اتركه فارغاً إذا كان العقد غير محدد المدة.';

  @override
  String get utilitiesContractValidUntilInPastError =>
      'لا يمكن أن يسبق تاريخ السريان';

  @override
  String get utilitiesCostBreakdownBase => 'أساسي';

  @override
  String get utilitiesCostBreakdownOverage => 'زيادة';

  @override
  String get utilitiesCostBreakdownStanding => 'ثابت';

  @override
  String get utilitiesCostBreakdownTotal => 'الإجمالي';

  @override
  String get utilitiesCostEngineConsumed => 'المستهلك';

  @override
  String get utilitiesCostEngineCost => 'التكلفة';

  @override
  String utilitiesCostEngineDaysRemaining(int days) {
    return '~$days يوم متبقٍ';
  }

  @override
  String get utilitiesCostEngineLoadError =>
      'تعذّر تحميل محرك التكلفة. اسحب للتحديث.';

  @override
  String get utilitiesCostEnginePrepayBalance => 'رصيد الدفع المسبق';

  @override
  String get utilitiesCostEngineProjection => 'متوقع';

  @override
  String get utilitiesCostEngineRowLabel => 'محرك التكلفة';

  @override
  String get utilitiesCostEngineTitle => 'محرك التكلفة';

  @override
  String get utilitiesCreateAddAnother => 'إنشاء وإضافة عدّاد آخر';

  @override
  String get utilitiesCsvExportAction => 'تصدير CSV';

  @override
  String get utilitiesCsvExportError => 'تعذّر تصدير CSV. حاول مجدداً.';

  @override
  String get utilitiesCsvImportCancelAction => 'إلغاء';

  @override
  String get utilitiesCsvImportDownloadTemplate => 'تنزيل القالب';

  @override
  String get utilitiesCsvImportFailure => 'تعذّر استيراد CSV. حاول مجدداً.';

  @override
  String utilitiesCsvImportHeaderMissing(String columns) {
    return 'يفتقد رأس الجدول إلى العمود (الأعمدة) المطلوبة: $columns';
  }

  @override
  String get utilitiesCsvImportHeaderValid => 'رأس الجدول سليم';

  @override
  String get utilitiesCsvImportHint =>
      'الصق CSV مع صف الترويسة: readingAt,value,readingType,source,deviceId,note';

  @override
  String get utilitiesCsvImportParsing => 'جارٍ التحقق…';

  @override
  String get utilitiesCsvImportPasteLabel => 'لصق CSV';

  @override
  String get utilitiesCsvImportPreviewTitle => 'معاينة (أول 10 صفوف)';

  @override
  String get utilitiesCsvImportResultErrorsTitle => 'الأخطاء';

  @override
  String utilitiesCsvImportResultFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف فاشل',
      one: 'صف واحد فاشل',
      zero: 'لا توجد صفوف فاشلة',
    );
    return '$_temp0';
  }

  @override
  String utilitiesCsvImportResultImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count صف',
      one: 'تم استيراد صف واحد',
      zero: 'لم تُستورد أي صفوف',
    );
    return '$_temp0';
  }

  @override
  String utilitiesCsvImportRowSummary(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total صف',
      one: 'صف واحد',
      zero: 'لا صفوف',
    );
    return '$_temp0';
  }

  @override
  String get utilitiesCsvImportSubmitAction => 'استيراد';

  @override
  String get utilitiesCsvImportSubmitting => 'جارٍ الاستيراد…';

  @override
  String get utilitiesCsvImportSuccess => 'تم استيراد القراءات';

  @override
  String get utilitiesCsvImportTitle => 'استيراد قراءات CSV';

  @override
  String get utilitiesDeleteContractBody => 'سيتم حذف هذا العقد نهائياً.';

  @override
  String get utilitiesDeleteContractCancel => 'إبقاء العقد';

  @override
  String get utilitiesDeleteContractConfirm => 'حذف العقد';

  @override
  String get utilitiesDeleteContractError => 'تعذّر حذف العقد. حاول مجدداً.';

  @override
  String get utilitiesDeleteContractTitle => 'حذف العقد؟';

  @override
  String get utilitiesDeleteDeviceBody => 'سيتم حذف هذا الجهاز نهائياً.';

  @override
  String get utilitiesDeleteDeviceCancel => 'إبقاء الجهاز';

  @override
  String get utilitiesDeleteDeviceConfirm => 'حذف الجهاز';

  @override
  String get utilitiesDeleteDeviceError => 'تعذّر حذف الجهاز. حاول مجدداً.';

  @override
  String get utilitiesDeleteDeviceTitle => 'حذف الجهاز؟';

  @override
  String get utilitiesDeleteMeterBody =>
      'سيتم حذف هذا العدّاد وجميع قراءاته وأجهزته وعقوده نهائياً. لا يمكن التراجع.';

  @override
  String get utilitiesDeleteMeterCancel => 'إبقاء العدّاد';

  @override
  String get utilitiesDeleteMeterConfirm => 'حذف العدّاد';

  @override
  String get utilitiesDeleteMeterError => 'تعذّر حذف العدّاد. حاول مجدداً.';

  @override
  String get utilitiesDeleteMeterSuccess => 'تم حذف العدّاد';

  @override
  String get utilitiesDeleteMeterTooltip => 'حذف العدّاد';

  @override
  String get utilitiesDetailLoading => 'جارٍ التحميل…';

  @override
  String get utilitiesDeviceActiveLabel => 'نشِط';

  @override
  String get utilitiesDeviceAddTitle => 'إضافة جهاز';

  @override
  String get utilitiesDeviceExternalIdHint =>
      'اختياري - معرّف كيان HomeAssistant مثلاً';

  @override
  String get utilitiesDeviceExternalIdLabel => 'المعرّف الخارجي';

  @override
  String get utilitiesDeviceNameHint => 'مثال: الثلاجة';

  @override
  String get utilitiesDeviceNameLabel => 'الاسم';

  @override
  String get utilitiesDeviceNameRequired => 'أدخل اسم الجهاز';

  @override
  String get utilitiesDeviceNotesHint =>
      'أي ملاحظات تستحق التذكر عن هذا الجهاز';

  @override
  String get utilitiesDeviceNotesLabel => 'ملاحظات (اختياري)';

  @override
  String get utilitiesDevicePowerHint => 'متوسط استهلاك الجهاز بالواط';

  @override
  String get utilitiesDevicePowerLabel => 'القدرة (واط)';

  @override
  String get utilitiesDeviceRenameTitle => 'إعادة تسمية الجهاز';

  @override
  String get utilitiesDeviceSave => 'حفظ';

  @override
  String get utilitiesDeviceSaveError => 'تعذّر حفظ الجهاز. حاول مجدداً.';

  @override
  String get utilitiesDevicesEmpty => 'لا توجد أجهزة بعد';

  @override
  String get utilitiesDevicesEmptyBody =>
      'أضف الأجهزة المتصلة بهذا العدّاد لتتبع استهلاكها للطاقة.';

  @override
  String get utilitiesDevicesEmptyInline =>
      'لا توجد أجهزة بعد — ستظهر الأجهزة بمجرد إضافتها.';

  @override
  String get utilitiesDevicesLoadError => 'تعذّر تحميل الأجهزة. اسحب للتحديث.';

  @override
  String get utilitiesDevicesRowLabel => 'الأجهزة';

  @override
  String get utilitiesDevicesSectionTitle => 'الأجهزة';

  @override
  String get utilitiesDevicesTitle => 'الأجهزة';

  @override
  String get utilitiesDownloadCsvAction => 'تنزيل CSV';

  @override
  String get utilitiesEditContractTitle => 'تعديل العقد';

  @override
  String get utilitiesEditMeterLabel => 'تعديل';

  @override
  String get utilitiesEditMeterTitle => 'تعديل العدّاد';

  @override
  String get utilitiesEditMeterTooltip => 'تعديل العدّاد';

  @override
  String get utilitiesEmptyBody =>
      'أضف عدّاداً لبدء تتبع استهلاك الكهرباء والغاز والماء والتدفئة.';

  @override
  String get utilitiesEmptyCta => 'إضافة عدّاد';

  @override
  String get utilitiesEmptyHeading => 'لا توجد عدّادات بعد';

  @override
  String get utilitiesErrorState => 'تعذّر تحميل المرافق. اسحب للتحديث.';

  @override
  String get utilitiesFilterByType => 'تصفية حسب النوع';

  @override
  String get utilitiesFilterTooltip => 'تصفية المرافق';

  @override
  String get utilitiesHaSectionTitle => 'Home Assistant';

  @override
  String get utilitiesIconOverrideHint => 'رمز تعبيري أو مفتاح أيقونة';

  @override
  String get utilitiesIconOverrideLabel => 'تجاوز الأيقونة';

  @override
  String get utilitiesImportCsvAction => 'استيراد CSV';

  @override
  String get utilitiesInlineAddAction => 'إضافة';

  @override
  String get utilitiesInlineAmountLabel => 'المبلغ';

  @override
  String get utilitiesInlineCancelAction => 'إلغاء';

  @override
  String get utilitiesInlineDateLabel => 'التاريخ';

  @override
  String get utilitiesInlineDeleteTooltip => 'حذف';

  @override
  String get utilitiesInlineEditTooltip => 'تعديل';

  @override
  String get utilitiesInlineNoteLabel => 'ملاحظة';

  @override
  String get utilitiesLoadingMeters => 'جارٍ تحميل العدّادات…';

  @override
  String utilitiesMeterCardSemantics(
    String meterName,
    String meterType,
    String meterUnit,
  ) {
    return '$meterName، $meterType، $meterUnit';
  }

  @override
  String get utilitiesMeterColorLabel => 'لون العدّاد';

  @override
  String get utilitiesMeterDeleteBody =>
      'سيتم حذف هذا العدّاد نهائياً مع جميع قراءاته وعقوده وأجهزته ودفعاته المقدمة ومدفوعاته.';

  @override
  String get utilitiesMeterEmojiPickerTitle => 'اختر رمزاً تعبيرياً';

  @override
  String get utilitiesMeterHeaderDelete => 'حذف العدّاد';

  @override
  String utilitiesMeterHeaderDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get utilitiesMeterIconDetailLabel => 'النوع';

  @override
  String get utilitiesMeterIconHelp =>
      'اختر أيقونة أو رمزاً تعبيرياً لهذا العدّاد';

  @override
  String get utilitiesMeterNameHint => 'مثال: كهرباء المطبخ';

  @override
  String get utilitiesMeterNameLabel => 'الاسم';

  @override
  String get utilitiesMeterNameRequired => 'أدخل اسم العدّاد';

  @override
  String get utilitiesMeterNotesDetailLabel => 'ملاحظات';

  @override
  String get utilitiesMeterNotesHint =>
      'أي ملاحظات تستحق التذكر عن هذا العدّاد';

  @override
  String get utilitiesMeterNotesLabel => 'ملاحظات (اختياري)';

  @override
  String get utilitiesMeterNumberErrorLength =>
      'يجب ألا يتجاوز رقم العدّاد 64 حرفاً';

  @override
  String get utilitiesMeterNumberHint => 'مثال: E-123456';

  @override
  String get utilitiesMeterNumberLabel => 'رقم العدّاد';

  @override
  String get utilitiesMeterPickerEmpty =>
      'لا توجد عدّادات بعد — أضف واحداً أولاً.';

  @override
  String get utilitiesMeterPickerTitle => 'اختر عدّاداً';

  @override
  String get utilitiesMeterSavedSuccess => 'تم حفظ العدّاد';

  @override
  String get utilitiesMeterSaveError => 'تعذّر حفظ العدّاد. حاول مجدداً.';

  @override
  String get utilitiesMeterSelectColor => 'اختيار اللون';

  @override
  String get utilitiesMeterSelectIcon => 'اختيار الأيقونة';

  @override
  String get utilitiesMeterTypeRequired => 'اختر نوع العدّاد';

  @override
  String get utilitiesMeterUnitDetailLabel => 'الوحدة';

  @override
  String get utilitiesMeterUnitHint => 'مثال: كيلوواط/ساعة، م³، لتر';

  @override
  String get utilitiesMeterUnitLabel => 'الوحدة';

  @override
  String get utilitiesMeterUnitRequired => 'أدخل الوحدة';

  @override
  String get utilitiesMeterUpdatedSuccess => 'تم تحديث العدّاد';

  @override
  String get utilitiesNever => 'مطلقاً';

  @override
  String get utilitiesNoMatchesBody => 'جرّب مسح عوامل التصفية أو تعديل بحثك.';

  @override
  String get utilitiesNoMatchesTitle => 'لا توجد عدّادات مطابقة';

  @override
  String get utilitiesPaymentAddCta => 'إضافة دفعة';

  @override
  String get utilitiesPaymentAddError => 'تعذّرت إضافة الدفعة. حاول مجدداً.';

  @override
  String get utilitiesPaymentDeleteError => 'تعذّرت إزالة الدفعة. حاول مجدداً.';

  @override
  String get utilitiesPaymentDeleteSuccess => 'تمت إزالة الدفعة';

  @override
  String get utilitiesPaymentEmptyInline => 'لا توجد دفعات يدوية بعد.';

  @override
  String get utilitiesPaymentLogExpenseTooltip => 'تسجيل كمصروف';

  @override
  String get utilitiesPaymentSectionTitle => 'الدفعات اليدوية';

  @override
  String get utilitiesPaymentTotalLabel => 'الإجمالي';

  @override
  String get utilitiesPaymentUpdateError => 'تعذّر تحديث الدفعة. حاول مجدداً.';

  @override
  String get utilitiesPrepaymentAddCta => 'إضافة تعديل';

  @override
  String get utilitiesPrepaymentAddError =>
      'تعذّرت إضافة التعديل. حاول مجدداً.';

  @override
  String get utilitiesPrepaymentDeleteError =>
      'تعذّرت إزالة التعديل. حاول مجدداً.';

  @override
  String get utilitiesPrepaymentDeleteSuccess => 'تمت إزالة التعديل';

  @override
  String get utilitiesPrepaymentEmptyInline => 'لا توجد تعديلات دفع مسبق بعد.';

  @override
  String get utilitiesPrepaymentSectionTitle => 'تعديلات الدفع المسبق';

  @override
  String get utilitiesPrepaymentUpdateError =>
      'تعذّر تحديث التعديل. حاول مجدداً.';

  @override
  String get utilitiesPriorPeriodStripTitle => 'مقارنة بالفترة السابقة';

  @override
  String utilitiesReadingDeleteBody(String value, String date) {
    return 'ستُحذف قيمة القراءة $value بتاريخ $date نهائياً.';
  }

  @override
  String get utilitiesReadingDeleteError => 'تعذّر حذف القراءة. حاول مجدداً.';

  @override
  String get utilitiesReadingDeleteSuccess => 'تم حذف القراءة';

  @override
  String get utilitiesReadingDeleteTitle => 'حذف هذه القراءة؟';

  @override
  String get utilitiesReadingEditError => 'تعذّر تحديث القراءة. حاول مجدداً.';

  @override
  String get utilitiesReadingEditTitle => 'تعديل القراءة';

  @override
  String get utilitiesReadingMode => 'الوضع';

  @override
  String get utilitiesReadingModeCumulative => 'تراكمي';

  @override
  String get utilitiesReadingModeDelta => 'فارق';

  @override
  String get utilitiesReadingNotes => 'ملاحظات (اختياري)';

  @override
  String get utilitiesReadingNotesHint =>
      'أي ملاحظات تستحق التذكر عن هذه القراءة';

  @override
  String get utilitiesReadingRowDeleteTooltip => 'حذف القراءة';

  @override
  String get utilitiesReadingRowEditTooltip => 'تعديل القراءة';

  @override
  String get utilitiesReadingSave => 'حفظ القراءة';

  @override
  String get utilitiesReadingSaveChanges => 'حفظ التغييرات';

  @override
  String get utilitiesReadingSaveError => 'تعذّر حفظ القراءة. حاول مجدداً.';

  @override
  String get utilitiesReadingsEmpty => 'لا توجد قراءات بعد';

  @override
  String get utilitiesReadingsEmptyBody =>
      'سجّل أول قراءة لبدء تتبع الاستهلاك لهذا العدّاد.';

  @override
  String get utilitiesReadingsEmptyInline =>
      'لم تُسجَّل أي قراءات بعد لهذا العدّاد.';

  @override
  String get utilitiesReadingsLoadError => 'تعذّر تحميل القراءات. اسحب للتحدث.';

  @override
  String get utilitiesReadingsLoadingMore => 'تحميل المزيد';

  @override
  String get utilitiesReadingSource => 'المصدر';

  @override
  String get utilitiesReadingSourceApi => 'API';

  @override
  String get utilitiesReadingSourceHomeAssistant => 'HomeAssistant';

  @override
  String get utilitiesReadingSourceImport => 'استيراد';

  @override
  String get utilitiesReadingSourceManual => 'يدوي';

  @override
  String get utilitiesReadingsPageNext => 'التالي';

  @override
  String get utilitiesReadingsPagePrev => 'السابق';

  @override
  String utilitiesReadingsPagination(Object page, Object pages) {
    return 'الصفحة $page من $pages';
  }

  @override
  String get utilitiesReadingsRowLabel => 'القراءات';

  @override
  String get utilitiesReadingsSectionTitle => 'القراءات';

  @override
  String get utilitiesReadingsTitle => 'القراءات';

  @override
  String get utilitiesReadingTimestamp => 'التاريخ والوقت';

  @override
  String get utilitiesReadingValue => 'القيمة';

  @override
  String get utilitiesReadingValueHint => '0.00';

  @override
  String get utilitiesReadingScan => 'مسح العداد بالكاميرا';

  @override
  String get utilitiesReadingScanNone =>
      'لم يُعثر على رقم في الصورة. أدخل القيمة يدوياً.';

  @override
  String get utilitiesReadingValueRequired => 'أدخل قيمة';

  @override
  String get utilitiesRefreshAction => 'تحديث المرافق';

  @override
  String get utilitiesRefreshError => 'تعذّر تحديث المرافق. حاول مجدداً.';

  @override
  String get utilitiesSaveChanges => 'حفظ التغييرات';

  @override
  String get utilitiesSaveMeter => 'إضافة العدّاد';

  @override
  String get utilitiesSearchHint => 'البحث في العدّادات';

  @override
  String get utilitiesSectionElectricity => 'الكهرباء';

  @override
  String get utilitiesSectionGas => 'الغاز';

  @override
  String get utilitiesSectionHeating => 'التدفئة';

  @override
  String get utilitiesSectionOther => 'أخرى';

  @override
  String get utilitiesSectionWater => 'الماء';

  @override
  String get utilitiesSortAscending => 'تصاعدي';

  @override
  String get utilitiesSortBy => 'ترتيب المرافق';

  @override
  String get utilitiesStandingChargeCycleDaily => 'يومي';

  @override
  String get utilitiesStandingChargeCycleNone => 'بلا';

  @override
  String utilitiesStatsAnomaliesBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شذوذ',
      many: '$count شذوذاً',
      few: '$count شذوذات',
      two: 'شذوذان',
      one: 'شذوذ واحد',
      zero: 'لا شذوذ',
    );
    return '$_temp0';
  }

  @override
  String get utilitiesStatsAnomaliesHeading => 'الشذوذ';

  @override
  String get utilitiesStatsAnomalyPlusMinus => '±';

  @override
  String get utilitiesStatsAnomalySigma => 'σ';

  @override
  String get utilitiesStatsAverageBucket => 'متوسط الحصة';

  @override
  String get utilitiesStatsBalanceTile => 'رصيد الدفع المسبق';

  @override
  String utilitiesStatsBucketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حصة',
      many: '$count حصة',
      few: '$count حصص',
      two: 'حِصَتان',
      one: 'حصة واحدة',
      zero: 'لا توجد حصص',
    );
    return '$_temp0';
  }

  @override
  String get utilitiesStatsComparePrior => 'المقارنة بالفترة السابقة';

  @override
  String get utilitiesStatsConsumedTile => 'المستهلك';

  @override
  String get utilitiesStatsCustomApply => 'تطبيق';

  @override
  String get utilitiesStatsCustomFrom => 'من';

  @override
  String get utilitiesStatsCustomInvalid =>
      'يجب أن يكون \"من\" قبل \"إلى\" وليس في المستقبل';

  @override
  String get utilitiesStatsCustomRangeTitle => 'نطاق تاريخ مخصص';

  @override
  String get utilitiesStatsCustomTo => 'إلى';

  @override
  String get utilitiesStatsDeltaConsumption => 'الاستهلاك مقارنة بالسابق';

  @override
  String get utilitiesStatsDeltaCost => 'التكلفة مقارنة بالسابق';

  @override
  String get utilitiesStatsDeviceBreakdown => 'تفصيل الأجهزة';

  @override
  String get utilitiesStatsEmpty => 'لا توجد قراءات في هذه الفترة';

  @override
  String get utilitiesStatsFilterTitle => 'إعدادات الرسم البياني';

  @override
  String get utilitiesStatsGranularityAuto => 'تلقائي';

  @override
  String get utilitiesStatsGranularityDay => 'يوم';

  @override
  String utilitiesStatsGranularityLabel(String value) {
    return 'الدقة: $value';
  }

  @override
  String get utilitiesStatsGranularityMonth => 'شهر';

  @override
  String get utilitiesStatsGranularityQuarter => 'ربع سنة';

  @override
  String get utilitiesStatsGranularityWeek => 'أسبوع';

  @override
  String get utilitiesStatsGranularityYear => 'سنة';

  @override
  String get utilitiesStatsInstructionCompare =>
      'فعّل «المقارنة بالفترة السابقة» لمعرفة كيف يُقارَن استهلاكك وتكاليفك الحالية بالفترة الزمنية السابقة.';

  @override
  String get utilitiesStatsInstructionCost =>
      'فعّل «إظهار التكلفة» لعرض تكلفتك التقديرية إلى جانب استهلاكك.';

  @override
  String get utilitiesStatsInstructionCumulative =>
      'اعرض إجمالياً تراكمياً يزداد باستمرار، بدلاً من قفزات الفروق.';

  @override
  String get utilitiesStatsInstructionGranularity =>
      'اضبط فترة الرسم البياني وتجميع البيانات (الدقة). يؤدي تعديل الدقة إلى تغيير طريقة تجميع البيانات (مثل الأعمدة اليومية مقابل الشهرية).';

  @override
  String get utilitiesStatsIsCumulative => 'رسم بياني تراكمي';

  @override
  String get utilitiesStatsLoadError => 'تعذّر تحميل الإحصائيات. اسحب للتحديث.';

  @override
  String get utilitiesStatsMtdCostTile => 'تكلفة الشهر حتى تاريخه';

  @override
  String get utilitiesStatsNoAnomalies => 'لم يتم اكتشاف شذوذ في هذه الفترة';

  @override
  String get utilitiesStatsNoDevices => 'لا يوجد تفصيل للأجهزة';

  @override
  String utilitiesStatsPeakOn(String value, String date) {
    return 'ذروة: $value في $date';
  }

  @override
  String get utilitiesStatsPeakUsage => 'ذروة الاستهلاك';

  @override
  String get utilitiesStatsPeriod1d => 'يوم';

  @override
  String get utilitiesStatsPeriod1m => 'شهر';

  @override
  String get utilitiesStatsPeriod1y => 'سنة';

  @override
  String get utilitiesStatsPeriod3m => '٣ أشهر';

  @override
  String get utilitiesStatsPeriod7d => '٧ أيام';

  @override
  String get utilitiesStatsPeriodCustom => 'مخصص';

  @override
  String get utilitiesStatsPeriodMax => 'الحد الأقصى';

  @override
  String utilitiesStatsPeriodTabSemantics(String label) {
    return 'فترة $label';
  }

  @override
  String get utilitiesStatsPeriodTabsSemantics => 'منتقي الفترة';

  @override
  String get utilitiesStatsPeriodYear => 'سنة كاملة';

  @override
  String get utilitiesStatsPrepaidTile => 'المدفوع مسبقاً حتى تاريخه';

  @override
  String get utilitiesStatsProjectionTile => 'التسوية المتوقعة';

  @override
  String get utilitiesStatsRowLabel => 'الإحصائيات';

  @override
  String get utilitiesStatsSectionTitle => 'الإحصائيات';

  @override
  String get utilitiesStatsShowCost => 'إظهار التكلفة';

  @override
  String get utilitiesStatsTitle => 'الإحصائيات';

  @override
  String get utilitiesStatsTotalUsage => 'إجمالي الاستهلاك';

  @override
  String get utilitiesTableBalance => 'الرصيد';

  @override
  String get utilitiesTableConsumed => 'المستهلك';

  @override
  String get utilitiesTableCost => 'التكلفة';

  @override
  String get utilitiesTitle => 'المرافق';

  @override
  String get utilitiesTypeElectricity => 'كهرباء';

  @override
  String get utilitiesTypeGas => 'غاز';

  @override
  String get utilitiesTypeHeat => 'حرارة';

  @override
  String get utilitiesTypeHeating => 'تدفئة';

  @override
  String utilitiesTypeIconSemantics(String meterType) {
    return 'عداد $meterType';
  }

  @override
  String get utilitiesTypeLabel => 'النوع';

  @override
  String get utilitiesTypeOther => 'أخرى';

  @override
  String get utilitiesTypeSolar => 'طاقة شمسية';

  @override
  String get utilitiesTypeWater => 'ماء';

  @override
  String get utilitiesUsageSectionTitle => 'الاستهلاك';

  @override
  String get utilitiesWidgetBreakdownTitle => 'تفصيل التكلفة';

  @override
  String get utilitiesWidgetFresh => 'حديثة';

  @override
  String get utilitiesWidgetHealthTitle => 'حالة الاستيراد';

  @override
  String get utilitiesWidgetLastReading => 'آخر قراءة';

  @override
  String get utilitiesWidgetNoData => 'لا توجد بيانات';

  @override
  String get utilitiesWidgetSectionHeader => 'المرافق';

  @override
  String get utilitiesWidgetStale => 'قديمة > 24 ساعة';

  @override
  String get utilitiesWidgetSummaryTitle => 'ملخص العدادات المتعددة';

  @override
  String get utilitiesWidgetTrendTitle => 'اتجاه الاستهلاك';

  @override
  String get verifyCode => 'تحقق من الرمز';

  @override
  String get verifyLoginCode => 'تحقق من رمز الدخول';

  @override
  String get viewAllFoodItems => 'عرض جميع العناصر الغذائية';

  @override
  String get wardrobeModule => 'خزانة الملابس';

  @override
  String get wardrobeHomeSubtitle =>
      'تتبع ما تملكه، وما ترتديه، وما هو معار حاليًا.';

  @override
  String get wardrobeHomeStatusHeading => 'نظرة عامة على خزانة الملابس';

  @override
  String get wardrobeHomeStatusBody =>
      'هذه هي الصفحة الرئيسية لخزانة الملابس. استخدم الإجراءات السريعة والوجهات أدناه للتنقل — ستصل سير عمل القطع والإطلالات والتقويم الكاملة في مراحل لاحقة.';

  @override
  String get wardrobeReadOnlyNotice =>
      'لديك صلاحية قراءة فقط لخزانة الملابس في هذه المجموعة. اطلب من أحد المالكين منحك صلاحية التعديل.';

  @override
  String get wardrobeAddItemAction => 'إضافة قطعة';

  @override
  String get wardrobeEditItemTitle => 'تعديل القطعة';

  @override
  String get wardrobeItemDetailTitle => 'القطعة';

  @override
  String get wardrobeTodayAction => 'اليوم';

  @override
  String get wardrobeLooksAction => 'الإطلالات';

  @override
  String get wardrobeLookDetailTitle => 'الإطلالة';

  @override
  String get wardrobeLookEditTitle => 'تعديل الإطلالة';

  @override
  String get wardrobeCalendarAction => 'التقويم';

  @override
  String get wardrobeLendingAction => 'الإعارة';

  @override
  String get wardrobeReportsAction => 'التقارير';

  @override
  String get wardrobeDestinationsHeading => 'تصفح خزانة الملابس';

  @override
  String get wardrobeItemsDestinationLabel => 'القطع';

  @override
  String get wardrobeItemsDestinationSubtitle =>
      'أضف أول قطعة لديك — ستصل التصفح الكاملة في مرحلة لاحقة.';

  @override
  String get wardrobeLooksDestinationSubtitle =>
      'خطط لإطلالاتك من القطع التي تملكها.';

  @override
  String get wardrobeCalendarDestinationSubtitle =>
      'اطّلع على ما خططت لارتدائه في كل يوم.';

  @override
  String get wardrobeLendingDestinationSubtitle =>
      'تابع القطع التي أعرتها أو استعرتها.';

  @override
  String get wardrobeReportsDestinationSubtitle =>
      'احتفظ، أصلح، بِع، تبرّع، استبدل، أو اشترِ — بلمحة واحدة.';

  @override
  String wardrobeItemCountLabel(int count) {
    return '$count قطعة في خزانة ملابسك';
  }

  @override
  String wardrobeTodayWornCountLabel(int count) {
    return '$count قطعة ارتديتها اليوم';
  }

  @override
  String get wardrobeDashboardLoadError =>
      'تعذّر تحميل نظرة عامة على خزانة الملابس';

  @override
  String get wardrobeYourItemsHeading => 'قطعك';

  @override
  String wardrobeUnknownLocationBannerTitle(int count) {
    return '$count قطعة تحتاج إلى مكان';
  }

  @override
  String get wardrobeUnknownLocationBannerBody =>
      'بعض قطعك ليس لها مكان محدد بعد.';

  @override
  String get wardrobeUnknownLocationResolveAction => 'حل';

  @override
  String get wardrobeItemsEmptyTitle => 'لا توجد قطع بعد';

  @override
  String get wardrobeItemsEmptyBody =>
      'أضف أول قطعة لديك لتبدأ بتتبع خزانة ملابسك.';

  @override
  String get wardrobeItemsFilteredEmptyTitle =>
      'لا توجد قطع مطابقة لهذا الفلتر';

  @override
  String get wardrobeItemsFilteredEmptyBody =>
      'جرّب فلتر نوع مختلف، أو أزِله لرؤية كل شيء.';

  @override
  String get wardrobeItemsLoadError => 'تعذّر تحميل قطعك';

  @override
  String get wardrobeSearchLabel => 'البحث في القطع';

  @override
  String get wardrobeSearchHint => 'ابحث بالاسم أو النوع أو اللون';

  @override
  String get wardrobeSearchClearTooltip => 'مسح البحث';

  @override
  String get wardrobeSearchNoResultsTitle => 'لا توجد نتائج';

  @override
  String get wardrobeSearchNoResultsBody => 'جرّب كلمة بحث مختلفة.';

  @override
  String get wardrobeSearchLoadError => 'فشل البحث';

  @override
  String get wardrobeSearchLoadMore => 'تحميل المزيد';

  @override
  String get wardrobeFilterAllTypes => 'كل الأنواع';

  @override
  String get wardrobeViewList => 'قائمة';

  @override
  String get wardrobeViewGrid => 'شبكة';

  @override
  String get wardrobeViewTable => 'جدول';

  @override
  String get wardrobeSavedViewsHeading => 'العروض المحفوظة';

  @override
  String get wardrobeSavedViewSaveCurrentAction => 'حفظ البحث الحالي';

  @override
  String get wardrobeSavedViewNameLabel => 'اسم العرض';

  @override
  String get wardrobeSavedViewNameRequired => 'أدخل اسمًا لهذا العرض';

  @override
  String get wardrobeSavedViewSaveSuccess => 'تم حفظ العرض';

  @override
  String get wardrobeSavedViewSaveError => 'تعذّر حفظ هذا العرض';

  @override
  String get wardrobeSavedViewDeleteTitle => 'حذف العرض المحفوظ؟';

  @override
  String get wardrobeSavedViewDeleteBody =>
      'سيؤدي هذا إلى إزالة العرض المحفوظ فقط. لن يتم حذف أي قطع.';

  @override
  String get wardrobeSavedViewDeleteSuccess => 'تم حذف العرض المحفوظ';

  @override
  String get wardrobeSavedViewDeleteError => 'تعذّر حذف هذا العرض';

  @override
  String get wardrobeSavedViewApplyError => 'تعذّر فتح هذا العرض';

  @override
  String get wardrobeSavedViewClearTooltip => 'مسح هذا العرض المحفوظ';

  @override
  String get wardrobeSavedViewEmptyBody =>
      'لا توجد عروض محفوظة بعد. احفظ بحثك أو عوامل التصفية الحالية للعثور عليها بسرعة لاحقًا.';

  @override
  String get wardrobeSavedViewPinTooltip => 'تثبيت في الأعلى';

  @override
  String get wardrobeSavedViewUnpinTooltip => 'إلغاء التثبيت';

  @override
  String get wardrobeSavedViewBuiltinBadge => 'مدمج';

  @override
  String get wardrobeSavedViewRenameTitle => 'إعادة تسمية العرض المحفوظ';

  @override
  String get wardrobeToolsMenuTooltip => 'أدوات خزانة الملابس';

  @override
  String get wardrobeDeleteItemTitle => 'حذف هذه القطعة؟';

  @override
  String get wardrobeDeleteItemBody =>
      'سيؤدي هذا إلى إزالة القطعة من خزانة ملابسك النشطة. يبقى سجلّها محفوظًا.';

  @override
  String get wardrobeDeleteItemSuccess => 'تم حذف القطعة';

  @override
  String get wardrobeDeleteItemError => 'تعذّر حذف هذه القطعة';

  @override
  String get wardrobeBulkMoveAction => 'نقل';

  @override
  String get wardrobeBulkDeleteAction => 'حذف';

  @override
  String wardrobeBulkMoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نقل $count قطعة',
      one: 'نقل قطعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count قطعة؟',
      one: 'حذف قطعة واحدة؟',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkActionSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديث $count قطعة',
      one: 'تم تحديث قطعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkActionPartial(int applied, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      applied,
      locale: localeName,
      other: 'تم تحديث $applied قطعة',
      one: 'تم تحديث قطعة واحدة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: 'تم تخطي $skipped',
      one: 'تم تخطي واحدة',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get wardrobeBulkActionError => 'تعذّر إتمام هذا الإجراء';

  @override
  String get wardrobeBulkUndoAction => 'تراجع';

  @override
  String get wardrobeBulkUndoSuccess => 'تم التراجع';

  @override
  String get wardrobeRefreshError => 'تعذّر تحديث خزانة ملابسك';

  @override
  String get wardrobeTypeClothing => 'ملابس';

  @override
  String get wardrobeTypeShoes => 'أحذية';

  @override
  String get wardrobeTypeAccessory => 'إكسسوار';

  @override
  String get wardrobeTypeWatch => 'ساعة';

  @override
  String get wardrobeTypeBag => 'حقيبة';

  @override
  String get wardrobeTypeJewelry => 'مجوهرات';

  @override
  String get wardrobeTypePerfume => 'عطر';

  @override
  String get wardrobeFormNameLabel => 'الاسم';

  @override
  String get wardrobeFormIdentitySectionBody =>
      'التفاصيل المطلوبة لتحديد هوية هذه القطعة.';

  @override
  String get wardrobeFormNameRequired => 'الاسم مطلوب';

  @override
  String get wardrobeFormDescriptionLabel => 'الوصف';

  @override
  String get wardrobeFormTypeLabel => 'النوع';

  @override
  String get wardrobeFormTypeRequired => 'اختر نوعًا';

  @override
  String get wardrobeFormAttributesSectionTitle => 'الخصائص';

  @override
  String get wardrobeFormAttributesSectionBody =>
      'تفاصيل اختيارية عن هذه القطعة.';

  @override
  String get wardrobeFormCategoryLabel => 'الفئة';

  @override
  String get wardrobeFormPrimaryColorLabel => 'اللون الأساسي';

  @override
  String get wardrobeFormSecondaryColorsLabel =>
      'الألوان الثانوية (مفصولة بفواصل)';

  @override
  String get wardrobeFormPatternLabel => 'النقشة';

  @override
  String get wardrobeFormMaterialsLabel => 'الخامات (مفصولة بفواصل)';

  @override
  String get wardrobeFormSizeLabelLabel => 'المقاس';

  @override
  String get wardrobeFormSizeSystemLabel => 'نظام المقاسات';

  @override
  String get wardrobeFormFitLabel => 'القصّة';

  @override
  String get wardrobeFormUsageFrequencyLabel => 'تكرار الاستخدام';

  @override
  String get wardrobeFormSeasonsLabel => 'المواسم (مفصولة بفواصل)';

  @override
  String get wardrobeFormOccasionsLabel => 'المناسبات (مفصولة بفواصل)';

  @override
  String get wardrobeFormStyleTagsLabel => 'وسوم الأسلوب (مفصولة بفواصل)';

  @override
  String get wardrobeFormPurchaseSectionTitle => 'الشراء والضمان';

  @override
  String get wardrobeFormPurchaseSectionBody =>
      'اختياري — أضِف هذا بمجرد معرفة تفاصيل الشراء.';

  @override
  String get wardrobeFormPurchaseDateLabel => 'تاريخ الشراء';

  @override
  String get wardrobeFormPriceLabel => 'السعر';

  @override
  String get wardrobeFormCurrencyLabel => 'العملة';

  @override
  String get wardrobeFormStoreLabel => 'المتجر';

  @override
  String get wardrobeFormOrderNumberLabel => 'رقم الطلب';

  @override
  String get wardrobeFormReturnDeadlineLabel => 'الموعد النهائي للإرجاع';

  @override
  String get wardrobeFormWarrantyExpiresLabel => 'انتهاء الضمان';

  @override
  String get wardrobeFormDateNotSet => 'غير محدد';

  @override
  String get wardrobeFormClearDate => 'مسح التاريخ';

  @override
  String get wardrobeCreateTitle => 'إضافة قطعة';

  @override
  String get wardrobeCreateSubmit => 'إضافة قطعة';

  @override
  String get wardrobeSaveChanges => 'حفظ التغييرات';

  @override
  String get wardrobeCreateSuccess => 'تمت إضافة القطعة';

  @override
  String get wardrobeCreateError => 'تعذّرت إضافة هذه القطعة';

  @override
  String get wardrobeUpdateSuccess => 'تم تحديث القطعة';

  @override
  String get wardrobeUpdateError => 'تعذّر حفظ التغييرات';

  @override
  String get wardrobeDetailLoading => 'جارٍ تحميل القطعة…';

  @override
  String get wardrobeDetailNotFoundTitle => 'القطعة غير موجودة';

  @override
  String get wardrobeDetailNotFoundBody =>
      'ربما تم حذف هذه القطعة أو أنها غير متاحة.';

  @override
  String get wardrobeDetailForbiddenTitle => 'لا يمكنك عرض هذه القطعة';

  @override
  String get wardrobeDetailForbiddenBody =>
      'ليست لديك صلاحية الوصول إلى هذه القطعة في المجموعة الحالية.';

  @override
  String get wardrobeDetailErrorTitle => 'تعذّر تحميل هذه القطعة';

  @override
  String get wardrobeDetailGoBack => 'رجوع';

  @override
  String get wardrobeDetailEditTooltip => 'تعديل القطعة';

  @override
  String get wardrobeDetailDeleteTooltip => 'حذف القطعة';

  @override
  String get wardrobeDetailAttributesSection => 'الخصائص';

  @override
  String get wardrobeDetailPurchaseSection => 'الشراء';

  @override
  String get wardrobeDetailNoPurchase => 'لا توجد تفاصيل شراء مسجّلة';

  @override
  String get wardrobeDetailLocationSection => 'المكان';

  @override
  String get wardrobeDetailLocationUnplaced => 'لم تُوضع بعد';

  @override
  String get wardrobeDetailLocationPlaceAction => 'وضع القطعة';

  @override
  String get wardrobeDetailLocationMoveAction => 'نقل القطعة';

  @override
  String get wardrobeDetailLocationNote => 'ملاحظة';

  @override
  String get wardrobeDetailPhotosSection => 'الصور';

  @override
  String get wardrobeDetailPhotosAddAction => 'إضافة صورة';

  @override
  String get wardrobeDetailPhotoSourceCamera => 'التقاط صورة';

  @override
  String get wardrobeDetailPhotoSourceGallery => 'اختيار من المعرض';

  @override
  String get wardrobeDetailPhotosEmpty => 'لا توجد صور بعد';

  @override
  String get wardrobeDetailPhotosStorageNotice =>
      'الصور المرفوعة غير قابلة للعرض بعد — الخلفية البرمجية في هذه البيئة لا تخزّن ملفات الصور.';

  @override
  String get wardrobeDetailPhotoCover => 'صورة الغلاف';

  @override
  String get wardrobeDetailPhotoSetCover => 'تعيين كصورة غلاف';

  @override
  String get wardrobeDetailPhotoDelete => 'حذف الصورة';

  @override
  String get wardrobeDetailPhotoDeleteTitle => 'حذف هذه الصورة؟';

  @override
  String get wardrobeDetailPhotoDeleteBody =>
      'سيؤدي هذا إلى إزالة الصورة نهائيًا.';

  @override
  String get wardrobeDetailPhotoUploadSuccess => 'تم رفع الصورة';

  @override
  String get wardrobeDetailPhotoUploadError => 'تعذّر رفع هذه الصورة';

  @override
  String get wardrobeDetailPhotoUpdateError => 'تعذّر تحديث هذه الصورة';

  @override
  String get wardrobeDetailPhotoDeleteSuccess => 'تم حذف الصورة';

  @override
  String get wardrobeDetailPhotoDeleteError => 'تعذّر حذف هذه الصورة';

  @override
  String get wardrobeDetailPhotoPrivateLabel => 'خاصة';

  @override
  String get wardrobeDetailPhotoExportableLabel => 'قابلة للتصدير';

  @override
  String get wardrobeDetailPhotoAiShareableLabel =>
      'قابلة للمشاركة مع الذكاء الاصطناعي';

  @override
  String get wardrobeDetailPhotoTypeLabel => 'نوع الصورة';

  @override
  String get wardrobeDetailPhotoCutoutSave => 'حفظ القصّ';

  @override
  String get wardrobeDetailPhotoCutoutDiscard => 'تجاهل القصّ';

  @override
  String get wardrobeDetailPhotoCutoutSaveError => 'تعذّر حفظ القصّ';

  @override
  String get wardrobeDetailPhotoCutoutDiscardError => 'تعذّر تجاهل القصّ';

  @override
  String get wardrobeDetailTimelineSection => 'الحالة والسجل الزمني';

  @override
  String get wardrobeDetailChangeStatusAction => 'تغيير الحالة';

  @override
  String get wardrobeDetailStatusChangeSuccess => 'تم تحديث الحالة';

  @override
  String get wardrobeDetailStatusChangeError => 'تعذّر تحديث الحالة';

  @override
  String get wardrobeDetailNoTimelineEvents => 'لا يوجد سجل حالة بعد';

  @override
  String get wardrobeDetailWearSection => 'الارتداء';

  @override
  String get wardrobeDetailLogWearAction => 'تسجيل ارتداء';

  @override
  String wardrobeDetailWearTodayCount(int count) {
    return '$count مرة اليوم';
  }

  @override
  String get wardrobeDetailWearLogSuccess => 'تم تسجيل الارتداء';

  @override
  String get wardrobeDetailWearLogIdempotent => 'تم تسجيله بالفعل اليوم';

  @override
  String get wardrobeDetailWearLogError => 'تعذّر تسجيل الارتداء';

  @override
  String get wardrobeDetailCostPerWearSection => 'التكلفة لكل ارتداء';

  @override
  String get wardrobeDetailCostPerWearUnavailable => 'لا توجد بيانات كافية بعد';

  @override
  String get wardrobeDetailMoveSheetTitle => 'وضع / نقل القطعة';

  @override
  String get wardrobeDetailMoveLocationOption => 'مكان محدد';

  @override
  String get wardrobeDetailMovePseudoNone => 'لا يوجد مكان محدد';

  @override
  String get wardrobeDetailMovePseudoLaundry => 'سلة الغسيل';

  @override
  String get wardrobeDetailMovePseudoLentOut => 'مُعارة';

  @override
  String get wardrobeDetailMovePseudoForSale => 'معروضة للبيع';

  @override
  String get wardrobeDetailMovePseudoDryCleaner => 'التنظيف الجاف';

  @override
  String get wardrobeDetailMovePseudoTailor => 'الخيّاط';

  @override
  String get wardrobeDetailMovePseudoInRepair => 'قيد الإصلاح';

  @override
  String get wardrobeDetailMovePseudoArchived => 'مؤرشفة';

  @override
  String get wardrobeDetailMovePseudoOther => 'أخرى';

  @override
  String get wardrobeDetailMoveNoteLabel => 'ملاحظة';

  @override
  String get wardrobeDetailMoveNoteRequired =>
      'أضف ملاحظة قصيرة عند اختيار \"أخرى\"';

  @override
  String get wardrobeDetailMoveSubmit => 'حفظ المكان';

  @override
  String get wardrobeDetailMoveSuccess => 'تم تحديث المكان';

  @override
  String get wardrobeDetailMoveError => 'تعذّر تحديث المكان';

  @override
  String get wardrobeQueuedOffline =>
      'لا يوجد اتصال — تم الحفظ وستتم المزامنة تلقائيًا';

  @override
  String get savedOfflineWillSync =>
      'تم الحفظ دون اتصال — ستتم المزامنة عند عودة الاتصال';

  @override
  String get wardrobeDetailWearOccasionLabel => 'المناسبة';

  @override
  String get wardrobeDetailWearNotesLabel => 'ملاحظات';

  @override
  String get wardrobeDetailWearRatingLabel => 'التقييم (1-5)';

  @override
  String get wardrobeTodayEmptyTitle => 'لم يتم تسجيل شيء بعد';

  @override
  String get wardrobeTodayEmptyBody => 'ستظهر هنا القطع التي ترتديها اليوم.';

  @override
  String get wardrobeTodayLoadError => 'تعذّر تحميل ارتداء اليوم';

  @override
  String wardrobeTodayLastWorn(String date) {
    return 'آخر ارتداء في $date';
  }

  @override
  String wardrobeTodayWornLifetimeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ارتُدي $count مرة',
      one: 'ارتُدي مرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTodayWearAction => 'تم ارتداؤه';

  @override
  String get wardrobeTodayLaundryAction => 'إلى الغسيل';

  @override
  String get wardrobeTodaySnapPhotoAction => 'التقاط صورة';

  @override
  String get wardrobeDetailCareSection => 'العناية والصيانة';

  @override
  String get wardrobeDetailLendingSection => 'الإعارة';

  @override
  String get wardrobeDetailRulesSection => 'القواعد المتعلقة بهذه القطعة';

  @override
  String get wardrobeCareInstructionsHeading => 'تعليمات العناية';

  @override
  String get wardrobeCareEditAction => 'تعديل العناية';

  @override
  String get wardrobeCareSetUpAction => 'إعداد العناية';

  @override
  String get wardrobeCareNotSetUp => 'لم يتم إعداد تعليمات العناية بعد';

  @override
  String get wardrobeCareSaveSuccess => 'تم حفظ تعليمات العناية';

  @override
  String get wardrobeCareSaveError => 'تعذّر حفظ تعليمات العناية';

  @override
  String get wardrobeWashHistoryHeading => 'سجل الغسيل';

  @override
  String get wardrobeWashLogAction => 'تسجيل غسلة';

  @override
  String get wardrobeWashRequiresCareNotice =>
      'أعدّ تعليمات العناية أولاً لتسجيل غسلة';

  @override
  String get wardrobeWashHistoryEmpty => 'لا يوجد سجل غسيل بعد';

  @override
  String get wardrobeWashLogSuccess => 'تم تسجيل الغسلة';

  @override
  String get wardrobeWashLogError => 'تعذّر تسجيل الغسلة';

  @override
  String get wardrobeWashNotesLabel => 'ملاحظات';

  @override
  String get wardrobeDamageNotesHeading => 'ملاحظات التلف';

  @override
  String get wardrobeDamageLogAction => 'تسجيل تلف';

  @override
  String get wardrobeDamageNotesEmpty => 'لا توجد ملاحظات تلف بعد';

  @override
  String get wardrobeDamageLogSuccess => 'تمت إضافة ملاحظة التلف';

  @override
  String get wardrobeDamageLogError => 'تعذّرت إضافة ملاحظة التلف';

  @override
  String get wardrobeDamageNoteLabel => 'ما الذي حدث؟';

  @override
  String get wardrobeCareWashTempLabel => 'درجة حرارة الغسيل';

  @override
  String get wardrobeCareWashProcessLabel => 'طريقة الغسيل';

  @override
  String get wardrobeCareBleachLabel => 'التبييض';

  @override
  String get wardrobeCareDryLabel => 'التجفيف';

  @override
  String get wardrobeCareIronLabel => 'الكي';

  @override
  String get wardrobeCareProfessionalCareLabel => 'العناية المتخصصة';

  @override
  String get wardrobeCareSearchTitle => 'بحث العناية';

  @override
  String get wardrobeCareSearchAnyOption => 'أي';

  @override
  String get wardrobeCareSearchSubmitAction => 'بحث';

  @override
  String get wardrobeCareSearchLoadError => 'فشل بحث العناية';

  @override
  String get wardrobeCareIntervalDaysLabel => 'فاصل الغسيل (بالأيام)';

  @override
  String wardrobeCareIntervalDaysValue(int days) {
    return 'كل $days يوم';
  }

  @override
  String get wardrobeCareLastWashedAtLabel => 'آخر غسلة';

  @override
  String get wardrobeCareTimesWashedLabel => 'عدد مرات الغسيل';

  @override
  String get wardrobeCareNextReminderAtLabel => 'تذكير الغسلة القادمة';

  @override
  String get wardrobeCareNoDetails => 'لا توجد تفاصيل عناية مسجّلة';

  @override
  String get wardrobeCareNoChange => 'بلا تغيير';

  @override
  String get wardrobeLendingNotLentOut => 'غير معارة حاليًا';

  @override
  String get wardrobeLendOutAction => 'إعارة';

  @override
  String get wardrobeLendingDueBackLabel => 'موعد الإرجاع';

  @override
  String get wardrobeLendingConditionBeforeLabel => 'الحالة قبل الإعارة';

  @override
  String get wardrobeLendingNotesLabel => 'ملاحظات';

  @override
  String get wardrobeLendingOverdueBadge => 'متأخر';

  @override
  String get wardrobeLendingLentOutBadge => 'معارة';

  @override
  String get wardrobeLendReturnAction => 'وضع علامة تم الإرجاع';

  @override
  String get wardrobeLendOutSuccess => 'تم وضع علامة الإعارة';

  @override
  String get wardrobeLendOutError => 'تعذّر تسجيل الإعارة';

  @override
  String get wardrobeLendReturnSuccess => 'تم وضع علامة الإرجاع';

  @override
  String get wardrobeLendReturnError => 'تعذّر وضع علامة الإرجاع';

  @override
  String get wardrobeLendingContactLabel => 'جهة الاتصال';

  @override
  String wardrobeLendingLentToValue(String contact) {
    return 'مُعار إلى $contact';
  }

  @override
  String get wardrobeLendingDueBackRequired => 'اختر موعد الإرجاع';

  @override
  String get wardrobeLendingConditionAfterLabel => 'الحالة بعد الإرجاع';

  @override
  String wardrobeItemRuleChipLabel(String kind) {
    return 'قاعدة: $kind';
  }

  @override
  String get wardrobeLendingLoadError => 'تعذّر تحميل الإعارة والاستعارة';

  @override
  String get wardrobeLendingEmptyTitle => 'لا توجد إعارات أو استعارات';

  @override
  String get wardrobeLendingEmptyBody =>
      'ستظهر هنا القطع التي تعيرها أو تستعيرها.';

  @override
  String get wardrobeLendingOutHeading => 'معارة';

  @override
  String get wardrobeBorrowingHeading => 'مستعارة';

  @override
  String get wardrobeBorrowingCreateAction => 'تسجيل قطعة مستعارة';

  @override
  String get wardrobeBorrowingCreateSuccess => 'تم تسجيل الاستعارة';

  @override
  String get wardrobeBorrowingCreateError => 'تعذّر تسجيل الاستعارة';

  @override
  String wardrobeLendingOverdueSince(String date) {
    return 'متأخر منذ $date';
  }

  @override
  String wardrobeLendingDueOn(String date) {
    return 'مستحق في $date';
  }

  @override
  String wardrobeLendingConditionBeforeValue(String condition) {
    return 'الحالة قبل الإعارة: $condition';
  }

  @override
  String wardrobeBorrowingFromLabel(String lender) {
    return 'من $lender';
  }

  @override
  String get wardrobeBorrowingLenderNameLabel => 'اسم المُعير';

  @override
  String get wardrobeBorrowingDescriptionLabel => 'الوصف';

  @override
  String get wardrobeLooksLoadError => 'تعذّر تحميل الإطلالات';

  @override
  String get wardrobeLooksEmptyTitle => 'لا توجد إطلالات بعد';

  @override
  String get wardrobeLooksEmptyBody => 'كوّن إطلالة من القطع التي تملكها.';

  @override
  String get wardrobeLookCreateAction => 'إطلالة جديدة';

  @override
  String get wardrobeLookCreateSuccess => 'تم إنشاء الإطلالة';

  @override
  String get wardrobeLookCreateError => 'تعذّر إنشاء الإطلالة';

  @override
  String get wardrobeLookDeleteTitle => 'حذف هذه الإطلالة؟';

  @override
  String get wardrobeLookDeleteBody => 'سيؤدي هذا إلى حذف الإطلالة نهائيًا.';

  @override
  String get wardrobeLookDeleteSuccess => 'تم حذف الإطلالة';

  @override
  String get wardrobeLookDeleteError => 'تعذّر حذف الإطلالة';

  @override
  String get wardrobeLookDeleteAction => 'حذف الإطلالة';

  @override
  String get wardrobeLookCloneAction => 'نسخ الإطلالة';

  @override
  String get wardrobeLookCloneSuccess => 'تم نسخ الإطلالة';

  @override
  String get wardrobeLookCloneError => 'تعذّر نسخ الإطلالة';

  @override
  String get wardrobeLookUnnamed => 'إطلالة بلا اسم';

  @override
  String get wardrobeRulesAction => 'القواعد';

  @override
  String get wardrobeLookDetailLoadError => 'تعذّر تحميل الإطلالة';

  @override
  String get wardrobeLookDetailWearToday => 'ارتدِ هذه الإطلالة اليوم';

  @override
  String get wardrobeLookDetailPlanSection => 'خطّط لها ليوم ما';

  @override
  String wardrobeLookDetailPlannedFor(String day) {
    return 'مخطط لها يوم $day';
  }

  @override
  String get wardrobeLookDetailPackForTrip => 'احزمها لرحلة';

  @override
  String get wardrobeLookItemsHeading => 'القطع في هذه الإطلالة';

  @override
  String get wardrobeLookItemsEmptyTitle => 'لا توجد قطع بعد';

  @override
  String get wardrobeLookItemsEmptyBody => 'أضف قطعة تملكها إلى هذه الإطلالة.';

  @override
  String get wardrobeLookItemAddAction => 'إضافة قطعة';

  @override
  String get wardrobeLookItemAddSuccess => 'تمت إضافة القطعة';

  @override
  String get wardrobeLookItemAddError => 'تعذّرت إضافة القطعة';

  @override
  String get wardrobeLookItemSwapAction => 'استبدال القطعة';

  @override
  String get wardrobeLookItemSwapSuccess => 'تم استبدال القطعة';

  @override
  String get wardrobeLookItemSwapError => 'تعذّر استبدال القطعة';

  @override
  String get wardrobeLookItemRemoveAction => 'إزالة القطعة';

  @override
  String get wardrobeLookItemRemoveSuccess => 'تمت إزالة القطعة';

  @override
  String get wardrobeLookItemRemoveError => 'تعذّرت إزالة القطعة';

  @override
  String get wardrobeLookItemUnavailableNotice =>
      'لم تعد متاحة — يُفضّل استبدالها';

  @override
  String get wardrobeLookSaveSuccess => 'تم حفظ الإطلالة';

  @override
  String get wardrobeLookSaveError => 'تعذّر حفظ الإطلالة';

  @override
  String get wardrobeLookBlockedTitle => 'محظور بموجب قاعدة إطلالة';

  @override
  String get wardrobeLookNameLabel => 'الاسم';

  @override
  String get wardrobeLookOccasionLabel => 'المناسبة';

  @override
  String get wardrobeLookSeasonLabel => 'الموسم';

  @override
  String get wardrobeLookWeatherLabel => 'الطقس';

  @override
  String get wardrobeLookDressCodeLabel => 'قواعد اللباس';

  @override
  String get wardrobeLookNotesLabel => 'ملاحظات';

  @override
  String get wardrobeLookRatingLabel => 'التقييم';

  @override
  String get wardrobeLookItemPickerTitle => 'اختر قطعة';

  @override
  String get wardrobeLookItemPickerEmpty => 'لا توجد قطع أخرى متاحة';

  @override
  String get wardrobeLookItemRoleLabel => 'الدور';

  @override
  String get wardrobeLookItemSlotLabel => 'الفتحة';

  @override
  String get wardrobeRulesLoadError => 'تعذّر تحميل القواعد';

  @override
  String get wardrobeRulesEmptyTitle => 'لا توجد قواعد بعد';

  @override
  String get wardrobeRulesEmptyBody =>
      'تُبقي القواعد القطع المتعارضة بعيدًا عن إطلالاتك.';

  @override
  String get wardrobeRuleCreateAction => 'قاعدة جديدة';

  @override
  String get wardrobeRuleEditAction => 'تعديل القاعدة';

  @override
  String get wardrobeRuleSaveSuccess => 'تم حفظ القاعدة';

  @override
  String get wardrobeRuleSaveError => 'تعذّر حفظ القاعدة';

  @override
  String get wardrobeRuleDeleteTitle => 'حذف هذه القاعدة؟';

  @override
  String get wardrobeRuleDeleteBody => 'سيؤدي هذا إلى حذف القاعدة نهائيًا.';

  @override
  String get wardrobeRuleDeleteAction => 'حذف القاعدة';

  @override
  String get wardrobeRuleDeleteSuccess => 'تم حذف القاعدة';

  @override
  String get wardrobeRuleDeleteError => 'تعذّر حذف القاعدة';

  @override
  String wardrobeRuleSummary(String kind, String subject, String target) {
    return '$kind: $subject مقابل $target';
  }

  @override
  String get wardrobeRuleDisabledBadge => 'معطّلة';

  @override
  String get wardrobeRuleKindLabel => 'نوع القاعدة';

  @override
  String get wardrobeRuleSubjectKindLabel => 'نوع الموضوع';

  @override
  String get wardrobeRuleSubjectValueLabel => 'قيمة الموضوع';

  @override
  String get wardrobeRuleTargetKindLabel => 'نوع الهدف';

  @override
  String get wardrobeRuleTargetValueLabel => 'قيمة الهدف';

  @override
  String get wardrobeRuleSeverityLabel => 'الشدة';

  @override
  String get wardrobeRuleReasonLabel => 'السبب';

  @override
  String get wardrobeRuleEnabledLabel => 'مفعّلة';

  @override
  String get wardrobeCalendarLoadError => 'تعذّر تحميل التقويم';

  @override
  String get wardrobeCalendarPreviousMonth => 'الشهر السابق';

  @override
  String get wardrobeCalendarNextMonth => 'الشهر التالي';

  @override
  String get wardrobeCalendarLegendPlanned => 'مخطّط';

  @override
  String get wardrobeCalendarLegendWorn => 'تم ارتداؤه';

  @override
  String get wardrobeCalendarPlansHeading => 'الخطط';

  @override
  String get wardrobeCalendarAddPlanAction => 'إضافة خطة';

  @override
  String get wardrobeCalendarNoPlans => 'لا توجد إطلالة مخطّطة لهذا اليوم';

  @override
  String get wardrobeCalendarActualsHeading => 'ما تم ارتداؤه فعليًا';

  @override
  String get wardrobeCalendarNoActuals => 'لم يُسجَّل أي ارتداء لهذا اليوم';

  @override
  String get wardrobeCalendarPlanEditAction => 'تعديل الخطة';

  @override
  String get wardrobeCalendarPlanDeleteAction => 'إلغاء الخطة';

  @override
  String get wardrobeCalendarPlanDeleteTitle => 'إلغاء هذه الخطة؟';

  @override
  String get wardrobeCalendarPlanDeleteBody =>
      'سيؤدي هذا إلى حذف الإطلالة المخطّطة لهذا اليوم نهائيًا.';

  @override
  String get wardrobeCalendarPlanDeleteSuccess => 'تم إلغاء الخطة';

  @override
  String get wardrobeCalendarPlanDeleteError => 'تعذّر إلغاء الخطة';

  @override
  String get wardrobeCalendarPlanSaveSuccess => 'تم حفظ الخطة';

  @override
  String get wardrobeCalendarPlanSaveError => 'تعذّر حفظ الخطة';

  @override
  String get wardrobeCalendarPlanLookLabel => 'الإطلالة';

  @override
  String get wardrobeCalendarPlanNoteLabel => 'ملاحظة';

  @override
  String get wardrobeCalendarPlanStateMatched => 'متطابقة';

  @override
  String get wardrobeCalendarPlanStateDifferent => 'مختلفة';

  @override
  String get wardrobeCalendarPlanStateNotLogged => 'غير مسجّلة';

  @override
  String get wardrobeReportVerbKeep => 'احتفظ';

  @override
  String get wardrobeReportVerbRepair => 'أصلح';

  @override
  String get wardrobeReportVerbSell => 'بِع';

  @override
  String get wardrobeReportVerbDonate => 'تبرّع';

  @override
  String get wardrobeReportVerbReplace => 'استبدل';

  @override
  String get wardrobeReportVerbBuy => 'اشترِ';

  @override
  String get wardrobeReportsLoadError => 'تعذّر تحميل هذا التقرير';

  @override
  String get wardrobeReportsEmptyTitle => 'لا يوجد ما يُعرض';

  @override
  String get wardrobeReportsEmptyBody =>
      'لا توجد قطع تطابق هذا التقرير حاليًا.';

  @override
  String get wardrobeReportsCoverageWornAtLeastOnce =>
      'ارتُديت مرة واحدة على الأقل';

  @override
  String get wardrobeReportsCoverageNeverWorn => 'لم ترتَدِ أبدًا';

  @override
  String get wardrobeReportsCoverageWearsLast30Days =>
      'ارتُديت خلال آخر 30 يومًا';

  @override
  String get wardrobeReportsCoverageLoggedFraction => 'مسجّل';

  @override
  String get wardrobeReportsNeverWorn => 'لم ترتَدِ أبدًا';

  @override
  String wardrobeReportsCostPerWearValue(String amount) {
    return '$amount لكل ارتداء';
  }

  @override
  String get wardrobeImportTitle => 'استيراد';

  @override
  String get wardrobeImportSourcePickerHint =>
      'اختر طريقة إحضار تفاصيل القطعة.';

  @override
  String get wardrobeImportSourcePaste => 'لصق نص';

  @override
  String get wardrobeImportSourceBarcode => 'باركود';

  @override
  String get wardrobeImportSourceUrl => 'رابط المنتج';

  @override
  String get wardrobeImportPasteLabel => 'نص';

  @override
  String get wardrobeImportPasteHint =>
      'الصق وصف الإعلان أو أي نص يذكر هذه القطعة';

  @override
  String get wardrobeImportUrlLabel => 'رابط المنتج';

  @override
  String get wardrobeImportUrlHint => 'https://…';

  @override
  String get wardrobeImportBarcodeLabel => 'باركود / EAN';

  @override
  String get wardrobeImportScanBarcode => 'مسح الباركود';

  @override
  String get wardrobeImportChangeSource => 'تغيير المصدر';

  @override
  String get wardrobeImportStageAction => 'متابعة';

  @override
  String get wardrobeImportApplyAction => 'إضافة القطعة';

  @override
  String get wardrobeImportDiscardAction => 'تجاهل';

  @override
  String get wardrobeImportTryAgain => 'حاول مرة أخرى';

  @override
  String get wardrobeImportNoSourcesAvailable =>
      'لا توجد مصادر استيراد متاحة حاليًا.';

  @override
  String get wardrobeImportNothingStaged =>
      'لم يتم العثور على حقول قابلة للاستخدام.';

  @override
  String get wardrobeImportStageError =>
      'تعذّرت معالجة ذلك — تحقق منه وحاول مرة أخرى.';

  @override
  String get wardrobeImportApplyError => 'تعذّرت إضافة القطعة. حاول مرة أخرى.';

  @override
  String get wardrobeImportUrlSparseWarning =>
      'تم العثور على حقول قليلة فقط في هذه الصفحة — تحقق منها بعناية.';

  @override
  String get wardrobeImportUrlOutcomeBlocked =>
      'حظر هذا الموقع الطلب. جرّب لصق التفاصيل بدلاً من ذلك.';

  @override
  String get wardrobeImportUrlOutcomeUnreachable =>
      'تعذّر الوصول إلى هذه الصفحة. تحقق من الرابط وحاول مرة أخرى.';

  @override
  String get wardrobeImportUrlOutcomeNotHtml =>
      'هذا الرابط لا يشير إلى صفحة ويب.';

  @override
  String get wardrobeImportUrlOutcomeTooLarge =>
      'هذه الصفحة كبيرة جدًا ليتم قراءتها.';

  @override
  String get wardrobeImportUrlOutcomeRejectedTarget =>
      'هذا الرابط غير مسموح به.';

  @override
  String get wardrobeImportSourceSpreadsheet => 'جدول بيانات';

  @override
  String get wardrobeImportSpreadsheetTooLarge =>
      'هذا الملف كبير جدًا (10 ميغابايت كحد أقصى).';

  @override
  String get wardrobeImportSpreadsheetHasHeader => 'الصف الأول هو رأس الجدول';

  @override
  String get wardrobeImportSpreadsheetSkipColumn => 'تخطي هذا العمود';

  @override
  String get wardrobeImportSpreadsheetDoneAction => 'تم';

  @override
  String wardrobeImportSpreadsheetResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count قطعة',
      one: 'تم استيراد قطعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String wardrobeImportSpreadsheetResultErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كان لدى $count صفوف مشكلة',
      one: 'كان لدى صف واحد مشكلة',
    );
    return '$_temp0';
  }

  @override
  String wardrobeImportSpreadsheetRowError(int row, String column) {
    return 'الصف $row، العمود $column';
  }

  @override
  String get wardrobeExportCsvAction => 'تصدير CSV';

  @override
  String get wardrobeExportCsvError => 'تعذّر التصدير. حاول مرة أخرى.';

  @override
  String get wardrobeShareAction => 'مشاركة';

  @override
  String get wardrobeSharesTitle => 'الروابط المشتركة';

  @override
  String get wardrobeSharesEmpty => 'لا توجد روابط مشتركة بعد.';

  @override
  String get wardrobeSharesLoadError => 'تعذّر تحميل الروابط المشتركة.';

  @override
  String wardrobeShareCreateTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مشاركة $count قطعة',
      one: 'مشاركة قطعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeShareRecipientLabel => 'لمن هذا؟';

  @override
  String get wardrobeShareNoExpiry => 'بلا انتهاء صلاحية';

  @override
  String get wardrobeShareShowDateAdded => 'إظهار تاريخ الإضافة';

  @override
  String get wardrobeShareCreateAction => 'إنشاء رابط';

  @override
  String get wardrobeShareCreateError => 'تعذّر إنشاء الرابط. حاول مرة أخرى.';

  @override
  String get wardrobeShareStatusActive => 'نشط';

  @override
  String get wardrobeShareStatusExpired => 'منتهي الصلاحية';

  @override
  String get wardrobeShareStatusRevoked => 'مُلغى';

  @override
  String get wardrobeShareRevokeAction => 'إلغاء';

  @override
  String get wardrobeShareRevokeConfirmTitle => 'إلغاء هذا الرابط؟';

  @override
  String wardrobeShareRevokeConfirmBody(String label) {
    return 'لن يتمكن \"$label\" بعد ذلك من عرض هذه القطع.';
  }

  @override
  String get wardrobeSharedViewerTitle => 'خزانة ملابس مشتركة';

  @override
  String get wardrobeSharedViewerEmpty => 'لا تحتوي هذه المشاركة على أي قطع.';

  @override
  String get wardrobeSharedViewerExpiredTitle => 'هذا الرابط لم يعد متاحًا';

  @override
  String get wardrobeSharedViewerExpiredBody => 'تم إلغاؤه أو انتهت صلاحيته.';

  @override
  String get wardrobeSharedViewerNotFoundTitle => 'الرابط غير موجود';

  @override
  String get wardrobeSharedViewerNotFoundBody =>
      'تحقق من أن لديك الرابط كاملاً.';

  @override
  String get wardrobeSharedViewerLoadError =>
      'تعذّر تحميل خزانة الملابس المشتركة هذه.';

  @override
  String wardrobeSharedViewerAddedOn(String date) {
    return 'أُضيفت في $date';
  }

  @override
  String get wardrobeAiTitle => 'الذكاء الاصطناعي';

  @override
  String get wardrobeAiSettingsTitle => 'إعدادات الذكاء الاصطناعي';

  @override
  String get wardrobeAiSettingsLoadError =>
      'تعذّر تحميل إعدادات الذكاء الاصطناعي';

  @override
  String get wardrobeAiCredentialStorageUnavailable =>
      'لا يوجد تخزين آمن لبيانات الاعتماد على هذا الخادم — حقل مفتاح API معطّل حتى يقوم المسؤول بإعداده.';

  @override
  String get wardrobeAiSettingsBaseUrl => 'عنوان URL الأساسي لمزوّد الخدمة';

  @override
  String get wardrobeAiSettingsModel => 'النموذج';

  @override
  String get wardrobeAiSettingsTimeout => 'مهلة الطلب (ثوانٍ)';

  @override
  String get wardrobeAiSettingsApiKey => 'مفتاح API';

  @override
  String get wardrobeAiSettingsApiKeyConfigured => 'مفتاح API (تم إعداده)';

  @override
  String get wardrobeAiSettingsClearApiKey => 'مسح مفتاح API';

  @override
  String get wardrobeAiSettingsProviderEnabled => 'مزوّد الخدمة مفعّل';

  @override
  String get wardrobeAiSettingsGenerativeEnabled => 'الاقتراحات مفعّلة';

  @override
  String get wardrobeAiSettingsPerceptionEnabled => 'اقتراحات الصور مفعّلة';

  @override
  String get wardrobeAiSettingsTestConnection => 'اختبار الاتصال';

  @override
  String get wardrobeAiSettingsSave => 'حفظ';

  @override
  String get wardrobeAiSettingsSaveSuccess => 'تم حفظ إعدادات الذكاء الاصطناعي';

  @override
  String get wardrobeAiSettingsSaveError =>
      'تعذّر حفظ إعدادات الذكاء الاصطناعي';

  @override
  String get wardrobeAiSettingsTimeoutInvalid =>
      'يجب أن تكون المهلة بين 5 و600 ثانية';

  @override
  String get wardrobeAiLastCheckReady => 'آخر فحص: جاهز';

  @override
  String get wardrobeAiLastCheckNever => 'لم يتم اختبار الاتصال مطلقًا';

  @override
  String wardrobeAiLastCheckError(String code) {
    return 'فشل آخر فحص: $code';
  }

  @override
  String get wardrobeAiTestReady => 'الاتصال جاهز';

  @override
  String wardrobeAiTestError(String code) {
    return 'فشل الاتصال: $code';
  }

  @override
  String get wardrobeAiConsentTitle => 'الإرسال إلى مزوّد الذكاء الاصطناعي؟';

  @override
  String wardrobeAiConsentProvider(String provider) {
    return 'سيُرسل هذا إلى $provider.';
  }

  @override
  String get wardrobeAiConsentSend => 'إرسال';

  @override
  String get wardrobeAiConsentSuggestionItems =>
      'أسماء القطع وأنواعها وخصائصها وتفاصيل الشراء في خزانتك';

  @override
  String get wardrobeAiConsentSuggestionMeasurementsWithheld =>
      'يتم دائمًا حجب المقاسات';

  @override
  String get wardrobeAiTabSuggestions => 'الاقتراحات';

  @override
  String get wardrobeAiTabProposals => 'اقتراحات الصور';

  @override
  String get wardrobeAiAuditAction => 'سجل التدقيق';

  @override
  String get wardrobeAiUnavailable => 'تعذّر التحقق من توفر الذكاء الاصطناعي';

  @override
  String get wardrobeAiNotConfiguredTitle =>
      'لم يتم إعداد الذكاء الاصطناعي بعد';

  @override
  String get wardrobeAiNotConfiguredBody =>
      'يجب على المالك إعداد مزوّد ذكاء اصطناعي قبل توفر الاقتراحات أو اقتراحات الصور.';

  @override
  String get wardrobeAiOpenSettings => 'فتح إعدادات الذكاء الاصطناعي';

  @override
  String get wardrobeAiSuggestionRequested => 'تم طلب الاقتراح';

  @override
  String get wardrobeAiSuggestionDisabledByHost =>
      'الاقتراحات معطّلة على هذا الخادم';

  @override
  String get wardrobeAiSuggestionAlreadyRequested =>
      'تم طلب هذا الاقتراح مسبقًا';

  @override
  String get wardrobeAiSuggestionCreateError => 'تعذّر طلب اقتراح';

  @override
  String get wardrobeAiNewSuggestionTitle => 'اقتراح جديد';

  @override
  String get wardrobeAiKindLabel => 'النوع';

  @override
  String get wardrobeAiHintLabel => 'تلميح (اختياري)';

  @override
  String get wardrobeAiContinueAction => 'متابعة';

  @override
  String get wardrobeAiKindOutfitIdea => 'فكرة إطلالة';

  @override
  String get wardrobeAiKindGapAnalysis => 'تحليل نواقص الخزانة';

  @override
  String get wardrobeAiKindResaleCopy => 'نص إعلان إعادة البيع';

  @override
  String get wardrobeAiKindPackingList => 'قائمة التعبئة';

  @override
  String get wardrobeAiKindCapsuleWardrobe => 'خزانة كبسولية';

  @override
  String get wardrobeAiInboxLoadError =>
      'تعذّر تحميل اقتراحات الذكاء الاصطناعي';

  @override
  String get wardrobeAiSuggestionsEmpty => 'لا توجد اقتراحات بعد';

  @override
  String get wardrobeAiProposalsEmpty => 'لا توجد اقتراحات صور بعد';

  @override
  String get wardrobeAiReject => 'رفض';

  @override
  String get wardrobeAiAccept => 'قبول';

  @override
  String get wardrobeAiUndo => 'تراجع';

  @override
  String get wardrobeAiAuditTitle => 'سجل تدقيق الذكاء الاصطناعي';

  @override
  String get wardrobeAiAuditLoadError => 'تعذّر تحميل سجل التدقيق';

  @override
  String get wardrobeAiAuditEmpty => 'لا يوجد نشاط ذكاء اصطناعي بعد';

  @override
  String get wardrobeAiAuditSuggestionsHeader => 'الاقتراحات';

  @override
  String get wardrobeAiAuditPerceptionHeader => 'دفعات اقتراحات الصور';

  @override
  String get wardrobeStatsRebuildAction => 'إعادة بناء الإحصاءات';

  @override
  String get wardrobeStatsRebuildConfirmTitle => 'إعادة بناء إحصاءات الارتداء؟';

  @override
  String get wardrobeStatsRebuildConfirmBody =>
      'يعيد حساب عدد مرات الارتداء والتكلفة لكل ارتداء لكل قطعة من سجل الارتداء. قد يستغرق ذلك وقتًا لخزانة كبيرة.';

  @override
  String wardrobeStatsRebuildSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إعادة بناء إحصاءات $count قطعة',
      one: 'تمت إعادة بناء إحصاءات قطعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeStatsRebuildError => 'تعذّرت إعادة بناء الإحصاءات';

  @override
  String get wardrobeStyleProfileHeading => 'ملف النمط';

  @override
  String get wardrobeStyleProfileRecomputeAction => 'إعادة الحساب';

  @override
  String get wardrobeStyleProfileLoadError => 'تعذّر تحميل ملف النمط';

  @override
  String get wardrobeStyleProfileEmpty =>
      'لا يوجد ملف نمط بعد — اضغط على «إعادة الحساب» لإنشاء واحد من قطعك.';

  @override
  String wardrobeStyleProfileTotalItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة',
      one: 'قطعة واحدة',
    );
    return '$_temp0 مُتتبَّعة';
  }

  @override
  String get wardrobeStyleProfileTopCategoriesLabel => 'أهم الفئات';

  @override
  String get wardrobeStyleProfileTopColorsLabel => 'أهم الألوان';

  @override
  String wardrobeStyleProfileUnused30dLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة لم تُرتدَ منذ 30 يومًا',
      one: 'قطعة واحدة لم تُرتدَ منذ 30 يومًا',
    );
    return '$_temp0';
  }

  @override
  String wardrobeStyleProfileUnused90dLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة لم تُرتدَ منذ 90 يومًا',
      one: 'قطعة واحدة لم تُرتدَ منذ 90 يومًا',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripsAction => 'الرحلات';

  @override
  String get wardrobeTripsDestinationSubtitle =>
      'تجهيز الحقائب وتنسيق الإطلالات للرحلات القادمة.';

  @override
  String get wardrobeTripsTitle => 'الرحلات والحقائب';

  @override
  String get wardrobeTripsEmptyTitle => 'لا توجد رحلات مخططة';

  @override
  String get wardrobeTripsEmptyBody =>
      'أنشئ رحلة لتجهيز القطع وتنسيق الإطلالات مع نصائح التجهيز.';

  @override
  String get wardrobeTripsLoadError => 'تعذر تحميل الرحلات';

  @override
  String get wardrobeTripNewAction => 'التخطيط لرحلة';

  @override
  String get wardrobeTripNewTitle => 'التخطيط لرحلة';

  @override
  String get wardrobeTripEditTitle => 'تعديل الرحلة';

  @override
  String get wardrobeTripDestinationLabel => 'الوجهة';

  @override
  String get wardrobeTripStartDateLabel => 'تاريخ البدء';

  @override
  String get wardrobeTripEndDateLabel => 'تاريخ الانتهاء';

  @override
  String get wardrobeTripLuggageLabel => 'سعة الأمتعة';

  @override
  String get wardrobeTripLuggageCarryOn => 'حقيبة يد';

  @override
  String get wardrobeTripLuggageSmall => 'صغيرة';

  @override
  String get wardrobeTripLuggageMedium => 'متوسطة';

  @override
  String get wardrobeTripLuggageLarge => 'كبيرة';

  @override
  String get wardrobeTripLaundryLabel => 'تتوفر خدمة غسيل';

  @override
  String get wardrobeTripNotesLabel => 'ملاحظات';

  @override
  String get wardrobeTripSaveSuccess => 'تم حفظ الرحلة';

  @override
  String get wardrobeTripSaveError => 'تعذر حفظ الرحلة';

  @override
  String get wardrobeTripDeleteTitle => 'حذف هذه الرحلة؟';

  @override
  String get wardrobeTripDeleteBody =>
      'سيؤدي هذا إلى حذف الرحلة وقائمة الحقيبة نهائيًا.';

  @override
  String get wardrobeTripDeleteAction => 'حذف الرحلة';

  @override
  String get wardrobeTripDeleteSuccess => 'تم حذف الرحلة';

  @override
  String get wardrobeTripDeleteError => 'تعذر حذف الرحلة';

  @override
  String get wardrobeTripPackListHeading => 'قائمة الحقيبة';

  @override
  String get wardrobeTripPackItemAddAction => 'إضافة قطعة';

  @override
  String get wardrobeTripPackItemEmpty => 'لا توجد قطع في قائمة الحقيبة بعد.';

  @override
  String get wardrobeTripPackFromLookAction => 'إضافة من إطلالة';

  @override
  String get wardrobeTripPackFromLookTitle => 'اختر إطلالة';

  @override
  String get wardrobeTripPackFromLookEmpty => 'لا توجد إطلالات متاحة للتجهيز.';

  @override
  String get wardrobeTripEvaluateWarningsAction => 'فحص الحقيبة';

  @override
  String get wardrobeTripFindingsHeading => 'نصائح التجهيز';

  @override
  String get wardrobeTripNoFindings => 'التجهيز ممتاز! لا توجد تحذيرات.';

  @override
  String get wardrobeTripDismissFindingAction => 'تجاهل';

  @override
  String get wardrobeTripStatePlanned => 'مخطط';

  @override
  String get wardrobeTripStatePacked => 'في الحقيبة';

  @override
  String get wardrobeTripStateMissing => 'مفقود';

  @override
  String get wardrobeTripStateReturned => 'تمت إعادته';

  @override
  String wardrobeTripCounters(int packed, int missing, int returned) {
    return '$packed في الحقيبة · $missing مفقود · $returned تمت إعادته';
  }

  @override
  String get wardrobeWishlistAction => 'قائمة الرغبات';

  @override
  String get wardrobeWishlistDestinationSubtitle =>
      'متابعة القطع المرغوبة، تقلبات الأسعار، ونصائح الشراء.';

  @override
  String get wardrobeWishlistTitle => 'قائمة الرغبات';

  @override
  String get wardrobeWishlistEmptyTitle => 'قائمة الرغبات فارغة';

  @override
  String get wardrobeWishlistEmptyBody =>
      'أضف القطع التي ترغب بشرائها للحصول على نصائح الشراء وتنبيهات الخصومات.';

  @override
  String get wardrobeWishlistLoadError => 'تعذر تحميل قائمة الرغبات';

  @override
  String get wardrobeWishlistNewAction => 'إضافة إلى قائمة الرغبات';

  @override
  String get wardrobeWishlistNewTitle => 'قطعة جديدة في قائمة الرغبات';

  @override
  String get wardrobeWishlistEditTitle => 'تعديل قطعة الرغبات';

  @override
  String get wardrobeWishlistProductLabel => 'اسم المنتج';

  @override
  String get wardrobeWishlistUrlLabel => 'رابط المنتج';

  @override
  String get wardrobeWishlistSizeLabel => 'المقاس المطلوب';

  @override
  String get wardrobeWishlistColourLabel => 'اللون المطلوب';

  @override
  String get wardrobeWishlistFabricLabel => 'ملاحظة القماش / الخامة';

  @override
  String get wardrobeWishlistTargetPriceLabel => 'السعر المستهدف';

  @override
  String get wardrobeWishlistCurrencyLabel => 'العملة';

  @override
  String get wardrobeWishlistPriorityLabel => 'الأولوية';

  @override
  String get wardrobeWishlistPriorityLow => 'منخفضة';

  @override
  String get wardrobeWishlistPriorityMedium => 'متوسطة';

  @override
  String get wardrobeWishlistPriorityHigh => 'عالية';

  @override
  String get wardrobeWishlistReasonLabel => 'سبب الشراء';

  @override
  String get wardrobeWishlistExpectedOutfitsLabel => 'الإطلالات المتوقعة';

  @override
  String get wardrobeWishlistAvailabilityLabel => 'التوفر';

  @override
  String get wardrobeWishlistInStock => 'متوفر';

  @override
  String get wardrobeWishlistBackorder => 'طلب مسبق';

  @override
  String get wardrobeWishlistDiscontinued => 'متوقف إنتاجه';

  @override
  String get wardrobeWishlistDeadlineLabel => 'الموعد النهائي للشراء';

  @override
  String get wardrobeWishlistSaveSuccess => 'تم حفظ القطعة في قائمة الرغبات';

  @override
  String get wardrobeWishlistSaveError => 'تعذر حفظ قطعة الرغبات';

  @override
  String get wardrobeWishlistDeleteTitle => 'إزالة من قائمة الرغبات؟';

  @override
  String get wardrobeWishlistDeleteBody =>
      'سيؤدي هذا إلى إزالة هذه القطعة نهائيًا من قائمة الرغبات.';

  @override
  String get wardrobeWishlistDeleteAction => 'إزالة';

  @override
  String get wardrobeWishlistDeleteSuccess =>
      'تمت إزالة القطعة من قائمة الرغبات';

  @override
  String get wardrobeWishlistDeleteError => 'تعذر إزالة القطعة';

  @override
  String get wardrobeWishlistIncludeFulfilled => 'عرض القطع المشتراة';

  @override
  String get wardrobeWishlistPriceHistoryHeading => 'سجل الأسعار';

  @override
  String get wardrobeWishlistAddPriceEventAction => 'تسجيل ملاحظة سعر';

  @override
  String get wardrobeWishlistPriceEventPriceLabel => 'السعر الملاحظ';

  @override
  String get wardrobeWishlistPriceEventSourceLabel => 'المصدر';

  @override
  String get wardrobeWishlistAdviceHeading => 'نصائح الشراء';

  @override
  String get wardrobeWishlistNoAdvice =>
      'لا توجد تعارضات مع قواعد خزانة الملابس لهذا الشراء.';

  @override
  String get wardrobeWishlistFulfillAction => 'تحديد كمشترى';

  @override
  String get wardrobeWishlistFulfillTitle => 'إتمام شراء قطعة الرغبات';

  @override
  String get wardrobeWishlistFulfillBody =>
      'ربط بقطعة خزانة الملابس المقتناة حديثًا.';

  @override
  String get wardrobeWishlistFulfilledBadge => 'تم الشراء';

  @override
  String get wardrobeResaleHeading => 'إعادة البيع والعرض';

  @override
  String get wardrobeResaleStatusDraft => 'مسودة';

  @override
  String get wardrobeResaleStatusListed => 'معروض';

  @override
  String get wardrobeResaleStatusSold => 'تم البيع';

  @override
  String get wardrobeResaleStatusDelisted => 'ملغي العرض';

  @override
  String get wardrobeResaleCreateAction => 'إنشاء إعلان بيع';

  @override
  String get wardrobeResaleEditAction => 'تعديل الإعلان';

  @override
  String get wardrobeResaleTitleLabel => 'عنوان الإعلان';

  @override
  String get wardrobeResaleDescriptionLabel => 'وصف المنصة';

  @override
  String get wardrobeResalePlatformLabel => 'المنصة';

  @override
  String get wardrobeResaleUrlLabel => 'رابط الإعلان';

  @override
  String get wardrobeResaleAskingPriceLabel => 'السعر المطلوب';

  @override
  String get wardrobeResaleMinPriceLabel => 'الحد الأدنى للسعر';

  @override
  String get wardrobeResaleReducePriceAction => 'تخفيض السعر';

  @override
  String get wardrobeResaleNewPriceLabel => 'السعر الجديد';

  @override
  String get wardrobeResaleReduceReasonLabel => 'سبب التخفيض';

  @override
  String get wardrobeResaleMarkSoldAction => 'تحديد كتم البيع';

  @override
  String get wardrobeResaleSalePriceLabel => 'سعر البيع';

  @override
  String get wardrobeResaleFeesLabel => 'رسوم المنصة';

  @override
  String get wardrobeResaleShippingLabel => 'تكلفة الشحن';

  @override
  String get wardrobeResaleBuyerLabel => 'المشتري';

  @override
  String get wardrobeResaleTrackingLabel => 'رقم التتبع';

  @override
  String get wardrobeResalePaymentStatusLabel => 'حالة الدفع';

  @override
  String get wardrobeResaleBelowFloorWarningTitle =>
      'البيع أقل من الحد الأدنى للسعر';

  @override
  String get wardrobeResaleBelowFloorWarningBody =>
      'صافي العائد أقل من الحد الأدنى المحدد. هل ترغب بفرض البيع على أي حال؟';

  @override
  String get wardrobeResaleForceSellAction => 'فرض البيع';

  @override
  String get wardrobeResaleUnmarkSoldAction => 'إلغاء حالة البيع';

  @override
  String get wardrobeResaleDelistAction => 'إلغاء العرض';

  @override
  String get wardrobeResaleCopyDescriptionAction => 'نسخ وصف المنصة';

  @override
  String get wardrobeResaleCopiedSnackbar => 'تم نسخ وصف المنصة إلى الحافظة';

  @override
  String get wardrobeResaleExportAction => 'تصدير الحزمة';

  @override
  String get wardrobeResaleExportNoPhotos =>
      'لا توجد صور قابلة للتصدير لهذه القطعة بعد.';

  @override
  String get wardrobeResaleExportError => 'تعذّر تصدير هذا العرض';

  @override
  String get wardrobeDedupHeading => 'فحص التطابق والتشابه';

  @override
  String get wardrobeDedupCheckAction => 'فحص التطابق';

  @override
  String get wardrobeDedupNoMatches => 'لم يتم العثور على قطع متطابقة';

  @override
  String wardrobeDedupMatchFound(String name) {
    return 'احتمال تطابق مع: $name';
  }

  @override
  String get wardrobeDedupDismissAction => 'تجاهل التطابق';

  @override
  String get wardrobeDedupDismissedBadge => 'تم التجاهل';

  @override
  String get wardrobeDedupCompareError => 'تعذّر التحقق من التكرارات';

  @override
  String get wardrobeDedupSettingsHeading => 'إعدادات كشف التكرار';

  @override
  String get wardrobeDedupSettingsLoadError =>
      'تعذّر تحميل إعدادات كشف التكرار';

  @override
  String get wardrobeDedupSettingsLastMeasurementHeading => 'آخر قياس للدقة';

  @override
  String get wardrobeDedupSettingsNoMeasurement => 'لم يُسجَّل أي قياس بعد.';

  @override
  String wardrobeDedupSettingsPrecisionRecall(String precision, String recall) {
    return 'الدقة $precision% · الاسترجاع $recall%';
  }

  @override
  String wardrobeDedupSettingsCorpusThreshold(int corpusSize, int threshold) {
    return 'حجم المجموعة $corpusSize · العتبة $threshold';
  }

  @override
  String get wardrobeDedupSettingsEnableToggle =>
      'تفعيل المطابقة الإدراكية للتشابه';

  @override
  String get wardrobeDedupSettingsNotQualified => 'سجّل قياس دقة مؤهلاً أولاً.';

  @override
  String get wardrobeDedupSettingsRecordMeasurementAction => 'تسجيل قياس';

  @override
  String get wardrobeDedupSettingsCorpusSizeLabel => 'حجم المجموعة';

  @override
  String get wardrobeDedupSettingsThresholdLabel => 'عتبة dHash';

  @override
  String get wardrobeDedupSettingsTruePositiveLabel => 'إيجابيات صحيحة';

  @override
  String get wardrobeDedupSettingsFalsePositiveLabel => 'إيجابيات كاذبة';

  @override
  String get wardrobeDedupSettingsTrueNegativeLabel => 'سلبيات صحيحة';

  @override
  String get wardrobeDedupSettingsFalseNegativeLabel => 'سلبيات كاذبة';

  @override
  String get wardrobeDedupSettingsSaveMeasurementAction => 'حفظ القياس';

  @override
  String get wardrobeDedupSettingsMeasurementSaved => 'تم حفظ القياس';

  @override
  String get wardrobeDedupSettingsToggleError => 'تعذّر إتمام هذا الإجراء';

  @override
  String get warrantyAlertDaysLabel => 'أيام تنبيه الضمان';

  @override
  String get warrantyExpiresLabel => 'انتهاء الضمان';

  @override
  String get warrantySection => 'الضمان';

  @override
  String get wsConnected => 'متصل';

  @override
  String get wsDisconnected => 'انقطع الاتصال. قد تكون البيانات قديمة.';

  @override
  String get wsReconnecting => 'جارٍ إعادة الاتصال...';

  @override
  String get wsRetry => 'إعادة المحاولة';

  @override
  String get subTrackerBudgetEmptyBody => 'حدّد حداً شهرياً لكل عملة تستخدمها.';

  @override
  String get subTrackerBudgetsError => 'تعذّر تحميل الميزانيات. حاول مرة أخرى.';

  @override
  String subTrackerBudgetSpentOf(String spent, String limit) {
    return 'تم إنفاق $spent من $limit';
  }

  @override
  String get subTrackerGeneralInfoDescription =>
      'أدخل اسم الاشتراك واختر الفئة المستخدمة في التقارير.';

  @override
  String get subTrackerBillingDetailsDescription =>
      'أدخل المبلغ المتكرر والعملة والدورة وتاريخ الفوترة التالي.';

  @override
  String get subTrackerAdditionalInfoDescription =>
      'أضف ملاحظات اختيارية تساعدك على تمييز هذا الاشتراك.';

  @override
  String get subTrackerSelectNextBillingDate => 'اختيار تاريخ الفوترة التالي';

  @override
  String get subTrackerMutationError => 'تعذّر حفظ التغيير. حاول مرة أخرى.';

  @override
  String get subTrackerYes => 'نعم';

  @override
  String get subTrackerNo => 'لا';

  @override
  String get subTrackerViewList => 'عرض القائمة';

  @override
  String get subTrackerViewGrid => 'عرض الشبكة';

  @override
  String get subTrackerViewTable => 'عرض الجدول';

  @override
  String get subTrackerCustomDateRange => 'نطاق زمني مخصص';

  @override
  String get subTrackerSelectStartDate => 'اختيار تاريخ البدء';

  @override
  String get subTrackerSelectEndDate => 'اختيار تاريخ الانتهاء';

  @override
  String get subTrackerInvalidDateRange =>
      'يجب أن يكون تاريخ الانتهاء في تاريخ البدء أو بعده.';

  @override
  String get subTrackerApplyFilters => 'تطبيق عوامل التصفية';

  @override
  String get subTrackerPauseDateRequired =>
      'اختر تاريخ الاستئناف أو عطّل خيار التاريخ.';

  @override
  String get subTrackerImportPathUnavailable =>
      'لا يمكن لهذه المنصة توفير مسار ملف للاستيراد. استخدم تطبيق سطح المكتب أو الهاتف.';

  @override
  String get subTrackerImportPreviewError =>
      'تعذّر إنشاء معاينة CSV. تحقّق من الملف وحاول مرة أخرى.';

  @override
  String get subTrackerImportPreviewIncomplete =>
      'لا تحتوي المعاينة على جميع الصفوف، لذلك لا يمكن استيرادها بأمان.';

  @override
  String get subTrackerImportMappingIncomplete =>
      'يجب أن يتضمن كل صف اسماً وفئة ومبلغاً موجباً وعملة ودورة فوترة وتاريخ الفوترة التالي وتاريخ البدء بقيم صالحة.';

  @override
  String get subTrackerImportCommitError =>
      'تعذّر استيراد الاشتراكات. لم يتم تأكيد أي نتيجة ناجحة.';

  @override
  String get subTrackerImportDescription =>
      'اختر ملف CSV بحجم لا يتجاوز 5 ميغابايت، وراجع كل عمود تم اكتشافه، ثم ابدأ الاستيراد.';

  @override
  String get subTrackerImportUnmapped => 'غير معيّن';

  @override
  String subTrackerImportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اكتشاف $count صف',
      many: 'تم اكتشاف $count صفاً',
      few: 'تم اكتشاف $count صفوف',
      two: 'تم اكتشاف صفين',
      one: 'تم اكتشاف صف واحد',
      zero: 'لم يتم اكتشاف أي صفوف',
    );
    return '$_temp0';
  }

  @override
  String subTrackerImportResult(int created, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      created,
      locale: localeName,
      other: 'تم استيراد $created اشتراك',
      many: 'تم استيراد $created اشتراكاً',
      few: 'تم استيراد $created اشتراكات',
      two: 'تم استيراد اشتراكين',
      one: 'تم استيراد اشتراك واحد',
      zero: 'لم يتم استيراد أي اشتراك',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: 'فشل $failed صف',
      many: 'فشل $failed صفاً',
      few: 'فشلت $failed صفوف',
      two: 'فشل صفان',
      one: 'فشل صف واحد',
      zero: 'لم يفشل أي صف',
    );
    return '$_temp0. $_temp1.';
  }

  @override
  String subTrackerBillingCycleSemantics(String cycle) {
    return 'دورة الفوترة: $cycle';
  }

  @override
  String get subTrackerApplyColumns => 'تطبيق الأعمدة';

  @override
  String subTrackerCategorySpendSemantics(String category, String amount) {
    return '$category: $amount شهرياً';
  }

  @override
  String get subTrackerDocumentsEmpty => 'لا توجد مستندات مرفقة';

  @override
  String get subTrackerDocumentsError => 'تعذّر تحميل المستندات.';

  @override
  String subTrackerExportReady(String filename) {
    return 'الملف $filename جاهز للمشاركة.';
  }

  @override
  String get adminAddSupportLink => 'إضافة رابط';

  @override
  String get adminAuthCallbackUrl => 'عنوان URL لمعاودة الاتصال';

  @override
  String get adminAuthClientId => 'معرّف العميل';

  @override
  String get adminAuthClientSecret => 'سر العميل';

  @override
  String get adminAuthProviderName => 'اسم المزوّد';

  @override
  String get adminBackupCronExpression => 'تعبير Cron';

  @override
  String get adminBackupCronHint => 'مثال: 0 2 * * *';

  @override
  String get adminBackupExportConfirmBody =>
      'هل تريد تصدير جميع بيانات المثيل إلى ملف نسخة احتياطية؟';

  @override
  String get adminBackupScheduleLabel => 'اسم الجدول';

  @override
  String get adminBackupStrategyMerge => 'دمج';

  @override
  String get adminBackupStrategyReplace => 'استبدال';

  @override
  String get adminBrandingIdentityDescription =>
      'اختر الاسم العام الذي يظهر لهذا المثيل من Hoomi.';

  @override
  String get adminBrandingIdentitySection => 'هوية التطبيق';

  @override
  String get adminBrandingLinksDescription =>
      'أضف روابط آمنة لمعلومات الدعم والخصوصية.';

  @override
  String get adminBrandingLoadError => 'تعذّر تحميل إعدادات العلامة التجارية.';

  @override
  String get adminBrandingLogoDescription =>
      'حمّل الصورة المستخدمة للتعريف بهذا المثيل.';

  @override
  String get adminBrandingLogoSection => 'الشعار';

  @override
  String adminCollectionMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضواً',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا أعضاء',
    );
    return '$_temp0';
  }

  @override
  String get adminCollectionMembersEmpty => 'لا يوجد أعضاء في هذه المجموعة.';

  @override
  String get adminCollectionMembersLoadError => 'تعذّر تحميل أعضاء المجموعة.';

  @override
  String get adminCollectionsLoadError => 'تعذّر تحميل المجموعات.';

  @override
  String get adminDefaultCurrency => 'العملة الافتراضية';

  @override
  String get adminDefaultCurrencyHint => 'USD';

  @override
  String get adminDefaultTimezone => 'المنطقة الزمنية الافتراضية';

  @override
  String get adminDefaultTimezoneHint => 'UTC';

  @override
  String get adminDeleteLogoBody => 'سيُزال شعار المثيل الحالي.';

  @override
  String get adminDeleteLogoTitle => 'حذف الشعار؟';

  @override
  String get adminDocumentationUrl => 'عنوان URL للتوثيق';

  @override
  String get adminGracePeriodHours => 'فترة السماح بالساعات';

  @override
  String get adminHelpLinksSection => 'روابط المساعدة';

  @override
  String get adminInstanceFeaturesSection => 'الميزات';

  @override
  String get adminInstanceLimitsSection => 'الحدود';

  @override
  String get adminInstanceLocalizationSection => 'الترجمة والإعدادات المحلية';

  @override
  String get adminInstanceRegistrationSection => 'التسجيل';

  @override
  String get adminInstanceSettingsLoadError => 'تعذّر تحميل إعدادات المثيل.';

  @override
  String get adminInstanceSettingsSaveError => 'تعذّر حفظ إعدادات المثيل.';

  @override
  String get adminInstanceSettingsSaved => 'تم حفظ إعدادات المثيل.';

  @override
  String get adminInstanceSettingsTitle => 'إعدادات المثيل';

  @override
  String get adminInviteOnly => 'بدعوة فقط';

  @override
  String get adminLandingPageEnabled => 'الصفحة المقصودة مفعّلة';

  @override
  String get adminLinkLabel => 'التسمية';

  @override
  String get adminLinkUrl => 'عنوان URL';

  @override
  String get adminMaxCollectionsPerUser => 'الحد الأقصى للمجموعات لكل مستخدم';

  @override
  String get adminMaxMembersPerCollection => 'الحد الأقصى للأعضاء لكل مجموعة';

  @override
  String get adminMcpAccessSettings => 'إعدادات وصول MCP';

  @override
  String get adminMcpAccessSettingsDescription =>
      'اضبط خيارات MCP التي يوفّرها الخادم لهذا المثيل.';

  @override
  String get adminMcpConfigurationTitle => 'إعداد MCP';

  @override
  String adminMemberEmailRole(String email, String role) {
    return '$email · $role';
  }

  @override
  String get adminNoConfigurableSettings => 'لا توجد إعدادات قابلة للضبط.';

  @override
  String get adminOwnerRoleManagementEnabled => 'إدارة دور المالك مفعّلة';

  @override
  String get adminRegistrationEnabled => 'التسجيل مفعّل';

  @override
  String get adminRemoveMemberAction => 'إزالة العضو';

  @override
  String adminRemoveMemberBody(String name) {
    return 'هل تريد إزالة $name من هذه المجموعة؟';
  }

  @override
  String get adminRemoveMemberTitle => 'إزالة العضو؟';

  @override
  String get adminRemoveSupportLink => 'إزالة الرابط';

  @override
  String get adminReportBugUrl => 'عنوان URL للإبلاغ عن خلل';

  @override
  String get adminRequestFeatureUrl => 'عنوان URL لطلب ميزة';

  @override
  String get adminRequireTwoFactor => 'فرض المصادقة الثنائية';

  @override
  String get adminSelfSelectFreeTier =>
      'السماح للمستخدمين باختيار الفئة المجانية';

  @override
  String get adminStorageLimit => 'حد التخزين';

  @override
  String get adminSubscriptionsEnabled => 'الاشتراكات مفعّلة';

  @override
  String get adminSupportIconCoffee => 'قهوة';

  @override
  String get adminSupportIconHeart => 'قلب';

  @override
  String get adminSupportIconLink => 'رابط';

  @override
  String get adminSupportIconStar => 'نجمة';

  @override
  String get adminSupportLinksTitle => 'روابط الدعم';

  @override
  String get adminTierLimitsHint => 'مثال: itemLimit 100، memberLimit 5';

  @override
  String get adminTierLimitsJsonError =>
      'بيانات JSON غير صالحة. تحقّق من الحدود المدخلة.';

  @override
  String get adminTierLimitsObjectError => 'يجب أن تكون الحدود كائن JSON.';

  @override
  String get adminTiersLoadError => 'تعذّر تحميل فئات الاشتراك.';

  @override
  String get adminUnblockOptionalReason => 'سبب اختياري';

  @override
  String get adminUserSubscriptionsLoadError =>
      'تعذّر تحميل اشتراكات المستخدمين.';

  @override
  String adminUsersSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count مستخدم',
      many: 'تم تحديد $count مستخدماً',
      few: 'تم تحديد $count مستخدمين',
      two: 'تم تحديد مستخدمين',
      one: 'تم تحديد مستخدم واحد',
      zero: 'لم يتم تحديد مستخدمين',
    );
    return '$_temp0';
  }

  @override
  String apiKeyCreatedMetadata(String date, String lastUsed) {
    return 'أُنشئ في $date · $lastUsed';
  }

  @override
  String get appearanceGeneralSection => 'عام';

  @override
  String get comingSoonMessage => 'ستتوفر هذه الميزة في تحديث قادم.';

  @override
  String get copyLinkTooltip => 'نسخ الرابط';

  @override
  String createdOn(String date) {
    return 'أُنشئ في $date';
  }

  @override
  String get deleteInvitationAction => 'حذف الدعوة';

  @override
  String get deleteInvitationBody => 'سيتوقف رابط الدعوة هذا عن العمل فوراً.';

  @override
  String get deleteInvitationTitle => 'حذف الدعوة؟';

  @override
  String get deleteInvitationTooltip => 'حذف الدعوة';

  @override
  String get editProfileSectionDescription =>
      'حدّث الاسم وعنوان البريد الإلكتروني المرتبطين بحسابك.';

  @override
  String get exportFailed => 'فشل التصدير. حاول مجدداً.';

  @override
  String get invalidEmailError => 'أدخل عنوان بريد إلكتروني صالحاً.';

  @override
  String get invitationLinkLabel => 'رابط الدعوة';

  @override
  String get inviteRoleDefault => 'استخدام الدور الافتراضي';

  @override
  String get inviteRoleEditor => 'محرّر';

  @override
  String get inviteRoleOwner => 'مالك';

  @override
  String get inviteRoleViewer => 'مشاهد';

  @override
  String get invitesEmptyAction => 'أنشئ دعوة لإضافة شخص.';

  @override
  String get invitesLoadError => 'تعذّر تحميل الدعوات.';

  @override
  String get mcpConfigSaveError => 'تعذّر حفظ إعداد MCP.';

  @override
  String get memberDefaultRole => 'عضو';

  @override
  String get nonNegativeIntegerError =>
      'أدخل عدداً صحيحاً يساوي صفراً أو أكبر.';

  @override
  String get nonNegativeNumberError => 'أدخل رقماً يساوي صفراً أو أكبر.';

  @override
  String get notificationLogAllStatuses => 'كل الحالات';

  @override
  String get notificationLogAllTopics => 'كل المواضيع';

  @override
  String get notificationLogClearAll => 'مسح الكل';

  @override
  String get notificationLogClearBody =>
      'سيُحذف سجل الإشعارات بالكامل نهائياً. لا يمكن التراجع عن ذلك.';

  @override
  String get notificationLogClearHistory => 'مسح السجل';

  @override
  String get notificationLogClearTitle => 'مسح سجل الإشعارات؟';

  @override
  String get notificationLogDeliveryFailed =>
      'فشل التسليم. تتوفر التفاصيل التقنية في التشخيصات الآمنة.';

  @override
  String get notificationLogEmpty => 'لا يوجد سجل إشعارات';

  @override
  String get notificationLogEmptyBody =>
      'ستظهر هنا الإشعارات المرسلة إلى خدمات الإشعار التي أعددتها.';

  @override
  String get notificationLogFailed => 'فشل';

  @override
  String get notificationLogLoadError => 'تعذّر تحميل سجل الإشعارات.';

  @override
  String get notificationLogNoMatches => 'لا توجد إدخالات مطابقة';

  @override
  String get notificationLogNoMatchesBody =>
      'جرّب موضوعاً أو عامل تصفية حالة مختلفاً.';

  @override
  String get notificationLogRetryError =>
      'تعذّرت إعادة محاولة الإشعارات الفاشلة.';

  @override
  String get notificationLogSent => 'تم الإرسال';

  @override
  String get notifierAppToken => 'رمز التطبيق';

  @override
  String get notifierBotToken => 'رمز الروبوت';

  @override
  String get notifierChannelId => 'معرّف القناة';

  @override
  String get notifierChatId => 'معرّف المحادثة';

  @override
  String get notifierChatIdHelp => 'مستخدم أو مجموعة أو قناة';

  @override
  String get notifierDiscordTokenHelp =>
      'انسخ هذه القيمة من عنوان webhook في Discord.';

  @override
  String get notifierGenericUrlHelp =>
      'استخدم عنوان Shoutrrr الكامل لنقطة النهاية.';

  @override
  String get notifierHost => 'المضيف';

  @override
  String get notifierHostHelp => 'مثال: gotify.example.com';

  @override
  String get notifierSlackWebhookHelp => 'ألصق عنوان webhook الكامل في Slack.';

  @override
  String get notifierSlackWebhookUrl => 'عنوان webhook في Slack';

  @override
  String get notifierTelegramTokenHelp => 'انسخ هذه القيمة من BotFather.';

  @override
  String get notifierType => 'النوع';

  @override
  String get notifierTypeDiscord => 'Discord';

  @override
  String get notifierTypeGeneric => 'عام';

  @override
  String get notifierTypeGotify => 'Gotify';

  @override
  String get notifierTypeSlack => 'Slack';

  @override
  String get notifierTypeTelegram => 'Telegram';

  @override
  String get notifierWebhookToken => 'رمز webhook';

  @override
  String get requiredFieldError => 'هذا الحقل مطلوب.';

  @override
  String get roleDeleteAction => 'حذف الدور';

  @override
  String roleDeleteBody(String name) {
    return 'سيُحذف الدور $name نهائياً.';
  }

  @override
  String get roleDeleteTitle => 'حذف الدور؟';

  @override
  String get roleDeleteTooltip => 'حذف الدور';

  @override
  String get roleEditTooltip => 'تعديل الدور';

  @override
  String roleMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضواً',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا أعضاء',
    );
    return '$_temp0';
  }

  @override
  String get roleSystemLabel => 'النظام';

  @override
  String get securityRevokeSessionBody =>
      'سيتم تسجيل خروج هذا الجهاز من حسابك.';

  @override
  String securityRevokeSessionDeviceBody(String device) {
    return 'سيؤدي ذلك إلى تسجيل خروج $device.';
  }

  @override
  String get securityRevokeSessionTitle => 'إلغاء الجلسة؟';

  @override
  String get securityRevokeSessionTooltip => 'إلغاء الجلسة';

  @override
  String get securitySessionRevoked => 'تم إلغاء الجلسة.';

  @override
  String get shareCreateTitle => 'إنشاء رابط مشاركة';

  @override
  String shareExpiresOn(String date) {
    return 'تنتهي الصلاحية في $date';
  }

  @override
  String get shareExpiryHint => 'اختر تاريخ انتهاء اختياري.';

  @override
  String get shareNoExpiry => 'بلا تاريخ انتهاء';

  @override
  String get shareRevokeAction => 'إلغاء المشاركة';

  @override
  String get shareRevokeBody => 'سيفقد كل من يستخدم هذا الرابط الوصول فوراً.';

  @override
  String get shareRevokeTitle => 'إلغاء رابط المشاركة؟';

  @override
  String get shareRevokeTooltip => 'إلغاء المشاركة';

  @override
  String get sharesLoadError => 'تعذّر تحميل روابط المشاركة.';

  @override
  String get signOutConfirmationBody =>
      'ستحتاج إلى تسجيل الدخول مجدداً للوصول إلى حسابك.';

  @override
  String get syncDiagnosticsSettingsSubtitle =>
      'راجع التغييرات والمرفقات والتعارضات المعلقة.';

  @override
  String get syncDiagnosticsTitle => 'تشخيصات المزامنة';

  @override
  String get toolsBackupExportDescription =>
      'نزّل جميع البيانات كملف نسخة احتياطية.';

  @override
  String get toolsBackupImportDescription =>
      'استعد البيانات من ملف نسخة احتياطية.';

  @override
  String get toolsCsvExport => 'تصدير بصيغة CSV';

  @override
  String get toolsCsvExportDescription => 'نزّل العناصر كجدول بيانات.';

  @override
  String get toolsCsvImport => 'استيراد من CSV';

  @override
  String get toolsCsvImportDescription => 'حمّل ملف CSV لإضافة عناصر.';

  @override
  String get toolsUtilityEnsureImportReferences => 'ضمان مراجع الاستيراد';

  @override
  String get toolsUtilityEnsureImportReferencesDescription =>
      'استكمل معرّفات مصادر الاستيراد المفقودة.';

  @override
  String get validHttpsUrlError => 'أدخل عنوان HTTP أو HTTPS صالحاً.';

  @override
  String get syncDiagnosticsRefresh => 'تحديث';

  @override
  String get syncDiagnosticsOnline => 'متصل';

  @override
  String get syncDiagnosticsOffline => 'غير متصل';

  @override
  String get syncDiagnosticsIdle => 'خامل';

  @override
  String get syncDiagnosticsPushing => 'جارٍ رفع التغييرات';

  @override
  String get syncDiagnosticsPulling => 'جارٍ جلب التحديثات';

  @override
  String get syncDiagnosticsError => 'خطأ';

  @override
  String get syncDiagnosticsLastSuccessful => 'آخر مزامنة ناجحة';

  @override
  String get syncDiagnosticsNotSyncedYet => 'لم تتم المزامنة بعد';

  @override
  String syncDiagnosticsLastSynced(String relativeTime) {
    return 'آخر مزامنة: $relativeTime';
  }

  @override
  String get syncDiagnosticsLastError => 'آخر خطأ';

  @override
  String get syncDiagnosticsSyncNow => 'مزامنة الآن';

  @override
  String get syncDiagnosticsRetryFailed => 'إعادة محاولة العناصر الفاشلة';

  @override
  String get syncDiagnosticsConnectionLost =>
      'انقطع الاتصال. سنعيد المحاولة تلقائياً.';

  @override
  String get syncDiagnosticsServerRejected =>
      'رفض الخادم التغيير. سنعيد المحاولة تلقائياً.';

  @override
  String get syncDiagnosticsRetryNextCycle =>
      'ستُعاد محاولة المزامنة في الدورة التالية.';

  @override
  String get syncDiagnosticsGenericError =>
      'تعذّرت المزامنة الآن. استخدم «مزامنة الآن» للمحاولة مجدداً.';

  @override
  String get syncDiagnosticsChanges => 'التغييرات';

  @override
  String get syncDiagnosticsChangesEmpty => 'لا توجد تغييرات تنتظر المزامنة.';

  @override
  String get syncDiagnosticsAttachments => 'المرفقات';

  @override
  String get syncDiagnosticsAttachmentsEmpty => 'لا توجد مرفقات تنتظر الرفع.';

  @override
  String get syncDiagnosticsConflicts => 'التعارضات';

  @override
  String get syncDiagnosticsConflictsEmpty =>
      'لا توجد تعارضات تحتاج إلى مراجعة.';

  @override
  String get syncDiagnosticsModules => 'الوحدات';

  @override
  String get syncDiagnosticsModulesEmpty => 'لا توجد بيانات مخزنة مؤقتاً بعد.';

  @override
  String get syncDiagnosticsRetry => 'إعادة المحاولة';

  @override
  String get syncDiagnosticsMarkReviewed => 'وضع علامة تمت المراجعة';

  @override
  String syncDiagnosticsAttachmentsUploading(int completed, int total) {
    return 'جارٍ رفع $completed من أصل $total مرفقاً';
  }

  @override
  String syncDiagnosticsAttachmentsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرفق ينتظر',
      many: '$count مرفقاً ينتظر',
      few: '$count مرفقات تنتظر',
      two: 'مرفقان ينتظران',
      one: 'مرفق واحد ينتظر',
      zero: 'لا توجد مرفقات منتظرة',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsAttachmentsFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل $count مرفق',
      many: 'فشل $count مرفقاً',
      few: 'فشلت $count مرفقات',
      two: 'فشل مرفقان',
      one: 'فشل مرفق واحد',
      zero: 'لا توجد مرفقات فاشلة',
    );
    return '$_temp0';
  }

  @override
  String get syncDiagnosticsCreate => 'إنشاء';

  @override
  String get syncDiagnosticsUpdate => 'تحديث';

  @override
  String get syncDiagnosticsDelete => 'حذف';

  @override
  String syncDiagnosticsMutation(String operation, String entity) {
    return '$operation: $entity';
  }

  @override
  String syncDiagnosticsQueued(String relativeTime) {
    return 'في قائمة الانتظار: $relativeTime';
  }

  @override
  String syncDiagnosticsFailedAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل بعد $count محاولة',
      many: 'فشل بعد $count محاولة',
      few: 'فشل بعد $count محاولات',
      two: 'فشل بعد محاولتين',
      one: 'فشل بعد محاولة واحدة',
      zero: 'فشل قبل المحاولة الأولى',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsConflictResolved(String entity, String kind) {
    return 'تم حل تعارض $entity ($kind)';
  }

  @override
  String syncDiagnosticsConflictWinner(String relativeTime, String winner) {
    return 'تم الحل $relativeTime · فاز $winner';
  }

  @override
  String get syncDiagnosticsEntityItem => 'عنصر';

  @override
  String get syncDiagnosticsEntitySpoolUse => 'استخدام البكرة';

  @override
  String get syncDiagnosticsEntitySpoolWeight => 'وزن البكرة';

  @override
  String get syncDiagnosticsEntityMeterReading => 'قراءة العداد';

  @override
  String get syncDiagnosticsEntityMaintenance => 'الصيانة';

  @override
  String get syncDiagnosticsEntityRecipe => 'وصفة';

  @override
  String get syncDiagnosticsEntityTemplate => 'قالب';

  @override
  String get syncDiagnosticsEntityWardrobeItem => 'قطعة ملابس';

  @override
  String get syncDiagnosticsConflictServerNewer => 'نسخة الخادم أحدث';

  @override
  String get syncDiagnosticsConflictLocalNewer => 'النسخة المحلية أحدث';

  @override
  String get syncDiagnosticsConflictServerRemoved => 'محذوف من الخادم';

  @override
  String get syncDiagnosticsConflictLocalRemoved => 'محذوف محلياً';

  @override
  String get syncDiagnosticsConflictMerged => 'مدمج';

  @override
  String get syncDiagnosticsConflictIdempotency =>
      'تم تسجيل المزامنة بشكل مختلف';

  @override
  String get syncDiagnosticsJustNow => 'الآن';

  @override
  String syncDiagnosticsMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count دقيقة',
      many: 'قبل $count دقيقة',
      few: 'قبل $count دقائق',
      two: 'قبل دقيقتين',
      one: 'قبل دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count ساعة',
      many: 'قبل $count ساعة',
      few: 'قبل $count ساعات',
      two: 'قبل ساعتين',
      one: 'قبل ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يوم',
      many: 'قبل $count يوماً',
      few: 'قبل $count أيام',
      two: 'قبل يومين',
      one: 'قبل يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get notifierTestAction => 'اختبار وسيلة الإشعار';

  @override
  String get notifierIsInactive => 'غير مفعّل';

  @override
  String get adminSupportIconGithub => 'GitHub';

  @override
  String get adminSupportIconPaypal => 'PayPal';

  @override
  String get adminAiSaveError => 'تعذّر حفظ إعدادات الذكاء الاصطناعي.';

  @override
  String get adminAiSubtitle =>
      'راجع خيارات الذكاء الاصطناعي وMCP التي يوفرها الخادم وعدّلها.';

  @override
  String get adminAuthActionError => 'تعذّر إكمال التغيير على موفّر المصادقة.';

  @override
  String adminAuthProviderMetadata(String clientId, String status) {
    return '$clientId · $status';
  }

  @override
  String get adminAuthSubtitle =>
      'أدِر موفّري OIDC المتاحين لتسجيل الدخول إلى هذه النسخة.';

  @override
  String get adminBackToDashboard => 'العودة إلى لوحة المعلومات';

  @override
  String get adminBackupActionError => 'تعذّر إكمال إجراء النسخ الاحتياطي.';

  @override
  String adminBackupFileMetadata(String size, String date) {
    return '$size · $date';
  }

  @override
  String get adminBackupLoadError => 'تعذّر تحميل ملفات النسخ الاحتياطي.';

  @override
  String get adminBackupNoNextRun => 'لا يوجد تشغيل تالٍ مجدول';

  @override
  String get adminBackupSchedulesEmptyBody =>
      'أضف جدولاً لإنشاء النسخ الاحتياطية تلقائياً.';

  @override
  String get adminBackupSchedulesEmptyHeading =>
      'لا توجد جداول للنسخ الاحتياطي';

  @override
  String get adminBackupSchedulesLoadError =>
      'تعذّر تحميل جداول النسخ الاحتياطي.';

  @override
  String adminBackupSizeMegabytes(String value) {
    return '$value م.ب.';
  }

  @override
  String get adminBackupSubtitle =>
      'صدّر لقطات النسخة المحمية واستعدها وجدولها.';

  @override
  String get adminBrandingLogoReady => 'سيُرفع الشعار المحدد عند الحفظ.';

  @override
  String get adminBrandingLogoSemanticLabel => 'شعار النسخة الحالي';

  @override
  String get adminBrandingSaveError => 'تعذّر حفظ إعدادات الهوية البصرية.';

  @override
  String get adminBrandingSubtitle =>
      'تحكّم في الهوية العامة والروابط والشعار لهذه النسخة.';

  @override
  String get adminCollectionActionError => 'تعذّر إكمال التغيير على المجموعة.';

  @override
  String adminCollectionMetadata(String owner, String members) {
    return '$owner · $members';
  }

  @override
  String get adminCollectionOwnerUnknown => 'المالك غير متاح';

  @override
  String get adminCollectionsSubtitle =>
      'راجع مجموعات النسخة وعضوياتها وعمليات حذف البيانات.';

  @override
  String get adminFileUploadUnavailable =>
      'رفع الملفات غير متاح على هذه المنصة.';

  @override
  String get adminHelpLinksDescription =>
      'حدّد وجهات التوثيق وبلاغات الأخطاء وطلبات الميزات.';

  @override
  String get adminInstanceFeaturesDescription =>
      'اختر إمكانات المنتج المتاحة على مستوى النسخة.';

  @override
  String get adminInstanceLimitsDescription =>
      'حدّد قيوداً غير سالبة للحسابات الجديدة والحالية.';

  @override
  String get adminInstanceLocalizationDescription =>
      'حدّد العملة والمنطقة الزمنية الافتراضيتين للنسخة.';

  @override
  String get adminInstanceRegistrationDescription =>
      'تحكّم في من يمكنه التسجيل وإجراءات حماية تسجيل الدخول المطلوبة.';

  @override
  String get adminInstanceSettingsSubtitle =>
      'أدِر التسجيل والقيم الافتراضية والقيود وإمكانات النسخة.';

  @override
  String get adminInstanceSubscriptionsDescription =>
      'فعّل الاشتراكات وحدّد فترة السماح للحساب.';

  @override
  String get adminLandingPageSaveError => 'تعذّر حفظ الصفحة الترحيبية.';

  @override
  String get adminLandingPageSubtitle =>
      'عدّل محتوى HTML العام الذي يظهر قبل تسجيل الدخول.';

  @override
  String get adminLinkIcon => 'الأيقونة';

  @override
  String get adminMcpAccessLevelDescription =>
      'اختر أعلى مستوى عمليات يُمنح لعملاء MCP.';

  @override
  String get adminMcpAdminOperationsDescription =>
      'اسمح لعملاء MCP بطلب عمليات إدارة النسخة.';

  @override
  String get adminMcpConfigurationSubtitle =>
      'تحكّم في وصول وقت التشغيل إلى خدمة MCP للنسخة.';

  @override
  String get adminMcpRuntimeDescription => 'شغّل خدمة MCP للنسخة أو أوقفها.';

  @override
  String get adminMcpRuntimeSection => 'خدمة MCP';

  @override
  String get adminModuleActionError => 'تعذّر تغيير حالة الوحدة.';

  @override
  String get adminModulesSubtitle =>
      'تحكّم في وحدات الخادم النشطة لهذه النسخة.';

  @override
  String get adminRemoveMemberError => 'تعذّرت إزالة العضو من المجموعة.';

  @override
  String get adminRoleEditor => 'محرّر';

  @override
  String get adminRoleOwner => 'مالك';

  @override
  String get adminRoleViewer => 'مشاهد';

  @override
  String get adminSubscriptionsSubtitle =>
      'أدِر مستويات الاشتراك وعيّنها للمستخدمين.';

  @override
  String get adminSupportLinksDescription =>
      'أضف وجهات الدعم العامة المعروضة في التطبيق.';

  @override
  String get adminSupportLinksEmpty => 'لم تُضف أي روابط دعم.';

  @override
  String get adminSupportLinksLoadError => 'تعذّر تحميل روابط الدعم.';

  @override
  String get adminSupportLinksSaveError => 'تعذّر حفظ روابط الدعم.';

  @override
  String get adminSupportLinksSaved => 'حُفظت روابط الدعم.';

  @override
  String get adminSupportLinksSubtitle =>
      'أدِر وجهات المساعدة والدعم لهذه النسخة.';

  @override
  String get adminAuthAllowedDomains => 'نطاقات البريد المسموح بها';

  @override
  String get adminAuthAllowedDomainsHelper =>
      'افصل بينها بفواصل. اتركه فارغًا للسماح بأي نطاق.';

  @override
  String get adminAuthAuthUrl => 'رابط التفويض';

  @override
  String get adminAuthAutoRedirect => 'إعادة التوجيه إلى هذا المزوّد';

  @override
  String get adminAuthAutoRedirectHelper =>
      'تخطَّ صفحة تسجيل الدخول وانتقل مباشرة إلى المزوّد.';

  @override
  String get adminAuthAutoRegister => 'إنشاء الحسابات تلقائيًا';

  @override
  String get adminAuthAutoRegisterHelper =>
      'يحصل المستخدمون الجدد على حساب عند تسجيل دخولهم لأول مرة.';

  @override
  String get adminAuthButtonText => 'نص زر تسجيل الدخول';

  @override
  String get adminAuthClientSecretKeep =>
      'اتركه فارغًا للإبقاء على السر الحالي.';

  @override
  String get adminAuthCreated => 'تمت إضافة المزوّد.';

  @override
  String adminAuthDeleteNamedTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get adminAuthDeleted => 'تم حذف المزوّد.';

  @override
  String get adminAuthDisableInstead => 'تعطيله بدلًا من ذلك';

  @override
  String get adminAuthDisabledInstead =>
      'تم تعطيل المزوّد. تم الاحتفاظ بالحسابات المرتبطة.';

  @override
  String get adminAuthIssuerUrl => 'رابط الجهة المُصدِرة';

  @override
  String get adminAuthLinkedUsersBody =>
      'يسجّل بعض المستخدمين الدخول عبر هذا المزوّد، لذا لا يمكن حذفه. هل تريد تعطيله بدلًا من ذلك؟ سيتم الاحتفاظ بحساباتهم.';

  @override
  String get adminAuthLinkedUsersTitle => 'المزوّد قيد الاستخدام';

  @override
  String get adminAuthPresetCustom => 'OAuth 2.0 مخصص';

  @override
  String get adminAuthPresetGithub => 'GitHub';

  @override
  String get adminAuthPresetGoogle => 'Google';

  @override
  String get adminAuthPresetOidc => 'OpenID Connect';

  @override
  String get adminAuthProviderType => 'نوع المزوّد';

  @override
  String get adminAuthRedirectUrl => 'رابط إعادة التوجيه';

  @override
  String get adminAuthRedirectUrlHelper => 'سجّل هذا الرابط لدى المزوّد.';

  @override
  String get adminAuthScopes => 'النطاقات (Scopes)';

  @override
  String get adminAuthScopesHelper =>
      'افصل بينها بمسافات. اتركه فارغًا لاستخدام الإعدادات الافتراضية للمزوّد.';

  @override
  String get adminAuthSlug => 'المعرّف';

  @override
  String get adminAuthSlugHelper =>
      'أحرف إنجليزية صغيرة وأرقام وشرطات. جزء من رابط تسجيل الدخول؛ لا يمكن تغييره لاحقًا.';

  @override
  String get adminAuthSlugInvalid =>
      'استخدم أحرفًا إنجليزية صغيرة وأرقامًا وشرطات.';

  @override
  String adminAuthToggleSemantics(String name) {
    return 'تفعيل $name';
  }

  @override
  String get adminAuthTokenUrl => 'رابط الرمز المميز';

  @override
  String get adminAuthUpdated => 'تم تحديث المزوّد.';

  @override
  String get adminAuthUserinfoUrl => 'رابط معلومات المستخدم';

  @override
  String get adminBackupActionsHint =>
      'تشمل النسخ الاحتياطية المجموعة التي تستخدمها حاليًا.';

  @override
  String get adminBackupCancelJob => 'إلغاء';

  @override
  String get adminBackupDayOfMonth => 'يوم الشهر';

  @override
  String get adminBackupDayOfMonthHelper =>
      'الأيام من 29 إلى 31 غير متاحة لضمان التشغيل في كل شهر.';

  @override
  String adminBackupDayOfMonthValue(int day) {
    return 'اليوم $day';
  }

  @override
  String get adminBackupDayOfWeek => 'يوم الأسبوع';

  @override
  String get adminBackupDeleted => 'تم حذف النسخة الاحتياطية.';

  @override
  String adminBackupDestinationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وجهة إضافية',
      many: '$count وجهة إضافية',
      few: '$count وجهات إضافية',
      two: 'وجهتان إضافيتان',
      one: 'وجهة إضافية واحدة',
      zero: 'محفوظة على الخادم',
    );
    return '$_temp0';
  }

  @override
  String get adminBackupDestinationsNote =>
      'تُدار الوجهات البعيدة (S3 وWebDAV وGoogle Drive) من لوحة الإدارة على الويب، وتبقى كما هي عند تعديل الجدول هنا.';

  @override
  String get adminBackupExportDone => 'تم إنشاء النسخة الاحتياطية.';

  @override
  String get adminBackupFrequency => 'التكرار';

  @override
  String get adminBackupFrequencyDaily => 'يوميًا';

  @override
  String get adminBackupFrequencyMonthly => 'شهريًا';

  @override
  String get adminBackupFrequencyWeekly => 'أسبوعيًا';

  @override
  String get adminBackupImportDone => 'اكتملت الاستعادة.';

  @override
  String get adminBackupImporting => 'جارٍ الاستعادة…';

  @override
  String get adminBackupIncludeAttachments => 'تضمين المرفقات';

  @override
  String get adminBackupInvalidArchive =>
      'هذا الملف ليس نسخة احتياطية صالحة من Hoomi.';

  @override
  String get adminBackupJobFailed => 'فشلت مهمة النسخ الاحتياطي.';

  @override
  String get adminBackupJobRunning =>
      'هناك نسخ احتياطي أو استعادة قيد التشغيل بالفعل. حاول مرة أخرى عند انتهائه.';

  @override
  String get adminBackupJobUnknown =>
      'تعذّر تتبّع المهمة. اسحب للتحديث للتحقق من نتيجتها.';

  @override
  String get adminBackupJobWarnings => 'اكتملت مع وجود تحذيرات.';

  @override
  String adminBackupLastRun(String date) {
    return 'آخر تشغيل $date';
  }

  @override
  String get adminBackupNeverRun => 'لم يُشغَّل بعد';

  @override
  String get adminBackupOwnerOnly =>
      'يمكن لمالك المجموعة فقط إدارة النسخ الاحتياطية.';

  @override
  String get adminBackupRestoreConfirmAction => 'استبدال البيانات';

  @override
  String adminBackupRestoreConfirmBody(String file) {
    return 'سيتم حذف جميع البيانات الحالية في هذه المجموعة واستبدالها بمحتوى $file. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get adminBackupRestoreConfirmTitle => 'استبدال جميع البيانات؟';

  @override
  String get adminBackupRetention => 'عدد النسخ المحتفظ بها';

  @override
  String get adminBackupRetentionHelper => 'بين 1 و100. تُحذف النسخ الأقدم.';

  @override
  String get adminBackupScheduleDeleted => 'تم حذف الجدول.';

  @override
  String get adminBackupScheduleEnabled => 'الجدول نشط';

  @override
  String get adminBackupScheduleSaved => 'تم حفظ الجدول.';

  @override
  String get adminBackupScheduledBadge => 'مجدولة';

  @override
  String get adminBackupStrategyMergeHelp =>
      'يضيف السجلات من النسخة الاحتياطية ويحتفظ بالبيانات الحالية.';

  @override
  String get adminBackupStrategyReplaceHelp =>
      'يحذف البيانات الحالية ثم يستعيد النسخة الاحتياطية. لا يمكن التراجع عنه.';

  @override
  String get adminBackupTimeOfDay => 'الوقت (UTC)';

  @override
  String adminBackupTimeUtc(String time) {
    return '$time UTC';
  }

  @override
  String get adminBrandingLogoFormats => 'صورة بتنسيق PNG أو JPEG أو WebP.';

  @override
  String get adminBrandingLogoRemoved => 'تمت إزالة الشعار.';

  @override
  String get adminBrandingSaved => 'تم حفظ الهوية.';

  @override
  String get adminErrorForbidden => 'ليست لديك صلاحية للقيام بذلك.';

  @override
  String get adminErrorOffline =>
      'أنت غير متصل. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get adminInstanceMaintenanceDescription =>
      'خطّط لنافذة أسبوعية مدتها ساعة واحدة للتحديثات.';

  @override
  String get adminInstanceMaintenanceSection => 'نافذة الصيانة';

  @override
  String get adminInstanceSecurityDescription =>
      'اختر مدة الاحتفاظ بأحداث الأمان.';

  @override
  String get adminInstanceSecuritySection => 'أحداث الأمان';

  @override
  String get adminKeepEditing => 'متابعة التعديل';

  @override
  String get adminLandingPageModeCode => 'HTML مخصص';

  @override
  String get adminLandingPageModeDescription =>
      'اختر ما يراه الزوار قبل تسجيل الدخول.';

  @override
  String get adminLandingPageModeLabel => 'نوع الصفحة';

  @override
  String get adminLandingPageModeVisual => 'التخطيط القياسي';

  @override
  String get adminLandingPageSanitizedNote =>
      'تُزال البرامج النصية ومعالجات الأحداث والإطارات المضمّنة عند الحفظ.';

  @override
  String get adminLandingPageSaved => 'تم حفظ الصفحة الرئيسية.';

  @override
  String get adminLandingPageVisualHelper =>
      'القسم الرئيسي والميزات ودعوة الإجراء. حرّر نصوصها من لوحة الإدارة على الويب.';

  @override
  String get adminMaintenanceBanner => 'عرض شريط تنبيه قبل الصيانة';

  @override
  String get adminMaintenanceDay => 'اليوم';

  @override
  String get adminMaintenanceEnabled => 'تفعيل نافذة الصيانة';

  @override
  String get adminMaintenanceTime => 'وقت البدء (UTC)';

  @override
  String get adminMaintenanceTimeInvalid =>
      'استخدم صيغة 24 ساعة HH:MM، مثل 02:00.';

  @override
  String get adminMcpAccessFull => 'وصول كامل';

  @override
  String get adminMcpAccessFullHelp => 'قراءة البيانات وتغييرها وحذفها.';

  @override
  String get adminMcpAccessReadOnly => 'قراءة فقط';

  @override
  String get adminMcpAccessReadOnlyHelp =>
      'يمكن لمساعدي الذكاء الاصطناعي البحث في البيانات دون تغييرها.';

  @override
  String get adminMcpAccessReadWrite => 'قراءة وكتابة';

  @override
  String get adminMcpAccessReadWriteHelp =>
      'قراءة البيانات وإنشاء السجلات أو تحديثها.';

  @override
  String get adminMcpApiKeysBody =>
      'يتصل مساعدو الذكاء الاصطناعي باستخدام مفاتيح API شخصية. يمكن تقييد كل مفتاح بشكل إضافي.';

  @override
  String get adminMcpApiKeysTitle => 'مفاتيح API';

  @override
  String get adminMcpManageApiKeys => 'إدارة مفاتيح API';

  @override
  String get adminMcpScopeNote => 'ينطبق على المجموعة التي تستخدمها حاليًا.';

  @override
  String get adminModuleNotInPlan => 'غير مضمّن في الخطة الحالية';

  @override
  String get adminModuleRequired => 'مطلوب';

  @override
  String get adminPositiveIntegerError => 'أدخل عددًا صحيحًا يساوي 1 أو أكثر.';

  @override
  String get adminReplaceLogo => 'استبدال الشعار';

  @override
  String get adminScopeActiveCollection =>
      'تنطبق التغييرات على المجموعة التي تستخدمها حاليًا.';

  @override
  String get adminSecurityExportBeforePurge => 'تصدير الأحداث قبل حذفها';

  @override
  String get adminSecurityRetentionDays => 'الاحتفاظ بالأحداث (بالأيام)';

  @override
  String get adminStorageLimitHelper => 'بالميغابايت. 0 تعني غير محدود.';

  @override
  String adminSupportLinkNumber(int number) {
    return 'الرابط $number';
  }

  @override
  String get adminTierActionError => 'تعذّر إكمال التغيير على مستوى الاشتراك.';

  @override
  String adminTierMonthlyPrice(String price) {
    return '$price شهرياً';
  }

  @override
  String get adminUnblockActionError => 'تعذّر إكمال طلب إلغاء الحظر.';

  @override
  String get adminUnblockSubtitle =>
      'راجع طلبات الحسابات المحظورة وسجّل قراراً.';

  @override
  String get adminUserActionError => 'تعذّر إكمال التغيير على حساب المستخدم.';

  @override
  String adminUserMetadata(String email, String role) {
    return '$email · $role';
  }

  @override
  String get adminUserSubscriptionActionError =>
      'تعذّر إكمال التغيير على اشتراك المستخدم.';

  @override
  String get adminUsersSubtitle =>
      'ابحث عن المستخدمين وأدِر وصولهم وأدوارهم في النسخة.';

  @override
  String get adminFilterAll => 'الكل';

  @override
  String get adminUsersFilterBlocked => 'محظورون';

  @override
  String get adminNoMatchesHeading => 'لا توجد نتائج';

  @override
  String get adminNoExpirationUnsupported =>
      'يمكن تغيير تاريخ الانتهاء الحالي لكن لا يمكن إزالته.';

  @override
  String get adminUsersFilterSuperusers => 'المشرفون';

  @override
  String get adminUsersSort => 'ترتيب المستخدمين';

  @override
  String get adminUsersSortName => 'الاسم';

  @override
  String get adminUsersSortEmail => 'البريد الإلكتروني';

  @override
  String get adminUsersSortNewest => 'الأحدث أولاً';

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مستخدم',
      many: '$count مستخدماً',
      few: '$count مستخدمين',
      two: 'مستخدمان',
      one: 'مستخدم واحد',
      zero: 'لا يوجد مستخدمون',
    );
    return '$_temp0';
  }

  @override
  String get adminUserBadgeSuperuser => 'مشرف';

  @override
  String get adminUserBadge2fa => 'المصادقة الثنائية مفعّلة';

  @override
  String get adminUserBadgeYou => 'أنت';

  @override
  String adminUserMembership(String collection, String role) {
    return '$collection ($role)';
  }

  @override
  String get adminUserNoCollections => 'ليس عضواً في أي مجموعة';

  @override
  String adminBlockUserNamedTitle(String name) {
    return 'حظر $name؟';
  }

  @override
  String get adminBlockUserNamedBody =>
      'سيتم تسجيل خروجه من كل الأجهزة ولن يتمكن من استخدام Hoomi حتى تلغي الحظر.';

  @override
  String adminUnblockUserNamedTitle(String name) {
    return 'إلغاء حظر $name؟';
  }

  @override
  String get adminUnblockUserNamedBody =>
      'يمكنه تسجيل الدخول مجدداً على الفور.';

  @override
  String adminDeleteUserNamedTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get adminDeleteUserNamedBody =>
      'سيتم حذف حسابه وبياناته الشخصية نهائياً. لا يمكن التراجع عن ذلك.';

  @override
  String get adminUserBlocked => 'تم حظر المستخدم';

  @override
  String get adminUserUnblocked => 'تم إلغاء حظر المستخدم';

  @override
  String get adminUserDeleted => 'تم حذف المستخدم';

  @override
  String get adminUnblockFilterPending => 'قيد الانتظار';

  @override
  String get adminUnblockFilterApproved => 'مقبولة';

  @override
  String get adminUnblockFilterDenied => 'مرفوضة';

  @override
  String adminUnblockRequestedOn(String date) {
    return 'طُلب في $date';
  }

  @override
  String adminUnblockAdminReason(String reason) {
    return 'السبب المذكور: $reason';
  }

  @override
  String get adminUnblockApprovedToast =>
      'تم قبول الطلب. يمكن للمستخدم تسجيل الدخول مجدداً.';

  @override
  String get adminUnblockDeniedToast => 'تم رفض الطلب';

  @override
  String get adminUnblockNoneHeading => 'لا توجد طلبات';

  @override
  String get adminUnblockNoneBody =>
      'لا توجد طلبات إلغاء حظر تطابق هذا الفلتر.';

  @override
  String get adminUnblockDenyHelper => 'سيرى المستخدم هذا السبب.';

  @override
  String get adminCollectionsSearch => 'البحث في المجموعات';

  @override
  String adminCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعة',
      many: '$count مجموعة',
      few: '$count مجموعات',
      two: 'مجموعتان',
      one: 'مجموعة واحدة',
      zero: 'لا توجد مجموعات',
    );
    return '$_temp0';
  }

  @override
  String adminCollectionCreatedOn(String date) {
    return 'أُنشئت في $date';
  }

  @override
  String get adminCollectionRequires2fa => 'المصادقة الثنائية مطلوبة';

  @override
  String adminDeleteCollectionNamedTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get adminCollectionDeleted => 'تم حذف المجموعة';

  @override
  String get adminMemberChangeRole => 'تغيير الدور';

  @override
  String adminMemberChangeRoleTitle(String name) {
    return 'دور $name';
  }

  @override
  String get adminRolesLoadError => 'تعذّر تحميل الأدوار.';

  @override
  String get adminMemberRoleUpdated => 'تم تحديث الدور';

  @override
  String get adminMemberRoleUpdateError => 'تعذّر تغيير الدور.';

  @override
  String get adminMemberRemoved => 'تمت إزالة العضو';

  @override
  String get adminTierFree => 'مجاني';

  @override
  String adminTierPriceInterval(String price, String interval) {
    return '$price · $interval';
  }

  @override
  String get adminBillingNone => 'بدون فترة فوترة';

  @override
  String get adminBillingMonthly => 'شهري';

  @override
  String get adminBillingQuarterly => 'ربع سنوي';

  @override
  String get adminBillingAnnual => 'سنوي';

  @override
  String get adminBillingLifetime => 'مدى الحياة';

  @override
  String get adminTierBadgeDefault => 'افتراضي';

  @override
  String get adminTierBadgeTrial => 'تجريبي';

  @override
  String get adminTierBadgeInactive => 'غير نشط';

  @override
  String get adminTierUnlimited => 'غير محدود';

  @override
  String adminTierLimitValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get adminTierLimitCollections => 'المجموعات';

  @override
  String get adminTierLimitMembers => 'الأعضاء لكل مجموعة';

  @override
  String get adminTierLimitGuests => 'الضيوف لكل مجموعة';

  @override
  String get adminTierLimitStorageMb => 'التخزين (ميغابايت)';

  @override
  String get adminTierLimitAiCalls => 'طلبات الذكاء الاصطناعي شهرياً';

  @override
  String get adminTierLimitApiPerMinute => 'طلبات API في الدقيقة';

  @override
  String get adminTierLimitApiPerHour => 'طلبات API في الساعة';

  @override
  String get adminTierTrialDays => 'مدة التجربة (أيام)';

  @override
  String get adminTierSectionDetails => 'التفاصيل';

  @override
  String get adminTierSectionPricing => 'التسعير';

  @override
  String get adminTierSectionLimits => 'الحدود';

  @override
  String get adminTierSectionOptions => 'الخيارات';

  @override
  String get adminTierSlug => 'المعرّف المختصر';

  @override
  String get adminTierSlugHelper =>
      'أحرف إنجليزية صغيرة وأرقام وشرطات، مثل pro-plan.';

  @override
  String get adminTierSlugError =>
      'استخدم أحرفاً إنجليزية صغيرة وأرقاماً وشرطات فقط.';

  @override
  String get adminTierDescription => 'الوصف';

  @override
  String get adminTierCurrency => 'العملة';

  @override
  String get adminTierCurrencyError => 'أدخل رمز عملة من 3 أحرف، مثل USD.';

  @override
  String get adminTierBillingInterval => 'فترة الفوترة';

  @override
  String get adminTierLimitsHelper => '0 يعني غير محدود.';

  @override
  String get adminTierActive => 'نشط';

  @override
  String get adminTierActiveHelper =>
      'يمكن منح المستويات النشطة فقط للمستخدمين.';

  @override
  String get adminTierDefault => 'المستوى الافتراضي';

  @override
  String get adminTierDefaultHelper => 'يحصل المستخدمون الجدد على هذا المستوى.';

  @override
  String get adminTierTrial => 'مستوى تجريبي';

  @override
  String get adminTierTrialHelper => 'ينتهي بعد مدة التجربة.';

  @override
  String get adminTierSortOrder => 'ترتيب العرض';

  @override
  String get adminWholeNumberError => 'أدخل عدداً صحيحاً يساوي 0 أو أكثر.';

  @override
  String get adminTierCreated => 'تم إنشاء المستوى';

  @override
  String get adminTierSaved => 'تم حفظ المستوى';

  @override
  String get adminTierDeactivated =>
      'تم حذف المستوى. يحتفظ به المستخدمون الحاليون.';

  @override
  String adminDeleteTierNamedTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get adminDeleteTierSoftBody =>
      'لن يمكن منح هذا المستوى لأي مستخدم جديد. يحتفظ به من لديهم حتى تغيّر اشتراكهم.';

  @override
  String get adminManageSubscription => 'إدارة الاشتراك';

  @override
  String get adminNoSubscription => 'لا يوجد اشتراك';

  @override
  String adminSubscriptionExpires(String date) {
    return 'ينتهي في $date';
  }

  @override
  String get adminSubscriptionNeverExpires => 'لا ينتهي أبداً';

  @override
  String get adminSubscriptionStripe => 'الفوترة عبر Stripe';

  @override
  String get adminSubStatusActive => 'نشط';

  @override
  String get adminSubStatusTrial => 'تجريبي';

  @override
  String get adminSubStatusExpired => 'منتهٍ';

  @override
  String get adminSubStatusCancelled => 'ملغى';

  @override
  String get adminSubStatusSuspended => 'معلّق';

  @override
  String get adminNoExpiration => 'بدون تاريخ انتهاء';

  @override
  String get adminExpiryDate => 'تاريخ الانتهاء';

  @override
  String get adminChooseExpiryDate => 'اختر التاريخ';

  @override
  String get adminQuickAdd30Days => '+30 يوماً';

  @override
  String get adminQuickAdd3Months => '+3 أشهر';

  @override
  String get adminQuickAdd1Year => '+سنة';

  @override
  String get adminSubscriptionNotes => 'ملاحظات';

  @override
  String get adminStripeManagedTitle => 'الفوترة عبر Stripe';

  @override
  String get adminStripeManagedBody =>
      'تغيير هذا الاشتراك هنا لا يغيّر ما يفوتره Stripe.';

  @override
  String get adminChangeAnyway => 'التغيير على أي حال';

  @override
  String get adminSubscriptionUpdated => 'تم تحديث الاشتراك';

  @override
  String get adminSelectAllVisible => 'تحديد الكل';

  @override
  String adminSelectUser(String name) {
    return 'تحديد $name';
  }

  @override
  String get adminClearSelection => 'إلغاء التحديد';

  @override
  String adminBulkAssignTitle(String tier) {
    return 'منح $tier للمستخدمين المحددين؟';
  }

  @override
  String adminBulkAssignBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيحصل $count مستخدم على هذا المستوى.',
      many: 'سيحصل $count مستخدماً على هذا المستوى.',
      few: 'سيحصل $count مستخدمين على هذا المستوى.',
      two: 'سيحصل مستخدمان على هذا المستوى.',
      one: 'سيحصل مستخدم واحد على هذا المستوى.',
      zero: 'لن يحصل أي مستخدم على هذا المستوى.',
    );
    return '$_temp0';
  }

  @override
  String adminBulkAssignDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم منح المستوى لـ $count مستخدم',
      many: 'تم منح المستوى لـ $count مستخدماً',
      few: 'تم منح المستوى لـ $count مستخدمين',
      two: 'تم منح المستوى لمستخدمَين',
      one: 'تم منح المستوى لمستخدم واحد',
      zero: 'لم يُمنح المستوى لأي مستخدم',
    );
    return '$_temp0';
  }

  @override
  String adminBulkAssignPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّر تحديث $count مستخدم وما زالوا محددين.',
      many: 'تعذّر تحديث $count مستخدماً وما زالوا محددين.',
      few: 'تعذّر تحديث $count مستخدمين وما زالوا محددين.',
      two: 'تعذّر تحديث مستخدمَين وما زالا محددَين.',
      one: 'تعذّر تحديث مستخدم واحد وما زال محدداً.',
      zero: 'تم تحديث الجميع.',
    );
    return '$_temp0';
  }

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get disabled => 'معطّل';

  @override
  String get moreOptions => 'خيارات إضافية';

  @override
  String get profileEditDescription =>
      'حدّث اسم العرض وعنوان البريد الإلكتروني.';

  @override
  String get profileSecurityDescription =>
      'أدِر طرق تسجيل الدخول والجلسات وأمان الحساب.';

  @override
  String profileAccountOverviewSemantics(String name, String email) {
    return 'حساب $name، $email';
  }

  @override
  String get securityPageDescription =>
      'أدِر طريقة تسجيل الدخول وراجع نشاط الحساب واحمِ بياناتك.';

  @override
  String get securityAuthenticationSection => 'أمان تسجيل الدخول';

  @override
  String get securityActivitySection => 'النشاط والحساب';

  @override
  String get securityActionError =>
      'تعذّر على Hoomi إكمال إجراء الأمان. تحقّق من الاتصال وحاول مجددًا.';

  @override
  String get securitySessionsRetry => 'إعادة تحميل الجلسات';

  @override
  String get securityEventsRetry => 'إعادة تحميل الأحداث';

  @override
  String get securityEventLoginSuccess => 'تسجيل دخول ناجح';

  @override
  String get securityEventUnknown => 'نشاط أمني';

  @override
  String get securityPasskeyUnavailable =>
      'إدارة مفاتيح المرور غير متاحة في هذا التطبيق حتى الآن.';

  @override
  String get authSocialDivider => 'أو تابع باستخدام';

  @override
  String authSocialContinueWith(String provider) {
    return 'المتابعة باستخدام $provider';
  }

  @override
  String get authSocialSso => 'تسجيل الدخول الموحّد';

  @override
  String get authSocialLoginFailed =>
      'لم يكتمل تسجيل الدخول عبر هذا المزوّد. يُرجى المحاولة مرة أخرى.';

  @override
  String get authSocialOpenFailed => 'تعذّر فتح المتصفح.';

  @override
  String get profileReauthTitle => 'أكّد هويتك';

  @override
  String get profileReauthBody =>
      'أدخل كلمة المرور أو رمز التحقق بخطوتين للمتابعة.';

  @override
  String get profileReauthPassword => 'كلمة المرور';

  @override
  String get profileReauthCode => 'رمز التحقق بخطوتين أو رمز الاسترداد';

  @override
  String get profileReauthUseCode =>
      'استخدم رمز التحقق بخطوتين أو رمز الاسترداد بدلاً من ذلك';

  @override
  String get profileReauthUsePassword => 'استخدم كلمة المرور بدلاً من ذلك';

  @override
  String get profileReauthWrong => 'لم يتطابق ذلك. حاول مرة أخرى.';

  @override
  String get profileReauthConfirm => 'تأكيد';

  @override
  String get profileEmailTaken =>
      'هذا البريد الإلكتروني مستخدم بالفعل في حساب آخر.';

  @override
  String get profileSessionsSignOutOthers =>
      'تسجيل الخروج من جميع الأجهزة الأخرى';

  @override
  String get profileSessionsSignOutOthersBody =>
      'سيتم تسجيل الخروج من كل الأجهزة الأخرى المسجّلة في حسابك. يبقى هذا الجهاز مسجّلًا للدخول.';

  @override
  String profileSessionsSignedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تسجيل الخروج من $count جهاز.',
      many: 'تم تسجيل الخروج من $count جهازًا.',
      few: 'تم تسجيل الخروج من $count أجهزة.',
      two: 'تم تسجيل الخروج من جهازين.',
      one: 'تم تسجيل الخروج من جهاز واحد.',
      zero: 'لم تكن هناك أجهزة أخرى مسجّلة الدخول.',
    );
    return '$_temp0';
  }

  @override
  String get profileEventsShowMore => 'عرض الأحداث الأقدم';

  @override
  String get profileEventEmailChanged => 'تم تغيير البريد الإلكتروني';

  @override
  String get profileEventSessionRevoked => 'تم إنهاء جلسة';

  @override
  String get profileEventLoginFailed => 'محاولة تسجيل دخول فاشلة';

  @override
  String get profileEventPasskeyAdded => 'تمت إضافة مفتاح مرور';

  @override
  String get profileEventPasskeyRemoved => 'تمت إزالة مفتاح مرور';

  @override
  String get profilePasskeyAddOnWeb =>
      'لإضافة مفتاح مرور، افتح Hoomi في متصفح الويب.';

  @override
  String get profilePasskeyUnnamed => 'مفتاح مرور';

  @override
  String profilePasskeyLastUsed(String date) {
    return 'آخر استخدام $date';
  }

  @override
  String profilePasskeyAddedOn(String date) {
    return 'أُضيف في $date';
  }

  @override
  String get profilePasskeyRename => 'إعادة تسمية';

  @override
  String get profilePasskeyRenameTitle => 'إعادة تسمية مفتاح المرور';

  @override
  String get profilePasskeyNameLabel => 'الاسم';

  @override
  String get profilePasskeyRemove => 'إزالة';

  @override
  String get profilePasskeyRemoveTitle => 'إزالة مفتاح المرور هذا؟';

  @override
  String get profilePasskeyRemoveBody =>
      'لن تتمكن من استخدامه لتسجيل الدخول بعد الآن.';

  @override
  String get profilePasskeyRemoved => 'تمت إزالة مفتاح المرور.';

  @override
  String get profilePasskeyRenamed => 'تمت إعادة تسمية مفتاح المرور.';

  @override
  String get profileLinkAccount => 'ربط حساب آخر';

  @override
  String get profileLinkAccountPick => 'اختر مزوّدًا للربط';

  @override
  String get profileLinkOpenFailed =>
      'تعذّر بدء الربط. تحقّق من الاتصال وحاول مجددًا.';

  @override
  String get profileLinkSuccess => 'تم ربط الحساب.';

  @override
  String get profileLinkAlreadyLinked =>
      'هذا الحساب مرتبط بالفعل بمستخدم في Hoomi.';

  @override
  String get profileLinkFailed => 'لم يكتمل الربط. يُرجى المحاولة مرة أخرى.';

  @override
  String get securityDeleteAccountEmailLabel => 'البريد الإلكتروني للحساب';

  @override
  String get securityDeleteAccountError =>
      'تعذّر على Hoomi حذف حسابك. لم يتغير حسابك أو بياناتك.';

  @override
  String get securityDisableTotpTitle => 'إزالة تطبيق المصادقة؟';

  @override
  String get securityDisableTotpBody =>
      'لن تتمكن بعد ذلك من استخدام رموز المصادقة لتسجيل الدخول. تأكد من توفر طريقة تسجيل دخول أخرى.';

  @override
  String get securityDisableTotpConfirm => 'إزالة تطبيق المصادقة';

  @override
  String get securityCopied => 'تم النسخ إلى الحافظة.';

  @override
  String get utilitiesMeterFormSectionBasicTitle => 'البيانات الأساسية';

  @override
  String get utilitiesMeterFormSectionBasicDesc =>
      'معلومات أساسية حول هذا العداد.';

  @override
  String get utilitiesMeterFormSectionIdTitle => 'التعريف';

  @override
  String get utilitiesMeterFormSectionIdDesc =>
      'تفاصيل اختيارية للتعريف بهذا العداد.';

  @override
  String get utilitiesMeterFormSectionCustomTitle => 'التخصيص';

  @override
  String get utilitiesMeterFormSectionCustomDesc =>
      'المظهر والملاحظات الشخصية.';

  @override
  String get expensesFormTemplateSelector => 'استخدام قالب';

  @override
  String get expensesFormTemplateNone => 'ابدأ من قالب';

  @override
  String get expensesFormAccountNone => 'اختر محفظة';

  @override
  String get expensesFormCategoryNone => 'بدون';

  @override
  String get expensesFormDestAccountLabel => 'محفظة الوجهة';

  @override
  String get expensesFormDestAmountLabel => 'مبلغ الوجهة';

  @override
  String get expensesFormDateTimeLabel => 'التاريخ والوقت';

  @override
  String get expensesFormTimeLabel => 'الوقت';

  @override
  String get expensesFormTagsLabel => 'الوسوم';

  @override
  String get expensesFormTagsAddAction => 'إضافة وسم';

  @override
  String get expensesFormTagsEmpty => 'لا توجد وسوم';

  @override
  String get expensesFormLocationTitle => 'الموقع';

  @override
  String get expensesFormLocationSet => 'تم تحديد الموقع';

  @override
  String get expensesFormLocationLatitudeLabel => 'خط العرض';

  @override
  String get expensesFormLocationLongitudeLabel => 'خط الطول';

  @override
  String get expensesFormLocationNameLabel => 'اسم الموقع';

  @override
  String get expensesFormLocationClear => 'مسح الموقع';

  @override
  String expensesFormCommentCounter(int count) {
    return '$count/1000';
  }

  @override
  String get expensesFormSplitToggle => 'تقسيم المعاملة';

  @override
  String get expensesFormSplitAddLine => 'إضافة تقسيم';

  @override
  String get expensesFormSplitRemove => 'إزالة';

  @override
  String get expensesFormSplitRemaining => 'المتبقي';

  @override
  String get expensesFormSplitInvalidSum =>
      'يجب أن تساوي مبالغ التقسيم المبلغ الإجمالي';

  @override
  String expensesFormPicturesQueueUploadError(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّر رفع $count صورة.',
      two: 'تعذّر رفع صورتين.',
      one: 'تعذّر رفع صورة واحدة.',
      zero: 'لم يتم رفع أي صور.',
    );
    return '$_temp0';
  }

  @override
  String get expensesFormSaveAndAddAnother => 'حفظ وإضافة معاملة أخرى';

  @override
  String get txFormReceiptPlaceholder => 'أفلت إيصالًا هنا أو التقط صورة له';

  @override
  String get expensesFormErrorAccountInvalid => 'اختر محفظة صالحة للمعاملة.';

  @override
  String get expensesFormErrorDestAccountSame =>
      'يجب أن تختلف محفظة الوجهة عن محفظة المصدر.';

  @override
  String get expensesFormErrorDestAmountInvalid =>
      'أدخل مبلغ الوجهة بعملة الاستلام.';

  @override
  String get expensesFormErrorDateInvalid =>
      'اختر تاريخاً ووقتاً صالحَين للمعاملة.';

  @override
  String get expensesCategoryTypeBoth => 'كلاهما';

  @override
  String get expensesCategoryTypeIncome => 'دخل فقط';

  @override
  String get expensesCategoryTypeExpense => 'مصروف فقط';

  @override
  String get expensesCategoryTypeLabel => 'ينطبق على';

  @override
  String get expensesFormTagsAddNew => 'إضافة وسم جديد…';

  @override
  String get expensesFormTagsCreateError => 'تعذر إنشاء الوسم';

  @override
  String get expensesFormTagsNewTagHint => 'اسم الوسم الجديد';

  @override
  String get expensesFormLocationUseGps => 'استخدم موقعي';

  @override
  String get expensesFormLocationPickOnMap => 'اختر على الخريطة';

  @override
  String get expensesFormLocationPickOnMapTitle =>
      'اضغط على الخريطة لتحديد الموقع';

  @override
  String get expensesFormLocationConfirmSelection => 'استخدم هذا الموقع';

  @override
  String get expensesFormLocationPermissionDenied => 'تم رفض إذن الموقع';

  @override
  String get expensesFormLocationPermissionOpenSettings => 'افتح الإعدادات';

  @override
  String get expensesFormLocationGpsError => 'تعذر الحصول على موقعك';

  @override
  String get expensesFormLocationGpsServiceOff => 'شغّل خدمات الموقع';

  @override
  String get expensesFormLocationNotPicked => 'غير محدد';

  @override
  String get expensesTransactionsAllApply => 'تطبيق';

  @override
  String get expensesTransactionsAllCalendarView => 'تقويم';

  @override
  String get expensesTransactionsAllClear => 'مسح';

  @override
  String get expensesTransactionsAllDateRangeError =>
      'يجب أن يكون تاريخ النهاية بعد تاريخ البداية. لن يتم تطبيق فلتر التاريخ حتى يتم إصلاحه.';

  @override
  String get expensesTransactionsAllDeleteBody =>
      'هل أنت متأكد من حذف المعاملات المحددة؟';

  @override
  String get expensesTransactionsAllDeleteError => 'تعذر الحذف. حاول مرة أخرى.';

  @override
  String expensesTransactionsAllDeleteSelected(int count) {
    return 'حذف ($count)';
  }

  @override
  String get expensesTransactionsAllDeleteTitle => 'حذف المعاملات';

  @override
  String get expensesTransactionsAllEmptyHeading => 'لا توجد معاملات مطابقة';

  @override
  String get expensesTransactionsAllExport => 'تصدير';

  @override
  String get expensesExportConfirmBody =>
      'تصدير جميع المعاملات المطابقة إلى CSV؟';

  @override
  String expensesExportConfirmSelectedBody(int count) {
    return 'تصدير $count من المعاملات المحددة إلى CSV؟';
  }

  @override
  String expensesTagPickerMore(int count) {
    return '+$count إضافية';
  }

  @override
  String get expensesTransactionsAllFilteredNet => 'الصافي المفلتر';

  @override
  String get expensesTransactionsAllFiltersTitle => 'المرشحات';

  @override
  String get expensesTransactionsAllListView => 'قائمة';

  @override
  String expensesTransactionsAllPageSize(int count) {
    return '$count / صفحة';
  }

  @override
  String get expensesTransactionsAllReset => 'إعادة تعيين المرشحات';

  @override
  String get expensesTransactionsAllSearch =>
      'ابحث في الملاحظة أو التاجر أو المكان';

  @override
  String expensesTransactionsAllSelected(int count) {
    return '$count محددة';
  }

  @override
  String get expensesTransactionsAllSelectedCount => 'المحددة';

  @override
  String expensesTransactionsAllShowing(int start, int end, int total) {
    return 'عرض $start-$end من $total';
  }

  @override
  String get expensesTransactionsAllSortAmount => 'المبلغ';

  @override
  String get expensesTransactionsAllSortAsc => 'تصاعدي';

  @override
  String get expensesTransactionsAllSortDate => 'التاريخ';

  @override
  String get expensesTransactionsAllSortDesc => 'تنازلي';

  @override
  String get expensesTransactionsAllSortType => 'النوع';

  @override
  String get expensesTransactionsAllTagExcludeAll =>
      'استبعاد كل الوسوم المحددة';

  @override
  String get expensesTransactionsAllTagExcludeAny => 'استبعاد الوسوم المطابقة';

  @override
  String get expensesTransactionsAllTagMatchAll => 'مطابقة كل الوسوم';

  @override
  String get expensesTransactionsAllTagMatchAny => 'مطابقة أي وسم';

  @override
  String get expensesTransactionsAllViewMode => 'وضع العرض';

  @override
  String get expensesFilterAccountLabel => 'الحساب';

  @override
  String get expensesFilterAccountAll => 'جميع الحسابات';

  @override
  String get expensesFilterCategoryLabel => 'الفئة';

  @override
  String get expensesFilterCategoryAll => 'جميع الفئات';

  @override
  String get expensesFilterTypeLabel => 'النوع';

  @override
  String get expensesFilterTypeAll => 'جميع الأنواع';

  @override
  String get expensesFilterDateAll => 'جميع التواريخ';

  @override
  String get expensesTotalsIncome => 'الدخل';

  @override
  String get expensesTotalsExpense => 'المصروفات';

  @override
  String get expensesTotalsNet => 'الصافي';

  @override
  String get expensesTableCommentColumn => 'الملاحظة';

  @override
  String get expensesTableAccountColumn => 'الحساب';

  @override
  String get expensesTableActionsColumn => 'الإجراءات';

  @override
  String get expensesPaginationPrevious => 'الصفحة السابقة';

  @override
  String get expensesPaginationNext => 'الصفحة التالية';

  @override
  String get expensesFormDetailsSection => 'التفاصيل';

  @override
  String get templatesToolsImportTitle => 'استيراد القوالب';

  @override
  String get templatesToolsExportTitle => 'تصدير القوالب';

  @override
  String get templatesToolsPickFile => 'اختر ملف JSON';

  @override
  String get templatesToolsNoFileSelected => 'لم يتم اختيار ملف.';

  @override
  String get templatesToolsExportShared => 'التصدير جاهز للمشاركة';

  @override
  String get templatesToolsRuleBuilderTitle => 'قواعد الاستيراد';

  @override
  String get templatesToolsRulePatternLabel => 'نمط المستفيد';

  @override
  String get templatesToolsRulePatternHint => 'مثال: *amazon*';

  @override
  String get templatesToolsRulePatternRequired => 'نمط المستفيد مطلوب.';

  @override
  String get templatesToolsRuleCategoryLabel => 'الفئة (اختياري)';

  @override
  String get templatesToolsRulePriorityLabel => 'الأولوية';

  @override
  String get templatesToolsRuleAdd => 'إضافة قاعدة';

  @override
  String get templatesToolsRuleEmpty => 'لا توجد قواعد بعد.';

  @override
  String get templatesToolsRuleDelete => 'حذف القاعدة';

  @override
  String get templatesToolsPresetTitle => 'قوالب الوسوم';

  @override
  String get templatesToolsPresetSubtitle => 'إنشاء وسوم مقترحة لفئة';

  @override
  String get templatesToolsPresetFood => 'طعام';

  @override
  String get templatesToolsPresetTransportation => 'مواصلات';

  @override
  String get templatesToolsPresetHealth => 'صحة';

  @override
  String get templatesToolsPresetEntertainment => 'ترفيه';

  @override
  String get templatesToolsPresetHome => 'منزل';

  @override
  String get templatesToolsPresetCreate => 'إنشاء قالب';

  @override
  String templatesToolsPresetCreated(int n) {
    return 'تم إنشاء $n وسم';
  }

  @override
  String get templatesToolsPresetAlreadyExists =>
      'كل الوسوم موجودة مسبقًا لهذا القالب.';

  @override
  String get templatesToolsPresetGroupLabel => 'مجموعة الوسوم المستهدفة';

  @override
  String get templatesToolsPresetGroupRequired => 'اختر مجموعة وسوم أولًا.';

  @override
  String get templatesToolsClose => 'إغلاق';

  @override
  String get expensesTagsSearchHint => 'البحث في العلامات...';

  @override
  String get expensesTagGroupsSearchHint => 'البحث في مجموعات العلامات...';

  @override
  String get expensesTagGroupNoTags => 'لا توجد علامات في هذه المجموعة.';

  @override
  String get expensesDeleteTagBody =>
      'سيتم حذف هذه العلامة نهائيًا وإزالتها من العناصر المرتبطة.';

  @override
  String get expensesTagViewModeList => 'عرض القائمة';

  @override
  String get expensesTagViewModeGrid => 'عرض شبكي';

  @override
  String get locationsLoadErrorFull =>
      'تعذّر على Hoomi تحميل المواقع. تحقّق من الاتصال وحاول مرة أخرى.';

  @override
  String get locationsReload => 'إعادة تحميل المواقع';

  @override
  String get maintenanceNoItemsFound => 'لم يتم العثور على عناصر';

  @override
  String moduleOffNotice(String module) {
    return '$module متوقّف';
  }

  @override
  String get moduleOffTurnOn => 'تشغيل';

  @override
  String get inventoryModuleDescription =>
      'فهرسة وتتبع كل ما تملكه، غرفة بغرفة.';

  @override
  String get locationsModuleDescription =>
      'تنظيم أماكن التخزين والغرف والحاويات.';

  @override
  String get tagsModuleDescription => 'تصنيف وتجميع العناصر للتصفية السريعة.';

  @override
  String get scannerModuleDescription =>
      'امسح الباركود لإضافة العناصر في ثوانٍ.';

  @override
  String get maintenanceModuleDescription =>
      'تتبع مهام الصيانة وتذكيرات الخدمة لممتلكاتك.';

  @override
  String get calendarModuleDescription =>
      'عرض الصيانة والاشتراكات والمواعيد الأخرى في مكان واحد.';

  @override
  String get reportsModuleDescription =>
      'إنشاء تقارير التأمين وقائمة المواد والملصقات.';

  @override
  String get utilitiesModuleDescription =>
      'تسجيل قراءات العدادات وتتبع تكاليف المرافق بمرور الوقت.';

  @override
  String get expensesModuleDescription =>
      'تتبع المعاملات والميزانيات والإنفاق عبر الحسابات.';

  @override
  String get printingModuleDescription =>
      'إدارة طابعات ثلاثية الأبعاد وبكرات الخيوط ومهام الطباعة.';

  @override
  String get recipesModuleDescription => 'تخطيط الوجبات وتنظيم مجموعة وصفاتك.';

  @override
  String get shoppingModuleDescription =>
      'إنشاء قوائم التسوق وتتبع زيارات المتاجر.';

  @override
  String get shoppingStoreAddAisleFailed =>
      'تعذّرت إضافة الممر. حاول مرة أخرى.';

  @override
  String get shoppingStoreAddAisleTitle => 'إضافة ممر';

  @override
  String get shoppingStoreAddressOptional => 'العنوان (اختياري)';

  @override
  String get shoppingStoresClearSearch => 'مسح البحث';

  @override
  String shoppingStoresNoMatches(String query) {
    return 'لا توجد متاجر تطابق \"$query\"';
  }

  @override
  String get shoppingStoresSearchHint => 'ابحث عن المتاجر…';

  @override
  String get shoppingStoresSortName => 'الاسم (أ–ي)';

  @override
  String get shoppingStoresSortRecent => 'المحدَّثة مؤخرًا';

  @override
  String get shoppingStoresSortTooltip => 'ترتيب المتاجر';

  @override
  String get subscriptionTrackerModuleDescription =>
      'تتبع الاشتراكات المتكررة والتجديدات القادمة.';

  @override
  String get templatesModuleDescription =>
      'إعادة استخدام قوالب العناصر لتسريع إدخال البيانات.';

  @override
  String get wardrobeModuleDescription =>
      'تنظيم خزانة ملابسك وتخطيط الإطلالات وتتبع الارتداء.';

  @override
  String wardrobeDashboardWidgetWornToday(int count) {
    return 'تم ارتداء $count اليوم';
  }

  @override
  String get wardrobeDashboardWidgetLendingDue => 'إعارات مستحقة';

  @override
  String get wardrobeDashboardWidgetTopCostPerWear => 'أفضل تكلفة لكل ارتداء';

  @override
  String get wardrobeDashboardWidgetEmpty =>
      'سجّل ارتداءً أو أعر عنصرًا لتراه هنا';

  @override
  String get dashboardUpcomingTitle => 'القادم';

  @override
  String get dashboardUpcomingEmpty =>
      'لا شيء مستحق خلال الأيام السبعة القادمة';

  @override
  String get dashboardUpcomingViewCalendar => 'التقويم';

  @override
  String get dashboardCustomizeTooltip => 'تخصيص لوحة التحكم';

  @override
  String get dashboardCustomizeTitle => 'تخصيص لوحة التحكم';

  @override
  String get dashboardCustomizeReset => 'إعادة الضبط الافتراضي';

  @override
  String get dashboardCustomizeDone => 'تم';

  @override
  String get dashboardDiscoverTitle => 'اكتشف المزيد من الوحدات';

  @override
  String dashboardDiscoverBody(int count) {
    return 'لديك $count وحدات إضافية يمكنك تفعيلها.';
  }

  @override
  String get dashboardDiscoverBrowse => 'تصفح الوحدات';

  @override
  String dashboardDiscoverMoreCount(int count) {
    return '+$count أخرى';
  }

  @override
  String dashboardGreetingAfternoonWithUser(String firstName) {
    return 'مساء الخير، $firstName';
  }

  @override
  String get dashboardGreetingAfternoon => 'مساء الخير';

  @override
  String dashboardGreetingEveningWithUser(String firstName) {
    return 'مساء الخير، $firstName';
  }

  @override
  String get dashboardGreetingEvening => 'مساء الخير';

  @override
  String get dashboardStatLoading => 'جارٍ التحميل';

  @override
  String get dashboardNoHomeTitle => 'لم يتم العثور على منزل';

  @override
  String get dashboardNoHomeBody =>
      'لست عضوًا في أي منزل بعد. أنشئ منزلك الخاص، أو انضم إلى منزل بدعوة من أحد أفراد منزلك.';

  @override
  String get dashboardNoHomeCreateAction => 'إنشاء منزل';

  @override
  String get dashboardNoHomeJoinAction => 'الانضمام برمز دعوة';

  @override
  String get dashboardNoHomeNameLabel => 'اسم المنزل';

  @override
  String get dashboardNoHomeNameHint => 'مثال: شقتنا';

  @override
  String get dashboardNoHomeNameRequired => 'أدخل اسمًا لمنزلك';

  @override
  String get dashboardNoHomeCreateSubmit => 'إنشاء المنزل';

  @override
  String get dashboardNoHomeCreateError => 'تعذّر إنشاء المنزل. حاول مرة أخرى.';

  @override
  String get dashboardNoHomeCreateLimit =>
      'لقد بلغت الحد الأقصى لعدد المنازل المسموح به في خطتك.';

  @override
  String get dashboardNoHomeJoinTitle => 'الانضمام إلى منزل';

  @override
  String get dashboardNoHomeJoinBody =>
      'أدخل رمز الدعوة، أو الصق رابط الدعوة الذي شاركه أحدهم معك.';

  @override
  String get dashboardNoHomeCodeLabel => 'رمز الدعوة أو الرابط';

  @override
  String get dashboardNoHomeCodeRequired => 'أدخل رمز دعوة أو رابطًا';

  @override
  String get dashboardNoHomeCodeInvalid => 'هذا ليس رمز دعوة أو رابطًا صالحًا';

  @override
  String get dashboardNoHomeJoinSubmit => 'انضمام';

  @override
  String get dashboardNoHomeJoinNotFound =>
      'لا توجد دعوة بهذا الرمز. تحقق منه وحاول مرة أخرى.';

  @override
  String get dashboardNoHomeJoinUnusable =>
      'لا يمكن استخدام هذه الدعوة. ربما انتهت صلاحيتها أو استُنفدت، أو أنك عضو بالفعل.';

  @override
  String get dashboardNoHomeJoinFull =>
      'بلغ هذا المنزل الحد الأقصى لعدد الأعضاء.';

  @override
  String get dashboardNoHomeJoinExpired =>
      'انتهت صلاحية هذه الدعوة. اطلب دعوة جديدة.';

  @override
  String get dashboardNoHomeJoinUsedUp =>
      'تم استخدام هذه الدعوة بالفعل. اطلب دعوة جديدة.';

  @override
  String get dashboardNoHomeJoinAlreadyMember =>
      'أنت عضو في هذا المنزل بالفعل.';

  @override
  String get dashboardNoHomeOffline =>
      'أنت غير متصل. اتصل بالإنترنت وحاول مرة أخرى.';

  @override
  String dashboardNoHomeWelcome(String name) {
    return 'مرحبًا بك في $name';
  }

  @override
  String get noHomeTitle => 'سمِّ منزلك';

  @override
  String get noHomeSubtitle => 'سيرى أفراد العائلة الذين تدعوهم هذا الاسم.';

  @override
  String get noHomeInvitePrompt =>
      'هل وصلتك دعوة من أحد؟ يمكنك الانضمام إلى منزله بدلًا من ذلك.';

  @override
  String get noHomeJoin => 'انضم';

  @override
  String get dashboardHomeLoadErrorTitle => 'تعذّر تحميل منزلك';

  @override
  String get dashboardHomeLoadErrorBody => 'تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get dashboardSignOut => 'تسجيل الخروج';

  @override
  String get dashboardCustomizeHint =>
      'اسحب لإعادة الترتيب. أوقف الأقسام التي لا تحتاجها.';

  @override
  String dashboardCustomizeDragHandle(String section) {
    return 'اسحب لإعادة ترتيب $section';
  }

  @override
  String get dashboardAllHiddenTitle => 'لوحة المعلومات فارغة';

  @override
  String get dashboardAllHiddenBody =>
      'جميع الأقسام مخفية. اختر ما تريد عرضه هنا.';

  @override
  String get dashboardUpcomingToday => 'اليوم';

  @override
  String get dashboardUpcomingTomorrow => 'غدًا';

  @override
  String expensesStatisticsHeatmapCellTooltip(
    String date,
    int count,
    String amount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: 'لا معاملات',
    );
    return '$date: $_temp0 · $amount';
  }

  @override
  String get expensesExplorerNameRequired => 'أدخل اسمًا';

  @override
  String get expensesExplorerDetailsSection => 'التفاصيل';

  @override
  String get expensesExplorerSettingsSection => 'الإعدادات';

  @override
  String get expensesExplorerEndBeforeStart =>
      'يجب أن يكون تاريخ الانتهاء في تاريخ البدء أو بعده.';

  @override
  String get expensesExplorerNotFound => 'لم يعد هذا المستكشف موجودًا.';

  @override
  String get expensesExplorerDeleteError => 'تعذّر حذف المستكشف.';

  @override
  String get expensesExplorerResultsTimeBased =>
      'لا توجد نتائج مجمّعة لمستكشفات الاتجاه الشهري وخريطة النشاط. افتح الإحصاءات لعرضها عبر الزمن.';

  @override
  String get expensesExplorerOpenStatistics => 'فتح الإحصاءات';

  @override
  String get expensesClusterUnnamed => 'مجموعة بلا اسم';

  @override
  String get expensesClusterAcceptedSuccess => 'تم قبول المجموعة';

  @override
  String get expensesClusterRejectedSuccess => 'تم رفض المجموعة';

  @override
  String get expensesClusterRejectConfirmTitle => 'رفض هذه المجموعة؟';

  @override
  String get expensesClusterRejectConfirmBody =>
      'ستبقى أسماء التجار هذه منفصلة. لا يمكن التراجع عن ذلك.';

  @override
  String get expensesClusterAcceptCategoryLabel => 'الفئة (اختياري)';

  @override
  String get expensesClustersLoadError => 'تعذّر تحميل مجموعات التجار.';

  @override
  String get expensesNormalizationRulesLoadError =>
      'تعذّر تحميل قواعد التوحيد.';

  @override
  String expensesClusterSampleMore(int count) {
    return '+$count أخرى';
  }

  @override
  String get expensesEnvelopeFormKindLabel => 'نوع الظرف';

  @override
  String get expensesEnvelopeFormCadenceLabel => 'تكرار التمويل';

  @override
  String get expensesEnvelopeFormTargetAmountLabel => 'المبلغ المستهدف';

  @override
  String get expensesEnvelopeFormAmountPerOccurrenceLabel => 'المبلغ لكل تمويل';

  @override
  String get expensesEnvelopeFormStartDateLabel => 'تاريخ البدء (اختياري)';

  @override
  String get expensesEnvelopeFormFundingAccountPickerLabel => 'حساب التمويل';

  @override
  String get expensesEnvelopeFormNoAccounts =>
      'أنشئ حسابًا أولًا لتمويل هذا الظرف.';

  @override
  String get expensesEnvelopeFormAmountInvalid => 'أدخل مبلغًا أكبر من 0';

  @override
  String get expensesEnvelopeFormDueDateRequired => 'اختر تاريخ الاستحقاق';

  @override
  String get expensesEnvelopeFormEditTitle => 'تعديل الظرف';

  @override
  String get expensesEnvelopesLoadError => 'تعذّر تحميل الظروف.';

  @override
  String get expensesEnvelopeLoadError => 'تعذّر تحميل هذا الظرف.';

  @override
  String get expensesEnvelopeSaveError => 'تعذّر حفظ الظرف.';

  @override
  String get expensesEnvelopeArchiveError => 'تعذّرت أرشفة الظرف.';

  @override
  String get expensesEnvelopeArchiveCta => 'أرشفة';

  @override
  String get expensesEnvelopeFundingEventsEmpty => 'لا توجد عمليات تمويل بعد.';

  @override
  String expensesEnvelopeDueOn(String date) {
    return 'يستحق في $date';
  }

  @override
  String get expensesEnvelopeStatusCompleted => 'مكتمل';

  @override
  String expensesEnvelopeProgress(int percent) {
    return '$percent٪ من الهدف';
  }

  @override
  String get expensesCategoryIconGroupFood => 'الطعام والمطاعم';

  @override
  String get expensesCategoryIconGroupTransport => 'المواصلات والسفر';

  @override
  String get expensesCategoryIconGroupHome => 'المنزل والمعيشة';

  @override
  String get expensesCategoryIconGroupHealth => 'الصحة والعافية';

  @override
  String get expensesCategoryIconGroupShopping => 'التسوق';

  @override
  String get expensesCategoryIconGroupEntertainment => 'الترفيه';

  @override
  String get expensesCategoryIconGroupFinance => 'المالية';

  @override
  String get expensesCategoryIconGroupGeneral => 'عام';

  @override
  String get expensesCategoryNameDuplicate => 'توجد فئة بهذا الاسم هنا بالفعل';

  @override
  String get expensesCategoryParentLockedHasChildren =>
      'تحتوي هذه الفئة على فئات فرعية، لذا يجب أن تبقى في المستوى الأعلى.';

  @override
  String get expensesCategoriesSearchHint => 'ابحث في الفئات…';

  @override
  String get expensesClearSearch => 'مسح البحث';

  @override
  String get expensesCategoryFilterAll => 'الكل';

  @override
  String expensesDeleteCategoryBodyInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تستخدم $count معاملة هذه الفئة. سيتم إخفاء الفئة، لكن المعاملات ستحتفظ بها.',
      many:
          'تستخدم $count معاملة هذه الفئة. سيتم إخفاء الفئة، لكن المعاملات ستحتفظ بها.',
      few:
          'تستخدم $count معاملات هذه الفئة. سيتم إخفاء الفئة، لكن المعاملات ستحتفظ بها.',
      two:
          'تستخدم معاملتان هذه الفئة. سيتم إخفاء الفئة، لكن المعاملتين ستحتفظان بها.',
      one:
          'تستخدم معاملة واحدة هذه الفئة. سيتم إخفاء الفئة، لكن المعاملة ستحتفظ بها.',
      zero: 'لا توجد معاملات تستخدم هذه الفئة.',
    );
    return '$_temp0';
  }

  @override
  String expensesDeleteCategoryBodyChildren(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيتم حذف $count فئة فرعية أيضًا.',
      many: 'سيتم حذف $count فئة فرعية أيضًا.',
      few: 'سيتم حذف $count فئات فرعية أيضًا.',
      two: 'سيتم حذف الفئتين الفرعيتين أيضًا.',
      one: 'سيتم حذف الفئة الفرعية أيضًا.',
      zero: 'لا توجد فئات فرعية.',
    );
    return '$_temp0';
  }

  @override
  String get expensesCategoryResetDefaultsWarning =>
      'سيؤدي هذا إلى حذف جميع فئاتك واستعادة الفئات الافتراضية. ستفقد المعاملات والميزانيات التي تستخدمها فئتها. لا يمكن التراجع عن ذلك.';

  @override
  String get expensesCategorySubcategoryLabel => 'فئة فرعية';

  @override
  String get expensesBudgetPeriodQuarterly => 'ربع سنوي';

  @override
  String get expensesBudgetPeriodYearly => 'سنوي';

  @override
  String expensesBudgetOverBy(String amount) {
    return 'تجاوز الميزانية بمقدار $amount';
  }

  @override
  String expensesBudgetRemaining(String amount) {
    return 'المتبقي $amount';
  }

  @override
  String get expensesBudgetProgressLoadError => 'تعذر تحميل تقدم الميزانية.';

  @override
  String get expensesBudgetNotFound => 'هذه الميزانية لم تعد موجودة.';

  @override
  String budgetDetailOfLimit(String amount) {
    return 'من $amount';
  }

  @override
  String budgetDetailOver(String amount) {
    return 'تجاوز الميزانية بمقدار $amount';
  }

  @override
  String budgetDetailPerDay(int days, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'حوالي $amount يوميًا لمدة $days يوم',
      many: 'حوالي $amount يوميًا لمدة $days يومًا',
      few: 'حوالي $amount يوميًا لمدة $days أيام',
      two: 'حوالي $amount يوميًا لمدة يومين',
      one: 'حوالي $amount لليوم الأخير',
    );
    return '$_temp0';
  }

  @override
  String budgetDetailDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بقي $days يوم',
      many: 'بقي $days يومًا',
      few: 'بقي $days أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get budgetDetailLower => 'خفض الحد';

  @override
  String get budgetDetailRaise => 'رفع الحد';

  @override
  String budgetDetailSpentOn(String name) {
    return 'المصروف على $name';
  }

  @override
  String get budgetDetailNoSpending =>
      'لا يوجد إنفاق مسجّل هنا في هذه الفترة بعد.';

  @override
  String budgetListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ميزانية',
      many: '$count ميزانية',
      few: '$count ميزانيات',
      two: 'ميزانيتان',
      one: 'ميزانية واحدة',
      zero: 'لا توجد ميزانيات',
    );
    return '$_temp0';
  }

  @override
  String get budgetFormBasics => 'الاسم والمبلغ';

  @override
  String get expensesDeleteTagSuccess => 'تم حذف الوسم';

  @override
  String get expensesEditTagTitle => 'تعديل الوسم';

  @override
  String get expensesTagNameDuplicate => 'يوجد وسم بهذا الاسم بالفعل';

  @override
  String get expensesRenameTagGroup => 'إعادة تسمية المجموعة';

  @override
  String get expensesTagGroupNameDuplicate => 'توجد مجموعة بهذا الاسم بالفعل';

  @override
  String get expensesDeleteTagGroupSuccess => 'تم حذف مجموعة الوسوم';

  @override
  String get expensesCalendarPreviousMonth => 'الشهر السابق';

  @override
  String get expensesCalendarNextMonth => 'الشهر التالي';

  @override
  String expensesTransactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: 'لا توجد معاملات',
    );
    return '$_temp0';
  }

  @override
  String get expensesExportError => 'تعذّر تصدير المعاملات. حاول مجدداً.';

  @override
  String get expensesTransactionTagsSaveError =>
      'تم حفظ المعاملة، لكن تعذّر تحديث وسومها.';

  @override
  String get expensesTransactionsAllEmptyFilteredBody =>
      'جرّب تغيير عوامل التصفية أو مسحها.';

  @override
  String get expensesFormCalculatorTooltip => 'الآلة الحاسبة';

  @override
  String get expensesFormModifyBalanceHint =>
      'أدخل الرصيد الجديد للمحفظة. يُسمح بالقيم الصفرية والسالبة.';

  @override
  String get expensesWalletCategoryCash => 'نقد';

  @override
  String get expensesWalletCategoryChecking => 'حساب جارٍ';

  @override
  String get expensesWalletCategoryCreditCard => 'بطاقة ائتمان';

  @override
  String get expensesWalletCategoryVirtual => 'افتراضي';

  @override
  String get expensesWalletCategoryDebt => 'دَين';

  @override
  String get expensesWalletCategoryReceivables => 'مستحقات';

  @override
  String get expensesWalletCategoryInvestment => 'استثمار';

  @override
  String get expensesWalletCategorySavings => 'حساب توفير';

  @override
  String get expensesWalletCategoryDeposit => 'وديعة لأجل';

  @override
  String get expensesWalletsActiveEmpty => 'لا توجد محافظ نشطة';

  @override
  String get expensesWalletsFirstRunBody =>
      'المحفظة هي المكان الذي توجد فيه أموالك — نقدًا أو حسابًا مصرفيًا أو بطاقة. أضف محفظتك الأولى، ثم سجّل عليها المصاريف والدخل.';

  @override
  String get expensesWalletInitialBalanceInvalid => 'أدخل مبلغًا صحيحًا';

  @override
  String get expensesWalletSetOnceHint => 'لا يمكن تغييره بعد إنشاء المحفظة.';

  @override
  String expensesExchangeRateRefreshedSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم التحديث من $count مصدر',
      many: 'تم التحديث من $count مصدرًا',
      few: 'تم التحديث من $count مصادر',
      two: 'تم التحديث من مصدرين',
      one: 'تم التحديث من مصدر واحد',
      zero: 'لم يتم تحديث أي مصدر للأسعار',
    );
    return '$_temp0';
  }

  @override
  String get expensesExchangeRatesEmptyHint =>
      'تُجلب الأسعار تلقائيًا كل يوم. اضغط «تحديث» لجلبها الآن، أو عيّن سعرًا مخصصًا.';

  @override
  String get expensesExchangeRateSamePair => 'اختر عملتين مختلفتين';

  @override
  String get expensesExchangeRateInvalid => 'أدخل سعرًا أكبر من 0';

  @override
  String get expensesFormatDateTokensHelper => 'مثال: YYYY-MM-DD أو DD/MM/YYYY';

  @override
  String get expensesFormatValueRequired => 'هذا الحقل مطلوب';

  @override
  String get expensesMcpProbeError =>
      'تعذّر الوصول إلى نقطة MCP. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get expensesImportAccountHelper =>
      'تُضاف المعاملات المستوردة إلى هذا الحساب.';

  @override
  String get expensesImportAccountLabel => 'الاستيراد إلى الحساب';

  @override
  String get expensesImportAccountsLoadError => 'تعذّر تحميل حساباتك.';

  @override
  String get expensesImportAnother => 'استيراد ملف آخر';

  @override
  String get expensesImportBatchesEmptyBody =>
      'يظهر هنا كل ملف تستورده، لتتمكن من التراجع عنه لاحقًا.';

  @override
  String get expensesImportChangeFile => 'اختيار ملف آخر';

  @override
  String get expensesImportClustersLoadError => 'تعذّر تحميل مجموعات التجّار.';

  @override
  String expensesImportClustersTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: 'لا معاملات',
    );
    return '$_temp0';
  }

  @override
  String get expensesImportFileEmpty => 'هذا الملف فارغ.';

  @override
  String get expensesImportFileReadError =>
      'تعذّرت قراءة الملف المحدد. حاول مرة أخرى.';

  @override
  String expensesImportFileTooLarge(int mb) {
    return 'هذا الملف كبير جدًا. الحد الأقصى $mb ميغابايت.';
  }

  @override
  String get expensesImportFormatCsvDefault => 'CSV (قالب Hoomi)';

  @override
  String get expensesImportFormatHelper =>
      'تم اكتشافه من اسم الملف. غيّره إذا بدت المعاينة غير صحيحة.';

  @override
  String get expensesImportJobPollError =>
      'تعذّر التحقق من حالة الاستيراد. جارٍ إعادة المحاولة…';

  @override
  String get expensesImportJobResume => 'التحقق مجددًا';

  @override
  String get expensesImportJobStalledTitle =>
      'يستغرق الاستيراد وقتًا أطول من المتوقع';

  @override
  String get expensesImportJobStoppedTracking =>
      'تم إيقاف المتابعة — يستمر الاستيراد في الخلفية.';

  @override
  String get expensesImportJobStopTracking => 'إيقاف المتابعة';

  @override
  String get expensesImportNoAccounts => 'أنشئ حسابًا أولًا، ثم استورد إليه.';

  @override
  String get expensesImportNormalizationRulesLoadError =>
      'تعذّر تحميل قواعد التوحيد.';

  @override
  String get expensesImportPreviewNoRows =>
      'لم يتم العثور على أي معاملات. تحقق من أن التنسيق يطابق ملفك.';

  @override
  String get expensesImportReviewHint =>
      'اضغط «معاينة» للتحقق من الصفوف الأولى قبل الاستيراد.';

  @override
  String expensesImportRollbackBody(int count, String filename) {
    return 'سيتم حذف جميع المعاملات المستوردة من «$filename» وعددها $count. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get expensesImportRuleFormDescription =>
      'عندما يحتوي وصف المعاملة على النمط، تُسند إليها هذه الفئة.';

  @override
  String get expensesImportRulePatternHintContains =>
      'مثال: amazon (دون تمييز حالة الأحرف)';

  @override
  String get expensesImportRulePriorityHelper => 'تُفحص الأرقام الأعلى أولًا.';

  @override
  String get expensesImportRulesEmptyBody =>
      'تُسند القواعد فئة تلقائيًا عندما يتطابق وصف مستورد.';

  @override
  String expensesImportRunConfirmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استيراد $count معاملة',
      many: 'استيراد $count معاملة',
      few: 'استيراد $count معاملات',
      two: 'استيراد معاملتين',
      one: 'استيراد معاملة واحدة',
      zero: 'استيراد',
    );
    return '$_temp0';
  }

  @override
  String get expensesImportStepFile => 'اختر ملفًا';

  @override
  String get expensesImportStepImport => 'استيراد';

  @override
  String get expensesImportStepImportHint =>
      'يتم تخطي المعاملات المستوردة سابقًا تلقائيًا.';

  @override
  String get expensesImportStepReview => 'مراجعة';

  @override
  String get expensesImportStepSettings => 'الحساب والتنسيق';

  @override
  String get expensesImportTabNew => 'استيراد جديد';

  @override
  String get expensesImportUnsupportedFile =>
      'نوع الملف هذا غير مدعوم. اختر ملف CSV أو OFX أو QFX أو QIF أو Excel أو كشف حساب بنكي.';

  @override
  String get expensesImportViewBatches => 'عرض سجل الاستيراد';

  @override
  String get expensesTemplateActions => 'إجراءات القالب';

  @override
  String get expensesTemplateClearDate => 'مسح التاريخ';

  @override
  String expensesTemplateCopyName(String name) {
    return '$name (نسخة)';
  }

  @override
  String get expensesTemplateDayOfMonthHelper =>
      'في الأشهر الأقصر يُستخدم آخر يوم.';

  @override
  String expensesTemplateDeleteConfirmBody(String name) {
    return 'سيتم حذف «$name». تبقى المعاملات التي أنشأها سابقًا.';
  }

  @override
  String get expensesTemplateEndDate => 'تاريخ الانتهاء';

  @override
  String get expensesTemplateEnds => 'ينتهي';

  @override
  String get expensesTemplateEndsAfter => 'بعد';

  @override
  String get expensesTemplateEndsNever => 'أبدًا';

  @override
  String get expensesTemplateEndsOnDate => 'في تاريخ';

  @override
  String get expensesTemplateErrorAccountRequired =>
      'اختر حسابًا — القوالب المجدولة تُسجَّل فيه.';

  @override
  String get expensesTemplateErrorDayOfMonth => 'يجب أن يكون اليوم بين 1 و31.';

  @override
  String get expensesTemplateErrorEndBeforeStart =>
      'يجب أن يكون تاريخ الانتهاء بعد تاريخ البدء.';

  @override
  String get expensesTemplateErrorOccurrences => 'أدخل 1 أو أكثر.';

  @override
  String expensesTemplateEveryNMonths(int n) {
    return 'كل $n أشهر';
  }

  @override
  String expensesTemplateEveryNWeeks(int n) {
    return 'كل $n أسابيع';
  }

  @override
  String expensesTemplateEveryNYears(int n) {
    return 'كل $n سنوات';
  }

  @override
  String get expensesTemplateMonth => 'الشهر';

  @override
  String get expensesTemplateMonthlyOnDay => 'في يوم';

  @override
  String get expensesTemplateMonthlyOnWeekday => 'في';

  @override
  String get expensesTemplateNextRun => 'التنفيذ التالي';

  @override
  String get expensesTemplateOccurrences => 'عدد المرات';

  @override
  String get expensesTemplateOrdinal1 => 'الأول';

  @override
  String get expensesTemplateOrdinal2 => 'الثاني';

  @override
  String get expensesTemplateOrdinal3 => 'الثالث';

  @override
  String get expensesTemplateOrdinal4 => 'الرابع';

  @override
  String get expensesTemplateOrdinal5 => 'الخامس';

  @override
  String get expensesTemplatePause => 'إيقاف مؤقت';

  @override
  String get expensesTemplatePausedSnackbar => 'تم إيقاف القالب مؤقتًا';

  @override
  String expensesTemplatePreviewEndsAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ينتهي بعد $count مرة',
      many: 'ينتهي بعد $count مرة',
      few: 'ينتهي بعد $count مرات',
      two: 'ينتهي بعد مرتين',
      one: 'ينتهي بعد مرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String expensesTemplatePreviewEndsOn(String date) {
    return 'ينتهي في $date';
  }

  @override
  String get expensesTemplateRepeatEvery => 'التكرار كل';

  @override
  String get expensesTemplateResume => 'استئناف';

  @override
  String get expensesTemplateResumedSnackbar => 'تم استئناف القالب';

  @override
  String get expensesTemplateScheduledHint =>
      'ينشئ المعاملة تلقائيًا وفق جدول.';

  @override
  String get expensesTemplateScheduleEveryNDays => 'كل N يوم';

  @override
  String get expensesTemplateStartDate => 'يبدأ في (اختياري)';

  @override
  String get expensesTemplateTimezoneHint => 'مثال: Asia/Riyadh';

  @override
  String get expensesTemplateTypeLocked => 'لا يمكن تغييره بعد إنشاء القالب.';

  @override
  String get expensesTemplateUnitDays => 'أيام';

  @override
  String get expensesTemplateUnitMonths => 'أشهر';

  @override
  String get expensesTemplateUnitWeeks => 'أسابيع';

  @override
  String get expensesTemplateUnitYears => 'سنوات';

  @override
  String get commonKeep => 'إبقاء';

  @override
  String get imageViewerRotateLeft => 'تدوير لليسار';

  @override
  String get imageViewerRotateRight => 'تدوير لليمين';

  @override
  String get imageViewerSetPrimaryFailed => 'تعذّر تحديث الصورة الرئيسية';

  @override
  String get imageViewerLoadFailed => 'تعذّر تحميل الصورة';

  @override
  String get safeAsyncSectionLoadFailed => 'تعذّر تحميل هذا القسم.';

  @override
  String get biometricAuthRequired => 'المصادقة مطلوبة';

  @override
  String get biometricAdminReason => 'قم بالمصادقة للوصول إلى إعدادات المسؤول';

  @override
  String templatesCopyName(String name) {
    return '$name (نسخة)';
  }

  @override
  String get recipesListLoadMore => 'تحميل المزيد من الوصفات';

  @override
  String recipesMealPlanRangeTooLong(int count) {
    return 'لا تتجاوز الفترة $count يومًا، لذا تم تعديل تاريخ النهاية.';
  }

  @override
  String recipesAddToListNotAdded(String names) {
    return 'لم تتم الإضافة: $names';
  }

  @override
  String get recipesDuplicateAction => 'تكرار';

  @override
  String recipesDuplicateName(String name) {
    return '$name (نسخة)';
  }

  @override
  String get recipesDuplicateSuccess => 'تم تكرار الوصفة';

  @override
  String get recipesDuplicateFailure => 'تعذّر تكرار الوصفة. حاول مرة أخرى.';

  @override
  String get recipesSortName => 'الاسم (أ–ي)';

  @override
  String get recipesClearAllFilters => 'مسح الكل';

  @override
  String recipesRemoveFilter(String label) {
    return 'إزالة عامل التصفية: $label';
  }

  @override
  String get recipeTagsNameDuplicate => 'يوجد وسم بهذا الاسم بالفعل.';

  @override
  String get recipeTagsViewRecipes => 'عرض الوصفات';

  @override
  String get sharedViewerTitle => 'المخزون المشترك';

  @override
  String get sharedViewerOpenApp => 'افتح Hoomi';

  @override
  String sharedViewerItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا عناصر',
    );
    return '$_temp0';
  }

  @override
  String get sharedViewerEmpty => 'لا توجد عناصر في هذه المشاركة';

  @override
  String get sharedViewerExpiredTitle => 'انتهت صلاحية هذا الرابط';

  @override
  String get sharedViewerExpiredBody => 'اطلب من المالك مشاركة رابط جديد.';

  @override
  String get sharedViewerNotFoundTitle => 'الرابط غير موجود';

  @override
  String get sharedViewerNotFoundBody =>
      'ربما تمت إزالته أو أن الرابط غير مكتمل.';

  @override
  String get sharedViewerLoadError => 'تعذّر تحميل العناصر المشتركة.';

  @override
  String get sharedViewerSearchHint => 'ابحث في العناصر المشتركة';

  @override
  String sharedViewerNoMatches(String query) {
    return 'لا توجد عناصر تطابق \"$query\"';
  }

  @override
  String sharedViewerQuantity(int count) {
    return 'الكمية $count';
  }

  @override
  String sharedViewerSharedBy(String name) {
    return 'شاركه $name';
  }

  @override
  String sharedViewerAvailableUntil(String date) {
    return 'متاح حتى $date';
  }

  @override
  String get notificationsUnreadSemantics => 'غير مقروء';

  @override
  String get notificationsJustNow => 'الآن';

  @override
  String notificationsMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      many: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String notificationsHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      many: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String notificationsDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count يوم',
      many: 'منذ $count يومًا',
      few: 'منذ $count أيام',
      two: 'منذ يومين',
      one: 'منذ يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get notificationsDeleted => 'تم حذف الإشعار';

  @override
  String get notificationsUndo => 'تراجع';

  @override
  String get notificationsUnreadEmptyTitle => 'لا توجد إشعارات غير مقروءة';

  @override
  String get notificationsUnreadEmptyBody =>
      'لقد قرأت كل شيء. انتقل إلى \"الكل\" لعرض الإشعارات السابقة.';

  @override
  String get notificationsShowAll => 'عرض الكل';

  @override
  String get notificationsSectionToday => 'اليوم';

  @override
  String get notificationsSectionYesterday => 'أمس';

  @override
  String get notificationsSectionEarlier => 'أقدم';

  @override
  String get notificationsLoadMoreError => 'تعذّر تحميل المزيد من الإشعارات.';

  @override
  String get notificationsFilterAll => 'الكل';

  @override
  String get notificationsFilterUnread => 'غير مقروءة';

  @override
  String notificationsFilterUnreadCount(int count) {
    return 'غير مقروءة ($count)';
  }

  @override
  String get notificationsPrefSaveError =>
      'تعذّر حفظ هذا التغيير، وتم التراجع عنه.';

  @override
  String get notificationsPrefChannelsHint =>
      'الإشعارات الفورية والملخص البريدي وساعات الهدوء';

  @override
  String get notificationsPrefTriggersTitle => 'مشغّلات Webhook';

  @override
  String get notificationsPrefTriggersHint =>
      'اختر التنبيهات التي يرسلها كل مُبلّغ Webhook. إذا لم تختر أيًا منها لتنبيه ما، فسيرسله كل مُبلّغ نشط.';

  @override
  String get notificationsPrefExternalLabel => 'مُبلّغات Webhook';

  @override
  String get notificationsPrefExternalHint =>
      'أرسل هذا التنبيه أيضًا إلى مُبلّغات Webhook';

  @override
  String get notificationsTopicLowStock => 'مخزون منخفض';

  @override
  String get notificationsTopicWarrantyExpiration => 'قرب انتهاء الضمان';

  @override
  String get notificationsTopicMaintenanceDue => 'صيانة مستحقة';

  @override
  String get notificationsQuietHoursHint =>
      'حدّد وقت البداية والنهاية معًا بتوقيت هذا الجهاز. خلال ساعات الهدوء تتوقف الإشعارات الفورية وتنبيهات Webhook.';

  @override
  String notificationsQuietHoursClear(String label) {
    return 'مسح $label';
  }

  @override
  String get scannerLookingUp => 'جارٍ البحث عن الرمز…';

  @override
  String get scannerCameraErrorTitle => 'الكاميرا غير متاحة';

  @override
  String get scannerCameraErrorBody =>
      'تعذّر على هومي تشغيل الكاميرا. لا يزال بإمكانك إدخال الرمز أدناه.';

  @override
  String get scannerRetryCamera => 'حاول مرة أخرى';

  @override
  String get scannerSwitchCamera => 'تبديل الكاميرا';

  @override
  String get scannerUnavailableTitle => 'العنصر غير متاح';

  @override
  String get scannerUnavailableBody =>
      'ينتمي هذا الملصق إلى عنصر محذوف أو موجود في مجموعة أخرى. بدّل المجموعة ثم امسح مرة أخرى.';

  @override
  String get scannerLookupFailed =>
      'تعذّر البحث عن هذا الرمز. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get scannerScanAgain => 'المسح مرة أخرى';

  @override
  String scannerQrLabelShareSubject(String itemName) {
    return 'ملصق QR من هومي: $itemName';
  }

  @override
  String get scannerQrLabelPrint => 'طباعة';

  @override
  String get scannerQrLabelPrintError => 'تعذّرت طباعة الملصق.';

  @override
  String get foodQuantityWholeNumber => 'أدخل عددًا صحيحًا أكبر من 0.';

  @override
  String get foodDiscardChangesTitle => 'تجاهل التغييرات؟';

  @override
  String get foodDiscardChangesBody =>
      'ستفقد التغييرات غير المحفوظة على هذا العنصر.';

  @override
  String get foodDiscardAction => 'تجاهل';

  @override
  String get foodKeepEditing => 'متابعة التعديل';

  @override
  String get foodBarcodeNotFound =>
      'لم يُعثر على منتج لهذا الباركود. أدخل التفاصيل يدويًا.';

  @override
  String get foodBarcodeInvalidForLookup =>
      'يتطلب البحث عن المنتج باركود EAN من 8 إلى 14 رقمًا.';

  @override
  String get foodDetailManageBatches => 'إدارة الدفعات';

  @override
  String foodCategoryDeleteInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يستخدم $count عنصر هذه الفئة وستصبح بلا فئة.',
      many: 'يستخدم $count عنصرًا هذه الفئة وستصبح بلا فئة.',
      few: 'يستخدم $count عناصر هذه الفئة وستصبح بلا فئة.',
      two: 'يستخدم عنصران هذه الفئة وسيصبحان بلا فئة.',
      one: 'يستخدم عنصر واحد هذه الفئة وسيصبح بلا فئة.',
    );
    return '$_temp0';
  }

  @override
  String get foodRemoveFilterTooltip => 'إزالة عامل التصفية';

  @override
  String get foodBarcodeLookupUnavailable =>
      'البحث عن المنتج غير متاح الآن. حاول لاحقًا أو أدخل التفاصيل يدويًا.';

  @override
  String get foodNameDuplicate => 'يوجد عنصر غذائي بهذا الاسم بالفعل.';

  @override
  String get foodCategoryNameDuplicate => 'توجد فئة بهذا الاسم بالفعل.';

  @override
  String get itemsListAddFirstItem => 'أضف أول عنصر';

  @override
  String itemsListSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شيء في منزلك',
      many: '$count شيئًا في منزلك',
      few: '$count أشياء في منزلك',
      two: 'شيئان في منزلك',
      one: 'شيء واحد في منزلك',
      zero: 'لا أشياء في منزلك',
    );
    return '$_temp0';
  }

  @override
  String get itemsListSearchHint => 'ابحث عن عنصر';

  @override
  String itemsListShown(int count) {
    return '$count معروض';
  }

  @override
  String get itemsListAddItem => 'إضافة عنصر';

  @override
  String get itemsListBulkEdit => 'تعديل جماعي…';

  @override
  String get itemsListViewList => 'عرض القائمة';

  @override
  String get itemsListFilterAll => 'الكل';

  @override
  String get itemsListSelectAll => 'تحديد الكل';

  @override
  String get itemsListSelectItem => 'تحديد';

  @override
  String get itemsListBulkDelete => 'حذف';

  @override
  String itemsListBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count عناصر؟',
      one: 'حذف عنصر واحد؟',
    );
    return '$_temp0';
  }

  @override
  String get itemsListBulkDeleteConfirmBody =>
      'تنتقل العناصر المحذوفة إلى سلة المهملات حيث يمكنك استعادتها.';

  @override
  String itemsListBulkDeleteSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم نقل $count عناصر إلى سلة المهملات',
      one: 'تم نقل عنصر واحد إلى سلة المهملات',
    );
    return '$_temp0';
  }

  @override
  String itemsListBulkDeletePartial(int deleted, int failed) {
    return 'تم حذف $deleted، وتعذر حذف $failed';
  }

  @override
  String itemsListBulkEditErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذر تحديث $count عناصر',
      one: 'تعذر تحديث عنصر واحد',
    );
    return '$_temp0';
  }

  @override
  String get itemsListArchivedChip => 'يشمل المؤرشفة';

  @override
  String itemsListExcludedTagChip(String name) {
    return 'ليس: $name';
  }

  @override
  String get itemsListAssetLookupError =>
      'تعذر البحث عن رقم الأصل. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String itemsListQuantitySemantics(int count) {
    return 'الكمية $count';
  }

  @override
  String itemsListLocationSemantics(String name) {
    return 'الموقع $name';
  }

  @override
  String get itemsListQuantityHelper =>
      'يعيّن الكمية نفسها لكل العناصر المحددة.';

  @override
  String get itemsListQuantityInvalid => 'أدخل عددًا صحيحًا يساوي 0 أو أكثر.';

  @override
  String get itemsListFilterReset => 'إعادة تعيين';

  @override
  String get itemsListRemoveFieldFilter => 'إزالة عامل تصفية الحقل';

  @override
  String itemsListTrashExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يُحذف نهائيًا خلال $count يومًا',
      few: 'يُحذف نهائيًا خلال $count أيام',
      two: 'يُحذف نهائيًا خلال يومين',
      one: 'يُحذف نهائيًا خلال يوم واحد',
      zero: 'يُحذف نهائيًا اليوم',
    );
    return '$_temp0';
  }

  @override
  String get itemsListTrashEmptyAction => 'إفراغ سلة المهملات';

  @override
  String get itemsListTrashEmptyConfirmTitle => 'إفراغ سلة المهملات؟';

  @override
  String itemsListTrashEmptyConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيُحذف $count عنصرًا نهائيًا. لا يمكن التراجع عن ذلك.',
      one: 'سيُحذف عنصر واحد نهائيًا. لا يمكن التراجع عن ذلك.',
    );
    return '$_temp0';
  }

  @override
  String itemsListTrashEmptyPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذر حذف $count عناصر',
      one: 'تعذر حذف عنصر واحد',
    );
    return '$_temp0';
  }

  @override
  String get itemsListConflictViewItem => 'عرض العنصر';

  @override
  String get itemsListConflictMarkAll => 'وضع علامة على الكل كمُراجَع';

  @override
  String itemsListConflictResolvedAt(String date) {
    return 'تم الحل في $date';
  }

  @override
  String get itemsListConflictUnnamed => 'عنصر بلا اسم';

  @override
  String get itemFormPurchasePriceLabel => 'سعر الشراء';

  @override
  String get itemFormInvalidNumber => 'أدخل رقمًا صالحًا يساوي 0 أو أكثر.';

  @override
  String get itemFormInvalidAssetId => 'استخدم الأرقام فقط، مثل 000-123.';

  @override
  String get itemFormAssetIdNumericHint => 'مثال: 000-123';

  @override
  String get itemFormDateBeforePurchase => 'لا يمكن أن يكون قبل تاريخ الشراء.';

  @override
  String get itemFormDateBeforeStart => 'لا يمكن أن يكون قبل بداية التغطية.';

  @override
  String get itemFormDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get itemFormDiscardBody =>
      'ستفقد التغييرات غير المحفوظة على هذا العنصر.';

  @override
  String get itemFormDiscardAction => 'تجاهل';

  @override
  String get itemFormKeepEditing => 'متابعة التعديل';

  @override
  String get itemFormSectionBasics => 'المعلومات الأساسية';

  @override
  String get itemFormSectionPlacement => 'الموقع والوسوم';

  @override
  String get itemFormSectionIdentification => 'التعريف';

  @override
  String get itemFormDuplicateTitle => 'تكرار محتمل';

  @override
  String get itemFormDuplicateBody => 'توجد عناصر مشابهة بالفعل:';

  @override
  String get itemFormDuplicateSaveAnyway => 'احفظ على أي حال';

  @override
  String get itemFormMediaFailed => 'تم حفظ العنصر، لكن تعذر رفع بعض المرفقات.';

  @override
  String get itemFormTitleNew => 'عنصر جديد';

  @override
  String get itemFormTitleEditItem => 'تعديل العنصر';

  @override
  String get itemFormPhotoPlaceholder => 'انقر لإضافة صورة';

  @override
  String get itemFormTakePhoto => 'التقط صورة';

  @override
  String get itemFormWhatIsIt => 'ما هو؟';

  @override
  String get itemFormNameHint => 'مثلاً: صندوق العدة';

  @override
  String get itemFormNameRequired => 'يرجى إعطاؤه اسمًا';

  @override
  String get itemFormWhichRoom => 'أي غرفة؟';

  @override
  String itemFormWhereInRoom(String room) {
    return 'أين في $room؟';
  }

  @override
  String get itemFormOtherPlace => 'مكان آخر…';

  @override
  String get itemFormNewSpot => 'مكان جديد';

  @override
  String get itemFormHowMany => 'كم العدد؟';

  @override
  String get itemFormWorthOptional => 'القيمة (اختياري)';

  @override
  String get itemFormMoreDetails => 'مزيد من التفاصيل';

  @override
  String itemFormFilledCount(int count) {
    return '$count مُعبّأ';
  }

  @override
  String get itemFormSaveItem => 'حفظ العنصر';

  @override
  String get itemFormSavedOfflinePartial =>
      'تم الحفظ دون اتصال. أضف الصور والتفاصيل الإضافية بعد المزامنة.';

  @override
  String get itemFormSaving => 'جارٍ الحفظ…';

  @override
  String get itemFormSaveErrorNetwork =>
      'أنت غير متصل. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get itemFormSaveErrorInvalid =>
      'بعض التفاصيل غير صالحة. راجع النموذج وحاول مرة أخرى.';

  @override
  String get itemFormFixErrors => 'راجع الحقول المحددة.';

  @override
  String get itemFormDeleteAttachmentTitle => 'حذف المرفق؟';

  @override
  String itemFormDeleteAttachmentBody(String name) {
    return 'سيُحذف \"$name\" نهائيًا.';
  }

  @override
  String itemFormRenameAttachmentLabel(String name) {
    return 'إعادة تسمية $name';
  }

  @override
  String itemFormReorderAttachmentLabel(String name) {
    return 'إعادة ترتيب $name';
  }

  @override
  String itemFormUploadingAttachmentLabel(String name) {
    return 'جارٍ رفع $name';
  }

  @override
  String get itemFormCoverPhotoHint =>
      'الصورة الأولى هي صورة الغلاف. اسحب لإعادة الترتيب.';

  @override
  String get itemFormRemoveField => 'إزالة الحقل';

  @override
  String get itemFormEditField => 'تعديل الحقل';

  @override
  String get itemFormFieldNameRequired => 'أدخل اسم الحقل.';

  @override
  String get itemFormFieldTypeBoolean => 'نعم/لا';

  @override
  String get itemFormAttachmentsNone => 'لا توجد مرفقات بعد.';

  @override
  String get itemFormParentIsDescendant =>
      'هذا العنصر موجود داخل هذا العنصر، لذا لا يمكن أن يكون العنصر الأب له.';

  @override
  String get itemFormParentLoadError =>
      'تعذر تحميل العناصر. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get itemDetailOverdue => 'متأخر';

  @override
  String itemDetailLendingLentOn(String date) {
    return 'أُعير في $date';
  }

  @override
  String itemDetailLendingDueOn(String date) {
    return 'موعد الإرجاع $date';
  }

  @override
  String itemDetailLendingReturnedOn(String date) {
    return 'أُعيد في $date';
  }

  @override
  String get itemDetailMoreActions => 'إجراءات أخرى';

  @override
  String itemDetailLendingReturnConfirmBody(String borrower) {
    return 'هل تريد تسجيل إرجاع الغرض المُعار إلى $borrower اليوم؟';
  }

  @override
  String get itemDetailLendingReturnBeforeLent =>
      'لا يمكن أن يكون تاريخ الإرجاع قبل تاريخ الإعارة.';

  @override
  String itemDetailLendingCreated(String borrower) {
    return 'تمت الإعارة إلى $borrower.';
  }

  @override
  String itemDetailMaintenanceEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count يوم',
      many: 'كل $count يومًا',
      few: 'كل $count أيام',
      two: 'كل يومين',
      one: 'كل يوم',
    );
    return '$_temp0';
  }

  @override
  String get itemDetailMaintenanceCompletedOn => 'تاريخ الإنجاز';

  @override
  String get itemDetailMaintenanceCostInvalid =>
      'أدخل مبلغًا صالحًا، مثل 12.50.';

  @override
  String get itemDetailMaintenanceDateRequired =>
      'اختر تاريخًا مجدولًا أو ضع علامة على أنه مكتمل.';

  @override
  String get itemDetailActivityUnknownField => 'حقل';

  @override
  String get itemDetailActivityEmptyValue => '(فارغ)';

  @override
  String get itemDetailActivityCreated => 'إنشاء';

  @override
  String get itemDetailActivityDeleted => 'حذف';

  @override
  String get itemDetailActivityEdited => 'تعديل';

  @override
  String get itemDetailActivityMoved => 'نقل';

  @override
  String get itemDetailActivityCondition => 'الحالة';

  @override
  String get itemDetailActivityLent => 'إعارة';

  @override
  String get itemDetailActivityCreatedBody => 'تم إنشاء الغرض';

  @override
  String get itemDetailActivityDeletedBody => 'تم نقل الغرض إلى سلة المهملات';

  @override
  String itemDetailActivityFieldChangedBody(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field: $oldValue ← $newValue';
  }

  @override
  String itemDetailActivityMovedBody(String from, String to) {
    return 'نُقل من $from إلى $to';
  }

  @override
  String itemDetailActivityConditionBody(String from, String to) {
    return 'تغيّرت الحالة من $from إلى $to';
  }

  @override
  String get itemDetailActivityLentBody => 'تمت إعارة الغرض';

  @override
  String get itemDetailActivityReturnedBody => 'تمت إعادة الغرض';

  @override
  String get itemDetailActivityFilterEmptyTitle =>
      'لا شيء يطابق عامل التصفية هذا';

  @override
  String get itemDetailActivityFilterEmptyBody =>
      'اختر «الكل» لعرض جميع أحداث هذا الغرض.';

  @override
  String get itemDetailDeleteBody =>
      'سيُنقل إلى سلة المهملات ويمكنك استعادته من هناك.';

  @override
  String get itemDetailDeleteConfirm => 'نقل إلى سلة المهملات';

  @override
  String get itemDetailDeleteKeep => 'الإبقاء على الغرض';

  @override
  String get itemDetailMovedToTrash => 'تم نقل الغرض إلى سلة المهملات.';

  @override
  String get itemDetailUndo => 'تراجع';

  @override
  String itemDetailDuplicateSuccess(String name) {
    return 'تم إنشاء $name.';
  }

  @override
  String get itemDetailDuplicateError =>
      'تعذّر تكرار هذا الغرض. حاول مرة أخرى.';

  @override
  String itemDetailPhotoCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get itemDetailSubItemsError => 'تعذّر تحميل العناصر الفرعية.';

  @override
  String get itemDetailFieldYes => 'نعم';

  @override
  String get itemDetailFieldNo => 'لا';

  @override
  String get itemDetailDuplicateCopyPrefix => 'نسخة من ';

  @override
  String get itemDetailShare => 'مشاركة';

  @override
  String get itemDetailShareLinkCopied => 'تم نسخ رابط المشاركة';

  @override
  String get itemDetailActionMove => 'نقل';

  @override
  String get itemDetailActionLend => 'إعارة';

  @override
  String get itemDetailActionLabel => 'ملصق';

  @override
  String get itemDetailActionCopy => 'نسخ';

  @override
  String get itemDetailMoved => 'تم نقل العنصر';

  @override
  String get itemDetailMoveError => 'تعذّر نقل هذا العنصر.';

  @override
  String get itemDetailFactWorth => 'القيمة';

  @override
  String get itemDetailFactBought => 'تاريخ الشراء';

  @override
  String get itemDetailFactWarrantyUntil => 'الضمان حتى';

  @override
  String get itemDetailFactHowMany => 'الكمية';

  @override
  String get itemDetailHistoryTitle => 'السجل';

  @override
  String get itemDetailSeeAll => 'عرض الكل';

  @override
  String itemDetailLentSince(String date) {
    return 'منذ $date';
  }

  @override
  String itemDetailServiceDueOn(String date) {
    return 'مستحقة في $date';
  }

  @override
  String itemDetailWarrantyUntil(String date) {
    return 'حتى $date';
  }

  @override
  String get itemDetailMarkDone => 'تحديد كمنجزة';

  @override
  String get itemDetailSaveReceipt => 'حفظ الإيصال';

  @override
  String get itemDetailSectionEmpty => 'لم تتم إضافة شيء بعد';

  @override
  String get itemsListImportDone => 'اكتمل الاستيراد. قائمة العناصر محدّثة.';

  @override
  String get locationBulkDuplicatePrefixLabel => 'بادئة الاسم (اختياري)';

  @override
  String get locationBulkDuplicateDefaultPrefix => 'نسخة من ';

  @override
  String get taxonomyPickerSelect => 'اختيار';

  @override
  String get taxonomyPickerNone => 'لا يوجد تحديد';

  @override
  String get locationsUiExpand => 'توسيع';

  @override
  String get locationsUiCollapse => 'طي';

  @override
  String locationsUiRowActions(String name) {
    return 'إجراءات $name';
  }

  @override
  String get locationsUiEdit => 'تعديل الموقع';

  @override
  String get locationsUiDelete => 'حذف الموقع';

  @override
  String get locationsUiAddChild => 'إضافة موقع فرعي';

  @override
  String get locationsUiOpenItem => 'فتح العنصر';

  @override
  String get locationsUiEmptyTitle => 'لا توجد مواقع بعد';

  @override
  String get locationsUiEmptyBody =>
      'ابدأ بغرفة، ثم أضف داخلها رفوفًا أو أدراجًا أو صناديق لتعرف دائمًا مكان أغراضك.';

  @override
  String get locationsUiEmptyAction => 'إنشاء أول موقع';

  @override
  String get locationsUiFilterEmptyTitle => 'لا توجد مواقع تطابق عامل التصفية';

  @override
  String get locationsUiFilterEmptyBody =>
      'عدّل عامل التصفية أو امسحه لعرض المزيد من المواقع.';

  @override
  String get locationsUiSearchHint => 'البحث في المواقع';

  @override
  String locationsUiSearchEmpty(String query) {
    return 'لا توجد مواقع تطابق «$query»';
  }

  @override
  String get locationsUiClearSearch => 'مسح البحث';

  @override
  String get locationsUiRefreshPartial => 'تم الحفظ، لكن تعذر تحديث القائمة.';

  @override
  String get locationsUiFormCreateTitle => 'موقع جديد';

  @override
  String get locationsUiFormName => 'الاسم';

  @override
  String get locationsUiFormNameHint => 'مثل: المرآب، درج المطبخ';

  @override
  String get locationsUiFormDescription => 'الوصف';

  @override
  String get locationsUiFormNameRequired => 'أدخل اسمًا لهذا الموقع.';

  @override
  String get locationsUiFormNameDuplicate => 'يوجد موقع بهذا الاسم هنا بالفعل.';

  @override
  String get locationsUiFormCreateError =>
      'تعذر على Hoomi إنشاء هذا الموقع. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get locationsUiFormUpdateError =>
      'تعذر على Hoomi حفظ هذا الموقع. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get locationsUiFormDetailsLoadError =>
      'تعذر تحميل الوصف الحالي. سيؤدي الحفظ إلى استبداله بما يظهر هنا.';

  @override
  String get locationsUiFormCreateAction => 'إنشاء الموقع';

  @override
  String get locationsUiFormSaveAction => 'حفظ التغييرات';

  @override
  String get locationsUiCreated => 'تم إنشاء الموقع';

  @override
  String get locationsUiUpdated => 'تم تحديث الموقع';

  @override
  String get locationsUiDeleted => 'تم حذف الموقع';

  @override
  String get locationsUiDeleteError =>
      'تعذر على Hoomi حذف هذا الموقع. حاول مرة أخرى.';

  @override
  String get locationsUiParentLabel => 'الموقع الأب';

  @override
  String get locationsUiNoParent => 'لا يوجد (المستوى الأعلى)';

  @override
  String get locationsUiParentPickerTitle => 'اختر الموقع الأب';

  @override
  String get locationsUiParentBlocked => 'لا يمكن نقل موقع إلى داخل نفسه';

  @override
  String get locationsUiParentNoMatches => 'لا توجد مواقع مطابقة';

  @override
  String locationsUiDeleteTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String locationsUiDeleteItemsWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيتم حذف $count من العناصر المخزنة مباشرة في هذا الموقع نهائيًا.',
      one: 'سيتم حذف العنصر المخزن مباشرة في هذا الموقع نهائيًا.',
      zero: 'سيتم حذف أي عناصر مخزنة مباشرة في هذا الموقع نهائيًا.',
    );
    return '$_temp0';
  }

  @override
  String locationsUiDeleteChildrenNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ستنتقل المواقع الفرعية ($count) إلى المستوى الأعلى مع الاحتفاظ بعناصرها.',
      one: 'سينتقل الموقع الفرعي إلى المستوى الأعلى مع الاحتفاظ بعناصره.',
    );
    return '$_temp0';
  }

  @override
  String get locationsUiDeleteKeep => 'الإبقاء على الموقع';

  @override
  String get locationsUiBackToLocations => 'العودة إلى المواقع';

  @override
  String get locationsUiAddItemHere => 'إضافة عنصر هنا';

  @override
  String get locationsUiSubLocations => 'المواقع الفرعية';

  @override
  String locationsUiInParent(String parent) {
    return 'داخل $parent';
  }

  @override
  String get locationsUiBulkMove => 'نقل إلى موقع';

  @override
  String get locationsUiBulkSetQuantity => 'تعيين الكمية';

  @override
  String get locationsUiBulkMaintenance => 'إضافة سجل صيانة';

  @override
  String get locationsUiBulkDuplicate => 'تكرار';

  @override
  String get locationsUiBulkQuantityInvalid =>
      'أدخل عددًا صحيحًا يساوي 0 أو أكثر.';

  @override
  String get locationsUiBulkContinue => 'متابعة';

  @override
  String get locationsUiCostInvalid => 'أدخل مبلغًا صالحًا.';

  @override
  String get floorPlanReplace => 'استبدال الصورة';

  @override
  String get floorPlanReplaceTitle => 'استبدال المخطط؟';

  @override
  String floorPlanReplaceBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'سيتم استبدال الصورة الحالية. تبقى $count علامة في أماكنها، فانقلها إذا اختلف تخطيط الصورة الجديدة.',
      many:
          'سيتم استبدال الصورة الحالية. تبقى $count علامة في أماكنها، فانقلها إذا اختلف تخطيط الصورة الجديدة.',
      few:
          'سيتم استبدال الصورة الحالية. تبقى $count علامات في أماكنها، فانقلها إذا اختلف تخطيط الصورة الجديدة.',
      two:
          'سيتم استبدال الصورة الحالية. تبقى العلامتان في مكانهما، فانقلهما إذا اختلف تخطيط الصورة الجديدة.',
      one:
          'سيتم استبدال الصورة الحالية. تبقى العلامة في مكانها، فانقلها إذا اختلف تخطيط الصورة الجديدة.',
      zero: 'سيتم استبدال الصورة الحالية.',
    );
    return '$_temp0';
  }

  @override
  String get floorPlanReplaceConfirm => 'استبدال';

  @override
  String locationsDeleteItemsQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوجد $count عنصر في هذا الموقع مباشرة. أين تريد نقلها؟',
      many: 'يوجد $count عنصرًا في هذا الموقع مباشرة. أين تريد نقلها؟',
      few: 'توجد $count عناصر في هذا الموقع مباشرة. أين تريد نقلها؟',
      two: 'يوجد عنصران في هذا الموقع مباشرة. أين تريد نقلهما؟',
      one: 'يوجد عنصر واحد في هذا الموقع مباشرة. أين تريد نقله؟',
    );
    return '$_temp0';
  }

  @override
  String get locationsDeleteEmptyNote => 'لا توجد عناصر في هذا الموقع مباشرة.';

  @override
  String locationsDeleteMoveToParent(String name) {
    return 'نقلها إلى «$name»';
  }

  @override
  String get locationsDeleteMoveToTrash =>
      'نقلها إلى سلة المهملات (يمكنك استعادتها لاحقًا)';

  @override
  String get locationsDeleteHasItemsError =>
      'لا تزال هناك عناصر في هذا الموقع. أعد التحميل وحاول مرة أخرى.';

  @override
  String get locationsInvalidParentError =>
      'لا يمكن استخدام هذا الموقع الأب. اختر موقعًا آخر.';

  @override
  String get locationsFormDescriptionKeepHint =>
      'اتركه فارغًا للإبقاء على الوصف الحالي.';

  @override
  String get floorPlanSourceGallery => 'اختيار من المعرض';

  @override
  String get floorPlanSourceCamera => 'التقاط صورة';

  @override
  String get floorPlanUploadUnsupported =>
      'استخدم صورة بصيغة JPG أو PNG أو GIF أو WebP أو HEIC.';

  @override
  String get floorPlanUploadTooLarge =>
      'حجم هذه الصورة أكبر من 10 ميغابايت. اختر صورة أصغر.';

  @override
  String get floorPlanUploaded => 'تم حفظ المخطط';

  @override
  String get floorPlanDeleted => 'تم حذف المخطط';

  @override
  String get floorPlanDeleteError =>
      'تعذّر على Hoomi حذف المخطط. حاول مرة أخرى.';

  @override
  String get floorPlanImageError => 'تعذّر على Hoomi تحميل صورة المخطط.';

  @override
  String floorPlanMarkerSemantics(String itemName) {
    return 'علامة: $itemName';
  }

  @override
  String get floorPlanMarkerOpenItem => 'فتح العنصر';

  @override
  String get floorPlanMarkerRemove => 'إزالة العلامة';

  @override
  String get floorPlanMoveHint =>
      'اضغط على علامة لعرض الخيارات. اضغط مطولًا واسحب لنقلها.';

  @override
  String get floorPlanCancelPlacement => 'إلغاء الوضع';

  @override
  String get floorPlanSaving => 'جارٍ حفظ التغييرات…';

  @override
  String get floorPlanUnnamedItem => 'عنصر بلا اسم';

  @override
  String get floorPlanNoPermissionBody => 'اطلب من مسؤول المجموعة إضافة مخطط.';

  @override
  String get floorPlanAddPreview => 'أضف مخطط طابق';

  @override
  String get roomsViewTree => 'شجرة';

  @override
  String roomsSummary(int rooms, int items) {
    String _temp0 = intl.Intl.pluralLogic(
      rooms,
      locale: localeName,
      other: '$rooms غرف',
      one: 'غرفة واحدة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items عناصر',
      one: 'عنصر واحد',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String roomsCardCounts(int items, int spots) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items عناصر',
      one: 'عنصر واحد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      spots,
      locale: localeName,
      other: '$spots أماكن',
      one: 'مكان واحد',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get roomsAddRoom => 'أضف غرفة';

  @override
  String get roomsSpotsTitle => 'الأماكن في هذه الغرفة';

  @override
  String get roomsEverywhere => 'في كل مكان';

  @override
  String get roomsSpotOpenHint => 'فتح هذا المكان';

  @override
  String get roomsRecentlyAdded => 'أُضيف هنا مؤخرًا';

  @override
  String get catalogTypeFilament => 'خيوط طباعة';

  @override
  String get catalogTypeResin => 'راتنج';

  @override
  String get catalogTypeSpool => 'بكرة';

  @override
  String get catalogTypeSpare => 'قطع غيار';

  @override
  String get catalogTypeReceipt => 'إيصال';

  @override
  String get catalogTypeIngredient => 'مكوّن';

  @override
  String get catalogTypeCleaning => 'تنظيف';

  @override
  String get catalogTypeHardware => 'أدوات ومعدات';

  @override
  String get catalogTypeOffice => 'مكتب';

  @override
  String get catalogTypeClothing => 'ملابس';

  @override
  String get catalogTypeShoes => 'أحذية';

  @override
  String get catalogTypeAccessory => 'إكسسوار';

  @override
  String get catalogTypeWatch => 'ساعة';

  @override
  String get catalogTypeBag => 'حقيبة';

  @override
  String get catalogTypeJewelry => 'مجوهرات';

  @override
  String get catalogTypePerfume => 'عطر';

  @override
  String get catalogTypeMeter => 'عدّاد';

  @override
  String get taxonomyPickerSelectLocations => 'اختيار المواقع';

  @override
  String get taxonomyPickerSelectLocation => 'اختيار موقع';

  @override
  String get taxonomyPickerSelectTags => 'اختيار الوسوم';

  @override
  String get taxonomyPickerApply => 'تطبيق';

  @override
  String get taxonomyPickerSearchLabel => 'بحث';

  @override
  String get taxonomyPickerRefresh => 'تحديث';

  @override
  String get taxonomyPickerClear => 'مسح التحديد';

  @override
  String taxonomyPickerSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر محدد',
      many: '$count عنصرًا محددًا',
      few: '$count عناصر محددة',
      two: 'عنصران محددان',
      one: 'عنصر واحد محدد',
      zero: 'لا شيء محدد',
    );
    return '$_temp0';
  }

  @override
  String get taxonomyPickerLoadError =>
      'تعذّر تحميل الخيارات. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get taxonomyPickerNoLocations => 'لا توجد مواقع بعد';

  @override
  String get taxonomyPickerNoTags => 'لا توجد وسوم بعد';

  @override
  String get taxonomyPickerNoMatches => 'لا توجد نتائج';

  @override
  String get taxonomyPickerNoMatchesBody => 'جرّب كلمة بحث أخرى.';

  @override
  String taxonomyPickerItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا عناصر',
    );
    return '$_temp0';
  }

  @override
  String taxonomyPickerRemove(String label) {
    return 'إزالة $label';
  }

  @override
  String get itemSearchSheetError =>
      'تعذّر تحميل العناصر. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get itemSearchSheetNoItems => 'لا توجد عناصر في هذا الموقع بعد.';

  @override
  String get profilePageDescription => 'بيانات حسابك وأمان تسجيل الدخول.';

  @override
  String get profileChangePasswordDescription =>
      'اختر كلمة مرور جديدة لتسجيل الدخول.';

  @override
  String get editProfileDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get editProfileDiscardBody =>
      'لم يتم حفظ تغييرات ملفك الشخصي. إذا غادرت الآن فستفقدها.';

  @override
  String get editProfileKeepEditing => 'متابعة التعديل';

  @override
  String get editProfileDiscard => 'تجاهل';

  @override
  String get securityEventPasswordChanged => 'تم تغيير كلمة المرور';

  @override
  String get securityEventTwoFactorEnabled => 'تم تفعيل المصادقة الثنائية';

  @override
  String get securityEventTwoFactorDisabled => 'تم إيقاف المصادقة الثنائية';

  @override
  String get securityEventRecoveryCodesRegenerated =>
      'تم إنشاء رموز استرداد جديدة';

  @override
  String get securityEventLinkedAccountAdded => 'تمت إضافة حساب مرتبط';

  @override
  String get securityEventLinkedAccountRemoved => 'تمت إزالة حساب مرتبط';

  @override
  String get securityTotpCodeInvalid =>
      'لم ينجح هذا الرمز. تحقق من تطبيق المصادقة وحاول مرة أخرى.';

  @override
  String get securityTotpSecretLabel => 'المفتاح السري';

  @override
  String get securityTotpCopySecret => 'نسخ المفتاح السري';

  @override
  String get securityTotpRecoveryCodesBody =>
      'احفظ هذه الرموز في مكان آمن. يعمل كل رمز مرة واحدة إذا فقدت الوصول إلى تطبيق المصادقة. لن تظهر مرة أخرى.';

  @override
  String get securityTotpRecoveryCodesDone => 'لقد حفظتها';

  @override
  String get securityRegenerateCodesTitle => 'إنشاء رموز استرداد جديدة؟';

  @override
  String get securityRegenerateCodesBody =>
      'ستتوقف رموز الاسترداد الحالية عن العمل فورًا.';

  @override
  String get securityRegenerateCodesConfirm => 'إنشاء رموز جديدة';

  @override
  String get securityLinkedAccountUnlinked => 'تم فصل الحساب.';

  @override
  String get securityTotpTurnedOn => 'المصادقة الثنائية مفعّلة.';

  @override
  String get securityTotpTurnedOff => 'تمت إزالة تطبيق المصادقة.';

  @override
  String get securityTotpOpenApp => 'فتح في تطبيق المصادقة';

  @override
  String get securityTotpOpenAppFailed =>
      'لم يتم العثور على تطبيق مصادقة. انسخ المفتاح السري وأضفه يدويًا.';

  @override
  String get stFormEssentials => 'الأساسيات';

  @override
  String get stFormEssentialsDescription =>
      'ما هو الاشتراك، وكم يكلف، ومتى يتجدد.';

  @override
  String get stFormMoreDetails => 'تفاصيل إضافية';

  @override
  String get stFormMoreDetailsDescription =>
      'اختياري: المزوّد والموقع وتاريخ البدء والدفع والعقد والملاحظات.';

  @override
  String get stFormCustomDays => 'يتكرر كل (أيام)';

  @override
  String get stFormCustomDaysInvalid =>
      'أدخل عددًا صحيحًا من الأيام بين 1 و3650';

  @override
  String get stFormAmountInvalid => 'أدخل مبلغًا أكبر من 0، مثل 9.99';

  @override
  String get stFormNameTooLong => 'استخدم 255 حرفًا أو أقل';

  @override
  String get stFormStartDate => 'تاريخ البدء';

  @override
  String get stFormNextBeforeStart =>
      'لا يمكن أن يكون تاريخ الفوترة التالي قبل تاريخ البدء';

  @override
  String get stFormNotSet => 'غير محدد';

  @override
  String get stFormClearDate => 'مسح التاريخ';

  @override
  String stFormSelectDate(String label) {
    return 'اختر $label';
  }

  @override
  String get stFormPaymentMethodHint => 'مثل بطاقة فيزا تنتهي بـ 4242، باي بال';

  @override
  String get stFormUrlHint => 'مثل netflix.com';

  @override
  String get stFormAutoRenewSubtitle => 'يتجدد تلقائيًا في نهاية كل دورة';

  @override
  String get stFormContractNone => 'بدون عقد ثابت';

  @override
  String get stFormDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get stFormDiscardBody =>
      'لديك تغييرات غير محفوظة. إذا غادرت الآن فستفقدها.';

  @override
  String get stFormKeepEditing => 'متابعة التعديل';

  @override
  String get stFormDiscard => 'تجاهل';

  @override
  String get stFormNoPermission => 'يمكن لمالك المنزل فقط تعديل الاشتراكات.';

  @override
  String get stFormOpenWebsite => 'فتح الموقع';

  @override
  String get stFormOpenLinkError => 'تعذّر فتح الرابط.';

  @override
  String get stFormMoreActions => 'إجراءات أخرى';

  @override
  String stFormPausedUntil(String date) {
    return 'متوقف حتى $date';
  }

  @override
  String stFormEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count يومًا',
      few: 'كل $count أيام',
      two: 'كل يومين',
      one: 'كل يوم',
    );
    return '$_temp0';
  }

  @override
  String get stFormNotFoundTitle => 'الاشتراك غير موجود';

  @override
  String get stFormNotFoundBody => 'ربما تم حذفه من جهاز آخر.';

  @override
  String get stFormBackToList => 'العودة إلى الاشتراكات';

  @override
  String get stFormDocumentOpen => 'فتح المستند';

  @override
  String stFormDocumentDeleteTitle(String title) {
    return 'حذف \"$title\"؟';
  }

  @override
  String get stFormDocumentDeleteBody => 'ستتم إزالة المستند من هذا الاشتراك.';

  @override
  String get stFormDocumentDelete => 'حذف المستند';

  @override
  String get stFormDocumentDeleted => 'تم حذف المستند';

  @override
  String get stFormDocumentAdded => 'تمت إضافة المستند';

  @override
  String get stFormDocumentType => 'النوع';

  @override
  String get stFormDocTypeDocument => 'مستند';

  @override
  String get stFormDocTypeInvoice => 'فاتورة';

  @override
  String get stFormDocTypeContract => 'عقد';

  @override
  String get stFormDocTypeReceipt => 'إيصال';

  @override
  String get stFormDocumentUrlHint => 'رابط الملف، مثلًا في التخزين السحابي';

  @override
  String get stFormBudgetDelete => 'إزالة الميزانية';

  @override
  String get stFormBudgetClearAll => 'مسح كل الميزانيات';

  @override
  String get stFormBudgetClearBody =>
      'ستتم إزالة جميع الحدود الشهرية. لن تتأثر الاشتراكات.';

  @override
  String stFormBudgetRemoveTitle(String currency) {
    return 'إزالة ميزانية $currency؟';
  }

  @override
  String get stFormBudgetSaved => 'تم حفظ الميزانية';

  @override
  String get stFormBudgetRemoved => 'تمت إزالة الميزانية';

  @override
  String stFormBudgetPercentUsed(String percent) {
    return 'تم استخدام $percent';
  }

  @override
  String stFormBudgetExcluded(String currencies) {
    return 'غير محتسبة (بدون ميزانية): $currencies';
  }

  @override
  String stFormBudgetEdit(String currency) {
    return 'تعديل ميزانية $currency';
  }

  @override
  String get stFormExportError => 'تعذّر إنشاء ملف التصدير. حاول مرة أخرى.';

  @override
  String get stFormMixedCurrencies => 'الإجماليات حسب العملة';

  @override
  String get stFormImportMapsTo => 'يقابل';

  @override
  String stFormImportReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفًا جاهزًا للاستيراد',
      few: '$count صفوف جاهزة للاستيراد',
      two: 'صفان جاهزان للاستيراد',
      one: 'صف واحد جاهز للاستيراد',
      zero: 'لا توجد صفوف جاهزة للاستيراد',
    );
    return '$_temp0';
  }

  @override
  String stFormImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيتم تخطي $count صفًا',
      few: 'سيتم تخطي $count صفوف',
      two: 'سيتم تخطي صفين',
      one: 'سيتم تخطي صف واحد',
    );
    return '$_temp0';
  }

  @override
  String stFormImportMissingColumns(String fields) {
    return 'اختر عمودًا لـ: $fields';
  }

  @override
  String get stFormImportErrName => 'الاسم مفقود';

  @override
  String get stFormImportErrAmount => 'المبلغ ليس رقمًا موجبًا';

  @override
  String get stFormImportErrCurrency =>
      'يجب أن تكون العملة رمزًا من 3 أحرف مثل EUR';

  @override
  String get stFormImportErrCycle =>
      'دورة الفوترة ليست أسبوعية أو شهرية أو ربع سنوية أو سنوية';

  @override
  String get stFormImportErrDate => 'التاريخ غير صالح (استخدم YYYY-MM-DD)';

  @override
  String stFormImportCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استيراد $count اشتراكًا',
      few: 'استيراد $count اشتراكات',
      two: 'استيراد اشتراكين',
      one: 'استيراد اشتراك واحد',
    );
    return '$_temp0';
  }

  @override
  String stFormImportTruncated(int shown, int total) {
    return 'يمكن استيراد أول $shown صفًا فقط من أصل $total في المرة الواحدة.';
  }

  @override
  String get stFormImportFailedRows => 'الصفوف التي فشلت';

  @override
  String get stFormImportViewList => 'عرض الاشتراكات';

  @override
  String get stFormImportChooseAnother => 'اختيار ملف آخر';

  @override
  String get stFormImportDefaultsNote =>
      'تصبح الفئة المفقودة \"أخرى\". يصبح تاريخ البدء المفقود اليوم، ويُحسب تاريخ الفوترة التالي المفقود من تاريخ البدء والدورة.';

  @override
  String stFormRequiredMark(String label) {
    return '$label *';
  }

  @override
  String stListMoreCurrencies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+ $count عملة أخرى',
      many: '+ $count عملة أخرى',
      few: '+ $count عملات أخرى',
      two: '+ عملتان أخريان',
      one: '+ عملة واحدة أخرى',
    );
    return '$_temp0';
  }

  @override
  String get stListRenewingSoon => 'تجديد قريب';

  @override
  String stListResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اشتراك',
      many: '$count اشتراكًا',
      few: '$count اشتراكات',
      two: 'اشتراكان',
      one: 'اشتراك واحد',
      zero: 'لا توجد اشتراكات',
    );
    return '$_temp0';
  }

  @override
  String get stListDashboardEmptyBody =>
      'أضف الخدمات التي تدفع مقابلها بانتظام، مثل البث أو البرامج أو التأمين، لترى إنفاقك الشهري والتجديدات القادمة في مكان واحد. لديك قائمة بالفعل؟ استوردها من ملف CSV.';

  @override
  String stListRenewalInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يتجدد بعد $count يوم',
      many: 'يتجدد بعد $count يومًا',
      few: 'يتجدد بعد $count أيام',
      two: 'يتجدد بعد يومين',
      one: 'يتجدد غدًا',
      zero: 'يتجدد اليوم',
    );
    return '$_temp0';
  }

  @override
  String get stListHealthOk => 'سليم';

  @override
  String get stListHealthMissingPayment => 'لا توجد وسيلة دفع';

  @override
  String get stListActivityCreated => 'تمت الإضافة';

  @override
  String get stListActivityUpdated => 'تم التحديث';

  @override
  String get stListActivityPaused => 'تم الإيقاف المؤقت';

  @override
  String get stListActivityResumed => 'تم الاستئناف';

  @override
  String get stListActivityCancelled => 'تم الإلغاء';

  @override
  String get stListActivityReactivated => 'تمت إعادة التفعيل';

  @override
  String get stListActivityReminded => 'تم إرسال تذكير';

  @override
  String subsRegularPayments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة منتظمة',
      many: '$count دفعة منتظمة',
      few: '$count مدفوعات منتظمة',
      two: 'دفعتان منتظمتان',
      one: 'دفعة منتظمة واحدة',
      zero: 'لا توجد مدفوعات منتظمة',
    );
    return '$_temp0';
  }

  @override
  String get subsHeroLead => 'تدفع حوالي';

  @override
  String subsHeroYearly(String amount) {
    return 'أي حوالي $amount في السنة.';
  }

  @override
  String get subsPerWeek => 'في الأسبوع';

  @override
  String get subsPerMonth => 'في الشهر';

  @override
  String get subsPerQuarter => 'في الربع';

  @override
  String get subsPerYear => 'في السنة';

  @override
  String get subsEveryWeek => 'كل أسبوع';

  @override
  String get subsEveryMonth => 'كل شهر';

  @override
  String get subsEveryQuarter => 'كل ثلاثة أشهر';

  @override
  String get subsEveryYear => 'كل سنة';

  @override
  String subsNextPayment(String date) {
    return 'الدفعة التالية: $date';
  }

  @override
  String subsPaidFromBanner(String method) {
    return 'من $method';
  }

  @override
  String get subsDetailsSection => 'التفاصيل';

  @override
  String get subsFactYearly => 'سنويًا';

  @override
  String get subsFactPaidFrom => 'يُدفع من';

  @override
  String get subsFactStarted => 'بدأ في';

  @override
  String get subsCancelledThis => 'لقد ألغيت هذا';

  @override
  String get maintenanceStatusOverdue => 'متأخرة';

  @override
  String get maintenanceFilterAll => 'الكل';

  @override
  String get maintenanceFilterOverdue => 'المتأخرة';

  @override
  String get maintenanceFilterThisWeek => 'هذا الأسبوع';

  @override
  String get maintenanceFilterThisMonth => 'هذا الشهر';

  @override
  String get maintenanceFilterEmptyTitle => 'لا توجد إدخالات تطابق هذا الفلتر';

  @override
  String get maintenanceFilterEmptyBody =>
      'اختر فلترًا آخر لعرض المزيد من الإدخالات.';

  @override
  String get maintenanceShowAll => 'عرض الكل';

  @override
  String get maintenanceSearchHint => 'البحث في الصيانة';

  @override
  String get maintenanceEntryGoneSnackbar => 'هذا الإدخال لم يعد موجودًا.';

  @override
  String get subTrackerConflictAlreadyCancelled => 'هذا الاشتراك ملغى بالفعل.';

  @override
  String get subTrackerConflictNotCancelled => 'هذا الاشتراك غير ملغى.';

  @override
  String get subTrackerConflictPauseCancelled =>
      'لا يمكن إيقاف اشتراك ملغى مؤقتًا.';

  @override
  String get subTrackerConflictAlreadyPaused =>
      'هذا الاشتراك متوقف مؤقتًا بالفعل.';

  @override
  String get subTrackerConflictNotPaused => 'هذا الاشتراك غير متوقف مؤقتًا.';

  @override
  String get subTrackerConflictChanged =>
      'تم تغيير هذا الاشتراك على جهاز آخر. تحقق منه وحاول مرة أخرى.';

  @override
  String subTrackerHistoryCurrencyNote(String currency) {
    return 'المبالغ بعملة $currency. العملات الأخرى غير مشمولة.';
  }

  @override
  String get maintenanceSnoozeAction => 'تأجيل';

  @override
  String get maintenanceSnoozeTitle => 'تأجيل حتى';

  @override
  String get maintenanceSnoozeOneWeek => 'أسبوع واحد';

  @override
  String get maintenanceSnoozeTwoWeeks => 'أسبوعان';

  @override
  String get maintenanceSnoozeOneMonth => 'شهر واحد';

  @override
  String get maintenanceSnoozePickDate => 'اختر تاريخًا';

  @override
  String maintenanceSnoozedSnackbar(String date) {
    return 'تم التأجيل حتى $date';
  }

  @override
  String get maintenanceSnoozeErrorSnackbar => 'تعذّر التأجيل. حاول مرة أخرى.';

  @override
  String get maintenanceLoadMoreAction => 'تحميل المزيد';

  @override
  String get maintenanceLoadMoreError => 'تعذّر تحميل المزيد من الإدخالات.';

  @override
  String get maintenanceSelectItemTitle => 'اختر عنصرًا';

  @override
  String get maintenanceSelectItemHint => 'ابحث عن العناصر';

  @override
  String get maintenanceItemsLoadError => 'تعذّر تحميل عناصرك.';

  @override
  String maintenanceDueOn(String date) {
    return 'مستحق في $date';
  }

  @override
  String maintenanceCompletedOnDate(String date) {
    return 'اكتمل في $date';
  }

  @override
  String get maintenanceNoDate => 'بلا تاريخ';

  @override
  String maintenanceThisWeekCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة هذا الأسبوع',
      few: '$count مهام هذا الأسبوع',
      two: 'مهمتان هذا الأسبوع',
      one: 'مهمة واحدة هذا الأسبوع',
      zero: 'لا شيء لتنجزه هذا الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceGroupLate => 'متأخرة';

  @override
  String get maintenanceGroupLater => 'لاحقًا';

  @override
  String maintenanceDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متأخرة $count يومًا',
      few: 'متأخرة $count أيام',
      two: 'متأخرة يومين',
      one: 'متأخرة يومًا واحدًا',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceDueToday => 'اليوم';

  @override
  String get maintenanceDueTomorrow => 'غدًا';

  @override
  String maintenanceDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count يومًا',
      few: 'بعد $count أيام',
      two: 'بعد يومين',
      one: 'بعد يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceDoneAction => 'تم';

  @override
  String maintenanceDoneNextIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم. الموعد التالي بعد $count يومًا',
      few: 'تم. الموعد التالي بعد $count أيام',
      two: 'تم. الموعد التالي بعد يومين',
      one: 'تم. الموعد التالي بعد يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceAddReminder => 'إضافة تذكير';

  @override
  String get maintenanceDetailDueToday => 'مستحقة اليوم';

  @override
  String maintenanceDetailDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مستحقة بعد $count يومًا',
      few: 'مستحقة بعد $count أيام',
      two: 'مستحقة بعد يومين',
      one: 'مستحقة غدًا',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceNextWeekAction => 'الأسبوع القادم';

  @override
  String get maintenanceMarkDoneAction => 'تحديد كمنجزة';

  @override
  String get maintenanceHowToTitle => 'طريقة التنفيذ';

  @override
  String get maintenanceDetailsTitle => 'التفاصيل';

  @override
  String get maintenanceRepeatsLabel => 'التكرار';

  @override
  String get maintenanceRepeatsNever => 'لا تتكرر';

  @override
  String get maintenanceForItemLabel => 'للعنصر';

  @override
  String maintenanceOpenItem(String name) {
    return 'فتح العنصر $name';
  }

  @override
  String payWizardStepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get payWizardStep1Body =>
      'يتيح لك الترخيص لمرة واحدة تشغيل هومي على خادمك الخاص. بعد الشراء ستربط التطبيق به.';

  @override
  String get payGuardUpgradeBody => 'قم بترقية خطتك لفتح هذه الميزة.';

  @override
  String payGuardVerifyError(String featureName) {
    return 'تعذر التحقق من وصولك إلى $featureName.';
  }

  @override
  String get payGuardVerifyErrorGeneric =>
      'تعذر التحقق من وصولك إلى هذه الميزة.';

  @override
  String get payCheckoutOpened =>
      'فُتحت صفحة الدفع في المتصفح. ستُحدَّث خطتك عند عودتك إلى هومي.';

  @override
  String get printingExtraFieldCreateTitle => 'إنشاء حقل إضافي';

  @override
  String get printingExtraFieldEditTitle => 'تعديل الحقل الإضافي';

  @override
  String get printingExtraFieldCreateAction => 'إنشاء';

  @override
  String get printingExtraFieldNameLabel => 'الاسم';

  @override
  String get printingExtraFieldNameRequired => 'الاسم مطلوب';

  @override
  String get printingExtraFieldTypeLabel => 'نوع الحقل';

  @override
  String get printingExtraFieldTypeText => 'نص';

  @override
  String get printingExtraFieldTypeNumber => 'رقم';

  @override
  String get printingExtraFieldTypeSelect => 'اختيار واحد';

  @override
  String get printingExtraFieldTypeMultiselect => 'اختيار متعدد';

  @override
  String get printingExtraFieldTypeDate => 'تاريخ';

  @override
  String get printingExtraFieldTypeBoolean => 'نعم / لا';

  @override
  String get printingExtraFieldUnitLabel => 'الوحدة (اختياري)';

  @override
  String get printingExtraFieldUnitHint => 'مم، غ، °م، …';

  @override
  String get printingExtraFieldDefaultLabel => 'القيمة الافتراضية (اختياري)';

  @override
  String get printingExtraFieldDefaultHintNumber => 'مثال: 1.75';

  @override
  String get printingExtraFieldDefaultHintDate => 'سنة-شهر-يوم (YYYY-MM-DD)';

  @override
  String get printingExtraFieldDefaultHintBoolean => 'true أو false';

  @override
  String get printingExtraFieldDefaultInvalid =>
      'هذه القيمة لا تطابق نوع الحقل';

  @override
  String get printingExtraFieldChoiceLabel => 'خيار';

  @override
  String get printingExtraFieldAddChoice => 'إضافة خيار';

  @override
  String get printingExtraFieldChoicesRequired => 'أضف خيارًا واحدًا على الأقل';

  @override
  String get printingExtraFieldSortOrderLabel => 'ترتيب الفرز';

  @override
  String get printingExtraFieldWholeNumber => 'أدخل عددًا صحيحًا';

  @override
  String printingExtraFieldAppliesTo(String entity) {
    return 'ينطبق على: $entity';
  }

  @override
  String printingExtraFieldSaved(String name) {
    return 'تم حفظ الحقل الإضافي \"$name\"';
  }

  @override
  String get printingExtraFieldSaveFailed =>
      'تعذّر حفظ الحقل الإضافي. حاول مرة أخرى.';

  @override
  String get printingWidgetStatCardsSubtitle =>
      'بطاقات ملخص المخزون والتكلفة والمهام';

  @override
  String get printingWidgetConsumptionSubtitle => 'استهلاك الخيوط بمرور الوقت';

  @override
  String get printingWidgetSpendSubtitle => 'اتجاهات الإنفاق';

  @override
  String get printingWidgetUsageByTypeSubtitle => 'التوزيع حسب نوع الخيط';

  @override
  String get printingWidgetCostByMaterialSubtitle =>
      'التكلفة مجمّعة حسب المادة';

  @override
  String get printingWidgetTimeByMaterialSubtitle => 'ساعات الطباعة حسب المادة';

  @override
  String get printingWidgetTimeByPrinterSubtitle => 'ساعات الطباعة لكل طابعة';

  @override
  String get printingSettingsMonthsSuffix => 'شهر';

  @override
  String get printingSettingsDiscardTitle => 'تجاهل التغييرات غير المحفوظة؟';

  @override
  String get printingSettingsKeepEditing => 'متابعة التعديل';

  @override
  String get printingBackupInvalidFile =>
      'هذا الملف ليس نسخة احتياطية صالحة للطباعة ثلاثية الأبعاد.';

  @override
  String get printingPrinterAutoJobsTitle => 'المهام المتتبعة تلقائيًا';

  @override
  String get printingPrinterAutoJobsEmpty =>
      'لا توجد مهام متتبعة تلقائيًا لهذه الطابعة بعد.';

  @override
  String get printingPrinterAutoJobsError => 'تعذّر تحميل المهام.';

  @override
  String get printingJobUntitled => 'مهمة بلا عنوان';

  @override
  String get printingPrinterTestLoopbackRejected =>
      'لا يمكن اختبار طابعة على عنوان استرجاع أو عنوان محلي للرابط';

  @override
  String get printingPrinterUrlInvalid =>
      'أدخل عنوان URL صالحًا يبدأ بـ http:// أو https:// أو ws:// أو wss://';

  @override
  String get printingLabelPresetWholeNumberMin1 =>
      'أدخل عددًا صحيحًا لا يقل عن 1.';

  @override
  String get printingFilamentFormResinTypeLabel => 'نوع الراتنج (اختياري)';

  @override
  String get printingFilamentFormMaterialHint => 'مثل PLA أو PETG';

  @override
  String get printingFilamentFormResinTypeHint => 'مثل قياسي أو شبيه بـ ABS';

  @override
  String get printingFilamentFormSectionBasics => 'الأساسيات';

  @override
  String get printingFilamentFormSectionFilament => 'إعدادات الخيوط';

  @override
  String get printingFilamentFormSectionResin => 'إعدادات الراتنج';

  @override
  String get printingFilamentFormSectionCosts => 'التكاليف والتفاصيل';

  @override
  String get printingFilamentFormManufacturerNone => 'بلا';

  @override
  String get printingFilamentFormDensityInvalid => 'أدخل كثافة أكبر من 0';

  @override
  String get printingFilamentFormNumberInvalid => 'أدخل رقمًا صالحًا';

  @override
  String get printingFilamentFormTempRangeInvalid =>
      'يجب ألا يقل الحد الأقصى عن الحد الأدنى';

  @override
  String get printingFilamentFormColorNameLabel => 'اسم اللون (اختياري)';

  @override
  String printingFilamentFormColorsLabel(int count) {
    return 'الألوان ($count/5)';
  }

  @override
  String get printingFilamentFormMaxColors => '5 ألوان كحد أقصى';

  @override
  String printingFilamentFormRemoveColor(String color) {
    return 'إزالة اللون $color';
  }

  @override
  String get printingTriStateYes => 'نعم';

  @override
  String get printingTriStateNo => 'لا';

  @override
  String get printingFilamentFormNetWeight => 'الوزن الصافي (غ)';

  @override
  String get printingFilamentFormSpoolWeight => 'وزن البكرة الفارغة (غ)';

  @override
  String get printingFilamentFormArticleNumber => 'رقم الصنف (اختياري)';

  @override
  String get printingFilamentDeleteHasSpools =>
      'لا تزال بكرات تستخدم هذه المادة. احذفها أو غيّر مادتها أولاً.';

  @override
  String get printingFilamentDeleteFailed => 'تعذّر حذف المادة. حاول مرة أخرى.';

  @override
  String get printingCatalogEmptyFiltersBody =>
      'لا توجد إدخالات في الكتالوج تطابق عوامل التصفية النشطة.';

  @override
  String get printingCatalogFilterCustomMaterial => 'مخصص…';

  @override
  String get printingCatalogFilterCustomMaterialHint => 'مثل PLA-CF';

  @override
  String printingCatalogSelectionCapHint(int max) {
    return 'اختر حتى $max إدخالًا للاستيراد';
  }

  @override
  String get printingCatalogBulkResultConflicts => 'تعارضات الأسماء';

  @override
  String get printingImportSheetErrorGeneric =>
      'تعذّر استيراد هذه الخيوط. حاول مرة أخرى.';

  @override
  String get printingSpoolArchiveConfirmTitle => 'أرشفة البكرة؟';

  @override
  String get printingSpoolUnarchiveConfirmTitle => 'إلغاء أرشفة البكرة؟';

  @override
  String get printingSpoolArchiveConfirmBody =>
      'ستُخفى من القوائم النشطة. يمكنك إلغاء أرشفتها في أي وقت.';

  @override
  String get printingSpoolUnarchiveConfirmBody =>
      'ستظهر مجددًا في القوائم النشطة.';

  @override
  String get printingSpoolArchivedSnackbar => 'تمت أرشفة البكرة';

  @override
  String get printingSpoolUnarchivedSnackbar => 'تم إلغاء أرشفة البكرة';

  @override
  String printingSpoolOpenLocationSemantics(String name) {
    return 'فتح الموقع $name';
  }

  @override
  String get printingSpoolDeleteError => 'تعذّر حذف البكرة. حاول مرة أخرى.';

  @override
  String get printingJobDeleteError => 'تعذّر حذف المهمة. حاول مرة أخرى.';

  @override
  String get printingJobFormContinue => 'متابعة';

  @override
  String get printingJobFormPrinterNone => 'بدون طابعة';

  @override
  String get printingJobFormPrinterLabel => 'الطابعة (اختياري)';

  @override
  String get printingJobFormNameRequired => 'أدخل اسم المهمة';

  @override
  String get printingJobFormInvalidNumber => 'أدخل رقمًا يساوي 0 أو أكثر';

  @override
  String printingJobFormSpoolRemaining(String grams) {
    return 'المتبقي في البكرة: $grams غ';
  }

  @override
  String printingJobFormExceedsRemaining(String grams) {
    return 'الوزن المستخدم يتجاوز المتبقي في البكرة ($grams غ)';
  }

  @override
  String get printingJobFormLockedHelper => 'لا يمكن تغييره بعد إنشاء المهمة';

  @override
  String get printingPriceInvalid => 'أدخل سعرًا صالحًا';

  @override
  String printingSelectedCount(int count) {
    return '$count محدد';
  }

  @override
  String printingWeightHistoryJobRef(String id) {
    return 'المهمة $id';
  }

  @override
  String get printingSpendFilterOneYear => 'سنة';

  @override
  String get printingSpendFilterTwoYears => 'سنتان';

  @override
  String get printingSpendFilterAll => 'الكل';

  @override
  String get printingChartNoData => 'لا توجد بيانات بعد';

  @override
  String get printingSpoolMoveFailed => 'تعذّر نقل البكرة. حاول مرة أخرى.';

  @override
  String get reportsExportsHeader => 'التصدير';

  @override
  String get reportsInsightsHeader => 'الرؤى';

  @override
  String get reportsGlassSubtitle => 'ملخصات بسيطة يمكنك مشاركتها أو طباعتها';

  @override
  String get reportsGlassTabSummary => 'الملخص';

  @override
  String get reportsGlassWorthTitle => 'قيمة أغراضك';

  @override
  String reportsGlassWorthSubtitle(String total) {
    return '$total إجمالًا، حسب الغرفة';
  }

  @override
  String get reportsGlassSpendingTitle => 'الإنفاق هذا الشهر';

  @override
  String get reportsGlassSpendingSubtitle => 'حسب الميزانية';

  @override
  String get reportsGlassWarrantiesTitle => 'ضمانات تنتهي قريبًا';

  @override
  String reportsGlassWarrantyUntil(String date) {
    return 'حتى $date';
  }

  @override
  String get reportsGlassPrintTitle => 'اطبع أو شارك';

  @override
  String get reportsGlassPrintSubtitle =>
      'للتأمين أو الانتقال أو تسمية الصناديق';

  @override
  String get reportsInsuranceAllLocations => 'كل المواقع';

  @override
  String get reportsInsuranceAllTags => 'كل العلامات';

  @override
  String get reportsInsuranceNoLocations => 'لا توجد مواقع بعد';

  @override
  String get reportsInsuranceNoTags => 'لا توجد علامات بعد';

  @override
  String get reportsInsuranceFiltersError => 'تعذّر تحميل خيارات التصفية.';

  @override
  String get reportsLabelRows => 'الصفوف';

  @override
  String get reportsLabelPageSetup => 'إعداد الصفحة';

  @override
  String get reportsLabelSheetWidth => 'عرض الورقة (مم)';

  @override
  String get reportsLabelSheetHeight => 'ارتفاع الورقة (مم)';

  @override
  String get reportsLabelTopMargin => 'الهامش العلوي/السفلي (مم)';

  @override
  String get reportsLabelSideMargin => 'الهوامش الجانبية (مم)';

  @override
  String get reportsLabelStartPosition => 'البدء من الملصق';

  @override
  String get reportsLabelStartPositionHint =>
      'تخطَّ الملصقات المستخدمة مسبقًا في الورقة الأولى.';

  @override
  String reportsLabelLayoutInvalid(int min) {
    return 'الملصقات لا تتسع: يحتاج كل ملصق إلى $min مم على الأقل. تحقق من الصفوف والأعمدة والهوامش وموضع البدء.';
  }

  @override
  String reportsLabelCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملصق',
      many: '$count ملصقًا',
      few: '$count ملصقات',
      two: 'ملصقان',
      one: 'ملصق واحد',
      zero: 'لا ملصقات',
    );
    return '$_temp0';
  }

  @override
  String reportsLabelPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحة',
      many: '$count صفحة',
      few: '$count صفحات',
      two: 'صفحتان',
      one: 'صفحة واحدة',
      zero: 'لا صفحات',
    );
    return '$_temp0';
  }

  @override
  String get reportsErrorForbidden => 'ليست لديك صلاحية لتصدير التقارير.';

  @override
  String get reportsErrorGeneric => 'تعذّر إنشاء الملف. حاول مرة أخرى.';

  @override
  String reportsCachedCopyShared(String date) {
    return 'تعذّر الوصول إلى الخادم، لذا تمت مشاركة النسخة المحفوظة في $date.';
  }

  @override
  String get tagsSearchHint => 'ابحث في العلامات';

  @override
  String tagsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get tagsEmptyTitle => 'لا توجد علامات بعد';

  @override
  String get tagsEmptySubtitle =>
      'تجمع العلامات العناصر عبر المواقع، مثل «قابل للكسر» أو «تحت الضمان».';

  @override
  String get tagsCreateFirst => 'أنشئ أول علامة';

  @override
  String tagsNoMatches(String query) {
    return 'لا توجد علامات تطابق «$query»';
  }

  @override
  String get tagsFieldName => 'الاسم';

  @override
  String get tagsFieldNameRequired => 'أدخل اسم العلامة';

  @override
  String get tagsFieldDescription => 'الوصف (اختياري)';

  @override
  String get tagsFieldColor => 'اللون';

  @override
  String get tagsColorCustom => 'لون مخصص';

  @override
  String tagsColorOption(String color) {
    return 'اللون $color';
  }

  @override
  String get tagsCreateAction => 'إنشاء علامة';

  @override
  String get tagsSaveFailed => 'تعذّر حفظ العلامة. أعد المحاولة.';

  @override
  String get tagsDeleteFailed => 'تعذّر حذف العلامة. أعد المحاولة.';

  @override
  String get tagsActionForbidden => 'ليست لديك صلاحية لتعديل العلامات.';

  @override
  String get tagsActionOffline => 'أنت غير متصل. اتصل بالإنترنت وأعد المحاولة.';

  @override
  String tagsDeleteTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String tagsDeleteDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ستُزال من $count عنصر.',
      many: 'ستُزال من $count عنصرًا.',
      few: 'ستُزال من $count عناصر.',
      two: 'ستُزال من عنصرين.',
      one: 'ستُزال من عنصر واحد.',
      zero: 'لا توجد عناصر تستخدم هذه العلامة.',
    );
    return '$_temp0 تبقى العناصر نفسها كما هي.';
  }

  @override
  String get tagsDeleteKeep => 'الإبقاء على العلامة';

  @override
  String tagsDeleted(String name) {
    return 'تم حذف العلامة «$name»';
  }

  @override
  String get tagDetailItemsHeader => 'العناصر الموسومة';

  @override
  String get tagDetailEmptyTitle => 'لا توجد عناصر بهذه العلامة';

  @override
  String get tagDetailEmptySubtitle => 'أضف هذه العلامة إلى عنصر لتراه هنا.';

  @override
  String get tagDetailLoadFailed =>
      'تعذّر تحميل هذه العلامة. تحقق من اتصالك وأعد المحاولة.';

  @override
  String get tagDetailNotFound => 'هذه العلامة لم تعد موجودة.';

  @override
  String get tagDetailLoadMore => 'تحميل المزيد من العناصر';

  @override
  String get itemTemplatesDefaultsSection => 'القيم الافتراضية للعناصر';

  @override
  String get itemTemplatesDefaultsHint =>
      'تبدأ العناصر الجديدة المنشأة من هذا القالب بهذه القيم.';

  @override
  String get itemTemplatesItemName => 'اسم العنصر';

  @override
  String get itemTemplatesItemNameHelper => 'اتركه فارغًا لاستخدام اسم القالب.';

  @override
  String get itemTemplatesItemNameRequired => 'اسم العنصر مطلوب.';

  @override
  String get itemTemplatesItemDescription => 'وصف العنصر';

  @override
  String get itemTemplatesQuantity => 'الكمية';

  @override
  String get itemTemplatesQuantityInvalid =>
      'أدخل عددًا صحيحًا يساوي 1 أو أكثر.';

  @override
  String get itemTemplatesLocation => 'الموقع';

  @override
  String get itemTemplatesNoLocation => 'بلا موقع';

  @override
  String get itemTemplatesLocationRequired => 'اختر مكان العنصر.';

  @override
  String get itemTemplatesClearLocation => 'مسح الموقع';

  @override
  String get itemTemplatesTags => 'الوسوم';

  @override
  String get itemTemplatesNoTags => 'بلا وسوم';

  @override
  String get itemTemplatesManufacturer => 'الشركة المصنّعة';

  @override
  String get itemTemplatesModelNumber => 'رقم الطراز';

  @override
  String get itemTemplatesInsured => 'مؤمَّن عليه';

  @override
  String get itemTemplatesLifetimeWarranty => 'ضمان مدى الحياة';

  @override
  String get itemTemplatesWarrantyDetails => 'تفاصيل الضمان';

  @override
  String get itemTemplatesNotes => 'ملاحظات';

  @override
  String get itemTemplatesCustomFields => 'حقول مخصصة';

  @override
  String get itemTemplatesYes => 'نعم';

  @override
  String get itemTemplatesNo => 'لا';

  @override
  String itemTemplatesCreatedOn(String date) {
    return 'أُنشئ في $date';
  }

  @override
  String itemTemplatesUpdatedOn(String date) {
    return 'حُدّث في $date';
  }

  @override
  String get itemTemplatesNotFoundTitle => 'القالب غير موجود';

  @override
  String get itemTemplatesNotFoundBody => 'ربما حُذف من جهاز آخر.';

  @override
  String get itemTemplatesBackToList => 'العودة إلى القوالب';

  @override
  String get itemTemplatesDetailLoadError => 'تعذّر تحميل هذا القالب.';

  @override
  String get itemTemplatesCreateItemTitle => 'إنشاء عنصر من قالب';

  @override
  String itemTemplatesCreateItemBody(String name) {
    return 'القيم مأخوذة من «$name». غيّر ما تريد قبل إنشاء العنصر.';
  }

  @override
  String itemTemplatesMoreActions(String name) {
    return 'مزيد من الإجراءات لـ $name';
  }

  @override
  String get wardrobeAiStatusPending => 'قيد الانتظار';

  @override
  String get wardrobeAiStatusAccepted => 'مقبول';

  @override
  String get wardrobeAiStatusRejected => 'مرفوض';

  @override
  String get wardrobeAiStatusSuppressed => 'مخفي';

  @override
  String get wardrobeAiStatusFailed => 'فشل';

  @override
  String get wardrobeAiStatusRunning => 'قيد التشغيل';

  @override
  String get wardrobeAiStatusSucceeded => 'اكتمل';

  @override
  String get wardrobeAiStatusUnavailable => 'المزوّد غير متاح';

  @override
  String get wardrobeAiBatchKindPhoto => 'تحليل الصورة';

  @override
  String get wardrobeAiBatchKindLabel => 'ملصق العناية';

  @override
  String get wardrobeAiBatchKindReceipt => 'إيصال';

  @override
  String get wardrobeAiSourceOcr => 'التعرّف على النص';

  @override
  String get wardrobeAiSourceClassify => 'التصنيف';

  @override
  String get wardrobeAiSourceColour => 'اكتشاف اللون';

  @override
  String get wardrobeAiSourceMaterial => 'اكتشاف الخامة';

  @override
  String get wardrobeAiSourceGenerated => 'مُولَّد بالذكاء الاصطناعي';

  @override
  String get wardrobeAiErrorPolicyDenied => 'رفض المزوّد الطلب';

  @override
  String get wardrobeAiErrorInvalidApiKey => 'تم رفض مفتاح API';

  @override
  String get wardrobeAiErrorModelUnavailable => 'النموذج المحدد غير متاح';

  @override
  String get wardrobeAiErrorProviderUnavailable => 'تعذّر الوصول إلى المزوّد';

  @override
  String get wardrobeAiErrorUnknown => 'خطأ غير معروف';

  @override
  String get wardrobeAiSuggestionWaiting => 'بانتظار مزوّد الذكاء الاصطناعي';

  @override
  String wardrobeAiProposalConfidence(String percent) {
    return 'الثقة $percent';
  }

  @override
  String get wardrobeAiActionFailed => 'تعذّر حفظ قرارك. حاول مرة أخرى.';

  @override
  String get wardrobeAiActionConflict =>
      'تم اتخاذ قرار بشأن هذا بالفعل. تم تحديث القائمة.';

  @override
  String get wardrobeAiSuggestionAcceptedToast => 'تم قبول الاقتراح';

  @override
  String get wardrobeAiSuggestionRejectedToast => 'تم تجاهل الاقتراح';

  @override
  String get wardrobeAiProposalAcceptedToast => 'تم التطبيق على القطعة';

  @override
  String get wardrobeAiProposalRejectedToast => 'تم رفض المقترح';

  @override
  String get wardrobeAiProposalRestoredToast => 'تمت استعادة المقترح';

  @override
  String get wardrobeAiConsentProviderFallback =>
      'مزوّد الذكاء الاصطناعي الذي قمت بإعداده';

  @override
  String get wardrobeAiSuggestionDetailsEmpty => 'لا توجد تفاصيل بعد.';

  @override
  String wardrobeAiAuditDurationMs(String duration) {
    return '$duration مللي ثانية';
  }

  @override
  String wardrobeAiAuditBatchSummary(String accepted, String total) {
    return 'تم قبول $accepted من $total';
  }

  @override
  String get wardrobeAiSettingsOwnerOnly =>
      'يمكن لمالك المجموعة فقط تغيير إعدادات الذكاء الاصطناعي.';

  @override
  String get wardrobeAiSettingsModelRequired => 'أدخل نموذجًا لتفعيل المزوّد';

  @override
  String get wardrobeAiSettingsBaseUrlInvalid =>
      'أدخل عنوان http(s) صالحًا بدون استعلام أو بيانات اعتماد';

  @override
  String get wardrobeAiSettingsClearKeyConfirmTitle => 'إزالة مفتاح API؟';

  @override
  String get wardrobeAiSettingsClearKeyConfirmBody =>
      'سيتم إيقاف مزوّد الذكاء الاصطناعي والاقتراحات حتى تحفظ مفتاحًا جديدًا.';

  @override
  String get wardrobeAiSettingsClearKeyAction => 'إزالة';

  @override
  String get wardrobeAiSettingsKeyCleared => 'تمت إزالة مفتاح API';

  @override
  String get wardrobeAiSettingsFlagError =>
      'تعذّر تغيير هذا الإعداد. حاول مرة أخرى.';

  @override
  String get wardrobeAiSettingsInvalidInput =>
      'تم رفض بعض الإعدادات. تحقق من العنوان والنموذج والمهلة.';

  @override
  String get wardrobeAiTestRequestError =>
      'تعذّر إجراء اختبار الاتصال. حاول مرة أخرى.';

  @override
  String get wardrobeAiTestUseModelHint => 'اضغط على نموذج لاستخدامه';

  @override
  String get wardrobeAiTestSelectedModelMissing =>
      'النموذج الذي أدخلته لا يقدمه هذا المزوّد.';

  @override
  String get wardrobeAiTestSaveHint => 'احفظ إعداداتك للاحتفاظ بهذه النتيجة.';

  @override
  String get wardrobeImportSourcePasteDesc => 'الصق وصف منتج أو نص إعلان';

  @override
  String get wardrobeImportSourceBarcodeDesc =>
      'امسح الباركود الموجود على الملصق أو اكتبه';

  @override
  String get wardrobeImportSourceUrlDesc => 'قراءة التفاصيل من صفحة المنتج';

  @override
  String get wardrobeImportSourceSpreadsheetDesc =>
      'استيراد عدة قطع دفعة واحدة من ملف CSV';

  @override
  String get wardrobeImportUrlInvalid =>
      'أدخل عنوان ويب كاملًا يبدأ بـ http:// أو https://';

  @override
  String get wardrobeImportSourceUnavailable =>
      'مصدر الاستيراد هذا غير متاح على هذا الخادم.';

  @override
  String get wardrobeImportNetworkError =>
      'لا يوجد اتصال. تحقق من الإنترنت وحاول مرة أخرى.';

  @override
  String get wardrobeImportSelectAtLeastOne =>
      'اختر حقلًا واحدًا على الأقل للاستيراد';

  @override
  String get wardrobeImportPreviewHint =>
      'ألغِ تحديد ما لا تريده. يمكنك مراجعة القطعة قبل حفظها.';

  @override
  String get wardrobeImportFieldBrand => 'العلامة التجارية';

  @override
  String get wardrobeImportFieldSubcategory => 'الفئة الفرعية';

  @override
  String get wardrobeImportFieldMaterial => 'الخامة';

  @override
  String get wardrobeImportFieldEan => 'EAN / الباركود';

  @override
  String get wardrobeImportFieldSku => 'SKU / رقم الصنف';

  @override
  String wardrobeImportSpreadsheetColumnLetter(String letter) {
    return 'العمود $letter';
  }

  @override
  String wardrobeImportSpreadsheetColumnSample(String value) {
    return 'مثال: $value';
  }

  @override
  String wardrobeImportSpreadsheetRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف للاستيراد',
      many: '$count صفًا للاستيراد',
      few: '$count صفوف للاستيراد',
      two: 'صفان للاستيراد',
      one: 'صف واحد للاستيراد',
      zero: 'لا توجد صفوف للاستيراد',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSpreadsheetMappingHint =>
      'اربط كل عمود بحقل في خزانة الملابس. يتم تجاهل الأعمدة المعيّنة على تخطٍّ. يتم حفظ الاستيراد فورًا.';

  @override
  String get wardrobeImportSpreadsheetNameRequired =>
      'اربط عمودًا واحدًا بحقل الاسم. كل قطعة تحتاج إلى اسم.';

  @override
  String get wardrobeImportSpreadsheetImportAction => 'استيراد القطع';

  @override
  String wardrobeImportSpreadsheetSkippedRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تخطي $count صف',
      many: 'تم تخطي $count صفًا',
      few: 'تم تخطي $count صفوف',
      two: 'تم تخطي صفين',
      one: 'تم تخطي صف واحد',
      zero: 'لم يتم تخطي أي صف',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSpreadsheetReadError =>
      'تعذّرت قراءة هذا الملف. اختر ملف CSV أو TSV يحتوي على صفوف بيانات.';

  @override
  String get wardrobeImportSpreadsheetTooManyRows =>
      'يحتوي هذا الملف على أكثر من 5000 صف. قسّمه إلى ملفات أصغر.';

  @override
  String get wardrobeImportImportMore => 'استيراد المزيد';

  @override
  String get wardrobeExportCsvPreparing => 'جارٍ تجهيز التصدير…';

  @override
  String wardrobeExportCsvSaved(String path) {
    return 'تم حفظ التصدير في $path';
  }

  @override
  String get wardrobeExportCsvSaveDialogTitle => 'حفظ تصدير خزانة الملابس';

  @override
  String wardrobeShareExpiresOn(String date) {
    return 'تنتهي في $date';
  }

  @override
  String wardrobeShareExpiredOn(String date) {
    return 'انتهت في $date';
  }

  @override
  String wardrobeShareRevokedOn(String date) {
    return 'أُلغيت في $date';
  }

  @override
  String wardrobeShareCreatedOn(String date) {
    return 'أُنشئت في $date';
  }

  @override
  String get wardrobeShareNeverExpires => 'لا تنتهي صلاحيتها';

  @override
  String get wardrobeShareRevokedToast => 'تم إلغاء الرابط';

  @override
  String get wardrobeShareRevokeError =>
      'تعذّر إلغاء هذا الرابط. حاول مرة أخرى.';

  @override
  String get wardrobeShareShareLinkAction => 'مشاركة الرابط';

  @override
  String get wardrobeSharesEmptyHint =>
      'للمشاركة، حدّد قطعًا في خزانة ملابسك ثم اضغط على مشاركة.';

  @override
  String get wardrobeShareExpiryLabel => 'انتهاء صلاحية الرابط';

  @override
  String wardrobeShareExpiresEndOfDay(String date) {
    return 'في نهاية $date';
  }

  @override
  String get wardrobeShareClearExpiry => 'إزالة تاريخ الانتهاء';

  @override
  String get wardrobeShareWhatIsShared =>
      'يمكن لأي شخص لديه الرابط رؤية اسم كل قطعة وفئتها وألوانها ومقاسها والصور غير الخاصة. تبقى تفاصيل الشراء وإعادة البيع والإعارة مخفية.';

  @override
  String get wardrobeShareShowDescription => 'إظهار الوصف';

  @override
  String wardrobeShareItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة',
      many: '$count قطعة',
      few: '$count قطع',
      two: 'قطعتان',
      one: 'قطعة واحدة',
      zero: 'لا قطع',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeOwnerOnlyTitle => 'يمكن لمالك المجموعة فقط فتح هذا.';

  @override
  String get wardrobeShareLinkReadyTitle => 'الرابط جاهز';

  @override
  String wardrobeShareLinkReadyBody(String label) {
    return 'أرسل هذا الرابط إلى $label. يمكنك إلغاؤه في أي وقت من الروابط المشتركة.';
  }

  @override
  String wardrobeShareMoreActions(String label) {
    return 'إجراءات أخرى لـ $label';
  }

  @override
  String get wardrobeShareRecipientHint => 'لمن هذا الرابط؟ مثال: أمي';

  @override
  String wardrobeSharedViewerAvailableUntil(String date) {
    return 'متاحة حتى $date';
  }

  @override
  String get wardrobeSharedViewerSeasons => 'المواسم';

  @override
  String get wardrobeSharedViewerOccasions => 'المناسبات';

  @override
  String get wardrobeSharedViewerStyle => 'الأسلوب';

  @override
  String get wardrobeSharedViewerMaterials => 'الخامات';

  @override
  String get wardrobeSharedViewerColors => 'الألوان';

  @override
  String wardrobeSharedViewerPhotoLabel(String name) {
    return 'صورة $name';
  }

  @override
  String get wardrobeHomeLoadingItems => 'جارٍ تحميل خزانة ملابسك…';

  @override
  String get wardrobeHomeSearchHint =>
      'ابحث بالاسم أو العلامة التجارية أو الملاحظات';

  @override
  String get wardrobeHomeSortTooltip => 'ترتيب القطع';

  @override
  String get wardrobeHomeSortNameAsc => 'الاسم (أ–ي)';

  @override
  String get wardrobeHomeSortNameDesc => 'الاسم (ي–أ)';

  @override
  String get wardrobeHomeSortType => 'النوع';

  @override
  String get wardrobeHomeSortNewest => 'المضافة مؤخرًا';

  @override
  String wardrobeHomeAppliedView(String name) {
    return 'العرض المحفوظ: $name';
  }

  @override
  String wardrobeHomeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة',
      many: '$count قطعة',
      few: '$count قطع',
      two: 'قطعتان',
      one: 'قطعة واحدة',
      zero: 'لا توجد قطع بعد',
    );
    return '$_temp0';
  }

  @override
  String wardrobeHomeUnknownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة تحتاج إلى مكان',
      many: '$count قطعة تحتاج إلى مكان',
      few: '$count قطع تحتاج إلى مكان',
      two: 'قطعتان تحتاجان إلى مكان',
      one: 'قطعة واحدة تحتاج إلى مكان',
      zero: 'لا توجد قطع تحتاج إلى مكان',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeHomeUnknownChecking => 'جارٍ التحقق من أماكن قطعك…';

  @override
  String get wardrobeHomeUnknownAllPlacedTitle => 'لكل قطعة مكانها';

  @override
  String get wardrobeHomeUnknownAllPlacedBody =>
      'لا توجد قطع بانتظار مكان حاليًا.';

  @override
  String get wardrobeHomeLoadMoreError => 'تعذّر تحميل المزيد من النتائج';

  @override
  String wardrobeHomePieces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة',
      many: '$count قطعة',
      few: '$count قطع',
      two: 'قطعتان',
      one: 'قطعة واحدة',
      zero: 'لا توجد قطع',
    );
    return '$_temp0';
  }

  @override
  String wardrobeHomeOutfits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إطلالة',
      many: '$count إطلالة',
      few: '$count إطلالات',
      two: 'إطلالتان',
      one: 'إطلالة واحدة',
      zero: 'لا توجد إطلالات',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeHomeClothesTab => 'الملابس';

  @override
  String get wardrobeHomeOutfitsTab => 'الإطلالات';

  @override
  String get wardrobeHomeTodaysOutfit => 'إطلالة اليوم';

  @override
  String get wardrobeHomeWearThis => 'سأرتدي هذه';

  @override
  String get wardrobeHomeWearThisDone => 'سُجّلت كملابس اليوم';

  @override
  String get wardrobeHomeOutfitWornToday => 'ارتُديت اليوم';

  @override
  String wardrobeHomeWornTimes(int count) {
    return 'ارتُدي $count×';
  }

  @override
  String get wardrobeHomeAddClothing => 'إضافة ملابس';

  @override
  String get wardrobeHomeAiStylist => 'منسّق الأزياء الذكي';

  @override
  String get wardrobeHomeAllOutfits => 'كل الإطلالات';

  @override
  String get wardrobeSavedViewUpdateError => 'تعذّر تحديث هذا العرض المحفوظ';

  @override
  String get wardrobeSavedViewPinError => 'تعذّر تغيير التثبيت';

  @override
  String get wardrobeSavedViewPinLimitError =>
      'يمكنك تثبيت 4 عروض كحد أقصى. ألغِ تثبيت أحدها أولًا.';

  @override
  String get wardrobeSavedViewInvalidFilterError =>
      'يستخدم هذا العرض المحفوظ عامل تصفية لم يعد مدعومًا. احذفه واحفظه من جديد.';

  @override
  String get wardrobeSavedViewNotFoundError =>
      'لم يعد هذا العرض المحفوظ موجودًا.';

  @override
  String get wardrobeCareSearchClearAction => 'مسح عوامل التصفية';

  @override
  String get wardrobeCareSearchIdleHint =>
      'اختر تعليمة عناية واحدة أو أكثر، ثم اضغط على بحث.';

  @override
  String get wardrobeTodayCameraError => 'تعذّر فتح الكاميرا';

  @override
  String get wardrobeDashboardWidgetOpenTooltip => 'فتح خزانة الملابس';

  @override
  String get wardrobeDashboardWidgetUnknownItem => 'قطعة بلا اسم';

  @override
  String get wardrobeLookOccasionAny => 'أي مناسبة';

  @override
  String get wardrobeLookOccasionCasual => 'كاجوال';

  @override
  String get wardrobeLookOccasionWork => 'العمل';

  @override
  String get wardrobeLookOccasionFormal => 'رسمي';

  @override
  String get wardrobeLookOccasionAthletic => 'رياضة';

  @override
  String get wardrobeLookOccasionLoungewear => 'استرخاء في المنزل';

  @override
  String get wardrobeLookOccasionOutdoor => 'في الهواء الطلق';

  @override
  String get wardrobeLookOccasionWedding => 'زفاف';

  @override
  String get wardrobeLookOccasionFuneral => 'عزاء';

  @override
  String get wardrobeLookOccasionDate => 'موعد عاطفي';

  @override
  String get wardrobeLookOccasionParty => 'حفلة';

  @override
  String get wardrobeLookOccasionTravel => 'سفر';

  @override
  String get wardrobeLookSeasonAllSeason => 'كل المواسم';

  @override
  String get wardrobeLookSeasonSpring => 'الربيع';

  @override
  String get wardrobeLookSeasonSummer => 'الصيف';

  @override
  String get wardrobeLookSeasonAutumn => 'الخريف';

  @override
  String get wardrobeLookSeasonWinter => 'الشتاء';

  @override
  String get wardrobeLookWeatherAny => 'أي طقس';

  @override
  String get wardrobeLookWeatherHot => 'حار';

  @override
  String get wardrobeLookWeatherWarm => 'دافئ';

  @override
  String get wardrobeLookWeatherMild => 'معتدل';

  @override
  String get wardrobeLookWeatherCool => 'منعش';

  @override
  String get wardrobeLookWeatherCold => 'بارد';

  @override
  String get wardrobeLookWeatherRainy => 'ممطر';

  @override
  String get wardrobeLookWeatherSnowy => 'مثلج';

  @override
  String get wardrobeLookDressCodeNone => 'بلا قواعد لباس';

  @override
  String get wardrobeLookDressCodeBusiness => 'رسمي للعمل';

  @override
  String get wardrobeLookDressCodeBusinessCasual => 'عمل غير رسمي';

  @override
  String get wardrobeLookDressCodeSmartCasual => 'أنيق غير رسمي';

  @override
  String get wardrobeLookDressCodeCasual => 'كاجوال';

  @override
  String get wardrobeLookDressCodeBlackTie => 'رسمي جدًا';

  @override
  String get wardrobeLookDressCodeCocktail => 'كوكتيل';

  @override
  String get wardrobeLookDressCodeCostume => 'تنكري';

  @override
  String get wardrobeLookDressCodeActivewear => 'ملابس رياضية';

  @override
  String get wardrobeLookRoleTop => 'قطعة علوية';

  @override
  String get wardrobeLookRoleBottom => 'قطعة سفلية';

  @override
  String get wardrobeLookRoleOuterwear => 'ملابس خارجية';

  @override
  String get wardrobeLookRoleFootwear => 'أحذية';

  @override
  String get wardrobeLookRoleAccessory => 'إكسسوار';

  @override
  String get wardrobeLookRoleOnesie => 'قطعة واحدة';

  @override
  String get wardrobeLookRoleOther => 'أخرى';

  @override
  String get wardrobeRuleKindExcludes => 'لا تُلبس معًا أبدًا';

  @override
  String get wardrobeRuleKindRequires => 'تُلبس دائمًا مع';

  @override
  String get wardrobeRuleKindClashesWith => 'ألوان متعارضة';

  @override
  String get wardrobeRuleKindRestrictedTo => 'مقيد بـ';

  @override
  String get wardrobeRuleKindHelpExcludes =>
      'ينبّه عند وجود القطعتين في الإطلالة نفسها.';

  @override
  String get wardrobeRuleKindHelpRequires =>
      'ينبّه عند وجود القطعة الأولى في الإطلالة دون الثانية.';

  @override
  String get wardrobeRuleKindHelpClashesWith =>
      'ينبّه عند الجمع بين هذين اللونين في إطلالة.';

  @override
  String get wardrobeRuleKindHelpRestrictedTo =>
      'تنبّه إلى الإطلالة التي تستخدم هذه القطعة أو هذه الفئة في أي مناسبة أخرى.';

  @override
  String get wardrobeRuleOccasionsLabel => 'المناسبات المسموح بها';

  @override
  String get wardrobeRuleDimensionItem => 'قطعة';

  @override
  String get wardrobeRuleDimensionCategory => 'الفئة';

  @override
  String get wardrobeRuleDimensionSubcategory => 'الفئة الفرعية';

  @override
  String get wardrobeRuleDimensionColour => 'اللون';

  @override
  String get wardrobeRuleDimensionSeason => 'الموسم';

  @override
  String get wardrobeRuleDimensionFormality => 'درجة الرسمية';

  @override
  String get wardrobeRuleDimensionCareClass => 'فئة العناية';

  @override
  String get wardrobeRuleDimensionAny => 'أي شيء';

  @override
  String get wardrobeRuleSeverityWarning => 'تنبيهي';

  @override
  String get wardrobeRuleSeverityBlock => 'منع الحفظ';

  @override
  String get wardrobeRuleColourHint => 'اسم اللون، مثل: أحمر';

  @override
  String get wardrobeRuleCategoryHint => 'اسم الفئة، مثل: سترات';

  @override
  String get wardrobeRuleChooseItemAction => 'اختر قطعة';

  @override
  String wardrobeRuleEnableToggle(String reason) {
    return 'القاعدة مفعّلة: $reason';
  }

  @override
  String get wardrobeLendingConditionNotRecorded => 'غير مسجّلة';

  @override
  String get wardrobeLendingDueToday => 'مستحق اليوم';

  @override
  String get wardrobeLendingReturnTitle => 'تأكيد الإرجاع؟';

  @override
  String get wardrobeLendingReturnBody =>
      'ستعود القطعة إلى خزانتك كقطعة تملكها.';

  @override
  String get wardrobeBorrowingReturnBody => 'ستُزال من قائمة القطع المستعارة.';

  @override
  String get wardrobeLendingReturnNotesLabel => 'ملاحظات الإرجاع';

  @override
  String get wardrobeLendingEmptyHint => 'لإعارة قطعة، افتحها واختر «إعارة».';

  @override
  String wardrobeLendingDepositValue(String amount) {
    return 'التأمين: $amount';
  }

  @override
  String get wardrobePlanningUnknownItem => 'قطعة غير معروفة';

  @override
  String wardrobePlanningActionsFor(String name) {
    return 'إجراءات لـ $name';
  }

  @override
  String get wardrobePlanningUndoAction => 'تراجع';

  @override
  String get wardrobePlanningOpenAction => 'فتح';

  @override
  String get wardrobeLookNotFoundTitle => 'هذه الإطلالة لم تعد موجودة';

  @override
  String get wardrobeLookBackToLooksAction => 'العودة إلى الإطلالات';

  @override
  String get wardrobeLookSaveAnywayAction => 'الحفظ على أي حال';

  @override
  String get wardrobeLookBlockedBody =>
      'هذا يخالف قاعدة تمنع الحفظ. لا يزال بإمكانك الحفظ.';

  @override
  String get wardrobeLookWarningsTitle => 'تم الحفظ مع تنبيهات من القواعد';

  @override
  String get wardrobeLookItemRequiredLabel => 'قطعة أساسية';

  @override
  String get wardrobeLookItemRequiredHint =>
      'أوقفه للإضافات الاختيارية مثل الوشاح.';

  @override
  String get wardrobeLookItemOptionalBadge => 'اختياري';

  @override
  String get wardrobeLookItemSearchHint => 'ابحث في قطعك';

  @override
  String get wardrobeLookItemPickerNoMatch => 'لا توجد قطع تطابق بحثك';

  @override
  String get wardrobeLookItemSlotHint => 'اختياري، مثل: الطبقة الأولى';

  @override
  String wardrobeLookRatingStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نجمة',
      many: '$count نجمة',
      few: '$count نجوم',
      two: 'نجمتان',
      one: 'نجمة واحدة',
      zero: 'بلا نجوم',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeLookRulesHint =>
      'تنبّهك القواعد عندما تجمع الإطلالة قطعًا لا تتناسب معًا.';

  @override
  String get wardrobeCalendarTodayAction => 'اليوم';

  @override
  String get wardrobeCalendarHint =>
      'اضغط على يوم لتخطيط إطلالة أو لرؤية ما تم ارتداؤه.';

  @override
  String get wardrobeCalendarNoLooksTitle => 'أنشئ إطلالة أولًا';

  @override
  String get wardrobeCalendarNoLooksBody =>
      'تعتمد الخطط على إطلالاتك المحفوظة. أنشئ إطلالة ثم عد لجدولتها.';

  @override
  String get wardrobeCalendarGoToLooksAction => 'الانتقال إلى الإطلالات';

  @override
  String get wardrobeCalendarPlanStatePlanned => 'قادمة';

  @override
  String get wardrobeDetailEnumOther => 'أخرى';

  @override
  String get wardrobeDetailCategoryTops => 'بلوزات وقمصان';

  @override
  String get wardrobeDetailCategoryBottoms => 'بناطيل وتنانير';

  @override
  String get wardrobeDetailCategoryOuterwear => 'ملابس خارجية';

  @override
  String get wardrobeDetailCategoryDress => 'فستان';

  @override
  String get wardrobeDetailCategorySuit => 'بدلة';

  @override
  String get wardrobeDetailCategoryUnderwear => 'ملابس داخلية';

  @override
  String get wardrobeDetailCategoryActivewear => 'ملابس رياضية';

  @override
  String get wardrobeDetailCategorySwimwear => 'ملابس سباحة';

  @override
  String get wardrobeDetailCategoryFootwear => 'أحذية';

  @override
  String get wardrobeDetailCategoryAccessory => 'إكسسوار';

  @override
  String get wardrobeDetailCategoryWatch => 'ساعة';

  @override
  String get wardrobeDetailCategoryBag => 'حقيبة';

  @override
  String get wardrobeDetailCategoryJewelry => 'مجوهرات';

  @override
  String get wardrobeDetailCategoryPerfume => 'عطر';

  @override
  String get wardrobeDetailPatternSolid => 'سادة';

  @override
  String get wardrobeDetailPatternStriped => 'مخطط';

  @override
  String get wardrobeDetailPatternChecked => 'مربعات';

  @override
  String get wardrobeDetailPatternFloral => 'زهري';

  @override
  String get wardrobeDetailPatternGraphic => 'رسومات';

  @override
  String get wardrobeDetailPatternAnimal => 'نقشة حيوانية';

  @override
  String get wardrobeDetailPatternGeometric => 'هندسي';

  @override
  String get wardrobeDetailPatternTextured => 'محبب الملمس';

  @override
  String get wardrobeDetailSizeSystemEu => 'أوروبي (EU)';

  @override
  String get wardrobeDetailSizeSystemUs => 'أمريكي (US)';

  @override
  String get wardrobeDetailSizeSystemUk => 'بريطاني (UK)';

  @override
  String get wardrobeDetailSizeSystemJp => 'ياباني (JP)';

  @override
  String get wardrobeDetailSizeSystemInternational => 'دولي (S/M/L)';

  @override
  String get wardrobeDetailFitSlim => 'ضيق';

  @override
  String get wardrobeDetailFitRegular => 'عادي';

  @override
  String get wardrobeDetailFitRelaxed => 'مريح';

  @override
  String get wardrobeDetailFitOversized => 'واسع جدًا';

  @override
  String get wardrobeDetailFitTailored => 'مفصّل';

  @override
  String get wardrobeDetailUsageDaily => 'يوميًا';

  @override
  String get wardrobeDetailUsageWeekly => 'أسبوعيًا';

  @override
  String get wardrobeDetailUsageMonthly => 'شهريًا';

  @override
  String get wardrobeDetailUsageOccasionally => 'أحيانًا';

  @override
  String get wardrobeDetailUsageRarely => 'نادرًا';

  @override
  String get wardrobeDetailStatusWishlist => 'في قائمة الأمنيات';

  @override
  String get wardrobeDetailStatusOrdered => 'تم الطلب';

  @override
  String get wardrobeDetailStatusOwned => 'مملوك';

  @override
  String get wardrobeDetailStatusInUse => 'قيد الاستخدام';

  @override
  String get wardrobeDetailStatusInLaundry => 'في الغسيل';

  @override
  String get wardrobeDetailStatusAtTailor => 'عند الخياط';

  @override
  String get wardrobeDetailStatusAtDryCleaner => 'في التنظيف الجاف';

  @override
  String get wardrobeDetailStatusInRepair => 'قيد الإصلاح';

  @override
  String get wardrobeDetailStatusLent => 'مُعار';

  @override
  String get wardrobeDetailStatusForSale => 'للبيع';

  @override
  String get wardrobeDetailStatusReserved => 'محجوز';

  @override
  String get wardrobeDetailStatusSold => 'مُباع';

  @override
  String get wardrobeDetailStatusDonated => 'تم التبرع به';

  @override
  String get wardrobeDetailStatusLost => 'مفقود';

  @override
  String get wardrobeDetailStatusDisposed => 'تم التخلص منه';

  @override
  String get wardrobeDetailStatusArchived => 'مؤرشف';

  @override
  String get wardrobeDetailStatusReasonLabel => 'السبب (اختياري)';

  @override
  String get wardrobeDetailStatusNewLabel => 'الحالة الجديدة';

  @override
  String get wardrobeDetailPhotoTypeFront => 'الأمام';

  @override
  String get wardrobeDetailPhotoTypeBack => 'الخلف';

  @override
  String get wardrobeDetailPhotoTypeSide => 'الجانب';

  @override
  String get wardrobeDetailPhotoTypeDetail => 'تفاصيل';

  @override
  String get wardrobeDetailPhotoTypeLabelTag => 'الملصق';

  @override
  String get wardrobeDetailPhotoTypeCare => 'ملصق العناية';

  @override
  String get wardrobeDetailPhotoTypeReceipt => 'الإيصال';

  @override
  String get wardrobeDetailPhotoTypeDamage => 'ضرر';

  @override
  String get wardrobeDetailPhotoTypeWorn => 'أثناء الارتداء';

  @override
  String get wardrobeDetailPhotoSettingsTitle => 'إعدادات الصورة';

  @override
  String get wardrobeDetailPhotoCutoutBadge => 'صورة مقصوصة';

  @override
  String get wardrobeDetailPhotoCutoutDiscardSuccess =>
      'تم تجاهل الصورة المقصوصة';

  @override
  String get wardrobeDetailPhotoCutoutSaveSuccess => 'تم حفظ الصورة المقصوصة';

  @override
  String get wardrobeDetailPhotoOpenActions => 'خيارات الصورة';

  @override
  String get wardrobeDetailReturnStatusNone => 'لا يوجد إرجاع';

  @override
  String get wardrobeDetailReturnStatusRequested => 'تم طلب الإرجاع';

  @override
  String get wardrobeDetailReturnStatusReturned => 'تم الإرجاع';

  @override
  String get wardrobeDetailReturnStatusPartiallyRefunded => 'مسترد جزئيًا';

  @override
  String get wardrobeDetailReturnStatusRefunded => 'مسترد';

  @override
  String get wardrobeDetailPaymentMethodLabel => 'طريقة الدفع';

  @override
  String get wardrobeDetailDiscountLabel => 'الخصم';

  @override
  String get wardrobeDetailTaxLabel => 'الضريبة';

  @override
  String get wardrobeDetailShippingLabel => 'الشحن';

  @override
  String get wardrobeDetailReturnStatusLabel => 'حالة الإرجاع';

  @override
  String get wardrobeDetailRefundLabel => 'المبلغ المسترد';

  @override
  String get wardrobeDetailLongTailFragrance => 'تركيز العطر';

  @override
  String get wardrobeDetailLongTailWatchMovement => 'حركة الساعة';

  @override
  String get wardrobeDetailLongTailBagCapacity => 'السعة (لتر)';

  @override
  String get wardrobeDetailUnknownLocation => 'موقع غير معروف';

  @override
  String get wardrobeDetailMoveSpecialPlaceOption => 'مكان آخر';

  @override
  String get wardrobeDetailMoveSpecialPlaceLabel => 'أين هو؟';

  @override
  String get wardrobeDetailMoveSelectLocation => 'اختر موقعًا';

  @override
  String get wardrobeDetailMoveLocationsLoadError => 'تعذر تحميل المواقع';

  @override
  String get wardrobeDetailMoveNoLocations =>
      'لا توجد مواقع بعد. اختر \"مكان آخر\" بدلًا من ذلك.';

  @override
  String wardrobeDetailWearRateSemantics(int count) {
    return 'تقييم $count من 5';
  }

  @override
  String get wardrobeDetailConditionNew => 'جديد';

  @override
  String get wardrobeDetailConditionNewWithTags => 'جديد مع الملصقات';

  @override
  String get wardrobeDetailConditionLikeNew => 'كالجديد';

  @override
  String get wardrobeDetailConditionExcellent => 'ممتاز';

  @override
  String get wardrobeDetailConditionGood => 'جيد';

  @override
  String get wardrobeDetailConditionFair => 'مقبول';

  @override
  String get wardrobeDetailConditionPoor => 'سيئ';

  @override
  String get wardrobeDetailConditionUnknown => 'غير معروف';

  @override
  String get wardrobeCareValueWashCold => 'غسيل بارد';

  @override
  String get wardrobeCareValueWash30 => '30 °م';

  @override
  String get wardrobeCareValueWash40 => '40 °م';

  @override
  String get wardrobeCareValueWash60 => '60 °م';

  @override
  String get wardrobeCareValueWash95 => '95 °م';

  @override
  String get wardrobeCareValueWashGentle => 'دورة لطيفة';

  @override
  String get wardrobeCareValueWashNormal => 'دورة عادية';

  @override
  String get wardrobeCareValueWashHand => 'غسيل يدوي';

  @override
  String get wardrobeCareValueBleachNone => 'لا تستخدم المبيض';

  @override
  String get wardrobeCareValueBleachAny => 'يسمح بأي مبيض';

  @override
  String get wardrobeCareValueBleachOnly => 'مبيض خالٍ من الكلور فقط';

  @override
  String get wardrobeCareValueDryTumble => 'تجفيف بالمجفف';

  @override
  String get wardrobeCareValueDryNatural => 'تجفيف بالهواء';

  @override
  String get wardrobeCareValueDryBoth => 'بالمجفف أو بالهواء';

  @override
  String get wardrobeCareValueIronNone => 'لا تكوي';

  @override
  String get wardrobeCareValueIronLow => 'كي على حرارة منخفضة';

  @override
  String get wardrobeCareValueIronMedium => 'كي على حرارة متوسطة';

  @override
  String get wardrobeCareValueIronHigh => 'كي على حرارة عالية';

  @override
  String get wardrobeCareValueProfClean => 'تنظيف احترافي';

  @override
  String get wardrobeCareValueProfNone => 'بدون تنظيف احترافي';

  @override
  String get wardrobeDetailRuleKindExcludes => 'يستبعد';

  @override
  String get wardrobeDetailRuleKindRequires => 'يتطلب';

  @override
  String get wardrobeDetailRuleKindClashesWith => 'يتعارض مع';

  @override
  String get wardrobeDetailRuleKindRestrictedTo => 'مقيد بـ';

  @override
  String get wardrobeDetailWearingToday => 'أرتدي هذه القطعة اليوم';

  @override
  String wardrobeDetailSizeValue(String size) {
    return 'المقاس $size';
  }

  @override
  String get wardrobeDetailCleanState => 'نظيفة';

  @override
  String get wardrobeDetailNeedsWashState => 'تحتاج إلى غسل';

  @override
  String get wardrobeDetailWashAction => 'غسل';

  @override
  String get wardrobeDetailMovedToLaundry => 'نُقلت إلى الغسيل';

  @override
  String get wardrobeDetailGiveAwayAction => 'التبرع بها';

  @override
  String get wardrobeDetailGiveAwayTitle => 'هل تريد التبرع بهذه القطعة؟';

  @override
  String get wardrobeDetailGiveAwayBody => 'سيتم تمييزها على أنها متبرَّع بها.';

  @override
  String get wardrobeDetailGaveAway => 'مُيّزت على أنها متبرَّع بها';

  @override
  String get wardrobeDetailFactsSection => 'التفاصيل';

  @override
  String get wardrobeDetailFactWorn => 'مرات الارتداء';

  @override
  String wardrobeDetailFactWornTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة',
      one: 'مرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeDetailFactLastWorn => 'آخر ارتداء';

  @override
  String get wardrobeDetailFactBought => 'تاريخ الشراء';

  @override
  String get wardrobeFormNotSetOption => 'غير محدد';

  @override
  String get wardrobeFormOtherSpecifyLabel => 'يرجى التحديد';

  @override
  String get wardrobeFormOtherSpecifyRequired => 'صف هذا الخيار';

  @override
  String get wardrobeFormCurrencyHint => 'مثل EUR';

  @override
  String get wardrobeFormCurrencyInvalid => 'استخدم رمزًا من 3 أحرف مثل EUR';

  @override
  String get wardrobeFormPriceInvalid => 'أدخل مبلغًا صالحًا';

  @override
  String get wardrobeFormFixErrors => 'تحقق من الحقول المحددة';

  @override
  String get wardrobeFormRemovePurchase => 'إزالة الشراء';

  @override
  String get wardrobeFormPurchaseRemovedNote =>
      'ستُزال تفاصيل الشراء عند الحفظ.';

  @override
  String get wardrobeResaleRelistAction => 'تعيين كمعروض';

  @override
  String get wardrobeResaleRelistSuccess => 'الإعلان نشط الآن';

  @override
  String get wardrobeResaleAlreadyListed => 'لهذه القطعة إعلان بيع بالفعل.';

  @override
  String get wardrobeFormListHint => 'افصل القيم بفواصل';

  @override
  String get wardrobeDedupIntro =>
      'ابحث عن قطع تملكها بالفعل لها الباركود أو رمز المنتج أو رابط المنتج نفسه. اترك الحقول فارغة لاستخدام القيم المحفوظة لهذه القطعة.';

  @override
  String get wardrobeDedupBarcodeLabel => 'الباركود (EAN/UPC)';

  @override
  String get wardrobeDedupProductCodeLabel => 'رمز المنتج (SKU)';

  @override
  String get wardrobeDedupUrlLabel => 'رابط المنتج';

  @override
  String get wardrobeDedupExactBadge => 'تطابق تام';

  @override
  String wardrobeDedupMatchedOn(String keys) {
    return 'تطابق في: $keys';
  }

  @override
  String get wardrobeDedupDismissError => 'تعذر تجاهل هذا التطابق';

  @override
  String get wardrobeDedupOpenItem => 'فتح القطعة';

  @override
  String get wardrobeResaleNotListed => 'لم يتم عرضها للبيع بعد.';

  @override
  String get wardrobeResaleStatusOfferPending => 'عرض قيد الانتظار';

  @override
  String get wardrobeResaleStatusExpired => 'منتهي';

  @override
  String get wardrobeResaleNoPlatform => 'لا توجد منصة بعد (مسودة)';

  @override
  String get wardrobeResaleTitleRequired => 'أدخل عنوانًا';

  @override
  String get wardrobeResalePricePositive => 'أدخل سعرًا أكبر من صفر';

  @override
  String get wardrobeResaleFloorAboveAsking =>
      'لا يمكن أن يكون الحد الأدنى أعلى من السعر المطلوب';

  @override
  String wardrobeResaleReduceTooHigh(String price) {
    return 'أدخل سعرًا أقل من $price';
  }

  @override
  String get wardrobeResaleReduceReasonDefault => 'تخفيض السعر';

  @override
  String get wardrobeResaleConditionLabel => 'الحالة';

  @override
  String get wardrobeResaleConditionNotStated => 'غير محدد';

  @override
  String wardrobeResaleSuggestedPrice(String price) {
    return 'السعر المقترح: $price';
  }

  @override
  String get wardrobeResaleNetProceedsLabel => 'صافي العائد';

  @override
  String get wardrobeResaleProfitLossLabel => 'الربح / الخسارة';

  @override
  String get wardrobeResaleSoldOnLabel => 'تاريخ البيع';

  @override
  String get wardrobeResaleMarketplaceLabel => 'تنسيق المتجر';

  @override
  String get wardrobeResaleLoadError => 'تعذر تحميل إعلان البيع';

  @override
  String get wardrobeResaleActionError => 'تعذر تحديث الإعلان';

  @override
  String get wardrobeResaleCreateSuccess => 'تم إنشاء الإعلان';

  @override
  String get wardrobeResaleReduceSuccess => 'تم تخفيض السعر';

  @override
  String get wardrobeResaleSoldSuccess => 'تم وضع علامة مُباع';

  @override
  String get wardrobeResaleUnmarkSuccess => 'تم التراجع عن البيع';

  @override
  String get wardrobeResaleDelistSuccess => 'تم سحب الإعلان';

  @override
  String get wardrobeResaleDelistConfirmTitle => 'سحب هذا الإعلان؟';

  @override
  String get wardrobeResaleDelistConfirmBody =>
      'يبقى الإعلان في السجل لكنه لن يُعرض للبيع بعد الآن.';

  @override
  String get wardrobeResaleUnmarkConfirmTitle => 'التراجع عن هذا البيع؟';

  @override
  String get wardrobeResaleUnmarkConfirmBody =>
      'تعود القطعة إلى حالة \"للبيع\" ويتم مسح بيانات البيع.';

  @override
  String wardrobeResaleBelowFloorDetail(String net, String floor) {
    return 'الصافي $net أقل من الحد الأدنى $floor.';
  }

  @override
  String get wardrobeAiSuggestionApplyUnavailable =>
      'لا يمكن تطبيق هذا الاقتراح. ربما أُزيلت قطعة يستخدمها.';

  @override
  String get wardrobeImportBarcodeInvalid => 'أدخل من 8 إلى 14 رقمًا';

  @override
  String get wardrobeAiSuggestionDetailsTitle => 'التفاصيل';

  @override
  String wardrobeAiCreatedOn(String date) {
    return 'طُلب في $date';
  }

  @override
  String wardrobePickerAddSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إضافة $count قطعة',
      many: 'إضافة $count قطعة',
      few: 'إضافة $count قطع',
      two: 'إضافة قطعتين',
      one: 'إضافة قطعة واحدة',
      zero: 'إضافة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobePickerItemsEmpty =>
      'لا توجد قطع في خزانتك بعد. أضف قطعًا إلى خزانتك أولًا.';

  @override
  String get wardrobePickerItemsLoadError => 'تعذّر تحميل قطع خزانتك';

  @override
  String get wardrobePickerLooksLoadError => 'تعذّر تحميل الإطلالات';

  @override
  String get wardrobePickerUnnamedLook => 'إطلالة بلا اسم';

  @override
  String get wardrobeReportKeepDescription =>
      'قطع ترتديها كثيرًا وتستحق مكانها.';

  @override
  String get wardrobeReportRepairDescription =>
      'قطع تالفة أو نبّهت إليها قواعد إطلالاتك وتستحق الإصلاح.';

  @override
  String get wardrobeReportSellDescription =>
      'قطع لم ترتدِها منذ أشهر وما زالت لها قيمة عند إعادة البيع.';

  @override
  String get wardrobeReportDonateDescription =>
      'قطع لم ترتدِها منذ أشهر وقيمتها عند إعادة البيع قليلة.';

  @override
  String get wardrobeReportReplaceDescription =>
      'قطع مفضلة ترتديها كثيرًا وبدأ يظهر عليها التلف.';

  @override
  String get wardrobeReportBuyDescription =>
      'نواقص اكتشفتها قواعد إطلالاتك وإطلالاتك.';

  @override
  String get wardrobeReportsCoverageStale =>
      'سُجّل القليل من مرات الارتداء مؤخرًا، لذا قد يكون هذا التقرير غير مكتمل.';

  @override
  String wardrobeReportsDaysOwned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تملكها منذ $count يوم',
      many: 'تملكها منذ $count يومًا',
      few: 'تملكها منذ $count أيام',
      two: 'تملكها منذ يومين',
      one: 'تملكها منذ يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String wardrobeReportsWearCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ارتُديت $count مرة',
      many: 'ارتُديت $count مرة',
      few: 'ارتُديت $count مرات',
      two: 'ارتُديت مرتين',
      one: 'ارتُديت مرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeReportsGapLabel => 'غير موجودة في خزانتك بعد';

  @override
  String get wardrobeStyleProfileRecomputeError => 'تعذّر تحديث ملف أسلوبك';

  @override
  String get wardrobeTripActivitiesLabel => 'الأنشطة';

  @override
  String get wardrobeTripActivitiesHelp =>
      'تُستخدم في «فحص التعبئة»، مثلًا لتذكيرك بالملابس الرسمية.';

  @override
  String get wardrobeTripActivityFormal => 'مناسبة رسمية';

  @override
  String get wardrobeTripActivityBusiness => 'عمل';

  @override
  String get wardrobeTripActivityBeach => 'شاطئ';

  @override
  String get wardrobeTripActivityHiking => 'تنزّه سيرًا';

  @override
  String get wardrobeTripActivitySport => 'رياضة';

  @override
  String get wardrobeTripBackToTrips => 'العودة إلى الرحلات';

  @override
  String get wardrobeTripDateOrderError =>
      'يجب أن يكون تاريخ الانتهاء في يوم البدء أو بعده.';

  @override
  String get wardrobeTripDestinationHint => 'مثال: باريس';

  @override
  String get wardrobeTripDismissFindingError => 'تعذّر تجاهل هذه النصيحة';

  @override
  String wardrobeTripDurationLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripEvaluateWarningsError => 'تعذّر فحص التعبئة';

  @override
  String get wardrobeTripFindingNoShoesTitle => 'لم تُحزم أي أحذية';

  @override
  String get wardrobeTripFindingNoShoesBody =>
      'تتضمن رحلتك مناسبة رسمية لكن قائمة التعبئة لا تحتوي على أحذية.';

  @override
  String get wardrobeTripFindingNoFormalTitle => 'لا توجد إطلالة رسمية';

  @override
  String get wardrobeTripFindingNoFormalBody =>
      'هناك مناسبة رسمية مخطط لها لكن لا توجد قطعة رسمية في قائمة التعبئة.';

  @override
  String get wardrobeTripFindingSimilarTitle => 'قطع متشابهة جدًا';

  @override
  String get wardrobeTripFindingSimilarBody =>
      'قطعتان في قائمة التعبئة من الفئة واللون نفسيهما. قد تكفي واحدة.';

  @override
  String wardrobeTripFindingRuleTitle(String rule) {
    return 'قاعدة إطلالة: $rule';
  }

  @override
  String wardrobeTripFindingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وُجدت $count نصيحة تعبئة',
      many: 'وُجدت $count نصيحة تعبئة',
      few: 'وُجدت $count نصائح تعبئة',
      two: 'وُجدت نصيحتا تعبئة',
      one: 'وُجدت نصيحة تعبئة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripLoadError => 'تعذّر تحميل هذه الرحلة';

  @override
  String wardrobeTripMarkPackedAction(String name) {
    return 'وضع علامة «تم الحزم» على $name';
  }

  @override
  String wardrobeTripMissingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة مفقودة',
      many: '$count قطعة مفقودة',
      few: '$count قطع مفقودة',
      two: 'قطعتان مفقودتان',
      one: 'قطعة واحدة مفقودة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripMoreActions => 'مزيد من إجراءات الرحلة';

  @override
  String get wardrobeTripMoveToPacked => 'تم الحزم';

  @override
  String get wardrobeTripMoveToMissing => 'مفقودة';

  @override
  String get wardrobeTripMoveToReturned => 'أُعيدت';

  @override
  String get wardrobeTripNotFoundTitle => 'الرحلة غير موجودة';

  @override
  String get wardrobeTripNotFoundBody =>
      'حُذفت هذه الرحلة أو أنها تتبع مجموعة أخرى.';

  @override
  String get wardrobeTripPackFromLookNothingAdded =>
      'لا تحتوي هذه الإطلالة على قطع للحزم.';

  @override
  String wardrobeTripPackItemActions(String name) {
    return 'إجراءات $name';
  }

  @override
  String get wardrobeTripPackItemAddError => 'تعذّرت الإضافة إلى قائمة التعبئة';

  @override
  String get wardrobeTripPackItemEmptyBody =>
      'أضف القطع واحدة تلو الأخرى، أو كل قطع إطلالة.';

  @override
  String get wardrobeTripPackItemPickerTitle => 'إضافة إلى قائمة التعبئة';

  @override
  String get wardrobeTripPackItemRemoveAction => 'إزالة من القائمة';

  @override
  String get wardrobeTripPackItemRemoveTitle => 'إزالة من قائمة التعبئة؟';

  @override
  String get wardrobeTripPackItemRemoveBody => 'ستبقى القطعة في خزانتك.';

  @override
  String get wardrobeTripPackItemRemoveError => 'تعذّرت إزالة القطعة';

  @override
  String get wardrobeTripPackItemRemoved => 'أُزيلت من قائمة التعبئة';

  @override
  String get wardrobeTripPackItemUnknown => 'قطعة من الخزانة';

  @override
  String wardrobeTripPackItemsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُضيفت $count قطعة',
      many: 'أُضيفت $count قطعة',
      few: 'أُضيفت $count قطع',
      two: 'أُضيفت قطعتان',
      one: 'أُضيفت قطعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripPackSourceFromLook => 'من إطلالة';

  @override
  String get wardrobeTripPackStateError => 'تعذّر تحديث القطعة';

  @override
  String wardrobeTripPackedProgress(int done, int total) {
    return 'تم حزم $done من $total';
  }

  @override
  String wardrobeTripTimingUpcoming(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بعد $days يوم',
      many: 'بعد $days يومًا',
      few: 'بعد $days أيام',
      two: 'بعد يومين',
      one: 'تبدأ غدًا',
      zero: 'تبدأ اليوم',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripTimingOngoing => 'الرحلة جارية الآن';

  @override
  String get wardrobeTripTimingPast => 'رحلة سابقة';

  @override
  String get wardrobeWishlistAdviceOwnSimilarTitle => 'لديك قطع مشابهة بالفعل';

  @override
  String wardrobeWishlistAdviceOwnSimilarBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة لديك تطابق هذا العنصر.',
      many: '$count قطعة لديك تطابق هذا العنصر.',
      few: '$count قطع لديك تطابق هذا العنصر.',
      two: 'قطعتان لديك تطابقان هذا العنصر.',
      one: 'قطعة واحدة لديك تطابق هذا العنصر.',
    );
    return '$_temp0 هل تحتاج فعلًا إلى قطعة أخرى؟';
  }

  @override
  String get wardrobeWishlistAdviceColourFewTitle => 'قطع قليلة بهذا اللون';

  @override
  String wardrobeWishlistAdviceColourCountBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'يتناسق هذا اللون مع $count قطعة فقط في خزانتك، لذا قد يصعب تنسيقه.',
      many:
          'يتناسق هذا اللون مع $count قطعة فقط في خزانتك، لذا قد يصعب تنسيقه.',
      few: 'يتناسق هذا اللون مع $count قطع فقط في خزانتك، لذا قد يصعب تنسيقه.',
      two: 'يتناسق هذا اللون مع قطعتين فقط في خزانتك، لذا قد يصعب تنسيقه.',
      one: 'يتناسق هذا اللون مع قطعة واحدة فقط في خزانتك، لذا قد يصعب تنسيقه.',
      zero: 'لا توجد في خزانتك أي قطعة بهذا اللون بعد، لذا قد يصعب تنسيقه.',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeWishlistFulfillNotFound =>
      'لم يعد هذا العنصر موجودًا في قائمة الرغبات.';

  @override
  String get wardrobeWishlistFulfillAlreadyDone =>
      'هذا العنصر محدد بالفعل على أنه تم شراؤه.';

  @override
  String get wardrobeWishlistFulfillInvalidItem => 'اختر قطعة من هذه المجموعة.';

  @override
  String wardrobeReportSlotGapName(String role, String look) {
    return '$role لإطلالة $look';
  }

  @override
  String wardrobeReportReasonKeep(int wears, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: 'ارتُديت $wears مرة',
      many: 'ارتُديت $wears مرة',
      few: 'ارتُديت $wears مرات',
      two: 'ارتُديت مرتين',
      one: 'ارتُديت مرة واحدة',
    );
    return '$_temp0 خلال آخر $days يومًا. قطعة كثيرة الاستخدام.';
  }

  @override
  String wardrobeReportReasonReplace(int wears, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: 'ارتُديت $wears مرة',
      many: 'ارتُديت $wears مرة',
      few: 'ارتُديت $wears مرات',
      two: 'ارتُديت مرتين',
      one: 'ارتُديت مرة واحدة',
    );
    return '$_temp0 خلال آخر $days يومًا رغم التلف. تستحق الاستبدال.';
  }

  @override
  String wardrobeReportReasonDonate(int days) {
    return 'لم تُرتدَ خلال آخر $days يومًا. ما زالت صالحة للاستخدام لكن قيمة إعادة بيعها قليلة.';
  }

  @override
  String wardrobeReportReasonSell(int days) {
    return 'لم تُرتدَ خلال آخر $days يومًا، وما زالت لها قيمة عند إعادة البيع.';
  }

  @override
  String wardrobeReportReasonSellPrice(int days, String price) {
    return 'لم تُرتدَ خلال آخر $days يومًا. يمكنك استرداد نحو $price.';
  }

  @override
  String get wardrobeReportReasonInRepair => 'قيد الإصلاح حاليًا.';

  @override
  String get wardrobeReportReasonDamageNote => 'عليها ملاحظة تلف.';

  @override
  String get wardrobeReportReasonRuleWarning =>
      'إحدى قواعد التنسيق لديك تنبّه على هذه القطعة.';

  @override
  String wardrobeReportReasonCategoryGap(String category) {
    return 'تتطلب إحدى قواعد التنسيق قطعة من فئة $category، وليس لديك أي شيء منها.';
  }

  @override
  String wardrobeReportReasonSlotGap(String role, String look) {
    return 'إطلالة \"$look\" ينقصها: $role.';
  }

  @override
  String get wardrobeWishlistAdviceNoShoesTitle => 'لا توجد أحذية متناسقة';

  @override
  String get wardrobeWishlistAdviceNoShoesBody =>
      'لديك أقل من زوجين من الأحذية بهذه الفئة اللونية. قد تبقى هذه القطعة دون ارتداء.';

  @override
  String get wardrobeWishlistAdviceGapTitle => 'تسدّ نقصًا حقيقيًا';

  @override
  String wardrobeWishlistAdviceGapBody(String color) {
    return 'لا تملك أي قطعة باللون $color بعد.';
  }

  @override
  String get wardrobeWishlistAtTargetPrice =>
      'آخر سعر يساوي سعرك المستهدف أو أقل منه.';

  @override
  String get wardrobeWishlistBackToList => 'العودة إلى قائمة الرغبات';

  @override
  String get wardrobeWishlistColourHint => 'مثال: كحلي';

  @override
  String get wardrobeWishlistCountInvalid =>
      'أدخل عددًا صحيحًا يساوي 0 أو أكثر.';

  @override
  String wardrobeWishlistDeadlineChip(String date) {
    return 'الشراء قبل $date';
  }

  @override
  String get wardrobeWishlistDeadlineClear => 'مسح الموعد النهائي';

  @override
  String get wardrobeWishlistDeadlineNone => 'بلا موعد نهائي';

  @override
  String get wardrobeWishlistExpectedOutfitsHelp =>
      'عدد الإطلالات التي يمكنك تنسيقها بها.';

  @override
  String get wardrobeWishlistFabricHint => 'مثال: صوف 100%';

  @override
  String get wardrobeWishlistFulfillError =>
      'تعذّر وضع علامة «تم الشراء» على هذه القطعة';

  @override
  String get wardrobeWishlistFulfillPickerTitle => 'ما القطعة التي اشتريتها؟';

  @override
  String get wardrobeWishlistFulfillSuccess => 'تم وضع علامة «تم الشراء»';

  @override
  String wardrobeWishlistFulfilledOn(String date) {
    return 'اشتُريت في $date';
  }

  @override
  String get wardrobeWishlistItemLoadError =>
      'تعذّر تحميل عنصر قائمة الرغبات هذا';

  @override
  String get wardrobeWishlistMoreActions => 'مزيد من إجراءات قائمة الرغبات';

  @override
  String get wardrobeWishlistNotFoundTitle => 'عنصر قائمة الرغبات غير موجود';

  @override
  String get wardrobeWishlistNotFoundBody => 'أُزيل أو أنه يتبع مجموعة أخرى.';

  @override
  String get wardrobeWishlistOpenLink => 'فتح صفحة المنتج';

  @override
  String get wardrobeWishlistOpenLinkError => 'تعذّر فتح الرابط';

  @override
  String wardrobeWishlistPriceChartSemantics(int count, String price) {
    return 'مخطط أسعار يضم $count ملاحظة، وآخر سعر $price';
  }

  @override
  String get wardrobeWishlistPriceEventAdded => 'سُجّل السعر';

  @override
  String get wardrobeWishlistPriceEventError => 'تعذّر تسجيل السعر';

  @override
  String get wardrobeWishlistPriceEventSourceHint =>
      'مثال: متجر أو موقع (اختياري)';

  @override
  String get wardrobeWishlistPriceHistoryEmpty => 'لم تُسجّل أي أسعار بعد.';

  @override
  String get wardrobeWishlistPriceInvalid => 'أدخل سعرًا صالحًا، مثال: 49.90';

  @override
  String get wardrobeWishlistPriceSourceManual => 'سُجّل يدويًا';

  @override
  String wardrobeWishlistPriorityChip(String priority) {
    return 'الأولوية: $priority';
  }

  @override
  String get wardrobeWishlistProductHint => 'مثال: معطف ترنش كلاسيكي';

  @override
  String get wardrobeWishlistSizeHint => 'مثال: M أو 40';

  @override
  String wardrobeWishlistTargetPriceChip(String price) {
    return 'السعر المستهدف $price';
  }

  @override
  String get wardrobeWishlistUrlInvalid =>
      'أدخل رابطًا يبدأ بـ http:// أو https://';

  @override
  String get wardrobeWishlistViewBoughtItem => 'عرض القطعة';

  @override
  String wardrobeSharedViewerSharedWith(String label) {
    return 'تمت مشاركتها مع $label';
  }

  @override
  String get aboutLinkError => 'تعذّر فتح الرابط.';

  @override
  String get settingsNoPermission =>
      'ليست لديك صلاحية للقيام بذلك في هذه المجموعة.';

  @override
  String get settingsOwnerRequired => 'لا يمكن القيام بذلك إلا لمالك المجموعة.';

  @override
  String get settingsSystemRoleLocked =>
      'لا يمكن إعادة تسمية الأدوار المدمجة أو حذفها.';

  @override
  String get settingsSystemRoleNameHint => 'لا يمكن تغيير اسم الدور المدمج.';

  @override
  String get settingsRolesSystemHint =>
      'تحتفظ الأدوار المدمجة بأسمائها، لكن يمكنك تغيير ما تسمح به (باستثناء المالك). أنشئ دورًا مخصصًا لأي شيء آخر.';

  @override
  String settingsLogRetryResult(int succeeded, int retried) {
    return 'تم تسليم $succeeded من $retried إشعارات.';
  }

  @override
  String get settingsLogLoadMore => 'تحميل الإدخالات الأقدم';

  @override
  String get settingsTrashEmptyAction => 'إفراغ سلة المحذوفات';

  @override
  String get settingsTrashEmptyTitle => 'إفراغ سلة المحذوفات؟';

  @override
  String get settingsTrashEmptyBody =>
      'سيتم حذف كل العناصر في سلة المحذوفات نهائيًا. لا يمكن التراجع عن ذلك.';

  @override
  String settingsTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حذف $count عنصرًا نهائيًا.',
      few: 'تم حذف $count عناصر نهائيًا.',
      two: 'تم حذف عنصرين نهائيًا.',
      one: 'تم حذف عنصر واحد نهائيًا.',
      zero: 'كانت سلة المحذوفات فارغة بالفعل.',
    );
    return '$_temp0';
  }

  @override
  String get settingsBillingHistoryTitle => 'سجل الفواتير';

  @override
  String get settingsBillingPayment => 'دفعة';

  @override
  String settingsBillingFailed(String date) {
    return '$date · فشلت الدفعة';
  }

  @override
  String get payStoreReceiptInUse => 'هذا الشراء مرتبط بالفعل بحساب Hoomi آخر.';

  @override
  String get payStorePending =>
      'لا يزال الشراء قيد الانتظار. ستتحدث خطتك بمجرد أن يؤكده المتجر.';

  @override
  String get payStoreVerifyLater =>
      'تمت عملية الشراء، لكن الخادم لم يتمكن من تأكيدها بعد. سيحاول Hoomi مرة أخرى عند فتح التطبيق في المرة القادمة.';

  @override
  String get payStoreReceiptInvalid =>
      'لم يتمكن المتجر من تأكيد هذا الشراء. إذا تم خصم المبلغ منك، فتواصل مع الدعم.';

  @override
  String get settingsOfflineError =>
      'أنت غير متصل. اتصل بالإنترنت وحاول مرة أخرى.';

  @override
  String memberYou(String name) {
    return '$name (أنت)';
  }

  @override
  String settingsActionsFor(String name) {
    return 'إجراءات لـ $name';
  }

  @override
  String get memberChangeRole => 'تغيير الدور';

  @override
  String memberChangeRoleTitle(String name) {
    return 'دور $name';
  }

  @override
  String get memberRoleUnknown => 'بلا دور';

  @override
  String get roleSystemOwner => 'المالك';

  @override
  String get roleSystemAdmin => 'مسؤول';

  @override
  String get roleSystemMember => 'عضو';

  @override
  String get roleSystemGuest => 'ضيف';

  @override
  String get membersNoMatches => 'لا يوجد أعضاء يطابقون بحثك.';

  @override
  String get settingsShareLink => 'مشاركة';

  @override
  String get inviteCreatedTitle => 'رابط الدعوة جاهز';

  @override
  String get inviteCreatedBody =>
      'أرسل هذا الرابط إلى الأشخاص الذين تريد دعوتهم. يظهر مرة واحدة فقط، لذا انسخه أو شاركه الآن.';

  @override
  String get invitesListHint =>
      'يظهر الرابط عند إنشائه فقط. هل فقدته؟ احذفه وأنشئ دعوة جديدة.';

  @override
  String get inviteCreateHint =>
      'ينضم الأعضاء الجدد بدور «عضو». يمكنك تغييره لاحقًا من قسم الأعضاء.';

  @override
  String get inviteUsesLabel => 'عدد الأشخاص الذين يمكنهم استخدامه';

  @override
  String get inviteValidForLabel => 'صالح لمدة';

  @override
  String inviteValidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '0 يوم',
    );
    return '$_temp0';
  }

  @override
  String inviteUsesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يتبقى $count استخدام',
      many: 'يتبقى $count استخدامًا',
      few: 'يتبقى $count استخدامات',
      two: 'يتبقى استخدامان',
      one: 'يتبقى استخدام واحد',
      zero: 'لم يتبقَّ أي استخدام',
    );
    return '$_temp0';
  }

  @override
  String get shareCreatedTitle => 'رابط المشاركة جاهز';

  @override
  String get shareCreateScopeHint =>
      'يمكن لأي شخص لديه الرابط تصفح جميع العناصر في هذه المجموعة، دون الأسعار أو التفاصيل الخاصة.';

  @override
  String get shareClearExpiry => 'إزالة تاريخ الانتهاء';

  @override
  String get shareScopeAll => 'المجموعة كاملة';

  @override
  String get shareScopeFiltered => 'عناصر محددة';

  @override
  String get permCategoryItems => 'العناصر';

  @override
  String get permCategoryLocations => 'المواقع';

  @override
  String get permCategoryTags => 'الوسوم';

  @override
  String get permCategoryLabels => 'الملصقات';

  @override
  String get permCategoryFinancial => 'الأسعار والمالية';

  @override
  String get permCategoryAttachments => 'المرفقات';

  @override
  String get permCategoryMaintenance => 'الصيانة';

  @override
  String get permCategoryLending => 'الإعارة';

  @override
  String get permCategoryShares => 'روابط المشاركة';

  @override
  String get permCategoryBackups => 'النسخ الاحتياطية';

  @override
  String get permCategoryUsers => 'الأعضاء';

  @override
  String get permCategoryRoles => 'الأدوار';

  @override
  String get permCategorySettings => 'إعدادات المجموعة';

  @override
  String get permCategoryApiKeys => 'مفاتيح API';

  @override
  String get permCategoryReports => 'التقارير';

  @override
  String get permCategoryNotifications => 'الإشعارات';

  @override
  String get permActionView => 'عرض';

  @override
  String get permActionCreate => 'إنشاء';

  @override
  String get permActionEdit => 'تعديل';

  @override
  String get permActionDelete => 'حذف';

  @override
  String get permActionInvite => 'دعوة';

  @override
  String get permActionRemove => 'إزالة';

  @override
  String get permActionRestore => 'استعادة';

  @override
  String get permActionManage => 'إدارة';

  @override
  String rolePermissionsSelected(int selected, int total) {
    return '$selected من $total';
  }

  @override
  String roleDeleteInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لا يزال $count عضو يحملون هذا الدور. امنحهم دورًا آخر أولًا.',
      many: 'لا يزال $count عضوًا يحملون هذا الدور. امنحهم دورًا آخر أولًا.',
      few: 'لا يزال $count أعضاء يحملون هذا الدور. امنحهم دورًا آخر أولًا.',
      two: 'لا يزال عضوان يحملان هذا الدور. امنحهما دورًا آخر أولًا.',
      one: 'لا يزال عضو واحد يحمل هذا الدور. امنحه دورًا آخر أولًا.',
    );
    return '$_temp0';
  }

  @override
  String get apiKeyAccessInventory => 'الوصول إلى المخزون';

  @override
  String get apiKeyAccessNotifications => 'الوصول إلى الإشعارات';

  @override
  String get apiKeyAccessNone => 'بلا وصول';

  @override
  String get apiKeyAccessRead => 'قراءة فقط';

  @override
  String get apiKeyAccessReadWrite => 'قراءة وكتابة';

  @override
  String get apiKeyExpiryLabel => 'ينتهي بعد';

  @override
  String get apiKeyExpiryNever => 'أبدًا';

  @override
  String get apiKeyExpired => 'منتهي الصلاحية';

  @override
  String notifierDeleteTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String get notifierDeleteBody => 'ستتوقف الإشعارات عن الوصول إلى هذه الوجهة.';

  @override
  String get trashRetentionHint =>
      'تبقى العناصر المحذوفة هنا لفترة، ثم يحذفها الخادم نهائيًا.';

  @override
  String trashDeletedOn(String date) {
    return 'حُذف في $date';
  }

  @override
  String trashPurgesOn(String date) {
    return 'يُحذف نهائيًا في $date';
  }

  @override
  String trashDeleteForeverTitle(String name) {
    return 'حذف «$name» نهائيًا؟';
  }

  @override
  String get trashDeleteForeverBody =>
      'سيُحذف العنصر مع صوره ومستنداته نهائيًا. لا يمكن التراجع عن ذلك.';

  @override
  String get toolsSectionData => 'الاستيراد والتصدير والنسخ الاحتياطي';

  @override
  String get toolsRun => 'تشغيل';

  @override
  String toolsActionResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم. حُدّث $count عنصر.',
      many: 'تم. حُدّث $count عنصرًا.',
      few: 'تم. حُدّثت $count عناصر.',
      two: 'تم. حُدّث عنصران.',
      one: 'تم. حُدّث عنصر واحد.',
      zero: 'تم. لم يكن هناك ما يحتاج إلى تغيير.',
    );
    return '$_temp0';
  }

  @override
  String toolsWipeResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم مسح المخزون. حُذف $count عنصر.',
      many: 'تم مسح المخزون. حُذف $count عنصرًا.',
      few: 'تم مسح المخزون. حُذفت $count عناصر.',
      two: 'تم مسح المخزون. حُذف عنصران.',
      one: 'تم مسح المخزون. حُذف عنصر واحد.',
      zero: 'تم مسح المخزون. لم تكن هناك عناصر.',
    );
    return '$_temp0';
  }

  @override
  String get toolsUtilityEnsureAssetIdsDescription =>
      'يمنح كل عنصر بلا رقم أصل الرقم المتاح التالي.';

  @override
  String get toolsUtilitySetPrimaryPhotosDescription =>
      'يجعل الصورة الأولى صورة رئيسية للعناصر التي لا تملك واحدة.';

  @override
  String get toolsUtilityCreateThumbnailsDescription =>
      'ينشئ الصور المصغّرة الناقصة لتُحمَّل القوائم أسرع.';

  @override
  String get toolsUtilityZeroDatetimesDescription =>
      'يضبط وقت تواريخ الشراء والبيع والضمان على منتصف الليل. يصلح التواريخ التي تظهر بفارق يوم.';

  @override
  String get toolsWipeDialogBody =>
      'ستُحذف جميع عناصر هذه المجموعة مع صورها ومستنداتها نهائيًا. لا يمكن التراجع عن ذلك.';

  @override
  String get toolsWipeAlsoTags => 'احذف جميع الوسوم أيضًا';

  @override
  String get toolsWipeAlsoLocations => 'احذف جميع المواقع أيضًا';

  @override
  String get toolsWipeAlsoMaintenance => 'احذف جميع سجلات الصيانة أيضًا';

  @override
  String get collectionReadOnlyHint =>
      'لا يمكن تغيير هذه الإعدادات إلا للأعضاء المخوّلين بإدارة إعدادات المجموعة.';

  @override
  String get collectionWarrantyDaysHelp =>
      'عدد الأيام قبل انتهاء الضمان التي تتلقى فيها تذكيرًا. 0 = في اليوم نفسه.';

  @override
  String get subscriptionUsageLoadError =>
      'تعذّر تحميل الاستخدام. اسحب للأسفل للمحاولة مجددًا.';

  @override
  String get subscriptionStatusTrial => 'فترة تجريبية';

  @override
  String get subscriptionStatusExpired => 'منتهٍ';

  @override
  String get subscriptionStatusSuspended => 'معلّق';

  @override
  String get subscriptionPaymentOverdue =>
      'لم تكتمل دفعتك الأخيرة. حدّث بيانات الدفع للاحتفاظ بخطتك.';

  @override
  String get subscriptionUsageCollections => 'المجموعات';

  @override
  String get subscriptionUsageStorageMb => 'التخزين (ميغابايت)';

  @override
  String get subscriptionUsageAiCalls => 'طلبات الذكاء الاصطناعي هذا الشهر';

  @override
  String get notificationLogTopicLabel => 'الحدث';

  @override
  String get notificationLogStatusLabel => 'الحالة';

  @override
  String get notificationLogUnknownNotifier => 'مُرسِل محذوف';

  @override
  String get notificationLogNotifier => 'مُرسِل';

  @override
  String itemsImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اكتمل الاستيراد. تم استيراد $count عنصر.',
      one: 'اكتمل الاستيراد. تم استيراد عنصر واحد.',
      zero: 'اكتمل الاستيراد. لم يتم استيراد أي صف.',
    );
    return '$_temp0';
  }

  @override
  String get itemsBulkSetArchived => 'أرشفة أو إلغاء الأرشفة';

  @override
  String get itemsBulkArchivedSwitch => 'مؤرشف';

  @override
  String get itemsDuplicateResetQuantity => 'اجعل كمية النسخة 1';

  @override
  String get itemsLendingAlreadyLent =>
      'هذا العنصر معار بالفعل. حدده كمُعاد أولاً.';

  @override
  String get itemsTabNoPermission =>
      'ليست لديك صلاحية لعرض هذا في هذه المجموعة.';

  @override
  String get tagsNameTaken => 'توجد علامة بهذا الاسم بالفعل. اختر اسماً آخر.';

  @override
  String get tagsNoLongerExists =>
      'هذه العلامة لم تعد موجودة. ربما حُذفت من جهاز آخر.';

  @override
  String get templatesStaleReference =>
      'الموقع المختار أو إحدى العلامات لم يعد موجوداً. اختر غيره وحاول مرة أخرى.';

  @override
  String get authPasskeySignIn => 'تسجيل الدخول بمفتاح مرور';

  @override
  String get authPasskeyFailed =>
      'لم ينجح مفتاح المرور هذا. حاول مرة أخرى أو سجّل الدخول بكلمة المرور.';

  @override
  String get authPasskeyUnavailable =>
      'مفاتيح المرور غير متاحة على هذا الخادم أو الجهاز. سجّل الدخول بكلمة المرور.';

  @override
  String get profilePasskeyAdd => 'إضافة مفتاح مرور';

  @override
  String get profilePasskeyAdded => 'تمت إضافة مفتاح المرور';

  @override
  String get profilePasskeyNone =>
      'سجّل الدخول ببصمة الإصبع أو الوجه أو قفل الشاشة بدلاً من كلمة المرور.';

  @override
  String get profilePasskeyAddFailed =>
      'لم تتم إضافة مفتاح المرور. حاول مرة أخرى.';

  @override
  String get profilePasskeyAlreadyAdded =>
      'يحتوي هذا الجهاز بالفعل على مفتاح مرور لحسابك.';

  @override
  String get recipeCreateReorderIngredientTooltip =>
      'اسحب لإعادة ترتيب المكوّن';

  @override
  String get recipeFormReorderIngredientsFailed =>
      'تعذّرت إعادة ترتيب المكوّنات. حاول مرة أخرى.';

  @override
  String get pantrySuppliesDiscardChangesTitle => 'تجاهل التغييرات؟';

  @override
  String get pantrySuppliesDiscardChangesBody =>
      'ستفقد التغييرات غير المحفوظة على هذا المستلزم.';

  @override
  String get pantrySuppliesDiscardAction => 'تجاهل';

  @override
  String get pantrySuppliesKeepEditing => 'متابعة التعديل';

  @override
  String get scannerOtherCollectionTitle => 'في مجموعة أخرى';

  @override
  String get scannerOtherCollectionBody =>
      'هذا العنصر ليس في المجموعة التي تعرضها. بدّل المجموعة لفتحه.';

  @override
  String get scannerOtherCollectionOpen => 'التبديل والفتح';

  @override
  String get scannerOtherCollectionSwitchFailed =>
      'تعذّر تبديل المجموعة. حاول مرة أخرى.';

  @override
  String get scanModeThings => 'الأشياء';

  @override
  String get scanModeFood => 'الطعام';

  @override
  String get scanLight => 'الضوء';

  @override
  String get scanHintThings => 'وجّه الكاميرا نحو ملصق Hoomi أو رمز شريطي';

  @override
  String get scanHintFood => 'وجّه الكاميرا نحو الرمز الشريطي على العبوة';

  @override
  String get scanHintAuto => 'يتم المسح تلقائيًا، لا حاجة لأي زر.';

  @override
  String get scanTypeInstead => 'اكتب الرمز بدلًا من ذلك';

  @override
  String get scanTypeTitle => 'اكتب الرمز';

  @override
  String get scanTypeBody =>
      'الأرقام الموجودة أسفل الرمز الشريطي، أو الرمز المكتوب على ملصق Hoomi.';

  @override
  String get scanTypePlaceholder => 'مثال: 4006381333931';

  @override
  String get scanBackToCamera => 'العودة إلى الكاميرا';

  @override
  String get scanFoundIt => 'تم العثور عليه';

  @override
  String get scanOpen => 'فتح';

  @override
  String get scanProductRecognised => 'تم التعرّف على المنتج';

  @override
  String get scanProductUnknownTitle => 'لم يتم التعرّف على المنتج';

  @override
  String get scanAddToPantry => 'إضافة إلى المؤن';

  @override
  String get scanNewCode => 'رمز جديد';

  @override
  String get scanNotInHomeTitle => 'هذا غير موجود في منزلك بعد';

  @override
  String scanNotInHomeBody(String code) {
    return 'الرمز $code. أضفه الآن وسيتم العثور عليه في المرة القادمة.';
  }

  @override
  String get scanTryAgain => 'حاول مرة أخرى';

  @override
  String get scanAddAsNew => 'إضافة كعنصر جديد';

  @override
  String scanCodeLabel(String code) {
    return 'الرمز $code';
  }

  @override
  String get scanDeskTitle => 'امسح رمزًا أو ابحث عنه';

  @override
  String get scanDeskSubtitle =>
      'تعمل الكاميرا بشكل أفضل على هاتفك. على الكمبيوتر، اكتب الرمز.';

  @override
  String get scanPhoneTitle => 'امسح باستخدام هاتفك';

  @override
  String get scanPhoneBody =>
      'وجّه كاميرا هاتفك نحو هذا الرمز لفتح الماسح عليه.';

  @override
  String get scanPhoneQrSemantic => 'رمز QR يفتح ماسح Hoomi';

  @override
  String get scanUseThisCamera => 'استخدم كاميرا هذا الكمبيوتر';

  @override
  String get utilitiesContractOverlapError =>
      'تتداخل هذه التواريخ مع عقد آخر لهذا العداد. غيّر التواريخ أو أنهِ العقد الآخر أولاً.';

  @override
  String get floorPlanMarkersRejected =>
      'رفض الخادم مواضع هذه العلامات، لذا لم يُحفظ التغيير.';

  @override
  String get itemTemplatesItemsCreated => 'العناصر المُنشأة';

  @override
  String templatesUsageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'العناصر المُنشأة: $count',
      zero: 'لم يُنشأ منه أي عنصر بعد',
    );
    return '$_temp0';
  }

  @override
  String get foodBrandLabel => 'العلامة التجارية';

  @override
  String get foodPackageSizeLabel => 'حجم العبوة';

  @override
  String get foodPackageSizeHint => 'مثلًا 400 غ';

  @override
  String get foodDetailProductFactsSection => 'معلومات المنتج';

  @override
  String get foodDetailAllergensLabel => 'مسببات الحساسية';

  @override
  String get foodDetailNutriScoreLabel => 'Nutri-Score';

  @override
  String foodDetailNutriScoreSemantics(String grade) {
    return 'Nutri-Score $grade';
  }

  @override
  String get foodDetailNutritionPer100g => 'القيم الغذائية لكل 100 غ/مل';

  @override
  String get foodNutrientEnergy => 'الطاقة';

  @override
  String get foodNutrientFat => 'الدهون';

  @override
  String get foodNutrientSaturatedFat => 'منها دهون مشبعة';

  @override
  String get foodNutrientCarbohydrates => 'الكربوهيدرات';

  @override
  String get foodNutrientSugars => 'منها سكريات';

  @override
  String get foodNutrientFiber => 'الألياف';

  @override
  String get foodNutrientProteins => 'البروتين';

  @override
  String get foodNutrientSalt => 'الملح';

  @override
  String foodNutrientKcal(String value) {
    return '$value سعرة حرارية';
  }

  @override
  String foodNutrientGrams(String value) {
    return '$value غ';
  }

  @override
  String get wardrobeImportPhotosTitle => 'صور من الصفحة';

  @override
  String get wardrobeImportPhotosHint =>
      'تُضاف الصور المحددة إلى القطعة. تصبح الأولى صورة الغلاف.';

  @override
  String wardrobeImportPhotoLabel(int index) {
    return 'الصورة $index';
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
      other: 'تعذر نسخ $countString صور من المتجر.',
      one: 'تعذر نسخ صورة واحدة من المتجر.',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSitesAction => 'المتاجر المدعومة';

  @override
  String get wardrobeImportSitesTitle => 'قواعد الاستيراد من المتاجر';

  @override
  String get wardrobeImportSitesHint =>
      'المتاجر المدمجة تعمل مباشرة. إذا فات الاستيراد الاسم أو السعر أو الصور، أضف قواعد للمتجر — قواعدك لها الأولوية على المدمجة.';

  @override
  String get wardrobeImportSitesBuiltIn => 'مدمج';

  @override
  String get wardrobeImportSitesCustom => 'قواعدك';

  @override
  String get wardrobeImportSitesAdd => 'إضافة متجر';

  @override
  String get wardrobeImportSitesEmpty => 'لا توجد قواعد متاجر بعد.';

  @override
  String get wardrobeImportSitesLoadError => 'تعذر تحميل قواعد المتاجر.';

  @override
  String get wardrobeImportSiteCustomize => 'تخصيص';

  @override
  String get wardrobeImportSiteEditTitle => 'قواعد المتجر';

  @override
  String get wardrobeImportSiteDomain => 'نطاق المتجر';

  @override
  String get wardrobeImportSiteDomainHint => 'مثال: soliver.de';

  @override
  String get wardrobeImportSiteDomainInvalid => 'أدخل نطاقًا مثل shop.com';

  @override
  String get wardrobeImportSiteLabel => 'اسم العرض (اختياري)';

  @override
  String get wardrobeImportSiteSelectorsHint =>
      'محددات CSS في صفحة المنتج، مثل h1.product-name أو meta[property=\"og:image\"]. اترك الحقل فارغًا للاكتشاف التلقائي.';

  @override
  String get wardrobeImportSiteRuleName => 'محدد الاسم';

  @override
  String get wardrobeImportSiteRuleBrand => 'محدد العلامة التجارية';

  @override
  String get wardrobeImportSiteRulePrice => 'محدد السعر';

  @override
  String get wardrobeImportSiteRuleColor => 'محدد اللون';

  @override
  String get wardrobeImportSiteRuleDescription => 'محدد الوصف';

  @override
  String get wardrobeImportSiteRuleImages => 'محدد الصور';

  @override
  String get wardrobeImportSiteRuleImageAttr =>
      'سمة رابط الصورة (src أو data-src أو srcset أو content)';

  @override
  String get wardrobeImportSiteNeedsRule => 'املأ محددًا واحدًا على الأقل.';

  @override
  String get wardrobeImportSiteSaveError => 'تعذر حفظ قواعد المتجر.';

  @override
  String wardrobeImportSiteDeleteConfirm(String domain) {
    return 'حذف قواعدك لـ $domain؟';
  }

  @override
  String get wardrobeImportSiteDeleteError => 'تعذر حذف قواعد المتجر.';

  @override
  String wardrobeImportSiteAddForUrl(String domain) {
    return 'إضافة قواعد استيراد لـ $domain';
  }

  @override
  String get moduleShortItems => 'العناصر';

  @override
  String get moduleShortRooms => 'الغرف';

  @override
  String get moduleShortTags => 'العلامات';

  @override
  String get moduleShortMaintenance => 'الصيانة';

  @override
  String get moduleShortCalendar => 'التقويم';

  @override
  String get moduleShortPantry => 'المؤن';

  @override
  String get moduleShortShopping => 'التسوق';

  @override
  String get moduleShortRecipes => 'الوصفات';

  @override
  String get moduleShortSupplies => 'المستلزمات';

  @override
  String get moduleShortMoney => 'المال';

  @override
  String get moduleShortSubscriptions => 'الاشتراكات';

  @override
  String get moduleShortUtilities => 'المرافق';

  @override
  String get moduleShortReports => 'التقارير';

  @override
  String get moduleShortWardrobe => 'خزانة الملابس';

  @override
  String get moduleShortPrinting => 'الطباعة ثلاثية الأبعاد';

  @override
  String get moduleShortTemplates => 'القوالب';

  @override
  String get moduleDescItems => 'كل ما تملكه، مع الصور ومكان وجوده';

  @override
  String get moduleDescRooms => 'الغرف والرفوف والصناديق في منزلك';

  @override
  String get moduleDescTags => 'علامات لتجميع الأشياء على طريقتك';

  @override
  String get moduleDescMaintenance => 'تذكيرات للتنظيف والصيانة والإصلاح';

  @override
  String get moduleDescCalendar => 'كل المواعيد المستحقة في مكان واحد';

  @override
  String get moduleDescPantry => 'الطعام الذي لديك ومتى تنتهي صلاحيته';

  @override
  String get moduleDescShopping => 'قوائم مشتركة للتسوق';

  @override
  String get moduleDescRecipes => 'وصفاتك، وما يمكنك طهيه الآن';

  @override
  String get moduleDescSupplies =>
      'الصابون والبطاريات والمناشف الورقية والمزيد';

  @override
  String get moduleDescMoney => 'المصروفات والمحافظ والميزانيات الشهرية';

  @override
  String get moduleDescSubscriptions =>
      'البث والتأمين وغيرها من المدفوعات الدورية';

  @override
  String get moduleDescUtilities =>
      'قراءات العدادات وفواتير الكهرباء والماء والغاز';

  @override
  String get moduleDescReports => 'ملخصات وقوائم قابلة للطباعة';

  @override
  String get moduleDescWardrobe => 'الملابس والإطلالات وقوائم التعبئة';

  @override
  String get moduleDescPrinting => 'بكرات الخيوط والطابعات';

  @override
  String get moduleDescTemplates =>
      'نقاط بداية قابلة لإعادة الاستخدام لعناصر جديدة';

  @override
  String get moduleGroupHome => 'المنزل';

  @override
  String get moduleGroupFoodShopping => 'الطعام والتسوق';

  @override
  String get moduleGroupMoney => 'المال';

  @override
  String get moduleGroupHobbies => 'الهوايات';

  @override
  String get todayBlockTitle => 'قائمة اليوم';

  @override
  String get todayBlockDesc => 'أشياء تحتاج إلى انتباهك';

  @override
  String get shellOpenMenu => 'فتح القائمة';

  @override
  String get shellSearchAnything => 'ابحث عن أي شيء';

  @override
  String get shellAdd => 'إضافة';

  @override
  String get shellAddSomething => 'أضف شيئًا';

  @override
  String get shellScanCode => 'مسح رمز';

  @override
  String get shellYourApps => 'تطبيقاتك';

  @override
  String get shellFavourites => 'المفضلة';

  @override
  String get shellAllApps => 'كل التطبيقات';

  @override
  String get shellAddRemoveApps => 'إضافة التطبيقات أو إزالتها';

  @override
  String get shellLookAndFeel => 'المظهر';

  @override
  String get shellEditMenu => 'تعديل القائمة';

  @override
  String get shellSwitch => 'تبديل';

  @override
  String get shellNavOverview => 'نظرة عامة';

  @override
  String get shellEditorHint =>
      'اسحب لإعادة الترتيب. تظهر التطبيقات المثبتة أولًا.';

  @override
  String shellPinApp(String name) {
    return 'تثبيت $name';
  }

  @override
  String shellUnpinApp(String name) {
    return 'إلغاء تثبيت $name';
  }

  @override
  String shellHideApp(String name) {
    return 'إخفاء $name';
  }

  @override
  String shellShowApp(String name) {
    return 'إظهار $name';
  }

  @override
  String get shellReset => 'إعادة تعيين';

  @override
  String get shellPinBarIdle => 'اختر حتى 3 اختصارات للشريط السفلي.';

  @override
  String shellPinBarActive(int count) {
    return 'اضغط للإضافة أو الإزالة. تم استخدام $count من 3.';
  }

  @override
  String get shellChoose => 'اختيار';

  @override
  String get shellDone => 'تم';

  @override
  String get shellNotTurnedOn => 'غير مفعّلة';

  @override
  String shellTurnedOn(String name) {
    return 'تم تشغيل $name';
  }

  @override
  String get shellManageApps => 'إدارة التطبيقات';

  @override
  String get shellBarFull => 'يتسع الشريط لـ 3 اختصارات. أزل واحدًا أولًا.';

  @override
  String get shellPinnedToBar => 'في الشريط السفلي';

  @override
  String get quickAddTitle => 'ماذا تريد أن تضيف؟';

  @override
  String get quickAddScanInstead => 'امسح رمزًا شريطيًا بدلًا من ذلك';

  @override
  String get quickAddItemTitle => 'شيء أملكه';

  @override
  String get quickAddItemSub => 'غرض مع صورة ومكان';

  @override
  String get quickAddFoodTitle => 'طعام';

  @override
  String get quickAddFoodSub => 'مع تاريخ انتهاء';

  @override
  String get quickAddShoppingTitle => 'إلى قائمة التسوق';

  @override
  String get quickAddShoppingSub => 'مشتريات الأسبوع';

  @override
  String get quickAddExpenseTitle => 'مصروف';

  @override
  String get quickAddExpenseSub => 'ما دفعته';

  @override
  String get quickAddLocationTitle => 'غرفة أو رف';

  @override
  String get quickAddLocationSub => 'حيث توجد الأشياء';

  @override
  String get quickAddReminderTitle => 'تذكير';

  @override
  String get quickAddReminderSub => 'تنظيف، صيانة، إصلاح';

  @override
  String get quickAddMeterTitle => 'قراءة العداد';

  @override
  String get quickAddMeterSub => 'كهرباء أو ماء أو غاز';

  @override
  String get quickAddSubscriptionTitle => 'اشتراك';

  @override
  String get quickAddSubscriptionSub => 'شيء تدفعه بانتظام';

  @override
  String get quickAddTagTitle => 'وسم';

  @override
  String get quickAddTagSub => 'جمّع الأشياء عبر الغرف';

  @override
  String get quickAddSupplyTitle => 'مستلزم منزلي';

  @override
  String get quickAddSupplySub => 'أشياء تستهلكها وتعيد شراءها';

  @override
  String get quickAddRecipeTitle => 'وصفة';

  @override
  String get quickAddRecipeSub => 'المكونات والخطوات';

  @override
  String get quickAddClothingTitle => 'قطعة ملابس';

  @override
  String get quickAddClothingSub => 'لخزانة ملابسك';

  @override
  String get quickAddSpoolTitle => 'بكرة خيوط';

  @override
  String get quickAddSpoolSub => 'للطباعة ثلاثية الأبعاد';

  @override
  String todayAttentionFoodSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ينتهي $count صنف طعام قريبًا',
      many: 'ينتهي $count صنف طعام قريبًا',
      few: 'تنتهي $count أصناف طعام قريبًا',
      two: 'ينتهي صنفا طعام قريبًا',
      one: 'ينتهي صنف طعام واحد قريبًا',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionFoodExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'انتهت صلاحية $count صنف طعام',
      many: 'انتهت صلاحية $count صنف طعام',
      few: 'انتهت صلاحية $count أصناف طعام',
      two: 'انتهت صلاحية صنفي طعام',
      one: 'انتهت صلاحية صنف طعام واحد',
    );
    return '$_temp0';
  }

  @override
  String get todayAttentionDueToday => 'مستحق اليوم';

  @override
  String get todayAttentionDueTomorrow => 'مستحق غدًا';

  @override
  String todayAttentionDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مستحق خلال $count يوم',
      many: 'مستحق خلال $count يومًا',
      few: 'مستحق خلال $count أيام',
      two: 'مستحق خلال يومين',
      one: 'مستحق خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionOverdueDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متأخر $count يوم',
      many: 'متأخر $count يومًا',
      few: 'متأخر $count أيام',
      two: 'متأخر بيومين',
      one: 'متأخر بيوم واحد',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionRenewsToday(String name) {
    return 'يتجدد $name اليوم';
  }

  @override
  String todayAttentionRenewsTomorrow(String name) {
    return 'يتجدد $name غدًا';
  }

  @override
  String todayAttentionRenewsInDays(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يتجدد $name خلال $count يوم',
      many: 'يتجدد $name خلال $count يومًا',
      few: 'يتجدد $name خلال $count أيام',
      two: 'يتجدد $name خلال يومين',
      one: 'يتجدد $name خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionAmountFrom(String amount, String source) {
    return '$amount من $source';
  }

  @override
  String todayAttentionLentTitle(String name) {
    return 'لا يزال غرض لدى $name';
  }

  @override
  String todayAttentionLentDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُعير قبل $count يوم',
      many: 'أُعير قبل $count يومًا',
      few: 'أُعير قبل $count أيام',
      two: 'أُعير قبل يومين',
      one: 'أُعير قبل يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionOverBudget(String name) {
    return '$name: تم تجاوز الميزانية';
  }

  @override
  String todayAttentionBudgetUsed(int percent) {
    return 'استُخدم $percent٪ من الميزانية';
  }

  @override
  String get todayAttentionActionSee => 'عرض';

  @override
  String get todayAttentionActionDone => 'تم';

  @override
  String get todayAttentionActionOk => 'حسنًا';

  @override
  String get todayAttentionActionOpen => 'فتح';

  @override
  String get todayAttentionMarkedDone => 'تم التعليم كمنجز';

  @override
  String get todayAttentionGotIt => 'فهمت';

  @override
  String get todayAttentionCompleteFailed => 'تعذّر تعليمه كمنجز';

  @override
  String get homeWidgetOpen => 'فتح';

  @override
  String get homeWidgetLoadError => 'تعذّر التحميل';

  @override
  String get homeWidgetNothingSoon => 'لا شيء قريبًا';

  @override
  String get homeTodayAllDone => 'تمّ كل شيء';

  @override
  String get homeTodayNothing => 'لا شيء يحتاجك اليوم';

  @override
  String homeTodayThings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أمر',
      many: '$count أمرًا',
      few: '$count أمور',
      two: 'أمران',
      one: 'أمر واحد',
      zero: 'لا شيء',
    );
    return '$_temp0';
  }

  @override
  String homeFoodCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طعام',
      many: '$count طعامًا',
      few: '$count أطعمة',
      two: 'طعامان',
      one: 'طعام واحد',
      zero: 'لا أطعمة',
    );
    return '$_temp0';
  }

  @override
  String homeFoodCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يجب استخدامها قريبًا',
      one: 'يجب استخدامه قريبًا',
    );
    return '$_temp0';
  }

  @override
  String get homeFoodExpired => 'منتهي الصلاحية';

  @override
  String get homeFoodToday => 'اليوم';

  @override
  String get homeFoodTomorrow => 'غدًا';

  @override
  String homeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get homeExpensesSpent => 'أُنفقت هذا الشهر';

  @override
  String homeExpensesSpentOf(String amount) {
    return 'أُنفقت من $amount هذا الشهر';
  }

  @override
  String homeExpensesLeft(String amount) {
    return 'متبقٍ $amount';
  }

  @override
  String homeExpensesOver(String amount) {
    return 'تجاوز بمقدار $amount';
  }

  @override
  String get moneyHubSpentThisMonth => 'المصروف هذا الشهر';

  @override
  String moneyHubOverBudget(String amount) {
    return 'تجاوز الميزانية بمقدار $amount';
  }

  @override
  String moneyHubBudgetDaysLeft(String amount, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم متبقٍ',
      many: '$days يومًا متبقيًا',
      few: '$days أيام متبقية',
      two: 'يومان متبقيان',
      one: 'يوم واحد متبقٍ',
      zero: 'ينتهي اليوم',
    );
    return 'الميزانية $amount · $_temp0';
  }

  @override
  String get moneyHubSetBudget => 'حدّد ميزانية شهرية';

  @override
  String get moneyHubManage => 'إدارة';

  @override
  String get moneyHubBudgets => 'الميزانيات';

  @override
  String moneyHubSpentOf(String spent, String limit) {
    return '$spent من $limit';
  }

  @override
  String get moneyHubRecent => 'الأخيرة';

  @override
  String get moneyHubSeeAll => 'عرض الكل';

  @override
  String get moneyHubNoRecent => 'لا توجد معاملات بعد.';

  @override
  String get moneyHubTools => 'أدوات المال';

  @override
  String get moneyHubAddExpense => 'إضافة مصروف';

  @override
  String get moneyHubLoadError =>
      'تعذّر تحميل مصروفات هذا الشهر. حاول مرة أخرى.';

  @override
  String get expenseSheetTitle => 'إضافة مصروف';

  @override
  String get expenseSheetHowMuch => 'كم المبلغ؟';

  @override
  String get expenseSheetWhatFor => 'لأي غرض؟';

  @override
  String get expenseSheetPaidFrom => 'الدفع من';

  @override
  String get expenseSheetSave => 'حفظ المصروف';

  @override
  String get expenseSheetMoreCategories => 'المزيد…';

  @override
  String expenseSheetSaved(String amount) {
    return 'تم حفظ $amount';
  }

  @override
  String get expenseSheetAmountRequired => 'أدخل مبلغًا أكبر من صفر';

  @override
  String get expenseSheetNoWallet => 'أضف محفظة أولًا لتسجيل المصروفات.';

  @override
  String homeShoppingLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متبقية للشراء',
      one: 'متبقٍ للشراء',
    );
    return '$_temp0';
  }

  @override
  String homeInventoryCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أغراض في منزلك',
      one: 'غرض في منزلك',
    );
    return '$_temp0';
  }

  @override
  String get homeSubsMonth => 'شهريًا';

  @override
  String homeSubsPayments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة منتظمة شهريًا',
      many: '$count دفعة منتظمة شهريًا',
      few: '$count دفعات منتظمة شهريًا',
      two: 'دفعتان منتظمتان شهريًا',
      one: 'دفعة منتظمة واحدة شهريًا',
      zero: 'لا دفعات منتظمة شهريًا',
    );
    return '$_temp0';
  }

  @override
  String homeUtilitiesCaption(String meter) {
    return '$meter هذا الشهر';
  }

  @override
  String homeRecipesCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وصفات يمكنك طهيها الآن',
      one: 'وصفة يمكنك طهيها الآن',
    );
    return '$_temp0';
  }

  @override
  String homeLowCount(int count) {
    return '$count منخفضة';
  }

  @override
  String get homeSuppliesStocked => 'كل شيء متوفر';

  @override
  String homeWardrobeCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قطع ملابس',
      one: 'قطعة ملابس',
    );
    return '$_temp0';
  }

  @override
  String homeRoomsCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'غرف',
      one: 'غرفة',
    );
    return '$_temp0';
  }

  @override
  String homePrintingCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بكرات خيوط',
      one: 'بكرة خيوط',
    );
    return '$_temp0';
  }

  @override
  String get homeLegacyAnalytics => 'تحليلات الأغراض';

  @override
  String get homeLegacyUtilitiesMeters => 'ملخص عدادات المرافق';

  @override
  String get homeLegacyUtilitiesTrend => 'اتجاه استهلاك المرافق';

  @override
  String get homeLegacyUtilitiesCost => 'تفصيل تكاليف المرافق';

  @override
  String get homeLegacyUtilitiesHealth => 'سلامة بيانات المرافق';

  @override
  String get homeLegacyRecentTransactions => 'المعاملات الأخيرة';

  @override
  String get homeLegacyLowBalance => 'تنبيهات الرصيد المنخفض';

  @override
  String get homeLegacyBudgetProgress => 'تقدّم الميزانية';

  @override
  String get homeLegacyFoodWarnings => 'تحذيرات سلامة الغذاء';

  @override
  String get homeLegacyRecentFood => 'الأطعمة المضافة مؤخرًا';

  @override
  String get homeBlockSheetPrompt => 'كيف تريد أن يظهر هذا في الرئيسية؟';

  @override
  String get homeBlockAppIcon => 'أيقونة التطبيق';

  @override
  String get homeBlockAppIconDesc => 'صغيرة، تفتح التطبيق فقط';

  @override
  String get homeBlockSmall => 'أداة صغيرة';

  @override
  String get homeBlockSmallDesc => 'تعرض رقمًا واحدًا';

  @override
  String get homeBlockWide => 'أداة عريضة';

  @override
  String get homeBlockWideDesc => 'تعرض تفاصيل أكثر';

  @override
  String get homeMoveEarlier => 'نقل إلى الأمام';

  @override
  String get homeMoveLater => 'نقل إلى الخلف';

  @override
  String get homeRemoveFromHome => 'إزالة من الرئيسية';

  @override
  String homeRemovedToast(String name) {
    return 'تمت إزالة $name من الرئيسية';
  }

  @override
  String get homeAddTitle => 'إضافة إلى الرئيسية';

  @override
  String get homeStartFromLayout => 'ابدأ من تخطيط جاهز';

  @override
  String get homePresetIcons => 'أيقونات';

  @override
  String get homePresetIconsDesc => 'مثل الهاتف';

  @override
  String get homePresetWidgets => 'أدوات';

  @override
  String get homePresetWidgetsDesc => 'الأرقام أولًا';

  @override
  String get homePresetMix => 'مزيج';

  @override
  String get homePresetMixDesc => 'قليل من كليهما';

  @override
  String get homeNotOnHomeYet => 'ليست في الرئيسية بعد';

  @override
  String get homeEverythingOnHome => 'كل شيء موجود في الرئيسية بالفعل.';

  @override
  String homeAddedToast(String name) {
    return 'تمت إضافة $name إلى الرئيسية';
  }

  @override
  String get homeAddIcon => 'أيقونة';

  @override
  String get homeAddWidget => 'أداة';

  @override
  String get homeMoreWidgets => 'أدوات أخرى';

  @override
  String get homeAdd => 'إضافة';

  @override
  String get homeAllGood => 'كل شيء على ما يرام';

  @override
  String get homeLowBalanceNone => 'لا يوجد حساب برصيد سالب';

  @override
  String get homeFoodWarningsNone => 'لا توجد تحذيرات لسلامة الغذاء';

  @override
  String get homeAnalyticsUnavailable => 'التقارير غير متاحة لك';

  @override
  String get homeEditHint =>
      'اسحب للنقل. اضغط على مربع لتحويله إلى أيقونة أو أداة.';

  @override
  String get homeTodayTitle => 'اليوم';

  @override
  String get searchFieldHint => 'ابحث في العناصر والطعام والغرف…';

  @override
  String get searchChipApps => 'التطبيقات';

  @override
  String get searchChipFood => 'الطعام';

  @override
  String get searchOpenApp => 'فتح التطبيق';

  @override
  String get searchIdleTitle => 'ابحث عن أي شيء في منزلك';

  @override
  String get searchIdleBody => 'اكتب اسماً أو غرفة أو تطبيقاً.';

  @override
  String searchNothingFound(String query) {
    return 'لا توجد نتائج لـ “$query”';
  }

  @override
  String get searchNothingFoundBody => 'تحقق من الإملاء أو جرّب كلمة أخرى.';

  @override
  String get searchEsc => 'Esc';
}

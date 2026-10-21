// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get expensesFormHideAmount => 'Betrag verbergen';

  @override
  String get expensesFormHideAmountHint =>
      'Zeigt •••• in Listen, bis du darauf tippst';

  @override
  String get amountHiddenLabel => 'Betrag ausgeblendet';

  @override
  String get amountRevealHint => 'Betrag anzeigen';

  @override
  String get syncBannerOffline =>
      'Offline – gespeicherte Daten werden angezeigt';

  @override
  String syncBannerOfflinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Offline – $count Änderungen warten',
      one: 'Offline – 1 Änderung wartet',
    );
    return '$_temp0';
  }

  @override
  String syncBannerSyncing(int completed, int total) {
    return 'Synchronisiere $completed von $total';
  }

  @override
  String get syncBannerError => 'Synchronisierung pausiert – zum Prüfen tippen';

  @override
  String get syncBannerReview => 'Prüfen';

  @override
  String get syncBannerRetry => 'Synchronisierung wiederholen';

  @override
  String get forceUpdateTitle => 'Update erforderlich';

  @override
  String forceUpdateBody(String version) {
    return 'Version $version oder neuer ist erforderlich. Bitte aktualisiere Hoomi, um fortzufahren.';
  }

  @override
  String get forceUpdateAppStore => 'Im App Store aktualisieren';

  @override
  String get forceUpdatePlayStore => 'Bei Google Play aktualisieren';

  @override
  String get aboutTitle => 'Über';

  @override
  String get actions => 'Aktionen';

  @override
  String get actionSearch => 'Suchen...';

  @override
  String get activeShoppingListEmpty => 'No active shopping list';

  @override
  String get activeShoppingListTitle => 'Shopping List';

  @override
  String get activityAllLoaded => 'Alle Aktivitäten geladen.';

  @override
  String get activityEmptyBody =>
      'Aktionen an diesem Gegenstand erscheinen hier mit der Zeit.';

  @override
  String get activityEmptyTitle => 'Noch keine Aktivität';

  @override
  String get activityFilterAll => 'Alle';

  @override
  String get activityFilterConditionChanges => 'Zustandsänderungen';

  @override
  String get activityFilterFieldChanges => 'Feldänderungen';

  @override
  String get activityFilterMoves => 'Umzüge';

  @override
  String get activityLoadError =>
      'Hoomi konnte die Aktivität nicht laden. Prüfe die Verbindung und versuch es erneut.';

  @override
  String get activityLoadingMore => 'Loading more activity...';

  @override
  String get activityLoadMoreAction => 'Mehr Aktivität laden';

  @override
  String get activityReloadAction => 'Aktivität neu laden';

  @override
  String get addCategory => 'Kategorie hinzufügen';

  @override
  String get addFoodItemTooltip => 'Lebensmittel hinzufügen';

  @override
  String get addItemAttachmentTooltip => 'Anhang hinzufügen';

  @override
  String get addItemPhoto => 'Foto hinzufügen';

  @override
  String get addItemPhotoTooltip => 'Add photo';

  @override
  String get addSupplyCategory => 'Kategorie hinzufügen';

  @override
  String get addSupplyCategoryTooltip => 'Vorratskategorie hinzufügen';

  @override
  String get addSupplyItemTooltip => 'Vorratsartikel hinzufügen';

  @override
  String get adminAddTier => 'Stufe hinzufügen';

  @override
  String get adminAiLoadError =>
      'Die KI-Konfiguration konnte nicht geladen werden.';

  @override
  String get adminAiTitle => 'KI / MCP';

  @override
  String get adminApply => 'Anwenden';

  @override
  String get adminAppName => 'App-Name';

  @override
  String get adminApprove => 'Genehmigen';

  @override
  String get adminAssign => 'Zuweisen';

  @override
  String get adminAssignRoleTitle => 'Rolle zuweisen';

  @override
  String get adminAssignTier => 'Stufe zuweisen';

  @override
  String get adminAuthAddProvider => 'Anbieter hinzufügen';

  @override
  String get adminAuthDeleteBody =>
      'Der OIDC-Anbieter wird entfernt. Benutzer, die sich über diesen Anbieter angemeldet haben, können sich nicht mehr anmelden.';

  @override
  String get adminAuthDeleteTitle => 'Anbieter löschen?';

  @override
  String get adminAuthEditProvider => 'Anbieter bearbeiten';

  @override
  String get adminAuthEmptyBody =>
      'Füge einen OIDC-Anbieter hinzu, um die SSO-Anmeldung zu aktivieren.';

  @override
  String get adminAuthEmptyHeading => 'Keine Authentifizierungsanbieter';

  @override
  String get adminAuthEnabled => 'Aktiviert';

  @override
  String get adminAuthLoadError =>
      'Die Authentifizierungsanbieter konnten nicht geladen werden.';

  @override
  String get adminAuthTitle => 'Authentifizierungsanbieter';

  @override
  String get adminBackupAddSchedule => 'Zeitplan hinzufügen';

  @override
  String get adminBackupDeleteBody =>
      'Diese Sicherungsdatei wird dauerhaft gelöscht.';

  @override
  String get adminBackupDeleteScheduleBody =>
      'Dieser Sicherungszeitplan wird entfernt.';

  @override
  String get adminBackupDeleteScheduleTitle => 'Zeitplan löschen?';

  @override
  String get adminBackupDeleteTitle => 'Sicherung löschen?';

  @override
  String get adminBackupDownload => 'Herunterladen';

  @override
  String get adminBackupEditSchedule => 'Zeitplan bearbeiten';

  @override
  String get adminBackupEmptyBody =>
      'Exportiere eine Sicherung, um den ersten Snapshot zu erstellen.';

  @override
  String get adminBackupEmptyHeading => 'Noch keine Sicherungen';

  @override
  String get adminBackupExport => 'Sicherung exportieren';

  @override
  String get adminBackupExporting => 'Sicherung wird exportiert…';

  @override
  String get adminBackupFilesTab => 'Dateien';

  @override
  String get adminBackupImport => 'Sicherung importieren';

  @override
  String get adminBackupImportBody =>
      'Wähle eine Sicherungsdatei und eine Wiederherstellungsstrategie aus.';

  @override
  String get adminBackupImportTitle => 'Sicherung importieren';

  @override
  String get adminBackupSchedulesTab => 'Zeitpläne';

  @override
  String get adminBackupSelectFile => 'Datei auswählen…';

  @override
  String get adminBackupStartImport => 'Import starten';

  @override
  String get adminBackupStrategy => 'Wiederherstellungsstrategie';

  @override
  String get adminBackupTitle => 'Sicherung';

  @override
  String get adminBlock => 'Sperren';

  @override
  String get adminBlockUserBody =>
      'Der Zugriff bleibt bis zur Entsperrung gesperrt.';

  @override
  String get adminBlockUserTitle => 'Diesen Benutzer sperren?';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBulkAssign => 'Sammelzuweisung';

  @override
  String get adminCollectionsEmptyBody =>
      'Von Benutzern erstellte Sammlungen werden hier angezeigt.';

  @override
  String get adminCollectionsEmptyHeading => 'Keine Sammlungen';

  @override
  String get adminCollectionsTitle => 'Sammlungen';

  @override
  String get adminDelete => 'Löschen';

  @override
  String get adminDeleteCollection => 'Sammlung löschen';

  @override
  String get adminDeleteCollectionConfirm =>
      'Diese Sammlung und alle zugehörigen Daten werden dauerhaft gelöscht.';

  @override
  String get adminDeleteLogo => 'Logo löschen';

  @override
  String get adminDeleteTier => 'Stufe löschen';

  @override
  String get adminDeleteTierConfirm => 'Diese Stufe wird dauerhaft gelöscht.';

  @override
  String get adminDeleteUserBody =>
      'Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get adminDeleteUserTitle => 'Diesen Benutzer löschen?';

  @override
  String get adminDeny => 'Ablehnen';

  @override
  String get adminDenyTitle => 'Entsperranfrage ablehnen';

  @override
  String get adminDiscard => 'Verwerfen';

  @override
  String get adminDrawerLabel => 'Verwaltung';

  @override
  String get adminEditTier => 'Stufe bearbeiten';

  @override
  String get adminLandingPageHtmlHelper =>
      'Gib HTML für die öffentliche Landingpage ein. Die Vorschau ist im Web-Frontend verfügbar.';

  @override
  String get adminLandingPageHtmlLabel => 'HTML-Inhalt';

  @override
  String get adminLandingPageLoadError =>
      'Die Landingpage konnte nicht geladen werden. Zum erneuten Laden nach unten ziehen.';

  @override
  String get adminLandingPageTitle => 'Landingpage';

  @override
  String get adminModulesEmptyBody =>
      'Es sind keine konfigurierbaren Module verfügbar.';

  @override
  String get adminModulesEmptyHeading => 'Keine Module';

  @override
  String get adminModulesLoadError =>
      'Die Module konnten nicht geladen werden.';

  @override
  String get adminModulesTitle => 'Module';

  @override
  String get adminPanelTitle => 'Administration';

  @override
  String get adminShellGroupPeople => 'Personen und Abrechnung';

  @override
  String get adminShellGroupContent => 'Inhalte';

  @override
  String get adminShellGroupInstance => 'Instanz';

  @override
  String get adminPrivacyUrl => 'Datenschutz-URL';

  @override
  String get adminSave => 'Speichern';

  @override
  String get adminSaveChanges => 'Änderungen speichern';

  @override
  String get adminSubscriptionsTitle => 'Abonnements';

  @override
  String get adminSupportUrl => 'Support-URL';

  @override
  String get adminTierLimits => 'Grenzwerte (JSON)';

  @override
  String get adminTierName => 'Name';

  @override
  String get adminTierPrice => 'Preis';

  @override
  String get adminTiersEmptyBody => 'Füge eine Stufe hinzu, um zu beginnen.';

  @override
  String get adminTiersEmptyHeading => 'Keine Abonnementstufen';

  @override
  String get adminTiersTab => 'Stufen';

  @override
  String get adminTierStripeLink => 'Stripe-Link';

  @override
  String get adminUnblock => 'Entsperren';

  @override
  String get adminUnblockEmptyBody =>
      'Alle Entsperranfragen wurden bearbeitet.';

  @override
  String get adminUnblockEmptyHeading => 'Keine offenen Anfragen';

  @override
  String get adminUnblockLoadError =>
      'Die Anfragen konnten nicht geladen werden. Zum erneuten Laden nach unten ziehen.';

  @override
  String get adminUnblockTitle => 'Entsperranfragen';

  @override
  String get adminUnsavedBody =>
      'Es gibt ungespeicherte Änderungen. Ohne Speichern verlassen?';

  @override
  String get adminUnsavedTitle => 'Ungespeicherte Änderungen';

  @override
  String get adminUploadLogo => 'Logo hochladen';

  @override
  String get adminUsersEmptyBody =>
      'Versuche es mit einem anderen Suchbegriff.';

  @override
  String get adminUsersEmptyHeading => 'Keine Benutzer gefunden';

  @override
  String get adminUsersLoadError =>
      'Die Benutzer konnten nicht geladen werden. Zum erneuten Laden nach unten ziehen.';

  @override
  String get adminUsersSearch => 'Benutzer suchen…';

  @override
  String get adminUsersTab => 'Benutzer';

  @override
  String get adminUsersTabEmptyBody =>
      'Es wurden noch keine Abonnements zugewiesen.';

  @override
  String get adminUsersTabEmptyHeading => 'Keine Benutzerabonnements';

  @override
  String get adminUsersTitle => 'Benutzer';

  @override
  String get all => 'All';

  @override
  String get allFood => 'Alle Lebensmittel';

  @override
  String get allModules => 'All Modules';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get alreadyHaveAccountPrompt => 'Du hast bereits ein Konto?';

  @override
  String get analytics => 'Analysen';

  @override
  String get analyticsCategoryEmpty => 'Keine Daten verfügbar';

  @override
  String get analyticsCategoryValueTitle => 'Wert nach Kategorie';

  @override
  String get analyticsLentItemsTitle => 'Verliehene Artikel';

  @override
  String get analyticsLocationEmpty => 'Keine Daten verfügbar';

  @override
  String get analyticsLocationValueTitle => 'Wert nach Ort';

  @override
  String get analyticsMaintenanceCostsEmpty => 'Keine Wartungskosten erfasst';

  @override
  String get analyticsMaintenanceCostsTitle => 'Wartungskosten';

  @override
  String get analyticsPeriod1M => '1 M';

  @override
  String get analyticsPeriod1Y => '1 J';

  @override
  String get analyticsPeriod3M => '3 M';

  @override
  String get analyticsPeriod6M => '6 M';

  @override
  String get analyticsPeriodAll => 'Alle';

  @override
  String get analyticsPlaceholderBody =>
      'Diagramme und Inventar-Einblicke erscheinen hier, sobald die Analysen bereit sind.';

  @override
  String get analyticsPlaceholderTitle => 'Analysen folgen in Kürze';

  @override
  String get analyticsRefreshing => 'Analysen werden aktualisiert';

  @override
  String get analyticsSectionError =>
      'Dieser Bereich konnte nicht geladen werden';

  @override
  String get analyticsSectionRetry => 'Erneut versuchen';

  @override
  String get analyticsTitle => 'Analysen';

  @override
  String get analyticsTopItemsEmpty => 'Keine Artikel gefunden';

  @override
  String get analyticsTopItemsTitle => 'Teuerste Artikel';

  @override
  String get analyticsTotalLabel => 'Gesamt';

  @override
  String get analyticsTotalValueOverTimeTitle => 'Gesamtwert im Zeitverlauf';

  @override
  String get analyticsValueOverTimeEmpty => 'Keine Daten für diesen Zeitraum';

  @override
  String get analyticsViewAllLent => 'Alle anzeigen';

  @override
  String get analyticsWarrantyExpiringEmpty => 'Keine Garantien laufen bald ab';

  @override
  String get analyticsWarrantyExpiringSubtitle =>
      'Läuft innerhalb von 30 Tagen ab';

  @override
  String get analyticsWarrantyExpiringTitle => 'Ablaufende Garantien';

  @override
  String get apiKeyCopiedHint =>
      'Halte diesen Schlüssel geheim – behandle ihn wie ein Passwort.';

  @override
  String get apiKeyCopyAndClose => 'Kopieren und schließen';

  @override
  String get apiKeyCreate => 'API-Schlüssel erstellen';

  @override
  String get apiKeyCreatedBody =>
      'Kopiere diesen Schlüssel jetzt – er wird nicht noch einmal angezeigt.';

  @override
  String get apiKeyCreatedTitle => 'API-Schlüssel erstellt';

  @override
  String get apiKeyCreateError => 'Could not create API key. Try again.';

  @override
  String get apiKeyCreateTitle => 'Neuer API-Schlüssel';

  @override
  String get apiKeyDeleteBody =>
      'Dieser Schlüssel funktioniert sofort nicht mehr. Das kann nicht rückgängig gemacht werden.';

  @override
  String get apiKeyDeleteConfirm => 'Löschen';

  @override
  String get apiKeyDeleteError => 'Could not delete this key. Try again.';

  @override
  String get apiKeyDeleteTitle => 'API-Schlüssel löschen?';

  @override
  String get apiKeyEmptyBody =>
      'Erstelle einen API-Schlüssel, um externe Dienste anzubinden.';

  @override
  String get apiKeyEmptyTitle => 'Noch keine API-Schlüssel';

  @override
  String apiKeyLastUsed(String date) {
    return 'Zuletzt verwendet am $date';
  }

  @override
  String get apiKeyLastUsedNever => 'Nie verwendet';

  @override
  String get apiKeyLoadError =>
      'API-Schlüssel konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get apiKeyNameHint => 'z. B. Meine App-Integration';

  @override
  String get apiKeyNameLabel => 'Name des Schlüssels';

  @override
  String get apiKeyNameRequired => 'Gib einen Namen für den Schlüssel ein';

  @override
  String get apiKeyScreenTitle => 'API-Schlüssel';

  @override
  String get apiKeySettingsTile => 'API-Schlüssel';

  @override
  String get apiKeySettingsTileSubtitle =>
      'API-Schlüssel für externe Integrationen verwalten';

  @override
  String get appearance => 'Darstellung';

  @override
  String get appearanceAccentPalette => 'Akzentfarbe';

  @override
  String get appearanceCardElevated => 'Erhöht';

  @override
  String get appearanceCardFlat => 'Flach';

  @override
  String get appearanceCardOutlined => 'Umrandet';

  @override
  String get appearanceCardStyle => 'Kartenstil';

  @override
  String get appearanceBottomBarStyle => 'Stil der unteren Leiste';

  @override
  String get appearanceBottomBarNotched => 'Mit Aussparung';

  @override
  String get appearanceBottomBarFlat => 'Flach';

  @override
  String get appearanceBottomBarLiquidGlass => 'Flüssiges Glas';

  @override
  String get appearanceCustomAccentDefault => 'Standardpalette';

  @override
  String get appearanceCustomAccentReset => 'Zurücksetzen';

  @override
  String get appearanceCustomAccentTitle => 'Eigene Akzentfarbe';

  @override
  String get appearanceDensity => 'Dichte';

  @override
  String get appearanceDensityComfortable => 'Bequem';

  @override
  String get appearanceDensityCompact => 'Kompakt';

  @override
  String get appearanceDensityCozy => 'Großzügig';

  @override
  String get appearancePaletteForest => 'Wald';

  @override
  String get appearancePaletteGraphite => 'Graphit';

  @override
  String get appearancePaletteIndigo => 'Indigo';

  @override
  String get appearancePaletteTan => 'Sand';

  @override
  String get appearancePaletteTerracotta => 'Terrakotta';

  @override
  String get appearanceHuePink => 'Rosa';

  @override
  String get appearanceHueCoral => 'Koralle';

  @override
  String get appearanceHueAmber => 'Bernstein';

  @override
  String get appearanceHueGreen => 'Grün';

  @override
  String get appearanceHueTeal => 'Petrol';

  @override
  String get appearanceHueBlue => 'Blau';

  @override
  String get appearanceHueViolet => 'Violett';

  @override
  String get appearanceCardGlass => 'Glas';

  @override
  String get appearanceCardSolid => 'Deckend';

  @override
  String get appearanceCardOutline => 'Umriss';

  @override
  String get appearanceBarFloating => 'Schwebend';

  @override
  String get appearanceBarDocked => 'Angedockt';

  @override
  String get appearanceTextSize => 'Textgröße';

  @override
  String get appearanceTextSizeStandard => 'Standard';

  @override
  String get appearanceTextSizeLarge => 'Groß';

  @override
  String get appearanceTextSizeLargest => 'Am größten';

  @override
  String get appearanceSubtitle => 'Änderungen siehst du sofort.';

  @override
  String get appearanceStartFromStyle => 'Mit einem Stil starten';

  @override
  String get appearancePresetFrost => 'Frost';

  @override
  String get appearancePresetAurora => 'Polarlicht';

  @override
  String get appearancePresetDaylight => 'Tageslicht';

  @override
  String get appearanceColours => 'Farben';

  @override
  String get appearanceMainColour => 'Hauptfarbe';

  @override
  String get appearanceFineTuneColour => 'Farbe feinjustieren';

  @override
  String get appearanceCustomColour => 'Eigene Farbe…';

  @override
  String get appearanceBackground => 'Hintergrund';

  @override
  String get appearanceBgBlobs => 'Kleckse';

  @override
  String get appearanceBgGradient => 'Verlauf';

  @override
  String get appearanceBgPlain => 'Schlicht';

  @override
  String get appearanceGlassCards => 'Glas & Karten';

  @override
  String get appearanceBlur => 'Unschärfe';

  @override
  String get appearanceBlurOff => 'Aus';

  @override
  String get appearanceCardCover => 'Kartendeckkraft';

  @override
  String get appearanceGlassColour => 'Glasfarbe';

  @override
  String get appearanceTintNeutral => 'Neutral';

  @override
  String get appearanceTintTinted => 'Getönt';

  @override
  String get appearanceCornerRoundness => 'Eckenrundung';

  @override
  String get appearanceCornerSharp => 'Eckig';

  @override
  String get appearanceCornerSoft => 'Weich';

  @override
  String get appearanceCornerRound => 'Rund';

  @override
  String get appearanceTextSample => 'So sieht Text überall in Hoomi aus.';

  @override
  String get appearanceSpacing => 'Abstände';

  @override
  String get appearanceHomeScreen => 'Startbildschirm';

  @override
  String get appearanceHomeHint =>
      'Kombiniere App-Symbole und Widgets ganz nach Wunsch. Starte mit einem Layout und bearbeite es dann.';

  @override
  String get appearanceHomeSetIcons => 'Startseite zeigt jetzt Symbole';

  @override
  String get appearanceHomeSetWidgets => 'Startseite zeigt jetzt Widgets';

  @override
  String get appearanceHomeSetMix => 'Startseite zeigt jetzt eine Mischung';

  @override
  String get appearanceGoToHomeEdit =>
      'Zur Startseite und auf Bearbeiten tippen';

  @override
  String get appearanceBottomBar => 'Untere Leiste';

  @override
  String get appearanceShortcuts => 'Verknüpfungen (bis zu 3)';

  @override
  String get appearanceShortcutsNote =>
      'Start, Scannen und Mehr sind immer in der Leiste.';

  @override
  String appearanceShortcutMoveEarlier(String name) {
    return '$name nach vorne';
  }

  @override
  String appearanceShortcutRemove(String name) {
    return '$name entfernen';
  }

  @override
  String get appearanceAddShortcut => 'Verknüpfung hinzufügen';

  @override
  String get appearanceMenuSidebar => 'Menü & Seitenleiste';

  @override
  String get appearanceResetTitle => 'Auf Standard zurücksetzen?';

  @override
  String get appearanceResetBody =>
      'Damit kommen der Stil Frost sowie die Standard-Startseite, -Leiste und -Menü zurück.';

  @override
  String get appearanceResetConfirm => 'Zurücksetzen';

  @override
  String get appearanceResetDone => 'Zurück zum Standard-Look';

  @override
  String get apply => 'Anwenden';

  @override
  String get appTitle => 'Hoomi';

  @override
  String get appVersionLabel => 'Version';

  @override
  String get attachmentCategoryAttachment => 'Anhang';

  @override
  String get attachmentCategoryManual => 'Handbuch';

  @override
  String get attachmentCategoryPhoto => 'Foto';

  @override
  String get attachmentCategoryReceipt => 'Beleg';

  @override
  String get attachmentCategorySheetTitle => 'Kategorie wählen';

  @override
  String get attachmentCategoryWarranty => 'Garantie';

  @override
  String get attachmentDeleteError =>
      'Anhang konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get attachmentDeleteTooltip => 'Anhang löschen';

  @override
  String get attachmentPendingBadge => 'Ausstehend';

  @override
  String get attachmentRemovedSnackbar => 'Anhang entfernt.';

  @override
  String get attachmentRemovedUndo => 'Undo';

  @override
  String get attachmentRenameError =>
      'Anhang konnte nicht umbenannt werden. Versuche es erneut.';

  @override
  String get attachmentRenameHint => 'Dateiname';

  @override
  String get attachmentReorderTooltip => 'Neu anordnen';

  @override
  String get attachmentSectionManuals => 'Anleitungen';

  @override
  String get attachmentSectionOther => 'Sonstiges';

  @override
  String get attachmentSectionPhotos => 'Photos';

  @override
  String get attachmentSectionReceipts => 'Belege';

  @override
  String get attachmentSectionWarranty => 'Garantie';

  @override
  String get attachmentsEmptyBody =>
      'Füge Anhänge über das Gegenstandsformular oder die Medienaktionen der Detailansicht hinzu.';

  @override
  String get attachmentsEmptySection =>
      'No attachments yet. Tap \"Add attachment\" to upload photos, receipts, or documents.';

  @override
  String get attachmentSourceCamera => 'Foto aufnehmen';

  @override
  String get attachmentSourceFile => 'Datei auswählen';

  @override
  String get attachmentSourceGallery => 'Aus Galerie wählen';

  @override
  String attachmentSourceSheetTitle(String categoryName) {
    return '$categoryName hinzufügen';
  }

  @override
  String get attachmentsSection => 'Anhänge';

  @override
  String get attachmentsTitle => 'Anhänge';

  @override
  String attachmentUploadError(String filename) {
    return 'Couldn\'t upload $filename. Tap to retry.';
  }

  @override
  String get attachmentUploadFailedHint =>
      'Hochladen fehlgeschlagen – zum Wiederholen tippen';

  @override
  String get auditLog => 'Änderungsprotokoll';

  @override
  String get authenticatedBody =>
      'Your Hoomi account is connected. Inventory screens will arrive in the next phase.';

  @override
  String get authenticatedHeading => 'You\'re signed in';

  @override
  String authRetryInSeconds(int seconds) {
    return 'Erneut versuchen in $seconds s';
  }

  @override
  String get authErrorInvalidCredentials => 'E-Mail oder Passwort ist falsch.';

  @override
  String get authErrorInvalidCode =>
      'Dieser Code hat nicht funktioniert. Prüfe ihn und versuche es erneut.';

  @override
  String get authErrorLocalLoginDisabled =>
      'Die Anmeldung mit Passwort ist auf diesem Server deaktiviert.';

  @override
  String get authErrorRegistrationDisabled =>
      'Dieser Server nimmt keine neuen Registrierungen an. Bitte einen Administrator um ein Einladungs-Token.';

  @override
  String get authErrorAccessDenied =>
      'Dieses Konto kann sich gerade nicht anmelden. Wende dich an deinen Administrator.';

  @override
  String get authErrorRateLimited =>
      'Zu viele Versuche. Warte kurz und versuche es dann erneut.';

  @override
  String get authErrorNetwork =>
      'Der Server ist nicht erreichbar. Prüfe die Server-URL und deine Verbindung.';

  @override
  String get authBackToSignIn => 'Zurück zur Anmeldung';

  @override
  String get authTwoFactorUseRecovery =>
      'Stattdessen Wiederherstellungscode verwenden';

  @override
  String get authTwoFactorUseAuthenticator =>
      'Stattdessen Authenticator-App verwenden';

  @override
  String get authTwoFactorRecoverySubtitle =>
      'Gib einen der Wiederherstellungscodes ein, die du beim Aktivieren der Zwei-Faktor-Authentifizierung gespeichert hast.';

  @override
  String get authBlockedCheckStatus => 'Status prüfen';

  @override
  String get authBlockedDeniedNoReason =>
      'Deine Anfrage wurde abgelehnt. Du kannst unten eine neue Anfrage senden.';

  @override
  String get authBlockedApprovedTitle => 'Anfrage genehmigt';

  @override
  String get authBlockedApprovedBody =>
      'Ein Administrator hat deine Anfrage genehmigt. Tippe auf „Status prüfen“, um fortzufahren.';

  @override
  String get authGroupTokenHelper =>
      'Optional. Füge ein Einladungs-Token ein, um einer bestehenden Sammlung beizutreten.';

  @override
  String get backupsModule => 'Backups';

  @override
  String get blockedBody =>
      'Dein Konto wurde gesperrt. Sende eine Anfrage an den Administrator, um den Zugang wiederherzustellen.';

  @override
  String blockedDeniedBody(String reason) {
    return 'Deine Anfrage wurde abgelehnt: $reason\n\nDu kannst unten eine neue Anfrage senden.';
  }

  @override
  String get blockedDeniedTitle => 'Anfrage abgelehnt';

  @override
  String get blockedError =>
      'Hoomi konnte deine Anfrage nicht senden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get blockedHeading => 'Konto gesperrt';

  @override
  String get blockedPendingBody =>
      'Deine Entsperrungsanfrage wird geprüft. Wir benachrichtigen dich, sobald eine Entscheidung gefallen ist.';

  @override
  String get blockedPendingTitle => 'Anfrage gesendet';

  @override
  String get blockedReasonLabel => 'Begründung für die Entsperrung';

  @override
  String get blockedReasonRequired =>
      'Gib vor dem Absenden eine Begründung ein.';

  @override
  String get blockedSubmit => 'Anfrage senden';

  @override
  String get blockedSubmitting => 'Wird gesendet …';

  @override
  String get blockedSuccessBody =>
      'Your unblock request has been sent. The administrator will review it.';

  @override
  String get blockedSuccessTitle => 'Request submitted';

  @override
  String cachedDataAsOf(String timestamp) {
    return 'Zwischengespeicherte Daten — Stand $timestamp';
  }

  @override
  String get calendarEmptyBody => 'Für diesen Monat ist nichts geplant';

  @override
  String get calendarEmptyTitle => 'Nichts geplant';

  @override
  String get calendarEventCompleted => 'Erledigt';

  @override
  String get calendarEventScheduled => 'Anstehend';

  @override
  String calendarEventsForDay(String date) {
    return 'Termine am $date';
  }

  @override
  String get calendarLoadError =>
      'Kalendertermine konnten nicht geladen werden';

  @override
  String get calendarLoading => 'Termine werden geladen';

  @override
  String get calendarModule => 'Kalender';

  @override
  String get calendarSwitchToListView => 'Zur Listenansicht wechseln';

  @override
  String get calendarGoToToday => 'Zu heute springen';

  @override
  String get calendarPreviousMonth => 'Vorheriger Monat';

  @override
  String get calendarNextMonth => 'Nächster Monat';

  @override
  String get calendarFilterAll => 'Alle';

  @override
  String get calendarFilterMaintenance => 'Wartung';

  @override
  String get calendarFilterSubscriptions => 'Abonnements';

  @override
  String get calendarFilterWardrobe => 'Kleiderschrank';

  @override
  String get calendarEventOverdue => 'Überfällig';

  @override
  String get calendarEventPlanned => 'Geplant';

  @override
  String get calendarWardrobePlanUntitled => 'Geplantes Outfit';

  @override
  String calendarRepeatsEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wiederholt sich alle $count Tage',
      one: 'Wiederholt sich täglich',
    );
    return '$_temp0';
  }

  @override
  String calendarMonthLoadError(String month) {
    return 'Termine für $month konnten nicht geladen werden';
  }

  @override
  String calendarEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine',
      one: '1 Termin',
    );
    return '$_temp0';
  }

  @override
  String calendarNoDayEvents(String date) {
    return 'Keine Termine am $date';
  }

  @override
  String get calendarRetry => 'Erneut versuchen';

  @override
  String get calendarSwitchToMonthView => 'Zur Monatsansicht wechseln';

  @override
  String get calendarGlassSubtitle => 'Alles, was fällig ist, aus jeder App';

  @override
  String get calendarDayToday => 'Heute';

  @override
  String get calendarDayTomorrow => 'Morgen';

  @override
  String calendarMoreEvents(int count) {
    return '+$count';
  }

  @override
  String get cameraPermissionBody =>
      'Hoomi benötigt Kamerazugriff, um Codes zu scannen. Erteile die Berechtigung in den Einstellungen.';

  @override
  String get cameraPermissionCta => 'Einstellungen öffnen';

  @override
  String get cameraPermissionTitle => 'Kamerazugriff erforderlich';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get categories => 'Kategorien';

  @override
  String get category => 'Kategorie';

  @override
  String get changeItemPhoto => 'Change Item Photo';

  @override
  String get changePasswordAction => 'Change Password';

  @override
  String get changePasswordError =>
      'Hoomi konnte dein Passwort nicht ändern. Prüfe dein aktuelles Passwort und versuche es erneut.';

  @override
  String get changePasswordTileLabel => 'Passwort ändern';

  @override
  String get changePasswordTitle => 'Passwort ändern';

  @override
  String get checkServerConnection => 'Serververbindung prüfen';

  @override
  String get choresModule => 'Chores';

  @override
  String get closeAttachments => 'Anhänge schließen';

  @override
  String get closeScannerSemantic => 'Scanner schließen';

  @override
  String get collectionCurrencyLabel => 'Währung';

  @override
  String get collectionCurrencyRequired => 'Wähle eine Währung aus.';

  @override
  String get collectionLoadError =>
      'Die Sammlungseinstellungen konnten nicht geladen werden. Ziehe zum Aktualisieren nach unten.';

  @override
  String get collectionNameLabel => 'Name der Sammlung';

  @override
  String get collectionNameRequired => 'Gib einen Sammlungsnamen ein.';

  @override
  String get collectionSaveButton => 'Speichern';

  @override
  String get collectionSaveSuccess => 'Sammlungseinstellungen gespeichert.';

  @override
  String get collectionSettingsTile => 'Sammlung';

  @override
  String get collectionSettingsTitle => 'Sammlungseinstellungen';

  @override
  String get collectionWarrantyDaysRange => 'Gib eine Zahl von 0 bis 365 ein.';

  @override
  String get collectionsModule => 'Sammlungen';

  @override
  String get currencyAed => 'AED — VAE-Dirham';

  @override
  String get currencyCny => 'CNY — Chinesischer Yuan';

  @override
  String get currencyEgp => 'EGP — Ägyptisches Pfund';

  @override
  String get currencyEur => 'EUR — Euro';

  @override
  String get currencyGbp => 'GBP — Britisches Pfund';

  @override
  String get currencyInr => 'INR — Indische Rupie';

  @override
  String get currencyJpy => 'JPY — Japanischer Yen';

  @override
  String get currencySar => 'SAR — Saudi-Riyal';

  @override
  String get currencyTry => 'TRY — Türkische Lira';

  @override
  String get currencyUsd => 'USD — US-Dollar';

  @override
  String get columns => 'Spalten';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonClear => 'Leeren';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonCopied => 'Kopiert';

  @override
  String get commonCopy => 'Kopieren';

  @override
  String get commonLoading => 'Wird geladen...';

  @override
  String get commonMore => 'Mehr';

  @override
  String get commonOptional => 'optional';

  @override
  String get commonRetry => 'Wiederholen';

  @override
  String get commonActionFailed =>
      'Etwas ist schiefgelaufen. Versuche es erneut.';

  @override
  String get commonSave => 'Speichern';

  @override
  String get conditionFair => 'Akzeptabel';

  @override
  String get conditionGood => 'Gut';

  @override
  String get conditionHistoryEmptyBody =>
      'Zustandsänderungen dieses Gegenstands erscheinen hier, sobald sie erfasst werden.';

  @override
  String get conditionHistoryEmptyTitle => 'Noch kein Zustandsverlauf';

  @override
  String get conditionHistoryLoadError =>
      'Hoomi konnte den Zustandsverlauf nicht laden. Prüfe die Verbindung und versuch es erneut.';

  @override
  String get conditionHistoryReloadAction => 'Zustandsverlauf neu laden';

  @override
  String get conditionNew => 'Neu';

  @override
  String get conditionPoor => 'Schlecht';

  @override
  String get confirmNewPasswordLabel => 'Neues Passwort bestätigen';

  @override
  String get confirmPasswordLabel => 'Passwort bestätigen';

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
  String get connected => 'Verbunden';

  @override
  String get connectionChecking => 'Serververbindung wird geprüft …';

  @override
  String get copyItemLinkTooltip => 'Link zum Gegenstand kopieren';

  @override
  String get couldNotLoadCalendarEvents =>
      'Could not load calendar events. Pull to refresh.';

  @override
  String get couldNotLoadLocation =>
      'Could not load location. Pull to refresh.';

  @override
  String get couldNotLoadTags =>
      'Tags konnten nicht geladen werden. Zum Aktualisieren nach unten ziehen.';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get createAccountCta => 'Konto erstellen';

  @override
  String get createdAt => 'Erstellt';

  @override
  String get createSubItemMenuLabel => 'Untergeordneten Gegenstand erstellen';

  @override
  String get currenciesBootstrapErrorBody =>
      'Wir müssen die Währungsliste laden, bevor du fortfahren kannst. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get currenciesBootstrapErrorTitle =>
      'Währungen konnten nicht geladen werden';

  @override
  String get currenciesBootstrapLoading => 'Währungen werden geladen...';

  @override
  String get currentPasswordLabel => 'Aktuelles Passwort';

  @override
  String get customFieldsSection => 'Benutzerdefinierte Felder';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get dashboard3dPrinting => '3D-Druck';

  @override
  String get dashboardComingSoon => 'Demnächst verfügbar';

  @override
  String get dashboardError =>
      'Hoomi konnte dein Dashboard nicht laden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get dashboardGreetingWithoutUser => 'Guten Morgen';

  @override
  String dashboardGreetingWithUser(String firstName) {
    return 'Guten Morgen, $firstName';
  }

  @override
  String get dashboardHomeInventory => 'Inventar deines Zuhauses';

  @override
  String get dashboardHomePulse => 'Zuhause im Überblick';

  @override
  String get dashboardHeroTotalValue => 'Gesamtwert';

  @override
  String dashboardHeroValueCaption(String currency) {
    return 'Summe der Kaufpreise · $currency';
  }

  @override
  String get dashboardTagsStat => 'Tags';

  @override
  String get dashboardInventorySnapshot => 'Inventar-Überblick';

  @override
  String get dashboardLoading => 'Dein Dashboard wird geladen …';

  @override
  String get dashboardLocations => 'Orte';

  @override
  String dashboardMaintenanceAlertSemantics(String itemName, String status) {
    return 'Wartungshinweis für $itemName. Status: $status.';
  }

  @override
  String get dashboardMaintenanceCostsLabel => 'Wartungskosten';

  @override
  String get dashboardMaintenanceDue => 'Fällige Wartungen';

  @override
  String get dashboardMaintenanceEmptyBody =>
      'Artikel mit anstehender Wartung erscheinen hier, sobald sie Aufmerksamkeit brauchen.';

  @override
  String get dashboardMaintenanceEmptyTitle => 'Keine Wartung fällig';

  @override
  String get dashboardMaintenanceError =>
      'Wartungshinweise konnten nicht geladen werden. Aktualisiere diesen Bereich.';

  @override
  String get dashboardMaintenanceRetry => 'Wartungshinweise neu laden';

  @override
  String get dashboardMaintenanceStatusOverdue => 'Überfällig';

  @override
  String get dashboardMaintenanceStatusUpcoming => 'Anstehend';

  @override
  String get dashboardMaintenanceTitle => 'Wartungswarnungen';

  @override
  String get dashboardMoreActions => 'Weitere Aktionen';

  @override
  String get dashboardNoActiveShoppingList => 'Keine aktive Einkaufsliste';

  @override
  String get dashboardPantryExpiryEmpty =>
      'In den nächsten 7 Tagen läuft nichts ab';

  @override
  String dashboardShoppingProgress(int checked, int total) {
    return '$checked von $total Artikeln abgehakt';
  }

  @override
  String get dashboardShoppingQuickAddHint => 'Artikel hinzufügen…';

  @override
  String dashboardUtilitiesLastReading(String date) {
    return 'Letzte Ablesung: $date';
  }

  @override
  String get dashboardPantryExpiryTitle => 'Ablauf im Vorrat';

  @override
  String get dashboardPantrySnapshot => 'Vorrat-Schnappschuss';

  @override
  String get dashboardPlaceholderBody =>
      'Hier erscheint bald der Überblick über dein Inventar.';

  @override
  String get dashboardPlaceholderTitle => 'Dashboard folgt';

  @override
  String get dashboardRecentEmptyBody =>
      'Neue Artikel erscheinen hier, sobald sie hinzugefügt wurden.';

  @override
  String get dashboardRecentEmptyTitle => 'Noch keine Artikel';

  @override
  String get dashboardRecentError =>
      'Neueste Artikel konnten nicht geladen werden. Aktualisiere diesen Bereich.';

  @override
  String get dashboardRecentItems => 'Neueste Artikel';

  @override
  String get dashboardRecentRetry => 'Neueste Artikel neu laden';

  @override
  String get dashboardRefresh => 'Dashboard aktualisieren';

  @override
  String get dashboardRefreshing => 'Dashboard-Daten werden aktualisiert';

  @override
  String get dashboardSeeAll => 'Alle anzeigen';

  @override
  String get dashboardExpensesLoadError =>
      'Deine Ausgaben konnten nicht geladen werden.';

  @override
  String dashboardBudgetUsedSemantics(String name, String percent) {
    return '$name: $percent des Budgets verbraucht';
  }

  @override
  String get dashboardBudgetOverLimit => 'Budget überschritten';

  @override
  String get dashboardBudgetNoProgress => 'Fortschritt nicht verfügbar';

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
      other: 'vor $count Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String dashboardLowBalanceSemantics(String account, String amount) {
    return '$account: Kontostand $amount';
  }

  @override
  String dashboardWarrantyDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Tage',
      one: 'Noch 1 Tag',
      zero: 'Läuft heute ab',
    );
    return '$_temp0';
  }

  @override
  String get dashboardWarrantyExpired => 'Abgelaufen';

  @override
  String get dashboardChartOther => 'Sonstige';

  @override
  String dashboardChartMoreValues(int count) {
    return 'und $count weitere';
  }

  @override
  String dashboardLentCountSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände verliehen',
      one: '1 Gegenstand verliehen',
      zero: 'Keine Gegenstände verliehen',
    );
    return '$_temp0';
  }

  @override
  String dashboardLentDueBack(String date) {
    return 'Rückgabe bis $date';
  }

  @override
  String get dashboardMaintenanceNoDate => 'Kein Datum';

  @override
  String get dashboardRetry => 'Dashboard neu laden';

  @override
  String dashboardShoppingListItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
      zero: 'Keine Artikel',
    );
    return '$_temp0';
  }

  @override
  String get dashboardStatsError =>
      'Inventarstatistiken konnten nicht geladen werden. Aktualisiere das Dashboard.';

  @override
  String get dashboardStatsRetry => 'Statistiken neu laden';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardTopValueAssets => 'Wertvollste Artikel';

  @override
  String get dashboardTotalItems => 'Artikel gesamt';

  @override
  String get dashboardTotalValue => 'Gesamtwert';

  @override
  String get dashboardUpcomingMaintenanceLabel => 'Anstehende Wartungen';

  @override
  String get dashboardWarrantyPulse => 'Garantie-Übersicht';

  @override
  String get dashboardWelcomeBack => 'Willkommen zurück';

  @override
  String get days => 'Tage';

  @override
  String get decreaseQuantityTooltip => 'Menge verringern';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteAttachment => 'Anhang löschen';

  @override
  String get deleteItemAction => 'Delete Item';

  @override
  String get deleteItemBody =>
      'Delete this item from your inventory? This action cannot be undone.';

  @override
  String get deleteItemError => 'Gegenstand konnte nicht gelöscht werden';

  @override
  String get deleteItemSuccess => 'Item deleted';

  @override
  String deleteItemTitle(String itemName) {
    return '$itemName löschen';
  }

  @override
  String get description => 'Beschreibung';

  @override
  String get desktopLookupButton => 'Nachschlagen';

  @override
  String get desktopLookupEmptyValidation =>
      'Gib einen Barcode- oder QR-Wert ein, um fortzufahren.';

  @override
  String get desktopLookupNoMatch => 'No item matched that code.';

  @override
  String get desktopScannerBody =>
      'Gib auf diesem Gerät einen Barcode- oder QR-Wert manuell ein.';

  @override
  String get desktopScannerTitle =>
      'Kamerascannen ist auf Mobilgeräten verfügbar';

  @override
  String get dismiss => 'Schließen';

  @override
  String get displayNameLabel => 'Anzeigename';

  @override
  String get downloadAttachment => 'Anhang herunterladen';

  @override
  String get drawerSubAccounts => 'Konten';

  @override
  String get drawerSubBudgets => 'Budgets';

  @override
  String get drawerSubCategories => 'Kategorien';

  @override
  String get drawerSubExpensesSub => 'Ausgaben';

  @override
  String get drawerSubFormat => 'Format';

  @override
  String get drawerSubLocations => 'Standorte';

  @override
  String get drawerSubManufacturers => 'Hersteller';

  @override
  String get drawerSubMap => 'Karte';

  @override
  String get drawerSubMaterials => 'Materialien';

  @override
  String get drawerSubOverview => 'Übersicht';

  @override
  String get drawerSubPrinters => 'Drucker';

  @override
  String get drawerSubSettings => 'Einstellungen';

  @override
  String get drawerSubSpools => 'Spulen / Flaschen';

  @override
  String get drawerSubStatistics => 'Statistik';

  @override
  String get drawerSubSubscriptions => 'Abonnements';

  @override
  String get drawerSubTags => 'Tags';

  @override
  String get drawerSubTemplates => 'Vorlagen';

  @override
  String get drawerSubTransactions => 'Transaktionen';

  @override
  String get duplicateItemConfirm => 'Duplizieren';

  @override
  String get duplicateItemCopyAttachments => 'Anhänge kopieren';

  @override
  String get duplicateItemCopyChildren => 'Copy sub-items';

  @override
  String get duplicateItemCopyCustomFields =>
      'Benutzerdefinierte Felder kopieren';

  @override
  String get duplicateItemCopyMaintenance => 'Wartungseinträge kopieren';

  @override
  String get duplicateItemDialogBody =>
      'Wähle, was in den neuen Gegenstand kopiert werden soll.';

  @override
  String get duplicateItemDialogTitle => 'Gegenstand duplizieren';

  @override
  String get duplicateItemKeepOriginal => 'Keep original';

  @override
  String get duplicateItemMenuLabel => 'Gegenstand duplizieren';

  @override
  String get duplicateItemNameSuffix => 'Name suffix';

  @override
  String get duplicateItemQuantityBehavior => 'Quantity behavior';

  @override
  String get duplicateItemQuantityKeep => 'Keep original quantity';

  @override
  String get duplicateItemQuantityReset => 'Set to 1';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get editProfileAction => 'Bearbeiten';

  @override
  String get editProfileError =>
      'Hoomi konnte dein Profil nicht aktualisieren. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get editProfileTitle => 'Profil bearbeiten';

  @override
  String get email => 'E-Mail';

  @override
  String get emailAddressLabel => 'E-Mail-Adresse';

  @override
  String get emailInvalidFormat => 'Gib eine gültige E-Mail-Adresse ein';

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
  String get expensesAddWalletCta => 'Geldbörse hinzufügen';

  @override
  String get expensesAddWalletTitle => 'Geldbörse hinzufügen';

  @override
  String get expensesAddWalletTooltip => 'Geldbörse hinzufügen';

  @override
  String get expensesArchivedBadge => 'Archived';

  @override
  String get expensesArchiveWalletBody =>
      'Archivierte Geldbörsen werden in aktiven Ansichten ausgeblendet. Du kannst sie jederzeit wiederherstellen.';

  @override
  String get expensesArchiveWalletCancel => 'Geldbörse behalten';

  @override
  String get expensesArchiveWalletConfirm => 'Geldbörse archivieren';

  @override
  String get expensesArchiveWalletError =>
      'Geldbörse konnte nicht archiviert werden. Versuche es erneut.';

  @override
  String get expensesArchiveWalletTitle => 'Geldbörse archivieren?';

  @override
  String get expensesArchiveWalletTooltip => 'Geldbörse archivieren';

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
  String get expensesCalculatorConfirm => 'Ergebnis übernehmen';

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
      'Das kann nicht rückgängig gemacht werden. Alle Daten der Geldbörse werden entfernt.';

  @override
  String get expensesDeleteWalletCancel => 'Geldbörse behalten';

  @override
  String get expensesDeleteWalletConfirm => 'Geldbörse löschen';

  @override
  String get expensesDeleteWalletTitle => 'Geldbörse löschen?';

  @override
  String get expensesDeleteWalletTooltip => 'Geldbörse löschen';

  @override
  String get expensesEditCategoryTitle => 'Edit Category';

  @override
  String get expensesEditTemplateCta => 'Edit Template';

  @override
  String get expensesEditWalletTitle => 'Geldbörse bearbeiten';

  @override
  String get expensesEditWalletTooltip => 'Geldbörse bearbeiten';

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
  String get expensesExchangeRateHistoryCta => 'Verlauf';

  @override
  String get expensesExchangeRateHistoryEmpty => 'Noch kein Verlauf';

  @override
  String get expensesExchangeRateHistoryTitle => 'Kursverlauf';

  @override
  String get expensesExchangeRateLoadError =>
      'Wechselkurse konnten nicht geladen werden.';

  @override
  String get expensesExchangeRateRangeChip1Y => '1J';

  @override
  String get expensesExchangeRateRangeChip24H => '24 Std.';

  @override
  String get expensesExchangeRateRangeChip30D => '30T';

  @override
  String get expensesExchangeRateRangeChip7D => '7T';

  @override
  String get expensesExchangeRateRangeChip90D => '90T';

  @override
  String get expensesExchangeRateRefreshCta => 'Aktualisieren';

  @override
  String get expensesExchangeRateRefreshError =>
      'Aktualisierung über den Zentralbank-Feed fehlgeschlagen. Versuche es später erneut.';

  @override
  String expensesExchangeRateRefreshSuccess(int count, String s) {
    return 'Refreshed from $count source$s';
  }

  @override
  String get expensesExchangeRatesEmpty => 'Noch keine Wechselkurse';

  @override
  String get expensesExchangeRatesEmptyBody =>
      'Pull to refresh once you\'ve added accounts in multiple currencies.';

  @override
  String get expensesExchangeRateSetCancel => 'Abbrechen';

  @override
  String get expensesExchangeRateSetCta => 'Eigener Kurs';

  @override
  String get expensesExchangeRateSetDialogTitle => 'Eigenen Kurs festlegen';

  @override
  String get expensesExchangeRateSetFromLabel => 'Von';

  @override
  String get expensesExchangeRateSetRateHint => 'z. B. 1,10';

  @override
  String get expensesExchangeRateSetRateLabel => 'Kurs';

  @override
  String get expensesExchangeRateSetRequired =>
      'From, to, and rate are required.';

  @override
  String get expensesExchangeRateSetSave => 'Speichern';

  @override
  String get expensesExchangeRateSetSaved => 'Eigener Kurs gespeichert';

  @override
  String get expensesExchangeRateSetSaveError =>
      'Der eigene Kurs konnte nicht gespeichert werden.';

  @override
  String get expensesExchangeRateSetToLabel => 'Nach';

  @override
  String get expensesExchangeRateSourceCustom => 'Eigener';

  @override
  String get expensesExchangeRatesTitle => 'Wechselkurse';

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
  String get expensesExplorersTitle => 'Explorer';

  @override
  String get expensesExplorerTypeLabel => 'Transaction type';

  @override
  String get expensesFormatCalendarGregorian => 'Gregorianisch';

  @override
  String get expensesFormatCalendarJalali => 'Jalali';

  @override
  String get expensesFormatCalendarLabel => 'Kalendersystem';

  @override
  String get expensesFormatCalendarLunar => 'Lunar-Annotation';

  @override
  String get expensesFormatDateFormatHelper => 'z.B. yyyy-MM-dd, dd.MM.yyyy';

  @override
  String get expensesFormatDateFormatLabel => 'Datumsformat';

  @override
  String get expensesFormatDateSection => 'Datum & Uhrzeit';

  @override
  String get expensesFormatDecimalPrecisionLabel => 'Dezimalstellen';

  @override
  String get expensesFormatFirstDayLabel => 'Erster Wochentag';

  @override
  String get expensesFormatFirstDayMonday => 'Montag';

  @override
  String get expensesFormatFirstDaySunday => 'Sonntag';

  @override
  String get expensesFormatFiscalYearNone => 'Nicht gesetzt';

  @override
  String get expensesFormatFiscalYearSection => 'Geschäftsjahr';

  @override
  String get expensesFormatFiscalYearStartLabel => 'Startmonat';

  @override
  String get expensesFormatFiscalYearLabel => 'Geschäftsjahr';

  @override
  String get expensesClustersTitle => 'Händler-Cluster';

  @override
  String get expensesClustersEmpty => 'Keine Cluster zur Überprüfung.';

  @override
  String get expensesClustersStatusFilter => 'Status';

  @override
  String get expensesClusterAcceptTitle => 'Cluster annehmen';

  @override
  String get expensesClusterAcceptCanonicalNameLabel => 'Kanonischer Name';

  @override
  String get expensesClusterAcceptCanonicalNameRequired =>
      'Kanonischer Name ist erforderlich';

  @override
  String get expensesClusterAcceptCategoryOptional => 'Kategorie-ID (optional)';

  @override
  String expensesClusterMembers(int memberCount, int transactionCount) {
    return '$memberCount Mitglieder · $transactionCount Buchungen';
  }

  @override
  String get expensesClusterAlreadyProcessed =>
      'Dieser Cluster wurde bereits verarbeitet.';

  @override
  String get expensesClusterNotFound => 'Cluster nicht gefunden.';

  @override
  String get expensesNormalizationRulesTitle => 'Normalisierungsregeln';

  @override
  String get expensesNormalizationRulesEmpty =>
      'Noch keine Normalisierungsregeln.';

  @override
  String get expensesNormalizationRulesActiveToggle => 'Aktiv';

  @override
  String get expensesNormalizationRulesColPattern => 'Quellmuster';

  @override
  String get expensesNormalizationRulesColReplacement => 'Ersetzung';

  @override
  String get expensesNormalizationRulesColTarget => 'Zielfeld';

  @override
  String get expensesEnvelopesTitle => 'Umschläge';

  @override
  String moneyCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kategorien',
      one: '1 Kategorie',
      zero: 'Keine Kategorien',
    );
    return '$_temp0';
  }

  @override
  String moneyEnvelopesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Umschläge',
      one: '1 Umschlag',
      zero: 'Keine Umschläge',
    );
    return '$_temp0';
  }

  @override
  String moneyTagsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gruppen',
      one: '1 Gruppe',
      zero: 'Keine Gruppen',
    );
    return '$_temp0';
  }

  @override
  String get expensesEnvelopesEmpty =>
      'Noch keine Umschläge. Erstelle einen, um zu budgetieren.';

  @override
  String get expensesEnvelopesAdd => 'Neuer Umschlag';

  @override
  String get expensesEnvelopeStatusFilter => 'Status';

  @override
  String get expensesEnvelopeShowArchived => 'Archivierte anzeigen';

  @override
  String get expensesEnvelopeKindGoal => 'Ziel';

  @override
  String get expensesEnvelopeKindExpense => 'Ausgabe';

  @override
  String get expensesEnvelopeCadenceMonthly => 'Monatlich';

  @override
  String get expensesEnvelopeCadenceBiweekly => 'Zweiwöchentlich';

  @override
  String get expensesEnvelopeCadenceWeekly => 'Wöchentlich';

  @override
  String get expensesEnvelopeFormNameLabel => 'Name';

  @override
  String get expensesEnvelopeFormTargetLabel => 'Zielbetrag (Cent)';

  @override
  String get expensesEnvelopeFormCurrencyLabel => 'Währung (ISO 4217)';

  @override
  String get expensesEnvelopeFormFundingAccountLabel => 'Finanzierungskonto-ID';

  @override
  String get expensesEnvelopeFormDueDateLabel => 'Fälligkeitsdatum';

  @override
  String get expensesEnvelopeFormRolloverLabel => 'Überschuss übertragen';

  @override
  String get expensesEnvelopeFormNotesLabel => 'Notizen';

  @override
  String get expensesEnvelopeFormValidationRequired => 'Erforderlich';

  @override
  String get expensesEnvelopeForecastTitle => 'Prognose';

  @override
  String get expensesEnvelopeForecastBehind => 'Zurück';

  @override
  String get expensesEnvelopeForecastOnTrack => 'Im Plan';

  @override
  String get expensesEnvelopeForecastAhead => 'Voraus';

  @override
  String get expensesEnvelopeFundingEventsTitle => 'Finanzierungsereignisse';

  @override
  String get expensesEnvelopeFundingEventApplied => 'Angewendet';

  @override
  String get expensesEnvelopeFundingEventSkipped => 'Übersprungen';

  @override
  String get expensesEnvelopeFundingEventPending => 'Ausstehend';

  @override
  String get expensesEnvelopeArchiveTitle => 'Umschlag archivieren';

  @override
  String get expensesEnvelopeArchiveBody =>
      'Dies ist eine unwiderrufliche Soft-Archivierung. Der Umschlag wird aus der Standardliste ausgeblendet.';

  @override
  String get expensesEnvelopeCurrentBalance => 'Aktueller Saldo';

  @override
  String get expensesEnvelopeTargetAmount => 'Ziel';

  @override
  String get expensesEnvelopeSavedSuccess => 'Umschlag gespeichert';

  @override
  String get expensesEnvelopeArchivedSuccess => 'Umschlag archiviert';

  @override
  String get expensesFormatLoadError =>
      'Formateinstellungen konnten nicht geladen werden.';

  @override
  String get expensesFormatNegativeFormatLabel => 'Negativformat';

  @override
  String get expensesFormatNegativeMinus => '-10';

  @override
  String get expensesFormatNegativeNone => '10';

  @override
  String get expensesFormatNegativeParens => '(10)';

  @override
  String get expensesFormatNumberFormatHelper => 'z.B. 1.234,56';

  @override
  String get expensesFormatNumberFormatLabel => 'Zahlenformat';

  @override
  String get expensesFormatNumberSection => 'Zahlen';

  @override
  String get expensesFormatSavedSuccess => 'Formateinstellungen gespeichert';

  @override
  String get expensesFormatSaveError =>
      'Formateinstellungen konnten nicht gespeichert werden.';

  @override
  String get expensesFormatTime12h => '12-Stunden';

  @override
  String get expensesFormatTime24h => '24-Stunden';

  @override
  String get expensesFormatTimeFormatLabel => 'Zeitformat';

  @override
  String get expensesFormatTitle => 'Formateinstellungen';

  @override
  String get expensesFormatSubtitle =>
      'Passen Sie Datums-, Uhrzeit-, Zahlen- und Geschäftsjahr-Formate für Ihre Gruppe an.';

  @override
  String get expensesFormatPreviewSection => 'Live-Vorschau';

  @override
  String get expensesFormatPreviewSubtitle =>
      'Beispielanzeige Ihrer aktuellen Formatierungseinstellungen';

  @override
  String get expensesFormatPreviewDate => 'Beispieldatum';

  @override
  String get expensesFormatPreviewTime => 'Beispieluhrzeit';

  @override
  String get expensesFormatPreviewNumber => 'Beispielzahl';

  @override
  String get expensesFormatPreviewNegative => 'Beispiel Negativzahl';

  @override
  String get expensesFormatReset => 'Entwurf zurücksetzen';

  @override
  String get expensesFormatPresetsLabel => 'Häufige Vorlagen';

  @override
  String get expensesFormatRetry => 'Wiederholen';

  @override
  String get expensesFormatMonthJan => 'Januar (1)';

  @override
  String get expensesFormatMonthFeb => 'Februar (2)';

  @override
  String get expensesFormatMonthMar => 'März (3)';

  @override
  String get expensesFormatMonthApr => 'April (4)';

  @override
  String get expensesFormatMonthMay => 'Mai (5)';

  @override
  String get expensesFormatMonthJun => 'Juni (6)';

  @override
  String get expensesFormatMonthJul => 'Juli (7)';

  @override
  String get expensesFormatMonthAug => 'August (8)';

  @override
  String get expensesFormatMonthSep => 'September (9)';

  @override
  String get expensesFormatMonthOct => 'Oktober (10)';

  @override
  String get expensesFormatMonthNov => 'November (11)';

  @override
  String get expensesFormatMonthDec => 'Dezember (12)';

  @override
  String get expensesSettingsTitle => 'Einstellungen';

  @override
  String get expensesSettingsTabTags => 'Tags';

  @override
  String get expensesSettingsTabTemplates => 'Vorlagen';

  @override
  String get expensesSettingsTabExchangeRates => 'Wechselkurse';

  @override
  String get expensesSettingsTabExplorer => 'Explorer';

  @override
  String get expensesSettingsTabImport => 'Import';

  @override
  String get expensesSettingsTabPreferences => 'Einstellungen';

  @override
  String get expensesSettingsSaveCta => 'Speichern';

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
  String get expensesImportJobQueued => 'Import eingereiht';

  @override
  String get expensesImportJobProcessing => 'Wird verarbeitet…';

  @override
  String get expensesImportJobCompleted => 'Import abgeschlossen';

  @override
  String get expensesImportJobFailed => 'Import fehlgeschlagen';

  @override
  String get expensesImportJobCancelled => 'Import abgebrochen';

  @override
  String get expensesImportJobStalled =>
      'Import hängt — Server reagiert nicht. Bitte erneut versuchen.';

  @override
  String get expensesImportJobRetry => 'Erneut versuchen';

  @override
  String expensesImportJobProgress(
    int rowsProcessed,
    int totalRows,
    int inserted,
    int skipped,
    int failed,
  ) {
    return 'Verarbeitet $rowsProcessed/$totalRows · eingefügt $inserted, übersprungen $skipped, fehlgeschlagen $failed';
  }

  @override
  String get expensesImportRollback => 'Rückgängig machen';

  @override
  String get expensesImportRollbackConfirm =>
      'Diesen Importstapel rückgängig machen?';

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
  String get expensesImportTabClusters => 'Cluster';

  @override
  String get expensesImportClustersHeading => 'Ausstehende Händler-Cluster';

  @override
  String get expensesImportClustersDescription =>
      'Jede Zusammenfassung gruppiert ähnliche Händlerbeschreibungen. Akzeptiere, um sie zu einer Normalisierungsregel zu befördern, oder lehne sie ab, um die Originale beizubehalten.';

  @override
  String get expensesImportClustersStatusPending => 'Ausstehend';

  @override
  String get expensesImportClustersStatusAccepted => 'Akzeptiert';

  @override
  String get expensesImportClustersStatusRejected => 'Abgelehnt';

  @override
  String get expensesImportClustersAccept => 'Akzeptieren';

  @override
  String get expensesImportClustersReject => 'Ablehnen';

  @override
  String get expensesImportClustersNoCanonical =>
      '(kein kanonischer Vorschlag)';

  @override
  String get expensesImportClustersMembers => 'Mitglieder';

  @override
  String get expensesImportNormalizationRulesHeading =>
      'Aktive Normalisierungsregeln';

  @override
  String get expensesImportNormalizationRulesDescription =>
      'Regeln aus akzeptierten Clustern. Jede Regel überschreibt die Händlerspalte für jedes beibehaltene Mitglied des Ursprungsstapels.';

  @override
  String get expensesImportNormalizationRulesEmpty =>
      'Noch keine Normalisierungsregeln. Akzeptiere einen Cluster, um eine zu erstellen.';

  @override
  String get expensesImportClusterAcceptSuccess =>
      'Cluster akzeptiert — Normalisierungsregel erstellt.';

  @override
  String get expensesImportClusterRejectSuccess =>
      'Cluster abgelehnt — keine Normalisierungsregel erstellt.';

  @override
  String get expensesImportTemplateDownload => 'Download CSV template';

  @override
  String get expensesImportTitle => 'Import';

  @override
  String get expensesImportSubtitle =>
      'Importiere Transaktionen aus CSV-, OFX- oder QIF-Dateien, verwalte Stapel und konfiguriere Empfänger-Regeln.';

  @override
  String expensesImportPreviewSummary(int totalRows, int showingRows) {
    return 'Gesamt: $totalRows · Angezeigt: $showingRows';
  }

  @override
  String get expensesImportColumnDate => 'Datum';

  @override
  String get expensesImportColumnAmount => 'Betrag';

  @override
  String get expensesImportColumnCurrency => 'Wäh.';

  @override
  String get expensesImportColumnDescription => 'Beschreibung';

  @override
  String get expensesImportColumnType => 'Typ';

  @override
  String get expensesImportColumnCategory => 'Kategorie';

  @override
  String get expensesImportBatchStatusCompleted => 'Abgeschlossen';

  @override
  String expensesImportBatchDetails(
    String format,
    int rowCount,
    String importedAt,
  ) {
    return '$format · $rowCount Zeilen · $importedAt';
  }

  @override
  String get expensesImportRuleDeleteConfirmTitle => 'Diese Regel löschen?';

  @override
  String get expensesImportRuleDeleteConfirmBody =>
      'Diese Regel wird dauerhaft gelöscht und gilt nicht mehr für zukünftige Importe.';

  @override
  String expensesImportRuleDetails(String category, int priority) {
    return 'Kategorie: $category · Priorität $priority';
  }

  @override
  String expensesImportTemplateReady(int length) {
    return 'Vorlage bereit ($length Zeichen)';
  }

  @override
  String get expensesImportTemplateEmpty => 'Leere Vorlage';

  @override
  String get expensesImportRollbackSuccess => 'Importstapel zurückgesetzt';

  @override
  String get expensesImportDismiss => 'Schließen';

  @override
  String get expensesImportRetry => 'Erneut versuchen';

  @override
  String get expensesSettingsSubtitle =>
      'Verwalte Ausgabeneinstellungen, Schlagwörter, Vorlagen, Wechselkurse, Explorer und Importoptionen.';

  @override
  String get expensesLowBalanceTitle => 'Low balance';

  @override
  String get expensesMapLoadError =>
      'Kartenpunkte konnten nicht geladen werden.';

  @override
  String get expensesMapOpenExternal => 'In OpenStreetMap öffnen';

  @override
  String get expensesMapPointsEmpty => 'Keine geo-lokalisierten Transaktionen.';

  @override
  String get expensesMapTitle => 'Kartenansicht';

  @override
  String get expensesMcpCapabilitiesSection => 'Funktionen';

  @override
  String get expensesMcpConnectHelpBody =>
      'Senden Sie JSON-RPC-2.0-POST-Anfragen mit Ihrem Bearer-Token im Authorization-Header. Verwenden Sie \'tools/list\' zum Auflisten und \'tools/call\' zum Ausführen.';

  @override
  String get expensesMcpCopyEndpoint => 'Endpunkt kopieren';

  @override
  String get expensesMcpEndpointSection => 'Endpunkt';

  @override
  String get expensesMcpHowToConnectSection => 'Verbindung herstellen';

  @override
  String get expensesMcpNoTools => 'Keine Tools vom Server gemeldet.';

  @override
  String get expensesMcpProtocolSection => 'Protokoll';

  @override
  String get expensesMcpProtocolVersion => 'JSON-RPC-Version';

  @override
  String get expensesMcpSampleRequest => 'Beispielanfrage';

  @override
  String get expensesMcpTitle => 'MCP (KI-Assistenten)';

  @override
  String get expensesModule => 'Ausgaben';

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
  String get expensesReceiptScan => 'Beleg scannen';

  @override
  String get expensesReceiptScanError =>
      'Beleg konnte nicht gelesen werden. Bitte erneut versuchen.';

  @override
  String get expensesReceiptScanned => 'Belegdaten übernommen';

  @override
  String get expensesReceiptScanning => 'Beleg wird gelesen…';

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
  String get expensesTagsTitle => 'Schlagwörter';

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
  String get expensesTemplatesTitle => 'Vorlagen';

  @override
  String get expensesTransactionAddTitle => 'Transaktion hinzufügen';

  @override
  String get expensesTransactionAmountInvalid =>
      'Gib einen gültigen positiven Betrag ein';

  @override
  String get expensesTransactionAmountLabel => 'Betrag';

  @override
  String get expensesTransactionAmountRequired => 'Betrag ist erforderlich';

  @override
  String get expensesTransactionAttachmentDeleteConfirm => 'Remove Attachment';

  @override
  String get expensesTransactionAttachmentLabel => 'Anhang';

  @override
  String get expensesTransactionAttachmentPickCamera => 'Foto aufnehmen';

  @override
  String get expensesTransactionAttachmentPickFile => 'Pick Document';

  @override
  String get expensesTransactionAttachmentPickImage => 'Aus Galerie wählen';

  @override
  String get expensesTransactionAttachmentUploadError =>
      'Could not upload attachment. Try again.';

  @override
  String get expensesTransactionAttachmentUploading => 'Uploading receipt…';

  @override
  String get expensesTransactionCategoryLabel => 'Kategorie';

  @override
  String get expensesTransactionCategoryOptional => 'Kategorie (optional)';

  @override
  String get expensesTransactionDateLabel => 'Datum';

  @override
  String get expensesTransactionDeleteBody =>
      'Die Transaktion wird dauerhaft entfernt.';

  @override
  String get expensesTransactionDeleteCancel => 'Behalten';

  @override
  String get expensesTransactionDeleteConfirm => 'Löschen';

  @override
  String get expensesTransactionDeletedSuccess => 'Transaktion gelöscht';

  @override
  String get expensesTransactionDeleteError =>
      'Transaktion konnte nicht gelöscht werden. Bitte erneut versuchen.';

  @override
  String get expensesTransactionDeleteTitle => 'Transaktion löschen';

  @override
  String get expensesTransactionDestWalletLabel => 'Destination Wallet';

  @override
  String get expensesTransactionDestWalletRequired => 'Wähle ein Zielkonto';

  @override
  String get expensesTransactionDetailTitle => 'Transaktionsdetails';

  @override
  String get txDetailDetails => 'Details';

  @override
  String get txDetailPaidFrom => 'Bezahlt von';

  @override
  String get txDetailPaidInto => 'Eingegangen auf';

  @override
  String get txDetailBudget => 'Budget';

  @override
  String get txDetailReceipt => 'Beleg';

  @override
  String get txDetailReceiptEmpty =>
      'Fotografiere einen Beleg oder füge einen aus der Galerie hinzu';

  @override
  String get txDetailNote => 'Notiz';

  @override
  String get txDetailNoteSave => 'Notiz speichern';

  @override
  String get txDetailNoteSaved => 'Notiz gespeichert';

  @override
  String get txDetailNoteTooLong =>
      'Die Notiz darf höchstens 255 Zeichen lang sein.';

  @override
  String get expensesTransactionEditTitle => 'Transaktion bearbeiten';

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
  String get expensesTransactionListEmpty => 'Noch keine Transaktionen';

  @override
  String get expensesTransactionListEmptyBody =>
      'Erfasse deine erste Transaktion, um loszulegen.';

  @override
  String get expensesTransactionListLoadError =>
      'Transaktionen konnten nicht geladen werden. Bitte erneut versuchen.';

  @override
  String get expensesTransactionLoadError =>
      'Transaktion konnte nicht geladen werden. Bitte erneut versuchen.';

  @override
  String get expensesTransactionNotesHint => 'Optionale Notizen';

  @override
  String get expensesTransactionNotesLabel => 'Notizen';

  @override
  String get expensesTransactionPayeeHint => 'Who paid or received?';

  @override
  String get expensesTransactionPayeeLabel => 'Zahlungsempfänger';

  @override
  String get expensesTransactionSave => 'Transaktion speichern';

  @override
  String get expensesTransactionSaveChanges => 'Änderungen speichern';

  @override
  String get expensesTransactionSavedSuccess => 'Transaktion gespeichert';

  @override
  String get expensesTransactionSaveError =>
      'Transaktion konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get expensesTransactionsTitle => 'Alle Transaktionen';

  @override
  String get expensesTransactionTitle => 'Transactions';

  @override
  String get expensesTransactionToday => 'Heute';

  @override
  String get expensesTransactionTypeExpense => 'Ausgabe';

  @override
  String get expensesTransactionTypeFxTransfer => 'FX Transfer';

  @override
  String get expensesTransactionTypeIncome => 'Einnahme';

  @override
  String get expensesTransactionTypeLabel => 'Typ';

  @override
  String get expensesTransactionTypeModifyBalance => 'Saldo anpassen';

  @override
  String get expensesTransactionTypeLockedHint => 'Beim Bearbeiten gesperrt';

  @override
  String get expensesTransactionTypeTransfer => 'Überweisung';

  @override
  String get expensesTransactionUpdatedSuccess => 'Änderungen gespeichert';

  @override
  String get expensesTransactionViewTransactions => 'Transaktionen anzeigen';

  @override
  String get expensesTransactionWalletLabel => 'Konto';

  @override
  String get expensesTransactionWalletRequired => 'Wähle ein Konto';

  @override
  String get expensesTransactionYesterday => 'Gestern';

  @override
  String get expensesUnarchiveWalletTooltip => 'Geldbörse wiederherstellen';

  @override
  String get expensesWalletArchivedSuccess => 'Geldbörse archiviert';

  @override
  String get expensesWalletAccountTypeSingle => 'Single account';

  @override
  String get expensesWalletAccountTypeMulti => 'Account with sub-accounts';

  @override
  String get expensesWalletBalanceLabel => 'Kontostand';

  @override
  String get expensesWalletCurrencyHint => 'USD, EUR, CHF …';

  @override
  String get expensesWalletCurrencyInvalid =>
      'Gib einen gültigen dreistelligen Währungscode ein';

  @override
  String get expensesWalletCurrencyLabel => 'Währung';

  @override
  String get expensesWalletColorLabel => 'Farbe';

  @override
  String get expensesWalletDeletedSuccess => 'Geldbörse gelöscht';

  @override
  String get expensesWalletDeleteError =>
      'Geldbörse konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get expensesWalletLoadError =>
      'Geldbörse konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get expensesWalletNameHint => 'z. B. Hauptkonto';

  @override
  String get expensesWalletNameLabel => 'Name';

  @override
  String get expensesWalletInitialBalanceLabel => 'Anfangsbestand';

  @override
  String get expensesWalletInitialBalanceHint => 'z. B. 0,00';

  @override
  String get expensesWalletParentLabel => 'Übergeordnete Geldbörse';

  @override
  String get expensesWalletParentNone => 'Keine übergeordnete';

  @override
  String get expensesWalletNameRequired => 'Name ist erforderlich';

  @override
  String get expensesWalletNotesHint => 'Optionale Notizen';

  @override
  String get expensesWalletNotesLabel => 'Notizen';

  @override
  String get expensesWalletsArchivedEmpty => 'Keine archivierten Geldbörsen';

  @override
  String get expensesWalletsArchivedEmptyBody =>
      'Archivierte Geldbörsen erscheinen hier.';

  @override
  String get expensesWalletSave => 'Geldbörse speichern';

  @override
  String get expensesWalletSaveChanges => 'Änderungen speichern';

  @override
  String get expensesWalletSavedSuccess => 'Geldbörse gespeichert';

  @override
  String get expensesWalletSaveError =>
      'Geldbörse konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get expensesWalletsEmpty => 'Noch keine Geldbörsen';

  @override
  String get expensesWalletsEmptyBody =>
      'Füge eine Geldbörse hinzu, um dein Geld im Blick zu behalten.';

  @override
  String get expensesWalletsLoadError =>
      'Geldbörsen konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get expensesWalletsTabActive => 'Aktiv';

  @override
  String get expensesWalletsTabArchived => 'Archiviert';

  @override
  String get expensesWalletStatusLabel => 'Status';

  @override
  String get expensesWalletStatusActive => 'Aktiv';

  @override
  String get expensesWalletStatusArchived => 'Archiviert';

  @override
  String get expensesWalletStatusClosed => 'Geschlossen';

  @override
  String get expensesWalletTypeLabel => 'Art';

  @override
  String get expensesWalletsTitle => 'Geldbörsen';

  @override
  String get expensesWalletsFilterAll => 'Alle';

  @override
  String get expensesWalletsSearchHint => 'Geldbörsen suchen…';

  @override
  String get expensesWalletsSearchTooltip => 'Geldbörsen suchen';

  @override
  String get expensesWalletsSummaryTotal => 'Gesamtguthaben';

  @override
  String expensesWalletsSummaryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktive Geldbörsen',
      one: '1 Aktive Geldbörse',
    );
    return '$_temp0';
  }

  @override
  String get expensesWalletDetailsSection => 'Geldbörsendetails';

  @override
  String get expensesWalletQuickActions => 'Schnellaktionen';

  @override
  String get expensesWalletNoSearchResults =>
      'Keine Geldbörsen entsprechen der Suche';

  @override
  String get expensesWalletUnarchivedSuccess => 'Geldbörse wiederhergestellt';

  @override
  String get expensesWalletUpdatedSuccess => 'Änderungen gespeichert';

  @override
  String get expiry => 'Ablaufdatum';

  @override
  String get featureComingNext => 'Feature Coming Next';

  @override
  String get fileTooLargeAttachment =>
      'Der Anhang ist zu groß. Versuche eine kleinere Datei.';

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
      other: '$count aktive Filter',
      one: '1 aktiver Filter',
    );
    return '$_temp0';
  }

  @override
  String get foodAddBatch => 'Charge hinzufügen';

  @override
  String get foodAddItem => 'Lebensmittel hinzufügen';

  @override
  String get foodAuditActionColumn => 'Aktion';

  @override
  String get foodAuditActionConsumed => 'Verbraucht';

  @override
  String get foodAuditActionCreated => 'Erstellt';

  @override
  String get foodAuditActionDeleted => 'Gelöscht';

  @override
  String get foodAuditActionMoved => 'Verschoben';

  @override
  String get foodAuditActionRestocked => 'Nachgefüllt';

  @override
  String get foodAuditActionUpdated => 'Aktualisiert';

  @override
  String get foodAuditByLocation => 'Nach Ort';

  @override
  String get foodAuditClearFilters => 'Suche und Filter zurücksetzen';

  @override
  String get foodAuditClearSearch => 'Aktivitätssuche löschen';

  @override
  String get foodAuditDateColumn => 'Datum und Uhrzeit';

  @override
  String get foodAuditEmpty => 'Noch keine Aktivitätseinträge.';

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
  String get foodAuditFilterAction => 'Aktion';

  @override
  String get foodAuditFilterAllActions => 'Alle Aktionen';

  @override
  String get foodAuditFilteredEmptyBody =>
      'Ändere die Suche, Aktion oder den Zeitraum, um weitere Einträge zu sehen.';

  @override
  String get foodAuditFilteredEmptyTitle =>
      'Keine passenden Aktivitätseinträge';

  @override
  String get foodAuditFilterPeriod => 'Zeitraum';

  @override
  String get foodAuditGlobal => 'Protokoll';

  @override
  String get foodAuditHideFilters => 'Filter ausblenden';

  @override
  String get foodAuditItemColumn => 'Artikel';

  @override
  String get foodAuditItemTitle => 'Artikelaktivität';

  @override
  String get foodAuditLoadError =>
      'Das Aktivitätsprotokoll konnte nicht geladen werden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get foodAuditLoading => 'Aktivitätsprotokoll wird geladen…';

  @override
  String get foodAuditLoadMore => 'Mehr laden';

  @override
  String get foodAuditNotAvailable => 'Nicht verfügbar';

  @override
  String get foodAuditPeriodAll => 'Gesamter Zeitraum';

  @override
  String get foodAuditPeriodLastSevenDays => 'Letzte 7 Tage';

  @override
  String get foodAuditPeriodLastThirtyDays => 'Letzte 30 Tage';

  @override
  String get foodAuditPeriodToday => 'Heute';

  @override
  String get foodAuditRefreshError =>
      'Das Aktivitätsprotokoll konnte nicht aktualisiert werden. Bereits geladene Einträge werden weiterhin angezeigt.';

  @override
  String get foodAuditRefreshTooltip => 'Aktivitätsprotokoll aktualisieren';

  @override
  String foodAuditResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sichtbare Einträge',
      one: '1 sichtbarer Eintrag',
      zero: 'Keine sichtbaren Einträge',
    );
    return '$_temp0';
  }

  @override
  String get foodAuditSearchHint =>
      'Artikel, Aktionen, Kategorien oder Orte suchen…';

  @override
  String get foodAuditSearchLabel => 'Aktivitätsprotokoll durchsuchen';

  @override
  String get foodAuditShowFilters => 'Filter anzeigen';

  @override
  String get foodAuditSortAction => 'Aktion';

  @override
  String get foodAuditSortItem => 'Artikelname';

  @override
  String get foodAuditSortNewest => 'Neueste zuerst';

  @override
  String get foodAuditSortOldest => 'Älteste zuerst';

  @override
  String get foodAuditSortTooltip => 'Aktivitätseinträge sortieren';

  @override
  String get foodAuditTitle => 'Lebensmittel-Aktivitätsprotokoll';

  @override
  String get foodAuditUnknownAction => 'Sonstige Änderung';

  @override
  String get foodAuditViewGridTooltip => 'Rasteransicht';

  @override
  String get foodAuditViewListTooltip => 'Listenansicht';

  @override
  String get foodAuditViewTableTooltip => 'Tabellenansicht';

  @override
  String get foodBarcodeFilled => 'Artikeldetails aus dem Barcode übernommen';

  @override
  String get foodBarcodeHint => 'Barcode scannen oder eingeben';

  @override
  String get foodBarcodeManualEntry => 'Manuell eingeben';

  @override
  String get foodBarcodeScannerCameraErrorBody =>
      'Die Kamera konnte nicht gestartet werden. Prüfe, ob eine andere App sie verwendet, und versuche es erneut.';

  @override
  String get foodBarcodeScannerCameraErrorTitle => 'Kamera nicht verfügbar';

  @override
  String get foodBarcodeScannerHelp =>
      'Platziere einen Barcode mittig im Rahmen. Er wird automatisch gescannt.';

  @override
  String get foodBarcodeScannerManualBody =>
      'Tippe oder füge den unter dem Barcode gedruckten Wert ein.';

  @override
  String get foodBarcodeScannerManualTitle => 'Barcode eingeben';

  @override
  String get foodBarcodeScannerPermissionBody =>
      'Erlaube den Kamerazugriff zum Scannen oder gib den Barcode manuell ein.';

  @override
  String get foodBarcodeScannerProcessing => 'Barcode erkannt';

  @override
  String get foodBarcodeScannerSwitchCamera => 'Kamera wechseln';

  @override
  String get foodBarcodeScanning => 'Kamera auf den Barcode richten';

  @override
  String get foodBatchConsumed => 'Verbraucht';

  @override
  String get foodBatchesTitle => 'Chargen';

  @override
  String get foodBatchExpired => 'Abgelaufen';

  @override
  String foodBatchExpiresInDays(int count) {
    return 'Läuft in $count Tagen ab';
  }

  @override
  String foodBatchExpiresOn(String date) {
    return 'Läuft am $date ab';
  }

  @override
  String get foodBatchExpiresToday => 'Läuft heute ab';

  @override
  String get foodBatchExpiresTomorrow => 'Läuft morgen ab';

  @override
  String get foodBatchExpiryLabel => 'Ablaufdatum';

  @override
  String get foodBatchFormAddTitle => 'Lebensmittelcharge hinzufügen';

  @override
  String get foodBatchFormEditTitle => 'Lebensmittelcharge bearbeiten';

  @override
  String get foodBatchLotLabel => 'Losnummer';

  @override
  String get foodBatchManufacturerLabel => 'Hersteller';

  @override
  String get foodBatchNotesLabel => 'Chargennotizen';

  @override
  String get foodBatchNumberLabel => 'Chargennummer';

  @override
  String get foodBatchPriceInvalid => 'Gib einen Preis ab 0 ein';

  @override
  String get foodBatchPriceLabel => 'Preis';

  @override
  String get foodBatchPurchaseDateLabel => 'Kaufdatum';

  @override
  String foodBatchPurchasedOn(String date) {
    return 'Gekauft am $date';
  }

  @override
  String get foodBatchQuantityInvalid => 'Gib eine Menge größer als 0 ein';

  @override
  String get foodBatchQuantityLabel => 'Menge';

  @override
  String get foodBatchUnnamed => 'Unbenannte Charge';

  @override
  String get foodByLocationClearSearch => 'Standortsuche löschen';

  @override
  String get foodByLocationEmpty => 'Noch keine Standorte in Verwendung.';

  @override
  String get foodByLocationError => 'Standorte konnten nicht geladen werden.';

  @override
  String get foodByLocationFilterAll => 'Alle Standorte';

  @override
  String get foodByLocationFilterAssigned => 'Mit Standort';

  @override
  String get foodByLocationFilterUnassigned => 'Ohne Standort';

  @override
  String foodByLocationItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
      zero: 'Keine Artikel',
    );
    return '$_temp0';
  }

  @override
  String get foodByLocationItemsHeader => 'Artikel';

  @override
  String get foodByLocationLoading => 'Standorte werden geladen…';

  @override
  String foodByLocationLocationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Standorte',
      one: '1 Standort',
      zero: 'Keine Standorte',
    );
    return '$_temp0';
  }

  @override
  String get foodByLocationNoLocation => 'Kein Standort';

  @override
  String get foodByLocationNoResultsBody =>
      'Ändere die Suche oder die Filter, um weitere Standorte zu sehen.';

  @override
  String get foodByLocationNoResultsTitle => 'Keine passenden Standorte';

  @override
  String get foodByLocationOpen => 'Standort öffnen';

  @override
  String get foodByLocationRefreshTooltip => 'Standorte aktualisieren';

  @override
  String foodByLocationResultsCount(int shown, int total) {
    return '$shown von $total Standorten angezeigt';
  }

  @override
  String get foodByLocationRetry => 'Erneut versuchen';

  @override
  String get foodByLocationSearchHint => 'Standorte durchsuchen';

  @override
  String get foodByLocationSortAscending => 'Aufsteigend sortieren';

  @override
  String get foodByLocationSortDescending => 'Absteigend sortieren';

  @override
  String get foodByLocationSortItemCount => 'Artikelanzahl';

  @override
  String get foodByLocationSortName => 'Name';

  @override
  String get foodByLocationSortTooltip => 'Standorte sortieren';

  @override
  String get foodByLocationSubtitle =>
      'Durchsuche deinen Vorrat nach Lagerort.';

  @override
  String get foodByLocationTitle => 'Artikel nach Standort';

  @override
  String get foodCategoriesClearSearch => 'Suche löschen';

  @override
  String foodCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kategorien',
      one: '1 Kategorie',
      zero: 'Keine Kategorien',
    );
    return '$_temp0';
  }

  @override
  String get foodCategoriesEmpty => 'Noch keine Kategorien';

  @override
  String get foodCategoriesEmptyBody =>
      'Füge Kategorien hinzu, um deine Lebensmittel zu organisieren.';

  @override
  String get foodCategoriesError => 'Kategorien konnten nicht geladen werden.';

  @override
  String get foodCategoriesFilterAll => 'Alle';

  @override
  String get foodCategoriesFilteredEmpty =>
      'Keine Kategorien entsprechen diesen Filtern';

  @override
  String get foodCategoriesFilteredEmptyBody =>
      'Versuche eine andere Suche oder ändere den Beschreibungsfilter.';

  @override
  String get foodCategoriesFiltersTooltip => 'Kategorien filtern';

  @override
  String get foodCategoriesFilterWithDescription => 'Mit Beschreibung';

  @override
  String get foodCategoriesFilterWithoutDescription => 'Ohne Beschreibung';

  @override
  String get foodCategoriesLoading => 'Kategorien werden geladen …';

  @override
  String get foodCategoriesManage => 'Kategorien verwalten';

  @override
  String foodCategoriesNoResults(String query) {
    return 'Keine Kategorien entsprechen „$query“';
  }

  @override
  String get foodCategoriesRefresh => 'Kategorien aktualisieren';

  @override
  String get foodCategoriesSearchHint => 'Kategorien durchsuchen';

  @override
  String get foodCategoriesSortAscending => 'Von A bis Z sortieren';

  @override
  String get foodCategoriesSortByName => 'Nach Name sortieren';

  @override
  String get foodCategoriesSortDescending => 'Von Z bis A sortieren';

  @override
  String get foodCategoriesTitle => 'Lebensmittelkategorien';

  @override
  String get foodCategoriesViewTooltip => 'Kategorieansicht ändern';

  @override
  String get foodCategoryCreateSuccess => 'Kategorie hinzugefügt';

  @override
  String get foodCategoryDelete => 'Kategorie löschen';

  @override
  String get foodCategoryDeleteCancel => 'Kategorie behalten';

  @override
  String foodCategoryDeleteDescription(String name) {
    return '„$name“ löschen? Elemente in dieser Kategorie werden danach keiner Kategorie zugeordnet.';
  }

  @override
  String get foodCategoryDeleteError =>
      'Kategorie konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get foodCategoryDeleteSuccess => 'Kategorie gelöscht';

  @override
  String get foodCategoryDeleteTitle => 'Kategorie löschen';

  @override
  String get foodCategoryEdit => 'Bearbeiten';

  @override
  String get foodCategoryNameRequired => 'Gib einen Kategorienamen ein.';

  @override
  String get foodCategoryNoDescription => 'Keine Beschreibung';

  @override
  String get foodCategoryNone => 'Keine Kategorie';

  @override
  String get foodCategorySaveError =>
      'Kategorie konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get foodCategoryUpdateSuccess => 'Kategorie aktualisiert';

  @override
  String get foodClearDate => 'Datum löschen';

  @override
  String get foodClearFilters => 'Suche und Filter zurücksetzen';

  @override
  String get foodClearIcon => 'Symbol entfernen';

  @override
  String get foodColumnsDescription =>
      'Wähle aus, welche Informationen in der Tabelle angezeigt werden.';

  @override
  String get foodColumnsNameRequired => 'Der Artikelname wird immer angezeigt.';

  @override
  String get foodColumnsTitle => 'Tabellenspalten';

  @override
  String get foodConsumeAction => 'Verbrauchen';

  @override
  String get foodConsumeCancel => 'Charge behalten';

  @override
  String get foodConsumeCta => 'Verbrauch bestätigen';

  @override
  String get foodConsumeError =>
      'Verbrauch konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get foodConsumeQuantityLabel => 'Zu verbrauchende Menge';

  @override
  String get foodConsumeSuccess => 'Bestand verbraucht';

  @override
  String get foodConsumeTitle => 'Charge verbrauchen';

  @override
  String foodConsumeValidationError(num available) {
    return 'Gib eine Menge zwischen 1 und $available ein.';
  }

  @override
  String get foodCreateBatchSection => 'Erste Charge (optional)';

  @override
  String get foodCreateBatchSectionBody =>
      'Erfasse jetzt Menge, Preis und Daten der ersten Charge oder füge später eine Charge hinzu.';

  @override
  String get foodCreateCta => 'Lebensmittel hinzufügen';

  @override
  String get foodCreateError =>
      'Das Lebensmittel konnte nicht hinzugefügt werden. Versuche es erneut.';

  @override
  String get foodCreateNotesSectionBody =>
      'Ergänze Angaben, die beim Erkennen oder Verwenden des Artikels helfen.';

  @override
  String get foodCreateNotesSectionTitle => 'Notizen';

  @override
  String get foodCreateProductSectionBody =>
      'Name, Barcode, Bild und Beschreibung hinzufügen.';

  @override
  String get foodCreateProductSectionTitle => 'Artikeldetails';

  @override
  String get foodCreateStorageSectionBody =>
      'Lege den Lagerort und den Grenzwert für Bestandswarnungen fest.';

  @override
  String get foodCreateStorageSectionTitle => 'Lagerung und Bestand';

  @override
  String get foodCreateSuccess => 'Lebensmittel hinzugefügt';

  @override
  String foodCreateSuccessWithWarnings(int count) {
    return 'Artikel hinzugefügt – $count Sicherheitswarnung(en)';
  }

  @override
  String get foodCreateTitle => 'Lebensmittel hinzufügen';

  @override
  String get foodDashboardEmpty => 'Dein Vorrat ist leer';

  @override
  String get foodDashboardEmptyBody =>
      'Füge Lebensmittel hinzu, um Ablaufdaten und Bestände zu verfolgen.';

  @override
  String get foodDashboardEmptyCta => 'Lebensmittel hinzufügen';

  @override
  String get foodDashboardError =>
      'Der Vorrat konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get foodDashboardLoading => 'Vorrat wird geladen…';

  @override
  String get foodDashboardRefreshing => 'Vorrat wird aktualisiert';

  @override
  String get foodDashboardSubtitle =>
      'Verwalte Bestände, Ablaufdaten, Lagerorte und Lebensmittelsicherheit an einem Ort.';

  @override
  String get foodDashboardTitle => 'Vorrat';

  @override
  String get foodDateNotSet => 'Nicht festgelegt';

  @override
  String get foodDeleteError =>
      'Der Artikel konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get foodDeleteItemDescription =>
      'Dieses Lebensmittel und alle Chargen löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get foodDeleteItemMenu => 'Artikel löschen';

  @override
  String get foodDeleteItemTitle => 'Lebensmittel löschen';

  @override
  String get foodDeleteSuccess => 'Lebensmittel gelöscht';

  @override
  String get foodDescriptionLabel => 'Beschreibung';

  @override
  String get foodDetailAddBatch => 'Charge hinzufügen';

  @override
  String get foodDetailAddBatchSuccess => 'Charge hinzugefügt';

  @override
  String get foodDetailAddQuantityLabel => 'Chargenmenge';

  @override
  String get foodDetailAddStock => 'Bestand hinzufügen';

  @override
  String get foodDetailBatchDeleteError =>
      'Charge konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get foodDetailBatchesSection => 'Chargen';

  @override
  String get foodDetailBatchSaveError =>
      'Charge konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get foodDetailConsumeQuantityLabel => 'Zu verbrauchende Menge';

  @override
  String get foodDetailConsumeStock => 'Verbrauchen';

  @override
  String get foodDetailDeleteBatchSuccess => 'Charge gelöscht';

  @override
  String get foodDetailDeleteError =>
      'Artikel konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get foodDetailDeleteItem => 'Artikel löschen';

  @override
  String get foodDetailEditItem => 'Artikel bearbeiten';

  @override
  String get foodDetailError => 'Artikel konnte nicht geladen werden.';

  @override
  String get foodDetailGoBack => 'Zurück';

  @override
  String get foodDetailLoading => 'Artikel wird geladen…';

  @override
  String get foodDetailLowStock => 'Niedriger Bestand';

  @override
  String get foodDetailNoBatches => 'Noch keine Chargen erfasst.';

  @override
  String get foodDetailNoLocation => 'Kein Standort';

  @override
  String get foodDetailNoPriceHistory => 'Noch keine Preisdaten.';

  @override
  String get foodDetailNoStockToConsume => 'Füge zuerst eine Charge hinzu.';

  @override
  String get foodDetailNotFound => 'Artikel nicht gefunden';

  @override
  String get foodDetailNotFoundBody =>
      'Dieses Lebensmittel wurde möglicherweise gelöscht.';

  @override
  String get foodDetailPriceHistory => 'Preisentwicklung';

  @override
  String get foodDetailQuantityLabel => 'Menge';

  @override
  String get foodDetailQuantityRequired => 'Gültige Menge eingeben';

  @override
  String get foodDetailQuantityTooLarge =>
      'Menge überschreitet den verfügbaren Bestand';

  @override
  String get foodDetailRefreshError =>
      'Artikel konnte nicht aktualisiert werden. Zum Wiederholen ziehen.';

  @override
  String get foodDetailStockActionsSection => 'Bestandsaktionen';

  @override
  String foodDetailStockThreshold(int threshold, String unit) {
    return 'Warnung unter $threshold $unit';
  }

  @override
  String foodDetailTotalBatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Chargen',
      one: '1 Charge',
      zero: 'Keine Chargen',
    );
    return '$_temp0';
  }

  @override
  String get foodDetailTotalStock => 'Gesamtbestand';

  @override
  String get foodDetailUpdateBatchSuccess => 'Charge aktualisiert';

  @override
  String get foodDetailViewHistory => 'Verlauf anzeigen';

  @override
  String get foodDetailUsedIt => 'Verbraucht';

  @override
  String get foodDetailBuyMore => 'Nachkaufen';

  @override
  String get foodDetailMove => 'Verschieben';

  @override
  String get foodDetailThrowAway => 'Wegwerfen';

  @override
  String get foodDetailHowMuchLeft => 'Wie viel ist noch da';

  @override
  String get foodDetailDetailsSection => 'Details';

  @override
  String get foodDetailBestBefore => 'Mindestens haltbar';

  @override
  String get foodDetailKeptIn => 'Aufbewahrt in';

  @override
  String get foodDetailBought => 'Gekauft';

  @override
  String get foodDetailRunningLowAt => 'Knapp ab';

  @override
  String get foodDetailPacks => 'Packungen';

  @override
  String get foodDetailCookIt => 'Damit kochen';

  @override
  String get foodDetailExpiredTitle => 'Das ist abgelaufen';

  @override
  String get foodDetailExpiredBody => 'Vor dem Essen prüfen';

  @override
  String get foodDetailUseItToday => 'Heute verbrauchen';

  @override
  String get foodDetailUseItTomorrow => 'Morgen verbrauchen';

  @override
  String foodDetailUseItInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Tagen verbrauchen',
      one: 'In 1 Tag verbrauchen',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Tagen',
      one: 'In 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Wochen',
      one: 'In 1 Woche',
    );
    return '$_temp0';
  }

  @override
  String foodDetailInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Monaten',
      one: 'In 1 Monat',
    );
    return '$_temp0';
  }

  @override
  String foodDetailUsedUp(String name) {
    return '$name aufgebraucht';
  }

  @override
  String foodDetailThrownAway(String name) {
    return '$name weggeworfen';
  }

  @override
  String get foodDetailAddToShopping => 'Zum Einkauf';

  @override
  String get foodDetailThrowAwayTitle => 'Den Rest wegwerfen?';

  @override
  String foodDetailThrowAwayBody(String quantity) {
    return 'Nimmt die restlichen $quantity aus dem Bestand. Der Artikel bleibt erhalten, damit du ihn später wieder auffüllen kannst.';
  }

  @override
  String foodDetailMovedTo(String location) {
    return 'Verschoben nach $location';
  }

  @override
  String get foodFormWhatIsIt => 'Was ist es?';

  @override
  String get foodFormWhereKept => 'Wo wird es aufbewahrt?';

  @override
  String get foodFormAnythingElse => 'Sonst noch etwas?';

  @override
  String get foodEditTitle => 'Lebensmittel bearbeiten';

  @override
  String get foodExpiredWarning => 'Abgelaufen';

  @override
  String get pantryExpiryToday => 'Heute';

  @override
  String get pantryExpiryTomorrow => 'Morgen';

  @override
  String pantryExpiryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String pantryExpiryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String pantryExpiryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String get foodExpiringSoon => 'Läuft bald ab';

  @override
  String get foodExpiringWarning => 'Läuft bald ab';

  @override
  String get foodExpiryLabel => 'Ablaufdatum';

  @override
  String foodExpiryStatsExpired(int count) {
    return 'Abgelaufen: $count';
  }

  @override
  String foodExpiryStatsSoon(int count) {
    return 'Bald: $count';
  }

  @override
  String get foodFilterAllCategories => 'Alle Kategorien';

  @override
  String get foodFilterAllLocations => 'Alle Orte';

  @override
  String get foodFilterAllStatuses => 'Alle Status';

  @override
  String get foodFilterApply => 'Filter anwenden';

  @override
  String get foodFilterApplyError =>
      'Die Filter konnten nicht angewendet werden. Versuche es erneut.';

  @override
  String get foodFilterCategory => 'Kategorie';

  @override
  String get foodFilterClearError =>
      'Die Suche wurde gelöscht, aber die Filter konnten nicht zurückgesetzt werden.';

  @override
  String get foodFilterExpired => 'Abgelaufen';

  @override
  String get foodFilterExpiringSoon => 'Läuft bald ab';

  @override
  String get foodFilterFresh => 'Frisch';

  @override
  String get foodFilterItemsTooltip => 'Lebensmittel filtern';

  @override
  String get foodFilterLocation => 'Ort';

  @override
  String get foodFilterLocationsError => 'Orte konnten nicht geladen werden.';

  @override
  String get foodFilterLocationsLoading => 'Orte werden geladen…';

  @override
  String get foodFilterLowStock => 'Niedriger Bestand';

  @override
  String get foodFilterNoCategories => 'Keine Kategorien verfügbar.';

  @override
  String get foodFilterReset => 'Filter zurücksetzen';

  @override
  String get foodFilterStatus => 'Status';

  @override
  String get foodFilterTitle => 'Filter';

  @override
  String get foodIconPickerTitle => 'Symbol auswählen';

  @override
  String get foodImageRemoveTooltip => 'Produktbild entfernen';

  @override
  String get foodItemOptions => 'Artikeloptionen';

  @override
  String get foodInventorySubtitle =>
      'Durchsuche, filtere und sortiere deinen Bestand und wechsle direkt die Ansicht.';

  @override
  String get foodInventoryTitle => 'Vorratsbestand';

  @override
  String get foodItemsEmpty => 'Noch keine Lebensmittel';

  @override
  String get foodItemsEmptyBody => 'Füge dein erstes Lebensmittel hinzu.';

  @override
  String get foodItemsError =>
      'Lebensmittel konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get foodItemsFilteredEmpty => 'Keine passenden Lebensmittel';

  @override
  String get foodItemsFilteredEmptyBody =>
      'Passe die Suche oder die Filter an.';

  @override
  String get foodItemsLoading => 'Lebensmittel werden geladen…';

  @override
  String get foodItemsSearchHint => 'Lebensmittel suchen…';

  @override
  String get foodItemsSearchLabel => 'Lebensmittel durchsuchen';

  @override
  String foodItemsShowingCount(int shown, int total) {
    return '$shown von $total angezeigt';
  }

  @override
  String get foodItemsSubtitle =>
      'Durchsuche, filtere und verwalte deinen Vorrat.';

  @override
  String get foodItemsTitle => 'Lebensmittel';

  @override
  String suppliesCatItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
      zero: 'Keine Artikel',
    );
    return '$_temp0';
  }

  @override
  String foodListSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lebensmittel zu Hause',
      one: '1 Lebensmittel zu Hause',
      zero: 'Keine Lebensmittel zu Hause',
    );
    return '$_temp0';
  }

  @override
  String foodItemsVisibleCount(int count) {
    return '$count sichtbar';
  }

  @override
  String get foodLocationNone => 'Kein Standort';

  @override
  String get foodLocationSearchHint => 'Standorte durchsuchen';

  @override
  String get foodLocationsEmpty => 'Keine Standorte entsprechen der Suche.';

  @override
  String get foodLowStockThresholdInvalid => 'Gib eine ganze Zahl ab 0 ein';

  @override
  String get foodLowStockThresholdLabel => 'Grenzwert für niedrigen Bestand';

  @override
  String get foodLowStockWarning => 'Geringer Bestand';

  @override
  String get foodMarkConsumedError =>
      'Der Artikel konnte nicht als verbraucht markiert werden. Versuche es erneut.';

  @override
  String get foodMarkConsumedNothingLeft =>
      'Nichts mehr zu verbrauchen: Alle Chargen sind bereits aufgebraucht.';

  @override
  String get pantryBatchNumberTaken =>
      'Dieser Artikel hat bereits eine Charge mit dieser Nummer.';

  @override
  String get foodMarkConsumedSuccess => 'Artikel als verbraucht markiert.';

  @override
  String get foodModule => 'Lebensmittel';

  @override
  String get foodModuleDescription =>
      'Lebensmittelvorrat, Ablaufdaten und Verbrauch verfolgen';

  @override
  String get foodNameLabel => 'Name';

  @override
  String get foodNameRequired => 'Namen eingeben';

  @override
  String get foodNoCategory => 'Keine Kategorie';

  @override
  String get foodNoExpiry => 'Kein Ablaufdatum';

  @override
  String get foodNoExpiryDate => 'Kein Ablaufdatum';

  @override
  String get foodNoExpiryItems =>
      'Keine Lebensmittel mit Ablaufdatum vorhanden.';

  @override
  String get foodNoPrice => 'Kein Preis';

  @override
  String get foodNotesLabel => 'Notizen';

  @override
  String get foodQuickAll => 'Alle Artikel';

  @override
  String get foodRecentItems => 'Zuletzt hinzugefügt';

  @override
  String get foodRefreshError =>
      'Die Lebensmittel konnten nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get foodRefreshTooltip => 'Lebensmittel aktualisieren';

  @override
  String get foodRefreshWarnings => 'Warnungen erneut prüfen';

  @override
  String get foodRefreshWarningsFailed =>
      'Warnungen konnten nicht aktualisiert werden.';

  @override
  String get foodSaveChanges => 'Änderungen speichern';

  @override
  String get foodScannedProduct => 'Gescanntes Produkt';

  @override
  String get foodSearchClearTooltip => 'Suche löschen';

  @override
  String get foodSeeAll => 'Alle anzeigen';

  @override
  String get foodSelectCategory => 'Kategorie auswählen';

  @override
  String get foodSelectIcon => 'Lebensmittelsymbol auswählen';

  @override
  String get foodSelectLocation => 'Standort auswählen';

  @override
  String get foodSortAscending => 'Aufsteigend';

  @override
  String get foodSortBy => 'Lebensmittel sortieren';

  @override
  String get foodSortDescending => 'Absteigend';

  @override
  String get foodSortTitle => 'Artikel sortieren';

  @override
  String get foodStatsExpiringSoon => 'Läuft bald ab';

  @override
  String get foodStatsHealthScore => 'Bestandsstatus';

  @override
  String get foodStatsStockValue => 'Bestandswert';

  @override
  String get foodStatsTotalItems => 'Artikel insgesamt';

  @override
  String get foodUnitLabel => 'Einheit';

  @override
  String foodUnitName(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'piece': 'Stück',
      'gram': 'g',
      'kilogram': 'kg',
      'milligram': 'mg',
      'ounce': 'oz',
      'pound': 'lb',
      'liter': 'L',
      'milliliter': 'ml',
      'cup': 'Tasse',
      'tablespoon': 'EL',
      'teaspoon': 'TL',
      'fluidOunce': 'fl oz',
      'can': 'Dose',
      'package': 'Packung',
      'bunch': 'Bund',
      'pinch': 'Prise',
      'dash': 'Spritzer',
      'slice': 'Scheibe',
      'clove': 'Zehe',
      'stick': 'Stück',
      'handful': 'Handvoll',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String get foodUpdateError =>
      'Das Lebensmittel konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get foodUpdateSuccess => 'Lebensmittel aktualisiert';

  @override
  String get foodViewGrid => 'Raster';

  @override
  String get foodViewHistory => 'Verlauf anzeigen';

  @override
  String get foodViewList => 'Liste';

  @override
  String get foodViewTable => 'Tabelle';

  @override
  String get foodWarningRecheck => 'Warnungen erneut prüfen';

  @override
  String get foodWarningSafetyTitle => 'Sicherheitswarnung';

  @override
  String get foodWarningsRefreshError =>
      'Lebensmittelwarnungen konnten nicht aktualisiert werden.';

  @override
  String foodWarningViewAll(int count) {
    return 'Alle anzeigen ($count)';
  }

  @override
  String get forceOfflineTileLabel => 'Offline-Modus erzwingen';

  @override
  String get forceOfflineTileSubtitle =>
      'Entwickler-Override: Verhalten, als ob offline, auch wenn eine Verbindung besteht. Zum Testen von Offline-Flows.';

  @override
  String get forgotPassword => 'Passwort vergessen?';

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
  String get forgotPasswordHeading => 'Passwort vergessen?';

  @override
  String get forgotPasswordUnavailable =>
      'Das Zurücksetzen des Passworts ist noch nicht verfügbar. Wende dich an einen Administrator.';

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
  String get generateQrLabel => 'QR-Etikett erstellen';

  @override
  String get globalSearchClearRecent => 'Verlauf löschen';

  @override
  String get globalSearchError =>
      'Ergebnisse konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get globalSearchHint => 'Alles durchsuchen';

  @override
  String get globalSearchHintBody =>
      'Finde Gegenstände, Vorräte, Einkäufe, Ausgaben, Bildschirme und mehr';

  @override
  String get globalSearchNoResults => 'Keine Ergebnisse';

  @override
  String get globalSearchNoResultsBody => 'Versuche einen anderen Suchbegriff';

  @override
  String get globalSearchPlaceholder => 'Suchen…';

  @override
  String get globalSearchRecent => 'Zuletzt gesucht';

  @override
  String get globalSearchScreensSection => 'Bildschirme';

  @override
  String get globalSearchTooltip => 'Suchen';

  @override
  String searchMinCharsHint(int count) {
    return 'Gib mindestens $count Zeichen ein, um zu suchen';
  }

  @override
  String searchShortcutTip(String shortcut) {
    return 'Tipp: Drücke $shortcut an beliebiger Stelle, um die Suche zu öffnen';
  }

  @override
  String get searchOfflineError =>
      'Du bist offline. Verbinde dich mit dem Internet, um zu suchen.';

  @override
  String get searchPartialError =>
      'Einige Ergebnisse konnten nicht geladen werden.';

  @override
  String get groupLoadError =>
      'Sammlungen konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get groupNoOthers => 'Keine weiteren Sammlungen';

  @override
  String groupSwitchedSuccess(String name) {
    return 'Zu $name gewechselt';
  }

  @override
  String get groupSwitcherTitle => 'Sammlung wechseln';

  @override
  String get groupTokenHelper =>
      'Optional invitation token from your household.';

  @override
  String get groupTokenLabel => 'Gruppen-Token';

  @override
  String get hideEmptyFieldsTooltip => 'Hide empty fields';

  @override
  String get hidePassword => 'Passwort ausblenden';

  @override
  String get home => 'Start';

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
  String get imageViewerEditSynced => 'Bildänderungen gespeichert';

  @override
  String get imageViewerEditSyncFailed =>
      'Bildänderungen konnten nicht gespeichert werden';

  @override
  String get imageViewerEditTooltip => 'Crop / rotate';

  @override
  String imageViewerPageLabel(int index, int total) {
    return 'Image $index of $total';
  }

  @override
  String get importsExportAction => 'CSV exportieren';

  @override
  String get importsExportDescription =>
      'Lade deine Gegenstände als CSV-Tabelle herunter.';

  @override
  String get importsExportError => 'Export fehlgeschlagen. Versuche es erneut.';

  @override
  String get importsExportSuccess => 'Gegenstände exportiert.';

  @override
  String get importsExportTitle => 'Gegenstände exportieren';

  @override
  String get importsHint =>
      'Importe verwenden dasselbe CSV-Format wie Exporte.';

  @override
  String get importsImportAction => 'CSV-Datei wählen';

  @override
  String get importsImportDescription =>
      'Lade eine CSV-Datei hoch, um Gegenstände hinzuzufügen oder zusammenzuführen.';

  @override
  String get importsImportError =>
      'Import fehlgeschlagen. Prüfe die Datei und versuche es erneut.';

  @override
  String importsImportSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände importiert.',
      one: '1 Gegenstand importiert.',
      zero: 'Keine Gegenstände importiert.',
    );
    return '$_temp0';
  }

  @override
  String get importsImportTitle => 'Gegenstände importieren';

  @override
  String get importsTile => 'Import / Export';

  @override
  String get importsTitle => 'Import / Export';

  @override
  String get increaseQuantityTooltip => 'Menge erhöhen';

  @override
  String get insecureHttpWarning =>
      'Dieser Server verwendet HTTP. Nutze ihn nur für lokale oder vertrauenswürdige Entwicklungsserver.';

  @override
  String get insuranceCoverageEndLabel => 'Versicherungsende';

  @override
  String get insuranceCoverageStartLabel => 'Versicherungsbeginn';

  @override
  String get insuranceNotesLabel => 'Versicherungsnotizen';

  @override
  String get insurancePolicyNumberLabel => 'Policennummer';

  @override
  String get insuranceSection => 'Versicherung';

  @override
  String get invalidServerUrlError =>
      'Gib eine gültige Server-URL ein, die mit http:// oder https:// beginnt.';

  @override
  String get inventoryModule => 'Inventar';

  @override
  String get inviteCreate => 'Einladung erstellen';

  @override
  String get inviteCreateDiscard => 'Discard';

  @override
  String get inviteCreateTitle => 'Neue Einladung';

  @override
  String get inviteExpired => 'Abgelaufen';

  @override
  String inviteExpiresIn(int days) {
    return 'Expires in $days days';
  }

  @override
  String get inviteLinkCopied => 'Einladungslink kopiert.';

  @override
  String get inviteRole => 'Role (optional)';

  @override
  String get invitesEmpty => 'Keine aktiven Einladungen.';

  @override
  String get invitesTile => 'Einladungen';

  @override
  String get invitesTitle => 'Einladungen';

  @override
  String itemAssetId(String assetId) {
    return 'Asset ID: $assetId';
  }

  @override
  String get itemBackToInventory => 'Zurück zum Inventar';

  @override
  String get itemConditionFair => 'Akzeptabel';

  @override
  String get itemConditionGood => 'Gut';

  @override
  String get itemConditionNew => 'Neu';

  @override
  String get itemConditionPoor => 'Schlecht';

  @override
  String itemCreatedAt(String dateTime) {
    return 'Created $dateTime';
  }

  @override
  String get itemDeleteTooltip => 'Gegenstand löschen';

  @override
  String get itemDetailLoadError =>
      'Hoomi konnte diesen Gegenstand nicht laden.';

  @override
  String get itemDetailLoading => 'Gegenstandsdetails werden geladen…';

  @override
  String get itemDetailNotFoundBody =>
      'Dieser Gegenstand ist nicht mehr verfügbar.';

  @override
  String get itemDetailNotFoundTitle => 'Gegenstand nicht gefunden';

  @override
  String get itemDetailRetry => 'Details neu laden';

  @override
  String get itemDetailsNoLocation => 'Kein Standort';

  @override
  String get itemDetailsNoValue => 'No value';

  @override
  String get itemDetailStaleWarning =>
      'Die Details sind möglicherweise veraltet. Zum Aktualisieren erneut nach unten ziehen.';

  @override
  String get itemEditTooltip => 'Edit Item';

  @override
  String get itemForm409Conflict =>
      'An item with this asset ID already exists.';

  @override
  String get itemForm409ViewItem => 'View Item';

  @override
  String get itemFormAddAttachment => 'Anhang hinzufügen';

  @override
  String get itemFormAddField => 'Feld hinzufügen';

  @override
  String get itemFormArchivedLabel => 'Archiviert';

  @override
  String get itemFormArchivedSubtitle =>
      'Diesen Gegenstand im aktiven Bestand ausblenden';

  @override
  String get itemFormAssetIdHint => 'e.g. SN-00123';

  @override
  String get itemFormAssetIdLabel => 'Inventarnummer';

  @override
  String get itemFormAttachmentsHelp =>
      'Attachments open from the detail media sheet.';

  @override
  String get itemFormBarcodeLabel => 'Barcode';

  @override
  String get itemFormConditionLabel => 'Zustand';

  @override
  String get itemFormCoverageEndHint => 'Datum wählen';

  @override
  String get itemFormCoverageEndLabel => 'Versicherungsende';

  @override
  String get itemFormCoverageStartHint => 'Datum wählen';

  @override
  String get itemFormCoverageStartLabel => 'Versicherungsbeginn';

  @override
  String get itemFormCustomFieldEditingSoon =>
      'Custom field editing will appear here.';

  @override
  String get itemFormCustomFieldRemoved => 'Benutzerdefiniertes Feld entfernt.';

  @override
  String get itemFormCustomFieldsEmpty =>
      'Noch keine benutzerdefinierten Felder.';

  @override
  String get itemFormCustomFieldsSection => 'Custom Fields';

  @override
  String get itemFormCustomFieldUndo => 'Rückgängig';

  @override
  String get itemFormDateClearTooltip => 'Datum löschen';

  @override
  String get itemFormDescriptionLabel => 'Beschreibung';

  @override
  String get itemFormFieldDone => 'Fertig';

  @override
  String get itemFormFieldNameHint => 'z. B. Seriennummer';

  @override
  String get itemFormFieldNameLabel => 'Feldname';

  @override
  String get itemFormFieldTypeLabel => 'Typ';

  @override
  String get itemFormFieldTypeNumber => 'Zahl';

  @override
  String get itemFormFieldTypeText => 'Text';

  @override
  String get itemFormFieldValueHintNumber => '0';

  @override
  String get itemFormFieldValueHintText => 'Wert eingeben';

  @override
  String get itemFormFieldValueLabel => 'Wert';

  @override
  String get itemFormInsuranceNotesLabel => 'Versicherungsnotizen';

  @override
  String get itemFormInsuranceProviderLabel => 'Versicherer';

  @override
  String get itemFormInsuranceValueLabel => 'Versicherungswert';

  @override
  String get itemFormInsuredLabel => 'Versichert';

  @override
  String get itemFormLifetimeWarrantyLabel => 'Lebenslange Garantie';

  @override
  String get itemFormLoadError =>
      'Hoomi konnte dieses Gegenstandsformular nicht laden.';

  @override
  String get itemFormLoading => 'Gegenstandsformular wird geladen…';

  @override
  String get itemFormLocationLabel => 'Ort';

  @override
  String itemFormLockedParentBanner(String parentItemName) {
    return 'Untergegenstand von: $parentItemName';
  }

  @override
  String get itemFormLowStockThresholdLabel => 'Mindestbestand';

  @override
  String get itemFormManufacturerLabel => 'Hersteller';

  @override
  String get itemFormModelNumberLabel => 'Modellnummer';

  @override
  String get itemFormNoLocationSelected => 'Kein Ort ausgewählt';

  @override
  String get itemFormNoTagsSelected => 'Keine Tags ausgewählt';

  @override
  String get itemFormNotesLabel => 'Notizen';

  @override
  String get itemFormParentItemClearTooltip =>
      'Übergeordneten Gegenstand entfernen';

  @override
  String get itemFormParentItemHint => 'Kein übergeordneter Gegenstand';

  @override
  String get itemFormParentItemLabel => 'Übergeordneter Gegenstand';

  @override
  String get itemFormParentItemTapHint => 'zum Auswählen tippen';

  @override
  String get itemFormParentSearchEmpty => 'Keine Gegenstände gefunden.';

  @override
  String get itemFormParentSearchEmptyBody =>
      'Versuche einen anderen Suchbegriff.';

  @override
  String get itemFormParentSearchHint => 'Gegenstände suchen…';

  @override
  String get itemFormPolicyNumberLabel => 'Policennummer';

  @override
  String get itemFormPurchaseDateHint => 'Datum wählen';

  @override
  String get itemFormPurchaseDateLabel => 'Kaufdatum';

  @override
  String get itemFormPurchaseFromLabel => 'Gekauft bei';

  @override
  String get itemFormQuantityLabel => 'Menge';

  @override
  String get itemFormSaveError =>
      'Hoomi konnte diesen Gegenstand nicht speichern. Versuche es erneut.';

  @override
  String get itemFormSaveRetry => 'Erneut versuchen';

  @override
  String get itemFormSelectParentTitle => 'Übergeordneten Gegenstand wählen';

  @override
  String get itemFormSerialNumberLabel => 'Seriennummer';

  @override
  String get itemFormSoldDateHint => 'Datum wählen';

  @override
  String get itemFormSoldDateLabel => 'Verkaufsdatum';

  @override
  String get itemFormSoldDetailsSection => 'Verkaufsdetails';

  @override
  String get itemFormSoldNotesHint => 'Notizen zum Verkauf';

  @override
  String get itemFormSoldNotesLabel => 'Verkaufsnotizen';

  @override
  String get itemFormSoldPriceHint => '0,00';

  @override
  String get itemFormSoldPriceLabel => 'Verkaufspreis';

  @override
  String get itemFormSoldToHint => 'Name des Käufers oder der Organisation';

  @override
  String get itemFormSoldToLabel => 'Verkauft an';

  @override
  String get itemFormStatusSection => 'Status';

  @override
  String get itemFormSyncChildLocationsLabel =>
      'Orte der Untergegenstände synchronisieren';

  @override
  String get itemFormSyncChildLocationsSubtitle =>
      'Untergegenstände aktualisieren, wenn sich der Ort dieses Gegenstands ändert';

  @override
  String get itemFormTagsLabel => 'Tags';

  @override
  String get itemFormTitleCreate => 'Gegenstand erstellen';

  @override
  String get itemFormTitleEdit => 'Gegenstand bearbeiten';

  @override
  String get itemFormTypeConsumable => 'Verbrauchsgut';

  @override
  String get itemFormTypeDurable => 'Gebrauchsgut';

  @override
  String get itemFormTypeLabel => 'Gegenstandstyp';

  @override
  String get itemFormTypeNone => 'None';

  @override
  String get itemFormValueLabel => 'Value';

  @override
  String get itemFormWarrantyDetailsLabel => 'Garantiedetails';

  @override
  String get itemFormWarrantyExpiresHint => 'Ablaufdatum wählen';

  @override
  String get itemFormWarrantyExpiresLabel => 'Garantie läuft ab';

  @override
  String get itemInformationSection => 'Informationen';

  @override
  String itemInsuranceCoverageLabel(String value) {
    return 'Deckung: $value';
  }

  @override
  String itemInsuranceProviderLabel(String value) {
    return 'Versicherer: $value';
  }

  @override
  String get itemLocationSection => 'Standort';

  @override
  String itemManufacturerLabel(String value) {
    return 'Manufacturer: $value';
  }

  @override
  String get itemMediaMutationFailure =>
      'Medienänderungen sind fehlgeschlagen. Die gespeicherten Details bleiben sichtbar.';

  @override
  String itemModelLabel(String value) {
    return 'Model: $value';
  }

  @override
  String get itemNameLabel => 'Name des Gegenstands';

  @override
  String get itemPartialMediaFailure =>
      'Der Gegenstand wurde gespeichert, aber einige Medien erfordern noch Aufmerksamkeit.';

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
    return 'Gekauft bei: $value';
  }

  @override
  String get itemQrCardPrintButton => 'Print';

  @override
  String itemQuantityChip(int count) {
    return 'Qty $count';
  }

  @override
  String get items => 'Artikel';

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
  String get itemsFilterAssignedModulesLabel => 'Module';

  @override
  String get itemsFilterItemTypesLabel => 'Elementtypen';

  @override
  String get itemsFilterTitle => 'Apply Item Filters';

  @override
  String get itemsFilterTooltip => 'Open Item Filters';

  @override
  String get itemShareTooltip => 'Share Item';

  @override
  String itemStatusLentTo(String name) {
    return 'Verliehen an $name';
  }

  @override
  String get itemStatusServiceDue => 'Wartung fällig';

  @override
  String get itemStatusWarrantySoon => 'Garantie endet bald';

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
  String get itemsSearchHint => 'Suche nach Elementen, Tags, Orten';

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
  String get itemTagsSection => 'Schlagwörter';

  @override
  String itemUpdatedAt(String dateTime) {
    return 'Updated $dateTime';
  }

  @override
  String get itemValidationLocationRequired =>
      'Wähle vor dem Speichern einen Ort.';

  @override
  String get itemValidationNameRequired =>
      'Gib vor dem Speichern einen Namen ein.';

  @override
  String get itemValidationQuantityRequired =>
      'Gib vor dem Speichern eine Menge ein.';

  @override
  String get itemValidationValueRequired =>
      'Enter a value before saving this item.';

  @override
  String itemValueLabel(String value) {
    return 'Wert: $value';
  }

  @override
  String get keepMeSignedIn => 'Angemeldet bleiben';

  @override
  String get labelMakerDialogDescription =>
      'Preview the label, then download or print.';

  @override
  String get labelMakerDialogTitle => 'Etikett drucken';

  @override
  String get labelMakerDownloadAction => 'PNG herunterladen';

  @override
  String get labelMakerDownloadError =>
      'Etikett konnte nicht gespeichert werden.';

  @override
  String get labelMakerDownloadSuccess => 'Etikett gespeichert.';

  @override
  String get labelMakerLoadError => 'Etikett konnte nicht geladen werden.';

  @override
  String get labelMakerLoading => 'Loading label…';

  @override
  String get labelMakerPrintAction => 'Drucken';

  @override
  String get labelMakerServerPrintAction => 'Send to printer';

  @override
  String get labelMakerServerPrintError => 'Could not send to printer.';

  @override
  String get labelMakerServerPrintSuccess => 'Sent to printer.';

  @override
  String get labelTabLabel => 'Etikett';

  @override
  String get languageArabic => 'Arabisch';

  @override
  String get languageEnglish => 'Englisch';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get lendingBorrowerNameLabel => 'Name der ausleihenden Person';

  @override
  String get lendingBorrowerNameRequired =>
      'Gib vor dem Speichern einen Namen ein.';

  @override
  String get lendingDeleteAction => 'Verleiheintrag löschen';

  @override
  String get lendingDeleteConfirmAction => 'Verleiheintrag löschen';

  @override
  String lendingDeleteDialogBody(String borrowerName) {
    return 'Den Verleiheintrag für $borrowerName löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get lendingDeleteDialogTitle => 'Verleiheintrag löschen';

  @override
  String get lendingDeleteError =>
      'Hoomi konnte diesen Verleiheintrag nicht löschen. Versuch es erneut.';

  @override
  String get lendingEmptyBody =>
      'Behalte im Blick, wer diesen Gegenstand ausgeliehen hat. Tippe auf „Gegenstand verleihen“, um eine Ausleihe zu erfassen.';

  @override
  String get lendingEmptyTitle => 'Noch keine Verleiheinträge';

  @override
  String get lendingExpectedReturnLabel => 'Geplante Rückgabe';

  @override
  String get lendingLendAction => 'Gegenstand verleihen';

  @override
  String get lendingLentDateLabel => 'Verleihdatum';

  @override
  String get lendingLentDateRequired => 'Enter a lend date before saving.';

  @override
  String get lendingLoadError =>
      'Hoomi konnte die Verleiheinträge nicht laden. Prüfe die Verbindung und versuch es erneut.';

  @override
  String get lendingMarkReturnedAction => 'Als zurückgegeben markieren';

  @override
  String get lendingNoActiveLoans => 'Keine aktiven Ausleihen';

  @override
  String get lendingNoHistory => 'Kein Verleihverlauf';

  @override
  String get lendingNotesLabel => 'Notizen';

  @override
  String get lendingReloadAction => 'Verleih neu laden';

  @override
  String get lendingReturnError =>
      'Hoomi konnte die Rückgabe nicht speichern. Versuch es erneut.';

  @override
  String get lendingReturnSuccess => 'Als zurückgegeben markiert.';

  @override
  String get lendingSaveAction => 'Ausleihe speichern';

  @override
  String get lendingSaveError =>
      'Hoomi konnte diesen Verleiheintrag nicht speichern. Prüfe die Felder und versuch es erneut.';

  @override
  String get lendingSectionActive => 'Aktiv';

  @override
  String get lendingSectionHistory => 'Verlauf';

  @override
  String get lendingSheetTitle => 'Diesen Gegenstand verleihen';

  @override
  String get lendingStatusActive => 'Verliehen';

  @override
  String get lendingStatusReturned => 'Zurückgegeben';

  @override
  String get lifetimeWarrantyLabel => 'Lebenslange Garantie ✓';

  @override
  String get location => 'Ort';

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
  String get locations => 'Lagerorte';

  @override
  String get locationsAddMarker => 'Add Marker';

  @override
  String get locationsAddTooltip => 'Add Location';

  @override
  String get locationsCatalogEmptyHint => 'Katalog nicht verfügbar';

  @override
  String get locationsCatalogFilterAllLabel => 'Alle';

  @override
  String get locationsCatalogFilterItemTypesLabel => 'Nach Elementtyp filtern';

  @override
  String get locationsCatalogFilterModulesLabel => 'Nach Modul filtern';

  @override
  String get locationsCatalogStoresLabel => 'Was dieser Ort lagert';

  @override
  String get locationsCatalogTypeFoodHeader => 'Lebensmittel';

  @override
  String get locationsCatalogTypeOtherHeader => 'Sonstiges';

  @override
  String get locationsCatalogTypeSuppliesHeader => 'Vorräte';

  @override
  String get locationsCatalogUsedByLabel => 'Verwendet von Modulen';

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
      'Standorte konnten nicht geladen werden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get locationsLoading => 'Standorte werden geladen…';

  @override
  String get locationsMarkerPlacementHint =>
      'Tap anywhere on the floor plan to place a marker.';

  @override
  String get locationsModule => 'Standorte';

  @override
  String get locationsMoreOptions => 'More options';

  @override
  String get locationSortTooltip => 'Sort';

  @override
  String get locationsRefreshError =>
      'Failed to refresh locations. Check your connection.';

  @override
  String get locationsReloadAction => 'Standorte neu laden';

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
      'Hoomi konnte dich nicht anmelden. Prüfe deine Angaben und versuche es erneut.';

  @override
  String get loginBody =>
      'Melde dich bei deinem Hoomi-Server an. Deine Daten bleiben dort, wo du sie hostest.';

  @override
  String get loginEmailInvalid => 'Enter a valid email address';

  @override
  String get loginEmailRequired => 'E-Mail ist erforderlich';

  @override
  String get loginHeading => 'Willkommen zurück';

  @override
  String get loginPasswordRequired => 'Passwort ist erforderlich';

  @override
  String loginServerRow(String host) {
    return 'Server: $host';
  }

  @override
  String get loginServerChange => 'Ändern';

  @override
  String get maintenanceAddAction => 'Wartung hinzufügen';

  @override
  String get maintenanceCompletedToggleLabel => 'Als erledigt markieren';

  @override
  String get maintenanceCostLabel => 'Kosten';

  @override
  String get maintenanceDeleteAction => 'Wartung löschen';

  @override
  String get maintenanceDeleteConfirmAction => 'Wartung löschen';

  @override
  String maintenanceDeleteConfirmBody(String name) {
    return '$name wird dauerhaft entfernt.';
  }

  @override
  String get maintenanceDeleteConfirmCancel => 'Eintrag behalten';

  @override
  String get maintenanceDeleteConfirmTitle => 'Wartungseintrag löschen?';

  @override
  String maintenanceDeleteDialogBody(String maintenanceName) {
    return '$maintenanceName löschen? Der Eintrag wird endgültig entfernt.';
  }

  @override
  String get maintenanceDeleteDialogTitle => 'Wartung löschen';

  @override
  String get maintenanceDeletedSnackbar => 'Eintrag gelöscht';

  @override
  String get maintenanceDeleteError =>
      'Hoomi konnte diesen Wartungseintrag nicht löschen. Versuch es erneut.';

  @override
  String get maintenanceDeleteErrorSnackbar =>
      'Eintrag konnte nicht gelöscht werden. Bitte erneut versuchen.';

  @override
  String get maintenanceEditAction => 'Wartung bearbeiten';

  @override
  String get maintenanceEmptyBody =>
      'Plane und verfolge die Wartung dieses Gegenstands. Tippe auf „Wartung hinzufügen“, um zu beginnen.';

  @override
  String get maintenanceEmptyCompletedBody =>
      'Als erledigt markierte Einträge erscheinen hier.';

  @override
  String get maintenanceEmptyCompletedTitle => 'Keine erledigte Wartung';

  @override
  String get maintenanceEmptyScheduledBody =>
      'Tippe auf +, um eine Wartung für einen deiner Gegenstände zu planen.';

  @override
  String get maintenanceEmptyScheduledTitle => 'Keine geplante Wartung';

  @override
  String get maintenanceEmptyTitle => 'Noch keine Wartungseinträge';

  @override
  String get maintenanceHistoryTitle => 'Wartungsverlauf';

  @override
  String get maintenanceLoadError =>
      'Hoomi konnte die Wartungseinträge nicht laden. Prüfe die Verbindung und versuch es erneut.';

  @override
  String get maintenanceMarkCompleteAction => 'Als erledigt markieren';

  @override
  String get maintenanceMarkCompleteError =>
      'Hoomi konnte diesen Eintrag nicht aktualisieren. Versuch es erneut.';

  @override
  String get maintenanceMarkCompleteErrorSnackbar =>
      'Konnte nicht als erledigt markiert werden. Bitte erneut versuchen.';

  @override
  String get maintenanceMarkCompleteSuccess => 'Als erledigt markiert.';

  @override
  String get maintenanceMarkedCompleteSnackbar => 'Als erledigt markiert';

  @override
  String get maintenanceUndoCompleteAction => 'Rückgängig';

  @override
  String get maintenanceCompletionUndoneSnackbar => 'Wieder als offen markiert';

  @override
  String get maintenanceUndoCompleteErrorSnackbar =>
      'Konnte nicht rückgängig gemacht werden. Bitte erneut versuchen.';

  @override
  String get maintenanceModule => 'Wartung';

  @override
  String get maintenanceNameLabel => 'Bezeichnung';

  @override
  String get maintenanceNameRequired =>
      'Gib vor dem Speichern eine Bezeichnung ein.';

  @override
  String get maintenanceNotesLabel => 'Notizen';

  @override
  String get maintenanceReloadAction => 'Wartung neu laden';

  @override
  String get maintenanceSaveAction => 'Wartung speichern';

  @override
  String get maintenanceSaveError =>
      'Hoomi konnte diesen Wartungseintrag nicht speichern. Prüfe die Felder und versuch es erneut.';

  @override
  String get maintenanceScheduledDateLabel => 'Geplantes Datum';

  @override
  String get maintenanceSheetTitleCreate => 'Wartungseintrag hinzufügen';

  @override
  String get maintenanceSheetTitleEdit => 'Wartungseintrag bearbeiten';

  @override
  String get maintenanceStatusCompleted => 'Erledigt';

  @override
  String get maintenanceStatusPending => 'Ausstehend';

  @override
  String get maintenanceStatusScheduled => 'Geplant';

  @override
  String get maintenanceTabCompleted => 'Erledigt';

  @override
  String get maintenanceTabScheduled => 'Geplant';

  @override
  String get markConsumed => 'Als verbraucht markieren';

  @override
  String get mcpConfigAccessAdmin => 'Administration';

  @override
  String get mcpConfigAccessLevel => 'Zugriffsstufe';

  @override
  String get mcpConfigAccessRead => 'Lesen';

  @override
  String get mcpConfigAccessWrite => 'Schreiben';

  @override
  String get mcpConfigAdminOperations => 'Verwaltungsaktionen zulassen';

  @override
  String get mcpConfigEnabled => 'MCP aktivieren';

  @override
  String get mcpConfigLoadError =>
      'Die MCP-Konfiguration konnte nicht geladen werden.';

  @override
  String get mcpConfigSaved => 'MCP-Konfiguration gespeichert';

  @override
  String get mcpConfigTitle => 'MCP Configuration';

  @override
  String mealPlanAddToShoppingButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte zur Einkaufsliste hinzufügen',
      one: '1 Rezept zur Einkaufsliste hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanAssignFailure =>
      'Die Mahlzeit konnte nicht hinzugefügt werden. Versuche es erneut.';

  @override
  String get mealPlanAssignSuccess => 'Mahlzeit zum Essensplan hinzugefügt.';

  @override
  String get mealPlanBulkBody =>
      'Wähle einen Zeitraum aus. Jedes Rezept wird einmal hinzugefügt.';

  @override
  String mealPlanBulkDone(int count, int created, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte verarbeitet',
      one: '1 Rezept verarbeitet',
    );
    return '$_temp0: $created Artikel hinzugefügt, $skipped übersprungen.';
  }

  @override
  String mealPlanBulkFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte konnten nicht hinzugefügt werden.',
      one: '1 Rezept konnte nicht hinzugefügt werden.',
    );
    return '$_temp0';
  }

  @override
  String mealPlanBulkProgress(int done, int total) {
    return '$done von $total';
  }

  @override
  String get mealPlanBulkTitle => 'Geplante Rezepte zu einer Liste hinzufügen';

  @override
  String get mealPlanDaySheetAddMeal => 'Mahlzeit hinzufügen';

  @override
  String get mealPlanDaySheetAssign => '[DE] Assign';

  @override
  String get mealPlanDaySheetRouteName => 'Tag im Essensplan';

  @override
  String get mealPlanDaySheetSubtitle =>
      'Prüfe den Tag oder weise ein weiteres Rezept zu.';

  @override
  String get mealPlanEmptyInRange =>
      'In diesem Zeitraum sind keine Rezepte geplant.';

  @override
  String get mealPlanLegendTitle => 'Mahlzeiten';

  @override
  String get mealPlanLoadErrorBody =>
      'Der Kalender bleibt verfügbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get mealPlanLoadErrorTitle =>
      'Dieser Monat konnte nicht geladen werden';

  @override
  String get mealPlanLoading => 'Essensplan wird geladen';

  @override
  String mealPlanMealsForDate(String date) {
    return 'Mahlzeiten für $date';
  }

  @override
  String get mealPlanMealTypeLabel => 'Mahlzeit';

  @override
  String mealPlanMoreMealsShort(int count) {
    return '+$count';
  }

  @override
  String get mealPlanNextMonth => 'Nächster Monat';

  @override
  String get mealPlanNoActiveList => 'Erstelle zuerst eine Einkaufsliste.';

  @override
  String get mealPlanNoMealsForDay =>
      'Für diesen Tag sind keine Mahlzeiten geplant.';

  @override
  String get mealPlanNoMealsThisMonth =>
      'Für diesen Monat sind keine Mahlzeiten geplant';

  @override
  String get mealPlanNoMealsThisMonthBody =>
      'Wähle einen Tag im Kalender aus, um die erste Mahlzeit hinzuzufügen.';

  @override
  String get mealPlanNoRecipes =>
      'Erstelle ein Rezept, bevor du es zum Essensplan hinzufügst.';

  @override
  String get mealPlanNotesLabel => 'Notizen (optional)';

  @override
  String get mealPlanPickEndDate => 'Enddatum auswählen';

  @override
  String get mealPlanPickStartDate => 'Startdatum auswählen';

  @override
  String get mealPlanPlannedMeals => 'Geplante Mahlzeiten';

  @override
  String get mealPlanPreviousMonth => 'Vorheriger Monat';

  @override
  String get mealPlanRangeFrom => 'Von';

  @override
  String get mealPlanRangeTo => 'Bis';

  @override
  String get mealPlanRecipeLabel => 'Rezept';

  @override
  String get mealPlanRecipeRequired => 'Wähle ein Rezept aus.';

  @override
  String mealPlanRecipesInRange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte in diesem Zeitraum',
      one: '1 Rezept in diesem Zeitraum',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanRecipesLoadFailure =>
      'Rezepte konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get mealPlanRecipesLoading => 'Rezepte werden geladen…';

  @override
  String get mealPlanRemoveAction => 'Mahlzeit entfernen';

  @override
  String mealPlanRemoveBody(String recipeName) {
    return '$recipeName von diesem Tag entfernen?';
  }

  @override
  String get mealPlanRemoveFailure =>
      'Die Mahlzeit konnte nicht entfernt werden. Versuche es erneut.';

  @override
  String get mealPlanRemoveSuccess => 'Mahlzeit aus dem Essensplan entfernt.';

  @override
  String get mealPlanRemoveTitle => 'Geplante Mahlzeit entfernen?';

  @override
  String mealPlanRemoveTooltip(String recipeName) {
    return '$recipeName entfernen';
  }

  @override
  String get mealPlanRetry => 'Erneut versuchen';

  @override
  String get mealPlanSubtitle =>
      'Plane Mahlzeiten nach Tagen und übertrage benötigte Rezepte anschließend in eine Einkaufsliste.';

  @override
  String get mealPlanTitle => 'Essensplan';

  @override
  String get mealPlanToday => 'Heute';

  @override
  String get mealSlotBreakfast => 'Frühstück';

  @override
  String get mealSlotDinner => 'Abendessen';

  @override
  String get mealSlotLunch => 'Mittagessen';

  @override
  String get mealSlotSnack => 'Snack';

  @override
  String get mealPlanPreviousWeek => 'Vorherige Woche';

  @override
  String get mealPlanNextWeek => 'Nächste Woche';

  @override
  String get mealPlanShowWeek => 'Woche anzeigen';

  @override
  String get mealPlanShowMonth => 'Monat anzeigen';

  @override
  String get mealPlanAddMeal => 'Mahlzeit planen';

  @override
  String get mealPlanNoMealsThisWeek =>
      'Für diese Woche sind keine Mahlzeiten geplant';

  @override
  String get mealPlanLoadErrorPeriod =>
      'Der Essensplan konnte nicht geladen werden';

  @override
  String mealPlanDayMealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mahlzeiten geplant',
      one: '1 Mahlzeit geplant',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanOpenRecipe => 'Rezept öffnen';

  @override
  String mealPlanEntryActions(String recipeName) {
    return 'Weitere Aktionen für $recipeName';
  }

  @override
  String get mealPlanEditEntry => 'Mahlzeit bearbeiten';

  @override
  String get mealPlanDateLabel => 'Datum';

  @override
  String get mealPlanEditSuccess => 'Mahlzeit aktualisiert.';

  @override
  String get mealPlanEditFailure =>
      'Die Mahlzeit konnte nicht aktualisiert werden. Bitte erneut versuchen.';

  @override
  String mealPlanRemovedUndo(String recipeName) {
    return '$recipeName entfernt.';
  }

  @override
  String get mealPlanUndo => 'Rückgängig';

  @override
  String get mealPlanUndoFailure =>
      'Die Mahlzeit konnte nicht wiederhergestellt werden.';

  @override
  String get mealPlanDuplicateEntry =>
      'Dieses Rezept ist für diese Mahlzeit bereits geplant.';

  @override
  String mealPlanBulkSummary(int count, int created, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Rezepte hinzugefügt: $created Artikel hinzugefügt, $skipped übersprungen.',
      one:
          '1 Rezept hinzugefügt: $created Artikel hinzugefügt, $skipped übersprungen.',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanBulkBodyScaled =>
      'Wähle einen Zeitraum. Die Zutaten werden danach skaliert, wie oft ein Rezept geplant ist.';

  @override
  String get mealPlanRangeLabel => 'Zeitraum';

  @override
  String get mealPlanPickRange => 'Zeitraum auswählen';

  @override
  String get mealPlanBulkAllFailed =>
      'Die Rezepte konnten nicht hinzugefügt werden. Bitte erneut versuchen.';

  @override
  String get memberRemove => 'Remove Member';

  @override
  String get memberRemoveBody =>
      'Dieses Mitglied verliert den Zugriff auf die Sammlung.';

  @override
  String get memberRemoveCancel => 'Discard';

  @override
  String get memberRemoveConfirm => 'Mitglied entfernen';

  @override
  String memberRemoveTitle(String name) {
    return '$name entfernen?';
  }

  @override
  String get membersEmpty => 'Noch keine Mitglieder.';

  @override
  String get membersEmptyHint => 'Lade jemanden über „Einladungen“ ein.';

  @override
  String get membersLoadError =>
      'Die Mitglieder konnten nicht geladen werden. Ziehe zum Aktualisieren nach unten.';

  @override
  String get membersSearchHint => 'Mitglieder suchen…';

  @override
  String get membersTile => 'Mitglieder';

  @override
  String get membersTitle => 'Mitglieder';

  @override
  String get modulePlaceholderBody =>
      'This module route is ready now. Its full workflow will arrive in a later phase.';

  @override
  String get modulePlaceholderTitle => 'Module Coming Next';

  @override
  String get more => 'Mehr';

  @override
  String moreProfileRole(String collection, String role) {
    return '$collection · $role';
  }

  @override
  String get moreHousehold => 'Haushalt';

  @override
  String get moreInviteSomeone => 'Jemanden einladen';

  @override
  String get moreInviteSomeoneSub => 'Link oder Code senden';

  @override
  String get moreSwitchHousehold => 'Haushalt wechseln';

  @override
  String get moreCollectionSettings => 'Sammlungseinstellungen';

  @override
  String get moreMakeItYours => 'Mach es zu deinem';

  @override
  String get moreLookAndFeelSub => 'Farben, Glas, Textgröße';

  @override
  String get moreYourAppsSub => 'Apps ein- oder ausschalten';

  @override
  String get moreAllAppsSub => 'Eine deiner Apps öffnen';

  @override
  String get moreAccessData => 'Zugriff & Daten';

  @override
  String moreNotificationsNew(int count) {
    return '$count neu';
  }

  @override
  String get moreNotificationsNone => 'Nichts Neues';

  @override
  String get moreSecurity => 'Sicherheit & Anmeldung';

  @override
  String get moreSecuritySub => 'Zwei-Schritt-Anmeldung, Passkeys, Sitzungen';

  @override
  String get moreSyncBackup => 'Sync & Sicherung';

  @override
  String get moreHelp => 'Hilfe';

  @override
  String get moreHelpTips => 'Hilfe & Tipps';

  @override
  String get moreHelpTipsSub => 'Anleitungen und Support-Links';

  @override
  String get moreHelpDocs => 'Dokumentation';

  @override
  String get moreHelpReportBug => 'Fehler melden';

  @override
  String get moreHelpRequestFeature => 'Funktion wünschen';

  @override
  String get moreShowWelcome => 'Willkommen erneut zeigen';

  @override
  String get moreShowWelcomeSub => 'Die ersten Schritte wiederholen';

  @override
  String get moreAdvanced => 'Erweitert';

  @override
  String get moreAdvancedSub => 'Serveradresse und Entwickleroptionen';

  @override
  String get name => 'Name';

  @override
  String get nameLabel => 'Name';

  @override
  String get navTags => 'Tags';

  @override
  String get newPasswordLabel => 'Neues Passwort';

  @override
  String get newToHoomi => 'Neu bei Hoomi?';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get noAttachments => 'Keine Anhänge';

  @override
  String get noCustomFields => 'Keine benutzerdefinierten Felder';

  @override
  String get noDate => 'No date';

  @override
  String get noItemPhotosYet => 'Noch keine Fotos';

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
  String get notifBell => 'Benachrichtigungen';

  @override
  String get notifDeleteError =>
      'Benachrichtigung konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get notifEmptyBody =>
      'Noch keine Benachrichtigungen. Schau später wieder vorbei.';

  @override
  String get notifEmptyTitle => 'Alles erledigt';

  @override
  String get notificationChannelsEmailDigest => 'E-Mail-Zusammenfassung';

  @override
  String get notificationChannelsLoadError =>
      'Kanaleinstellungen konnten nicht geladen werden.';

  @override
  String get notificationChannelsPushEnabled => 'Push-Benachrichtigungen';

  @override
  String get notificationChannelsQuietHours => 'Ruhezeiten';

  @override
  String get notificationChannelsQuietHoursEnd => 'Ende';

  @override
  String get notificationChannelsQuietHoursOff => 'Aus';

  @override
  String get notificationChannelsQuietHoursStart => 'Beginn';

  @override
  String get notificationChannelsSaved => 'Kanaleinstellungen gespeichert';

  @override
  String get notificationChannelsTitle => 'Benachrichtigungskanäle';

  @override
  String get notificationLogExportCsv => 'CSV exportieren';

  @override
  String notificationLogRetried(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Benachrichtigungen erneut gesendet.',
      one: '1 Benachrichtigung erneut gesendet.',
      zero: 'Keine fehlgeschlagenen Benachrichtigungen.',
    );
    return '$_temp0';
  }

  @override
  String get notificationLogRetryFailed => 'Fehlgeschlagene erneut senden';

  @override
  String get notificationsModule => 'Notifications';

  @override
  String get notificationsToggleDescription =>
      'Zeigt ein Banner, wenn eine Benachrichtigung eintrifft, während Hoomi geöffnet ist.';

  @override
  String get notificationsToggleLabel => 'In-App-Hinweise';

  @override
  String get notifierCreate => 'Hinzufügen';

  @override
  String get notifierCreateTitle => 'Neuer Notifier';

  @override
  String get notifierDelete => 'Löschen';

  @override
  String get notifierEditTitle => 'Notifier bearbeiten';

  @override
  String get notifierIsActive => 'Aktiv';

  @override
  String get notifierName => 'Name';

  @override
  String get notifierSave => 'Speichern';

  @override
  String get notifiersEmpty => 'Noch keine Webhook-Notifier.';

  @override
  String get notifiersEmptyHint =>
      'Füge einen hinzu, um Hinweise an Discord, Slack, Telegram und mehr zu senden.';

  @override
  String get notifiersLoadError =>
      'Die Webhook-Benachrichtigungen konnten nicht geladen werden. Ziehe zum Aktualisieren nach unten.';

  @override
  String get notifiersTile => 'Webhook-Benachrichtigungen';

  @override
  String get notifiersTitle => 'Webhook-Notifier';

  @override
  String get notifierTestFailed => 'Test fehlgeschlagen.';

  @override
  String get notifierTestSuccess => 'Testbenachrichtigung gesendet.';

  @override
  String get notifierUrl => 'Shoutrrr-URL';

  @override
  String get notifierUrlHint => 'e.g. ntfy://topic';

  @override
  String get notifLoadError =>
      'Benachrichtigungen konnten nicht geladen werden. Zum Aktualisieren nach unten ziehen.';

  @override
  String get notifMarkAllRead => 'Alle als gelesen markieren';

  @override
  String get notifMarkAllReadError =>
      'Nicht alle konnten als gelesen markiert werden. Versuche es erneut.';

  @override
  String get notifPrefEmailLabel => 'Email notifications';

  @override
  String get notifPreferencesTitle => 'Benachrichtigungseinstellungen';

  @override
  String get notifPrefInAppLabel => 'In-App-Benachrichtigungen';

  @override
  String get notifPrefPushLabel => 'Push notifications';

  @override
  String get notifScreenTitle => 'Benachrichtigungen';

  @override
  String notifNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neu',
      one: '1 neu',
      zero: 'Nichts Neues',
    );
    return '$_temp0';
  }

  @override
  String get notifNothingToOpen =>
      'Für diese Benachrichtigung gibt es nichts zu öffnen';

  @override
  String get notifPrefOtherGroup => 'Sonstiges';

  @override
  String get nullFieldPlaceholder => '—';

  @override
  String get ocrFailureSnackbar =>
      'Beleg konnte nicht gelesen werden – bitte Felder manuell ausfüllen.';

  @override
  String get ocrSuccessBannerDismiss => 'Schließen';

  @override
  String get ocrSuccessBannerText => 'Beleg gescannt – Felder vorausgefüllt.';

  @override
  String get ocrSuccessBannerUndo => 'Rückgängig';

  @override
  String get onboardingCommonBack => 'Zurück';

  @override
  String get onboardingCommonFinish => 'Fertig';

  @override
  String get onboardingCommonNext => 'Weiter';

  @override
  String get onboardingStepCurrencySubtitle => 'Für Preise und Berichte.';

  @override
  String get onboardingStepCurrencyTitle => 'Wähle deine Währung';

  @override
  String get onboardingStepDashboardBody =>
      'Wir wählen Widgets basierend auf deiner Auswahl.';

  @override
  String get onboardingStepDashboardCta => 'Standard verwenden';

  @override
  String get onboardingStepDashboardSkip => 'Überspringen';

  @override
  String get onboardingStepDashboardTitle => 'Dein Dashboard';

  @override
  String get onboardingStepDashboardWhereToFind =>
      'Du findest sie im Menü oder unter Mehr › Module.';

  @override
  String get onboardingStepLanguageSubtitle => 'Wir übersetzen die ganze App.';

  @override
  String get onboardingStepLanguageTitle => 'Wähle deine Sprache';

  @override
  String get onboardingStepModulesClear => 'Optionale leeren';

  @override
  String get onboardingStepModulesCoreLocked => 'Immer aktiv';

  @override
  String onboardingStepModulesCount(int n, int total) {
    return '$n von $total ausgewählt';
  }

  @override
  String get onboardingStepModulesSelectAll => 'Alle optionalen wählen';

  @override
  String get onboardingStepModulesSubtitle =>
      'Schalte ab, was du nicht brauchst — jederzeit änderbar.';

  @override
  String get onboardingStepModulesTitle => 'Wähle, was du trackst';

  @override
  String get onboardingWelcomeBody =>
      'Dein Zuhause, auf deine Weise organisiert.';

  @override
  String get onboardingWelcomeCta => 'Loslegen';

  @override
  String get onboardingWelcomeTitle => 'Willkommen bei Hoomi';

  @override
  String get onboardingWelcomeLead =>
      'Behalte alles zu Hause im Blick: deine Sachen, Lebensmittel, Rechnungen und mehr. Alles an einem Ort, gemeinsam mit deiner Familie.';

  @override
  String get onboardingLangCurrencyTitle => 'Sprache & Währung';

  @override
  String get onboardingLangCurrencySubtitle =>
      'Wähle, in welcher Sprache Hoomi mit dir spricht und wie Preise angezeigt werden.';

  @override
  String get onboardingLanguage => 'Sprache';

  @override
  String get onboardingCurrency => 'Währung';

  @override
  String get onboardingAppsTitle => 'Was möchtest du im Blick behalten?';

  @override
  String onboardingAppsSubtitle(String items, String rooms) {
    return 'Wähle so viele, wie du möchtest. $items und $rooms sind immer dabei.';
  }

  @override
  String get onboardingLookTitle => 'Wähle einen Look';

  @override
  String get onboardingLookSubtitle =>
      'Farben, Glas und Textgröße kannst du später unter „Aussehen“ ändern.';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get onboardingContinueToSignIn => 'Weiter zur Anmeldung';

  @override
  String get onboardingDone => 'Fertig';

  @override
  String get onboardingFinishError =>
      'Einrichtung konnte nicht abgeschlossen werden. Bitte versuche es erneut.';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String onboardingStepOf(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get splashWordmark => 'hoomi';

  @override
  String get splashTagline => 'dein Zuhause, organisiert.';

  @override
  String get openModuleDrawer => 'Open Module Drawer';

  @override
  String get openSourceLicensesLabel => 'Open-Source-Lizenzen';

  @override
  String get orContinueWith => 'Or continue with';

  @override
  String get pantryAddToShoppingListAction => 'Zur Liste hinzufügen';

  @override
  String get pantryAddToShoppingListSuccess => 'Zur Einkaufsliste hinzugefügt';

  @override
  String get pantryAddToShoppingListTitle =>
      'Zu einer Einkaufsliste hinzufügen';

  @override
  String pantryFoodCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lebensmittel zu Hause',
      one: '1 Lebensmittel zu Hause',
    );
    return '$_temp0';
  }

  @override
  String get pantryUseSoon => 'Bald verbrauchen';

  @override
  String pantryGoodFor(String duration) {
    return 'Noch $duration gut';
  }

  @override
  String get pantryGoodForToday => 'Nur noch heute gut';

  @override
  String get pantryGoodForTomorrow => 'Noch bis morgen gut';

  @override
  String pantryUseOne(String name) {
    return '$name: eins verbrauchen';
  }

  @override
  String pantryAddOne(String name) {
    return '$name: eins hinzufügen';
  }

  @override
  String pantryUsedUp(String name) {
    return '$name aufgebraucht';
  }

  @override
  String pantryRunningLow(String amount) {
    return 'Wird knapp · noch $amount';
  }

  @override
  String pantryAmountLeft(String amount) {
    return 'Noch $amount';
  }

  @override
  String get pantryBuy => 'Kaufen';

  @override
  String get pantryAtAGlance => 'Auf einen Blick';

  @override
  String get pantryStockLevel => 'Bestand';

  @override
  String get pantryBatchDeleteAction => 'Löschen';

  @override
  String get pantryBatchDeleteDescription =>
      'Diese Charge wird dauerhaft entfernt.';

  @override
  String get pantryBatchDeleteSuccess => 'Charge gelöscht';

  @override
  String get pantryBatchDeleteTitle => 'Charge löschen?';

  @override
  String get pantryBatchEditAction => 'Bearbeiten';

  @override
  String get pantryBatchesClearFilters => 'Filter zurücksetzen';

  @override
  String get pantryBatchesEmptyBody =>
      'Füge eine Charge hinzu, um Bestand und Ablaufdaten zu verfolgen.';

  @override
  String get pantryBatchesEmptyCta => 'Erste Charge hinzufügen';

  @override
  String get pantryBatchesEmptyTitle => 'Noch keine Chargen';

  @override
  String get pantryBatchesError => 'Chargen konnten nicht geladen werden.';

  @override
  String get pantryBatchesFilterActive => 'Aktiv';

  @override
  String get pantryBatchesFilterAll => 'Alle';

  @override
  String get pantryBatchesFilterConsumed => 'Verbraucht';

  @override
  String get pantryBatchesFilterExpired => 'Abgelaufen';

  @override
  String get pantryBatchesFilterExpiringSoon => 'Bald ablaufend';

  @override
  String get pantryBatchesLoading => 'Chargen werden geladen…';

  @override
  String get pantryBatchesNoResultsBody =>
      'Ändere die Suche oder die Filter, um weitere Chargen anzuzeigen.';

  @override
  String get pantryBatchesNoResultsTitle => 'Keine passenden Chargen';

  @override
  String pantryBatchesQuantityValue(String quantity) {
    return 'Menge: $quantity';
  }

  @override
  String get pantryBatchesSearchHint =>
      'Chargen, Lose, Hersteller oder Notizen durchsuchen';

  @override
  String pantryBatchesShowingCount(int shown, int total) {
    return '$shown von $total werden angezeigt';
  }

  @override
  String get pantryBatchesSortApply => 'Sortierung anwenden';

  @override
  String get pantryBatchesSortAscending => 'Aufsteigend';

  @override
  String get pantryBatchesSortButton => 'Sortieren';

  @override
  String get pantryBatchesSortBy => 'Chargen sortieren nach';

  @override
  String get pantryBatchesSortDescending => 'Absteigend';

  @override
  String get pantryBatchesSummaryActive => 'Aktive Chargen';

  @override
  String get pantryBatchesSummaryExpired => 'Abgelaufene Chargen';

  @override
  String get pantryBatchesSummaryExpiring => 'Bald ablaufend';

  @override
  String get pantryBatchesSummaryTotal => 'Chargen insgesamt';

  @override
  String get pantryBatchesTitle => 'Chargen';

  @override
  String get pantryBatchesViewGrid => 'Raster';

  @override
  String get pantryBatchesViewList => 'Liste';

  @override
  String get pantryBatchesViewTable => 'Tabelle';

  @override
  String get pantryBatchExpiryDateLabel => 'Ablaufdatum (optional)';

  @override
  String get pantryBatchExpiryDateNotSet => 'Nicht gesetzt';

  @override
  String get pantryBatchFormAddTitle => 'Bestand hinzufügen';

  @override
  String get pantryBatchFormEditTitle => 'Charge bearbeiten';

  @override
  String get pantryBatchLotLabel => 'Los';

  @override
  String get pantryBatchManufacturerLabel => 'Hersteller';

  @override
  String get pantryBatchNotesLabel => 'Notizen';

  @override
  String get pantryBatchNumberLabel => 'Chargennummer';

  @override
  String get pantryBatchPriceInvalid => 'Gültigen Preis eingeben';

  @override
  String get pantryBatchPriceLabel => 'Preis';

  @override
  String get pantryBatchPurchaseDateLabel => 'Kaufdatum (optional)';

  @override
  String get pantryBatchPurchaseDateNotSet => 'Nicht gesetzt';

  @override
  String pantryBatchPurchasedOn(String date) {
    return 'Gekauft am $date';
  }

  @override
  String get pantryBatchQtyLabel => 'Menge';

  @override
  String get pantryBatchQtyMustBePositive => 'Menge muss größer als null sein';

  @override
  String get pantryBatchQtyRequired => 'Menge ist erforderlich';

  @override
  String get pantryBatchUpdated => 'Charge aktualisiert';

  @override
  String get pantryCategoriesClearSearch => 'Suche löschen';

  @override
  String get pantryCategoriesEmpty => 'Noch keine Kategorien';

  @override
  String get pantryCategoriesEmptyBody =>
      'Erstelle eine Kategorie, um deine Vorräte zu organisieren.';

  @override
  String get pantryCategoriesError =>
      'Kategorien konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get pantryCategoriesLoading => 'Kategorien werden geladen…';

  @override
  String pantryCategoriesNoResults(String query) {
    return 'Keine Kategorien entsprechen „$query“';
  }

  @override
  String get pantryCategoriesSearchHint => 'Kategorien durchsuchen';

  @override
  String get pantryCategoriesSortByName => 'Nach Name sortieren';

  @override
  String get pantryCategoriesTitle => 'Vorratskategorien';

  @override
  String pantryCategoryDeleteDescription(String name) {
    return '„$name“ wird entfernt. Artikel in dieser Kategorie werden anschließend keiner Kategorie zugeordnet.';
  }

  @override
  String get pantryCategoryDeleteSuccess => 'Kategorie gelöscht';

  @override
  String get pantryCategoryDeleteTitle => 'Kategorie löschen?';

  @override
  String get pantryCategoryEdit => 'Kategorie bearbeiten';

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
      other: '$count aktive Filter',
      one: '1 aktiver Filter',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesBatchesEmptyBody =>
      'Füge eine Charge hinzu, um Mengen, Preise, Losnummern und Hersteller zu verfolgen.';

  @override
  String get pantrySuppliesBatchesEmptyTitle => 'Noch keine Vorratschargen';

  @override
  String get pantrySuppliesBatchesFilterAll => 'Alle';

  @override
  String get pantrySuppliesBatchesFilterPriced => 'Mit Preis';

  @override
  String get pantrySuppliesBatchesFilterUnpriced => 'Ohne Preis';

  @override
  String get pantrySuppliesBatchesFilterWithLot => 'Mit Losnummer';

  @override
  String get pantrySuppliesBatchesFilterWithManufacturer => 'Mit Hersteller';

  @override
  String get pantrySuppliesBatchesSummaryPriced => 'Chargen mit Preis';

  @override
  String get pantrySuppliesBatchesSummaryTotal => 'Chargen insgesamt';

  @override
  String get pantrySuppliesBatchesSummaryWithLot => 'Mit Losnummer';

  @override
  String get pantrySuppliesBatchesSummaryWithManufacturer => 'Mit Hersteller';

  @override
  String pantrySuppliesBatchSemantics(String name, String quantity) {
    return '$name, Menge $quantity';
  }

  @override
  String get pantrySuppliesBatchUnnamed => 'Unbenannte Charge';

  @override
  String get pantrySuppliesCategoriesAction => 'Kategorien';

  @override
  String pantrySuppliesCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kategorien',
      one: '1 Kategorie',
      zero: 'Keine Kategorien',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesCategoriesFilterAll => 'Alle';

  @override
  String get pantrySuppliesCategoriesFilteredEmpty =>
      'Keine Kategorie entspricht diesen Filtern';

  @override
  String get pantrySuppliesCategoriesFilteredEmptyBody =>
      'Versuche eine andere Suche oder ändere den Beschreibungsfilter.';

  @override
  String get pantrySuppliesCategoriesFiltersTooltip => 'Kategorien filtern';

  @override
  String get pantrySuppliesCategoriesFilterWithDescription =>
      'Mit Beschreibung';

  @override
  String get pantrySuppliesCategoriesFilterWithoutDescription =>
      'Ohne Beschreibung';

  @override
  String get pantrySuppliesCategoriesRefresh => 'Kategorien aktualisieren';

  @override
  String get pantrySuppliesCategoriesSortAscending => 'Von A bis Z sortieren';

  @override
  String get pantrySuppliesCategoriesSortDescending => 'Von Z bis A sortieren';

  @override
  String get pantrySuppliesCategoriesViewTooltip => 'Kategorieansicht ändern';

  @override
  String get pantrySuppliesCategoryCreateSuccess => 'Kategorie hinzugefügt';

  @override
  String get pantrySuppliesCategoryDeleteError =>
      'Die Kategorie konnte nicht gelöscht werden. Bitte erneut versuchen.';

  @override
  String get pantrySuppliesCategoryLabel => 'Kategorie';

  @override
  String get pantrySuppliesCategoryNameRequired =>
      'Gib einen Kategorienamen ein.';

  @override
  String get pantrySuppliesCategoryNoDescription => 'Keine Beschreibung';

  @override
  String get pantrySuppliesCategorySaveError =>
      'Die Kategorie konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get pantrySuppliesCategoryUpdateSuccess => 'Kategorie aktualisiert';

  @override
  String get pantrySuppliesClearFilters => 'Suche und Filter löschen';

  @override
  String get pantrySuppliesClearSearch => 'Vorratssuche löschen';

  @override
  String get pantrySuppliesConsumeCta => 'Verbrauchen';

  @override
  String get pantrySuppliesConsumeError =>
      'Bestand konnte nicht verbraucht werden';

  @override
  String get pantrySuppliesConsumeQtyLabel => 'Menge';

  @override
  String get pantrySuppliesConsumeQtyRequired => 'Gültige Menge eingeben';

  @override
  String get pantrySuppliesConsumeQtyTooLarge =>
      'Menge überschreitet verfügbaren Bestand';

  @override
  String get pantrySuppliesConsumeSuccess => 'Bestand verbraucht';

  @override
  String get pantrySuppliesCreateBatchSection => 'Add initial stock (optional)';

  @override
  String get pantrySuppliesCreateCta => 'Vorrat hinzufügen';

  @override
  String get pantrySuppliesCreateError =>
      'Vorrat konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get pantrySuppliesCreateItemSectionBody =>
      'Benenne den Artikel und ergänze Angaben, mit denen er eindeutig erkennbar ist.';

  @override
  String get pantrySuppliesCreateItemSectionTitle => 'Vorratsdetails';

  @override
  String get pantrySuppliesCreateNotesSectionBody =>
      'Ergänze Einkaufs-, Nutzungs- oder Aufbewahrungshinweise für den Haushalt.';

  @override
  String get pantrySuppliesCreateNotesSectionTitle => 'Notizen';

  @override
  String get pantrySuppliesCreateStockHint =>
      'Bestand wird nach dem Anlegen über die Detailansicht hinzugefügt.';

  @override
  String get pantrySuppliesCreateStockSectionTitle => 'Anfangsbestand';

  @override
  String get pantrySuppliesCreateStorageSectionBody =>
      'Lege Ablageort, Einheit und den Grenzwert für niedrigen Bestand fest.';

  @override
  String get pantrySuppliesCreateStorageSectionTitle =>
      'Aufbewahrung und Überwachung';

  @override
  String get pantrySuppliesCreateSuccess => 'Vorratsartikel hinzugefügt';

  @override
  String get pantrySuppliesCreateTitle => 'Neuer Vorrat';

  @override
  String get pantrySuppliesDeleteError =>
      'Der Vorratsartikel konnte nicht gelöscht werden. Bitte erneut versuchen.';

  @override
  String get pantrySuppliesDeleteItemDescription =>
      'Der Artikel und sein gesamter Bestandsverlauf werden gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get pantrySuppliesDeleteItemMenu => 'Artikel löschen';

  @override
  String get pantrySuppliesDeleteItemTitle => 'Vorratsartikel löschen?';

  @override
  String get pantrySuppliesDeleteSuccess => 'Vorratsartikel gelöscht';

  @override
  String get pantrySuppliesDescriptionLabel => 'Beschreibung';

  @override
  String get pantrySuppliesDetailAddBatch => 'Charge hinzufügen';

  @override
  String get pantrySuppliesDetailBatchesSection => 'Bestandschargen';

  @override
  String get pantrySuppliesDetailError =>
      'Dieser Vorrat konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get pantrySuppliesDetailGoBack => 'Zurück';

  @override
  String get pantrySuppliesDetailLastConsumed => 'Zuletzt verbraucht';

  @override
  String get pantrySuppliesDetailLastRestocked => 'Zuletzt aufgefüllt';

  @override
  String get pantrySuppliesDetailLoading => 'Vorratsdetails werden geladen…';

  @override
  String get pantrySuppliesDetailNever => 'Nie';

  @override
  String get pantrySuppliesDetailNoBatches => 'Keine Bestandschargen erfasst.';

  @override
  String get pantrySuppliesDetailNoLocation => 'Kein Standort';

  @override
  String get supplyDetailHowMuchLeft => 'Wie viel ist noch da';

  @override
  String get supplyDetailDetails => 'Details';

  @override
  String get supplyDetailKeptIn => 'Aufbewahrt in';

  @override
  String get supplyDetailRunningLowAt => 'Wird knapp bei';

  @override
  String get supplyDetailNextExpiry => 'Nächstes Ablaufdatum';

  @override
  String get supplyDetailStockLevel => 'Bestand';

  @override
  String supplyDetailUsedUp(String name) {
    return '$name ist aufgebraucht';
  }

  @override
  String get pantrySuppliesDetailNoNotes => 'Keine Notizen';

  @override
  String get pantrySuppliesDetailNotFound => 'Vorrat nicht gefunden';

  @override
  String get pantrySuppliesDetailNotFoundBody =>
      'Dieser Artikel wurde möglicherweise gelöscht.';

  @override
  String get pantrySuppliesDetailRefresh =>
      'Vorratsdetails werden aktualisiert';

  @override
  String get pantrySuppliesDetailStockActionsSection => 'Bestandsaktionen';

  @override
  String pantrySuppliesDetailStockThreshold(int threshold, String unit) {
    return 'Warnung unter $threshold $unit';
  }

  @override
  String pantrySuppliesDetailTotalBatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Chargen',
      one: '1 Charge',
      zero: 'Keine Chargen',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesEditItemMenu => 'Artikel bearbeiten';

  @override
  String get pantrySuppliesEditItemTitle => 'Vorrat bearbeiten';

  @override
  String get pantrySuppliesEditSuccess => 'Vorrat aktualisiert';

  @override
  String get pantrySuppliesEmpty => 'Noch keine Vorräte';

  @override
  String get pantrySuppliesEmptyBody =>
      'Füge deinen ersten Vorratsartikel hinzu, um Bestände zu verfolgen.';

  @override
  String get pantrySuppliesError =>
      'Vorräte konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get pantrySuppliesExpiryLabel => 'Expiry';

  @override
  String get pantrySuppliesFilterApply => 'Filter anwenden';

  @override
  String get pantrySuppliesFilterApplyError =>
      'Die Filter konnten nicht angewendet werden. Bitte erneut versuchen.';

  @override
  String get pantrySuppliesFilterCategory => 'Kategorie';

  @override
  String get pantrySuppliesFilterClearError =>
      'Die Suche wurde gelöscht, aber die Filter konnten nicht zurückgesetzt werden.';

  @override
  String get pantrySuppliesFilteredEmpty =>
      'Keine Artikel entsprechen deinen Filtern';

  @override
  String get pantrySuppliesFilteredEmptyBody =>
      'Lösche Filter oder passe die Suche an.';

  @override
  String get pantrySuppliesFilterLocation => 'Standort';

  @override
  String get pantrySuppliesFilterLowStockOnly => 'Nur niedriger Bestand';

  @override
  String get pantrySuppliesFilterReset => 'Filter zurücksetzen';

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
  String get pantrySuppliesFilterTitle => 'Filter';

  @override
  String get pantrySuppliesFilterTooltip => 'Vorräte filtern';

  @override
  String pantrySuppliesIconOption(int index) {
    return 'Symboloption $index';
  }

  @override
  String get pantrySuppliesLoading => 'Vorräte werden geladen…';

  @override
  String get pantrySuppliesLocationLabel => 'Standort';

  @override
  String get pantrySuppliesLocationsError =>
      'Standorte konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get pantrySuppliesLocationsLoading => 'Standorte werden geladen…';

  @override
  String get pantrySuppliesLowStockChip => 'Niedriger Bestand';

  @override
  String get pantrySuppliesLowStockThresholdInvalid =>
      'Schwelle muss null oder höher sein';

  @override
  String get pantrySuppliesLowStockThresholdLabel =>
      'Grenzwert für niedrigen Bestand';

  @override
  String get pantrySuppliesNameLabel => 'Name';

  @override
  String get pantrySuppliesNameRequired => 'Name ist erforderlich';

  @override
  String get pantrySuppliesNoIcon => 'Kein Symbol ausgewählt';

  @override
  String get pantrySuppliesNoLocations => 'Keine Standorte verfügbar';

  @override
  String get pantrySuppliesNoStockToConsume =>
      'Es ist kein Bestand zum Verbrauchen verfügbar.';

  @override
  String get pantrySuppliesNotesLabel => 'Notizen';

  @override
  String get pantrySuppliesPriceLabel => 'Price';

  @override
  String get pantrySuppliesQuantityLabel => 'Menge';

  @override
  String pantrySuppliesQuantityWithUnit(String quantity, String unit) {
    return '$quantity $unit';
  }

  @override
  String get pantrySuppliesQuickFilterAll => 'Alle';

  @override
  String get pantrySuppliesRefreshError =>
      'Die Vorräte konnten nicht aktualisiert werden. Bitte erneut versuchen.';

  @override
  String get pantrySuppliesRestockDialogTitle => 'Bestand hinzufügen';

  @override
  String get pantrySuppliesRestockError =>
      'Bestand konnte nicht hinzugefügt werden. Versuche es erneut.';

  @override
  String get pantrySuppliesRestockSuccess => 'Bestand hinzugefügt';

  @override
  String get pantrySuppliesSaveChanges => 'Änderungen speichern';

  @override
  String get pantrySuppliesSearchHint => 'Vorräte durchsuchen…';

  @override
  String get pantrySuppliesSearchLabel => 'Vorräte durchsuchen';

  @override
  String get pantrySuppliesSelectIcon => 'Vorratssymbol auswählen';

  @override
  String pantrySuppliesStatsLowStockLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count niedrige Bestände',
      one: '1 niedriger Bestand',
      zero: 'Kein niedriger Bestand',
    );
    return '$_temp0';
  }

  @override
  String pantrySuppliesStatsTotalLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
      zero: 'Keine Artikel',
    );
    return '$_temp0';
  }

  @override
  String get pantrySuppliesSubtitle =>
      'Haushaltsvorräte suchen, filtern und verwalten.';

  @override
  String get pantrySuppliesTitle => 'Vorräte';

  @override
  String get pantrySuppliesBatchAdded => 'Charge hinzugefügt';

  @override
  String get pantrySuppliesBatchDeleteError =>
      'Charge konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get pantrySuppliesNameTaken =>
      'Es gibt bereits einen Vorrat mit diesem Namen.';

  @override
  String get pantrySuppliesCategoryNameTaken =>
      'Es gibt bereits eine Kategorie mit diesem Namen.';

  @override
  String get pantrySuppliesInitialQuantityLabel => 'Anfangsmenge (optional)';

  @override
  String get pantrySuppliesInitialQuantityHelper =>
      'Legt eine erste Charge an. Preise, Ablaufdaten und weitere Chargen fügst du auf der Artikelseite hinzu.';

  @override
  String get pantrySuppliesEditStockHint =>
      'Den Bestand änderst du auf der Artikelseite: auffüllen, verbrauchen oder eine Charge bearbeiten.';

  @override
  String get pantrySuppliesTotalCategoryNone => 'Keine';

  @override
  String get pantrySuppliesTotalStock => 'Gesamtbestand';

  @override
  String get pantrySuppliesUnitLabel => 'Einheit';

  @override
  String get pantrySuppliesViewGrid => 'Rasteransicht';

  @override
  String get pantrySuppliesViewList => 'Listenansicht';

  @override
  String get pantrySuppliesViewTable => 'Tabellenansicht';

  @override
  String pantrySuppliesVisibleCount(int count) {
    return '$count sichtbar';
  }

  @override
  String get password => 'Passwort';

  @override
  String get passwordMismatchError =>
      'Neues Passwort und Bestätigung stimmen nicht überein.';

  @override
  String get passwordTooShort =>
      'Das Passwort muss mindestens 8 Zeichen lang sein';

  @override
  String get passwordUpdatedNote => 'Passwort erfolgreich geändert.';

  @override
  String get payActivating => 'Dein Abo wird aktiviert…';

  @override
  String get payChoosePlan => 'Wähle deinen Tarif';

  @override
  String payDeepLinkSuccessToast(String tier) {
    return 'Kauf erfolgreich. Willkommen bei $tier!';
  }

  @override
  String get payFeatureCustomServer => 'Verbindung zu eigenem Server';

  @override
  String get payFeatureDashboard => 'Dashboard-Einblicke';

  @override
  String get payFeatureIncludedSemantic => 'Enthaltene Funktion';

  @override
  String get payFeatureInventory => 'Inventarverwaltung';

  @override
  String get payFeatureModules => 'Module';

  @override
  String get payFeatureNotIncludedSemantic => 'Nicht enthalten';

  @override
  String get payFeaturePremiumModules => 'Premium-Module';

  @override
  String get payFeatureRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get payFeatureServerUrl => 'Eigener Server';

  @override
  String get payGuardLockIconSemantic => 'Funktion gesperrt';

  @override
  String get payGuardUpgrade => 'Upgrade';

  @override
  String payGuardUpgradeSemantics(String tier, String featureName) {
    return 'Upgrade auf $tier, um $featureName zu nutzen';
  }

  @override
  String get payPaywallError => 'Hoomi konnte die Tarife nicht laden.';

  @override
  String get payPaywallLoading => 'Tarife werden geladen …';

  @override
  String get payPaywallRetry => 'Erneut versuchen';

  @override
  String get payPaywallSubheading =>
      'Wähle das Abo, das zu deiner Art passt, dein Zuhause zu verwalten.';

  @override
  String get payPurchaseError =>
      'Der Kauf konnte nicht gestartet werden. Versuche es gleich noch einmal.';

  @override
  String get payRestoreAction => 'Käufe wiederherstellen';

  @override
  String get payRestoreError =>
      'Hoomi konnte die Käufe gerade nicht wiederherstellen.';

  @override
  String get payRestoreLoading => 'Wird wiederhergestellt …';

  @override
  String get payRestoreSuccess => 'Käufe wiederhergestellt.';

  @override
  String get payTierCtaCurrentPlan => 'Aktueller Tarif';

  @override
  String get payTierCtaFreeGetStarted => 'Loslegen';

  @override
  String get payTierCtaPremiumGet => 'Premium holen';

  @override
  String get payTierCtaSelfHostGet => 'Self-Host holen';

  @override
  String get payTierFree => 'Kostenlos';

  @override
  String get payTierPremium => 'Premium';

  @override
  String get payTierPriceFree => 'Für immer kostenlos';

  @override
  String get payTierPricePremium => '4,99 \$ / Monat';

  @override
  String get payTierPriceSelfHostOnetime => '149 \$ einmalig';

  @override
  String get payTierRecommended => 'Empfohlen';

  @override
  String get payTierSelfHost => 'Self-Host';

  @override
  String get payWizardFinishSuccessNote => 'Self-Host-Server gespeichert.';

  @override
  String get payWizardStep1CtaDesktop => 'Zur Kasse';

  @override
  String get payWizardStep1CtaMobile => 'Self-Host-Lizenz kaufen';

  @override
  String get payWizardStep1Error =>
      'Der Self-Host-Kauf konnte nicht gestartet werden.';

  @override
  String get payWizardStep1Label => 'Self-Host-Lizenz kaufen';

  @override
  String get payWizardStep2Cta => 'Weiter';

  @override
  String get payWizardStep2ErrorEmpty =>
      'Gib eine Server-URL ein, um fortzufahren.';

  @override
  String get payWizardStep2ErrorFormat =>
      'Gib eine vollständige Adresse ein, z. B. https://hoomi.example.com';

  @override
  String get payWizardStep2FieldHelper =>
      'Vollständige Adresse inklusive http:// oder https://';

  @override
  String get payWizardStep2FieldLabel => 'Server-URL';

  @override
  String get payWizardStep2Label => 'Server-URL eingeben';

  @override
  String get payWizardStep3Back => 'Zurück';

  @override
  String get payWizardStep3Checking => 'Server wird geprüft …';

  @override
  String get payWizardStep3FailureMsg =>
      'Hoomi konnte diesen Server nicht erreichen.';

  @override
  String get payWizardStep3Finish => 'Fertig';

  @override
  String get payWizardStep3Label => 'Server prüfen';

  @override
  String get payWizardStep3Retry => 'Erneut versuchen';

  @override
  String get payWizardStep3SuccessMsg =>
      'Dein Server ist erreichbar. Du kannst die Einrichtung abschließen.';

  @override
  String get payWizardTitle => 'Self-Host einrichten';

  @override
  String get peopleAndRoles => 'People & Roles';

  @override
  String get pinnedModules => 'Pinned Modules';

  @override
  String get previewAttachment => 'Anhang ansehen';

  @override
  String get price => 'Preis';

  @override
  String get primaryPhoto => 'Primary Photo';

  @override
  String get primaryPhotoAlreadySet => 'Already primary photo';

  @override
  String get primaryPhotoTooltip => 'Hauptfoto';

  @override
  String get printingActiveSpoolsSection => 'Aktive Spulen';

  @override
  String get printingAddJob => 'Druckauftrag hinzufügen';

  @override
  String get printingAddJobTooltip => 'Auftrag hinzufügen';

  @override
  String get printingAddMaterialFabTooltip => 'Material hinzufügen';

  @override
  String get printingAddMaterialTooltip => 'Material hinzufügen';

  @override
  String get printingAddSpoolTooltip => 'Spule hinzufügen';

  @override
  String get printingAdjustWeight => 'Gewicht anpassen';

  @override
  String get printingAdjustWeightTooltip => 'Gewicht anpassen';

  @override
  String get printingAnalytics => 'Auswertungen';

  @override
  String get printingAnalyticsMaterialsLabel => 'Materialien';

  @override
  String get printingAutoArchiveEmpty => 'Leere Spulen automatisch archivieren';

  @override
  String get printingAutoArchiveExplanation =>
      'Wenn eine Spule leer ist, wird sie automatisch archiviert. Du kannst sie weiterhin manuell zurückholen.';

  @override
  String get printingBackupExportButton => 'Sicherung exportieren';

  @override
  String get printingBackupExportFailed =>
      'Export der Sicherung fehlgeschlagen. Versuche es erneut.';

  @override
  String get printingBackupExporting => 'Sicherung wird exportiert…';

  @override
  String get printingBackupExportSection => 'Export';

  @override
  String get printingBackupExportSuccess => 'Sicherung exportiert';

  @override
  String get printingBackupFileTooLarge => 'Datei zu groß (max. 25 MB)';

  @override
  String get printingBackupImportButton => 'Sicherung importieren';

  @override
  String printingBackupImportConfirmBody(int count) {
    return 'Vorhandene Einträge mit derselben UUID werden stillschweigend übersprungen. $count Einträge werden zusammengeführt.';
  }

  @override
  String get printingBackupImportConfirmTitle => 'Diese Sicherung importieren?';

  @override
  String get printingBackupImportCta => 'Importieren';

  @override
  String printingBackupImportErrors(int count) {
    return '$count Fehler';
  }

  @override
  String get printingBackupImportFailed =>
      'Import der Sicherung fehlgeschlagen. Versuche es erneut.';

  @override
  String get printingBackupImporting => 'Sicherung wird importiert…';

  @override
  String get printingBackupImportSection => 'Import';

  @override
  String printingBackupImportSkipped(int skipped) {
    return '$skipped übersprungen';
  }

  @override
  String printingBackupImportSuccess(int imported) {
    return 'Etwa $imported Einträge zusammengeführt';
  }

  @override
  String printingBackupPreviewExtraFieldDefs(int count) {
    return 'Zusatzfelder: $count';
  }

  @override
  String printingBackupPreviewFilaments(int count) {
    return 'Filamente: $count';
  }

  @override
  String printingBackupPreviewManufacturers(int count) {
    return 'Hersteller: $count';
  }

  @override
  String printingBackupPreviewPrintJobs(int count) {
    return 'Druckaufträge: $count';
  }

  @override
  String get printingBackupPreviewSettings => 'Einstellungen enthalten';

  @override
  String printingBackupPreviewSpools(int count) {
    return 'Spulen: $count';
  }

  @override
  String get printingBackupSettingsSheetEntry =>
      'Sicherung & Wiederherstellung';

  @override
  String get printingBackupTitle => 'Sicherung';

  @override
  String get printingBatchCreateAddRow => 'Zeile hinzufügen';

  @override
  String get printingBatchCreateCapReached => 'Maximal 50 Zeilen erreicht.';

  @override
  String get printingBatchCreateError =>
      'Spulen konnten nicht erstellt werden. Versuche es erneut.';

  @override
  String get printingBatchCreateRemoveRow => 'Zeile entfernen';

  @override
  String printingBatchCreateSubmitCta(int count) {
    return '$count Spulen erstellen';
  }

  @override
  String printingBatchCreateSuccess(int count) {
    return '$count Spulen erstellt';
  }

  @override
  String get printingBatchCreateTitle => 'Mehrere Spulen erstellen';

  @override
  String get printingBatchCreateTooltip => 'Mehrfach erstellen';

  @override
  String get printingBatchSpoolFilamentRequired => 'Wähle ein Filament aus';

  @override
  String get printingBatchSpoolWeightRequired => 'Anfangsgewicht eingeben';

  @override
  String get printingBedTempMax => 'Max. Betttemperatur (°C)';

  @override
  String get printingBedTempMin => 'Min. Betttemperatur (°C)';

  @override
  String get printingBottomExposureTime => 'Bodenbelichtung (s)';

  @override
  String get printingBulkActionArchive => 'Archivieren';

  @override
  String get printingBulkActionDelete => 'Löschen';

  @override
  String get printingBulkActionPastArchive => 'archiviert';

  @override
  String get printingBulkActionPastDelete => 'gelöscht';

  @override
  String get printingBulkActionPastUnarchive => 'wiederhergestellt';

  @override
  String printingBulkActionResult(String action, int affected, int total) {
    return '$affected von $total $action.';
  }

  @override
  String printingBulkActionResultAll(String action, int affected) {
    return '$affected Spule(n) $action.';
  }

  @override
  String printingBulkActionsCount(int count) {
    return 'Aktionen ($count)';
  }

  @override
  String get printingBulkActionUnarchive => 'Wiederherstellen';

  @override
  String printingBulkDeleteAction(int count) {
    return 'Löschen ($count)';
  }

  @override
  String get printingBulkDeleteCancel => 'Abbrechen';

  @override
  String printingBulkDeleteConfirm(int count) {
    return '$count Spulen löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String printingBulkDeleteDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Diese $count Spulen endgültig löschen? Dies kann nicht rückgängig gemacht werden.',
      one:
          'Diese Spule endgültig löschen? Dies kann nicht rückgängig gemacht werden.',
    );
    return '$_temp0';
  }

  @override
  String printingBulkDeleteSnackbarAll(int count) {
    return '$count Spulen entfernt';
  }

  @override
  String printingBulkDeleteSnackbarPartial(int affected, int total) {
    return '$affected von $total entfernt';
  }

  @override
  String get printingByMaterialSection => 'Nach Material';

  @override
  String get printingCatalogBrowseSemantic => 'Katalog durchsuchen';

  @override
  String get printingCatalogBulkImport => 'Auswahl importieren';

  @override
  String printingCatalogBulkImportFailed(String error) {
    return 'Sammelimport fehlgeschlagen: $error';
  }

  @override
  String get printingCatalogBulkResultClose => 'Fertig';

  @override
  String get printingCatalogBulkResultErrors => 'Fehler';

  @override
  String get printingCatalogBulkResultImported => 'Importiert';

  @override
  String get printingCatalogBulkResults => 'Ergebnisse des Sammelimports';

  @override
  String get printingCatalogBulkResultSkipped => 'Übersprungen';

  @override
  String printingCatalogBulkResultTruncate(Object count) {
    return 'Alle anzeigen ($count)';
  }

  @override
  String get printingCatalogClearSelection => 'Auswahl aufheben';

  @override
  String get printingCatalogColumns => 'Spalten';

  @override
  String get printingCatalogDiameterAny => 'Alle';

  @override
  String get printingCatalogDisabledBody =>
      'SpoolmanDB durchsuchen und Kandidaten importieren, sobald dies in den Druckeinstellungen aktiviert ist.';

  @override
  String get printingCatalogDisabledEnable => 'Druckeinstellungen öffnen';

  @override
  String get printingCatalogDisabledTitle => 'Externer Katalog deaktiviert';

  @override
  String printingCatalogEmptyFilterBody(String q) {
    return '$q lieferte keine Katalogeinträge.';
  }

  @override
  String get printingCatalogEmptyFilterTitle => 'Keine Treffer';

  @override
  String get printingCatalogEmptyInitialBody =>
      'Der zwischengespeicherte externe Katalog ist leer. Ziehe zum Aktualisieren und schau später wieder vorbei.';

  @override
  String get printingCatalogEmptyInitialTitle => 'Noch keine Katalogeinträge';

  @override
  String get printingCatalogError =>
      'Katalog konnte nicht geladen werden. Ziehe zum Aktualisieren oder versuche es erneut.';

  @override
  String get printingCatalogFilterApply => 'Filter anwenden';

  @override
  String get printingCatalogFilterClear => 'Filter löschen';

  @override
  String get printingCatalogFilterDiameter => 'Durchmesser (mm)';

  @override
  String get printingCatalogFilterManufacturer => 'Hersteller';

  @override
  String get printingCatalogFilterMaterial => 'Material';

  @override
  String get printingCatalogFilterTitle => 'Katalog filtern';

  @override
  String get printingCatalogJsonPreview => 'JSON-URL importieren';

  @override
  String get printingCatalogJsonPreviewBack => 'Zurück zum offiziellen Katalog';

  @override
  String get printingCatalogJsonPreviewInvalidUrl =>
      'HTTPS-URL eingeben (keine Anmeldedaten, keine privaten Hosts).';

  @override
  String printingCatalogJsonPreviewLoadFailed(Object message) {
    return 'Vorschau fehlgeschlagen: $message';
  }

  @override
  String get printingCatalogJsonPreviewSource => 'Vorschau';

  @override
  String get printingCatalogJsonPreviewSubmit => 'Kandidaten vorschauen';

  @override
  String get printingCatalogJsonPreviewTitle => 'JSON-URL importieren';

  @override
  String get printingCatalogJsonPreviewUrlLabel => 'Öffentliche JSON-URL';

  @override
  String get printingCatalogLoading => 'Katalog wird geladen…';

  @override
  String get printingCatalogNoFilters => 'Keine Filter aktiv';

  @override
  String get printingCatalogOptInBody =>
      'Dadurch wird der SpoolmanDB-Cache für diese Gruppe synchronisiert. Das Durchsuchen und Importieren aus dem öffentlichen Katalog erfordert Netzwerkzugriff.';

  @override
  String get printingCatalogOptInCancel => 'Abbrechen';

  @override
  String get printingCatalogOptInEnable => 'Aktivieren und synchronisieren';

  @override
  String printingCatalogOptInSyncFailed(Object message) {
    return 'Synchronisierung fehlgeschlagen: $message. Einstellung ist aktiviert — später erneut versuchen.';
  }

  @override
  String get printingCatalogOptInTitle => 'Externen Katalog aktivieren?';

  @override
  String printingCatalogPageIndicator(int page, int totalPages) {
    return 'Seite $page von $totalPages';
  }

  @override
  String get printingCatalogPaginationNext => 'Nächste Seite';

  @override
  String get printingCatalogPaginationPrev => 'Vorherige Seite';

  @override
  String get printingCatalogRefreshSemantic => 'Katalog aktualisieren';

  @override
  String get printingCatalogSearchClear => 'Suche zurücksetzen';

  @override
  String get printingCatalogSearchHint => 'Filamente oder Material suchen';

  @override
  String get printingCatalogSelectAll => 'Alle sichtbaren auswählen';

  @override
  String printingCatalogSelectedCount(Object count) {
    return 'Ausgewählt: $count';
  }

  @override
  String get printingCatalogTitle => 'Externer Katalog';

  @override
  String get printingCatalogViewGrid => 'Rasteransicht';

  @override
  String get printingCatalogViewList => 'Listenansicht';

  @override
  String get printingCatalogViewTable => 'Tabellenansicht';

  @override
  String get printingCompletedJobs => 'Abgeschlossen';

  @override
  String get printingConsumption => 'Verbrauch';

  @override
  String get printingConsumptionChartSemantics =>
      'Balkendiagramm des monatlichen Filamentverbrauchs';

  @override
  String get printingConsumptionChartTitle => 'Monatlicher Verbrauch (g)';

  @override
  String get printingConsumptionFirstUsed => '[de] First used';

  @override
  String get printingConsumptionLastUsed => '[de] Last used';

  @override
  String get printingConsumptionNotYetUsed => '[de] Not yet used';

  @override
  String get printingConsumptionSection => 'Verbrauch';

  @override
  String get printingCreateSpool => 'Spule hinzufügen';

  @override
  String get printingDashboard => 'Druck-Dashboard';

  @override
  String get printingDashboardConfigError =>
      'Layout konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get printingDashboardConfigLoading => 'Layout wird geladen…';

  @override
  String get printingDashboardConfigSaveError =>
      'Layout konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get printingDashboardConfigTitle => 'Dashboard-Widgets';

  @override
  String get printingDashboardOverviewDescription =>
      'Verwalte deinen Spulenbestand, behalte den Materialverbrauch im Blick und greife zentral auf alle Druckwerkzeuge zu.';

  @override
  String get printingDashboardTitle => '3D-Druck';

  @override
  String printingDeleteFilamentConfirm(String name) {
    return '„$name“ löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get printingDeleteSpoolConfirm =>
      'Diese Spule löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get printingDeleteSpoolMenu => 'Spule löschen';

  @override
  String get printingDetailInitial => 'Anfangswert';

  @override
  String get printingDetailLocation => 'Lagerort';

  @override
  String get printingDetailOpened => 'Geöffnet';

  @override
  String get printingDetailPrice => 'Preis';

  @override
  String get printingDetailPurchased => 'Gekauft';

  @override
  String get printingDetailRemaining => 'Verbleibend';

  @override
  String get printingEditLocation => 'Lagerort bearbeiten';

  @override
  String get printingEditSpoolTitle => 'Spule bearbeiten';

  @override
  String get printingEditSpoolTooltip => 'Spule bearbeiten';

  @override
  String get printingEmptyBody =>
      'Füge deine erste Spule hinzu, um den Filamentverbrauch zu erfassen.';

  @override
  String get printingEmptyCta => 'Spule hinzufügen';

  @override
  String get printingEmptyHeading => 'Noch keine Spulen';

  @override
  String get printingEmptyJobs =>
      'Noch keine Aufträge. Tippe auf +, um einen hinzuzufügen.';

  @override
  String get printingErrorState =>
      'Druckdaten konnten nicht geladen werden. Zum Aktualisieren nach unten ziehen.';

  @override
  String printingEventSpoolEmptyBody(String name) {
    return '$name ist leer';
  }

  @override
  String get printingEventSpoolEmptyTitle => 'Spule leer';

  @override
  String printingEventSpoolLowBody(String name, String percent) {
    return '$name: $percent % übrig';
  }

  @override
  String get printingEventSpoolLowTitle => 'Spule fast leer';

  @override
  String get printingExposureTime => 'Belichtungszeit (s)';

  @override
  String get printingExternalId => 'Externe ID';

  @override
  String get printingExternalIdDuplicate =>
      'Bereits in dieser Gruppe verwendet';

  @override
  String get printingExternalIdHint => 'Katalogreferenz (optional)';

  @override
  String get printingExternalIdTooLong => 'Max. 255 Zeichen';

  @override
  String get printingExtraFieldsAddAction => 'Feld hinzufügen';

  @override
  String printingExtraFieldsChoicesSuffix(int count) {
    return '$count Optionen';
  }

  @override
  String printingExtraFieldsCountLabel(int count) {
    return 'Zeige $count';
  }

  @override
  String get printingExtraFieldsDeleteAction => 'Löschen';

  @override
  String printingExtraFieldsDeleteConfirmBody(String name) {
    return '\'$name\' löschen? Bestehende Werte bleiben erhalten.';
  }

  @override
  String get printingExtraFieldsDeleteConfirmTitle => 'Feld löschen';

  @override
  String get printingExtraFieldsDeleteFailed => 'Löschen fehlgeschlagen.';

  @override
  String printingExtraFieldsDeleteSuccess(String name) {
    return 'Feld \'$name\' gelöscht.';
  }

  @override
  String get printingExtraFieldsEditAction => 'Bearbeiten';

  @override
  String get printingExtraFieldsEntityFilament => 'Filamente';

  @override
  String get printingExtraFieldsEntityManufacturer => 'Hersteller';

  @override
  String get printingExtraFieldsEntitySpool => 'Spulen';

  @override
  String get printingExtraFieldsError =>
      'Zusätzliche Felder konnten nicht geladen werden.';

  @override
  String get printingExtraFieldsLoading =>
      'Zusätzliche Felder werden geladen...';

  @override
  String printingExtraFieldsNoDataSubtitle(String entity) {
    return 'Fügen Sie Felder hinzu, die im Formular für $entity angezeigt werden.';
  }

  @override
  String get printingExtraFieldsNoDataTitle =>
      'Keine benutzerdefinierten Felder';

  @override
  String get printingFabTooltip => 'Spule hinzufügen';

  @override
  String get printingFailedJobs => 'Fehlgeschlagen';

  @override
  String get printingFilamentColor => 'Farbe';

  @override
  String get printingFilamentColorHex => 'Farbe (Hex)';

  @override
  String get printingFilamentDeletedSnackbar => 'Material gelöscht';

  @override
  String get printingFilamentDensity => 'Dichte (g/cm³)';

  @override
  String get printingFilamentDiameter => 'Durchmesser (mm)';

  @override
  String get printingFilamentFormCancel => 'Schließen';

  @override
  String get printingFilamentFormColorLabel => 'Farbe (optional)';

  @override
  String get printingFilamentFormCtaCreate => 'Material erstellen';

  @override
  String get printingFilamentFormCtaEdit => 'Material speichern';

  @override
  String get printingFilamentFormError =>
      'Material konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get printingFilamentFormManufacturerLabel => 'Hersteller (optional)';

  @override
  String get printingFilamentFormMaterialLabel =>
      'Materialtyp (z. B. PLA, ABS)';

  @override
  String get printingFilamentFormNameLabel => 'Name';

  @override
  String get printingFilamentFormNotesLabel => 'Notizen (optional)';

  @override
  String get printingFilamentFormSuccessCreate => 'Material hinzugefügt';

  @override
  String get printingFilamentFormSuccessEdit => 'Material aktualisiert';

  @override
  String get printingFilamentFormTitleCreate => 'Neues Material';

  @override
  String get printingFilamentFormTitleEdit => 'Material bearbeiten';

  @override
  String get printingFilamentFormTypeFilament => 'Filament';

  @override
  String get printingFilamentFormTypeResin => 'Harz';

  @override
  String get printingFilamentManufacturer => 'Hersteller';

  @override
  String get printingFilamentMaterial => 'Materialtyp';

  @override
  String get printingFilamentName => 'Materialname';

  @override
  String get printingFilamentPickerEmpty => 'Keine Materialien gefunden';

  @override
  String get printingFilamentPickerSearchHint => 'Filamente suchen…';

  @override
  String get printingFilamentPickerTitle => 'Filament auswählen';

  @override
  String get printingFilamentType => 'Typ';

  @override
  String get printingFilamentTypeFilament => 'Filament';

  @override
  String get printingFilamentTypeResin => 'Harz';

  @override
  String get printingFinish => 'Oberfläche';

  @override
  String get printingFinishGlossy => 'Glänzend';

  @override
  String get printingFinishMatte => 'Matt';

  @override
  String get printingGlow => 'Leuchtend';

  @override
  String get printingImportDuplicateCta => 'Vorhandenes Material öffnen';

  @override
  String get printingImportDuplicateProblem =>
      'Dieser Katalogeintrag ist bereits mit einem Filament verknüpft';

  @override
  String get printingImportDuplicateSolution =>
      'Öffne das vorhandene Material oder wähle einen anderen Katalogeintrag.';

  @override
  String get printingImportFromCatalog => 'Aus Katalog importieren';

  @override
  String get printingImportNameConflictBody =>
      'Dieser Katalogeintrag hat denselben Namen wie ein vorhandenes Filament. Öffne das vorhandene Filament oder importiere diesen Eintrag mit einem anderen Namen.';

  @override
  String get printingImportNameConflictImportAsNew => 'Als neu importieren';

  @override
  String get printingImportNameConflictOpenExisting => 'Vorhandenes öffnen';

  @override
  String printingImportNameConflictTitle(String existingName) {
    return '$existingName existiert bereits in dieser Gruppe';
  }

  @override
  String get printingImportSheetCancel => 'Import verwerfen';

  @override
  String get printingImportSheetColorHelper =>
      'Katalogfarbe ersetzen — leer lassen, um sie zu behalten';

  @override
  String get printingImportSheetOverrideHeader => 'Standardwerte überschreiben';

  @override
  String get printingImportSheetOverrideHelper =>
      'Felder leer lassen, um die Katalogwerte zu behalten';

  @override
  String get printingImportSheetPreviewLabel => 'Katalogvorschau';

  @override
  String get printingImportSheetSubmit => 'Filament importieren';

  @override
  String get printingImportSheetSubmitting => 'Filament wird importiert…';

  @override
  String printingImportSheetSubtitle(String manufacturer, String material) {
    return 'Von $manufacturer · $material';
  }

  @override
  String get printingImportSheetTitle => 'Filament importieren';

  @override
  String get printingImportStaleCta => 'Katalog aktualisieren';

  @override
  String get printingImportStaleProblem =>
      'Dieser Katalogeintrag ist nicht mehr verfügbar';

  @override
  String get printingImportStaleSolution =>
      'Aktualisiere den Katalog und wähle den Eintrag vor dem Import erneut aus.';

  @override
  String printingImportSuccessSnackbar(String name) {
    return '$name importiert';
  }

  @override
  String get printingInitialWeightLabel => 'Anfangsgewicht (g)';

  @override
  String get printingInventoryArchivedEmpty => 'Keine archivierten Spulen.';

  @override
  String printingInventoryArchivedSection(int count) {
    return 'Archiviert ($count)';
  }

  @override
  String printingInventoryArchiveSnackbarAll(int count) {
    return '$count Spulen archiviert';
  }

  @override
  String printingInventoryArchiveSnackbarPartial(int affected, int total) {
    return '$affected von $total archiviert';
  }

  @override
  String get printingInventoryChipAll => 'Alle';

  @override
  String get printingInventoryChipBottles => 'Flaschen';

  @override
  String get printingInventoryChipLow => 'Niedriger Bestand';

  @override
  String get printingInventoryChipSpools => 'Spulen';

  @override
  String get printingInventoryClearFilters => 'Filter zurücksetzen';

  @override
  String printingInventoryCountOf(int visible, int total) {
    return 'Zeige $visible von $total';
  }

  @override
  String get printingInventoryEmptyFiltered =>
      'Keine Spulen passen zu den aktuellen Filtern.';

  @override
  String get printingInventorySearchHint =>
      'Spulen, Materialien, Notizen suchen…';

  @override
  String get printingInventoryStatActive => 'Aktiv';

  @override
  String get printingInventoryStatLow => 'Niedrig';

  @override
  String get printingInventoryStatTotal => 'Gesamt';

  @override
  String get printingInventoryStatWeight => 'Verbleibend';

  @override
  String get printingInventoryTitle => 'Spulen / Flaschen';

  @override
  String printingInventoryUnarchiveSnackbarAll(int count) {
    return '$count Spulen wiederhergestellt';
  }

  @override
  String printingInventoryUnarchiveSnackbarPartial(int affected, int total) {
    return '$affected von $total wiederhergestellt';
  }

  @override
  String printingItemDragLabel(String name) {
    return '$name an einen anderen Standort ziehen';
  }

  @override
  String get printingItemMove => 'Element verschieben';

  @override
  String printingItemMoveTo(String name) {
    return 'Nach $name verschieben';
  }

  @override
  String printingItemOpenDetails(String name) {
    return 'Details für $name öffnen';
  }

  @override
  String get printingItemTypeBottle => 'Harzflasche';

  @override
  String get printingItemTypeFilament => 'Filamentspule';

  @override
  String get printingJobDeleteConfirm =>
      'Diesen Auftrag löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get printingJobDeletedSnackbar => 'Auftrag gelöscht';

  @override
  String get printingJobDeleteMenu => 'Auftrag löschen';

  @override
  String get printingJobDuration => 'Dauer (min)';

  @override
  String get printingJobEditMenu => 'Auftrag bearbeiten';

  @override
  String get printingJobFormCtaCreate => 'Auftrag hinzufügen';

  @override
  String get printingJobFormCtaEdit => 'Auftrag speichern';

  @override
  String get printingJobFormDismiss => 'Schließen';

  @override
  String get printingJobFormDurationLabel => 'Dauer (Minuten)';

  @override
  String get printingJobFormError =>
      'Auftrag konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get printingJobFormNameLabel => 'Auftragsname';

  @override
  String get printingJobFormNotesLabel => 'Notizen (optional)';

  @override
  String get printingJobFormStatusChangeBody =>
      'Wenn der Status auf „Abgeschlossen“ oder von „Abgeschlossen“ weg geändert wird, wird das verbrauchte Gewicht der zugehörigen Spule angepasst. Das Restgewicht der Spule wird entsprechend aktualisiert.';

  @override
  String get printingJobFormStatusChangeTitle => 'Auftragsstatus ändern?';

  @override
  String get printingJobFormSuccessCreate => 'Auftrag hinzugefügt';

  @override
  String get printingJobFormSuccessEdit => 'Auftrag aktualisiert';

  @override
  String get printingJobFormTitleCreate => 'Neuer Druckauftrag';

  @override
  String get printingJobFormTitleEdit => 'Auftrag bearbeiten';

  @override
  String get printingJobFormWeightLabel => 'Verbrauchtes Gewicht (g)';

  @override
  String get printingJobName => 'Auftragsname';

  @override
  String get printingJobPrintedAt => 'Gedruckt am';

  @override
  String get printingJobPrinterName => 'Druckername';

  @override
  String get printingJobs => 'Druckaufträge';

  @override
  String get printingJobStatus => 'Status';

  @override
  String get printingJobStatusCancelled => 'Abgebrochen';

  @override
  String get printingJobStatusCompleted => 'Abgeschlossen';

  @override
  String get printingJobStatusFailed => 'Fehlgeschlagen';

  @override
  String get printingJobStatusInProgress => 'In Bearbeitung';

  @override
  String get printingJobWeight => 'Verbrauchtes Gewicht (g)';

  @override
  String get printingKanbanFilter => 'Filter';

  @override
  String get printingKanbanSearchHint => 'Lagerorte und Artikel suchen…';

  @override
  String get printingLabelPresetColumns => 'Spalten';

  @override
  String get printingLabelPresetCustomDimsRequired =>
      'Für ein eigenes Papierformat sind Breite und Höhe erforderlich.';

  @override
  String get printingLabelPresetDeleteBody =>
      'Diese Vorlage wird für alle in dieser Gruppe entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get printingLabelPresetDeleteCta => 'Vorlage löschen';

  @override
  String get printingLabelPresetDeleteTitle => 'Vorlage löschen?';

  @override
  String get printingLabelPresetEdit => 'Vorlage bearbeiten';

  @override
  String get printingLabelPresetHeightMm => 'Höhe (mm)';

  @override
  String get printingLabelPresetMarginBottom => 'Rand unten (mm)';

  @override
  String get printingLabelPresetMarginLeft => 'Rand links (mm)';

  @override
  String get printingLabelPresetMarginRequired => 'Rand muss ≥ 0 sein.';

  @override
  String get printingLabelPresetMarginRight => 'Rand rechts (mm)';

  @override
  String get printingLabelPresetMarginTop => 'Rand oben (mm)';

  @override
  String get printingLabelPresetNameLabel => 'Name';

  @override
  String get printingLabelPresetNameRequired => 'Name ist erforderlich.';

  @override
  String get printingLabelPresetPaperSize62mm => '62 mm';

  @override
  String get printingLabelPresetPaperSizeA4 => 'A4';

  @override
  String get printingLabelPresetPaperSizeCustom => 'Eigenes';

  @override
  String get printingLabelPresetPaperSizeLabel => 'Papierformat';

  @override
  String get printingLabelPresetPaperSizeLetter => 'Letter';

  @override
  String get printingLabelPresetPerItemCopies => 'Kopien pro Element';

  @override
  String get printingLabelPresetQrModeBoth => 'Beides';

  @override
  String get printingLabelPresetQrModeLabel => 'QR-Anzeigemodus';

  @override
  String get printingLabelPresetQrModeNone => 'Kein';

  @override
  String get printingLabelPresetQrModeUrl => 'URL';

  @override
  String get printingLabelPresetQrModeWebscheme => 'Web-Schema';

  @override
  String get printingLabelPresetRows => 'Zeilen';

  @override
  String get printingLabelPresetSaveError =>
      'Vorlage konnte nicht gespeichert werden.';

  @override
  String get printingLabelPresetsCreated => 'Vorlage erstellt.';

  @override
  String printingLabelPresetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Vorlagen',
      one: '1 Vorlage',
    );
    return '$_temp0';
  }

  @override
  String get printingLabelPresetsDeleted => 'Vorlage gelöscht.';

  @override
  String get printingLabelPresetsListEmpty =>
      'Noch keine Vorlagen — erstelle eine, um zu beginnen.';

  @override
  String get printingLabelPresetsListError =>
      'Etikettvorlagen konnten nicht geladen werden.';

  @override
  String get printingLabelPresetsNew => 'Neue Vorlage';

  @override
  String get printingLabelPresetsSettingsLink => 'Etikettvorlagen';

  @override
  String get printingLabelPresetsTitle => 'Etikettvorlagen';

  @override
  String get printingLabelPresetsUpdated => 'Vorlage aktualisiert.';

  @override
  String get printingLabelPresetTemplate => 'Vorlage';

  @override
  String get printingLabelPresetTemplateTooLong =>
      'Vorlage darf höchstens 50 Zeichen lang sein.';

  @override
  String get printingLabelPresetWidthMm => 'Breite (mm)';

  @override
  String get printingLoadingMaterials => 'Materialien werden geladen…';

  @override
  String get printingLoadingSpool => 'Spule wird geladen…';

  @override
  String get printingLoadingSpools => 'Spulen werden geladen…';

  @override
  String get printingLocationColor => 'Lagerortfarbe';

  @override
  String printingLocationColorOption(int index) {
    return 'Farboption $index';
  }

  @override
  String printingLocationEditTooltip(String name) {
    return '$name anpassen';
  }

  @override
  String get printingLocationEmptyDescription =>
      'An diesem Standort gibt es keine Materialien. Verschiebe ein Element hierher oder aktualisiere die Seite.';

  @override
  String get printingLocationFieldLabel => 'Lagerort (optional)';

  @override
  String get printingLocationIcon => 'Lagerortsymbol';

  @override
  String printingLocationIconOption(int index) {
    return 'Symboloption $index';
  }

  @override
  String printingLocationItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
      zero: 'Keine Elemente',
    );
    return '$_temp0';
  }

  @override
  String get printingLocationPickerClear => 'Standort entfernen';

  @override
  String get printingLocationPickerEmpty => 'Noch keine Standorte';

  @override
  String get printingLocationPickerTitle => 'Standort auswählen';

  @override
  String printingLocationReorderTooltip(String name) {
    return '$name neu anordnen';
  }

  @override
  String get printingLocationResetCustomization => 'Zurücksetzen';

  @override
  String get printingLocationsBack => 'Zurück';

  @override
  String get printingLocationsClearFilters => 'Filter löschen';

  @override
  String get printingLocationsClearSearch => 'Suche löschen';

  @override
  String get printingLocationsEmptyDescription =>
      'Standorte werden hier angezeigt, nachdem sie erstellt oder synchronisiert wurden.';

  @override
  String get printingLocationsEmptyTitle => 'Noch keine Druckstandorte';

  @override
  String printingLocationsFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Filter aktiv',
      one: '1 Filter aktiv',
      zero: 'Keine Filter aktiv',
    );
    return '$_temp0';
  }

  @override
  String get printingLocationsNoResultsDescription =>
      'Ändere die Suche oder entferne die aktiven Filter, um weitere Ergebnisse zu sehen.';

  @override
  String get printingLocationsNoResultsTitle =>
      'Keine passenden Standorte oder Materialien';

  @override
  String get printingLocationsPartialLoadError =>
      'Einige Standortdaten können veraltet sein, weil die letzte Aktualisierung fehlgeschlagen ist.';

  @override
  String get printingLocationsRefresh => 'Druckstandorte aktualisieren';

  @override
  String printingLocationsResultsSummary(int locationCount, int itemCount) {
    return '$locationCount Standorte · $itemCount Elemente';
  }

  @override
  String get printingLocationsSearchHint =>
      'Nach Standort oder Materialname suchen';

  @override
  String get printingLocationsSearchLabel =>
      'Standorte und Materialien durchsuchen';

  @override
  String get printingLocationsSubtitle =>
      'Druckmaterialien nach Standort organisieren und bei Bedarf verschieben.';

  @override
  String get printingLocationsTitle => 'Standorte';

  @override
  String get printingLowStock => 'Niedriger Bestand';

  @override
  String printingLowStockAmount(String amount) {
    return '${amount}g wenig';
  }

  @override
  String get printingLowStockSection => 'Warnungen bei niedrigem Bestand';

  @override
  String get printingManufacturersAddBtn => 'Hersteller hinzufügen';

  @override
  String get printingManufacturersAddTooltip => 'Hersteller hinzufügen';

  @override
  String get printingManufacturersDelete => 'Löschen';

  @override
  String printingManufacturersDeleteConfirm(String name) {
    return '\"$name\" löschen? Verknüpfte Filamente müssen zuerst entfernt werden.';
  }

  @override
  String get printingManufacturersDeleteErrorGeneric =>
      'Hersteller konnte nicht gelöscht werden. Versuchen Sie es erneut.';

  @override
  String get printingManufacturersDeleteErrorLinked =>
      'Löschen nicht möglich: Filamente verweisen noch auf diesen Hersteller.';

  @override
  String printingManufacturersDeleteSuccess(String name) {
    return 'Hersteller \"$name\" gelöscht.';
  }

  @override
  String get printingManufacturersDeleteTitle => 'Hersteller löschen';

  @override
  String get printingManufacturersDialogCommentLabel => 'Kommentar';

  @override
  String get printingManufacturersDialogCreate => 'Erstellen';

  @override
  String get printingManufacturersDialogCreateError =>
      'Hersteller konnte nicht erstellt werden. Versuchen Sie es erneut.';

  @override
  String get printingManufacturersDialogCreateSuccess => 'Hersteller erstellt.';

  @override
  String get printingManufacturersDialogCreateTitle => 'Hersteller erstellen';

  @override
  String get printingManufacturersDialogDismiss => 'Verwerfen';

  @override
  String get printingManufacturersDialogEditTitle => 'Hersteller bearbeiten';

  @override
  String get printingManufacturersDialogNameLabel => 'Name';

  @override
  String get printingManufacturersDialogNameRequired => 'Name ist erforderlich';

  @override
  String get printingManufacturersDialogSave => 'Speichern';

  @override
  String get printingManufacturersDialogUpdateError =>
      'Hersteller konnte nicht aktualisiert werden. Versuchen Sie es erneut.';

  @override
  String get printingManufacturersDialogUpdateSuccess =>
      'Hersteller aktualisiert.';

  @override
  String get printingManufacturersDialogWeightLabel =>
      'Leergewicht der Spule (g, optional)';

  @override
  String get printingManufacturersEdit => 'Bearbeiten';

  @override
  String printingManufacturersEmptySearchSubtitle(String query) {
    return 'Es wurden keine Hersteller gefunden, die \"$query\" entsprechen.';
  }

  @override
  String get printingManufacturersEmptySearchTitle =>
      'Keine Ergebnisse gefunden';

  @override
  String get printingManufacturersEmptyStateSubtitle =>
      'Fügen Sie hier Ihre Filament-/Druckerhersteller hinzu. Spulen können darauf verweisen.';

  @override
  String get printingManufacturersEmptyStateTitle => 'Noch keine Hersteller';

  @override
  String get printingManufacturersHeaderActions => 'Aktionen';

  @override
  String get printingManufacturersHeaderComment => 'Kommentar';

  @override
  String get printingManufacturersHeaderName => 'Name';

  @override
  String get printingManufacturersLoadError =>
      'Hersteller konnten nicht geladen werden.';

  @override
  String get printingManufacturersLoading => 'Hersteller werden geladen...';

  @override
  String get printingManufacturersSearchHint => 'Hersteller suchen...';

  @override
  String get printingManufacturersTitle => 'Hersteller';

  @override
  String get printingManufacturersViewGrid => 'Rasteransicht';

  @override
  String get printingManufacturersViewList => 'Listenansicht';

  @override
  String get printingManufacturersViewTable => 'Tabellenansicht';

  @override
  String get printingMaterialBreakdown => 'Aufschlüsselung nach Material';

  @override
  String get printingMaterialDonutGramsTotal => 'g gesamt';

  @override
  String get printingMaterialDonutSemantics =>
      'Ringdiagramm des Verbrauchs nach Materialtyp';

  @override
  String get printingMaterialFieldLabel => 'Material / Filament';

  @override
  String get printingMaterials => 'Materialien';

  @override
  String get printingMaterialsEmptyBody =>
      'Füge Filamente und Harze hinzu, um sie beim Anlegen von Spulen zu verwenden.';

  @override
  String get printingMaterialsEmptyCta => 'Material hinzufügen';

  @override
  String get printingMaterialsEmptyHeading => 'Noch keine Materialien';

  @override
  String printingMaterialsEmptySearchSubtitle(String query) {
    return 'Keine Materialien entsprechen Ihrer Suche \"$query\".';
  }

  @override
  String get printingMaterialsEmptySearchTitle => 'Keine Materialien gefunden';

  @override
  String get printingMaterialsErrorState =>
      'Materialien konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get printingMaterialsFilterClear => 'Filter löschen';

  @override
  String get printingMaterialsFilterManufacturer => 'Hersteller';

  @override
  String get printingMaterialsFilterMaterial => 'Materialtyp';

  @override
  String get printingMaterialsFilterTitle => 'Materialien filtern';

  @override
  String get printingMaterialsFilterType => 'Typ';

  @override
  String get printingMaterialsManufacturersTooltip => 'Hersteller';

  @override
  String get printingMaterialsSearchHint => 'Materialien durchsuchen...';

  @override
  String get printingMaterialsTitle => 'Materialien';

  @override
  String get printingMaterialsTooltip => 'Materialien';

  @override
  String get printingMaterialsViewGrid => 'Rasteransicht';

  @override
  String get printingMaterialsViewList => 'Listenansicht';

  @override
  String get printingMetadataSection => 'Metadaten';

  @override
  String get printingMultiColorDirection => 'Mehrfarb-Richtung';

  @override
  String get printingMultiColorDirectionCoaxial => 'Koaxial';

  @override
  String get printingMultiColorDirectionLongitudinal => 'Längsachse';

  @override
  String get printingMultiColorDirectionTooltip => 'Benötigt ≥ 2 Farben';

  @override
  String get printingNewSpoolTitle => 'Neue Spule';

  @override
  String get printingNotesFieldLabel => 'Notizen (optional)';

  @override
  String get printingOpenedFieldLabel => 'Geöffnet';

  @override
  String get printingPartialErrorMessage =>
      'Einige Druckdaten konnten nicht aktualisiert werden. Zuvor geladene Informationen werden weiterhin angezeigt.';

  @override
  String get printingPattern => 'Muster';

  @override
  String get printingPatternMarble => 'Marmor';

  @override
  String get printingPatternSparkle => 'Glitzer';

  @override
  String get printingPriceFieldLabel => 'Preis (optional)';

  @override
  String get printingPrinterApiKeyClear => 'Entfernen';

  @override
  String get printingPrinterApiKeyClearConfirm =>
      'Vorhandenen API-Schlüssel entfernen?';

  @override
  String get printingPrinterApiKeyKeep => 'Vorhandenen behalten';

  @override
  String get printingPrinterApiKeyNotSet => 'Nicht festgelegt';

  @override
  String get printingPrinterApiKeySet => 'Neuen Schlüssel festlegen';

  @override
  String get printingPrinterApiKeySetHint =>
      'Neuen API-Schlüssel festlegen (X-Api-Key-Header)';

  @override
  String get printingPrinterApiKeyStored => 'Gespeichert';

  @override
  String get printingPrinterCreatedSnackbar => 'Drucker hinzugefügt';

  @override
  String printingPrinterDeleteConfirm(String name) {
    return '„$name“ löschen? Die Überwachung dieses Druckers wird beendet.';
  }

  @override
  String get printingPrinterDeletedSnackbar => 'Drucker gelöscht';

  @override
  String get printingPrinterDeleteTooltip => 'Löschen';

  @override
  String get printingPrinterDetailFallbackTitle => 'Druckerdetails';

  @override
  String get printingPrinterEditTooltip => 'Bearbeiten';

  @override
  String get printingPrinterErrorState =>
      'Drucker konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get printingPrinterFieldActiveSpool => 'Aktive Spule';

  @override
  String get printingPrinterFieldApiKey => 'API-Schlüssel';

  @override
  String get printingPrinterFieldName => 'Name';

  @override
  String get printingPrinterFieldUrl => 'Moonraker-URL';

  @override
  String get printingPrinterFormCreateTitle => 'Drucker hinzufügen';

  @override
  String get printingPrinterFormEditTitle => 'Drucker bearbeiten';

  @override
  String get printingPrinterLoading => 'Drucker wird geladen…';

  @override
  String get printingPrinterNameRequired => 'Name ist erforderlich';

  @override
  String get printingPrinterNoActiveSpool => 'Keine aktive Spule';

  @override
  String get printingPrinterNoSpoolsAvailable => 'Keine Spulen verfügbar';

  @override
  String get printingPrinterNotFound => 'Drucker nicht gefunden.';

  @override
  String get printingPrinterNotFoundAction => 'Zurück';

  @override
  String get printingPrinterPickSpool => 'Spule auswählen';

  @override
  String get printingPrinterRestartBanner =>
      'Beim Bearbeiten wird die WebSocket-Verbindung neu gestartet.';

  @override
  String get printingPrintersAddTooltip => 'Drucker hinzufügen';

  @override
  String get printingPrinterSaveErrorSnackbar =>
      'Drucker konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get printingPrinterSectionActions => 'Aktionen';

  @override
  String get printingPrinterSectionActiveSpool => 'Aktive Spule';

  @override
  String get printingPrinterSectionConnection => 'Verbindung';

  @override
  String get printingPrinterSectionMonitoring => 'Überwachung';

  @override
  String get printingPrintersEmptyBody =>
      'Füge einen Klipper/Moonraker-Drucker hinzu, um Aufträge zu erfassen.';

  @override
  String get printingPrintersEmptyCta => 'Drucker hinzufügen';

  @override
  String get printingPrintersEmptyHeading => 'Noch keine Drucker';

  @override
  String get printingPrintersLoading => 'Drucker werden geladen…';

  @override
  String get printingPrinterStatusConnecting => 'Verbindung wird hergestellt';

  @override
  String get printingPrinterStatusDisconnected => 'Getrennt';

  @override
  String get printingPrinterStatusError => 'Fehler';

  @override
  String get printingPrinterStatusPaused => 'Pausiert';

  @override
  String get printingPrinterStatusPrinting => 'Druckt';

  @override
  String get printingPrinterStatusReady => 'Bereit';

  @override
  String get printingPrintersTitle => 'Drucker';

  @override
  String printingPrintersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Drucker',
      one: '1 Drucker',
    );
    return '$_temp0';
  }

  @override
  String printingPrintersPrintingCount(int count) {
    return '$count drucken';
  }

  @override
  String printingPrinterLoadedSpool(String name) {
    return 'Geladen: $name';
  }

  @override
  String get printingPrinterMoreActions => 'Weitere Aktionen';

  @override
  String printingMaterialsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Materialien',
      one: '1 Material',
    );
    return '$_temp0';
  }

  @override
  String get printingMaterialsMoreActions => 'Weitere Aktionen';

  @override
  String printingManufacturersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hersteller',
      one: '1 Hersteller',
    );
    return '$_temp0';
  }

  @override
  String printingCatalogCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Filamente',
      one: '1 Filament',
    );
    return '$_temp0';
  }

  @override
  String get printingPrintersTooltip => 'Drucker';

  @override
  String get printingPrinterTestConnectionButton => 'Verbindung testen';

  @override
  String get printingPrinterTestFailure => 'Test fehlgeschlagen';

  @override
  String printingPrinterTestSuccess(String version) {
    return 'Erfolgreich verbunden ($version)';
  }

  @override
  String get printingPrinterTestSuccessNoVersion => 'Erfolgreich verbunden';

  @override
  String get printingPrinterTestTooltip => 'Verbindung testen';

  @override
  String get printingPrinterToggleFailedSnackbar =>
      'Überwachung konnte nicht umgeschaltet werden. Versuche es erneut.';

  @override
  String get printingPrinterToggleMonitoring => 'Überwachung aktivieren';

  @override
  String get printingPrinterUnassignSpool => 'Spulenzuordnung aufheben';

  @override
  String get printingPrinterUnassignSpoolConfirm =>
      'Zuordnung der aktiven Spule aufheben?';

  @override
  String get printingPrinterUpdatedSnackbar => 'Drucker aktualisiert';

  @override
  String get printingPrinterUrlRequired => 'URL ist erforderlich';

  @override
  String get printingPrintJobsSection => 'Druckaufträge';

  @override
  String get printingPrintLabel => 'Etikett drucken';

  @override
  String get printingPrintTempMax => 'Max. Drucktemperatur (°C)';

  @override
  String get printingPrintTempMin => 'Min. Drucktemperatur (°C)';

  @override
  String get printingPurchasedFieldLabel => 'Gekauft';

  @override
  String get printingQrMissingBaseUrl =>
      'Konfiguriere die Server-URL in den Einstellungen, um diesen QR-Code zu erzeugen.';

  @override
  String get printingQuickActionsSection => 'Schnellaktionen';

  @override
  String get printingRefreshTooltip => 'Druck-Dashboard aktualisieren';

  @override
  String printingRemaining(Object percent) {
    return '$percent % übrig';
  }

  @override
  String get printingRemainingWeightHint =>
      'Leer lassen bei einer neuen, vollen Spule';

  @override
  String get printingRemainingWeightLabel => 'Restgewicht (g)';

  @override
  String get printingSaveSpoolAction => 'Spule speichern';

  @override
  String get printingScanSpoolCloseSemantic => 'Scanner schließen';

  @override
  String printingScanSpoolDesktopHelper(Object id) {
    return 'Füge einen Hoomi-Spulen-QR-Inhalt ein — `WEB+HOOMI:S-$id` oder eine /printing/spools/$id-URL';
  }

  @override
  String get printingScanSpoolDesktopTitle => 'Manuelle Spulensuche';

  @override
  String get printingScanSpoolFabTooltip => 'Spule scannen';

  @override
  String get printingScanSpoolFallbackAction => 'Hoomi-Spule nachschlagen';

  @override
  String get printingScanSpoolInstruction =>
      'Richte deine Kamera auf ein Hoomi-Spulen-Etikett';

  @override
  String get printingScanSpoolInvalidCode =>
      'Dieser Code zeigt auf keine Hoomi-Spule';

  @override
  String get printingScanSpoolInvalidCta => 'Andere Spule scannen';

  @override
  String get printingScanSpoolManualHint => 'Oder einen Spulen-Link einfügen';

  @override
  String get printingScanSpoolManualSubmit => 'Spule nachschlagen';

  @override
  String get printingScanSpoolTitle => 'Spulen-QR scannen';

  @override
  String get printingSeeAll => 'Alle anzeigen';

  @override
  String printingHomeSubtitle(int count, int low) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Spulen',
      one: '1 Spule',
    );
    return '$_temp0 · $low fast leer';
  }

  @override
  String get printingHomeRunningLow => 'Fast leer';

  @override
  String printingHomePercentLeft(String percent) {
    return '$percent % übrig';
  }

  @override
  String printingHomeGramsLeft(String brand, String grams) {
    return '$brand · $grams g übrig';
  }

  @override
  String printingHomeGramsLeftNoBrand(String grams) {
    return '$grams g übrig';
  }

  @override
  String printingHomeLoaded(String spool) {
    return 'Geladen: $spool';
  }

  @override
  String get printingHomeScanLabel => 'Spulenetikett scannen';

  @override
  String get printingHomePrintInProgress => 'Druck läuft';

  @override
  String printingSpoolRingOf(String total) {
    return 'von $total g übrig';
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
    return 'Noch $grams g Filament';
  }

  @override
  String get printingSpoolBuyMore => 'Nachkaufen';

  @override
  String get printingSpoolPrintLabel => 'Etikett drucken';

  @override
  String get printingSpoolLoad => 'Einlegen';

  @override
  String get printingSpoolLoadTitle => 'In einen Drucker einlegen';

  @override
  String printingSpoolLoaded(String printer) {
    return 'In $printer eingelegt';
  }

  @override
  String get printingSpoolLoadError =>
      'Diese Spule konnte nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get printingSpoolPrintSettings => 'Druckeinstellungen';

  @override
  String get printingSpoolNozzle => 'Düse';

  @override
  String get printingSpoolBed => 'Druckbett';

  @override
  String get printingSpoolDiameter => 'Durchmesser';

  @override
  String get printingSpoolDetailsSection => 'Details';

  @override
  String get printingSpoolUsedFor => 'Verwendet für';

  @override
  String get printingSpoolMoreActions => 'Weitere Aktionen';

  @override
  String get printingWeighTitle => 'Spule wiegen';

  @override
  String printingWeighBody(String grams) {
    return 'Leg die Spule auf eine Küchenwaage und gib den angezeigten Wert ein. Hoomi zieht das Leergewicht der Spule ab ($grams g).';
  }

  @override
  String get printingWeighBodyNoTare =>
      'Leg die Spule auf eine Küchenwaage und gib den angezeigten Wert ein. Es ist kein Leergewicht hinterlegt, daher zählt der ganze Wert als Filament.';

  @override
  String get printingWeighHint => 'z. B. 1070';

  @override
  String get printingWeighFieldLabel => 'Waagenwert in Gramm';

  @override
  String printingWeighBelowEmpty(String grams) {
    return 'Das ist weniger als die leere Spule ($grams g).';
  }

  @override
  String get printingWeighInvalid => 'Gib das Gewicht in Gramm ein.';

  @override
  String printingSelectionModeSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auswahlmodus. $count Spulen ausgewählt.',
      one: 'Auswahlmodus. 1 Spule ausgewählt.',
    );
    return '$_temp0';
  }

  @override
  String get printingSettingsBackupNote =>
      'Exporte enthalten alle Spulen, Filamente, Hersteller, Druckaufträge, Zusatzfelder und Einstellungen.';

  @override
  String get printingSettingsCatalogToggleHelper =>
      'Wenn aktiviert, darf das Backend den zwischengespeicherten Katalog aktualisieren. Durchsuchen und Importieren funktionieren auch, wenn dies aus ist.';

  @override
  String get printingSettingsCatalogToggleLabel =>
      'Externe Katalogsynchronisierung';

  @override
  String get printingSettingsDashboardHint =>
      'Elemente ziehen zum Sortieren. Sichtbarkeit per Schalter ändern.';

  @override
  String get printingSettingsError =>
      'Einstellungen konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get printingSettingsExtraFieldsLabel => 'Benutzerdefinierte Felder';

  @override
  String get printingSettingsFieldAnalyticsWindow =>
      'Auswertungszeitraum (Monate)';

  @override
  String get printingSettingsFieldLowStock =>
      'Schwellenwert für niedrigen Bestand';

  @override
  String get printingSettingsFieldRetention =>
      'Aufbewahrung des Verlaufs (Monate)';

  @override
  String get printingSettingsGeneralSectionAnalytics => 'Analysen & Verlauf';

  @override
  String get printingSettingsGeneralSectionIntegrations => 'Integrationen';

  @override
  String get printingSettingsGeneralSectionStock => 'Lagerverwaltung';

  @override
  String get printingSettingsLoading => 'Einstellungen werden geladen…';

  @override
  String get printingSettingsLowStockHelper =>
      'Spulen unter diesem Restprozentsatz werden als fast leer markiert (löst die Benachrichtigung printing.spool.low aus).';

  @override
  String get printingSettingsMonthsRange =>
      'Gib einen Wert zwischen 1 und 120 ein';

  @override
  String get printingSettingsMonthsRequired =>
      'Gib eine Anzahl von Monaten ein';

  @override
  String get printingSettingsQuickLinks => 'Schnellzugriff';

  @override
  String get printingSettingsSave => 'Speichern';

  @override
  String get printingSettingsSavedSnackbar => 'Einstellungen gespeichert';

  @override
  String get printingSettingsSaveError =>
      'Einstellungen konnten nicht gespeichert werden. Versuche es erneut.';

  @override
  String get printingSettingsSheetDashboardEntry => 'Dashboard-Widgets';

  @override
  String get printingSettingsSheetSettingsEntry => 'Moduleinstellungen';

  @override
  String get printingSettingsSheetTitle => 'Druckeinstellungen';

  @override
  String get printingSettingsTitle => 'Druckeinstellungen';

  @override
  String get printingSettingsTooltip => 'Einstellungen';

  @override
  String get printingSettingsUnsavedBanner =>
      'Du hast nicht gespeicherte Änderungen';

  @override
  String get printingSettingsUnsavedDiscard => 'Verwerfen';

  @override
  String get printingSpendByQuarter => 'Ausgaben pro Quartal';

  @override
  String get printingSpendChartSemantics =>
      'Liniendiagramm der Quartalsausgaben';

  @override
  String get printingSpendChartTitle => 'Quartalsausgaben';

  @override
  String get printingSpendSection => 'Ausgaben';

  @override
  String get printingSpoolAddedSnackbar => 'Spule hinzugefügt';

  @override
  String get printingSpoolArchived => 'Archiviert';

  @override
  String printingSpoolAutoArchivedSnackbar(String name) {
    return 'Spule \"$name\" automatisch archiviert (leer)';
  }

  @override
  String get printingSpoolCardAutoArchived => 'Auto-archiviert';

  @override
  String get printingSpoolCardAutoArchivedTooltip =>
      'Spule wurde automatisch archiviert, da leer';

  @override
  String printingSpoolCardSemanticsRemaining(Object name, Object remaining) {
    return '$name, ${remaining}g verbleibend';
  }

  @override
  String get printingSpoolCardUserArchived => 'Archiviert';

  @override
  String get printingSpoolCardUserArchivedTooltip =>
      'Spule wurde manuell archiviert';

  @override
  String get printingSpoolDeletedSnackbar => 'Spule gelöscht';

  @override
  String get printingSpoolDetail => 'Spulendetails';

  @override
  String get printingSpoolDetailFallbackTitle => 'Spulendetails';

  @override
  String get printingSpoolEditMenu => 'Spule bearbeiten';

  @override
  String get printingSpoolEditTooltip => 'Diese Spule bearbeiten';

  @override
  String get printingSpoolLabelLoadError =>
      'Etikett konnte nicht geladen werden';

  @override
  String get printingSpoolLabelLoading => 'Etikett wird geladen…';

  @override
  String get printingSpoolLabelMenu => 'Spulenetikett';

  @override
  String get printingSpoolLabelPrint => 'Drucken';

  @override
  String get printingSpoolLabelPrintError =>
      'Konnte nicht an den Drucker gesendet werden';

  @override
  String get printingSpoolLabelPrintSent => 'An Standarddrucker gesendet';

  @override
  String get printingSpoolLabelSave => 'Speichern';

  @override
  String get printingSpoolLabelSaveError =>
      'Etikett konnte nicht gespeichert werden';

  @override
  String get printingSpoolLabelTitle => 'Spulenetikett';

  @override
  String get printingSpoolLocation => 'Lagerort';

  @override
  String get printingSpoolLotNumber => 'Chargennummer';

  @override
  String get printingSpoolLowStock => 'Niedriger Bestand';

  @override
  String get printingNotifSpoolLowTitle => 'Spule fast leer';

  @override
  String printingNotifSpoolLowBody(String name, String percent) {
    return '$name: noch $percent %';
  }

  @override
  String get printingNotifSpoolEmptyTitle => 'Spule leer';

  @override
  String printingNotifSpoolEmptyBody(String name) {
    return '$name ist leer';
  }

  @override
  String get printingCatalogImportErrorValidation =>
      'Katalogdaten sind unvollständig oder ungültig';

  @override
  String get printingCatalogImportErrorInvalid => 'Filamentdaten sind ungültig';

  @override
  String get printingCatalogImportErrorFailed => 'Import fehlgeschlagen';

  @override
  String get printingSpoolNotes => 'Notizen';

  @override
  String get printingSpoolNotFound => 'Spule nicht gefunden.';

  @override
  String get printingSpoolNotFoundAction => 'Zurück';

  @override
  String get printingSpoolOpenedAt => 'Geöffnet am';

  @override
  String get printingSpoolPercentRemaining => 'Verbleibend';

  @override
  String get printingSpoolPrice => 'Preis';

  @override
  String get printingSpoolPurchaseDate => 'Kaufdatum';

  @override
  String get printingSpools => 'Spulen';

  @override
  String get printingSpoolSaveErrorSnackbar =>
      'Spule konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get printingSpoolsWidgetEmpty => 'Keine aktiven Spulen.';

  @override
  String get printingSpoolsWidgetError =>
      'Fehler beim Laden der aktiven Spulen. Zum Wiederholen tippen.';

  @override
  String get printingSpoolsWidgetHeader => '3D-Druck';

  @override
  String get printingSpoolsWidgetViewAll => 'Alle anzeigen';

  @override
  String get printingSpoolUnknownFilament => 'Unbekanntes Filament';

  @override
  String get printingSpoolUpdatedSnackbar => 'Spule aktualisiert';

  @override
  String get printingSpoolVolume => 'Volumen (ml)';

  @override
  String get printingSpoolWeight => 'Gesamtgewicht (g)';

  @override
  String get printingSpoolWeightRemaining => 'Restgewicht (g)';

  @override
  String get printingSpoolWeightUsed => 'Verbrauchtes Gewicht (g)';

  @override
  String get printingStatsActive => 'Aktiv';

  @override
  String get printingStatsSuccessRate => 'Erfolgsquote';

  @override
  String get printingStatsTotalSpend => 'Gesamtausgaben';

  @override
  String get printingStatsTotalSpools => 'Spulen gesamt';

  @override
  String get printingStatsWeightUsed => 'Verbrauchtes Gewicht';

  @override
  String get printingSuccessRate => 'Erfolgsquote';

  @override
  String get printingTotalJobs => 'Aufträge gesamt';

  @override
  String get printingTotalSpend => 'Gesamtausgaben';

  @override
  String get printingTranslucent => 'Transluzent';

  @override
  String get printingTriStateNotSet => 'Nicht angegeben';

  @override
  String get printingUnknownMaterial => 'Unbekanntes Material';

  @override
  String get printingValidationNoMaterial => 'Wähle ein Filament aus';

  @override
  String get printingValidationNoWeight => 'Anfangsgewicht eingeben';

  @override
  String get printingValidationWeightExceeds =>
      'Darf das Anfangsgewicht nicht überschreiten';

  @override
  String get printingViewKanban => 'Kanban-Ansicht';

  @override
  String get printingViewList => 'Listenansicht';

  @override
  String get printingViscosity => 'Viskosität';

  @override
  String get printingWavelength => 'Wellenlänge (nm)';

  @override
  String printingWeightAdjustCapacityHint(
    String max,
    String total,
    String used,
  ) {
    return 'Verbleibende Kapazität: $max g (von insgesamt $total g, $used g verbraucht)';
  }

  @override
  String get printingWeightAdjustDismiss => 'Schließen';

  @override
  String get printingWeightAdjustError =>
      'Gewicht konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get printingWeightAdjustErrorBelowTare =>
      '[de] Gross weight must exceed empty spool weight';

  @override
  String get printingWeightAdjustErrorChooseOne =>
      '[de] Choose one of: weight or length';

  @override
  String get printingWeightAdjustErrorConflict =>
      '[de] Spool was modified by another operation. Retry?';

  @override
  String get printingWeightAdjustErrorConflictFinal =>
      '[de] Could not apply change. Close the sheet and try again.';

  @override
  String get printingWeightAdjustErrorGeneric =>
      '[de] Invalid value. Check the input and try again.';

  @override
  String get printingWeightAdjustErrorNegative =>
      '[de] Value must be non-negative';

  @override
  String get printingWeightAdjustFieldGrossWeight => '[de] Gross weight (g)';

  @override
  String get printingWeightAdjustFieldLabel => 'Neues Gewicht (g)';

  @override
  String get printingWeightAdjustFieldLengthUsed => '[de] Length used (mm)';

  @override
  String get printingWeightAdjustFieldWeightUsed => '[de] Weight used (g)';

  @override
  String printingWeightAdjustHelperDensity(String density, String diameter) {
    return '[de] Filament density: $density g/cm³, diameter: $diameter mm';
  }

  @override
  String printingWeightAdjustHelperTare(String tare) {
    return '[de] Empty spool tare: $tare g';
  }

  @override
  String get printingWeightAdjustModeByLength => '[de] By length';

  @override
  String get printingWeightAdjustModeByWeight => '[de] By weight (used)';

  @override
  String get printingWeightAdjustModeFromScale => '[de] From scale';

  @override
  String get printingWeightAdjustNotesLabel => 'Notizen (optional)';

  @override
  String printingWeightAdjustOverCapSnackbar(String max) {
    return 'Das maximale Restgewicht beträgt $max g';
  }

  @override
  String get printingWeightAdjustRetry => '[de] Retry';

  @override
  String get printingWeightAdjustSave => 'Gewicht speichern';

  @override
  String get printingWeightAdjustSubmitRecord => '[de] Record measurement';

  @override
  String printingWeightAdjustSubmitUse(String mode) {
    return '[de] Use $mode';
  }

  @override
  String get printingWeightAdjustSuccess => 'Gewicht aktualisiert';

  @override
  String get printingWeightAdjustTitle => 'Gewicht anpassen';

  @override
  String printingWeightAdjustValidationCap(
    String max,
    String used,
    String total,
  ) {
    return 'Max. $max g ($used von $total verbraucht)';
  }

  @override
  String get printingWeightAdjustValidationPositive =>
      'Gib eine positive Zahl ein';

  @override
  String get printingWeightAdjustValidationRequired => 'Gib ein Gewicht ein';

  @override
  String printingWeightGaugeSemantics(String remaining, String initial) {
    return 'Gewichtsanzeige: $remaining g von $initial g übrig';
  }

  @override
  String get printingWeightHistoryEmpty =>
      'Noch keine Gewichtsänderungen für diese Spule.';

  @override
  String get printingWeightHistoryError =>
      'Verlauf konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get printingWeightHistoryLoading => 'Verlauf wird geladen…';

  @override
  String get printingWeightHistoryLoadMore => 'Mehr laden';

  @override
  String printingWeightHistoryResultingWeight(String g) {
    return '$g g';
  }

  @override
  String get printingWeightHistorySourceAutoTrack => 'Automatisch erfasst';

  @override
  String get printingWeightHistorySourceManual => 'Manuell';

  @override
  String get printingWeightHistorySourcePrintJob => 'Druckauftrag';

  @override
  String get printingWeightHistoryTitle => 'Gewichtsverlauf';

  @override
  String get printingWeightHistoryTooltip => 'Gewichtsverlauf';

  @override
  String get printingWeightRemaining => 'Restgewicht';

  @override
  String get printingWidgetConsumptionTitle => 'Monatlicher Verbrauch';

  @override
  String get printingWidgetCostByMaterialTitle =>
      'Kosten pro Gramm nach Material';

  @override
  String get printingWidgetSpendTitle => 'Quartalsausgaben';

  @override
  String get printingWidgetStatCardsTitle => 'Kennzahlen im Überblick';

  @override
  String get printingWidgetTimeByMaterialTitle => 'Druckzeit nach Material';

  @override
  String get printingWidgetTimeByPrinterNoCompleted =>
      'Noch keine abgeschlossenen Drucke';

  @override
  String get printingWidgetTimeByPrinterNoPrinters =>
      'Noch keine Drucker registriert';

  @override
  String get printingWidgetTimeByPrinterTitle => 'Druckzeit nach Drucker';

  @override
  String get printingWidgetUsageByTypeTitle => 'Spulen nach Material';

  @override
  String get printLabelTooltip => 'Etikett drucken';

  @override
  String get printQrTooltip => 'Print QR label';

  @override
  String get privacyPolicyLabel => 'Datenschutzerklärung';

  @override
  String get profile => 'Profile';

  @override
  String get profileError =>
      'Hoomi konnte dein Profil nicht laden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get profileLoading => 'Profil wird geladen...';

  @override
  String get profilePlaceholderBody =>
      'Profile details and account controls will appear here after the profile phase.';

  @override
  String get profilePlaceholderTitle => 'Profile Coming Next';

  @override
  String get profileRetry => 'Profil neu laden';

  @override
  String get profileSavedNote => 'Profil wurde aktualisiert.';

  @override
  String get profileTitle => 'Profil';

  @override
  String get purchaseDateLabel => 'Kaufdatum';

  @override
  String get purchaseSection => 'Kauf';

  @override
  String qrCodeSemantic(String itemName) {
    return 'QR-Code für $itemName';
  }

  @override
  String get qrLabelSaveError =>
      'Etikett konnte nicht gespeichert werden. Prüfe die Speicherberechtigungen.';

  @override
  String get qrLabelSaveSuccess => 'QR-Etikett in der Galerie gespeichert';

  @override
  String get qrLabelSaveToGallery => 'In Galerie speichern';

  @override
  String get qrLabelShare => 'Teilen';

  @override
  String get qrLabelShareError => 'Etikett konnte nicht geteilt werden.';

  @override
  String get qrLabelTitle => 'QR-Etikett';

  @override
  String get qrPrintError =>
      'Der Druckdialog konnte nicht geöffnet werden. Versuch es erneut.';

  @override
  String get quantity => 'Menge';

  @override
  String get quantityPatchError =>
      'Could not update quantity. Changes reverted.';

  @override
  String get quickActionsTitle => 'Schnellaktionen';

  @override
  String get quickCreateItem => 'Neuer Artikel';

  @override
  String get quickCreateLocation => 'Neuer Standort';

  @override
  String get quickCreateMeterReading => 'Neuer Zählerstand';

  @override
  String get quickCreatePantryFood => 'Neues Lebensmittel';

  @override
  String get quickCreatePantrySupplies => 'Neue Vorräte';

  @override
  String get quickCreateRecipe => 'Neues Rezept';

  @override
  String get quickCreateShoppingList => 'Neue Einkaufsliste';

  @override
  String get quickCreateSpool => 'Neue Spule';

  @override
  String get quickCreateSubscription => 'Neues Abonnement';

  @override
  String get quickCreateTag => 'Neuer Tag';

  @override
  String get quickCreateTitle => 'Neu erstellen';

  @override
  String get quickCreateTransaction => 'Neue Transaktion';

  @override
  String get quickCreateWardrobeItem => 'Neues Kleidungsstück';

  @override
  String get recipeAddToListAction => 'Zur Liste hinzufügen';

  @override
  String get recipeAddToListAll => 'Alle Zutaten';

  @override
  String get recipeAddToListFailure =>
      'Die Zutaten konnten nicht hinzugefügt werden. Prüfe die Werte und versuche es erneut.';

  @override
  String get recipeAddToListIngredientsLabel => 'Zutaten';

  @override
  String get recipeAddToListMissing => 'Nur fehlende';

  @override
  String get recipeAddToListModeLabel => 'Was soll hinzugefügt werden?';

  @override
  String get recipeAddToListNoActiveLists =>
      'Es gibt keine aktive Einkaufsliste. Erstelle zuerst eine Liste.';

  @override
  String get recipeAddToListQuantityInvalid =>
      'Gib null oder eine positive Zahl ein.';

  @override
  String get recipeAddToListQuantityLabel => 'Menge';

  @override
  String get recipeAddToListSelected => '[DE] Selected';

  @override
  String get recipeAddToListServingsInvalid =>
      'Gib eine ganze Zahl größer als null ein.';

  @override
  String get recipeAddToListServingsLabel => 'Portionen';

  @override
  String get recipeAddToListShoppingListLabel => 'Einkaufsliste';

  @override
  String recipeAddToListSummary(int created, int skipped) {
    return '$created hinzugefügt, $skipped übersprungen';
  }

  @override
  String get recipeAddToListTitle =>
      'Zutaten zu einer Einkaufsliste hinzufügen';

  @override
  String get recipeAddToShoppingList => 'Zur Einkaufsliste hinzufügen';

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
    return '$percent % im Vorrat';
  }

  @override
  String get recipeCreateCancel => 'Abbrechen';

  @override
  String get recipeCreateCategoryLoadFailed =>
      'Kategorien konnten nicht geladen werden. Die aktuelle Auswahl bleibt erhalten.';

  @override
  String get recipeCreateCategoryLoading => 'Kategorien werden geladen…';

  @override
  String get recipeCreateCategoryNone => 'Keine Kategorie';

  @override
  String get recipeCreateCategoryUnavailable => 'Aktuelle Kategorie';

  @override
  String get recipeCreateDeleteIngredientAction => 'Zutat löschen';

  @override
  String get recipeCreateDeleteIngredientBody =>
      'Diese Zutat wird aus dem Rezept entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get recipeCreateDeleteIngredientTitle => 'Zutat löschen?';

  @override
  String get recipeCreateDeleteIngredientTooltip => 'Zutat löschen';

  @override
  String get recipeCreateDeleteStepAction => 'Schritt löschen';

  @override
  String get recipeCreateDeleteStepBody =>
      'Dieser Schritt wird aus dem Rezept entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get recipeCreateDeleteStepTitle => 'Schritt löschen?';

  @override
  String get recipeCreateDeleteStepTooltip => 'Schritt löschen';

  @override
  String get recipeCreateEditIngredientTooltip => 'Zutat bearbeiten';

  @override
  String get recipeCreateEditStepTooltip => 'Schritt bearbeiten';

  @override
  String get recipeCreateEditSubtitle =>
      'Aktualisiere die Rezeptdaten und verwalte Zutaten, Schritte und Fotos.';

  @override
  String get recipeCreateEditSuccess => 'Rezept aktualisiert.';

  @override
  String get recipeCreateFieldCalories => 'Kalorien (kcal)';

  @override
  String get recipeCreateFieldCaloriesHint => 'z. B. 450';

  @override
  String get recipeCreateFieldCarbs => 'Kohlenhydrate (g)';

  @override
  String get recipeCreateFieldCategory => 'Kategorie';

  @override
  String get recipeCreateFieldCook => 'Kochzeit (Min.)';

  @override
  String get recipeCreateFieldCuisine => 'Küche';

  @override
  String get recipeCreateFieldCuisineHint => 'z. B. italienisch';

  @override
  String get recipeCreateFieldDescription => 'Beschreibung';

  @override
  String get recipeCreateFieldFat => 'Fett (g)';

  @override
  String get recipeCreateFieldFiber => 'Ballaststoffe (g)';

  @override
  String get recipeCreateFieldInstructions => 'Anleitung';

  @override
  String get recipeCreateFieldInstructionsHint => 'Schrittweise Kochanleitung…';

  @override
  String get recipeCreateFieldName => 'Name';

  @override
  String get recipeCreateFieldNoCategory => 'Keine Kategorie';

  @override
  String get recipeCreateFieldNotes => 'Notizen und Tipps';

  @override
  String get recipeCreateFieldNotesHint =>
      'Notizen, Ersatztipps oder Varianten hinzufügen…';

  @override
  String get recipeCreateFieldNutrition => 'Nährwerte (pro Portion)';

  @override
  String get recipeCreateFieldPrep => 'Vorbereitungszeit (Min.)';

  @override
  String get recipeCreateFieldProtein => 'Eiweiß (g)';

  @override
  String get recipeCreateFieldServings => 'Portionen';

  @override
  String get recipeCreateFieldSodium => 'Natrium (mg)';

  @override
  String get recipeCreateFieldSugar => 'Zucker (g)';

  @override
  String get recipeCreateImportFailed =>
      'Import fehlgeschlagen. Versuche es erneut.';

  @override
  String get recipeCreateImporting => 'Wird importiert…';

  @override
  String get recipeCreateImportJsonAction => 'Importieren';

  @override
  String get recipeCreateImportJsonHint => 'Rezept-JSON hier einfügen…';

  @override
  String get recipeCreateImportPreview => 'Vorschau';

  @override
  String get recipeCreateImportRecipe => 'Rezept importieren';

  @override
  String get recipeCreateImportUrl => 'Rezept-URL';

  @override
  String get recipeCreateImportUrlHint => 'Rezept-URL einfügen…';

  @override
  String get recipeCreateImportUrlInvalid =>
      'Gib eine gültige HTTP- oder HTTPS-URL ein.';

  @override
  String get recipeCreateIngredientName => 'Name';

  @override
  String get recipeCreateIngredientQty => 'Menge';

  @override
  String get recipeCreateIngredientUnit => 'Einheit';

  @override
  String get recipeCreateInstructionsRequired =>
      '[DE] Instructions are required';

  @override
  String get recipeCreateJsonEmpty => 'Füge vor dem Import Rezept-JSON ein.';

  @override
  String get recipeCreateJsonInvalid =>
      'Das JSON ist ungültig oder entspricht nicht dem Rezept-Importformat.';

  @override
  String get recipeCreateJsonLabel => 'Rezept-JSON';

  @override
  String get recipeCreateJsonSectionBody =>
      'Füge ein Rezept-Importobjekt ein, das dem vorhandenen Backend-Vertrag entspricht.';

  @override
  String get recipeCreateJsonSectionTitle => 'Rezept-JSON importieren';

  @override
  String get recipeCreateKeep => 'Behalten';

  @override
  String get recipeCreateMoreActions => 'Weitere Aktionen';

  @override
  String get recipeCreatePickIngredient => 'Zutat hinzufügen';

  @override
  String get recipeCreatePreviewing => 'Vorschau wird geladen…';

  @override
  String get recipeCreatePreviewPartialBody =>
      'Automatisch konnten nur Titel und Bild übernommen werden. Ergänze unten Zutaten und Schritte.';

  @override
  String get recipeCreatePreviewPartialWarning =>
      'Unvollständige Erkennung – sorgfältig prüfen';

  @override
  String get recipeCreateRemoveIngredient => 'Zutat entfernen';

  @override
  String get recipeCreateReorderStepTooltip =>
      'Ziehen, um den Schritt neu anzuordnen';

  @override
  String get recipeCreateRequired => 'Erforderlich';

  @override
  String get recipeCreateRequiredFieldSemantics => 'Pflichtfeld';

  @override
  String get recipeCreateSave => 'Rezept speichern';

  @override
  String get recipeCreateSaveFailed =>
      'Die Änderungen konnten nicht gespeichert werden. Versuche es erneut.';

  @override
  String get recipeCreateSaving => 'Wird gespeichert…';

  @override
  String get recipeCreateScrapeFailed =>
      'Das Rezept konnte über diese URL nicht geladen werden. Prüfe die URL und versuche es erneut.';

  @override
  String get recipeCreateSectionBasics => 'Rezeptdetails';

  @override
  String get recipeCreateSectionBasicsBody =>
      'Füge Name, Beschreibung und Kochanleitung hinzu.';

  @override
  String get recipeCreateSectionClassification => 'Einordnung';

  @override
  String get recipeCreateSectionClassificationBody =>
      'Ordne das Rezept nach Kategorie und Küche ein.';

  @override
  String get recipeCreateSectionDetails => 'Rezeptangaben';

  @override
  String get recipeCreateSectionNotesBody =>
      'Füge Ersatzmöglichkeiten, Varianten oder andere hilfreiche Hinweise hinzu.';

  @override
  String get recipeCreateSectionNutritionBody =>
      'Optionale Nährwerte pro Portion.';

  @override
  String get recipeCreateSectionTiming => 'Menge und Zeiten';

  @override
  String get recipeCreateSectionTimingBody =>
      'Lege Portionen sowie Vorbereitungs- und Kochzeit fest.';

  @override
  String get recipeCreateStepsEmpty => 'Noch keine Schritte.';

  @override
  String get recipeCreateSubtitle =>
      'Erstelle ein Rezept manuell oder importiere es aus einer anderen Quelle.';

  @override
  String get recipeCreateTabImportJson => 'JSON importieren';

  @override
  String get recipeCreateTabImportUrl => 'URL importieren';

  @override
  String get recipeCreateTabManual => 'Manuell';

  @override
  String get recipeCreateTagAdd => 'Tag hinzufügen…';

  @override
  String get recipeCreateTagAddAction => 'Tag hinzufügen';

  @override
  String get recipeCreateTagChip => 'Tags';

  @override
  String get recipeCreateTitle => 'Neues Rezept';

  @override
  String get recipeCreateUpdatedSuccess => 'Rezept aktualisiert.';

  @override
  String get recipeCreateUrlInvalid =>
      'Gib eine gültige HTTP- oder HTTPS-URL ein.';

  @override
  String get recipeCreateUrlSectionBody =>
      'Füge einen öffentlichen Rezeptlink ein, prüfe die erkannten Angaben und importiere anschließend das Rezept.';

  @override
  String get recipeCreateUrlSectionTitle => 'Von einer Rezeptseite importieren';

  @override
  String get recipeCreateValidationNonNegative =>
      'Gib null oder eine positive Zahl ein.';

  @override
  String get recipeCreateValidationNonNegativeNumber =>
      'Gib eine Zahl ab 0 ein.';

  @override
  String get recipeCreateValidationNonNegativeWholeNumber =>
      'Gib eine ganze Zahl ab 0 ein.';

  @override
  String get recipeCreateValidationNumber => 'Gib eine gültige Zahl ein.';

  @override
  String get recipeCreateValidationPositive =>
      'Gib eine Zahl größer als null ein.';

  @override
  String get recipeCreateValidationPositiveWholeNumber =>
      'Gib eine ganze Zahl größer als 0 ein.';

  @override
  String get recipeCreateValidationWholeNumber => 'Gib eine ganze Zahl ein.';

  @override
  String get recipeFormDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get recipeFormDiscardBody =>
      'Du hast ungespeicherte Änderungen. Wenn du jetzt gehst, gehen sie verloren.';

  @override
  String get recipeFormKeepEditing => 'Weiter bearbeiten';

  @override
  String get recipeFormDiscard => 'Verwerfen';

  @override
  String get recipeFormSaveChanges => 'Änderungen speichern';

  @override
  String recipeFormTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get recipeFormNameHint => 'z. B. Omas Lasagne';

  @override
  String get recipeFormInstructionsHelp =>
      'Optional. Schritt-für-Schritt-Anleitungen kannst du auch nach dem Speichern hinzufügen.';

  @override
  String get recipeFormQuantityHint => 'z. B. 1,5 oder 1/2';

  @override
  String get recipeFormIngredientNameHint => 'z. B. Mehl';

  @override
  String get recipeFormManageInstantSave =>
      'Änderungen an Zutaten, Schritten und Fotos werden sofort gespeichert.';

  @override
  String get recipeFormReorderFailed =>
      'Die Schritte konnten nicht neu sortiert werden. Versuche es erneut.';

  @override
  String get recipeFormDeleteFailed =>
      'Löschen fehlgeschlagen. Versuche es erneut.';

  @override
  String get recipeFormFixErrors => 'Bitte prüfe die markierten Felder.';

  @override
  String get recipeScrapeNameLabel => 'Rezeptname';

  @override
  String recipeScrapeServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen',
      one: '1 Portion',
    );
    return '$_temp0';
  }

  @override
  String recipeScrapePrepTime(int minutes) {
    return 'Vorbereitung $minutes Min.';
  }

  @override
  String recipeScrapeCookTime(int minutes) {
    return 'Kochen $minutes Min.';
  }

  @override
  String recipeScrapeRemoveTag(String tag) {
    return 'Tag $tag entfernen';
  }

  @override
  String get recipeScrapePaste => 'Einfügen';

  @override
  String get recipeDetailActions => 'Rezeptaktionen';

  @override
  String get recipeDetailAdd => 'Hinzufügen';

  @override
  String get recipeDetailAddToPlan => 'Zum Essensplan hinzufügen';

  @override
  String get recipeDetailAddToPlanDialogDesc =>
      'Plane dieses Rezept für ein bestimmtes Datum und eine Mahlzeit ein.';

  @override
  String get recipeDetailAddToPlanDialogTitle => 'Zum Essensplan hinzufügen';

  @override
  String get recipeDetailAddToPlanError =>
      'Das Rezept konnte nicht zum Essensplan hinzugefügt werden. Versuche es erneut.';

  @override
  String get recipeDetailAddToPlanSuccess => 'Zum Essensplan hinzugefügt';

  @override
  String get recipeDetailCancel => 'Abbrechen';

  @override
  String get recipeDetailCarbs => 'Kohlenhydrate (g)';

  @override
  String get recipeDetailCook => 'Garen';

  @override
  String get recipeDetailCoverPlaceholder => 'Kein Titelbild';

  @override
  String get recipeDetailDelete => 'Löschen';

  @override
  String get recipeDetailDeletedSuccess => 'Rezept gelöscht';

  @override
  String get recipeDetailDeleteFailed =>
      'Das Rezept konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String recipeDetailDeleteIngredientBody(String name) {
    return '„$name“ wird aus diesem Rezept entfernt.';
  }

  @override
  String get recipeDetailDeleteIngredientConfirm => 'Zutat löschen';

  @override
  String recipeDetailDeleteIngredientTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String recipeDetailDeleteIngredientTooltip(String name) {
    return '$name löschen';
  }

  @override
  String get recipeDetailDeleteRecipe => 'Rezept löschen';

  @override
  String get recipeDetailDeleteRecipeBody =>
      'Das Rezept und alle zugehörigen Daten werden dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get recipeDetailDeleteRecipeConfirm => 'Rezept löschen';

  @override
  String get recipeDetailDeleteRecipeKeep => '[DE] Keep';

  @override
  String recipeDetailDeleteStepBody(int number) {
    return 'Schritt $number wird aus diesem Rezept entfernt.';
  }

  @override
  String get recipeDetailDeleteStepConfirm => 'Schritt löschen';

  @override
  String recipeDetailDeleteStepTitle(int number) {
    return 'Schritt $number löschen?';
  }

  @override
  String recipeDetailDeleteStepTooltip(int number) {
    return 'Schritt $number löschen';
  }

  @override
  String recipeDetailDragStep(int number) {
    return 'Schritt $number neu anordnen';
  }

  @override
  String get recipeDetailEdit => 'Bearbeiten';

  @override
  String recipeDetailEditIngredientTooltip(String name) {
    return '$name bearbeiten';
  }

  @override
  String get recipeDetailEditNotes => 'Notizen bearbeiten';

  @override
  String recipeDetailEditStepTooltip(int number) {
    return 'Schritt $number bearbeiten';
  }

  @override
  String get recipeDetailError => 'Das Rezept konnte nicht geladen werden.';

  @override
  String get recipeDetailFat => 'Fett (g)';

  @override
  String get recipeDetailFavoriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get recipeDetailFavoriteRemove => 'Aus Favoriten entfernen';

  @override
  String get recipeDetailFiber => 'Ballaststoffe (g)';

  @override
  String get recipeDetailIngredientAvailable => 'Verfügbar';

  @override
  String get recipeDetailIngredientLinkFood => 'Mit Lebensmitteln verknüpft';

  @override
  String get recipeDetailIngredientLinkSupplies => 'Mit Vorräten verknüpft';

  @override
  String get recipeDetailIngredientMissing => 'Fehlt';

  @override
  String get recipeDetailIngredientOptional => 'Optional';

  @override
  String get recipeDetailIngredientPartial => 'Teilweise verfügbar';

  @override
  String get recipeDetailIngredients => 'Zutaten';

  @override
  String get recipeDetailIngredientsEmpty => 'Noch keine Zutaten.';

  @override
  String get recipeDetailInstructions => 'Anleitung';

  @override
  String get recipeDetailKeep => 'Behalten';

  @override
  String get recipeDetailLoading => 'Rezept wird geladen…';

  @override
  String get recipeDetailMealPlanDate => 'Datum';

  @override
  String get recipeDetailMealPlanMeal => 'Mahlzeit';

  @override
  String get recipeDetailMealPlanNotes => 'Notizen (optional)';

  @override
  String get recipeDetailMealPlanNotesHint =>
      'Zum Beispiel: übriges Hähnchen verwenden';

  @override
  String get recipeDetailNotes => '[DE] Notes & Tips';

  @override
  String get recipeDetailNotesEmpty => 'Noch keine Notizen.';

  @override
  String get recipeDetailNotesSaveFailed =>
      'Die Notizen konnten nicht gespeichert werden. Deine Änderungen bleiben erhalten.';

  @override
  String get recipeDetailNotesSaveSuccess => 'Notizen gespeichert';

  @override
  String get recipeDetailNutritionFacts => 'Nährwerte';

  @override
  String get recipeDetailOpenCoverPhoto => 'Titelbild öffnen';

  @override
  String recipeDetailOpenRelatedRecipe(String name) {
    return 'Verknüpftes Rezept $name öffnen';
  }

  @override
  String recipeDetailOpenStepPhoto(int number) {
    return 'Foto zu Schritt $number öffnen';
  }

  @override
  String get recipeDetailPrep => 'Vorbereitung';

  @override
  String get recipeDetailProtein => 'Eiweiß (g)';

  @override
  String get recipeDetailRefreshError =>
      'Einige Rezeptdaten konnten nicht aktualisiert werden. Die zuvor geladenen Informationen werden weiterhin angezeigt.';

  @override
  String get recipeDetailRelatedEmpty => 'Noch keine verknüpften Rezepte.';

  @override
  String get recipeDetailRelatedRecipes => 'Verknüpfte Rezepte';

  @override
  String get recipeDetailRetry => 'Erneut versuchen';

  @override
  String get recipeDetailSave => 'Speichern';

  @override
  String get recipeDetailSaveNotes => 'Notizen speichern';

  @override
  String get recipeDetailServings => 'Portionen';

  @override
  String get recipeDetailSodium => 'Natrium (mg)';

  @override
  String get recipeDetailSourceImported => 'Importiert';

  @override
  String get recipeDetailSourceManual => 'Manuell';

  @override
  String get recipeDetailSourceUrl => 'Von URL';

  @override
  String get recipeDetailStatCalories => 'kcal';

  @override
  String get recipeDetailStatCuisine => 'Küche';

  @override
  String get recipeDetailStatTotalTime => 'Gesamtzeit';

  @override
  String recipeDetailStepNumber(int number) {
    return 'Schritt $number';
  }

  @override
  String get recipeDetailSteps => 'Schritte';

  @override
  String get recipeDetailStepsEmpty => 'Noch keine Schritte.';

  @override
  String get recipeDetailSugar => 'Zucker (g)';

  @override
  String get recipeDetailTags => 'Tags';

  @override
  String get recipeDetailIngredientUnitMismatch => 'Einheit passt nicht';

  @override
  String get recipeDetailIngredientUnlinked => 'Nicht mit Vorrat verknüpft';

  @override
  String recipeDetailIngredientsInStock(int available, int total) {
    return '$available von $total vorrätig';
  }

  @override
  String recipeDetailItemActions(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get recipeDetailServingsDecrease => 'Weniger Portionen';

  @override
  String get recipeDetailServingsIncrease => 'Mehr Portionen';

  @override
  String recipeDetailServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen',
      one: '1 Portion',
    );
    return '$_temp0';
  }

  @override
  String recipeDetailServingsReset(int count) {
    return 'Auf $count zurücksetzen';
  }

  @override
  String get recipeDetailCookStart => 'Kochen starten';

  @override
  String get recipeDetailCookStop => 'Kochen beenden';

  @override
  String get recipeDetailCookModeBanner =>
      'Kochmodus: Der Bildschirm bleibt an. Tippe auf Zutaten und Schritte, um sie abzuhaken.';

  @override
  String get recipeDetailCookToggleStepHint =>
      'Markiert den Schritt als erledigt oder offen';

  @override
  String recipeDetailStepsProgress(int done, int total) {
    return '$done von $total Schritten erledigt';
  }

  @override
  String recipeDetailTimerStart(int minutes) {
    return 'Timer für $minutes Min. starten';
  }

  @override
  String get recipeDetailTimerCancel => 'Timer abbrechen';

  @override
  String recipeDetailTimerDone(int number) {
    return 'Timer für Schritt $number ist abgelaufen';
  }

  @override
  String get recipeDetailShare => 'Rezept teilen';

  @override
  String recipeDetailOpenSource(String source) {
    return 'Quelle öffnen: $source';
  }

  @override
  String get recipeDetailNotFoundTitle => 'Rezept nicht gefunden';

  @override
  String get recipeDetailNotFoundBody =>
      'Es wurde möglicherweise gelöscht oder gehört zu einer anderen Sammlung.';

  @override
  String get recipeDetailBackToRecipes => 'Zurück zu den Rezepten';

  @override
  String get recipeDetailAddToListOpenList => 'Liste öffnen';

  @override
  String get recipeDetailAddToListLoadingLists =>
      'Einkaufslisten werden geladen…';

  @override
  String get recipeDetailAddToListListsError =>
      'Einkaufslisten konnten nicht geladen werden.';

  @override
  String recipeDetailAddToListSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zutaten ausgewählt',
      one: '1 Zutat ausgewählt',
      zero: 'Keine Zutaten ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get recipeDetailAddToListRoundingHint =>
      'Mengen werden auf der Einkaufsliste auf ganze Einheiten aufgerundet.';

  @override
  String get recipeDetailAddToListUnsupportedUnit =>
      'Diese Einheit ist auf Einkaufslisten nicht möglich';

  @override
  String get recipeEditSubtitle =>
      'Aktualisiere die Rezeptangaben und verwalte Zutaten, Schritte und Galerie.';

  @override
  String get recipeEditTitle => 'Rezept bearbeiten';

  @override
  String get recipeFavoriteAction => 'Favorit';

  @override
  String get recipeGalleryAdd => 'Foto hinzufügen';

  @override
  String get recipeGalleryCancel => '[DE] Cancel';

  @override
  String get recipeGalleryCaptionHint => 'Bildunterschrift (optional)';

  @override
  String get recipeGalleryCaptionSaveFailed =>
      'Die Bildunterschrift konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get recipeGalleryConfirmDeleteBody =>
      'Dieses Foto wird aus der Rezeptgalerie entfernt.';

  @override
  String get recipeGalleryConfirmDeleteTitle => 'Foto löschen?';

  @override
  String get recipeGalleryCover => 'Titelbild';

  @override
  String get recipeGalleryDelete => 'Foto löschen';

  @override
  String get recipeGalleryDeleteFailed =>
      'Das Foto konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get recipeGalleryEditCaption => 'Bildunterschrift bearbeiten';

  @override
  String get recipeGalleryMoveEarlier => 'Nach vorne verschieben';

  @override
  String get recipeGalleryMoveLater => 'Nach hinten verschieben';

  @override
  String get recipeGalleryMoveNext => 'Foto nach vorne verschieben';

  @override
  String get recipeGalleryMovePrevious => 'Foto nach hinten verschieben';

  @override
  String get recipeGalleryPhotoActions => 'Fotoaktionen';

  @override
  String recipeGalleryPhotoLabel(int number) {
    return 'Rezeptfoto $number';
  }

  @override
  String recipeGalleryPhotoSemantics(int index) {
    return 'Rezeptfoto $index';
  }

  @override
  String get recipeGalleryReorderHint =>
      'Über das Menü eines Fotos kannst du es sortieren oder bearbeiten.';

  @override
  String get recipeGalleryReplaceFailed =>
      'Das Foto konnte nicht ersetzt werden. Versuche es erneut.';

  @override
  String get recipeGalleryReplaceImage => 'Bild ersetzen';

  @override
  String get recipeGalleryReplaceSuccess => 'Foto ersetzt';

  @override
  String get recipeGallerySave => 'Speichern';

  @override
  String get recipeGallerySetCover => 'Als Titelbild festlegen';

  @override
  String get recipeGallerySetCoverFailed =>
      'Das Titelbild konnte nicht festgelegt werden.';

  @override
  String get recipeGalleryTitle => 'Galerie';

  @override
  String get recipeGalleryUploadFailed =>
      'Das Foto konnte nicht hochgeladen werden. Versuche es erneut.';

  @override
  String get recipeGalleryUploadSuccess => 'Foto hochgeladen';

  @override
  String get recipeIngredientAdd => 'Hinzufügen';

  @override
  String get recipeIngredientAddTitle => 'Zutat hinzufügen';

  @override
  String get recipeIngredientAvailabilityAvailable => 'Verfügbar';

  @override
  String get recipeIngredientAvailabilityMissing => 'Fehlt';

  @override
  String get recipeIngredientAvailabilityPartial => 'Teilweise verfügbar';

  @override
  String get recipeIngredientChangeLink => 'Ändern';

  @override
  String get recipeIngredientEditCancel => 'Abbrechen';

  @override
  String get recipeIngredientEditChange => 'Ändern';

  @override
  String get recipeIngredientEditClearSearch => 'Suche löschen';

  @override
  String get recipeIngredientEditFood => '[DE] Food';

  @override
  String get recipeIngredientEditLinkFoodTitle => 'Lebensmittel verknüpfen';

  @override
  String get recipeIngredientEditLinkSuppliesTitle =>
      'Vorratsartikel verknüpfen';

  @override
  String get recipeIngredientEditLinkTitle => 'Mit Vorrat verknüpfen';

  @override
  String get recipeIngredientEditName => 'Name';

  @override
  String get recipeIngredientEditNoItemSelected => 'Kein Eintrag ausgewählt';

  @override
  String get recipeIngredientEditNoMatches =>
      'Keine passenden Einträge gefunden.';

  @override
  String get recipeIngredientEditNone => 'Keine';

  @override
  String get recipeIngredientEditOptional => 'Optional';

  @override
  String get recipeIngredientEditPick => 'Auswählen';

  @override
  String get recipeIngredientEditQuantity => 'Menge';

  @override
  String get recipeIngredientEditQuantityInvalid =>
      'Gib eine Menge größer als 0 ein.';

  @override
  String get recipeIngredientEditSaveAndAddAnother =>
      'Speichern und weitere hinzufügen';

  @override
  String get recipeIngredientEditSaveFailed =>
      'Die Zutat konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get recipeIngredientEditSearchFailed =>
      'Vorratseinträge konnten nicht durchsucht werden.';

  @override
  String get recipeIngredientEditSearchFoodHint => 'Lebensmittel suchen…';

  @override
  String get recipeIngredientEditSearchPrompt =>
      'Gib einen Namen ein, um Vorratseinträge zu suchen.';

  @override
  String get recipeIngredientEditSearchSuppliesHint => 'Vorräte suchen…';

  @override
  String get recipeIngredientEditSupplies => 'Vorräte';

  @override
  String get recipeIngredientEditTitle => 'Zutat bearbeiten';

  @override
  String get recipeIngredientEditTitleAdd => 'Zutat hinzufügen';

  @override
  String get recipeIngredientEditTitleEdit => 'Zutat bearbeiten';

  @override
  String get recipeIngredientEditUnit => 'Einheit';

  @override
  String get recipeIngredientEditUnlink => 'Verknüpfung lösen';

  @override
  String get recipeIngredientEditUnlinkedHelp =>
      'Nicht verknüpft. Die Rezeptbereitschaft zeigt an, dass eine Verknüpfung erforderlich ist.';

  @override
  String get recipeIngredientLinkFoodTitle => 'Lebensmittel verknüpfen';

  @override
  String get recipeIngredientLinkNoMatches =>
      'Keine passenden Einträge gefunden.';

  @override
  String get recipeIngredientLinkSearchFailed =>
      'Vorratseinträge konnten nicht durchsucht werden. Versuche es erneut.';

  @override
  String get recipeIngredientLinkSearching => 'Einträge werden durchsucht';

  @override
  String get recipeIngredientLinkSearchPrompt =>
      'Suche nach dem Namen eines Eintrags.';

  @override
  String get recipeIngredientLinkSuppliesTitle => 'Vorratsartikel verknüpfen';

  @override
  String get recipeIngredientLinkTitle => 'Mit Vorrat verknüpfen';

  @override
  String get recipeIngredientNameLabel => 'Name';

  @override
  String get recipeIngredientNameRequired =>
      'Gib einen Namen für die Zutat ein.';

  @override
  String get recipeIngredientNoLinkedItem => 'Kein Eintrag ausgewählt';

  @override
  String get recipeIngredientPickLink => 'Auswählen';

  @override
  String get recipeIngredientQuantityInvalid =>
      'Gib null oder eine positive Zahl ein.';

  @override
  String get recipeIngredientQuantityLabel => 'Menge';

  @override
  String get recipeIngredientSave => 'Speichern';

  @override
  String get recipeIngredientSaveFailed =>
      'Die Zutat konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get recipeIngredientSearchFoodHint => 'Lebensmittel suchen…';

  @override
  String get recipeIngredientSearchSuppliesHint => 'Vorräte suchen…';

  @override
  String recipeIngredientsShort(int n) {
    return '$n Zutaten';
  }

  @override
  String get recipeIngredientsTitle => 'Zutaten';

  @override
  String get recipeIngredientUnitLabel => 'Einheit';

  @override
  String get recipeIngredientUnlinkedHelp =>
      'Diese Zutat ist nicht mit dem Vorrat verknüpft. Die Kochbereitschaft muss deshalb möglicherweise manuell geprüft werden.';

  @override
  String get recipeLinksAdd => 'Link hinzufügen';

  @override
  String get recipeLinksClearSearch => 'Suche löschen';

  @override
  String get recipeLinksEmpty => 'Keine Rezepte gefunden.';

  @override
  String get recipeLinksLinkError =>
      'Das Rezept konnte nicht verknüpft werden. Versuche es erneut.';

  @override
  String get recipeLinksPickerSearchHint => 'Rezepte suchen…';

  @override
  String get recipeLinksPickerTitle => 'Mit einem anderen Rezept verknüpfen';

  @override
  String get recipeLinksSearchError =>
      'Rezepte konnten nicht durchsucht werden. Versuche es erneut.';

  @override
  String get recipeLinksSearching => 'Rezepte werden durchsucht';

  @override
  String get recipeLinksSearchPrompt =>
      'Suche nach einem Rezeptnamen, um eine Verknüpfung hinzuzufügen.';

  @override
  String get recipeLinksUnlink => 'Link entfernen';

  @override
  String get recipeListClearSearch => 'Suche löschen';

  @override
  String get recipeListEmpty => 'Noch keine Rezepte';

  @override
  String get recipeListEmptyBody =>
      'Füge dein erstes Rezept hinzu, um loszulegen.';

  @override
  String get recipeListEmptyCta => 'Rezept hinzufügen';

  @override
  String get recipeListFilterApply => 'Anwenden';

  @override
  String get recipeListFilterApplyFailed =>
      'Die Filter konnten nicht angewendet werden. Versuche es erneut.';

  @override
  String get recipeListFilterApplying => 'Wird angewendet…';

  @override
  String get recipeListFilterCategoriesFailed =>
      'Kategorien konnten nicht geladen werden.';

  @override
  String get recipeListFilterCategoriesLoading => 'Kategorien werden geladen…';

  @override
  String get recipeListFilterCategory => 'Kategorie';

  @override
  String get recipeListFilterCategoryAll => 'Alle Kategorien';

  @override
  String get recipeListFilterClose => 'Filter schließen';

  @override
  String get recipeListFilteredEmpty => 'Keine Treffer';

  @override
  String get recipeListFilteredEmptyBody =>
      'Ändere deine Suche oder die Filter.';

  @override
  String get recipeListFilteredEmptyCta => 'Suche und Filter zurücksetzen';

  @override
  String get recipeListFilterFavorites => 'Nur Favoriten';

  @override
  String get recipeListFilterReadiness => 'Verfügbarkeit';

  @override
  String get recipeListFilterReadinessAll => 'Alle Verfügbarkeiten';

  @override
  String get recipeListFilterReset => 'Zurücksetzen';

  @override
  String get recipeListFilterSort => 'Sortieren';

  @override
  String get recipeListFilterSortRecent => 'Neueste zuerst';

  @override
  String get recipeListFilterSortStocked => 'Am besten vorrätig';

  @override
  String get recipeListFilterTagsEmpty => 'Keine Tags vorhanden.';

  @override
  String get recipeListFilterTagsFailed => 'Tags konnten nicht geladen werden.';

  @override
  String get recipeListFilterTagsLoading => 'Tags werden geladen…';

  @override
  String get recipeListFilterTitle => 'Rezepte filtern';

  @override
  String get recipeListFilterTooltip => 'Filter';

  @override
  String get recipeListLoadFailed =>
      'Rezepte konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get recipeListLoading => 'Rezepte werden geladen…';

  @override
  String get recipeListMealPlanTooltip => 'Essensplan öffnen';

  @override
  String get recipeListQueryFailed =>
      'Suche oder Filter konnten nicht aktualisiert werden.';

  @override
  String get recipeListRefreshFailed =>
      'Rezepte konnten nicht aktualisiert werden. Es werden die vorherigen Ergebnisse angezeigt.';

  @override
  String get recipeListRefreshing => 'Rezepte werden aktualisiert…';

  @override
  String recipeListResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte',
      one: '1 Rezept',
      zero: 'Keine Rezepte',
    );
    return '$_temp0';
  }

  @override
  String get recipeListSearchHint => 'Rezepte suchen…';

  @override
  String get recipeListSubtitle =>
      'Finde ein Rezept, plane voraus und fang an zu kochen.';

  @override
  String get recipeListTagsTooltip => 'Rezept-Tags verwalten';

  @override
  String get recipeListTitle => 'Rezepte';

  @override
  String get recipeListViewGrid => 'Rasteransicht';

  @override
  String get recipeListViewList => 'Listenansicht';

  @override
  String get recipeListFilterAll => 'Alle';

  @override
  String get recipeListMissingFew => 'Es fehlt etwas';

  @override
  String recipeListMissingCount(int count) {
    return '$count fehlen';
  }

  @override
  String get recipeListAddToList => 'Auf die Liste';

  @override
  String get recipeListFoodPhoto => 'Essensfoto';

  @override
  String get recipeDetailTickOff => 'Beim Kochen abhaken';

  @override
  String recipeDetailMissingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dir fehlen $count Zutaten',
      one: 'Dir fehlt 1 Zutat',
    );
    return '$_temp0';
  }

  @override
  String get recipeDetailHaveEverything => 'Du hast alles da';

  @override
  String get recipeDetailHaveEverythingSub => 'Alle Zutaten sind im Vorrat';

  @override
  String get recipeDetailInPantry => 'Im Vorrat';

  @override
  String get recipeDetailNotAtHome => 'Nicht zu Hause';

  @override
  String get recipeDetailCookingFor => 'Kochen für';

  @override
  String recipeDetailPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen',
      one: '1 Person',
    );
    return '$_temp0';
  }

  @override
  String get cookStop => 'Beenden';

  @override
  String get cookNextStep => 'Nächster Schritt';

  @override
  String get cookFinished => 'Fertig';

  @override
  String get cookEnjoyMeal => 'Guten Appetit';

  @override
  String cookStartTimer(int minutes) {
    return '$minutes-Minuten-Timer starten';
  }

  @override
  String cookProgress(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String recipeMinutesShort(int n) {
    return '$n Min.';
  }

  @override
  String recipeMissingLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fehlen',
      one: '1 fehlt',
      zero: 'Nichts fehlt',
    );
    return '$_temp0';
  }

  @override
  String get recipePhotosTitle => 'Fotos';

  @override
  String recipeReadinessBadgeText(int availableCount, int requiredCount) {
    return 'Bereitschaft: $availableCount von $requiredCount Zutaten verfügbar';
  }

  @override
  String get recipeReadinessMissing => 'Fehlend';

  @override
  String get recipeReadinessNeedsLinking => 'Verknüpfung nötig';

  @override
  String get recipeReadinessPartial => 'Teilweise bereit';

  @override
  String get recipeReadinessReady => 'Bereit';

  @override
  String get recipesCategoriesTitle => 'Rezeptkategorien';

  @override
  String get recipeScrapePartialWarning =>
      'Unvollständiger Import – bitte sorgfältig prüfen';

  @override
  String get recipeScrapeSaveButton => 'Rezept speichern';

  @override
  String recipeServingsShort(int n) {
    return '$n Port.';
  }

  @override
  String get recipesModule => 'Rezepte';

  @override
  String get recipesNew => 'Neues Rezept';

  @override
  String get recipeSourceImport => 'Importiert';

  @override
  String get recipeSourceManual => 'Manuell';

  @override
  String get recipeSourceUrl => 'Aus URL';

  @override
  String get recipesTagsTitle => 'Rezept-Tags';

  @override
  String get recipeStepAdd => 'Hinzufügen';

  @override
  String get recipeStepAddSubStep => 'Unterschritt hinzufügen';

  @override
  String get recipeStepAddTitle => 'Schritt hinzufügen';

  @override
  String get recipeStepDurationInvalid =>
      'Gib null oder eine positive ganze Zahl ein.';

  @override
  String get recipeStepDurationLabel => 'Dauer (Minuten)';

  @override
  String get recipeStepEditCancel => 'Abbrechen';

  @override
  String get recipeStepEditDuration => 'Dauer (Minuten)';

  @override
  String get recipeStepEditInstructions => 'Anleitung oder Teilschritte';

  @override
  String get recipeStepEditNoPhoto => 'Kein Foto für den Schritt angehängt.';

  @override
  String get recipeStepEditPhotoAttached => 'Foto für den Schritt angehängt.';

  @override
  String get recipeStepEditPhotoUploaded => 'Foto für den Schritt hochgeladen.';

  @override
  String get recipeStepEditPhotoUploadFailed =>
      'Das Foto für den Schritt konnte nicht hochgeladen werden.';

  @override
  String get recipeStepEditProvideInstructions =>
      'Gib eine Anleitung oder Teilschritte an.';

  @override
  String get recipeStepEditRemoveSubStep => 'Teilschritt entfernen';

  @override
  String get recipeStepEditSaveAndAddAnother =>
      'Speichern und weitere hinzufügen';

  @override
  String get recipeStepEditSaveFailed =>
      'Der Schritt konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get recipeStepEditSubSteps => 'Teilschritte';

  @override
  String get recipeStepEditSubStepsEmpty => 'Noch keine Teilschritte.';

  @override
  String get recipeStepEditTitle => 'Schritt bearbeiten';

  @override
  String get recipeStepEditTitleAdd => 'Schritt hinzufügen';

  @override
  String get recipeStepEditTitleEdit => 'Schritt bearbeiten';

  @override
  String get recipeStepEditTitleOptional => 'Titel (optional)';

  @override
  String get recipeStepInstructionsHelp =>
      'Optional, wenn mindestens ein Unterschritt vorhanden ist.';

  @override
  String get recipeStepInstructionsLabel => 'Anleitung';

  @override
  String get recipeStepPhotoAttached =>
      'Diesem Schritt ist ein Foto zugeordnet.';

  @override
  String get recipeStepPhotoUploadFailed =>
      'Das Foto konnte nicht hochgeladen werden. Versuche es erneut.';

  @override
  String get recipeStepPhotoUploadSuccess => 'Foto zum Schritt hochgeladen';

  @override
  String recipeStepRemoveSubStep(int number) {
    return 'Unterschritt $number entfernen';
  }

  @override
  String get recipeStepSave => 'Speichern';

  @override
  String get recipeStepSaveFailed =>
      'Der Schritt konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String recipeStepsShort(int n) {
    return '$n Schritte';
  }

  @override
  String get recipeStepsTitle => 'Schritte';

  @override
  String get recipeStepSubStepHint => 'Text des Teilschritts';

  @override
  String recipeStepSubStepNumber(int number) {
    return 'Unterschritt $number';
  }

  @override
  String get recipeStepSubStepsTitle => 'Unterschritte';

  @override
  String get recipeStepTitleLabel => 'Titel (optional)';

  @override
  String get recipeStepUploadPhoto => 'Foto hochladen';

  @override
  String get recipesTitle => 'Rezepte';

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
  String get recoveryCodeLabel => 'Wiederherstellungscode';

  @override
  String get registerBackendError =>
      'Hoomi konnte das Konto nicht erstellen. Prüfe die markierten Felder und versuche es erneut.';

  @override
  String get registerBody => 'Richte den Zugang zu deinem Inventar-Server ein.';

  @override
  String get registerConfirmPasswordRequired => 'Bitte bestätige dein Passwort';

  @override
  String get registerEmailInvalid => 'Enter a valid email address';

  @override
  String get registerEmailRequired => 'E-Mail ist erforderlich';

  @override
  String get registerHeading => 'Erstelle dein Hoomi-Konto';

  @override
  String get registerLoading => 'Creating account...';

  @override
  String get registerNameRequired => 'Name ist erforderlich';

  @override
  String get registerPasswordMismatch => 'Die Passwörter stimmen nicht überein';

  @override
  String get registerPasswordRequired => 'Passwort ist erforderlich';

  @override
  String get registerSuccess =>
      'Konto erstellt. Melde dich an, um fortzufahren.';

  @override
  String get registerTermsLabel => 'Ich stimme den Nutzungsbedingungen zu';

  @override
  String get registerTermsPrefix => 'I agree to the ';

  @override
  String get registerTermsRequired =>
      'Du musst die Nutzungsbedingungen akzeptieren, um fortzufahren';

  @override
  String get replaceLabelBrandingHint =>
      'Replace the existing label to update its branding.';

  @override
  String get reportGenerateRequiresConnection =>
      'Ohne Verbindung kann kein neuer Bericht erstellt werden. Bitte erneut verbinden.';

  @override
  String get reportsBomDescription =>
      'Lade eine CSV-Datei mit allen Gegenständen inklusive Asset-ID, Ort, Menge, Preis, Serien- und Modellnummer herunter.';

  @override
  String get reportsBomDownload => 'CSV herunterladen';

  @override
  String get reportsBomDownloading => 'Wird heruntergeladen…';

  @override
  String get reportsBomTitle => 'Stückliste';

  @override
  String get reportsInsuranceAddFilter => 'Hinzufügen';

  @override
  String get reportsInsuranceDescription =>
      'Erstelle ein PDF deiner Gegenstände und ihres Versicherungswerts für deine Versicherung. Ein Ort schließt seine Unterorte ein. Ohne Filter wird alles aufgenommen.';

  @override
  String get reportsInsuranceGenerate => 'Bericht erstellen';

  @override
  String get reportsInsuranceGenerating => 'Wird erstellt…';

  @override
  String get reportsInsuranceInsuredOnlyLabel => 'Nur versicherte Gegenstände';

  @override
  String get reportsInsuranceLocationsLabel => 'Standorte';

  @override
  String get reportsInsuranceRetry => 'Erneut versuchen';

  @override
  String get reportsInsuranceTagsLabel => 'Tags';

  @override
  String get reportsInsuranceTitle => 'Versicherungsbericht';

  @override
  String get reportsLabelColumnsLabel => 'Spalten';

  @override
  String get reportsLabelDescription =>
      'Erstelle ein druckfertiges PDF mit QR-Code-Etiketten für einen Bereich von Asset-IDs.';

  @override
  String get reportsLabelFromId => 'Von ID';

  @override
  String get reportsLabelGenerate => 'Etiketten erstellen';

  @override
  String get reportsLabelGenerating => 'Wird erstellt…';

  @override
  String get reportsLabelTitle => 'Etikettenbogen';

  @override
  String get reportsLabelToId => 'Bis ID';

  @override
  String reportsLabelValidationMaxRange(int max) {
    return 'Höchstens $max Etiketten auf einmal';
  }

  @override
  String get reportsLabelValidationRange => 'Muss ≥ Von-ID sein';

  @override
  String get reportsLabelValidationRequired => 'Pflichtfeld';

  @override
  String get reportsModule => 'Berichte';

  @override
  String get reportsTitle => 'Berichte';

  @override
  String get requiredConfirmPasswordError => 'Bestätige dein neues Passwort.';

  @override
  String get requiredCurrentPasswordError => 'Gib dein aktuelles Passwort ein.';

  @override
  String get requiredDisplayNameError =>
      'Gib vor dem Speichern einen Anzeigenamen ein.';

  @override
  String get requiredEmailError => 'Gib eine E-Mail-Adresse ein.';

  @override
  String get requiredNewPasswordError => 'Gib ein neues Passwort ein.';

  @override
  String get requiresConnectionBody =>
      'Dieser Bereich benötigt eine Internetverbindung, um aktuelle Daten vom Server zu laden.';

  @override
  String get requiresConnectionRetry => 'Erneut versuchen';

  @override
  String get requiresConnectionTitle => 'Verbindung erforderlich';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get retry => 'Wiederholen';

  @override
  String get returnToDashboard => 'Return to Dashboard';

  @override
  String get roleCreate => 'Erstellen';

  @override
  String get roleCreateTitle => 'Rolle erstellen';

  @override
  String get roleDescription => 'Beschreibung';

  @override
  String get roleEditTitle => 'Rolle bearbeiten';

  @override
  String get roleName => 'Rollenname';

  @override
  String get rolePermissions => 'Berechtigungen';

  @override
  String get roleSave => 'Speichern';

  @override
  String get roleNameRequired => 'Gib einen Rollennamen ein.';

  @override
  String get rolesEmpty => 'Noch keine eigenen Rollen.';

  @override
  String get rolesEmptyHint =>
      'Erstelle eine eigene Rolle, um genau festzulegen, was Mitglieder dürfen.';

  @override
  String get rolesLoadError =>
      'Die Rollen konnten nicht geladen werden. Ziehe zum Aktualisieren nach unten.';

  @override
  String get rolesManagePermissionHint =>
      'Nur Administratoren können Rollen verwalten.';

  @override
  String get rolesReadOnlyHint =>
      'Systemrollen sind schreibgeschützt. Erstelle eine eigene Rolle, um genau festzulegen, was Mitglieder dürfen.';

  @override
  String get rolesTile => 'Rollen';

  @override
  String get rolesTitle => 'Rollen';

  @override
  String get routeOpenError => 'Hoomi could not open that route right now.';

  @override
  String get safeAsyncBoundaryErrorSubtitle => 'Pull down to retry.';

  @override
  String get safeAsyncBoundaryErrorTitle => 'Couldn\'t load this section';

  @override
  String get save => 'Speichern';

  @override
  String get saveAsTemplateError =>
      'Hoomi konnte diese Vorlage nicht speichern. Versuch es erneut.';

  @override
  String get saveAsTemplateMenuLabel => 'Als Vorlage speichern';

  @override
  String get saveAsTemplateRetry => 'Erneut versuchen';

  @override
  String get saveAsTemplateSuccess => 'Vorlage gespeichert.';

  @override
  String get saveItemChanges => 'Änderungen speichern';

  @override
  String get saveItemToUploadMedia => 'Save the item to upload queued media.';

  @override
  String get saveProfileChanges => 'Änderungen speichern';

  @override
  String get scan => 'Scannen';

  @override
  String get scanAddItemButton => 'Artikel hinzufügen';

  @override
  String get scanBarcode => 'Barcode scannen';

  @override
  String get scanInstruction =>
      'Richte die Kamera auf einen QR-Code oder Barcode';

  @override
  String get scannerManualEntryHint => 'Barcode- oder QR-Wert eingeben';

  @override
  String get scannerManualEntrySubmit => 'Suchen';

  @override
  String get scannerPlaceholderBody =>
      'Barcode and QR scanning will appear here after the scanner phase.';

  @override
  String get scannerPlaceholderTitle => 'Scanner Coming Next';

  @override
  String get scanNotFoundBody =>
      'Hoomi konnte diesen Code keinem vorhandenen Artikel zuordnen.';

  @override
  String get scanNotFoundScannedCodeLabel => 'Gescannter Code';

  @override
  String get scanNotFoundTitle => 'Artikel nicht gefunden';

  @override
  String get scanTitle => 'Scannen';

  @override
  String get scanUnknownCode => 'Unbekannter Code – kein Hoomi-Artikel';

  @override
  String get search => 'Search';

  @override
  String get securityActiveSessions => 'Aktive Sitzungen';

  @override
  String get securityAuthenticatorApp => 'Authentifizierungs-App';

  @override
  String get securityStatusOn => 'Ein';

  @override
  String get securityStatusOff => 'Aus';

  @override
  String get securityDangerZone => 'Gefahrenbereich';

  @override
  String securityDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String get securityDeleteAccount => 'Konto löschen';

  @override
  String get securityDeleteAccountBody =>
      'Lösche dein Konto und alle zugehörigen Daten dauerhaft. Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get securityDeleteAccountConfirm => 'Konto löschen';

  @override
  String get securityDeleteAccountConfirmHint => 'deine@email.de';

  @override
  String get securityDeleteAccountConfirmLabel =>
      'Gib zur Bestätigung deine E-Mail-Adresse ein:';

  @override
  String get securityDeleteAccountTitle => 'Konto löschen?';

  @override
  String get securityFailedToLoadEvents =>
      'Ereignisse konnten nicht geladen werden';

  @override
  String get securityFailedToLoadSessions =>
      'Sitzungen konnten nicht geladen werden';

  @override
  String securityHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String get securityLinkedAccountsAdd => 'Add Account';

  @override
  String get securityLinkedAccountsNone => 'Keine verknüpften Konten';

  @override
  String get securityLinkedAccountsSection => 'Verknüpfte Konten';

  @override
  String get securityLinkedAccountsUnlink => 'Verknüpfung aufheben';

  @override
  String get securityLinkedAccountsUnlinkBody =>
      'Möchtest du die Verknüpfung mit diesem Konto wirklich aufheben?';

  @override
  String get securityLinkedAccountsUnlinkTitle => 'Kontoverknüpfung aufheben';

  @override
  String get securityLoadError =>
      'Sicherheitseinstellungen konnten nicht geladen werden.';

  @override
  String get securityLoadRetry => 'Erneut versuchen';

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
  String get securityNoActiveSessions => 'Keine aktiven Sitzungen gefunden.';

  @override
  String get securityNoPasskeys => 'Keine Passkeys registriert.';

  @override
  String get securityNoRecentEvents => 'Keine aktuellen Sicherheitsereignisse.';

  @override
  String securityPasskeysRegistered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Passkeys sind registriert.',
      one: '1 Passkey ist registriert.',
      zero: 'Keine Passkeys registriert.',
    );
    return '$_temp0';
  }

  @override
  String get securityPasskeyTitle => 'Passkey / WebAuthn';

  @override
  String get securityRecentEvents => 'Letzte Sicherheitsereignisse';

  @override
  String get securityRegisterPasskey => 'Register passkey';

  @override
  String get securityRegisterPasskeyComingSoon =>
      'Passkey registration requires device biometrics — full support coming in a future release.';

  @override
  String get securityRemoveAuthenticator => 'Authentifizierungs-App entfernen';

  @override
  String get securityRevoke => 'Widerrufen';

  @override
  String securitySessionExpires(String date) {
    return 'Läuft am $date ab';
  }

  @override
  String get securityThisDevice => 'Dieses Gerät';

  @override
  String get securityTitle => 'Sicherheit';

  @override
  String get securityTotpCopyAll => 'Alle kopieren';

  @override
  String get securityTotpCopyCode => 'Code kopieren';

  @override
  String get securityTotpDisable => 'Disable 2FA';

  @override
  String get securityTotpDisabledBody =>
      'Die Zwei-Faktor-Authentifizierung ist nicht aktiviert. Füge deinem Konto eine zusätzliche Schutzebene hinzu.';

  @override
  String get securityTotpEnable => 'Code eingeben';

  @override
  String get securityTotpEnabled =>
      'Die Zwei-Faktor-Authentifizierung ist aktiviert';

  @override
  String get securityTotpEnterCode =>
      'Gib den sechsstelligen Code aus deiner Authentifizierungs-App ein, um die Einrichtung zu bestätigen.';

  @override
  String securityTotpRecoveryCodesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wiederherstellungscodes verbleiben',
      one: '1 Wiederherstellungscode verbleibt',
      zero: 'Keine Wiederherstellungscodes verbleiben',
    );
    return '$_temp0';
  }

  @override
  String get securityTotpRecoveryCodesTitle => 'Wiederherstellungscodes';

  @override
  String get securityTotpRegenerate => 'Wiederherstellungscodes neu erstellen';

  @override
  String get securityTotpScan =>
      'Scanne diesen QR-Code mit deiner Authentifizierungs-App oder gib den geheimen Schlüssel manuell ein.';

  @override
  String get securityTotpSection => 'Zwei-Faktor-Authentifizierung';

  @override
  String get securityTotpSetup => '2FA aktivieren';

  @override
  String get securityUnknownDevice => 'Unbekanntes Gerät';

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
  String get semanticsBarChart => 'Balkendiagramm';

  @override
  String get semanticsDonutChart => 'Donut chart';

  @override
  String get semanticsLineChart => 'Line chart';

  @override
  String get semanticsOpenActiveShoppingList => 'Open active shopping list';

  @override
  String get semanticsOpenCalendarEvent => 'Kalendertermin öffnen';

  @override
  String get semanticsOpenMaintenanceEntry => 'Wartungseintrag öffnen';

  @override
  String get semanticsOpenRecentItem => 'Artikel öffnen';

  @override
  String get semanticsOpenShoppingItem => 'Open shopping item';

  @override
  String get semanticsOpenShoppingTemplate => 'Open shopping template';

  @override
  String get semanticsOpenStatCard => 'Statistikkarte öffnen';

  @override
  String get semanticsOpenSubscription => 'Open subscription';

  @override
  String get semanticsPauseSubscription => 'Abonnement pausieren';

  @override
  String get semanticsSelectTag => 'Kategorie auswählen';

  @override
  String get semanticsSwitchCollection => 'Sammlung wechseln';

  @override
  String get serverNotReachable => 'Server nicht erreichbar';

  @override
  String get serverUrl => 'Server-URL';

  @override
  String get serverUrlHelper =>
      'Use your Hoomi cloud or self-hosted server URL.';

  @override
  String get serverUrlInvalidFormat =>
      'Die URL muss mit http:// oder https:// beginnen';

  @override
  String get serverUrlSaved => 'Server-URL gespeichert.';

  @override
  String get serverUrlStubCaption =>
      'Erfordert den Self-Hosting-Tarif. Führe ein Upgrade durch, um einen eigenen Server einzurichten.';

  @override
  String get sessionLoading => 'Checking your Hoomi session...';

  @override
  String get setPrimaryPhotoTooltip => 'Als Hauptfoto festlegen';

  @override
  String get settings => 'Settings';

  @override
  String get settingsActionError =>
      'Die Aktion konnte nicht abgeschlossen werden. Versuche es erneut.';

  @override
  String get settingsMenuModules => 'Module';

  @override
  String get settingsMenuNotificationChannels => '[de] Notification Channels';

  @override
  String get settingsMenuNotificationLog => 'Benachrichtigungsprotokoll';

  @override
  String get settingsModulesRetry => 'Wiederholen';

  @override
  String get settingsModulesSaveFailed =>
      'Speichern fehlgeschlagen. Zum Wiederholen ziehen.';

  @override
  String get settingsModulesSaveSuccess => 'Gespeichert';

  @override
  String get settingsModulesSubtitle =>
      'Module ein- oder ausschalten. Kernmodule sind immer aktiv.';

  @override
  String get settingsModulesTitle => 'Module';

  @override
  String get modulesYourAppsTitle => 'Deine Apps';

  @override
  String get modulesYourAppsSubtitle =>
      'Aktiviere nur, was du brauchst. Du kannst das jederzeit ändern.';

  @override
  String modulesTurnedOn(String name) {
    return '$name eingeschaltet';
  }

  @override
  String modulesTurnedOff(String name) {
    return '$name ausgeschaltet';
  }

  @override
  String get settingsPlaceholderBody =>
      'App settings and account preferences will appear here after the settings phase.';

  @override
  String get settingsPlaceholderTitle => 'Settings Coming Next';

  @override
  String get settingsSectionAccessControl => 'Zugriffskontrolle';

  @override
  String get settingsSectionAccount => 'Konto';

  @override
  String get settingsSectionAppearance => 'Darstellung';

  @override
  String get settingsSectionCollection => 'Sammlung';

  @override
  String get settingsSectionData => 'Daten';

  @override
  String get settingsSectionNotifications => 'Benachrichtigungen';

  @override
  String get settingsSectionServer => 'Server';

  @override
  String settingsStorageUsed(String used) {
    return 'Belegter Speicher: $used MB';
  }

  @override
  String settingsStorageUsage(String used, String limit) {
    return 'Speicher: $used MB / $limit MB';
  }

  @override
  String get settingsSubtitle =>
      'Konfigurieren Sie Ihr Konto, Ihre Sammlung und Ihre App-Einstellungen.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get languageGerman => 'Deutsch';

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
  String get shareCreate => 'Link erstellen';

  @override
  String get shareExpired => 'Abgelaufen';

  @override
  String shareExpiresIn(int days) {
    return 'Expires in $days days';
  }

  @override
  String get shareLinkCopied => 'Link in die Zwischenablage kopiert.';

  @override
  String get shareRevoke => 'Revoke';

  @override
  String get sharesEmpty => 'Noch keine Freigabelinks.';

  @override
  String get sharesEmptyHint =>
      'Erstelle einen Link, damit jeder diese Sammlung ansehen kann.';

  @override
  String get sharesTile => 'Geteilte Links';

  @override
  String get sharesTitle => 'Freigabelinks';

  @override
  String get shoppingActionCancel => 'Abbrechen';

  @override
  String get shoppingActionDelete => 'Löschen';

  @override
  String get shoppingActionRetry => 'Erneut versuchen';

  @override
  String shoppingActiveListsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive Listen',
      one: '1 aktive Liste',
      zero: 'Keine aktiven Listen',
    );
    return '$_temp0';
  }

  @override
  String get shoppingActualPrice => 'Tatsächlicher Preis';

  @override
  String get shoppingActualQuantity => 'Tatsächliche Menge';

  @override
  String get shoppingActualTotal => 'Tatsächlich';

  @override
  String shoppingActualUnitLabel(String unit) {
    return 'Einheit: $unit';
  }

  @override
  String get shoppingAdd => 'Hinzufügen';

  @override
  String get shoppingAddItem => 'Artikel hinzufügen';

  @override
  String get shoppingAddItemTooltip => 'Artikel hinzufügen';

  @override
  String get shoppingAddressLabel => 'Adresse';

  @override
  String get shoppingAddStore => 'Geschäft hinzufügen';

  @override
  String get shoppingAisleCategoryMapEdit => 'Bearbeiten';

  @override
  String get shoppingAisleCategoryMapEmpty =>
      'Keine Kategorien zum Zuordnen. Füge zuerst Kategorien hinzu.';

  @override
  String get shoppingAisleCategoryMapNone => '(keine)';

  @override
  String get shoppingAisleCategoryMapSave => 'Zuordnung speichern';

  @override
  String get shoppingAisleCategoryMapTitle => 'Kategorie ↔ Gang-Zuordnung';

  @override
  String get shoppingAisleDeleted => 'Gang gelöscht.';

  @override
  String get shoppingAisleDeleteFailed =>
      'Der Gang konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String shoppingAisleLabel(int position) {
    return 'Gang $position';
  }

  @override
  String get shoppingAisleMappingDescription =>
      'Tippe auf eine Kategorie, um sie einem Gang zuzuordnen.';

  @override
  String get shoppingAisleMappingLoadFailed =>
      'Kategorien konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get shoppingAisleMappingTitle => 'Zuordnung Kategorie ↔ Gang';

  @override
  String shoppingAislePositionLabel(int position) {
    return 'Position $position';
  }

  @override
  String get shoppingAisleReorderFailed =>
      'Die Reihenfolge der Gänge konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String shoppingAisleReorderHandle(String aisleName) {
    return '$aisleName verschieben';
  }

  @override
  String shoppingAislesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gänge',
      one: '1 Gang',
      zero: '0 Gänge',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAislesTitle => 'Gänge';

  @override
  String shoppingAnalyticsAverageDays(String days) {
    return 'Im Durchschnitt alle $days Tage';
  }

  @override
  String get shoppingAnalyticsDonutChartLabel =>
      'Diagramm zu Ausgaben nach Geschäft';

  @override
  String shoppingAnalyticsEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Etwa alle $days Tage',
      one: 'Etwa täglich',
      zero: 'Am selben Tag gekauft',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAnalyticsFrequencyAverageDaysColumn => 'Ø Tage';

  @override
  String get shoppingAnalyticsFrequencyCountColumn => 'Käufe';

  @override
  String get shoppingAnalyticsFrequencyItemColumn => 'Artikel';

  @override
  String get shoppingAnalyticsFrequencyPredictionColumn => 'Nächster Kauf';

  @override
  String shoppingAnalyticsLastBoughtOn(String date) {
    return 'Zuletzt gekauft: $date';
  }

  @override
  String get shoppingAnalyticsLastBoughtUnknown => 'Letzter Kauf unbekannt';

  @override
  String shoppingAnalyticsLineChartSemantics(String summary) {
    return 'Diagramm zum Ausgabenverlauf. $summary';
  }

  @override
  String get shoppingAnalyticsLoading => 'Einkaufsanalysen werden geladen...';

  @override
  String get shoppingAnalyticsNoFrequency =>
      'Noch keine Daten zu wiederkehrenden Käufen verfügbar.';

  @override
  String get shoppingAnalyticsNoSeasonal =>
      'Für diesen Monat sind keine saisonalen Vorschläge verfügbar.';

  @override
  String get shoppingAnalyticsNoStoreName => 'Kein Geschäft';

  @override
  String get shoppingAnalyticsNoStores =>
      'Für diesen Zeitraum ist keine Aufschlüsselung nach Geschäft verfügbar.';

  @override
  String get shoppingAnalyticsNoTopItems =>
      'Für diesen Zeitraum sind keine Daten zu Top-Artikeln verfügbar.';

  @override
  String get shoppingAnalyticsNoTotals =>
      'Für diesen Zeitraum sind keine Ausgabensummen verfügbar.';

  @override
  String get shoppingAnalyticsPeriodLabel => 'Analysezeitraum';

  @override
  String get shoppingAnalyticsPeriodMonth => 'Monat';

  @override
  String get shoppingAnalyticsPeriodWeek => 'Woche';

  @override
  String get shoppingAnalyticsPeriodYear => 'Jahr';

  @override
  String shoppingAnalyticsPredictionInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days Tagen',
      one: 'In 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get shoppingAnalyticsPredictionOverdue => 'Überfällig';

  @override
  String get shoppingAnalyticsPredictionToday => 'Heute';

  @override
  String get shoppingAnalyticsPredictionUnknown => 'Unbekannt';

  @override
  String shoppingAnalyticsPredictionWithDate(String status, String date) {
    return '$status · $date';
  }

  @override
  String get shoppingAnalyticsPurchaseFrequencyTitle => 'Kaufhäufigkeit';

  @override
  String shoppingAnalyticsPurchasesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Käufe',
      one: '1 Kauf',
      zero: 'Keine Käufe',
    );
    return '$_temp0';
  }

  @override
  String shoppingAnalyticsRangeLastMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Letzte $months Monate',
      one: 'Letzter Monat',
    );
    return '$_temp0';
  }

  @override
  String shoppingAnalyticsRankedItemSemantics(
    String rank,
    String label,
    String amount,
  ) {
    return 'Rang $rank: $label, $amount';
  }

  @override
  String get shoppingAnalyticsRefresh => 'Alle aktualisieren';

  @override
  String get shoppingAnalyticsRefreshing =>
      'Einkaufsanalysen werden aktualisiert';

  @override
  String get shoppingAnalyticsRetry => 'Erneut versuchen';

  @override
  String shoppingAnalyticsSeasonalHistory(
    String lastBought,
    String yearsBought,
  ) {
    return '$lastBought · $yearsBought';
  }

  @override
  String shoppingAnalyticsSeasonalSubtitle(String month) {
    return 'Artikel, die du sonst im $month kaufst, dieses Jahr aber noch nicht gekauft hast.';
  }

  @override
  String get shoppingAnalyticsSeasonalTitle => 'Saisonale Vorschläge';

  @override
  String get shoppingAnalyticsSectionLoadError =>
      'Dieser Bereich konnte nicht geladen werden. Verbindung prüfen und erneut versuchen.';

  @override
  String get shoppingAnalyticsSemanticSeparator => '; ';

  @override
  String shoppingAnalyticsSemanticValue(String label, String value) {
    return '$label, $value';
  }

  @override
  String get shoppingAnalyticsSpendingSection => 'Ausgaben';

  @override
  String get shoppingAnalyticsStaleDataError =>
      'Die neuesten Daten konnten nicht geladen werden. Vorherige Ergebnisse werden angezeigt.';

  @override
  String get shoppingAnalyticsStoreBreakdownTitle => 'Nach Geschäft';

  @override
  String get shoppingAnalyticsSubtitle =>
      'Ausgaben, wiederkehrende Käufe und saisonale Artikel auf einen Blick.';

  @override
  String get shoppingAnalyticsTitle => 'Einkaufsanalyse';

  @override
  String get shoppingAnalyticsTopItemsTitle => 'Top-Artikel';

  @override
  String get shoppingAnalyticsTotalSpent => 'Gesamtausgaben';

  @override
  String get shoppingAnalyticsTotalsTitle => 'Ausgabenverlauf';

  @override
  String shoppingAnalyticsWeekLabel(String week) {
    return 'KW $week';
  }

  @override
  String shoppingAnalyticsYearsBought(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'In $years Jahren gekauft',
      one: 'In 1 Jahr gekauft',
      zero: 'Keine jährliche Historie',
    );
    return '$_temp0';
  }

  @override
  String get shoppingArchiveAction => 'Archivieren';

  @override
  String get shoppingBudgetInvalid => 'Gib ein gültiges Budget ein.';

  @override
  String get shoppingBudgetLabel => 'Budget';

  @override
  String get shoppingBudgetNonNegative => 'Das Budget darf nicht negativ sein.';

  @override
  String get shoppingBudgetOptionalLabel => 'Budget (optional)';

  @override
  String shoppingBudgetPrefix(String amount) {
    return 'budget $amount';
  }

  @override
  String shoppingBudgetProgressSemantics(String spent, String budget) {
    return '$spent von $budget ausgegeben';
  }

  @override
  String shoppingBudgetSpentOf(String spent, String budget) {
    return '$spent von $budget';
  }

  @override
  String get shoppingCancel => 'Abbrechen';

  @override
  String get shoppingCaptureActualsFailure =>
      'Tatsächliche Menge und Preis konnten nicht gespeichert werden. Versuche es erneut.';

  @override
  String get shoppingCaptureActualsTitle => 'Tatsächliche Werte erfassen';

  @override
  String get shoppingCaptureSave => 'Speichern';

  @override
  String get shoppingCaptureSkip => 'Überspringen';

  @override
  String get shoppingCategoriesLoadFailure =>
      'Kategorien konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get shoppingCategoryFood => 'Lebensmittel';

  @override
  String get shoppingCategoryMixed => 'Gemischt';

  @override
  String get shoppingCategorySupplies => 'Haushaltsbedarf';

  @override
  String get shoppingChooseStoreSubtitle =>
      'Wähle ein Geschäft, um Artikel nach Gängen zu gruppieren.';

  @override
  String get shoppingChooseStoreTitle => 'Geschäft auswählen';

  @override
  String get shoppingClearFilters => 'Filter löschen';

  @override
  String get shoppingClearSearch => 'Suche löschen';

  @override
  String get shoppingClearSelection => 'Auswahl aufheben';

  @override
  String get shoppingColorLabel => 'Farbe';

  @override
  String get shoppingCompleteAnyway => 'Trotzdem abschließen';

  @override
  String get shoppingCompleteListAction => 'Liste abschließen';

  @override
  String get shoppingCompleteListReady =>
      'Alle Artikel sind abgehakt. Die Liste kann abgeschlossen werden.';

  @override
  String shoppingCompleteListUncheckedWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Artikel sind noch nicht abgehakt. Beim Abschließen bleiben sie offen.',
      one:
          '1 Artikel ist noch nicht abgehakt. Beim Abschließen bleibt er offen.',
    );
    return '$_temp0';
  }

  @override
  String get shoppingCompletionTitle => 'Liste abgeschlossen';

  @override
  String get shoppingContinue => 'Weiter';

  @override
  String shoppingContinuedListName(String name) {
    return '$name (Fortsetzung)';
  }

  @override
  String get shoppingCreateListSubtitle =>
      'Benenne die Liste, lege optional ein Budget fest oder starte mit einer Vorlage.';

  @override
  String get shoppingCreateListTitle => 'Neue Einkaufsliste';

  @override
  String get shoppingCreateListTooltip => 'Create list';

  @override
  String get shoppingDefaultCategoryLabel =>
      'Standardkategorie für Artikel (optional)';

  @override
  String get shoppingDelete => 'Löschen';

  @override
  String get shoppingDeleteAisleContent =>
      'Artikel in diesem Gang werden hier nicht mehr gruppiert. Dies kann nicht rückgängig gemacht werden.';

  @override
  String shoppingDeleteAisleTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get shoppingDeleteListAction => 'Liste löschen';

  @override
  String get shoppingDeletePhoto => 'Foto löschen';

  @override
  String get shoppingDeletePhotoConfirmBody =>
      'Das Foto wird von diesem Artikel entfernt.';

  @override
  String get shoppingDeletePhotoConfirmTitle => 'Foto löschen?';

  @override
  String get shoppingDeleteStore => 'Geschäft löschen';

  @override
  String get shoppingDeleteStoreContent =>
      'Dies kann nicht rückgängig gemacht werden.';

  @override
  String shoppingDeleteStoreTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get shoppingDescriptionHint => 'z. B. Essen für das Wochenende';

  @override
  String get shoppingDescriptionOptionalLabel => 'Beschreibung (optional)';

  @override
  String get shoppingDetailShowingCachedData =>
      'Die Liste konnte nicht aktualisiert werden. Die zuletzt geladenen Daten werden angezeigt.';

  @override
  String get shoppingDiscard => 'Verwerfen';

  @override
  String get shoppingDiscardChangesBody => 'Deine Änderungen gehen verloren.';

  @override
  String get shoppingDiscardChangesTitle => 'Änderungen verwerfen?';

  @override
  String get shoppingDismiss => 'Schließen';

  @override
  String get shoppingDone => 'Fertig';

  @override
  String get shoppingEdit => 'Bearbeiten';

  @override
  String get shoppingEditItemTitle => 'Artikel bearbeiten';

  @override
  String get shoppingEditStore => 'Geschäft bearbeiten';

  @override
  String get shoppingEditStoreTitle => 'Geschäft bearbeiten';

  @override
  String get shoppingEstimatedPriceLabel => 'Geschätzter Preis (optional)';

  @override
  String get shoppingEstimatedTotal => 'Geschätzt';

  @override
  String get shoppingFilterAllCategories => 'Alle Kategorien';

  @override
  String get shoppingFilterAllStores => 'Alle Geschäfte';

  @override
  String get shoppingFilterSort => 'Sortieren';

  @override
  String get shoppingFilterSortCustom => 'Eigene Reihenfolge';

  @override
  String get shoppingFilterSortName => 'Name';

  @override
  String get shoppingFilterSortOrigin => 'Herkunft';

  @override
  String get shoppingFilterSortQty => 'Menge';

  @override
  String get shoppingFilterStore => 'Geschäft';

  @override
  String get shoppingGoBack => 'Zurück';

  @override
  String shoppingHeaderCheckedCount(int checkedCount, int itemCount) {
    return '$checkedCount / $itemCount abgehakt';
  }

  @override
  String get shoppingInlineAddHint => 'Zur Liste hinzufügen…';

  @override
  String get shoppingInlineAddTooltip => 'Hinzufügen';

  @override
  String shopHomeToBuy(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zu kaufen',
      one: '1 zu kaufen',
    );
    return '$_temp0';
  }

  @override
  String get shopHomeAllDone => 'Alles erledigt';

  @override
  String shopHomeInCart(int done, int total) {
    return '$done von $total im Wagen';
  }

  @override
  String get shopHomeOftenBuy => 'Kaufst du oft';

  @override
  String get shopHomeRunningOut => 'Geht zu Hause zur Neige';

  @override
  String shopHomeExpires(String when) {
    return 'Läuft ab: $when';
  }

  @override
  String shopListToGo(int count) {
    return 'Noch $count';
  }

  @override
  String shopListInCart(int count) {
    return 'Im Wagen ($count)';
  }

  @override
  String get shopListHide => 'Ausblenden';

  @override
  String get shopListShow => 'Einblenden';

  @override
  String get shopListFinishTrip => 'Einkauf abschließen';

  @override
  String get shopListAllInCart => 'Alles ist im Wagen';

  @override
  String get shopListOtherGroup => 'Sonstiges';

  @override
  String get shoppingItemAdded => 'Artikel hinzugefügt';

  @override
  String get shoppingItemAddFailure =>
      'Artikel konnte nicht hinzugefügt werden. Versuche es erneut.';

  @override
  String get shoppingItemCategoryLabel => 'Kategorie';

  @override
  String get shoppingItemDeleteConfirmBody =>
      'Der Artikel wird aus der Liste entfernt.';

  @override
  String shoppingItemDeleteConfirmTitle(String itemName) {
    return '„$itemName“ löschen?';
  }

  @override
  String get shoppingItemDeleted => 'Artikel gelöscht';

  @override
  String get shoppingItemDeleteFailure =>
      'Artikel konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get shoppingItemLinkSearchFailure =>
      'Vorratsartikel konnten nicht durchsucht werden. Versuche es erneut.';

  @override
  String get shoppingItemMenuDelete => 'Löschen';

  @override
  String get shoppingItemMenuEdit => 'Bearbeiten';

  @override
  String get shoppingItemMenuMove => 'Verschieben';

  @override
  String get shoppingItemMenuPhoto => 'Foto';

  @override
  String shoppingItemMoreActions(String itemName) {
    return 'Weitere Aktionen für $itemName';
  }

  @override
  String get shoppingItemNameHint => 'z. B. Milch';

  @override
  String get shoppingItemNameLabel => 'Artikelname';

  @override
  String get shoppingItemNameRequired => 'Gib einen Artikelnamen ein.';

  @override
  String get shoppingItemPhotoTitle => 'Artikelfoto';

  @override
  String get shoppingCheckAllFailure =>
      'Nicht alle Artikel konnten abgehakt werden. Versuche es erneut.';

  @override
  String get shoppingEditListAction => 'Liste bearbeiten';

  @override
  String get shoppingItemDuplicateWarning =>
      'Dieser Artikel steht bereits auf der Liste.';

  @override
  String get shoppingItemHasPhotoSemantics => 'Hat ein Foto';

  @override
  String get shoppingItemLinkedSemantics =>
      'Mit einem Vorratsartikel verknüpft';

  @override
  String get shoppingItemMenuRecordPrice => 'Bezahlten Preis erfassen';

  @override
  String shoppingItemPriceEstimate(String price) {
    return 'ca. $price';
  }

  @override
  String shoppingItemPricePaid(String price) {
    return 'bezahlt $price';
  }

  @override
  String shoppingItemQuantityBumped(String name, int quantity) {
    return '$name steht bereits auf der Liste. Die Menge ist jetzt $quantity.';
  }

  @override
  String get shoppingItemRestoreFailure =>
      'Der Artikel konnte nicht wiederhergestellt werden. Versuche es erneut.';

  @override
  String get shoppingItemRestoredWithoutPhoto =>
      'Artikel wiederhergestellt, aber das Foto konnte nicht wiederhergestellt werden.';

  @override
  String get shoppingListUpdated => 'Liste aktualisiert';

  @override
  String get shoppingListUpdateFailure =>
      'Die Liste konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get shoppingMoveToNewListFailure =>
      'Die Artikel konnten nicht in eine neue Liste verschoben werden. Versuche es erneut.';

  @override
  String get shoppingPhotoLoadFailure =>
      'Das Foto konnte nicht geladen werden.';

  @override
  String get shoppingQuantityDecrease => 'Menge verringern';

  @override
  String get shoppingQuantityIncrease => 'Menge erhöhen';

  @override
  String get shoppingItemToggleFailure =>
      'Der Artikelstatus konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get shoppingItemUpdated => 'Artikel aktualisiert';

  @override
  String get shoppingItemUpdateFailure =>
      'Artikel konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get shoppingKeepEditing => 'Weiter bearbeiten';

  @override
  String get shoppingLinkItemSubtitle =>
      'Wähle einen vorhandenen Vorratsartikel zum Verknüpfen aus.';

  @override
  String get shoppingLinkToFoodItem => 'Mit Lebensmittel verknüpfen';

  @override
  String get shoppingLinkToSuppliesItem => 'Mit Haushaltsartikel verknüpfen';

  @override
  String get shoppingListArchived => 'Liste archiviert';

  @override
  String get shoppingListArchiveFailure =>
      'Liste konnte nicht archiviert werden. Versuche es erneut.';

  @override
  String shoppingListCardSemantics(
    String listName,
    String status,
    int checkedCount,
    int itemCount,
  ) {
    return '$listName, $status, $checkedCount von $itemCount abgehakt';
  }

  @override
  String get shoppingListComplete => 'Einkauf abschließen';

  @override
  String get shoppingListCompleteFailure =>
      'Liste konnte nicht abgeschlossen werden. Versuche es erneut.';

  @override
  String get shoppingListCreated => 'Liste erstellt';

  @override
  String get shoppingListCreateFailure =>
      'Liste konnte nicht erstellt werden. Versuche es erneut.';

  @override
  String get shoppingListDeleteConfirmBody =>
      'Dies kann nicht rückgängig gemacht werden.';

  @override
  String shoppingListDeleteConfirmTitle(String listName) {
    return '„$listName“ löschen?';
  }

  @override
  String get shoppingListDeleted => 'Liste gelöscht';

  @override
  String get shoppingListDeleteFailure =>
      'Liste konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get shoppingListEmpty => 'Die Liste ist leer';

  @override
  String get shoppingListEmptySubtitle =>
      'Tippe auf +, um den ersten Artikel hinzuzufügen.';

  @override
  String shoppingListItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
      zero: 'Keine Artikel',
    );
    return '$_temp0';
  }

  @override
  String get shoppingListItemsTitle => 'Listenartikel';

  @override
  String get shoppingListMarkedComplete => 'Liste als abgeschlossen markiert';

  @override
  String get shoppingListNameHint => 'z. B. Wocheneinkauf';

  @override
  String get shoppingListNameFromTemplateHelper =>
      'Leer lassen, um den Namen der Vorlage zu verwenden.';

  @override
  String get shoppingListNameLabel => 'Listenname';

  @override
  String get shoppingListNameRequired => 'Gib einen Listennamen ein.';

  @override
  String get shoppingListNew => 'Neue Liste';

  @override
  String get shoppingListNotFound =>
      'Liste nicht gefunden. Möglicherweise wurde sie gelöscht.';

  @override
  String get shoppingListSaveTemplateFailure =>
      'Vorlage konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String shoppingListSaveTemplateSuccess(String templateName) {
    return 'Als „$templateName“ gespeichert. Öffne Vorlagen, um sie umzubenennen.';
  }

  @override
  String get shoppingListsLoadFailure =>
      'Could not load lists. Check your connection and try again.';

  @override
  String get shoppingListsLoading => 'Loading lists…';

  @override
  String get shoppingListsShowingCachedData =>
      'Listen konnten nicht aktualisiert werden. Die zuletzt geladenen Daten werden angezeigt.';

  @override
  String get shoppingListsTitle => 'Einkaufslisten';

  @override
  String get shoppingListSyncFailure =>
      'Neue Artikel konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get shoppingListSyncNoNewItems =>
      'Keine neuen Artikel zum Synchronisieren.';

  @override
  String get shoppingListTabActive => 'Active';

  @override
  String get shoppingListTabArchived => 'Archived';

  @override
  String get shoppingListTabCompleted => 'Completed';

  @override
  String get shoppingLoadFailure =>
      'Liste konnte nicht geladen werden. Zum Aktualisieren nach unten ziehen.';

  @override
  String get shoppingLoadingList => 'Liste wird geladen…';

  @override
  String get shoppingLoadingRecipes => 'Rezepte werden geladen…';

  @override
  String get shoppingLoadingStore => 'Geschäft wird geladen…';

  @override
  String get shoppingLoadingStores => 'Geschäfte werden geladen…';

  @override
  String get shoppingLoadingTrip => 'Einkauf wird geladen…';

  @override
  String get shoppingLogExpenseAction => 'Als Ausgabe erfassen';

  @override
  String shoppingMappedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kategorien zugeordnet',
      one: '1 Kategorie zugeordnet',
      zero: 'Keine Kategorien zugeordnet',
    );
    return '$_temp0';
  }

  @override
  String get shoppingMappingSaved => 'Zuordnung gespeichert.';

  @override
  String get shoppingMappingSaveFailed =>
      'Zuordnung konnte nicht gespeichert werden.';

  @override
  String get shoppingModule => 'Einkaufen';

  @override
  String get shoppingMoneyInputHelper =>
      'Gib den Betrag in Haupteinheiten ein, zum Beispiel 12,50.';

  @override
  String get shoppingMoreActions => 'Weitere Aktionen';

  @override
  String get shoppingMoveCurrentList => 'Aktuell';

  @override
  String get shoppingMoveDown => 'Nach unten';

  @override
  String shoppingMovedToList(String listName) {
    return 'In „$listName“ verschoben.';
  }

  @override
  String get shoppingMoveItemFailure =>
      'Artikel konnte nicht verschoben werden. Versuche es erneut.';

  @override
  String get shoppingMoveItemSubtitle =>
      'Wähle eine andere aktive Liste für diesen Artikel.';

  @override
  String get shoppingMoveToList => 'In Liste verschieben';

  @override
  String get shoppingMoveUp => 'Nach oben';

  @override
  String get shoppingNewItemsBody =>
      'Diese Artikel waren nicht in der ursprünglichen Vorlage. Zurück synchronisieren?';

  @override
  String shoppingNewItemsSnackbar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Artikel seit der Vorlage',
      one: '1 neuer Artikel seit der Vorlage',
      zero: 'Keine neuen Artikel',
    );
    return '$_temp0';
  }

  @override
  String get shoppingNewItemsSync => 'Mit Vorlage synchronisieren';

  @override
  String shoppingNewItemsSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel mit der Vorlage synchronisiert',
      one: '1 Artikel mit der Vorlage synchronisiert',
    );
    return '$_temp0';
  }

  @override
  String get shoppingNewItemsSyncFailure =>
      'Die ausgewählten Artikel konnten nicht synchronisiert werden. Versuche es erneut.';

  @override
  String get shoppingNewItemsTitle => 'Neue Artikel seit der Vorlage';

  @override
  String get shoppingNoActiveListsSubtitle =>
      'Create a shopping list to get started.';

  @override
  String get shoppingNoActiveListsTitle => 'No active lists';

  @override
  String get shoppingNoAislesEditMessage =>
      'Noch keine Gänge. Tippe auf „Hinzufügen“, um einen anzulegen.';

  @override
  String get shoppingNoAislesMessage =>
      'Noch keine Gänge. Füge einen hinzu, um Artikel nach ihrem Standort zu gruppieren.';

  @override
  String get shoppingNoAislesToMap =>
      'Keine Gänge zum Zuordnen. Füge zuerst welche hinzu.';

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
  String get shoppingNoFoodItemsFound => 'Keine Lebensmittel gefunden.';

  @override
  String get shoppingNoItemsMatchFilters =>
      'Keine Artikel entsprechen diesen Filtern';

  @override
  String get shoppingNoItemsMatchFiltersSubtitle =>
      'Entferne einen oder mehrere Filter, um die übrige Liste zu sehen.';

  @override
  String get shoppingNoMatchingLists => 'Keine Listen entsprechen der Suche.';

  @override
  String get shoppingNoNewItemsToSync =>
      'Keine neuen Artikel zum Synchronisieren.';

  @override
  String get shoppingNoOtherLists =>
      'Keine weiteren Listen. Erstelle zuerst eine.';

  @override
  String get shoppingNoStoresSaved => 'Keine Geschäfte gespeichert.';

  @override
  String get shoppingNoStoresSubtitle =>
      'Füge ein Geschäft hinzu, um den Einkaufsmodus und die Sortierung nach Gängen zu nutzen.';

  @override
  String get shoppingNoStoresTitle => 'Keine Geschäfte gespeichert';

  @override
  String get shoppingNoSuppliesItemsFound => 'Keine Haushaltsartikel gefunden.';

  @override
  String get shoppingNotesLabel => 'Notizen';

  @override
  String get shoppingNotesOptionalLabel => 'Notizen (optional)';

  @override
  String get shoppingPhotoDeleted => 'Foto gelöscht';

  @override
  String get shoppingPhotoDeleteFailure =>
      'Foto konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get shoppingPhotoRequirements =>
      'Wähle ein JPG-, PNG-, WebP- oder GIF-Bild bis 10 MB.';

  @override
  String get shoppingPhotoTooLarge =>
      'Das Foto ist zu groß. Die maximale Größe beträgt 10 MB.';

  @override
  String get shoppingPhotoUnsupportedType =>
      'Wähle eine unterstützte Bilddatei.';

  @override
  String get shoppingPhotoUploaded => 'Foto hochgeladen';

  @override
  String get shoppingPhotoUploadFailure =>
      'Foto konnte nicht hochgeladen werden. Versuche es erneut.';

  @override
  String get shoppingPriceInvalid => 'Gib einen gültigen Preis ein.';

  @override
  String get shoppingPriceNonNegative => 'Der Preis darf nicht negativ sein.';

  @override
  String get shoppingQuantityInvalid => 'Gib eine ganze Zahl ein.';

  @override
  String get shoppingQuantityLabel => 'Menge';

  @override
  String get shoppingQuantityMustBePositive =>
      'Die Menge muss größer als null sein.';

  @override
  String get shoppingQuantityNonNegative =>
      'Die Menge darf nicht negativ sein.';

  @override
  String get shoppingReorderItem => 'Artikel neu anordnen';

  @override
  String get shoppingReplacePhoto => 'Foto ersetzen';

  @override
  String get shoppingRequiredField => 'Erforderlich';

  @override
  String get shoppingResolveAddToFood => 'Zu Lebensmitteln hinzufügen';

  @override
  String get shoppingResolveAddToSupplies => 'Zu Haushaltsbedarf hinzufügen';

  @override
  String get shoppingResolveLinkExisting => 'Vorhandenen verknüpfen';

  @override
  String shoppingResolveRemainingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Löse noch $count Artikel, um fortzufahren.',
      one: 'Löse noch 1 Artikel, um fortzufahren.',
    );
    return '$_temp0';
  }

  @override
  String get shoppingResolveSkip => 'Überspringen';

  @override
  String get shoppingRetry => 'Erneut versuchen';

  @override
  String get shoppingSave => 'Speichern';

  @override
  String get shoppingSaveAsTemplate => 'Als Vorlage speichern';

  @override
  String get shoppingSaveMapping => 'Zuordnung speichern';

  @override
  String get shoppingSearchFoodItems => 'Lebensmittel suchen…';

  @override
  String get shoppingSearchListsHint => 'Listen suchen…';

  @override
  String get shoppingSearchSuppliesItems => 'Haushaltsartikel suchen…';

  @override
  String shoppingSeasonalInSeason(String items) {
    return 'Saisonal: $items';
  }

  @override
  String get shoppingSelectAll => 'Alle auswählen';

  @override
  String shoppingSelectedItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel ausgewählt',
      one: '1 Artikel ausgewählt',
      zero: 'Keine Artikel ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get shoppingSelectTemplate => 'Vorlage auswählen';

  @override
  String get shoppingShareCsv => 'Als CSV teilen';

  @override
  String get shoppingShareFailure =>
      'Die Liste konnte nicht geteilt werden. Versuche es erneut.';

  @override
  String get shoppingShareHeading => 'Teilen…';

  @override
  String get shoppingShareJson => 'Als JSON teilen';

  @override
  String shoppingShareReady(String format, int chars) {
    return '$format bereit ($chars Zeichen)';
  }

  @override
  String get shoppingShareText => 'Als Text teilen';

  @override
  String shoppingShopAtStore(String storeName) {
    return 'Bei $storeName einkaufen';
  }

  @override
  String get shoppingSseConnecting => 'Verbindung wird hergestellt';

  @override
  String get shoppingSseLive => 'Live';

  @override
  String shoppingSseOnline(int count) {
    return '$count online';
  }

  @override
  String get shoppingSseStatusConnecting =>
      'Live-Aktualisierungen werden verbunden';

  @override
  String get shoppingSseStatusLive => 'Live-Aktualisierungen sind verbunden';

  @override
  String get shoppingStartFromTemplate => 'Mit einer Vorlage starten';

  @override
  String get shoppingStartFromTemplateSubtitle =>
      'Kopiert die Vorlagenartikel in diese neue Liste.';

  @override
  String get shoppingStartTripTooltip => 'Einkauf starten';

  @override
  String get shoppingStoreAddAisle => 'Hinzufügen';

  @override
  String get shoppingStoreAddress => 'Adresse';

  @override
  String get shoppingStoreAddressHint => 'z. B. Hauptstraße 123';

  @override
  String get shoppingStoreAisleDelete => 'Löschen';

  @override
  String shoppingStoreAisleNumber(int number) {
    return 'Gang $number';
  }

  @override
  String get shoppingStoreAisles => 'Gänge';

  @override
  String shoppingStoreAislesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gänge',
      one: '1 Gang',
      zero: 'Keine Gänge',
    );
    return '$_temp0';
  }

  @override
  String shoppingStoreCardSemantics(String storeName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gänge',
      one: '1 Gang',
      zero: 'keine Gänge',
    );
    return '$storeName, $_temp0';
  }

  @override
  String get shoppingStoreColor => 'Farbe';

  @override
  String get shoppingStoreCreated => 'Geschäft erstellt.';

  @override
  String get shoppingStoreCreateError =>
      'Das Geschäft konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get shoppingStoreDeleted => 'Geschäft gelöscht.';

  @override
  String get shoppingStoreDeleteFailed =>
      'Das Geschäft konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get shoppingStoreDismiss => 'Schließen';

  @override
  String get shoppingStoreManageDescription =>
      'Ordne die Gänge so an, wie du durch das Geschäft gehst.';

  @override
  String get shoppingStoreName => 'Name des Geschäfts';

  @override
  String get shoppingStoreNameHint => 'z. B. REWE';

  @override
  String get shoppingStoreNameLabel => 'Name des Geschäfts';

  @override
  String get shoppingStoreNew => 'Neues Geschäft';

  @override
  String get shoppingStoreNoAisles =>
      'Noch keine Gänge. Tippe auf „Hinzufügen“, um einen anzulegen.';

  @override
  String get shoppingStoreNotes => 'Notizen';

  @override
  String get shoppingStoreNotesHint => 'Optionale Notizen';

  @override
  String get shoppingStoreNotFound => 'Geschäft nicht gefunden.';

  @override
  String get shoppingStoreRequired => 'Erforderlich';

  @override
  String get shoppingStoreSave => 'Speichern';

  @override
  String get shoppingStoresDescription =>
      'Verwalte Geschäfte, Gänge und Kategoriezuordnungen.';

  @override
  String get shoppingStoresLoadFailure =>
      'Geschäfte konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get shoppingStoresOptionalLabel => 'Geschäfte (optional)';

  @override
  String get shoppingStoresTitle => 'Geschäfte';

  @override
  String get shoppingStoreTitle => 'Geschäft';

  @override
  String get shoppingStoreUpdated => 'Geschäft aktualisiert.';

  @override
  String get shoppingStoreUpdateFailed =>
      'Das Geschäft konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get shoppingSyncToTemplate =>
      'Neue Artikel mit Vorlage synchronisieren';

  @override
  String get shoppingTemplateRequired => 'Wähle eine Vorlage aus.';

  @override
  String shoppingTemplatesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Vorlagen',
      one: '1 Vorlage',
      zero: 'Keine Vorlagen',
    );
    return '$_temp0';
  }

  @override
  String shoppingTemplatesCreatedSnackbar(String name) {
    return 'Neue Liste aus „$name“ erstellt.';
  }

  @override
  String get shoppingTemplatesCreateFailure =>
      'Aus dieser Vorlage konnte keine Liste erstellt werden. Versuche es erneut.';

  @override
  String get shoppingTemplatesCreatingAction => 'Liste wird erstellt…';

  @override
  String shoppingTemplatesDeleteConfirmBody(String name) {
    return '„$name“ wird dauerhaft gelöscht. Bereits daraus erstellte Listen bleiben unverändert.';
  }

  @override
  String get shoppingTemplatesDescription =>
      'Erstelle wiederverwendbare Startlisten und daraus bei Bedarf eine neue Einkaufsliste.';

  @override
  String get shoppingTemplatesEmptyBody =>
      'Öffne eine Einkaufsliste und wähle „Als Vorlage speichern“, um wiederverwendbare Startlisten zu erstellen.';

  @override
  String get shoppingTemplatesLoadFailure =>
      'Vorlagen konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get shoppingTemplatesGoToLists => 'Zu den Einkaufslisten';

  @override
  String get shoppingTemplatesLoading => 'Vorlagen werden geladen…';

  @override
  String get shoppingTemplatesMoreActionsTooltip => 'Weitere Vorlagenaktionen';

  @override
  String get shoppingTemplatesRefreshFailed =>
      'Die Vorlagen sind möglicherweise nicht aktuell. Ziehe zum erneuten Versuchen nach unten.';

  @override
  String get shoppingTemplatesTitle => 'Listenvorlagen';

  @override
  String get shoppingTemplatesUseAction => 'Vorlage verwenden';

  @override
  String shoppingTripAisleItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
      zero: 'Keine Artikel',
    );
    return '$_temp0';
  }

  @override
  String shoppingTripBudgetProgress(String spent, String budget) {
    return '$spent von $budget';
  }

  @override
  String get shoppingTripChangeStore => 'Geschäft wechseln';

  @override
  String get shoppingTripChooseStoreSubtitle =>
      'Wähle ein Geschäft aus, um diesen Einkauf nach Gängen zu sortieren.';

  @override
  String get shoppingTripChooseStoreTitle => 'Geschäft auswählen';

  @override
  String get shoppingTripDefaultListName => 'Einkaufsliste';

  @override
  String get shoppingTripDone => 'Fertig';

  @override
  String get shoppingTripFinish => 'Einkauf abschließen';

  @override
  String get shoppingTripEmptySubtitle =>
      'Füge dieser Liste Artikel hinzu, bevor du den Einkauf startest.';

  @override
  String get shoppingTripEmptyTitle => 'Nichts auf deiner Liste';

  @override
  String shoppingTripItemQuantity(String quantity, String unit) {
    return '$quantity $unit';
  }

  @override
  String shoppingTripItemSemantic(String name, String quantity) {
    return '$name, $quantity';
  }

  @override
  String get shoppingTripItemUpdating => 'Artikel wird aktualisiert…';

  @override
  String get shoppingTripLoadFailure =>
      'Der Einkauf konnte nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get shoppingTripNoStores =>
      'Keine Geschäfte gespeichert. Füge vor dem Einkauf ein Geschäft hinzu.';

  @override
  String get shoppingTripNotAtStore => 'Nicht in diesem Geschäft';

  @override
  String get shoppingTripOtherItems => 'Weitere Artikel';

  @override
  String get shoppingTripRefreshFailure =>
      'Der Einkauf konnte nicht aktualisiert werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get shoppingTripScanAddFailure =>
      'Der gescannte Artikel konnte nicht hinzugefügt werden. Versuche es erneut.';

  @override
  String get shoppingTripScanBarcode => 'Barcode scannen';

  @override
  String get shoppingTripScanInProgress => 'Artikel wird hinzugefügt…';

  @override
  String get shoppingTripStoreLoadFailure =>
      'Das ausgewählte Geschäft konnte nicht geladen werden.';

  @override
  String get shoppingTripTitle => 'Einkauf';

  @override
  String get shoppingUndo => 'Rückgängig';

  @override
  String get shoppingRestoreListAction => 'Wiederherstellen';

  @override
  String get shoppingListRestored => 'Liste wiederhergestellt';

  @override
  String get shoppingListRestoreFailure =>
      'Die Liste konnte nicht wiederhergestellt werden. Versuche es erneut.';

  @override
  String shoppingNewItemsSyncPartial(int created, int failed) {
    return '$created in die Vorlage übernommen, $failed nicht übernommen';
  }

  @override
  String get shoppingListStoreLabel => 'Geschäft (optional)';

  @override
  String get shoppingListNoStore => 'Kein Geschäft';

  @override
  String get shoppingListNoColor => 'Keine Farbe';

  @override
  String get shoppingStoreListsTitle => 'Listen für dieses Geschäft';

  @override
  String get shoppingStoreListsEmpty =>
      'Keine offenen Listen für dieses Geschäft.';

  @override
  String get shoppingTripToggleFailure =>
      'Der Artikel konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String shoppingTripTotalAmount(String amount) {
    return 'Gesamt: $amount';
  }

  @override
  String get shoppingUncheckedCheckAll => 'Alle abhaken';

  @override
  String get shoppingUncheckedCheckAllSubtitle =>
      'Alle verbleibenden Artikel als abgehakt markieren.';

  @override
  String get shoppingUncheckedIgnore => 'Offen lassen';

  @override
  String get shoppingUncheckedIgnoreSubtitle =>
      'Die Liste abschließen, ohne diese Artikel zu ändern.';

  @override
  String shoppingUncheckedItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel sind noch nicht abgehakt',
      one: '1 Artikel ist noch nicht abgehakt',
    );
    return '$_temp0';
  }

  @override
  String get shoppingUncheckedItemsSubtitle =>
      'Wähle, was vor dem Abschluss der Liste geschehen soll.';

  @override
  String get shoppingUncheckedMoveToNew => 'In neue Liste verschieben';

  @override
  String get shoppingUncheckedMoveToNewSubtitle =>
      'Eine Fortsetzungsliste mit den offenen Artikeln erstellen.';

  @override
  String get shoppingUnitLabel => 'Einheit';

  @override
  String get shoppingUnitRequired => 'Gib eine Einheit ein.';

  @override
  String get shoppingUnlinkedItemsBody =>
      'Diese Artikel wurden nicht mit deinem Vorrat verknüpft. Ordne sie jetzt zu.';

  @override
  String get shoppingUnlinkedItemsSave => 'Auswahl speichern';

  @override
  String get shoppingUnlinkedItemsSkipAll => 'Alle überspringen';

  @override
  String get shoppingUnlinkedItemsTitle => 'Nicht verknüpfte Artikel';

  @override
  String get shoppingUploadPhoto => 'Foto hochladen';

  @override
  String get shortcutsClose => 'Schließen';

  @override
  String get shortcutsEscape => 'Overlay oder Dialog schließen';

  @override
  String get shortcutsHelp => 'Tastenkürzel anzeigen';

  @override
  String get shortcutsNew => 'Neuen Artikel, Standort oder Tag erstellen';

  @override
  String get shortcutsSave => 'Aktuelles Formular speichern';

  @override
  String get shortcutsSearch => 'Suche öffnen';

  @override
  String get shortcutsTitle => 'Tastenkürzel';

  @override
  String get showAllFieldsTooltip => 'Alle Felder anzeigen';

  @override
  String get showPassword => 'Passwort anzeigen';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signingIn => 'Anmeldung läuft …';

  @override
  String get signInInstead => 'Stattdessen anmelden';

  @override
  String get signInToHoomi => 'Bei Hoomi anmelden';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutOfHoomi => 'Von Hoomi abmelden';

  @override
  String get signUp => 'Sign Up';

  @override
  String get soldDateLabel => 'Verkaufsdatum';

  @override
  String get soldDetailsSection => 'Verkaufsdetails';

  @override
  String get soldNotesLabel => 'Verkaufsnotizen';

  @override
  String get soldPriceLabel => 'Verkaufspreis';

  @override
  String get soldToLabel => 'Verkauft an';

  @override
  String get sort => 'Sortieren';

  @override
  String get subItemsSectionLabel => 'Untergeordnete Gegenstände';

  @override
  String get subscriptionActive => 'Aktiv';

  @override
  String get subscriptionBillingEmpty => 'No billing history.';

  @override
  String get subscriptionBillingSection => 'Billing History';

  @override
  String get subscriptionBillingViewAll => 'View all';

  @override
  String get subscriptionCancelBody =>
      'Möchtest du wirklich kündigen? Du behältst den Zugriff bis zum Ende des Abrechnungszeitraums.';

  @override
  String get subscriptionCancelConfirm => 'Abo kündigen';

  @override
  String get subscriptionCancelError =>
      'Das Abo konnte nicht gekündigt werden. Versuche es erneut.';

  @override
  String get subscriptionCancelledLabel => 'Cancelled';

  @override
  String get subscriptionCancelSuccess => 'Abo gekündigt.';

  @override
  String get subscriptionCancelTitle => 'Abo kündigen';

  @override
  String get subscriptionCurrentPlan => 'Aktueller Tarif';

  @override
  String get subscriptionExpiresLabel => 'Läuft ab';

  @override
  String get subscriptionInactive => 'Inaktiv';

  @override
  String get subscriptionLoadError =>
      'Abodetails konnten nicht geladen werden.';

  @override
  String subscriptionNextBilling(String date) {
    return 'Nächste: $date';
  }

  @override
  String get subscriptionPlanFree => 'Kostenlos';

  @override
  String get subscriptionPlanPremium => 'Premium';

  @override
  String get subscriptionPlanSelfHost => 'Self-Hosting';

  @override
  String get subscriptionRenewsLabel => 'Verlängert sich';

  @override
  String get subscriptionRetry => 'Retry';

  @override
  String get subscriptionsAdd => 'Abonnement hinzufügen';

  @override
  String get subscriptionsAll => 'Alle Abonnements';

  @override
  String get subscriptionsDashboardSubtitle =>
      'Wiederkehrende Zahlungen, Verlängerungen und monatliche Ausgaben im Blick behalten.';

  @override
  String get subscriptionsEmptySubtitle =>
      'Verfolgen Sie Ihre wiederkehrenden Zahlungen an einem Ort.';

  @override
  String get subscriptionsEmptyTitle => 'Noch keine Abonnements';

  @override
  String get subscriptionsErrorRefresh =>
      'Abonnements konnten nicht geladen werden. Zum Aktualisieren ziehen.';

  @override
  String get subscriptionsExpenses => 'Ausgaben';

  @override
  String get subscriptionsLoading => 'Abonnements werden geladen...';

  @override
  String get subscriptionsModule => 'Abonnements';

  @override
  String get subscriptionsMonthlyTotalsByCurrency =>
      'Monatliche Summen nach Währung';

  @override
  String get subscriptionsNoUpcomingSubtitle =>
      'Bevorstehende Abonnementverlängerungen werden hier angezeigt.';

  @override
  String get subscriptionsNoUpcomingTitle => 'Keine Verlängerungen anstehend';

  @override
  String get subscriptionsOverviewSemantics => 'Abonnementübersicht';

  @override
  String get subscriptionsPartialErrorTitle =>
      'Einige Daten konnten nicht geladen werden';

  @override
  String get subscriptionsQuickActions => 'Schnellaktionen';

  @override
  String get subscriptionsRefresh => 'Aktualisieren';

  @override
  String get subscriptionsSpendByCategory => 'Ausgaben nach Kategorie';

  @override
  String get subscriptionsSpendChartSemantics =>
      'Diagramm der Ausgaben nach Kategorie';

  @override
  String get subscriptionStatusActive => 'aktiv';

  @override
  String get subscriptionStatusCancelled => 'Gekündigt';

  @override
  String get subscriptionStatusPaused => 'pausiert';

  @override
  String get subscriptionsTitle => 'Abonnements';

  @override
  String get subscriptionsUpcomingRenewals => 'Anstehende Verlängerungen';

  @override
  String get subscriptionsUpcomingSemantics =>
      'Bevorstehende Abonnementverlängerungen';

  @override
  String get subscriptionsViewAll => 'Alle anzeigen';

  @override
  String get subscriptionTile => 'Abonnement';

  @override
  String get subscriptionTitle => 'Abo';

  @override
  String get subscriptionUpgradeCta => 'Tarif upgraden';

  @override
  String get subscriptionUsageItems => 'Items';

  @override
  String get subscriptionUsageMembers => 'Members';

  @override
  String get subscriptionUsageSection => 'Nutzung';

  @override
  String get subscriptionUsageStorage => 'Storage';

  @override
  String get subscriptionUsageUnlimited => 'Unbegrenzt';

  @override
  String subscriptionUsageValue(Object used, Object max) {
    return '$used / $max';
  }

  @override
  String get subTrackerActionsHeader => 'Actions';

  @override
  String get subTrackerActiveCount => 'Aktiv';

  @override
  String get subTrackerActivityEmpty => 'Noch keine Aktivität.';

  @override
  String get subTrackerActivityHeader => 'Aktivität';

  @override
  String get subTrackerAddDocument => 'Dokument hinzufügen';

  @override
  String get subTrackerAdditionalInfo => 'Zusätzliche Informationen';

  @override
  String get subTrackerAddSubscription => 'Abonnement hinzufügen';

  @override
  String get subTrackerAllSubscriptions => 'Alle Abonnements';

  @override
  String get subTrackerAmount => 'Betrag';

  @override
  String get subTrackerAnnualProjection => 'Jahresprognose:';

  @override
  String get subTrackerAutoRenew => 'Automatische Verlängerung';

  @override
  String get subTrackerBillingCycle => 'Abrechnungsintervall';

  @override
  String get subTrackerBillingDetails => 'Rechnungsdetails';

  @override
  String get subTrackerBudgetAdd => 'Budget hinzufügen';

  @override
  String get subTrackerBudgetClearConfirm => 'Alle Budgets löschen?';

  @override
  String get subTrackerBudgetExceeded => 'Budget überschritten';

  @override
  String get subTrackerBudgetLimit => 'Limit';

  @override
  String get subTrackerBudgetMonthlyLimit => 'Monatliches Limit';

  @override
  String get subTrackerBudgetsEmpty => 'Noch keine Budgets';

  @override
  String get subTrackerBudgetSet => 'Budget festlegen';

  @override
  String get subTrackerBudgetSpent => 'Spent';

  @override
  String get subTrackerBudgetsTitle => 'Budgets';

  @override
  String get subTrackerBulkReminderApply => 'Erinnerung setzen';

  @override
  String get subTrackerBulkReminderNote => 'Notiz (optional)';

  @override
  String get subTrackerBulkReminderTitle => 'Sammelerinnerung';

  @override
  String get subTrackerByCurrency => 'By Currency';

  @override
  String get subTrackerCalendarEmpty => 'No renewals this month';

  @override
  String subTrackerCalendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get subTrackerCalendarNext => 'Nächster Monat';

  @override
  String get subTrackerCalendarPrev => 'Vorheriger Monat';

  @override
  String get subTrackerCalendarTitle => 'Verlängerungskalender';

  @override
  String get subTrackerCancel => 'Abonnement kündigen';

  @override
  String get subTrackerCancelBy => 'Kündigen bis';

  @override
  String get subTrackerCancelConfirmBody =>
      'Dadurch wird das Abonnement als gekündigt markiert. Du kannst es später reaktivieren.';

  @override
  String get subTrackerCancelConfirmCta => 'Abonnement kündigen';

  @override
  String subTrackerCancelConfirmTitleParam(String name) {
    return '„$name“ kündigen?';
  }

  @override
  String get subTrackerCancelledCount => 'Gekündigt';

  @override
  String get subTrackerCancelledSuccess => 'Abonnement gekündigt';

  @override
  String subTrackerCancelReminder(String date) {
    return 'Kündigen bis $date';
  }

  @override
  String get subTrackerCategory => 'Kategorie';

  @override
  String get subTrackerCategoryFitness => 'Fitness';

  @override
  String get subTrackerCategoryInsurance => 'Versicherung';

  @override
  String get subTrackerCategoryOther => 'Sonstiges';

  @override
  String get subTrackerCategorySoftware => 'Software';

  @override
  String get subTrackerCategoryStreaming => 'Streaming';

  @override
  String get subTrackerCategoryUtilities => 'Versorgung';

  @override
  String get subTrackerClearCustomDaysNote =>
      'Switching off custom cycle — change billing cycle too';

  @override
  String get subTrackerClearFilters => 'Filter zurücksetzen';

  @override
  String get subTrackerColumnAmount => 'Betrag';

  @override
  String get subTrackerColumnCategory => 'Kategorie';

  @override
  String get subTrackerColumnName => 'Name';

  @override
  String get subTrackerColumnNextBilling => 'Nächste Abrechnung';

  @override
  String get subTrackerColumns => 'Spalten';

  @override
  String get subTrackerColumnStatus => 'Status';

  @override
  String get subTrackerConfirmCancel =>
      'Are you sure you want to cancel this subscription?';

  @override
  String get subTrackerConfirmDelete =>
      'Möchtest du dieses Abonnement wirklich löschen?';

  @override
  String get subTrackerContract2yr => '2 Jahre';

  @override
  String get subTrackerContract3yr => '3 Jahre';

  @override
  String get subTrackerContractDuration => 'Vertragslaufzeit';

  @override
  String get subTrackerContractDurationOptional =>
      'Vertragslaufzeit (optional)';

  @override
  String get subTrackerContractsEndingHeader => 'Contracts Ending';

  @override
  String get subTrackerCreateTitle => 'Abonnement hinzufügen';

  @override
  String get subTrackerCurrency => 'Währung';

  @override
  String get subTrackerCurrencyAED => 'AED — VAE-Dirham';

  @override
  String get subTrackerCurrencyCNY => 'CNY — Chinesischer Yuan';

  @override
  String get subTrackerCurrencyEGP => 'EGP — Ägyptisches Pfund';

  @override
  String get subTrackerCurrencyEUR => 'EUR — Euro';

  @override
  String get subTrackerCurrencyGBP => 'GBP — Britisches Pfund';

  @override
  String get subTrackerCurrencyINR => 'INR — Indische Rupie';

  @override
  String get subTrackerCurrencyJPY => 'JPY — Japanischer Yen';

  @override
  String get subTrackerCurrencySAR => 'SAR — Saudi-Riyal';

  @override
  String get subTrackerCurrencyTRY => 'TRY — Türkische Lira';

  @override
  String get subTrackerCurrencyUSD => 'USD — US-Dollar';

  @override
  String get subTrackerCycleCustom => 'Benutzerdefiniert';

  @override
  String get subTrackerCycleMonthly => 'Monatlich';

  @override
  String get subTrackerCycleQuarterly => 'Vierteljährlich';

  @override
  String get subTrackerCycleWeekly => 'Wöchentlich';

  @override
  String get subTrackerCycleYearly => 'Jährlich';

  @override
  String get subTrackerDashboardTitle => 'Subscriptions';

  @override
  String get subTrackerDelete => 'Abonnement löschen';

  @override
  String subTrackerDeleteConfirmTitleParam(String name) {
    return '„$name“ löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get subTrackerDeletedSuccess => 'Abonnement gelöscht';

  @override
  String get subTrackerDeleteTooltip => 'Löschen';

  @override
  String get subTrackerDetailTitle => 'Subscription Details';

  @override
  String get subTrackerDismiss => 'Schließen';

  @override
  String get subTrackerDocumentNotes => 'Notizen';

  @override
  String subTrackerDocumentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dokumente',
      one: '1 Dokument',
    );
    return '$_temp0';
  }

  @override
  String get subTrackerDocumentsHeader => 'Dokumente';

  @override
  String get subTrackerDocumentTitle => 'Titel';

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
  String get subTrackerEditTitle => 'Abonnement bearbeiten';

  @override
  String get subTrackerEditTooltip => 'Bearbeiten';

  @override
  String get subTrackerEmptyBody =>
      'Track your recurring payments in one place.';

  @override
  String get subTrackerEmptyBodyFiltered => 'Try adjusting your filters.';

  @override
  String get subTrackerEmptyBodyList =>
      'Füge dein erstes Abonnement hinzu, um loszulegen.';

  @override
  String get subTrackerEmptyExpensesBody =>
      'Füge aktive Abonnements hinzu, um deinen Ausgabenverlauf anzuzeigen.';

  @override
  String get subTrackerEmptyExpensesTitle => 'Noch keine Ausgabendaten';

  @override
  String get subTrackerErrorDashboard =>
      'Could not load subscriptions. Pull to refresh.';

  @override
  String get subTrackerErrorDetail =>
      'Das Abonnement konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get subTrackerErrorExpenses =>
      'Die Ausgaben konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get subTrackerErrorInvalidNumber =>
      'Bitte geben Sie eine gültige Zahl ein';

  @override
  String get subTrackerErrorList =>
      'Die Abonnements konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get subTrackerErrorRequired => 'Pflichtfeld';

  @override
  String get subTrackerExpenses => 'Ausgaben';

  @override
  String get subTrackerExpensesTooltip => 'Expenses';

  @override
  String get subTrackerExportCsv => 'CSV exportieren';

  @override
  String get subTrackerExportFormat => 'Format';

  @override
  String get subTrackerExportJson => 'JSON exportieren';

  @override
  String get subTrackerExportPdf => 'Export PDF';

  @override
  String get subTrackerExportScope => 'Umfang';

  @override
  String get subTrackerExportScopeAll => 'Alle (unbegrenzt)';

  @override
  String get subTrackerExportScopeCurrent => 'Aktuelle Ansicht';

  @override
  String get subTrackerExportScopeSelected => 'Selected';

  @override
  String get subTrackerExportShare => 'Datei teilen';

  @override
  String get subTrackerExportTitle => 'Exportieren';

  @override
  String get subTrackerExportTooltip => 'Exportieren';

  @override
  String get subTrackerFilterActive => 'Aktiv';

  @override
  String get subTrackerFilterAll => 'Alle';

  @override
  String get subTrackerFilterByCategory => 'Nach Kategorie filtern';

  @override
  String get subTrackerFilterByStatus => 'Nach Status filtern';

  @override
  String get subTrackerFilterCancelled => 'Gekündigt';

  @override
  String get subTrackerFilterPaused => 'Pausiert';

  @override
  String get subTrackerFilterTooltip => 'Abonnements filtern';

  @override
  String get subTrackerGeneralInfo => 'Allgemeine Informationen';

  @override
  String get subTrackerImportCommit => 'Import ausführen';

  @override
  String get subTrackerImportFieldRow => 'Field';

  @override
  String get subTrackerImportFileTooLarge => 'Die Datei ist größer als 5 MB';

  @override
  String get subTrackerImportHeaderRow => 'CSV column';

  @override
  String get subTrackerImportPickFile => 'CSV-Datei auswählen';

  @override
  String get subTrackerImportPreview => 'Zuordnung prüfen';

  @override
  String subTrackerImportRowError(int row, String message) {
    return 'Row $row: $message';
  }

  @override
  String get subTrackerImportTitle => 'CSV importieren';

  @override
  String get subTrackerInsightsHeader => 'Insights';

  @override
  String get subTrackerInsightsLabel => 'Einblicke';

  @override
  String get subTrackerLastMonthsChart => 'Last 12 months';

  @override
  String get subTrackerLastMonthTotal => 'Last Month';

  @override
  String get subTrackerListTooltip => 'All subscriptions';

  @override
  String get subTrackerLoadingDetail => 'Abonnement wird geladen …';

  @override
  String get subTrackerLoadingExpenses => 'Ausgaben werden geladen …';

  @override
  String get subTrackerLoadingSubscriptions => 'Loading subscriptions...';

  @override
  String get subTrackerLogExpenseTooltip => 'Als Ausgabe erfassen';

  @override
  String get subTrackerModule => 'Abonnementverwaltung';

  @override
  String get subTrackerMonthlyExpensesHeader => 'Monthly Expenses';

  @override
  String get subTrackerMonthlyHistory => 'Monatlicher Verlauf';

  @override
  String get subTrackerMonthlyTotal => 'Monatssumme';

  @override
  String get subTrackerName => 'Name';

  @override
  String get subTrackerNameHint => 'e.g. Netflix';

  @override
  String get subTrackerNameLabel => 'Subscription name';

  @override
  String get subTrackerNextBilling => 'Nächstes Abrechnungsdatum';

  @override
  String get subTrackerNextPaymentLabel => 'Nächste Zahlung:';

  @override
  String get subTrackerNoMatchesBody => 'Passe die Suche oder die Filter an.';

  @override
  String get subTrackerNoMatchesTitle => 'Keine Abonnements gefunden';

  @override
  String get subTrackerNoResults => 'No matching subscriptions';

  @override
  String get subTrackerNoSubscriptions => 'Keine Abonnements gefunden.';

  @override
  String get subTrackerNotes => 'Notizen';

  @override
  String get subTrackerNotesOptional => 'Notizen (optional)';

  @override
  String get subTrackerNoUpcoming => 'No upcoming renewals';

  @override
  String get subTrackerOpenTooltip => 'Öffnen';

  @override
  String get subTrackerPause => 'Abonnement pausieren';

  @override
  String get subTrackerPauseCta => 'Abonnement pausieren';

  @override
  String get subTrackerPauseError =>
      'Das Abonnement konnte nicht pausiert werden. Versuche es erneut.';

  @override
  String get subTrackerPauseSubtitle =>
      'Während der Pause werden keine Abrechnungserinnerungen gesendet.';

  @override
  String get subTrackerPauseSuccess => 'Abonnement pausiert';

  @override
  String get subTrackerPauseUntil => 'Pause Until';

  @override
  String get subTrackerPauseUntilToggle => 'Bis zu einem Datum pausieren';

  @override
  String get subTrackerPaymentHealthHeader => 'Zahlungsstatus';

  @override
  String get subTrackerPaymentMethod => 'Zahlungsmethode';

  @override
  String get subTrackerPeriod1y => '1 Jahr';

  @override
  String get subTrackerPeriod2y => '2 Jahre';

  @override
  String get subTrackerPeriod6m => '6 Monate';

  @override
  String get subTrackerPerMonth => '/mo';

  @override
  String get subTrackerPerMonthFull => '/ Monat';

  @override
  String subTrackerPriceHistoryCurrency(String cycle, String currency) {
    return '$cycle • $currency';
  }

  @override
  String get subTrackerPriceHistoryHeader => 'Preisverlauf';

  @override
  String get subTrackerProvider => 'Anbieter';

  @override
  String get subTrackerProviderHint => 'z. B. Netflix GmbH';

  @override
  String get subTrackerProviderOptional => 'Provider (optional)';

  @override
  String get subTrackerReactivate => 'Reaktivieren';

  @override
  String get subTrackerReactivateButton => 'Reactivate Subscription';

  @override
  String get subTrackerReactivatedSuccess => 'Abonnement reaktiviert';

  @override
  String subTrackerRenewalAmount(String amount) {
    return '$amount / Monat';
  }

  @override
  String subTrackerRenewalInDays(int days) {
    return 'Verlängerung in $days Tagen';
  }

  @override
  String get subTrackerResume => 'Fortsetzen';

  @override
  String get subTrackerResumeButton => 'Resume Subscription';

  @override
  String get subTrackerResumeDate => 'Fortsetzen am';

  @override
  String get subTrackerResumedSuccess => 'Abonnement fortgesetzt';

  @override
  String get subTrackerSavedCreate => 'Abonnement hinzugefügt';

  @override
  String get subTrackerSavedEdit => 'Abonnement aktualisiert';

  @override
  String get subTrackerSavedViewsApply => 'Apply';

  @override
  String get subTrackerSavedViewsSaveAs => 'Save current as…';

  @override
  String get subTrackerSavedViewsTitle => 'Gespeicherte Ansichten';

  @override
  String get subTrackerSaveError =>
      'Das Abonnement konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get subTrackerSaveSubscription => 'Abonnement speichern';

  @override
  String get subTrackerSearchHint => 'Abonnements durchsuchen …';

  @override
  String get subTrackerSortAmount => 'Betrag';

  @override
  String get subTrackerSortBy => 'Sortieren nach';

  @override
  String get subTrackerSortName => 'Name';

  @override
  String get subTrackerSortNextBilling => 'Nächste Abrechnung';

  @override
  String get subTrackerSpendByCategory => 'Spend by Category';

  @override
  String get subTrackerStartedAt => 'Startdatum';

  @override
  String get subTrackerStatusActive => 'Aktiv';

  @override
  String get subTrackerStatusCancelled => 'Gekündigt';

  @override
  String get subTrackerStatusPaused => 'Pausiert';

  @override
  String get subTrackerSubscriptionsHeader => 'Abonnements';

  @override
  String get subTrackerTagAdd => 'Add tag';

  @override
  String get subTrackerTags => 'Tags';

  @override
  String get subTrackerUpcoming => 'Upcoming Renewals';

  @override
  String get subTrackerUrl => 'Website URL';

  @override
  String get subTrackerUrlInvalid =>
      'Die URL muss mit http:// oder https:// beginnen';

  @override
  String get subTrackerViewAll => 'View All';

  @override
  String get subTrackerViewMode => 'View Mode (DE)';

  @override
  String get subTrackerVisibilityHidden => 'Hidden';

  @override
  String get subTrackerVisibilityHome => 'Home';

  @override
  String get subTrackerVisibilityShared => 'Shared';

  @override
  String get subTrackerWidgetTitle => 'Abonnements';

  @override
  String get subTrackerYearlyTotal => 'Jahressumme';

  @override
  String get suppliesAddItem => 'Vorratsartikel hinzufügen';

  @override
  String get suppliesCategoriesTitle => 'Supplies Categories';

  @override
  String get suppliesItemsTitle => 'Supplies Items';

  @override
  String get suppliesModule => 'Vorräte';

  @override
  String get suppliesModuleDescription =>
      'Nicht verderbliche Verbrauchs- und Haushaltsartikel verwalten';

  @override
  String get suppliesRestockAction => 'Auffüllen';

  @override
  String get tabActivity => 'Aktivität';

  @override
  String get tabConditionHistory => 'Zustandsverlauf';

  @override
  String get tabDetails => 'Details';

  @override
  String get tabLending => 'Verleih';

  @override
  String get tabMaintenance => 'Wartung';

  @override
  String get tagsMenuDelete => 'Tag löschen';

  @override
  String get tagsMenuEdit => 'Tag bearbeiten';

  @override
  String tagsMoreActions(String name) {
    return 'Weitere Aktionen für $name';
  }

  @override
  String get tagsNewTag => 'Neuer Tag';

  @override
  String get templatesBadgeAuto => 'Auto';

  @override
  String get templatesBadgePaused => 'Pausiert';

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
  String get templatesCardScheduleDaily => 'Täglich';

  @override
  String templatesCardScheduleEveryN(int n) {
    return 'Alle $n Tage';
  }

  @override
  String get templatesCardScheduleMonthly => 'Monatlich';

  @override
  String templatesCardScheduleNext(String date) {
    return 'Nächste: $date';
  }

  @override
  String get templatesCardScheduleWeekly => 'Wöchentlich';

  @override
  String get templatesCardScheduleYearly => 'Jährlich';

  @override
  String get templatesCardTagsEmpty => 'Keine Tags';

  @override
  String get templatesClearFilters => 'Filter zurücksetzen';

  @override
  String get templatesCreateAction => 'Vorlage erstellen';

  @override
  String get templatesNewTemplate => 'Neue Vorlage';

  @override
  String get templatesUse => 'Verwenden';

  @override
  String get templatesCreatedSnackbar => 'Vorlage erstellt';

  @override
  String get templatesCreateError =>
      'Vorlage konnte nicht erstellt werden. Versuche es erneut.';

  @override
  String get templatesCreateItemAction => 'Gegenstand erstellen';

  @override
  String get templatesCreateItemError =>
      'Gegenstand konnte nicht aus der Vorlage erstellt werden. Versuche es erneut.';

  @override
  String get templatesCreateTitle => 'Vorlage erstellen';

  @override
  String get templatesDeleteAction => 'Vorlage löschen';

  @override
  String get templatesDeleteConfirmAction => 'Vorlage löschen';

  @override
  String templatesDeleteConfirmBody(String name) {
    return '„$name“ wird dauerhaft entfernt.';
  }

  @override
  String get templatesDeleteConfirmCancel => 'Vorlage behalten';

  @override
  String get templatesDeleteConfirmTitle => 'Vorlage löschen?';

  @override
  String get templatesDeletedSnackbar => 'Vorlage gelöscht';

  @override
  String get templatesDeleteError =>
      'Vorlage konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get templatesDuplicateAction => 'Vorlage duplizieren';

  @override
  String get templatesDuplicatedSnackbar => 'Vorlage dupliziert';

  @override
  String get templatesDuplicateError =>
      'Vorlage konnte nicht dupliziert werden. Versuche es erneut.';

  @override
  String get templatesEditAction => 'Vorlage bearbeiten';

  @override
  String get templatesEditTitle => 'Vorlage bearbeiten';

  @override
  String get templatesEmptyBody =>
      'Hier erscheinen deine Vorlagen. Erstelle eine, um Einstellungen für Gegenstände wiederzuverwenden.';

  @override
  String get templatesEmptyTitle => 'Keine Vorlagen';

  @override
  String get templatesExportAction => 'Exportieren';

  @override
  String templatesExportSnackbar(int count) {
    return '$count Vorlagen exportiert';
  }

  @override
  String get templatesFieldDescription => 'Beschreibung';

  @override
  String get templatesFieldName => 'Name der Vorlage';

  @override
  String get templatesFieldNameRequired => 'Name der Vorlage ist erforderlich.';

  @override
  String get templatesFilterAll => 'Alle';

  @override
  String get templatesFilterExpense => 'Ausgaben';

  @override
  String get templatesFilterIncome => 'Einnahmen';

  @override
  String get templatesFilterLabel => 'Filter';

  @override
  String get templatesFilterModifyBalance => 'Saldo anpassen';

  @override
  String get templatesFilterTransferIn => 'Eingehende Überweisung';

  @override
  String get templatesFilterTransferOut => 'Ausgehende Überweisung';

  @override
  String get templatesImportAction => 'Importieren';

  @override
  String get templatesImportFailed =>
      'Import fehlgeschlagen. JSON-Format prüfen.';

  @override
  String get templatesImportInvalidJson => 'Ungültige JSON-Datei.';

  @override
  String templatesImportSuccess(int imported, int failed) {
    return '$imported Vorlagen importiert, $failed fehlgeschlagen.';
  }

  @override
  String templatesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
    );
    return '$_temp0';
  }

  @override
  String get templatesItemCreatedSnackbar => 'Gegenstand aus Vorlage erstellt';

  @override
  String get templatesLoadError =>
      'Vorlagen konnten nicht geladen werden. Ziehe zum erneuten Versuchen nach unten.';

  @override
  String get templatesModule => 'Vorlagen';

  @override
  String get templatesNoMatchBody =>
      'Suche oder Filter anpassen, um weitere Vorlagen zu sehen.';

  @override
  String get templatesNoMatchTitle => 'Keine passenden Vorlagen';

  @override
  String get templatesSaveAction => 'Vorlage speichern';

  @override
  String get templatesSearchHint => 'Vorlagen suchen';

  @override
  String get templatesSortAmount => 'Betrag';

  @override
  String get templatesSortAsc => 'Aufsteigend';

  @override
  String get templatesSortDesc => 'Absteigend';

  @override
  String get templatesSortLabel => 'Sortieren';

  @override
  String get templatesSortName => 'Name';

  @override
  String get templatesSortNextRun => 'Nächste Ausführung';

  @override
  String get templatesSortTransactionType => 'Typ';

  @override
  String get templatesStatAutoExecute => 'Auto-Ausführung';

  @override
  String get templatesStatNormal => 'Normal';

  @override
  String get templatesStatPaused => 'Pausiert';

  @override
  String get templatesStatScheduled => 'Geplant';

  @override
  String get templatesStatTotal => 'Gesamt';

  @override
  String get templatesTabNormal => 'Normal';

  @override
  String get templatesTabScheduled => 'Geplant';

  @override
  String get templatesUpdatedSnackbar => 'Vorlage aktualisiert';

  @override
  String get templatesUpdateError =>
      'Vorlage konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get templatesFieldComment => 'Kommentar';

  @override
  String get templatesFieldTransactionType => 'Typ';

  @override
  String get templatesFieldAmount => 'Betrag';

  @override
  String get templatesFieldAmountRequired => 'Betrag ist erforderlich';

  @override
  String get templatesFieldAccount => 'Konto';

  @override
  String get templatesFieldCategory => 'Kategorie';

  @override
  String get templatesFieldRelatedAccount => 'Empfängerkonto';

  @override
  String get templatesFieldAutoExecute => 'Automatisch ausführen';

  @override
  String get templatesFieldIsActive => 'Aktiv';

  @override
  String get templatesFieldIsScheduled => 'Geplant';

  @override
  String get templatesFieldScheduleType => 'Zeitplantyp';

  @override
  String get templatesFieldInterval => 'Intervall';

  @override
  String get templatesFieldEveryNHelper => 'Alle N Tage wiederholen';

  @override
  String get templatesFieldDaysOfWeek => 'Wochentage';

  @override
  String get templatesFieldDayOfMonth => 'Tag des Monats';

  @override
  String get templatesFieldMonthAnchor => 'Monatsanker';

  @override
  String get templatesFieldDayAnchor => 'Tagesanker';

  @override
  String get templatesFieldTimezone => 'Zeitzone';

  @override
  String get templatesFieldStartDate => 'Startdatum (epoch ms)';

  @override
  String get templatesFieldEndDate => 'Enddatum (epoch ms)';

  @override
  String get templatesFieldOccurrenceCount => 'Anzahl Vorkommen';

  @override
  String get templatesFieldNextTime => 'Nächste Ausführung (epoch ms)';

  @override
  String get templatesFieldNextTimeRequired =>
      'Nächster Ausführungstermin ist erforderlich';

  @override
  String get templatesFieldTagsTitle => 'Tags';

  @override
  String get templatesFieldTypeIncome => 'Einnahme';

  @override
  String get templatesFieldTypeExpense => 'Ausgabe';

  @override
  String get templatesFieldTypeTransfer => 'Überweisung';

  @override
  String get templatesFieldTypeModifyBalance => 'Saldo anpassen';

  @override
  String get templatesFieldTypeDaily => 'Täglich';

  @override
  String get templatesFieldTypeWeekly => 'Wöchentlich';

  @override
  String get templatesFieldTypeMonthly => 'Monatlich';

  @override
  String get templatesFieldTypeYearly => 'Jährlich';

  @override
  String templatesFieldTypeEveryN(int n) {
    return 'Alle $n Tage';
  }

  @override
  String get templatesErrorAmountMissing => 'Betrag ist erforderlich';

  @override
  String get templatesErrorAmountNumeric => 'Betrag muss eine Zahl sein';

  @override
  String get templatesErrorAmountNegative => 'Betrag darf nicht negativ sein';

  @override
  String get templatesErrorTransferDest => 'Empfängerkonto ist erforderlich';

  @override
  String get templatesErrorTransferSame =>
      'Quell- und Empfängerkonto müssen unterschiedlich sein';

  @override
  String get templatesErrorInterval => 'Intervall muss eine positive Zahl sein';

  @override
  String get templatesFormPreview => 'Zeitplan-Vorschau';

  @override
  String get templatesWeekdayMon => 'Mo';

  @override
  String get templatesWeekdayTue => 'Di';

  @override
  String get templatesWeekdayWed => 'Mi';

  @override
  String get templatesWeekdayThu => 'Do';

  @override
  String get templatesWeekdayFri => 'Fr';

  @override
  String get templatesWeekdaySat => 'Sa';

  @override
  String get templatesWeekdaySun => 'So';

  @override
  String get templatesTagsUngrouped => 'Sonstige';

  @override
  String templatesTagsSelectedCount(int n) {
    return '$n ausgewählt';
  }

  @override
  String get termsOfServiceLabel => 'Terms of Service';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLabel => 'Design';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeSystem => 'System';

  @override
  String get threeDPrintingModule => '3D-Druck';

  @override
  String get toastModuleDisabled =>
      'Modul in Einstellungen → Module deaktiviert';

  @override
  String get toolsBackupExport => 'Export Backup';

  @override
  String get toolsBackupExportError => 'Backup export failed. Try again.';

  @override
  String get toolsBackupExportFailed => 'Backup-Export fehlgeschlagen.';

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
  String get toolsBackupImportSuccess => 'Backup importiert.';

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
  String get toolsContinue => 'Weiter';

  @override
  String get toolsCsvImportSuccess => 'Die CSV-Datei wurde importiert.';

  @override
  String get toolsDeselectAll => 'Auswahl aufheben';

  @override
  String get toolsExport => 'Exportieren';

  @override
  String get toolsImportFailed => 'Der Import ist fehlgeschlagen.';

  @override
  String get toolsImportStrategy => 'Importstrategie';

  @override
  String get toolsImportStrategyMerge => 'Zusammenführen';

  @override
  String get toolsImportStrategyReplace => 'Ersetzen';

  @override
  String get toolsImportStrategySkip => 'Überspringen';

  @override
  String get toolsOperationDone => 'Erledigt.';

  @override
  String get toolsOperationFailed => 'Vorgang fehlgeschlagen.';

  @override
  String get toolsSectionBackup => 'Backup';

  @override
  String get toolsSectionCsv => 'CSV Import / Export';

  @override
  String get toolsSectionDangerZone => 'Gefahrenbereich';

  @override
  String get toolsSectionUtilities => 'Hilfsprogramme';

  @override
  String get toolsSelectAll => 'Alle auswählen';

  @override
  String get toolsSelectModules => 'Module auswählen';

  @override
  String get toolsTile => 'Werkzeuge';

  @override
  String get toolsTitle => 'Tools';

  @override
  String get toolsUtilityCreateThumbnails => 'Vorschaubilder erstellen';

  @override
  String get toolsUtilityEnsureAssetIds => 'Inventarnummern vergeben';

  @override
  String get toolsUtilityError => 'Utility failed. Try again.';

  @override
  String get toolsUtilityRunning => 'Running…';

  @override
  String get toolsUtilitySetPrimaryPhotos => 'Hauptfotos festlegen';

  @override
  String get toolsUtilitySuccess => 'Utility completed.';

  @override
  String get toolsUtilityZeroDatetimes => 'Uhrzeiten zurücksetzen';

  @override
  String get toolsWipeBody =>
      'Löscht alle Gegenstände dieser Sammlung endgültig.';

  @override
  String get toolsWipeConfirm => 'Alle Gegenstände löschen';

  @override
  String get toolsWipeConfirmLabel => 'Zur Bestätigung DELETE eingeben';

  @override
  String get toolsWipeError => 'Wipe failed. Try again.';

  @override
  String get toolsWipeFailed => 'Leeren fehlgeschlagen.';

  @override
  String get toolsWipeInventory => 'Inventar geleert.';

  @override
  String get toolsWipeSuccess => 'Inventory wiped.';

  @override
  String get toolsWipeTitle => 'Inventar leeren';

  @override
  String get torchToggleSemanticOff => 'Taschenlampe ausschalten';

  @override
  String get torchToggleSemanticOn => 'Taschenlampe einschalten';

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
  String get trashDeleteForever => 'Endgültig löschen';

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
  String get trashEmpty => 'Der Papierkorb ist leer.';

  @override
  String get trashEmptyHint =>
      'Gelöschte Gegenstände erscheinen hier und können wiederhergestellt werden.';

  @override
  String get trashLoadError => 'Der Papierkorb konnte nicht geladen werden.';

  @override
  String get trashRestore => 'Wiederherstellen';

  @override
  String get trashRestoreAll => 'Alle wiederherstellen';

  @override
  String get trashRestoreAllConfirm => 'Alle wiederherstellen';

  @override
  String get trashRestoreAllConfirmBody =>
      'Alle Gegenstände im Papierkorb werden ins Inventar zurückgeholt.';

  @override
  String get trashRestoreAllConfirmTitle =>
      'Alle Gegenstände wiederherstellen?';

  @override
  String get trashRestoreError =>
      'Gegenstand konnte nicht wiederhergestellt werden. Versuch es erneut.';

  @override
  String get trashRestoreSuccess => 'Gegenstand wiederhergestellt.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Tage',
      one: 'Noch 1 Tag',
      zero: 'Letzter Tag',
    );
    return '$_temp0';
  }

  @override
  String get trashRetry => 'Erneut versuchen';

  @override
  String get trashTile => 'Papierkorb';

  @override
  String get trashTitle => 'Papierkorb';

  @override
  String get trashViewBin => 'View Trash';

  @override
  String get tryLoadingAgain => 'Erneut laden';

  @override
  String get twoFactorBackendError =>
      'Hoomi konnte diesen Code nicht bestätigen. Prüfe ihn und versuche es erneut.';

  @override
  String get twoFactorCodeLabel => 'Bestätigungscode';

  @override
  String get twoFactorCodeRequired => 'Bitte gib deinen Bestätigungscode ein';

  @override
  String get twoFactorLoading => 'Code wird geprüft …';

  @override
  String get twoFactorSubtitle =>
      'Gib den 6-stelligen Code aus deiner Authenticator-App ein.';

  @override
  String get twoFactorTitle => 'Zwei-Faktor-Bestätigung';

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
  String get updatedAt => 'Aktualisiert';

  @override
  String get updatePassword => 'Passwort aktualisieren';

  @override
  String get upgradeToUnlock => 'Upgrade zum Freischalten';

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
  String get utilitiesAddFirstReading => 'Ersten Zählerstand erfassen';

  @override
  String get utilitiesAddFirstContract => 'Ersten Vertrag hinzufügen';

  @override
  String get utilitiesOnboardingSkip => 'Vorerst überspringen';

  @override
  String get utilitiesViewList => 'Listenansicht';

  @override
  String get utilitiesViewGrid => 'Rasteransicht';

  @override
  String get utilitiesViewTable => 'Tabellenansicht';

  @override
  String get utilitiesDashboardSubtitle =>
      'Verbrauch, Kosten und verbundene Zähler im Blick behalten.';

  @override
  String get utilitiesGlassReading => 'Zählerstand';

  @override
  String utilitiesGlassAddReadingFor(String name) {
    return 'Zählerstand für $name erfassen';
  }

  @override
  String utilitiesGlassCostSoFar(String cost) {
    return 'Bisher etwa $cost';
  }

  @override
  String utilitiesGlassChangeLess(int percent, String period) {
    return '$percent % weniger als im $period';
  }

  @override
  String utilitiesGlassChangeMore(int percent, String period) {
    return '$percent % mehr als im $period';
  }

  @override
  String utilitiesGlassChangeSame(String period) {
    return 'Gleich wie im $period';
  }

  @override
  String get utilitiesGlassPreviousPeriod => 'vorherigen Zeitraum';

  @override
  String get utilitiesGlassUsedThisPeriod => 'Verbrauch in diesem Zeitraum';

  @override
  String get utilitiesGlassRecentMonths => 'Letzte Monate';

  @override
  String get utilitiesGlassReadingSheetTitle => 'Zählerstand erfassen';

  @override
  String get utilitiesGlassTakePhoto => 'Zähler fotografieren';

  @override
  String get utilitiesGlassOrType => 'Oder Zahl eingeben';

  @override
  String utilitiesGlassFoundInPhoto(String value) {
    return '$value im Foto erkannt';
  }

  @override
  String get utilitiesGlassViewAllReadings => 'Alle Zählerstände anzeigen';

  @override
  String get utilitiesGlassReadingSaved => 'Zählerstand gespeichert';

  @override
  String get utilitiesGlassYourContract => 'Ihr Vertrag';

  @override
  String utilitiesGlassPerUnit(String price, String unit) {
    return '$price pro $unit';
  }

  @override
  String get utilitiesContractSectionBasicDescription =>
      'Anbieter und Vertrag angeben.';

  @override
  String get utilitiesContractSectionBillingDescription =>
      'Festlegen, wie die Kosten berechnet werden.';

  @override
  String get utilitiesContractSectionDatesDescription =>
      'Abrechnungszeitraum und Vertragslaufzeit festlegen.';

  @override
  String get utilitiesContractSectionRatesDescription =>
      'Preise, Freimengen und Grundgebühren eingeben.';

  @override
  String get utilitiesContractSectionOtherDescription =>
      'Optionale Notizen zu diesem Vertrag hinzufügen.';

  @override
  String get utilitiesPaymentDeleteTitle => 'Diese Zahlung entfernen?';

  @override
  String get utilitiesPaymentDeleteBody =>
      'Diese manuelle Zahlung wird dauerhaft entfernt.';

  @override
  String get utilitiesPrepaymentDeleteTitle => 'Diese Anpassung entfernen?';

  @override
  String get utilitiesPrepaymentDeleteBody =>
      'Diese Abschlagsanpassung wird dauerhaft entfernt.';

  @override
  String get utilitiesContractCurrencyCodeHint => 'EUR';

  @override
  String utilitiesMetricSemantics(String label, String value) {
    return '$label: $value';
  }

  @override
  String get utilitiesMeterCreatedTitle => 'Zähler erstellt';

  @override
  String get utilitiesMeterCreatedBody =>
      'Erfassen Sie einen ersten Zählerstand oder fügen Sie einen Vertrag hinzu, um die Einrichtung fortzusetzen.';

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
      'Legt fest, ob sich dieser Vertrag nach Ablauf automatisch verlängert. Beispiel: Prüfen Sie, ob er automatisch um ein weiteres Jahr verlängert wird.';

  @override
  String get utilitiesContractBasePrice => 'Base price';

  @override
  String get utilitiesContractBasePriceDesc =>
      'Recurring base price for this contract.';

  @override
  String get utilitiesContractBasePriceHelp =>
      'Der feste Grundpreis pro Abrechnungszeitraum, unabhängig vom Verbrauch. Beispiel: 10 USD Grundpreis pro Monat.';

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
      'Die für die Abrechnung verwendete Währung. Beispiel: „USD“ oder „EUR“.';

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
  String get utilitiesContractFieldHelpTitle => 'Hilfe';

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
      'Die Verbrauchsmenge, die pro Abrechnungszeitraum bereits im Grundpreis enthalten ist. Beispiel: 1.000 kWh pro Jahr oder 100 kWh pro Monat.';

  @override
  String get utilitiesContractLoadError =>
      'Could not load contracts. Pull to refresh.';

  @override
  String get utilitiesContractNotes => 'Notes';

  @override
  String get utilitiesContractNotesHelp =>
      'Zusätzliche Informationen oder Erinnerungen zu diesem Vertrag. Beispiel: „Vor der Verlängerung beim Kundenservice nach einem Rabatt fragen“.';

  @override
  String get utilitiesContractNotesTooLong => 'Maximum 500 characters';

  @override
  String get utilitiesContractNumber => 'Contract number';

  @override
  String get utilitiesContractNumberHelp =>
      'Ihre Kunden- oder Vertragsnummer für diesen Versorgungsvertrag. Beispiel: „ACC-123456789“.';

  @override
  String get utilitiesContractNumberTooLong => 'Maximum 64 characters';

  @override
  String get utilitiesContractOverageRate => 'Overage rate';

  @override
  String get utilitiesContractOverageRateHelp =>
      'Der Preis pro Einheit, der erst nach Überschreiten der enthaltenen Menge gilt. Beispiel: 0,20 pro kWh nach den ersten 100 kWh.';

  @override
  String get utilitiesContractPeriodKind => 'Billing period';

  @override
  String get utilitiesContractPeriodKindHelp =>
      'Wie häufig die Abrechnung erfolgt. Beispiel: monatlich, vierteljährlich oder jährlich.';

  @override
  String get utilitiesContractPeriodKindRequired => 'Select a billing period';

  @override
  String get utilitiesContractPeriodStart => 'Period start';

  @override
  String get utilitiesContractPeriodStartHelp =>
      'Das Datum, an dem der Abrechnungszeitraum beginnt. Beispiel: Bei einer Abrechnung am 15. jedes Monats wählen Sie den 15.';

  @override
  String get utilitiesContractPeriodStartRequired =>
      'Select a period start date';

  @override
  String get utilitiesContractPrepayment => 'Prepayment';

  @override
  String get utilitiesContractPrepaymentCycle => 'Prepayment cycle';

  @override
  String get utilitiesContractPrepaymentCycleHelp =>
      'Wie häufig die Abschlagszahlung erfolgt. Beispiel: monatlich oder vierteljährlich.';

  @override
  String get utilitiesContractPrepaymentDesc =>
      'Installment amount (Abschlag) paid each cycle.';

  @override
  String get utilitiesContractPrepaymentHelp =>
      'Der geschätzte Betrag, den Sie pro Zeitraum im Voraus zahlen. Beispiel: 50 USD pro Monat.';

  @override
  String get utilitiesContractProvider => 'Provider';

  @override
  String get utilitiesContractProviderHelp =>
      'Der Name des Versorgungsunternehmens. Beispiel: „Stadtwerke“ oder „Vodafone“.';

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
  String get utilitiesContractSearchEmpty =>
      'Keine Verträge entsprechen Ihrer Suche';

  @override
  String get utilitiesContractSearchHint =>
      'Nach Anbieter oder Nummer suchen...';

  @override
  String get utilitiesContractSectionBasic => 'Grundinformationen';

  @override
  String get utilitiesContractSectionDates => 'Abrechnung und Laufzeit';

  @override
  String get utilitiesContractSectionOther => 'Weitere Angaben';

  @override
  String get utilitiesContractSectionRates => 'Preise und Freimengen';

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
      'Wie häufig die Grundgebühr berechnet wird. Beispiel: täglich oder monatlich.';

  @override
  String get utilitiesContractStandingChargeDesc =>
      'Recurring fixed fee charged by the provider.';

  @override
  String get utilitiesContractStandingChargeHelp =>
      'Eine feste Gebühr für die Bereitstellung des Anschlusses, unabhängig vom tatsächlichen Verbrauch. Beispiel: 0,50 pro Tag oder 15 pro Monat.';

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
      'Der Preis pro verbrauchter Einheit. Beispiel: 0,15 pro kWh.';

  @override
  String get utilitiesContractUpdatedSuccess => 'Contract updated';

  @override
  String get utilitiesContractValidFrom => 'Valid from';

  @override
  String get utilitiesContractValidFromFutureError => 'Cannot be in the future';

  @override
  String get utilitiesContractValidFromHelp =>
      'Das Datum, ab dem der Vertrag gilt. Beispiel: der Tag der Inbetriebnahme.';

  @override
  String get utilitiesContractValidFromRequired => 'Select a valid-from date';

  @override
  String get utilitiesContractValidUntil => 'Valid until';

  @override
  String get utilitiesContractValidUntilHelp =>
      'Das Datum, an dem der Vertrag endet. Beispiel: 31. Dezember 2026. Für eine unbefristete Laufzeit leer lassen.';

  @override
  String get utilitiesContractValidUntilInPastError =>
      'Cannot be earlier than valid from';

  @override
  String get utilitiesCostBreakdownBase => 'Grundpreis';

  @override
  String get utilitiesCostBreakdownOverage => 'Mehrverbrauch';

  @override
  String get utilitiesCostBreakdownStanding => 'Grundgebühr';

  @override
  String get utilitiesCostBreakdownTotal => 'Gesamt';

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
  String get utilitiesCreateAddAnother => 'Erstellen und weiteren hinzufügen';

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
  String get utilitiesNever => 'Nie';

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
  String get utilitiesReadingNotes => 'Notizen (optional)';

  @override
  String get utilitiesReadingNotesHint =>
      'Alles Wissenswerte zu diesem Zählerstand';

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
  String get utilitiesReadingScan => 'Zähler mit Kamera scannen';

  @override
  String get utilitiesReadingScanNone =>
      'Keine Zahl im Foto gefunden. Bitte Wert eintippen.';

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
  String get utilitiesTitle => 'Nebenkosten';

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
  String get utilitiesWidgetBreakdownTitle => 'Kostenaufschlüsselung';

  @override
  String get utilitiesWidgetFresh => 'Aktuell';

  @override
  String get utilitiesWidgetHealthTitle => 'Erfassungsstatus';

  @override
  String get utilitiesWidgetLastReading => 'Letzter Messwert';

  @override
  String get utilitiesWidgetNoData => 'Keine Daten';

  @override
  String get utilitiesWidgetSectionHeader => 'Versorger';

  @override
  String get utilitiesWidgetStale => 'Veraltet > 24h';

  @override
  String get utilitiesWidgetSummaryTitle => 'Mehrzähler-Übersicht';

  @override
  String get utilitiesWidgetTrendTitle => 'Verbrauchstrend';

  @override
  String get verifyCode => 'Verify Code';

  @override
  String get verifyLoginCode => 'Anmeldecode bestätigen';

  @override
  String get viewAllFoodItems => 'View all food items';

  @override
  String get wardrobeModule => 'Kleiderschrank';

  @override
  String get wardrobeHomeSubtitle =>
      'Behalte den Überblick, was du besitzt, trägst und verliehen hast.';

  @override
  String get wardrobeHomeStatusHeading => 'Kleiderschrank-Überblick';

  @override
  String get wardrobeHomeStatusBody =>
      'Das ist deine Kleiderschrank-Startseite. Nutze die Schnellaktionen und die Ziele unten zur Navigation — die vollständigen Artikel-, Outfit- und Kalenderfunktionen folgen in späteren Phasen.';

  @override
  String get wardrobeReadOnlyNotice =>
      'Du hast in dieser Gruppe nur Lesezugriff auf den Kleiderschrank. Bitte einen Besitzer um Bearbeitungsrechte.';

  @override
  String get wardrobeAddItemAction => 'Artikel hinzufügen';

  @override
  String get wardrobeEditItemTitle => 'Artikel bearbeiten';

  @override
  String get wardrobeItemDetailTitle => 'Artikel';

  @override
  String get wardrobeTodayAction => 'Heute';

  @override
  String get wardrobeLooksAction => 'Outfits';

  @override
  String get wardrobeLookDetailTitle => 'Outfit';

  @override
  String get wardrobeLookEditTitle => 'Outfit bearbeiten';

  @override
  String get wardrobeCalendarAction => 'Kalender';

  @override
  String get wardrobeLendingAction => 'Verleih';

  @override
  String get wardrobeReportsAction => 'Berichte';

  @override
  String get wardrobeDestinationsHeading => 'Kleiderschrank durchsuchen';

  @override
  String get wardrobeItemsDestinationLabel => 'Artikel';

  @override
  String get wardrobeItemsDestinationSubtitle =>
      'Füge deinen ersten Artikel hinzu — die vollständige Übersicht folgt in einer späteren Phase.';

  @override
  String get wardrobeLooksDestinationSubtitle =>
      'Plane Outfits aus deinen vorhandenen Artikeln.';

  @override
  String get wardrobeCalendarDestinationSubtitle =>
      'Sieh, was du dir für welchen Tag vorgenommen hast.';

  @override
  String get wardrobeLendingDestinationSubtitle =>
      'Behalte verliehene und geliehene Artikel im Blick.';

  @override
  String get wardrobeReportsDestinationSubtitle =>
      'Behalten, reparieren, verkaufen, spenden, ersetzen oder kaufen — auf einen Blick.';

  @override
  String wardrobeItemCountLabel(int count) {
    return '$count Artikel in deinem Kleiderschrank';
  }

  @override
  String wardrobeTodayWornCountLabel(int count) {
    return '$count heute getragen';
  }

  @override
  String get wardrobeDashboardLoadError =>
      'Kleiderschrank-Überblick konnte nicht geladen werden';

  @override
  String get wardrobeYourItemsHeading => 'Deine Artikel';

  @override
  String wardrobeUnknownLocationBannerTitle(int count) {
    return '$count Artikel brauchen einen Ort';
  }

  @override
  String get wardrobeUnknownLocationBannerBody =>
      'Einige deiner Artikel haben noch keinen Ort.';

  @override
  String get wardrobeUnknownLocationResolveAction => 'Klären';

  @override
  String get wardrobeItemsEmptyTitle => 'Noch keine Artikel';

  @override
  String get wardrobeItemsEmptyBody =>
      'Füge deinen ersten Artikel hinzu, um deinen Kleiderschrank zu erfassen.';

  @override
  String get wardrobeItemsFilteredEmptyTitle =>
      'Kein Artikel passt zu diesem Filter';

  @override
  String get wardrobeItemsFilteredEmptyBody =>
      'Versuche einen anderen Typfilter oder entferne ihn, um alles zu sehen.';

  @override
  String get wardrobeItemsLoadError =>
      'Deine Artikel konnten nicht geladen werden';

  @override
  String get wardrobeSearchLabel => 'Artikel suchen';

  @override
  String get wardrobeSearchHint => 'Suche nach Name, Typ oder Farbe';

  @override
  String get wardrobeSearchClearTooltip => 'Suche löschen';

  @override
  String get wardrobeSearchNoResultsTitle => 'Keine Treffer';

  @override
  String get wardrobeSearchNoResultsBody =>
      'Versuche einen anderen Suchbegriff.';

  @override
  String get wardrobeSearchLoadError => 'Suche fehlgeschlagen';

  @override
  String get wardrobeSearchLoadMore => 'Mehr laden';

  @override
  String get wardrobeFilterAllTypes => 'Alle Typen';

  @override
  String get wardrobeViewList => 'Liste';

  @override
  String get wardrobeViewGrid => 'Raster';

  @override
  String get wardrobeViewTable => 'Tabelle';

  @override
  String get wardrobeSavedViewsHeading => 'Gespeicherte Ansichten';

  @override
  String get wardrobeSavedViewSaveCurrentAction => 'Aktuelle Suche speichern';

  @override
  String get wardrobeSavedViewNameLabel => 'Name der Ansicht';

  @override
  String get wardrobeSavedViewNameRequired => 'Gib dieser Ansicht einen Namen';

  @override
  String get wardrobeSavedViewSaveSuccess => 'Ansicht gespeichert';

  @override
  String get wardrobeSavedViewSaveError =>
      'Diese Ansicht konnte nicht gespeichert werden';

  @override
  String get wardrobeSavedViewDeleteTitle => 'Gespeicherte Ansicht löschen?';

  @override
  String get wardrobeSavedViewDeleteBody =>
      'Dies entfernt die gespeicherte Ansicht. Es werden keine Artikel gelöscht.';

  @override
  String get wardrobeSavedViewDeleteSuccess => 'Gespeicherte Ansicht gelöscht';

  @override
  String get wardrobeSavedViewDeleteError =>
      'Diese Ansicht konnte nicht gelöscht werden';

  @override
  String get wardrobeSavedViewApplyError =>
      'Diese Ansicht konnte nicht geöffnet werden';

  @override
  String get wardrobeSavedViewClearTooltip =>
      'Diese gespeicherte Ansicht löschen';

  @override
  String get wardrobeSavedViewEmptyBody =>
      'Noch keine gespeicherten Ansichten. Speichere deine aktuelle Suche oder deinen Filter, um sie schnell wiederzufinden.';

  @override
  String get wardrobeSavedViewPinTooltip => 'Oben anheften';

  @override
  String get wardrobeSavedViewUnpinTooltip => 'Lösen';

  @override
  String get wardrobeSavedViewBuiltinBadge => 'Integriert';

  @override
  String get wardrobeSavedViewRenameTitle => 'Gespeicherte Ansicht umbenennen';

  @override
  String get wardrobeToolsMenuTooltip => 'Garderoben-Werkzeuge';

  @override
  String get wardrobeDeleteItemTitle => 'Diesen Artikel löschen?';

  @override
  String get wardrobeDeleteItemBody =>
      'Dies entfernt den Artikel aus deinem aktiven Kleiderschrank. Sein Verlauf bleibt erhalten.';

  @override
  String get wardrobeDeleteItemSuccess => 'Artikel gelöscht';

  @override
  String get wardrobeDeleteItemError =>
      'Dieser Artikel konnte nicht gelöscht werden';

  @override
  String get wardrobeBulkMoveAction => 'Verschieben';

  @override
  String get wardrobeBulkDeleteAction => 'Löschen';

  @override
  String wardrobeBulkMoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel verschieben',
      one: '1 Artikel verschieben',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel löschen?',
      one: '1 Artikel löschen?',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkActionSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel aktualisiert',
      one: '1 Artikel aktualisiert',
    );
    return '$_temp0';
  }

  @override
  String wardrobeBulkActionPartial(int applied, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      applied,
      locale: localeName,
      other: '$applied Artikel aktualisiert',
      one: '1 Artikel aktualisiert',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped übersprungen',
      one: '1 übersprungen',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get wardrobeBulkActionError =>
      'Diese Aktion konnte nicht abgeschlossen werden';

  @override
  String get wardrobeBulkUndoAction => 'Rückgängig';

  @override
  String get wardrobeBulkUndoSuccess => 'Rückgängig gemacht';

  @override
  String get wardrobeRefreshError =>
      'Dein Kleiderschrank konnte nicht aktualisiert werden';

  @override
  String get wardrobeTypeClothing => 'Kleidung';

  @override
  String get wardrobeTypeShoes => 'Schuhe';

  @override
  String get wardrobeTypeAccessory => 'Accessoire';

  @override
  String get wardrobeTypeWatch => 'Uhr';

  @override
  String get wardrobeTypeBag => 'Tasche';

  @override
  String get wardrobeTypeJewelry => 'Schmuck';

  @override
  String get wardrobeTypePerfume => 'Parfüm';

  @override
  String get wardrobeFormNameLabel => 'Name';

  @override
  String get wardrobeFormIdentitySectionBody =>
      'Erforderliche Angaben zur Identifikation dieses Artikels.';

  @override
  String get wardrobeFormNameRequired => 'Name ist erforderlich';

  @override
  String get wardrobeFormDescriptionLabel => 'Beschreibung';

  @override
  String get wardrobeFormTypeLabel => 'Typ';

  @override
  String get wardrobeFormTypeRequired => 'Wähle einen Typ';

  @override
  String get wardrobeFormAttributesSectionTitle => 'Merkmale';

  @override
  String get wardrobeFormAttributesSectionBody =>
      'Optionale Details zu diesem Artikel.';

  @override
  String get wardrobeFormCategoryLabel => 'Kategorie';

  @override
  String get wardrobeFormPrimaryColorLabel => 'Hauptfarbe';

  @override
  String get wardrobeFormSecondaryColorsLabel => 'Nebenfarben (kommagetrennt)';

  @override
  String get wardrobeFormPatternLabel => 'Muster';

  @override
  String get wardrobeFormMaterialsLabel => 'Materialien (kommagetrennt)';

  @override
  String get wardrobeFormSizeLabelLabel => 'Größe';

  @override
  String get wardrobeFormSizeSystemLabel => 'Größensystem';

  @override
  String get wardrobeFormFitLabel => 'Passform';

  @override
  String get wardrobeFormUsageFrequencyLabel => 'Nutzungshäufigkeit';

  @override
  String get wardrobeFormSeasonsLabel => 'Jahreszeiten (kommagetrennt)';

  @override
  String get wardrobeFormOccasionsLabel => 'Anlässe (kommagetrennt)';

  @override
  String get wardrobeFormStyleTagsLabel => 'Stil-Tags (kommagetrennt)';

  @override
  String get wardrobeFormPurchaseSectionTitle => 'Kauf & Garantie';

  @override
  String get wardrobeFormPurchaseSectionBody =>
      'Optional — ergänze dies, sobald du die Kaufdetails kennst.';

  @override
  String get wardrobeFormPurchaseDateLabel => 'Kaufdatum';

  @override
  String get wardrobeFormPriceLabel => 'Preis';

  @override
  String get wardrobeFormCurrencyLabel => 'Währung';

  @override
  String get wardrobeFormStoreLabel => 'Geschäft';

  @override
  String get wardrobeFormOrderNumberLabel => 'Bestellnummer';

  @override
  String get wardrobeFormReturnDeadlineLabel => 'Rückgabefrist';

  @override
  String get wardrobeFormWarrantyExpiresLabel => 'Garantie läuft ab';

  @override
  String get wardrobeFormDateNotSet => 'Nicht festgelegt';

  @override
  String get wardrobeFormClearDate => 'Datum löschen';

  @override
  String get wardrobeCreateTitle => 'Artikel hinzufügen';

  @override
  String get wardrobeCreateSubmit => 'Artikel hinzufügen';

  @override
  String get wardrobeSaveChanges => 'Änderungen speichern';

  @override
  String get wardrobeCreateSuccess => 'Artikel hinzugefügt';

  @override
  String get wardrobeCreateError =>
      'Dieser Artikel konnte nicht hinzugefügt werden';

  @override
  String get wardrobeUpdateSuccess => 'Artikel aktualisiert';

  @override
  String get wardrobeUpdateError =>
      'Änderungen konnten nicht gespeichert werden';

  @override
  String get wardrobeDetailLoading => 'Artikel wird geladen…';

  @override
  String get wardrobeDetailNotFoundTitle => 'Artikel nicht gefunden';

  @override
  String get wardrobeDetailNotFoundBody =>
      'Dieser Artikel wurde möglicherweise gelöscht oder ist nicht verfügbar.';

  @override
  String get wardrobeDetailForbiddenTitle =>
      'Du kannst diesen Artikel nicht ansehen';

  @override
  String get wardrobeDetailForbiddenBody =>
      'Du hast in dieser Gruppe keinen Zugriff auf diesen Artikel.';

  @override
  String get wardrobeDetailErrorTitle =>
      'Dieser Artikel konnte nicht geladen werden';

  @override
  String get wardrobeDetailGoBack => 'Zurück';

  @override
  String get wardrobeDetailEditTooltip => 'Artikel bearbeiten';

  @override
  String get wardrobeDetailDeleteTooltip => 'Artikel löschen';

  @override
  String get wardrobeDetailAttributesSection => 'Merkmale';

  @override
  String get wardrobeDetailPurchaseSection => 'Kauf';

  @override
  String get wardrobeDetailNoPurchase => 'Keine Kaufdetails erfasst';

  @override
  String get wardrobeDetailLocationSection => 'Ort';

  @override
  String get wardrobeDetailLocationUnplaced => 'Noch nicht platziert';

  @override
  String get wardrobeDetailLocationPlaceAction => 'Artikel platzieren';

  @override
  String get wardrobeDetailLocationMoveAction => 'Artikel verschieben';

  @override
  String get wardrobeDetailLocationNote => 'Notiz';

  @override
  String get wardrobeDetailPhotosSection => 'Fotos';

  @override
  String get wardrobeDetailPhotosAddAction => 'Foto hinzufügen';

  @override
  String get wardrobeDetailPhotoSourceCamera => 'Foto aufnehmen';

  @override
  String get wardrobeDetailPhotoSourceGallery => 'Aus Galerie wählen';

  @override
  String get wardrobeDetailPhotosEmpty => 'Noch keine Fotos';

  @override
  String get wardrobeDetailPhotosStorageNotice =>
      'Hochgeladene Fotos sind noch nicht ansehbar — das Backend in dieser Umgebung speichert keine Bilddateien.';

  @override
  String get wardrobeDetailPhotoCover => 'Titelbild';

  @override
  String get wardrobeDetailPhotoSetCover => 'Als Titelbild festlegen';

  @override
  String get wardrobeDetailPhotoDelete => 'Foto löschen';

  @override
  String get wardrobeDetailPhotoDeleteTitle => 'Dieses Foto löschen?';

  @override
  String get wardrobeDetailPhotoDeleteBody =>
      'Dies entfernt das Foto endgültig.';

  @override
  String get wardrobeDetailPhotoUploadSuccess => 'Foto hochgeladen';

  @override
  String get wardrobeDetailPhotoUploadError =>
      'Dieses Foto konnte nicht hochgeladen werden';

  @override
  String get wardrobeDetailPhotoUpdateError =>
      'Dieses Foto konnte nicht aktualisiert werden';

  @override
  String get wardrobeDetailPhotoDeleteSuccess => 'Foto gelöscht';

  @override
  String get wardrobeDetailPhotoDeleteError =>
      'Dieses Foto konnte nicht gelöscht werden';

  @override
  String get wardrobeDetailPhotoPrivateLabel => 'Privat';

  @override
  String get wardrobeDetailPhotoExportableLabel => 'Exportierbar';

  @override
  String get wardrobeDetailPhotoAiShareableLabel => 'Für KI freigegeben';

  @override
  String get wardrobeDetailPhotoTypeLabel => 'Fototyp';

  @override
  String get wardrobeDetailPhotoCutoutSave => 'Freisteller speichern';

  @override
  String get wardrobeDetailPhotoCutoutDiscard => 'Freisteller verwerfen';

  @override
  String get wardrobeDetailPhotoCutoutSaveError =>
      'Der Freisteller konnte nicht gespeichert werden';

  @override
  String get wardrobeDetailPhotoCutoutDiscardError =>
      'Der Freisteller konnte nicht verworfen werden';

  @override
  String get wardrobeDetailTimelineSection => 'Status & Verlauf';

  @override
  String get wardrobeDetailChangeStatusAction => 'Status ändern';

  @override
  String get wardrobeDetailStatusChangeSuccess => 'Status aktualisiert';

  @override
  String get wardrobeDetailStatusChangeError =>
      'Status konnte nicht aktualisiert werden';

  @override
  String get wardrobeDetailNoTimelineEvents => 'Noch kein Statusverlauf';

  @override
  String get wardrobeDetailWearSection => 'Tragen';

  @override
  String get wardrobeDetailLogWearAction => 'Tragen erfassen';

  @override
  String wardrobeDetailWearTodayCount(int count) {
    return '$count Mal heute';
  }

  @override
  String get wardrobeDetailWearLogSuccess => 'Tragen erfasst';

  @override
  String get wardrobeDetailWearLogIdempotent => 'Für heute bereits erfasst';

  @override
  String get wardrobeDetailWearLogError => 'Tragen konnte nicht erfasst werden';

  @override
  String get wardrobeDetailCostPerWearSection => 'Kosten pro Tragen';

  @override
  String get wardrobeDetailCostPerWearUnavailable => 'Noch nicht genug Daten';

  @override
  String get wardrobeDetailMoveSheetTitle => 'Artikel platzieren / verschieben';

  @override
  String get wardrobeDetailMoveLocationOption => 'Bestimmter Ort';

  @override
  String get wardrobeDetailMovePseudoNone => 'Kein bestimmter Ort';

  @override
  String get wardrobeDetailMovePseudoLaundry => 'Wäschekorb';

  @override
  String get wardrobeDetailMovePseudoLentOut => 'Verliehen';

  @override
  String get wardrobeDetailMovePseudoForSale => 'Zum Verkauf';

  @override
  String get wardrobeDetailMovePseudoDryCleaner => 'Reinigung';

  @override
  String get wardrobeDetailMovePseudoTailor => 'Schneiderei';

  @override
  String get wardrobeDetailMovePseudoInRepair => 'In Reparatur';

  @override
  String get wardrobeDetailMovePseudoArchived => 'Archiviert';

  @override
  String get wardrobeDetailMovePseudoOther => 'Sonstiges';

  @override
  String get wardrobeDetailMoveNoteLabel => 'Notiz';

  @override
  String get wardrobeDetailMoveNoteRequired =>
      'Füge für „Sonstiges“ eine kurze Notiz hinzu';

  @override
  String get wardrobeDetailMoveSubmit => 'Ort speichern';

  @override
  String get wardrobeDetailMoveSuccess => 'Ort aktualisiert';

  @override
  String get wardrobeDetailMoveError => 'Ort konnte nicht aktualisiert werden';

  @override
  String get wardrobeQueuedOffline =>
      'Keine Verbindung — gespeichert, wird automatisch synchronisiert';

  @override
  String get savedOfflineWillSync =>
      'Offline gespeichert — wird synchronisiert, sobald du wieder online bist';

  @override
  String get wardrobeDetailWearOccasionLabel => 'Anlass';

  @override
  String get wardrobeDetailWearNotesLabel => 'Notizen';

  @override
  String get wardrobeDetailWearRatingLabel => 'Bewertung (1-5)';

  @override
  String get wardrobeTodayEmptyTitle => 'Noch nichts erfasst';

  @override
  String get wardrobeTodayEmptyBody =>
      'Artikel, die du heute trägst, erscheinen hier.';

  @override
  String get wardrobeTodayLoadError =>
      'Der heutige Tragen-Verlauf konnte nicht geladen werden';

  @override
  String wardrobeTodayLastWorn(String date) {
    return 'Zuletzt getragen am $date';
  }

  @override
  String wardrobeTodayWornLifetimeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mal getragen',
      one: '1 Mal getragen',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTodayWearAction => 'Getragen';

  @override
  String get wardrobeTodayLaundryAction => 'In die Wäsche';

  @override
  String get wardrobeTodaySnapPhotoAction => 'Foto aufnehmen';

  @override
  String get wardrobeDetailCareSection => 'Pflege & Wartung';

  @override
  String get wardrobeDetailLendingSection => 'Verleih';

  @override
  String get wardrobeDetailRulesSection => 'Regeln für diesen Artikel';

  @override
  String get wardrobeCareInstructionsHeading => 'Pflegehinweise';

  @override
  String get wardrobeCareEditAction => 'Pflege bearbeiten';

  @override
  String get wardrobeCareSetUpAction => 'Pflege einrichten';

  @override
  String get wardrobeCareNotSetUp =>
      'Es sind noch keine Pflegehinweise hinterlegt';

  @override
  String get wardrobeCareSaveSuccess => 'Pflegehinweise gespeichert';

  @override
  String get wardrobeCareSaveError =>
      'Pflegehinweise konnten nicht gespeichert werden';

  @override
  String get wardrobeWashHistoryHeading => 'Waschverlauf';

  @override
  String get wardrobeWashLogAction => 'Waschgang protokollieren';

  @override
  String get wardrobeWashRequiresCareNotice =>
      'Richte zuerst Pflegehinweise ein, um einen Waschgang zu protokollieren';

  @override
  String get wardrobeWashHistoryEmpty => 'Noch kein Waschverlauf';

  @override
  String get wardrobeWashLogSuccess => 'Waschgang protokolliert';

  @override
  String get wardrobeWashLogError =>
      'Waschgang konnte nicht protokolliert werden';

  @override
  String get wardrobeWashNotesLabel => 'Notizen';

  @override
  String get wardrobeDamageNotesHeading => 'Schadensnotizen';

  @override
  String get wardrobeDamageLogAction => 'Schaden protokollieren';

  @override
  String get wardrobeDamageNotesEmpty => 'Noch keine Schadensnotizen';

  @override
  String get wardrobeDamageLogSuccess => 'Schadensnotiz hinzugefügt';

  @override
  String get wardrobeDamageLogError =>
      'Schadensnotiz konnte nicht hinzugefügt werden';

  @override
  String get wardrobeDamageNoteLabel => 'Was ist passiert?';

  @override
  String get wardrobeCareWashTempLabel => 'Waschtemperatur';

  @override
  String get wardrobeCareWashProcessLabel => 'Waschart';

  @override
  String get wardrobeCareBleachLabel => 'Bleichen';

  @override
  String get wardrobeCareDryLabel => 'Trocknen';

  @override
  String get wardrobeCareIronLabel => 'Bügeln';

  @override
  String get wardrobeCareProfessionalCareLabel => 'Professionelle Reinigung';

  @override
  String get wardrobeCareSearchTitle => 'Pflegesuche';

  @override
  String get wardrobeCareSearchAnyOption => 'Beliebig';

  @override
  String get wardrobeCareSearchSubmitAction => 'Suchen';

  @override
  String get wardrobeCareSearchLoadError => 'Pflegesuche fehlgeschlagen';

  @override
  String get wardrobeCareIntervalDaysLabel => 'Waschintervall (Tage)';

  @override
  String wardrobeCareIntervalDaysValue(int days) {
    return 'Alle $days Tage';
  }

  @override
  String get wardrobeCareLastWashedAtLabel => 'Zuletzt gewaschen';

  @override
  String get wardrobeCareTimesWashedLabel => 'Anzahl Wäschen';

  @override
  String get wardrobeCareNextReminderAtLabel => 'Nächste Wascherinnerung';

  @override
  String get wardrobeCareNoDetails => 'Keine Pflegeangaben hinterlegt';

  @override
  String get wardrobeCareNoChange => 'Keine Änderung';

  @override
  String get wardrobeLendingNotLentOut => 'Derzeit nicht verliehen';

  @override
  String get wardrobeLendOutAction => 'Verleihen';

  @override
  String get wardrobeLendingDueBackLabel => 'Rückgabe fällig';

  @override
  String get wardrobeLendingConditionBeforeLabel => 'Zustand vorher';

  @override
  String get wardrobeLendingNotesLabel => 'Notizen';

  @override
  String get wardrobeLendingOverdueBadge => 'Überfällig';

  @override
  String get wardrobeLendingLentOutBadge => 'Verliehen';

  @override
  String get wardrobeLendReturnAction => 'Als zurückgegeben markieren';

  @override
  String get wardrobeLendOutSuccess => 'Artikel als verliehen markiert';

  @override
  String get wardrobeLendOutError => 'Ausleihe konnte nicht erfasst werden';

  @override
  String get wardrobeLendReturnSuccess => 'Als zurückgegeben markiert';

  @override
  String get wardrobeLendReturnError =>
      'Konnte nicht als zurückgegeben markiert werden';

  @override
  String get wardrobeLendingContactLabel => 'Kontakt';

  @override
  String wardrobeLendingLentToValue(String contact) {
    return 'Verliehen an $contact';
  }

  @override
  String get wardrobeLendingDueBackRequired => 'Rückgabedatum auswählen';

  @override
  String get wardrobeLendingConditionAfterLabel => 'Zustand nachher';

  @override
  String wardrobeItemRuleChipLabel(String kind) {
    return 'Regel: $kind';
  }

  @override
  String get wardrobeLendingLoadError =>
      'Verleih & Ausleihen konnten nicht geladen werden';

  @override
  String get wardrobeLendingEmptyTitle => 'Nichts verliehen oder geliehen';

  @override
  String get wardrobeLendingEmptyBody =>
      'Artikel, die du verleihst oder ausleihst, erscheinen hier.';

  @override
  String get wardrobeLendingOutHeading => 'Verliehen';

  @override
  String get wardrobeBorrowingHeading => 'Ausgeliehen';

  @override
  String get wardrobeBorrowingCreateAction => 'Ausgeliehenen Artikel erfassen';

  @override
  String get wardrobeBorrowingCreateSuccess => 'Ausleihe erfasst';

  @override
  String get wardrobeBorrowingCreateError =>
      'Ausleihe konnte nicht erfasst werden';

  @override
  String wardrobeLendingOverdueSince(String date) {
    return 'Überfällig seit $date';
  }

  @override
  String wardrobeLendingDueOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String wardrobeLendingConditionBeforeValue(String condition) {
    return 'Zustand vorher: $condition';
  }

  @override
  String wardrobeBorrowingFromLabel(String lender) {
    return 'Von $lender';
  }

  @override
  String get wardrobeBorrowingLenderNameLabel => 'Name des Verleihers';

  @override
  String get wardrobeBorrowingDescriptionLabel => 'Beschreibung';

  @override
  String get wardrobeLooksLoadError => 'Looks konnten nicht geladen werden';

  @override
  String get wardrobeLooksEmptyTitle => 'Noch keine Looks';

  @override
  String get wardrobeLooksEmptyBody =>
      'Stelle ein Outfit aus deinen Artikeln zusammen.';

  @override
  String get wardrobeLookCreateAction => 'Neuer Look';

  @override
  String get wardrobeLookCreateSuccess => 'Look erstellt';

  @override
  String get wardrobeLookCreateError => 'Look konnte nicht erstellt werden';

  @override
  String get wardrobeLookDeleteTitle => 'Diesen Look löschen?';

  @override
  String get wardrobeLookDeleteBody => 'Dies entfernt den Look dauerhaft.';

  @override
  String get wardrobeLookDeleteSuccess => 'Look gelöscht';

  @override
  String get wardrobeLookDeleteError => 'Look konnte nicht gelöscht werden';

  @override
  String get wardrobeLookDeleteAction => 'Look löschen';

  @override
  String get wardrobeLookCloneAction => 'Look duplizieren';

  @override
  String get wardrobeLookCloneSuccess => 'Look dupliziert';

  @override
  String get wardrobeLookCloneError => 'Look konnte nicht dupliziert werden';

  @override
  String get wardrobeLookUnnamed => 'Unbenannter Look';

  @override
  String get wardrobeRulesAction => 'Regeln';

  @override
  String get wardrobeLookDetailLoadError => 'Look konnte nicht geladen werden';

  @override
  String get wardrobeLookDetailWearToday => 'Heute tragen';

  @override
  String get wardrobeLookDetailPlanSection => 'Für einen Tag planen';

  @override
  String wardrobeLookDetailPlannedFor(String day) {
    return 'Geplant für $day';
  }

  @override
  String get wardrobeLookDetailPackForTrip => 'Für eine Reise packen';

  @override
  String get wardrobeLookItemsHeading => 'Artikel in diesem Look';

  @override
  String get wardrobeLookItemsEmptyTitle => 'Noch keine Artikel';

  @override
  String get wardrobeLookItemsEmptyBody =>
      'Füge diesem Look einen deiner Artikel hinzu.';

  @override
  String get wardrobeLookItemAddAction => 'Artikel hinzufügen';

  @override
  String get wardrobeLookItemAddSuccess => 'Artikel hinzugefügt';

  @override
  String get wardrobeLookItemAddError =>
      'Artikel konnte nicht hinzugefügt werden';

  @override
  String get wardrobeLookItemSwapAction => 'Artikel austauschen';

  @override
  String get wardrobeLookItemSwapSuccess => 'Artikel ausgetauscht';

  @override
  String get wardrobeLookItemSwapError =>
      'Artikel konnte nicht ausgetauscht werden';

  @override
  String get wardrobeLookItemRemoveAction => 'Artikel entfernen';

  @override
  String get wardrobeLookItemRemoveSuccess => 'Artikel entfernt';

  @override
  String get wardrobeLookItemRemoveError =>
      'Artikel konnte nicht entfernt werden';

  @override
  String get wardrobeLookItemUnavailableNotice =>
      'Nicht mehr verfügbar — Austausch erwägen';

  @override
  String get wardrobeLookSaveSuccess => 'Look gespeichert';

  @override
  String get wardrobeLookSaveError => 'Look konnte nicht gespeichert werden';

  @override
  String get wardrobeLookBlockedTitle => 'Durch eine Outfit-Regel blockiert';

  @override
  String get wardrobeLookNameLabel => 'Name';

  @override
  String get wardrobeLookOccasionLabel => 'Anlass';

  @override
  String get wardrobeLookSeasonLabel => 'Saison';

  @override
  String get wardrobeLookWeatherLabel => 'Wetter';

  @override
  String get wardrobeLookDressCodeLabel => 'Dresscode';

  @override
  String get wardrobeLookNotesLabel => 'Notizen';

  @override
  String get wardrobeLookRatingLabel => 'Bewertung';

  @override
  String get wardrobeLookItemPickerTitle => 'Artikel auswählen';

  @override
  String get wardrobeLookItemPickerEmpty => 'Keine weiteren Artikel verfügbar';

  @override
  String get wardrobeLookItemRoleLabel => 'Rolle';

  @override
  String get wardrobeLookItemSlotLabel => 'Bereich';

  @override
  String get wardrobeRulesLoadError => 'Regeln konnten nicht geladen werden';

  @override
  String get wardrobeRulesEmptyTitle => 'Noch keine Regeln';

  @override
  String get wardrobeRulesEmptyBody =>
      'Regeln halten unpassende Kombinationen aus deinen Looks fern.';

  @override
  String get wardrobeRuleCreateAction => 'Neue Regel';

  @override
  String get wardrobeRuleEditAction => 'Regel bearbeiten';

  @override
  String get wardrobeRuleSaveSuccess => 'Regel gespeichert';

  @override
  String get wardrobeRuleSaveError => 'Regel konnte nicht gespeichert werden';

  @override
  String get wardrobeRuleDeleteTitle => 'Diese Regel löschen?';

  @override
  String get wardrobeRuleDeleteBody => 'Dies entfernt die Regel dauerhaft.';

  @override
  String get wardrobeRuleDeleteAction => 'Regel löschen';

  @override
  String get wardrobeRuleDeleteSuccess => 'Regel gelöscht';

  @override
  String get wardrobeRuleDeleteError => 'Regel konnte nicht gelöscht werden';

  @override
  String wardrobeRuleSummary(String kind, String subject, String target) {
    return '$kind: $subject vs. $target';
  }

  @override
  String get wardrobeRuleDisabledBadge => 'Deaktiviert';

  @override
  String get wardrobeRuleKindLabel => 'Regeltyp';

  @override
  String get wardrobeRuleSubjectKindLabel => 'Betreff-Typ';

  @override
  String get wardrobeRuleSubjectValueLabel => 'Betreff-Wert';

  @override
  String get wardrobeRuleTargetKindLabel => 'Ziel-Typ';

  @override
  String get wardrobeRuleTargetValueLabel => 'Ziel-Wert';

  @override
  String get wardrobeRuleSeverityLabel => 'Schweregrad';

  @override
  String get wardrobeRuleReasonLabel => 'Grund';

  @override
  String get wardrobeRuleEnabledLabel => 'Aktiviert';

  @override
  String get wardrobeCalendarLoadError =>
      'Kalender konnte nicht geladen werden';

  @override
  String get wardrobeCalendarPreviousMonth => 'Vorheriger Monat';

  @override
  String get wardrobeCalendarNextMonth => 'Nächster Monat';

  @override
  String get wardrobeCalendarLegendPlanned => 'Geplant';

  @override
  String get wardrobeCalendarLegendWorn => 'Getragen';

  @override
  String get wardrobeCalendarPlansHeading => 'Pläne';

  @override
  String get wardrobeCalendarAddPlanAction => 'Plan hinzufügen';

  @override
  String get wardrobeCalendarNoPlans => 'Für diesen Tag ist kein Look geplant';

  @override
  String get wardrobeCalendarActualsHeading => 'Was tatsächlich getragen wurde';

  @override
  String get wardrobeCalendarNoActuals =>
      'An diesem Tag wurde nichts als getragen protokolliert';

  @override
  String get wardrobeCalendarPlanEditAction => 'Plan bearbeiten';

  @override
  String get wardrobeCalendarPlanDeleteAction => 'Plan stornieren';

  @override
  String get wardrobeCalendarPlanDeleteTitle => 'Diesen Plan stornieren?';

  @override
  String get wardrobeCalendarPlanDeleteBody =>
      'Dies entfernt den geplanten Look für diesen Tag dauerhaft.';

  @override
  String get wardrobeCalendarPlanDeleteSuccess => 'Plan storniert';

  @override
  String get wardrobeCalendarPlanDeleteError =>
      'Plan konnte nicht storniert werden';

  @override
  String get wardrobeCalendarPlanSaveSuccess => 'Plan gespeichert';

  @override
  String get wardrobeCalendarPlanSaveError =>
      'Plan konnte nicht gespeichert werden';

  @override
  String get wardrobeCalendarPlanLookLabel => 'Look';

  @override
  String get wardrobeCalendarPlanNoteLabel => 'Notiz';

  @override
  String get wardrobeCalendarPlanStateMatched => 'Übereinstimmend';

  @override
  String get wardrobeCalendarPlanStateDifferent => 'Abweichend';

  @override
  String get wardrobeCalendarPlanStateNotLogged => 'Nicht protokolliert';

  @override
  String get wardrobeReportVerbKeep => 'Behalten';

  @override
  String get wardrobeReportVerbRepair => 'Reparieren';

  @override
  String get wardrobeReportVerbSell => 'Verkaufen';

  @override
  String get wardrobeReportVerbDonate => 'Spenden';

  @override
  String get wardrobeReportVerbReplace => 'Ersetzen';

  @override
  String get wardrobeReportVerbBuy => 'Kaufen';

  @override
  String get wardrobeReportsLoadError => 'Bericht konnte nicht geladen werden';

  @override
  String get wardrobeReportsEmptyTitle => 'Nichts anzuzeigen';

  @override
  String get wardrobeReportsEmptyBody =>
      'Derzeit passt kein Artikel zu diesem Bericht.';

  @override
  String get wardrobeReportsCoverageWornAtLeastOnce =>
      'Mindestens einmal getragen';

  @override
  String get wardrobeReportsCoverageNeverWorn => 'Nie getragen';

  @override
  String get wardrobeReportsCoverageWearsLast30Days =>
      'Getragen in den letzten 30 Tagen';

  @override
  String get wardrobeReportsCoverageLoggedFraction => 'Protokolliert';

  @override
  String get wardrobeReportsNeverWorn => 'Nie getragen';

  @override
  String wardrobeReportsCostPerWearValue(String amount) {
    return '$amount pro Tragen';
  }

  @override
  String get wardrobeImportTitle => 'Importieren';

  @override
  String get wardrobeImportSourcePickerHint =>
      'Wähle, wie Artikeldetails übernommen werden sollen.';

  @override
  String get wardrobeImportSourcePaste => 'Text einfügen';

  @override
  String get wardrobeImportSourceBarcode => 'Barcode';

  @override
  String get wardrobeImportSourceUrl => 'Produktlink';

  @override
  String get wardrobeImportPasteLabel => 'Text';

  @override
  String get wardrobeImportPasteHint =>
      'Füge eine Angebotsbeschreibung oder einen beliebigen Text zu diesem Artikel ein';

  @override
  String get wardrobeImportUrlLabel => 'Produkt-URL';

  @override
  String get wardrobeImportUrlHint => 'https://…';

  @override
  String get wardrobeImportBarcodeLabel => 'Barcode / EAN';

  @override
  String get wardrobeImportScanBarcode => 'Barcode scannen';

  @override
  String get wardrobeImportChangeSource => 'Quelle ändern';

  @override
  String get wardrobeImportStageAction => 'Weiter';

  @override
  String get wardrobeImportApplyAction => 'Artikel hinzufügen';

  @override
  String get wardrobeImportDiscardAction => 'Verwerfen';

  @override
  String get wardrobeImportTryAgain => 'Erneut versuchen';

  @override
  String get wardrobeImportNoSourcesAvailable =>
      'Derzeit sind keine Importquellen verfügbar.';

  @override
  String get wardrobeImportNothingStaged =>
      'Es wurden keine verwendbaren Felder gefunden.';

  @override
  String get wardrobeImportStageError =>
      'Das konnte nicht verarbeitet werden — bitte prüfen und erneut versuchen.';

  @override
  String get wardrobeImportApplyError =>
      'Der Artikel konnte nicht hinzugefügt werden. Bitte erneut versuchen.';

  @override
  String get wardrobeImportUrlSparseWarning =>
      'Auf dieser Seite wurden nur wenige Felder gefunden — bitte sorgfältig prüfen.';

  @override
  String get wardrobeImportUrlOutcomeBlocked =>
      'Diese Seite hat die Anfrage blockiert. Füge die Details stattdessen per Text ein.';

  @override
  String get wardrobeImportUrlOutcomeUnreachable =>
      'Diese Seite war nicht erreichbar. Prüfe den Link und versuche es erneut.';

  @override
  String get wardrobeImportUrlOutcomeNotHtml =>
      'Dieser Link führt nicht zu einer Webseite.';

  @override
  String get wardrobeImportUrlOutcomeTooLarge =>
      'Diese Seite ist zu groß, um sie zu lesen.';

  @override
  String get wardrobeImportUrlOutcomeRejectedTarget =>
      'Dieser Link ist nicht zulässig.';

  @override
  String get wardrobeImportSourceSpreadsheet => 'Tabelle';

  @override
  String get wardrobeImportSpreadsheetTooLarge =>
      'Diese Datei ist zu groß (max. 10 MB).';

  @override
  String get wardrobeImportSpreadsheetHasHeader =>
      'Erste Zeile ist eine Kopfzeile';

  @override
  String get wardrobeImportSpreadsheetSkipColumn => 'Diese Spalte überspringen';

  @override
  String get wardrobeImportSpreadsheetDoneAction => 'Fertig';

  @override
  String wardrobeImportSpreadsheetResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel importiert',
      one: '1 Artikel importiert',
    );
    return '$_temp0';
  }

  @override
  String wardrobeImportSpreadsheetResultErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen hatten ein Problem',
      one: '1 Zeile hatte ein Problem',
    );
    return '$_temp0';
  }

  @override
  String wardrobeImportSpreadsheetRowError(int row, String column) {
    return 'Zeile $row, Spalte $column';
  }

  @override
  String get wardrobeExportCsvAction => 'CSV exportieren';

  @override
  String get wardrobeExportCsvError =>
      'Export fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get wardrobeShareAction => 'Teilen';

  @override
  String get wardrobeSharesTitle => 'Geteilte Links';

  @override
  String get wardrobeSharesEmpty => 'Noch keine geteilten Links.';

  @override
  String get wardrobeSharesLoadError =>
      'Geteilte Links konnten nicht geladen werden.';

  @override
  String wardrobeShareCreateTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel teilen',
      one: '1 Artikel teilen',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeShareRecipientLabel => 'Für wen ist das?';

  @override
  String get wardrobeShareNoExpiry => 'Kein Ablaufdatum';

  @override
  String get wardrobeShareShowDateAdded => 'Hinzufügedatum anzeigen';

  @override
  String get wardrobeShareCreateAction => 'Link erstellen';

  @override
  String get wardrobeShareCreateError =>
      'Der Link konnte nicht erstellt werden. Bitte erneut versuchen.';

  @override
  String get wardrobeShareStatusActive => 'Aktiv';

  @override
  String get wardrobeShareStatusExpired => 'Abgelaufen';

  @override
  String get wardrobeShareStatusRevoked => 'Widerrufen';

  @override
  String get wardrobeShareRevokeAction => 'Widerrufen';

  @override
  String get wardrobeShareRevokeConfirmTitle => 'Diesen Link widerrufen?';

  @override
  String wardrobeShareRevokeConfirmBody(String label) {
    return '„$label“ kann diese Artikel dann nicht mehr ansehen.';
  }

  @override
  String get wardrobeSharedViewerTitle => 'Geteilte Garderobe';

  @override
  String get wardrobeSharedViewerEmpty =>
      'Diese Freigabe enthält keine Artikel.';

  @override
  String get wardrobeSharedViewerExpiredTitle =>
      'Dieser Link ist nicht mehr verfügbar';

  @override
  String get wardrobeSharedViewerExpiredBody =>
      'Er wurde widerrufen oder ist abgelaufen.';

  @override
  String get wardrobeSharedViewerNotFoundTitle => 'Link nicht gefunden';

  @override
  String get wardrobeSharedViewerNotFoundBody =>
      'Prüfe, ob du den vollständigen Link hast.';

  @override
  String get wardrobeSharedViewerLoadError =>
      'Diese geteilte Garderobe konnte nicht geladen werden.';

  @override
  String wardrobeSharedViewerAddedOn(String date) {
    return 'Hinzugefügt am $date';
  }

  @override
  String get wardrobeAiTitle => 'KI';

  @override
  String get wardrobeAiSettingsTitle => 'KI-Einstellungen';

  @override
  String get wardrobeAiSettingsLoadError =>
      'KI-Einstellungen konnten nicht geladen werden';

  @override
  String get wardrobeAiCredentialStorageUnavailable =>
      'Auf diesem Server ist kein sicherer Anmeldedatenspeicher eingerichtet — das API-Schlüsselfeld ist deaktiviert, bis eine Administratorin das einrichtet.';

  @override
  String get wardrobeAiSettingsBaseUrl => 'Basis-URL des Anbieters';

  @override
  String get wardrobeAiSettingsModel => 'Modell';

  @override
  String get wardrobeAiSettingsTimeout => 'Zeitlimit (Sekunden)';

  @override
  String get wardrobeAiSettingsApiKey => 'API-Schlüssel';

  @override
  String get wardrobeAiSettingsApiKeyConfigured =>
      'API-Schlüssel (eingerichtet)';

  @override
  String get wardrobeAiSettingsClearApiKey => 'API-Schlüssel löschen';

  @override
  String get wardrobeAiSettingsProviderEnabled => 'Anbieter aktiviert';

  @override
  String get wardrobeAiSettingsGenerativeEnabled => 'Vorschläge aktiviert';

  @override
  String get wardrobeAiSettingsPerceptionEnabled => 'Foto-Vorschläge aktiviert';

  @override
  String get wardrobeAiSettingsTestConnection => 'Verbindung testen';

  @override
  String get wardrobeAiSettingsSave => 'Speichern';

  @override
  String get wardrobeAiSettingsSaveSuccess => 'KI-Einstellungen gespeichert';

  @override
  String get wardrobeAiSettingsSaveError =>
      'KI-Einstellungen konnten nicht gespeichert werden';

  @override
  String get wardrobeAiSettingsTimeoutInvalid =>
      'Zeitlimit muss zwischen 5 und 600 Sekunden liegen';

  @override
  String get wardrobeAiLastCheckReady => 'Letzte Prüfung: bereit';

  @override
  String get wardrobeAiLastCheckNever => 'Verbindung nie getestet';

  @override
  String wardrobeAiLastCheckError(String code) {
    return 'Letzte Prüfung fehlgeschlagen: $code';
  }

  @override
  String get wardrobeAiTestReady => 'Verbindung bereit';

  @override
  String wardrobeAiTestError(String code) {
    return 'Verbindung fehlgeschlagen: $code';
  }

  @override
  String get wardrobeAiConsentTitle => 'An KI-Anbieter senden?';

  @override
  String wardrobeAiConsentProvider(String provider) {
    return 'Dies wird an $provider gesendet.';
  }

  @override
  String get wardrobeAiConsentSend => 'Senden';

  @override
  String get wardrobeAiConsentSuggestionItems =>
      'Artikelnamen, -typen, -attribute und Kaufdetails deiner Garderobe';

  @override
  String get wardrobeAiConsentSuggestionMeasurementsWithheld =>
      'Maße werden immer zurückgehalten';

  @override
  String get wardrobeAiTabSuggestions => 'Vorschläge';

  @override
  String get wardrobeAiTabProposals => 'Foto-Vorschläge';

  @override
  String get wardrobeAiAuditAction => 'Prüfprotokoll';

  @override
  String get wardrobeAiUnavailable =>
      'KI-Verfügbarkeit konnte nicht geprüft werden';

  @override
  String get wardrobeAiNotConfiguredTitle => 'KI ist noch nicht eingerichtet';

  @override
  String get wardrobeAiNotConfiguredBody =>
      'Eine Eigentümerin muss einen KI-Anbieter einrichten, bevor Vorschläge oder Foto-Vorschläge verfügbar sind.';

  @override
  String get wardrobeAiOpenSettings => 'KI-Einstellungen öffnen';

  @override
  String get wardrobeAiSuggestionRequested => 'Vorschlag angefragt';

  @override
  String get wardrobeAiSuggestionDisabledByHost =>
      'Vorschläge sind auf diesem Server deaktiviert';

  @override
  String get wardrobeAiSuggestionAlreadyRequested =>
      'Dieser Vorschlag wurde bereits angefragt';

  @override
  String get wardrobeAiSuggestionCreateError =>
      'Vorschlag konnte nicht angefragt werden';

  @override
  String get wardrobeAiNewSuggestionTitle => 'Neuer Vorschlag';

  @override
  String get wardrobeAiKindLabel => 'Art';

  @override
  String get wardrobeAiHintLabel => 'Hinweis (optional)';

  @override
  String get wardrobeAiContinueAction => 'Weiter';

  @override
  String get wardrobeAiKindOutfitIdea => 'Outfit-Idee';

  @override
  String get wardrobeAiKindGapAnalysis => 'Garderobenlücken-Analyse';

  @override
  String get wardrobeAiKindResaleCopy => 'Wiederverkaufstext';

  @override
  String get wardrobeAiKindPackingList => 'Packliste';

  @override
  String get wardrobeAiKindCapsuleWardrobe => 'Capsule Wardrobe';

  @override
  String get wardrobeAiInboxLoadError =>
      'KI-Vorschläge konnten nicht geladen werden';

  @override
  String get wardrobeAiSuggestionsEmpty => 'Noch keine Vorschläge';

  @override
  String get wardrobeAiProposalsEmpty => 'Noch keine Foto-Vorschläge';

  @override
  String get wardrobeAiReject => 'Ablehnen';

  @override
  String get wardrobeAiAccept => 'Annehmen';

  @override
  String get wardrobeAiUndo => 'Rückgängig';

  @override
  String get wardrobeAiAuditTitle => 'KI-Prüfprotokoll';

  @override
  String get wardrobeAiAuditLoadError =>
      'Prüfprotokoll konnte nicht geladen werden';

  @override
  String get wardrobeAiAuditEmpty => 'Noch keine KI-Aktivität';

  @override
  String get wardrobeAiAuditSuggestionsHeader => 'Vorschläge';

  @override
  String get wardrobeAiAuditPerceptionHeader => 'Foto-Vorschlagsstapel';

  @override
  String get wardrobeStatsRebuildAction => 'Statistiken neu berechnen';

  @override
  String get wardrobeStatsRebuildConfirmTitle =>
      'Trage-Statistiken neu berechnen?';

  @override
  String get wardrobeStatsRebuildConfirmBody =>
      'Berechnet Trage-Häufigkeit und Kosten pro Tragen für jeden Artikel aus dem Trage-Protokoll neu. Das kann bei einer großen Garderobe etwas dauern.';

  @override
  String wardrobeStatsRebuildSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Statistik für $count Artikel neu berechnet',
      one: 'Statistik für 1 Artikel neu berechnet',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeStatsRebuildError =>
      'Statistiken konnten nicht neu berechnet werden';

  @override
  String get wardrobeStyleProfileHeading => 'Stilprofil';

  @override
  String get wardrobeStyleProfileRecomputeAction => 'Neu berechnen';

  @override
  String get wardrobeStyleProfileLoadError =>
      'Stilprofil konnte nicht geladen werden';

  @override
  String get wardrobeStyleProfileEmpty =>
      'Noch kein Stilprofil – tippe auf „Neu berechnen“, um eines aus deinen Artikeln zu erstellen.';

  @override
  String wardrobeStyleProfileTotalItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
    );
    return '$_temp0 erfasst';
  }

  @override
  String get wardrobeStyleProfileTopCategoriesLabel => 'Top-Kategorien';

  @override
  String get wardrobeStyleProfileTopColorsLabel => 'Top-Farben';

  @override
  String wardrobeStyleProfileUnused30dLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel seit 30 Tagen ungetragen',
      one: '1 Artikel seit 30 Tagen ungetragen',
    );
    return '$_temp0';
  }

  @override
  String wardrobeStyleProfileUnused90dLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel seit 90 Tagen ungetragen',
      one: '1 Artikel seit 90 Tagen ungetragen',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripsAction => 'Reisen';

  @override
  String get wardrobeTripsDestinationSubtitle =>
      'Packen und Outfits für anstehende Reisen planen.';

  @override
  String get wardrobeTripsTitle => 'Reisen & Packen';

  @override
  String get wardrobeTripsEmptyTitle => 'Keine Reisen geplant';

  @override
  String get wardrobeTripsEmptyBody =>
      'Erstellen Sie eine Reise, um Kleidung zu packen und Outfits mit Packtipps zu planen.';

  @override
  String get wardrobeTripsLoadError => 'Reisen konnten nicht geladen werden';

  @override
  String get wardrobeTripNewAction => 'Reise planen';

  @override
  String get wardrobeTripNewTitle => 'Reise planen';

  @override
  String get wardrobeTripEditTitle => 'Reise bearbeiten';

  @override
  String get wardrobeTripDestinationLabel => 'Reiseziel';

  @override
  String get wardrobeTripStartDateLabel => 'Startdatum';

  @override
  String get wardrobeTripEndDateLabel => 'Enddatum';

  @override
  String get wardrobeTripLuggageLabel => 'Gepäckkapazität';

  @override
  String get wardrobeTripLuggageCarryOn => 'Handgepäck';

  @override
  String get wardrobeTripLuggageSmall => 'Klein';

  @override
  String get wardrobeTripLuggageMedium => 'Mittel';

  @override
  String get wardrobeTripLuggageLarge => 'Groß';

  @override
  String get wardrobeTripLaundryLabel => 'Wäschemöglichkeit vorhanden';

  @override
  String get wardrobeTripNotesLabel => 'Notizen';

  @override
  String get wardrobeTripSaveSuccess => 'Reise gespeichert';

  @override
  String get wardrobeTripSaveError => 'Reise konnte nicht gespeichert werden';

  @override
  String get wardrobeTripDeleteTitle => 'Diese Reise löschen?';

  @override
  String get wardrobeTripDeleteBody =>
      'Dies entfernt die Reise und ihre Packliste dauerhaft.';

  @override
  String get wardrobeTripDeleteAction => 'Reise löschen';

  @override
  String get wardrobeTripDeleteSuccess => 'Reise gelöscht';

  @override
  String get wardrobeTripDeleteError => 'Reise konnte nicht gelöscht werden';

  @override
  String get wardrobeTripPackListHeading => 'Packliste';

  @override
  String get wardrobeTripPackItemAddAction => 'Artikel hinzufügen';

  @override
  String get wardrobeTripPackItemEmpty =>
      'Noch keine Artikel auf der Packliste.';

  @override
  String get wardrobeTripPackFromLookAction => 'Aus Look hinzufügen';

  @override
  String get wardrobeTripPackFromLookTitle => 'Look auswählen';

  @override
  String get wardrobeTripPackFromLookEmpty =>
      'Keine Looks zum Packen gefunden.';

  @override
  String get wardrobeTripEvaluateWarningsAction => 'Packliste prüfen';

  @override
  String get wardrobeTripFindingsHeading => 'Packtipps';

  @override
  String get wardrobeTripNoFindings =>
      'Alles bestens gepackt! Keine Warnungen gefunden.';

  @override
  String get wardrobeTripDismissFindingAction => 'Verwerfen';

  @override
  String get wardrobeTripStatePlanned => 'Geplant';

  @override
  String get wardrobeTripStatePacked => 'Gepackt';

  @override
  String get wardrobeTripStateMissing => 'Fehlt';

  @override
  String get wardrobeTripStateReturned => 'Zurückgebracht';

  @override
  String wardrobeTripCounters(int packed, int missing, int returned) {
    return '$packed gepackt · $missing fehlt · $returned zurückgebracht';
  }

  @override
  String get wardrobeWishlistAction => 'Wunschliste';

  @override
  String get wardrobeWishlistDestinationSubtitle =>
      'Gewünschte Artikel, Preisverläufe und Kaufempfehlungen verfolgen.';

  @override
  String get wardrobeWishlistTitle => 'Wunschliste';

  @override
  String get wardrobeWishlistEmptyTitle => 'Wunschliste ist leer';

  @override
  String get wardrobeWishlistEmptyBody =>
      'Fügen Sie gewünschte Artikel hinzu, um Kaufberatung und Preiswarnungen zu erhalten.';

  @override
  String get wardrobeWishlistLoadError =>
      'Wunschliste konnte nicht geladen werden';

  @override
  String get wardrobeWishlistNewAction => 'Zur Wunschliste hinzufügen';

  @override
  String get wardrobeWishlistNewTitle => 'Neuer Wunschartikel';

  @override
  String get wardrobeWishlistEditTitle => 'Wunschartikel bearbeiten';

  @override
  String get wardrobeWishlistProductLabel => 'Produktname';

  @override
  String get wardrobeWishlistUrlLabel => 'Produkt-URL';

  @override
  String get wardrobeWishlistSizeLabel => 'Gewünschte Größe';

  @override
  String get wardrobeWishlistColourLabel => 'Gewünschte Farbe';

  @override
  String get wardrobeWishlistFabricLabel => 'Materialhinweis';

  @override
  String get wardrobeWishlistTargetPriceLabel => 'Zielpreis';

  @override
  String get wardrobeWishlistCurrencyLabel => 'Währung';

  @override
  String get wardrobeWishlistPriorityLabel => 'Priorität';

  @override
  String get wardrobeWishlistPriorityLow => 'Niedrig';

  @override
  String get wardrobeWishlistPriorityMedium => 'Mittel';

  @override
  String get wardrobeWishlistPriorityHigh => 'Hoch';

  @override
  String get wardrobeWishlistReasonLabel => 'Kaufgrund';

  @override
  String get wardrobeWishlistExpectedOutfitsLabel => 'Erwartete Outfits';

  @override
  String get wardrobeWishlistAvailabilityLabel => 'Verfügbarkeit';

  @override
  String get wardrobeWishlistInStock => 'Vorrätig';

  @override
  String get wardrobeWishlistBackorder => 'Rückstand';

  @override
  String get wardrobeWishlistDiscontinued => 'Eingestellt';

  @override
  String get wardrobeWishlistDeadlineLabel => 'Kauffrist';

  @override
  String get wardrobeWishlistSaveSuccess => 'Wunschartikel gespeichert';

  @override
  String get wardrobeWishlistSaveError =>
      'Wunschartikel konnte nicht gespeichert werden';

  @override
  String get wardrobeWishlistDeleteTitle => 'Von Wunschliste entfernen?';

  @override
  String get wardrobeWishlistDeleteBody =>
      'Dies entfernt diesen Artikel dauerhaft von Ihrer Wunschliste.';

  @override
  String get wardrobeWishlistDeleteAction => 'Entfernen';

  @override
  String get wardrobeWishlistDeleteSuccess =>
      'Artikel von Wunschliste entfernt';

  @override
  String get wardrobeWishlistDeleteError =>
      'Artikel konnte nicht entfernt werden';

  @override
  String get wardrobeWishlistIncludeFulfilled => 'Erfüllte Artikel anzeigen';

  @override
  String get wardrobeWishlistPriceHistoryHeading => 'Preisverlauf';

  @override
  String get wardrobeWishlistAddPriceEventAction =>
      'Preisbeobachtung protokollieren';

  @override
  String get wardrobeWishlistPriceEventPriceLabel => 'Beobachteter Preis';

  @override
  String get wardrobeWishlistPriceEventSourceLabel => 'Quelle';

  @override
  String get wardrobeWishlistAdviceHeading => 'Kaufberatung';

  @override
  String get wardrobeWishlistNoAdvice =>
      'Keine Regelkonflikte für diesen Kauf gefunden.';

  @override
  String get wardrobeWishlistFulfillAction => 'Als erfüllt markieren';

  @override
  String get wardrobeWishlistFulfillTitle => 'Wunschartikel erfüllen';

  @override
  String get wardrobeWishlistFulfillBody =>
      'Mit neu erworbenem Kleiderschrank-Artikel verknüpfen.';

  @override
  String get wardrobeWishlistFulfilledBadge => 'Erfüllt';

  @override
  String get wardrobeResaleHeading => 'Wiederverkauf & Inserat';

  @override
  String get wardrobeResaleStatusDraft => 'Entwurf';

  @override
  String get wardrobeResaleStatusListed => 'Inseriert';

  @override
  String get wardrobeResaleStatusSold => 'Verkauft';

  @override
  String get wardrobeResaleStatusDelisted => 'Deaktiviert';

  @override
  String get wardrobeResaleCreateAction => 'Inserat erstellen';

  @override
  String get wardrobeResaleEditAction => 'Inserat bearbeiten';

  @override
  String get wardrobeResaleTitleLabel => 'Inseratstitel';

  @override
  String get wardrobeResaleDescriptionLabel => 'Plattform-Beschreibung';

  @override
  String get wardrobeResalePlatformLabel => 'Plattform';

  @override
  String get wardrobeResaleUrlLabel => 'Inserats-URL';

  @override
  String get wardrobeResaleAskingPriceLabel => 'Angebotspreis';

  @override
  String get wardrobeResaleMinPriceLabel => 'Mindestpreis (Untergrenze)';

  @override
  String get wardrobeResaleReducePriceAction => 'Preis reduzieren';

  @override
  String get wardrobeResaleNewPriceLabel => 'Neuer Preis';

  @override
  String get wardrobeResaleReduceReasonLabel => 'Grund für Reduzierung';

  @override
  String get wardrobeResaleMarkSoldAction => 'Als verkauft markieren';

  @override
  String get wardrobeResaleSalePriceLabel => 'Verkaufspreis';

  @override
  String get wardrobeResaleFeesLabel => 'Plattformgebühren';

  @override
  String get wardrobeResaleShippingLabel => 'Versandkosten';

  @override
  String get wardrobeResaleBuyerLabel => 'Käufer';

  @override
  String get wardrobeResaleTrackingLabel => 'Sendungsnummer';

  @override
  String get wardrobeResalePaymentStatusLabel => 'Zahlungsstatus';

  @override
  String get wardrobeResaleBelowFloorWarningTitle =>
      'Verkauf liegt unter Mindestpreis';

  @override
  String get wardrobeResaleBelowFloorWarningBody =>
      'Der Nettoerlös ist geringer als Ihr Mindestpreis. Trotzdem verkaufen?';

  @override
  String get wardrobeResaleForceSellAction => 'Trotzdem verkaufen';

  @override
  String get wardrobeResaleUnmarkSoldAction => 'Verkauf aufheben';

  @override
  String get wardrobeResaleDelistAction => 'Inserat beenden';

  @override
  String get wardrobeResaleCopyDescriptionAction =>
      'Marktplatz-Beschreibung kopieren';

  @override
  String get wardrobeResaleCopiedSnackbar =>
      'Marktplatz-Beschreibung in Zwischenablage kopiert';

  @override
  String get wardrobeResaleExportAction => 'Paket exportieren';

  @override
  String get wardrobeResaleExportNoPhotos =>
      'Für diesen Artikel gibt es noch keine exportierbaren Fotos.';

  @override
  String get wardrobeResaleExportError =>
      'Dieses Angebot konnte nicht exportiert werden';

  @override
  String get wardrobeDedupHeading => 'Duplikat- & Ähnlichkeitsprüfung';

  @override
  String get wardrobeDedupCheckAction => 'Duplikate prüfen';

  @override
  String get wardrobeDedupNoMatches => 'Keine doppelten Artikel gefunden';

  @override
  String wardrobeDedupMatchFound(String name) {
    return 'Mögliches Duplikat: $name';
  }

  @override
  String get wardrobeDedupDismissAction => 'Treffer verwerfen';

  @override
  String get wardrobeDedupDismissedBadge => 'Verworfen';

  @override
  String get wardrobeDedupCompareError => 'Duplikatprüfung fehlgeschlagen';

  @override
  String get wardrobeDedupSettingsHeading =>
      'Einstellungen zur Duplikaterkennung';

  @override
  String get wardrobeDedupSettingsLoadError =>
      'Einstellungen zur Duplikaterkennung konnten nicht geladen werden';

  @override
  String get wardrobeDedupSettingsLastMeasurementHeading =>
      'Letzte Präzisionsmessung';

  @override
  String get wardrobeDedupSettingsNoMeasurement =>
      'Noch keine Messung erfasst.';

  @override
  String wardrobeDedupSettingsPrecisionRecall(String precision, String recall) {
    return 'Präzision $precision% · Trefferquote $recall%';
  }

  @override
  String wardrobeDedupSettingsCorpusThreshold(int corpusSize, int threshold) {
    return 'Korpusgröße $corpusSize · Schwelle $threshold';
  }

  @override
  String get wardrobeDedupSettingsEnableToggle =>
      'Wahrnehmungsbasierten Abgleich aktivieren';

  @override
  String get wardrobeDedupSettingsNotQualified =>
      'Zuerst eine qualifizierende Präzisionsmessung erfassen.';

  @override
  String get wardrobeDedupSettingsRecordMeasurementAction => 'Messung erfassen';

  @override
  String get wardrobeDedupSettingsCorpusSizeLabel => 'Korpusgröße';

  @override
  String get wardrobeDedupSettingsThresholdLabel => 'dHash-Schwelle';

  @override
  String get wardrobeDedupSettingsTruePositiveLabel => 'Richtig positiv';

  @override
  String get wardrobeDedupSettingsFalsePositiveLabel => 'Falsch positiv';

  @override
  String get wardrobeDedupSettingsTrueNegativeLabel => 'Richtig negativ';

  @override
  String get wardrobeDedupSettingsFalseNegativeLabel => 'Falsch negativ';

  @override
  String get wardrobeDedupSettingsSaveMeasurementAction => 'Messung speichern';

  @override
  String get wardrobeDedupSettingsMeasurementSaved => 'Messung gespeichert';

  @override
  String get wardrobeDedupSettingsToggleError =>
      'Diese Aktion konnte nicht abgeschlossen werden';

  @override
  String get warrantyAlertDaysLabel => 'Garantie-Erinnerung (Tage)';

  @override
  String get warrantyExpiresLabel => 'Läuft ab';

  @override
  String get warrantySection => 'Garantie';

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
      'Lege für jede verwendete Währung ein monatliches Limit fest.';

  @override
  String get subTrackerBudgetsError =>
      'Die Budgets konnten nicht geladen werden. Versuche es erneut.';

  @override
  String subTrackerBudgetSpentOf(String spent, String limit) {
    return '$spent von $limit ausgegeben';
  }

  @override
  String get subTrackerGeneralInfoDescription =>
      'Benenne das Abonnement und wähle die Kategorie für Auswertungen.';

  @override
  String get subTrackerBillingDetailsDescription =>
      'Gib Betrag, Währung, Abrechnungsintervall und nächstes Abrechnungsdatum ein.';

  @override
  String get subTrackerAdditionalInfoDescription =>
      'Füge optionale Notizen hinzu, um dieses Abonnement leichter zu erkennen.';

  @override
  String get subTrackerSelectNextBillingDate =>
      'Nächstes Abrechnungsdatum auswählen';

  @override
  String get subTrackerMutationError =>
      'Die Änderung konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get subTrackerYes => 'Ja';

  @override
  String get subTrackerNo => 'Nein';

  @override
  String get subTrackerViewList => 'Listenansicht';

  @override
  String get subTrackerViewGrid => 'Rasteransicht';

  @override
  String get subTrackerViewTable => 'Tabellenansicht';

  @override
  String get subTrackerCustomDateRange => 'Benutzerdefinierter Zeitraum';

  @override
  String get subTrackerSelectStartDate => 'Startdatum auswählen';

  @override
  String get subTrackerSelectEndDate => 'Enddatum auswählen';

  @override
  String get subTrackerInvalidDateRange =>
      'Das Enddatum muss am oder nach dem Startdatum liegen.';

  @override
  String get subTrackerApplyFilters => 'Filter anwenden';

  @override
  String get subTrackerPauseDateRequired =>
      'Wähle ein Fortsetzungsdatum oder deaktiviere die Datumsoption.';

  @override
  String get subTrackerImportPathUnavailable =>
      'Diese Plattform kann keinen Dateipfad für den Import bereitstellen. Verwende die Desktop- oder Mobil-App.';

  @override
  String get subTrackerImportPreviewError =>
      'Die CSV-Vorschau konnte nicht erstellt werden. Prüfe die Datei und versuche es erneut.';

  @override
  String get subTrackerImportPreviewIncomplete =>
      'Die Vorschau enthält nicht alle Zeilen und kann daher nicht sicher importiert werden.';

  @override
  String get subTrackerImportMappingIncomplete =>
      'Jede Zeile benötigt einen gültigen Namen, eine Kategorie, einen positiven Betrag, eine Währung, ein Abrechnungsintervall sowie ein nächstes Abrechnungs- und Startdatum.';

  @override
  String get subTrackerImportCommitError =>
      'Die Abonnements konnten nicht importiert werden. Es wurde kein erfolgreicher Abschluss bestätigt.';

  @override
  String get subTrackerImportDescription =>
      'Wähle eine CSV-Datei bis 5 MB, prüfe jede erkannte Spalte und starte anschließend den Import.';

  @override
  String get subTrackerImportUnmapped => 'Nicht zugeordnet';

  @override
  String subTrackerImportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen erkannt',
      one: '1 Zeile erkannt',
      zero: 'Keine Zeilen erkannt',
    );
    return '$_temp0';
  }

  @override
  String subTrackerImportResult(int created, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      created,
      locale: localeName,
      other: '$created Abonnements importiert',
      one: '1 Abonnement importiert',
      zero: 'Keine Abonnements importiert',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed Zeilen fehlgeschlagen',
      one: '1 Zeile fehlgeschlagen',
      zero: 'Keine Zeile fehlgeschlagen',
    );
    return '$_temp0. $_temp1.';
  }

  @override
  String subTrackerBillingCycleSemantics(String cycle) {
    return 'Abrechnungsintervall: $cycle';
  }

  @override
  String get subTrackerApplyColumns => 'Spalten anwenden';

  @override
  String subTrackerCategorySpendSemantics(String category, String amount) {
    return '$category: $amount pro Monat';
  }

  @override
  String get subTrackerDocumentsEmpty => 'Keine Dokumente angehängt';

  @override
  String get subTrackerDocumentsError =>
      'Die Dokumente konnten nicht geladen werden.';

  @override
  String subTrackerExportReady(String filename) {
    return '$filename kann jetzt geteilt werden.';
  }

  @override
  String get adminAddSupportLink => 'Link hinzufügen';

  @override
  String get adminAuthCallbackUrl => 'Rückruf-URL';

  @override
  String get adminAuthClientId => 'Client-ID';

  @override
  String get adminAuthClientSecret => 'Client-Geheimnis';

  @override
  String get adminAuthProviderName => 'Name des Anbieters';

  @override
  String get adminBackupCronExpression => 'Cron-Ausdruck';

  @override
  String get adminBackupCronHint => 'Zum Beispiel 0 2 * * *';

  @override
  String get adminBackupExportConfirmBody =>
      'Alle Instanzdaten in eine Sicherungsdatei exportieren?';

  @override
  String get adminBackupScheduleLabel => 'Name des Zeitplans';

  @override
  String get adminBackupStrategyMerge => 'Zusammenführen';

  @override
  String get adminBackupStrategyReplace => 'Ersetzen';

  @override
  String get adminBrandingIdentityDescription =>
      'Wählen Sie den öffentlichen Namen dieser Hoomi-Instanz.';

  @override
  String get adminBrandingIdentitySection => 'App-Identität';

  @override
  String get adminBrandingLinksDescription =>
      'Geben Sie sichere Links für Support- und Datenschutzinformationen an.';

  @override
  String get adminBrandingLoadError =>
      'Die Branding-Einstellungen konnten nicht geladen werden.';

  @override
  String get adminBrandingLogoDescription =>
      'Laden Sie das Bild hoch, das diese Instanz kennzeichnet.';

  @override
  String get adminBrandingLogoSection => 'Logo';

  @override
  String adminCollectionMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '1 Mitglied',
      zero: 'Keine Mitglieder',
    );
    return '$_temp0';
  }

  @override
  String get adminCollectionMembersEmpty =>
      'Keine Mitglieder in dieser Sammlung.';

  @override
  String get adminCollectionMembersLoadError =>
      'Die Mitglieder der Sammlung konnten nicht geladen werden.';

  @override
  String get adminCollectionsLoadError =>
      'Die Sammlungen konnten nicht geladen werden.';

  @override
  String get adminDefaultCurrency => 'Standardwährung';

  @override
  String get adminDefaultCurrencyHint => 'EUR';

  @override
  String get adminDefaultTimezone => 'Standardzeitzone';

  @override
  String get adminDefaultTimezoneHint => 'Europe/Berlin';

  @override
  String get adminDeleteLogoBody => 'Das aktuelle Instanzlogo wird entfernt.';

  @override
  String get adminDeleteLogoTitle => 'Logo löschen?';

  @override
  String get adminDocumentationUrl => 'Dokumentations-URL';

  @override
  String get adminGracePeriodHours => 'Kulanzzeitraum in Stunden';

  @override
  String get adminHelpLinksSection => 'Hilfelinks';

  @override
  String get adminInstanceFeaturesSection => 'Funktionen';

  @override
  String get adminInstanceLimitsSection => 'Grenzwerte';

  @override
  String get adminInstanceLocalizationSection => 'Lokalisierung';

  @override
  String get adminInstanceRegistrationSection => 'Registrierung';

  @override
  String get adminInstanceSettingsLoadError =>
      'Die Instanzeinstellungen konnten nicht geladen werden.';

  @override
  String get adminInstanceSettingsSaveError =>
      'Die Instanzeinstellungen konnten nicht gespeichert werden.';

  @override
  String get adminInstanceSettingsSaved => 'Instanzeinstellungen gespeichert.';

  @override
  String get adminInstanceSettingsTitle => 'Instanzeinstellungen';

  @override
  String get adminInviteOnly => 'Nur mit Einladung';

  @override
  String get adminLandingPageEnabled => 'Landingpage aktiviert';

  @override
  String get adminLinkLabel => 'Bezeichnung';

  @override
  String get adminLinkUrl => 'URL';

  @override
  String get adminMaxCollectionsPerUser => 'Maximale Sammlungen pro Benutzer';

  @override
  String get adminMaxMembersPerCollection => 'Maximale Mitglieder pro Sammlung';

  @override
  String get adminMcpAccessSettings => 'MCP-Zugriffseinstellungen';

  @override
  String get adminMcpAccessSettingsDescription =>
      'Konfigurieren Sie die serverseitig bereitgestellten MCP-Optionen dieser Instanz.';

  @override
  String get adminMcpConfigurationTitle => 'MCP-Konfiguration';

  @override
  String adminMemberEmailRole(String email, String role) {
    return '$email · $role';
  }

  @override
  String get adminNoConfigurableSettings =>
      'Es sind keine konfigurierbaren Einstellungen verfügbar.';

  @override
  String get adminOwnerRoleManagementEnabled =>
      'Verwaltung der Eigentümerrolle aktiviert';

  @override
  String get adminRegistrationEnabled => 'Registrierung aktiviert';

  @override
  String get adminRemoveMemberAction => 'Mitglied entfernen';

  @override
  String adminRemoveMemberBody(String name) {
    return '$name aus dieser Sammlung entfernen?';
  }

  @override
  String get adminRemoveMemberTitle => 'Mitglied entfernen?';

  @override
  String get adminRemoveSupportLink => 'Link entfernen';

  @override
  String get adminReportBugUrl => 'URL zum Melden eines Fehlers';

  @override
  String get adminRequestFeatureUrl => 'URL für Funktionswünsche';

  @override
  String get adminRequireTwoFactor => 'Zwei-Faktor-Authentifizierung verlangen';

  @override
  String get adminSelfSelectFreeTier =>
      'Auswahl des kostenlosen Tarifs erlauben';

  @override
  String get adminStorageLimit => 'Speicherlimit';

  @override
  String get adminSubscriptionsEnabled => 'Abonnements aktiviert';

  @override
  String get adminSupportIconCoffee => 'Kaffee';

  @override
  String get adminSupportIconHeart => 'Herz';

  @override
  String get adminSupportIconLink => 'Link';

  @override
  String get adminSupportIconStar => 'Stern';

  @override
  String get adminSupportLinksTitle => 'Supportlinks';

  @override
  String get adminTierLimitsHint => 'Beispiel: itemLimit 100, memberLimit 5';

  @override
  String get adminTierLimitsJsonError =>
      'Ungültiges JSON. Prüfen Sie die eingegebenen Grenzwerte.';

  @override
  String get adminTierLimitsObjectError =>
      'Grenzwerte müssen ein JSON-Objekt sein.';

  @override
  String get adminTiersLoadError =>
      'Die Abonnementtarife konnten nicht geladen werden.';

  @override
  String get adminUnblockOptionalReason => 'Optionaler Grund';

  @override
  String get adminUserSubscriptionsLoadError =>
      'Die Benutzerabonnements konnten nicht geladen werden.';

  @override
  String adminUsersSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Benutzer ausgewählt',
      one: '1 Benutzer ausgewählt',
      zero: 'Keine Benutzer ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String apiKeyCreatedMetadata(String date, String lastUsed) {
    return 'Erstellt am $date · $lastUsed';
  }

  @override
  String get appearanceGeneralSection => 'Allgemein';

  @override
  String get comingSoonMessage =>
      'Diese Funktion ist in einem zukünftigen Update verfügbar.';

  @override
  String get copyLinkTooltip => 'Link kopieren';

  @override
  String createdOn(String date) {
    return 'Erstellt am $date';
  }

  @override
  String get deleteInvitationAction => 'Einladung löschen';

  @override
  String get deleteInvitationBody =>
      'Dieser Einladungslink funktioniert danach sofort nicht mehr.';

  @override
  String get deleteInvitationTitle => 'Einladung löschen?';

  @override
  String get deleteInvitationTooltip => 'Einladung löschen';

  @override
  String get editProfileSectionDescription =>
      'Aktualisieren Sie den Namen und die E-Mail-Adresse Ihres Kontos.';

  @override
  String get exportFailed =>
      'Der Export ist fehlgeschlagen. Versuchen Sie es erneut.';

  @override
  String get invalidEmailError => 'Geben Sie eine gültige E-Mail-Adresse ein.';

  @override
  String get invitationLinkLabel => 'Einladungslink';

  @override
  String get inviteRoleDefault => 'Standardrolle verwenden';

  @override
  String get inviteRoleEditor => 'Bearbeiter';

  @override
  String get inviteRoleOwner => 'Eigentümer';

  @override
  String get inviteRoleViewer => 'Betrachter';

  @override
  String get invitesEmptyAction =>
      'Erstellen Sie eine Einladung, um jemanden hinzuzufügen.';

  @override
  String get invitesLoadError =>
      'Die Einladungen konnten nicht geladen werden.';

  @override
  String get mcpConfigSaveError =>
      'Die MCP-Konfiguration konnte nicht gespeichert werden.';

  @override
  String get memberDefaultRole => 'Mitglied';

  @override
  String get nonNegativeIntegerError =>
      'Geben Sie eine ganze Zahl größer oder gleich null ein.';

  @override
  String get nonNegativeNumberError =>
      'Geben Sie eine Zahl größer oder gleich null ein.';

  @override
  String get notificationLogAllStatuses => 'Alle Status';

  @override
  String get notificationLogAllTopics => 'Alle Themen';

  @override
  String get notificationLogClearAll => 'Alle löschen';

  @override
  String get notificationLogClearBody =>
      'Der gesamte Benachrichtigungsverlauf wird dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get notificationLogClearHistory => 'Verlauf löschen';

  @override
  String get notificationLogClearTitle => 'Benachrichtigungsverlauf löschen?';

  @override
  String get notificationLogDeliveryFailed =>
      'Die Zustellung ist fehlgeschlagen. Technische Details sind in der sicheren Diagnose verfügbar.';

  @override
  String get notificationLogEmpty => 'Kein Benachrichtigungsverlauf';

  @override
  String get notificationLogEmptyBody =>
      'Benachrichtigungen an Ihre eingerichteten Dienste werden hier angezeigt.';

  @override
  String get notificationLogFailed => 'Fehlgeschlagen';

  @override
  String get notificationLogLoadError =>
      'Der Benachrichtigungsverlauf konnte nicht geladen werden.';

  @override
  String get notificationLogNoMatches => 'Keine passenden Einträge';

  @override
  String get notificationLogNoMatchesBody =>
      'Versuchen Sie ein anderes Thema oder einen anderen Statusfilter.';

  @override
  String get notificationLogRetryError =>
      'Fehlgeschlagene Benachrichtigungen konnten nicht erneut gesendet werden.';

  @override
  String get notificationLogSent => 'Gesendet';

  @override
  String get notifierAppToken => 'App-Token';

  @override
  String get notifierBotToken => 'Bot-Token';

  @override
  String get notifierChannelId => 'Kanal-ID';

  @override
  String get notifierChatId => 'Chat-ID';

  @override
  String get notifierChatIdHelp => 'Benutzer, Gruppe oder Kanal';

  @override
  String get notifierDiscordTokenHelp =>
      'Kopieren Sie diesen Wert aus der Discord-Webhook-URL.';

  @override
  String get notifierGenericUrlHelp =>
      'Verwenden Sie die vollständige Shoutrrr-URL Ihres Endpunkts.';

  @override
  String get notifierHost => 'Host';

  @override
  String get notifierHostHelp => 'Zum Beispiel gotify.example.com';

  @override
  String get notifierSlackWebhookHelp =>
      'Fügen Sie die vollständige Slack-Webhook-URL ein.';

  @override
  String get notifierSlackWebhookUrl => 'Slack-Webhook-URL';

  @override
  String get notifierTelegramTokenHelp =>
      'Kopieren Sie diesen Wert von BotFather.';

  @override
  String get notifierType => 'Typ';

  @override
  String get notifierTypeDiscord => 'Discord';

  @override
  String get notifierTypeGeneric => 'Allgemein';

  @override
  String get notifierTypeGotify => 'Gotify';

  @override
  String get notifierTypeSlack => 'Slack';

  @override
  String get notifierTypeTelegram => 'Telegram';

  @override
  String get notifierWebhookToken => 'Webhook-Token';

  @override
  String get requiredFieldError => 'Dieses Feld ist erforderlich.';

  @override
  String get roleDeleteAction => 'Rolle löschen';

  @override
  String roleDeleteBody(String name) {
    return 'Die Rolle $name wird dauerhaft gelöscht.';
  }

  @override
  String get roleDeleteTitle => 'Rolle löschen?';

  @override
  String get roleDeleteTooltip => 'Rolle löschen';

  @override
  String get roleEditTooltip => 'Rolle bearbeiten';

  @override
  String roleMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '1 Mitglied',
      zero: 'Keine Mitglieder',
    );
    return '$_temp0';
  }

  @override
  String get roleSystemLabel => 'System';

  @override
  String get securityRevokeSessionBody =>
      'Dieses Gerät wird von Ihrem Konto abgemeldet.';

  @override
  String securityRevokeSessionDeviceBody(String device) {
    return '$device wird dadurch abgemeldet.';
  }

  @override
  String get securityRevokeSessionTitle => 'Sitzung widerrufen?';

  @override
  String get securityRevokeSessionTooltip => 'Sitzung widerrufen';

  @override
  String get securitySessionRevoked => 'Sitzung widerrufen.';

  @override
  String get shareCreateTitle => 'Freigabelink erstellen';

  @override
  String shareExpiresOn(String date) {
    return 'Läuft am $date ab';
  }

  @override
  String get shareExpiryHint => 'Wählen Sie optional ein Ablaufdatum.';

  @override
  String get shareNoExpiry => 'Kein Ablaufdatum';

  @override
  String get shareRevokeAction => 'Freigabe widerrufen';

  @override
  String get shareRevokeBody =>
      'Alle Personen mit diesem Link verlieren sofort den Zugriff.';

  @override
  String get shareRevokeTitle => 'Freigabelink widerrufen?';

  @override
  String get shareRevokeTooltip => 'Freigabe widerrufen';

  @override
  String get sharesLoadError =>
      'Die Freigabelinks konnten nicht geladen werden.';

  @override
  String get signOutConfirmationBody =>
      'Sie müssen sich erneut anmelden, um auf Ihr Konto zuzugreifen.';

  @override
  String get syncDiagnosticsSettingsSubtitle =>
      'Prüfen Sie ausstehende Änderungen, Anhänge und Konflikte.';

  @override
  String get syncDiagnosticsTitle => 'Synchronisierungsdiagnose';

  @override
  String get toolsBackupExportDescription =>
      'Alle Daten als Sicherungsdatei herunterladen.';

  @override
  String get toolsBackupImportDescription =>
      'Daten aus einer Sicherungsdatei wiederherstellen.';

  @override
  String get toolsCsvExport => 'Als CSV exportieren';

  @override
  String get toolsCsvExportDescription => 'Elemente als Tabelle herunterladen.';

  @override
  String get toolsCsvImport => 'Aus CSV importieren';

  @override
  String get toolsCsvImportDescription =>
      'Eine CSV-Datei hochladen, um Elemente hinzuzufügen.';

  @override
  String get toolsUtilityEnsureImportReferences =>
      'Importreferenzen sicherstellen';

  @override
  String get toolsUtilityEnsureImportReferencesDescription =>
      'Fehlende Importquellen-IDs ergänzen.';

  @override
  String get validHttpsUrlError =>
      'Geben Sie eine gültige HTTP- oder HTTPS-URL ein.';

  @override
  String get syncDiagnosticsRefresh => 'Aktualisieren';

  @override
  String get syncDiagnosticsOnline => 'Online';

  @override
  String get syncDiagnosticsOffline => 'Offline';

  @override
  String get syncDiagnosticsIdle => 'Inaktiv';

  @override
  String get syncDiagnosticsPushing => 'Änderungen werden übertragen';

  @override
  String get syncDiagnosticsPulling => 'Aktualisierungen werden abgerufen';

  @override
  String get syncDiagnosticsError => 'Fehler';

  @override
  String get syncDiagnosticsLastSuccessful =>
      'Letzte erfolgreiche Synchronisierung';

  @override
  String get syncDiagnosticsNotSyncedYet => 'Noch nicht synchronisiert';

  @override
  String syncDiagnosticsLastSynced(String relativeTime) {
    return 'Zuletzt synchronisiert: $relativeTime';
  }

  @override
  String get syncDiagnosticsLastError => 'Letzter Fehler';

  @override
  String get syncDiagnosticsSyncNow => 'Jetzt synchronisieren';

  @override
  String get syncDiagnosticsRetryFailed => 'Fehlgeschlagene wiederholen';

  @override
  String get syncDiagnosticsConnectionLost =>
      'Verbindung unterbrochen. Wir versuchen es automatisch erneut.';

  @override
  String get syncDiagnosticsServerRejected =>
      'Der Server hat die Änderung abgelehnt. Wir versuchen es automatisch erneut.';

  @override
  String get syncDiagnosticsRetryNextCycle =>
      'Die Synchronisierung wird beim nächsten Durchlauf erneut versucht.';

  @override
  String get syncDiagnosticsGenericError =>
      'Die Synchronisierung war gerade nicht möglich. Versuchen Sie es mit „Jetzt synchronisieren“ erneut.';

  @override
  String get syncDiagnosticsChanges => 'Änderungen';

  @override
  String get syncDiagnosticsChangesEmpty =>
      'Keine Änderungen warten auf die Synchronisierung.';

  @override
  String get syncDiagnosticsAttachments => 'Anhänge';

  @override
  String get syncDiagnosticsAttachmentsEmpty =>
      'Keine Anhänge warten auf den Upload.';

  @override
  String get syncDiagnosticsConflicts => 'Konflikte';

  @override
  String get syncDiagnosticsConflictsEmpty =>
      'Keine Konflikte müssen geprüft werden.';

  @override
  String get syncDiagnosticsModules => 'Module';

  @override
  String get syncDiagnosticsModulesEmpty =>
      'Noch keine Daten zwischengespeichert.';

  @override
  String get syncDiagnosticsRetry => 'Erneut versuchen';

  @override
  String get syncDiagnosticsMarkReviewed => 'Als geprüft markieren';

  @override
  String syncDiagnosticsAttachmentsUploading(int completed, int total) {
    return '$completed von $total Anhängen werden hochgeladen';
  }

  @override
  String syncDiagnosticsAttachmentsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anhänge warten',
      one: '1 Anhang wartet',
      zero: 'Keine wartenden Anhänge',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsAttachmentsFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anhänge fehlgeschlagen',
      one: '1 Anhang fehlgeschlagen',
      zero: 'Keine fehlgeschlagenen Anhänge',
    );
    return '$_temp0';
  }

  @override
  String get syncDiagnosticsCreate => 'Erstellen';

  @override
  String get syncDiagnosticsUpdate => 'Aktualisieren';

  @override
  String get syncDiagnosticsDelete => 'Löschen';

  @override
  String syncDiagnosticsMutation(String operation, String entity) {
    return '$operation: $entity';
  }

  @override
  String syncDiagnosticsQueued(String relativeTime) {
    return 'Eingereiht: $relativeTime';
  }

  @override
  String syncDiagnosticsFailedAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nach $count Versuchen fehlgeschlagen',
      one: 'Nach 1 Versuch fehlgeschlagen',
      zero: 'Vor dem ersten Versuch fehlgeschlagen',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsConflictResolved(String entity, String kind) {
    return 'Konflikt bei „$entity“ gelöst ($kind)';
  }

  @override
  String syncDiagnosticsConflictWinner(String relativeTime, String winner) {
    return 'Gelöst: $relativeTime · $winner hat Vorrang';
  }

  @override
  String get syncDiagnosticsEntityItem => 'Element';

  @override
  String get syncDiagnosticsEntitySpoolUse => 'Spulenverbrauch';

  @override
  String get syncDiagnosticsEntitySpoolWeight => 'Spulengewicht';

  @override
  String get syncDiagnosticsEntityMeterReading => 'Zählerstand';

  @override
  String get syncDiagnosticsEntityMaintenance => 'Wartung';

  @override
  String get syncDiagnosticsEntityRecipe => 'Rezept';

  @override
  String get syncDiagnosticsEntityTemplate => 'Vorlage';

  @override
  String get syncDiagnosticsEntityWardrobeItem => 'Kleidungsstück';

  @override
  String get syncDiagnosticsConflictServerNewer => 'Serverversion neuer';

  @override
  String get syncDiagnosticsConflictLocalNewer => 'lokale Version neuer';

  @override
  String get syncDiagnosticsConflictServerRemoved => 'auf dem Server entfernt';

  @override
  String get syncDiagnosticsConflictLocalRemoved => 'lokal entfernt';

  @override
  String get syncDiagnosticsConflictMerged => 'zusammengeführt';

  @override
  String get syncDiagnosticsConflictIdempotency =>
      'Synchronisierung unterschiedlich erfasst';

  @override
  String get syncDiagnosticsJustNow => 'gerade eben';

  @override
  String syncDiagnosticsMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Minuten',
      one: 'vor 1 Minute',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Stunden',
      one: 'vor 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String syncDiagnosticsDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get notifierTestAction => 'Benachrichtigung testen';

  @override
  String get notifierIsInactive => 'Inaktiv';

  @override
  String get adminSupportIconGithub => 'GitHub';

  @override
  String get adminSupportIconPaypal => 'PayPal';

  @override
  String get adminAiSaveError =>
      'Die KI-Konfiguration konnte nicht gespeichert werden.';

  @override
  String get adminAiSubtitle =>
      'Prüfe und bearbeite die vom Server bereitgestellten KI- und MCP-Optionen.';

  @override
  String get adminAuthActionError =>
      'Die Änderung am Authentifizierungsanbieter konnte nicht abgeschlossen werden.';

  @override
  String adminAuthProviderMetadata(String clientId, String status) {
    return '$clientId · $status';
  }

  @override
  String get adminAuthSubtitle =>
      'Verwalte die OIDC-Anbieter für die Anmeldung an dieser Instanz.';

  @override
  String get adminBackToDashboard => 'Zurück zum Dashboard';

  @override
  String get adminBackupActionError =>
      'Die Sicherungsaktion konnte nicht abgeschlossen werden.';

  @override
  String adminBackupFileMetadata(String size, String date) {
    return '$size · $date';
  }

  @override
  String get adminBackupLoadError =>
      'Die Sicherungsdateien konnten nicht geladen werden.';

  @override
  String get adminBackupNoNextRun => 'Kein nächster Lauf geplant';

  @override
  String get adminBackupSchedulesEmptyBody =>
      'Füge einen Zeitplan hinzu, um Sicherungen automatisch zu erstellen.';

  @override
  String get adminBackupSchedulesEmptyHeading => 'Keine Sicherungszeitpläne';

  @override
  String get adminBackupSchedulesLoadError =>
      'Die Sicherungszeitpläne konnten nicht geladen werden.';

  @override
  String adminBackupSizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String get adminBackupSubtitle =>
      'Exportiere, stelle wieder her und plane geschützte Instanzsicherungen.';

  @override
  String get adminBrandingLogoReady =>
      'Das ausgewählte Logo wird beim Speichern hochgeladen.';

  @override
  String get adminBrandingLogoSemanticLabel => 'Aktuelles Instanzlogo';

  @override
  String get adminBrandingSaveError =>
      'Die Branding-Einstellungen konnten nicht gespeichert werden.';

  @override
  String get adminBrandingSubtitle =>
      'Lege die öffentliche Identität, Links und das Logo dieser Instanz fest.';

  @override
  String get adminCollectionActionError =>
      'Die Änderung an der Sammlung konnte nicht abgeschlossen werden.';

  @override
  String adminCollectionMetadata(String owner, String members) {
    return '$owner · $members';
  }

  @override
  String get adminCollectionOwnerUnknown => 'Besitzer nicht verfügbar';

  @override
  String get adminCollectionsSubtitle =>
      'Prüfe Instanzsammlungen, Mitgliedschaften und Datenlöschungen.';

  @override
  String get adminFileUploadUnavailable =>
      'Der Datei-Upload ist auf dieser Plattform nicht verfügbar.';

  @override
  String get adminHelpLinksDescription =>
      'Lege die Ziele für Dokumentation, Fehlerberichte und Funktionswünsche fest.';

  @override
  String get adminInstanceFeaturesDescription =>
      'Wähle aus, welche instanzweiten Produktfunktionen verfügbar sind.';

  @override
  String get adminInstanceLimitsDescription =>
      'Lege nicht negative Grenzwerte für neue und bestehende Konten fest.';

  @override
  String get adminInstanceLocalizationDescription =>
      'Lege die Standardwährung und -zeitzone der Instanz fest.';

  @override
  String get adminInstanceRegistrationDescription =>
      'Bestimme, wer sich registrieren darf und welche Anmeldeschutzmaßnahmen erforderlich sind.';

  @override
  String get adminInstanceSettingsSubtitle =>
      'Verwalte Registrierung, Standardwerte, Grenzwerte und instanzweite Funktionen.';

  @override
  String get adminInstanceSubscriptionsDescription =>
      'Aktiviere Abonnements und lege die Kulanzfrist für Konten fest.';

  @override
  String get adminLandingPageSaveError =>
      'Die Landingpage konnte nicht gespeichert werden.';

  @override
  String get adminLandingPageSubtitle =>
      'Bearbeite den öffentlichen HTML-Inhalt vor der Anmeldung.';

  @override
  String get adminLinkIcon => 'Symbol';

  @override
  String get adminMcpAccessLevelDescription =>
      'Wähle die höchste Berechtigungsstufe für MCP-Clients.';

  @override
  String get adminMcpAdminOperationsDescription =>
      'Erlaube MCP-Clients, Verwaltungsaktionen für die Instanz anzufordern.';

  @override
  String get adminMcpConfigurationSubtitle =>
      'Steuere den Laufzeitzugriff auf den MCP-Dienst der Instanz.';

  @override
  String get adminMcpRuntimeDescription =>
      'Schalte den MCP-Dienst der Instanz ein oder aus.';

  @override
  String get adminMcpRuntimeSection => 'MCP-Dienst';

  @override
  String get adminModuleActionError =>
      'Der Modulstatus konnte nicht geändert werden.';

  @override
  String get adminModulesSubtitle =>
      'Steuere, welche Servermodule für diese Instanz aktiv sind.';

  @override
  String get adminRemoveMemberError =>
      'Das Mitglied konnte nicht aus der Sammlung entfernt werden.';

  @override
  String get adminRoleEditor => 'Bearbeiter';

  @override
  String get adminRoleOwner => 'Besitzer';

  @override
  String get adminRoleViewer => 'Betrachter';

  @override
  String get adminSubscriptionsSubtitle =>
      'Verwalte Abonnementstufen und weise sie Benutzern zu.';

  @override
  String get adminSupportLinksDescription =>
      'Füge öffentliche Supportziele hinzu, die in der App angezeigt werden.';

  @override
  String get adminSupportLinksEmpty =>
      'Es wurden noch keine Supportlinks hinzugefügt.';

  @override
  String get adminSupportLinksLoadError =>
      'Die Supportlinks konnten nicht geladen werden.';

  @override
  String get adminSupportLinksSaveError =>
      'Die Supportlinks konnten nicht gespeichert werden.';

  @override
  String get adminSupportLinksSaved => 'Supportlinks gespeichert.';

  @override
  String get adminSupportLinksSubtitle =>
      'Verwalte Hilfe- und Supportziele für diese Instanz.';

  @override
  String get adminAuthAllowedDomains => 'Erlaubte E-Mail-Domains';

  @override
  String get adminAuthAllowedDomainsHelper =>
      'Mit Kommas trennen. Leer lassen, um jede Domain zu erlauben.';

  @override
  String get adminAuthAuthUrl => 'Autorisierungs-URL';

  @override
  String get adminAuthAutoRedirect => 'Direkt zu diesem Anbieter weiterleiten';

  @override
  String get adminAuthAutoRedirectHelper =>
      'Die Anmeldeseite überspringen und direkt zum Anbieter wechseln.';

  @override
  String get adminAuthAutoRegister => 'Konten automatisch anlegen';

  @override
  String get adminAuthAutoRegisterHelper =>
      'Neue Nutzer erhalten bei der ersten Anmeldung ein Konto.';

  @override
  String get adminAuthButtonText => 'Text der Anmeldeschaltfläche';

  @override
  String get adminAuthClientSecretKeep =>
      'Leer lassen, um das aktuelle Secret zu behalten.';

  @override
  String get adminAuthCreated => 'Anbieter hinzugefügt.';

  @override
  String adminAuthDeleteNamedTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get adminAuthDeleted => 'Anbieter gelöscht.';

  @override
  String get adminAuthDisableInstead => 'Stattdessen deaktivieren';

  @override
  String get adminAuthDisabledInstead =>
      'Anbieter deaktiviert. Verknüpfte Konten bleiben erhalten.';

  @override
  String get adminAuthIssuerUrl => 'Aussteller-URL';

  @override
  String get adminAuthLinkedUsersBody =>
      'Einige Nutzer melden sich über diesen Anbieter an, daher kann er nicht gelöscht werden. Stattdessen deaktivieren? Ihre Konten bleiben erhalten.';

  @override
  String get adminAuthLinkedUsersTitle => 'Anbieter wird verwendet';

  @override
  String get adminAuthPresetCustom => 'Benutzerdefiniertes OAuth 2.0';

  @override
  String get adminAuthPresetGithub => 'GitHub';

  @override
  String get adminAuthPresetGoogle => 'Google';

  @override
  String get adminAuthPresetOidc => 'OpenID Connect';

  @override
  String get adminAuthProviderType => 'Anbietertyp';

  @override
  String get adminAuthRedirectUrl => 'Weiterleitungs-URL';

  @override
  String get adminAuthRedirectUrlHelper =>
      'Diese URL beim Anbieter registrieren.';

  @override
  String get adminAuthScopes => 'Scopes';

  @override
  String get adminAuthScopesHelper =>
      'Mit Leerzeichen trennen. Leer lassen für die Standardwerte des Anbieters.';

  @override
  String get adminAuthSlug => 'Kennung';

  @override
  String get adminAuthSlugHelper =>
      'Kleinbuchstaben, Ziffern und Bindestriche. Teil der Anmelde-URL; kann später nicht geändert werden.';

  @override
  String get adminAuthSlugInvalid =>
      'Kleinbuchstaben, Ziffern und Bindestriche verwenden.';

  @override
  String adminAuthToggleSemantics(String name) {
    return '$name aktivieren';
  }

  @override
  String get adminAuthTokenUrl => 'Token-URL';

  @override
  String get adminAuthUpdated => 'Anbieter aktualisiert.';

  @override
  String get adminAuthUserinfoUrl => 'Benutzerinfo-URL';

  @override
  String get adminBackupActionsHint =>
      'Sicherungen umfassen die Sammlung, die du gerade verwendest.';

  @override
  String get adminBackupCancelJob => 'Abbrechen';

  @override
  String get adminBackupDayOfMonth => 'Tag im Monat';

  @override
  String get adminBackupDayOfMonthHelper =>
      'Die Tage 29 bis 31 sind nicht verfügbar, damit jeder Monat läuft.';

  @override
  String adminBackupDayOfMonthValue(int day) {
    return 'Tag $day';
  }

  @override
  String get adminBackupDayOfWeek => 'Wochentag';

  @override
  String get adminBackupDeleted => 'Sicherung gelöscht.';

  @override
  String adminBackupDestinationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zusätzliche Ziele',
      one: '1 zusätzliches Ziel',
      zero: 'Auf dem Server gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get adminBackupDestinationsNote =>
      'Externe Ziele (S3, WebDAV, Google Drive) werden in der Web-Verwaltung gepflegt und bleiben erhalten, wenn du hier einen Zeitplan bearbeitest.';

  @override
  String get adminBackupExportDone => 'Sicherung erstellt.';

  @override
  String get adminBackupFrequency => 'Häufigkeit';

  @override
  String get adminBackupFrequencyDaily => 'Täglich';

  @override
  String get adminBackupFrequencyMonthly => 'Monatlich';

  @override
  String get adminBackupFrequencyWeekly => 'Wöchentlich';

  @override
  String get adminBackupImportDone => 'Wiederherstellung abgeschlossen.';

  @override
  String get adminBackupImporting => 'Wird wiederhergestellt…';

  @override
  String get adminBackupIncludeAttachments => 'Anhänge einschließen';

  @override
  String get adminBackupInvalidArchive =>
      'Diese Datei ist keine gültige Hoomi-Sicherung.';

  @override
  String get adminBackupJobFailed =>
      'Der Sicherungsauftrag ist fehlgeschlagen.';

  @override
  String get adminBackupJobRunning =>
      'Es läuft bereits eine Sicherung oder Wiederherstellung. Versuche es erneut, wenn sie abgeschlossen ist.';

  @override
  String get adminBackupJobUnknown =>
      'Der Auftrag konnte nicht weiter verfolgt werden. Zum Aktualisieren ziehen, um das Ergebnis zu prüfen.';

  @override
  String get adminBackupJobWarnings => 'Mit Warnungen abgeschlossen.';

  @override
  String adminBackupLastRun(String date) {
    return 'Zuletzt ausgeführt $date';
  }

  @override
  String get adminBackupNeverRun => 'Noch nicht ausgeführt';

  @override
  String get adminBackupOwnerOnly =>
      'Nur der Eigentümer der Sammlung kann Sicherungen verwalten.';

  @override
  String get adminBackupRestoreConfirmAction => 'Daten ersetzen';

  @override
  String adminBackupRestoreConfirmBody(String file) {
    return 'Alle aktuellen Daten dieser Sammlung werden gelöscht und durch den Inhalt von $file ersetzt. Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get adminBackupRestoreConfirmTitle => 'Alle Daten ersetzen?';

  @override
  String get adminBackupRetention => 'Aufzubewahrende Sicherungen';

  @override
  String get adminBackupRetentionHelper =>
      'Zwischen 1 und 100. Ältere Sicherungen werden entfernt.';

  @override
  String get adminBackupScheduleDeleted => 'Zeitplan gelöscht.';

  @override
  String get adminBackupScheduleEnabled => 'Zeitplan aktiv';

  @override
  String get adminBackupScheduleSaved => 'Zeitplan gespeichert.';

  @override
  String get adminBackupScheduledBadge => 'Geplant';

  @override
  String get adminBackupStrategyMergeHelp =>
      'Fügt Einträge aus der Sicherung hinzu und behält vorhandene Daten.';

  @override
  String get adminBackupStrategyReplaceHelp =>
      'Löscht die aktuellen Daten und stellt dann die Sicherung wieder her. Kann nicht rückgängig gemacht werden.';

  @override
  String get adminBackupTimeOfDay => 'Uhrzeit (UTC)';

  @override
  String adminBackupTimeUtc(String time) {
    return '$time UTC';
  }

  @override
  String get adminBrandingLogoFormats => 'PNG-, JPEG- oder WebP-Bild.';

  @override
  String get adminBrandingLogoRemoved => 'Logo entfernt.';

  @override
  String get adminBrandingSaved => 'Branding gespeichert.';

  @override
  String get adminErrorForbidden => 'Dafür fehlt dir die Berechtigung.';

  @override
  String get adminErrorOffline =>
      'Du bist offline. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get adminInstanceMaintenanceDescription =>
      'Plane ein wöchentliches einstündiges Zeitfenster für Updates.';

  @override
  String get adminInstanceMaintenanceSection => 'Wartungsfenster';

  @override
  String get adminInstanceSecurityDescription =>
      'Lege fest, wie lange Sicherheitsereignisse aufbewahrt werden.';

  @override
  String get adminInstanceSecuritySection => 'Sicherheitsereignisse';

  @override
  String get adminKeepEditing => 'Weiter bearbeiten';

  @override
  String get adminLandingPageModeCode => 'Eigenes HTML';

  @override
  String get adminLandingPageModeDescription =>
      'Lege fest, was Besucher vor der Anmeldung sehen.';

  @override
  String get adminLandingPageModeLabel => 'Seitentyp';

  @override
  String get adminLandingPageModeVisual => 'Standardlayout';

  @override
  String get adminLandingPageSanitizedNote =>
      'Skripte, Event-Handler und eingebettete Frames werden beim Speichern entfernt.';

  @override
  String get adminLandingPageSaved => 'Startseite gespeichert.';

  @override
  String get adminLandingPageVisualHelper =>
      'Hero-Bereich, Funktionen und Handlungsaufforderung. Die Texte werden in der Web-Verwaltung bearbeitet.';

  @override
  String get adminMaintenanceBanner => 'Vor der Wartung ein Banner anzeigen';

  @override
  String get adminMaintenanceDay => 'Tag';

  @override
  String get adminMaintenanceEnabled => 'Wartungsfenster aktivieren';

  @override
  String get adminMaintenanceTime => 'Startzeit (UTC)';

  @override
  String get adminMaintenanceTimeInvalid =>
      '24-Stunden-Format HH:MM verwenden, zum Beispiel 02:00.';

  @override
  String get adminMcpAccessFull => 'Vollzugriff';

  @override
  String get adminMcpAccessFullHelp => 'Daten lesen, ändern und löschen.';

  @override
  String get adminMcpAccessReadOnly => 'Nur lesen';

  @override
  String get adminMcpAccessReadOnlyHelp =>
      'KI-Assistenten können Daten abrufen, aber nicht ändern.';

  @override
  String get adminMcpAccessReadWrite => 'Lesen und schreiben';

  @override
  String get adminMcpAccessReadWriteHelp =>
      'Daten lesen sowie Einträge anlegen oder ändern.';

  @override
  String get adminMcpApiKeysBody =>
      'KI-Assistenten verbinden sich mit persönlichen API-Schlüsseln. Jeder Schlüssel kann weiter eingeschränkt werden.';

  @override
  String get adminMcpApiKeysTitle => 'API-Schlüssel';

  @override
  String get adminMcpManageApiKeys => 'API-Schlüssel verwalten';

  @override
  String get adminMcpScopeNote =>
      'Gilt für die Sammlung, die du gerade verwendest.';

  @override
  String get adminModuleNotInPlan => 'Nicht im aktuellen Tarif enthalten';

  @override
  String get adminModuleRequired => 'Erforderlich';

  @override
  String get adminPositiveIntegerError => 'Gib eine ganze Zahl ab 1 ein.';

  @override
  String get adminReplaceLogo => 'Logo ersetzen';

  @override
  String get adminScopeActiveCollection =>
      'Änderungen gelten für die Sammlung, die du gerade verwendest.';

  @override
  String get adminSecurityExportBeforePurge =>
      'Ereignisse vor dem Löschen exportieren';

  @override
  String get adminSecurityRetentionDays => 'Ereignisse aufbewahren (Tage)';

  @override
  String get adminStorageLimitHelper => 'In MB. 0 bedeutet unbegrenzt.';

  @override
  String adminSupportLinkNumber(int number) {
    return 'Link $number';
  }

  @override
  String get adminTierActionError =>
      'Die Änderung an der Abonnementstufe konnte nicht abgeschlossen werden.';

  @override
  String adminTierMonthlyPrice(String price) {
    return '$price pro Monat';
  }

  @override
  String get adminUnblockActionError =>
      'Die Entsperranfrage konnte nicht abgeschlossen werden.';

  @override
  String get adminUnblockSubtitle =>
      'Prüfe Anfragen zu gesperrten Konten und dokumentiere eine Entscheidung.';

  @override
  String get adminUserActionError =>
      'Die Änderung am Benutzerkonto konnte nicht abgeschlossen werden.';

  @override
  String adminUserMetadata(String email, String role) {
    return '$email · $role';
  }

  @override
  String get adminUserSubscriptionActionError =>
      'Die Änderung am Benutzerabonnement konnte nicht abgeschlossen werden.';

  @override
  String get adminUsersSubtitle =>
      'Suche Benutzer und verwalte ihren Zugriff und ihre Instanzrolle.';

  @override
  String get adminFilterAll => 'Alle';

  @override
  String get adminUsersFilterBlocked => 'Gesperrt';

  @override
  String get adminNoMatchesHeading => 'Keine Treffer';

  @override
  String get adminNoExpirationUnsupported =>
      'Ein bestehendes Ablaufdatum kann verschoben, aber nicht entfernt werden.';

  @override
  String get adminUsersFilterSuperusers => 'Admins';

  @override
  String get adminUsersSort => 'Benutzer sortieren';

  @override
  String get adminUsersSortName => 'Name';

  @override
  String get adminUsersSortEmail => 'E-Mail';

  @override
  String get adminUsersSortNewest => 'Neueste zuerst';

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Benutzer',
      one: '1 Benutzer',
    );
    return '$_temp0';
  }

  @override
  String get adminUserBadgeSuperuser => 'Admin';

  @override
  String get adminUserBadge2fa => '2FA aktiv';

  @override
  String get adminUserBadgeYou => 'Du';

  @override
  String adminUserMembership(String collection, String role) {
    return '$collection ($role)';
  }

  @override
  String get adminUserNoCollections => 'In keiner Sammlung';

  @override
  String adminBlockUserNamedTitle(String name) {
    return '$name sperren?';
  }

  @override
  String get adminBlockUserNamedBody =>
      'Die Person wird überall abgemeldet und kann Hoomi erst wieder nutzen, wenn du sie entsperrst.';

  @override
  String adminUnblockUserNamedTitle(String name) {
    return '$name entsperren?';
  }

  @override
  String get adminUnblockUserNamedBody =>
      'Die Person kann sich sofort wieder anmelden.';

  @override
  String adminDeleteUserNamedTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get adminDeleteUserNamedBody =>
      'Konto und persönliche Daten werden endgültig entfernt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get adminUserBlocked => 'Benutzer gesperrt';

  @override
  String get adminUserUnblocked => 'Benutzer entsperrt';

  @override
  String get adminUserDeleted => 'Benutzer gelöscht';

  @override
  String get adminUnblockFilterPending => 'Offen';

  @override
  String get adminUnblockFilterApproved => 'Genehmigt';

  @override
  String get adminUnblockFilterDenied => 'Abgelehnt';

  @override
  String adminUnblockRequestedOn(String date) {
    return 'Angefragt am $date';
  }

  @override
  String adminUnblockAdminReason(String reason) {
    return 'Angegebener Grund: $reason';
  }

  @override
  String get adminUnblockApprovedToast =>
      'Anfrage genehmigt. Die Person kann sich wieder anmelden.';

  @override
  String get adminUnblockDeniedToast => 'Anfrage abgelehnt';

  @override
  String get adminUnblockNoneHeading => 'Keine Anfragen';

  @override
  String get adminUnblockNoneBody =>
      'Keine Entsperranfragen passen zu diesem Filter.';

  @override
  String get adminUnblockDenyHelper => 'Die Person sieht diesen Grund.';

  @override
  String get adminCollectionsSearch => 'Sammlungen durchsuchen';

  @override
  String adminCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sammlungen',
      one: '1 Sammlung',
    );
    return '$_temp0';
  }

  @override
  String adminCollectionCreatedOn(String date) {
    return 'Erstellt am $date';
  }

  @override
  String get adminCollectionRequires2fa => '2FA erforderlich';

  @override
  String adminDeleteCollectionNamedTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get adminCollectionDeleted => 'Sammlung gelöscht';

  @override
  String get adminMemberChangeRole => 'Rolle ändern';

  @override
  String adminMemberChangeRoleTitle(String name) {
    return 'Rolle für $name';
  }

  @override
  String get adminRolesLoadError => 'Rollen konnten nicht geladen werden.';

  @override
  String get adminMemberRoleUpdated => 'Rolle aktualisiert';

  @override
  String get adminMemberRoleUpdateError =>
      'Die Rolle konnte nicht geändert werden.';

  @override
  String get adminMemberRemoved => 'Mitglied entfernt';

  @override
  String get adminTierFree => 'Kostenlos';

  @override
  String adminTierPriceInterval(String price, String interval) {
    return '$price · $interval';
  }

  @override
  String get adminBillingNone => 'Kein Abrechnungszeitraum';

  @override
  String get adminBillingMonthly => 'Monatlich';

  @override
  String get adminBillingQuarterly => 'Vierteljährlich';

  @override
  String get adminBillingAnnual => 'Jährlich';

  @override
  String get adminBillingLifetime => 'Lebenslang';

  @override
  String get adminTierBadgeDefault => 'Standard';

  @override
  String get adminTierBadgeTrial => 'Testphase';

  @override
  String get adminTierBadgeInactive => 'Inaktiv';

  @override
  String get adminTierUnlimited => 'Unbegrenzt';

  @override
  String adminTierLimitValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get adminTierLimitCollections => 'Sammlungen';

  @override
  String get adminTierLimitMembers => 'Mitglieder pro Sammlung';

  @override
  String get adminTierLimitGuests => 'Gäste pro Sammlung';

  @override
  String get adminTierLimitStorageMb => 'Speicher (MB)';

  @override
  String get adminTierLimitAiCalls => 'KI-Aufrufe pro Monat';

  @override
  String get adminTierLimitApiPerMinute => 'API-Anfragen pro Minute';

  @override
  String get adminTierLimitApiPerHour => 'API-Anfragen pro Stunde';

  @override
  String get adminTierTrialDays => 'Testphase (Tage)';

  @override
  String get adminTierSectionDetails => 'Details';

  @override
  String get adminTierSectionPricing => 'Preis';

  @override
  String get adminTierSectionLimits => 'Limits';

  @override
  String get adminTierSectionOptions => 'Optionen';

  @override
  String get adminTierSlug => 'Kurzname';

  @override
  String get adminTierSlugHelper =>
      'Kleinbuchstaben, Zahlen und Bindestriche, z. B. pro-plan.';

  @override
  String get adminTierSlugError =>
      'Nur Kleinbuchstaben, Zahlen und Bindestriche verwenden.';

  @override
  String get adminTierDescription => 'Beschreibung';

  @override
  String get adminTierCurrency => 'Währung';

  @override
  String get adminTierCurrencyError =>
      'Gib einen dreistelligen Währungscode ein, z. B. EUR.';

  @override
  String get adminTierBillingInterval => 'Abrechnungszeitraum';

  @override
  String get adminTierLimitsHelper => '0 bedeutet unbegrenzt.';

  @override
  String get adminTierActive => 'Aktiv';

  @override
  String get adminTierActiveHelper =>
      'Nur aktive Stufen können Benutzern zugewiesen werden.';

  @override
  String get adminTierDefault => 'Standardstufe';

  @override
  String get adminTierDefaultHelper => 'Neue Benutzer erhalten diese Stufe.';

  @override
  String get adminTierTrial => 'Teststufe';

  @override
  String get adminTierTrialHelper => 'Endet nach der Testphase.';

  @override
  String get adminTierSortOrder => 'Reihenfolge';

  @override
  String get adminWholeNumberError => 'Gib eine ganze Zahl ab 0 ein.';

  @override
  String get adminTierCreated => 'Stufe erstellt';

  @override
  String get adminTierSaved => 'Stufe gespeichert';

  @override
  String get adminTierDeactivated =>
      'Stufe gelöscht. Bestehende Benutzer behalten sie.';

  @override
  String adminDeleteTierNamedTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get adminDeleteTierSoftBody =>
      'Diese Stufe kann niemandem mehr neu zugewiesen werden. Benutzer, die sie haben, behalten sie, bis du ihr Abo änderst.';

  @override
  String get adminManageSubscription => 'Abo verwalten';

  @override
  String get adminNoSubscription => 'Kein Abo';

  @override
  String adminSubscriptionExpires(String date) {
    return 'Läuft ab am $date';
  }

  @override
  String get adminSubscriptionNeverExpires => 'Läuft nie ab';

  @override
  String get adminSubscriptionStripe => 'Abrechnung über Stripe';

  @override
  String get adminSubStatusActive => 'Aktiv';

  @override
  String get adminSubStatusTrial => 'Testphase';

  @override
  String get adminSubStatusExpired => 'Abgelaufen';

  @override
  String get adminSubStatusCancelled => 'Gekündigt';

  @override
  String get adminSubStatusSuspended => 'Pausiert';

  @override
  String get adminNoExpiration => 'Kein Ablaufdatum';

  @override
  String get adminExpiryDate => 'Ablaufdatum';

  @override
  String get adminChooseExpiryDate => 'Datum wählen';

  @override
  String get adminQuickAdd30Days => '+30 Tage';

  @override
  String get adminQuickAdd3Months => '+3 Monate';

  @override
  String get adminQuickAdd1Year => '+1 Jahr';

  @override
  String get adminSubscriptionNotes => 'Notizen';

  @override
  String get adminStripeManagedTitle => 'Abrechnung über Stripe';

  @override
  String get adminStripeManagedBody =>
      'Eine Änderung hier ändert nicht, was Stripe abrechnet.';

  @override
  String get adminChangeAnyway => 'Trotzdem ändern';

  @override
  String get adminSubscriptionUpdated => 'Abo aktualisiert';

  @override
  String get adminSelectAllVisible => 'Alle auswählen';

  @override
  String adminSelectUser(String name) {
    return '$name auswählen';
  }

  @override
  String get adminClearSelection => 'Auswahl aufheben';

  @override
  String adminBulkAssignTitle(String tier) {
    return '$tier den ausgewählten Benutzern zuweisen?';
  }

  @override
  String adminBulkAssignBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Benutzer erhalten diese Stufe.',
      one: '1 Benutzer erhält diese Stufe.',
    );
    return '$_temp0';
  }

  @override
  String adminBulkAssignDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stufe $count Benutzern zugewiesen',
      one: 'Stufe 1 Benutzer zugewiesen',
    );
    return '$_temp0';
  }

  @override
  String adminBulkAssignPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Benutzer konnten nicht aktualisiert werden und bleiben ausgewählt.',
      one: '1 Benutzer konnte nicht aktualisiert werden und bleibt ausgewählt.',
    );
    return '$_temp0';
  }

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get profileEditDescription =>
      'Ändere deinen Anzeigenamen und deine E-Mail-Adresse.';

  @override
  String get profileSecurityDescription =>
      'Verwalte Anmeldemethoden, Sitzungen und Kontosicherheit.';

  @override
  String profileAccountOverviewSemantics(String name, String email) {
    return 'Konto von $name, $email';
  }

  @override
  String get securityPageDescription =>
      'Verwalte deine Anmeldung, prüfe Kontoaktivitäten und schütze deine Daten.';

  @override
  String get securityAuthenticationSection => 'Anmeldesicherheit';

  @override
  String get securityActivitySection => 'Aktivität und Konto';

  @override
  String get securityActionError =>
      'Hoomi konnte diese Sicherheitsaktion nicht abschließen. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get securitySessionsRetry => 'Sitzungen neu laden';

  @override
  String get securityEventsRetry => 'Ereignisse neu laden';

  @override
  String get securityEventLoginSuccess => 'Erfolgreiche Anmeldung';

  @override
  String get securityEventUnknown => 'Sicherheitsaktivität';

  @override
  String get securityPasskeyUnavailable =>
      'Die Passkey-Verwaltung ist in dieser App noch nicht verfügbar.';

  @override
  String get authSocialDivider => 'oder weiter mit';

  @override
  String authSocialContinueWith(String provider) {
    return 'Weiter mit $provider';
  }

  @override
  String get authSocialSso => 'Mit Single Sign-On anmelden';

  @override
  String get authSocialLoginFailed =>
      'Die Anmeldung über diesen Anbieter wurde nicht abgeschlossen. Bitte versuche es erneut.';

  @override
  String get authSocialOpenFailed =>
      'Der Browser konnte nicht geöffnet werden.';

  @override
  String get profileReauthTitle => 'Bestätige, dass du es bist';

  @override
  String get profileReauthBody =>
      'Gib dein Passwort oder einen Zwei-Faktor-Code ein, um fortzufahren.';

  @override
  String get profileReauthPassword => 'Passwort';

  @override
  String get profileReauthCode => '2FA- oder Wiederherstellungscode';

  @override
  String get profileReauthUseCode =>
      'Stattdessen 2FA- oder Wiederherstellungscode verwenden';

  @override
  String get profileReauthUsePassword => 'Stattdessen Passwort verwenden';

  @override
  String get profileReauthWrong => 'Das hat nicht gepasst. Versuche es erneut.';

  @override
  String get profileReauthConfirm => 'Bestätigen';

  @override
  String get profileEmailTaken =>
      'Diese E-Mail-Adresse wird bereits von einem anderen Konto verwendet.';

  @override
  String get profileSessionsSignOutOthers => 'Alle anderen Geräte abmelden';

  @override
  String get profileSessionsSignOutOthersBody =>
      'Alle anderen Geräte, die bei deinem Konto angemeldet sind, werden abgemeldet. Dieses Gerät bleibt angemeldet.';

  @override
  String profileSessionsSignedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte abgemeldet.',
      one: '1 Gerät abgemeldet.',
      zero: 'Keine anderen Geräte waren angemeldet.',
    );
    return '$_temp0';
  }

  @override
  String get profileEventsShowMore => 'Ältere Ereignisse anzeigen';

  @override
  String get profileEventEmailChanged => 'E-Mail-Adresse geändert';

  @override
  String get profileEventSessionRevoked => 'Sitzung abgemeldet';

  @override
  String get profileEventLoginFailed => 'Fehlgeschlagener Anmeldeversuch';

  @override
  String get profileEventPasskeyAdded => 'Passkey hinzugefügt';

  @override
  String get profileEventPasskeyRemoved => 'Passkey entfernt';

  @override
  String get profilePasskeyAddOnWeb =>
      'Um einen Passkey hinzuzufügen, öffne Hoomi im Webbrowser.';

  @override
  String get profilePasskeyUnnamed => 'Passkey';

  @override
  String profilePasskeyLastUsed(String date) {
    return 'Zuletzt verwendet am $date';
  }

  @override
  String profilePasskeyAddedOn(String date) {
    return 'Hinzugefügt am $date';
  }

  @override
  String get profilePasskeyRename => 'Umbenennen';

  @override
  String get profilePasskeyRenameTitle => 'Passkey umbenennen';

  @override
  String get profilePasskeyNameLabel => 'Name';

  @override
  String get profilePasskeyRemove => 'Entfernen';

  @override
  String get profilePasskeyRemoveTitle => 'Diesen Passkey entfernen?';

  @override
  String get profilePasskeyRemoveBody =>
      'Du kannst dich damit nicht mehr anmelden.';

  @override
  String get profilePasskeyRemoved => 'Passkey entfernt.';

  @override
  String get profilePasskeyRenamed => 'Passkey umbenannt.';

  @override
  String get profileLinkAccount => 'Weiteres Konto verknüpfen';

  @override
  String get profileLinkAccountPick => 'Wähle einen Anbieter zum Verknüpfen';

  @override
  String get profileLinkOpenFailed =>
      'Die Verknüpfung konnte nicht gestartet werden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get profileLinkSuccess => 'Konto verknüpft.';

  @override
  String get profileLinkAlreadyLinked =>
      'Dieses Konto ist bereits mit einem Hoomi-Benutzer verknüpft.';

  @override
  String get profileLinkFailed =>
      'Die Verknüpfung wurde nicht abgeschlossen. Bitte versuche es erneut.';

  @override
  String get securityDeleteAccountEmailLabel => 'E-Mail-Adresse des Kontos';

  @override
  String get securityDeleteAccountError =>
      'Hoomi konnte dein Konto nicht löschen. Dein Konto und deine Daten wurden nicht verändert.';

  @override
  String get securityDisableTotpTitle => 'Authentifizierungs-App entfernen?';

  @override
  String get securityDisableTotpBody =>
      'Du kannst dich danach nicht mehr mit Authentifizierungscodes anmelden. Stelle sicher, dass eine andere Anmeldemethode verfügbar ist.';

  @override
  String get securityDisableTotpConfirm => 'Authentifizierungs-App entfernen';

  @override
  String get securityCopied => 'In die Zwischenablage kopiert.';

  @override
  String get utilitiesMeterFormSectionBasicTitle => 'Basisdaten';

  @override
  String get utilitiesMeterFormSectionBasicDesc =>
      'Kerninformationen über diesen Zähler.';

  @override
  String get utilitiesMeterFormSectionIdTitle => 'Identifikation';

  @override
  String get utilitiesMeterFormSectionIdDesc =>
      'Optionale Details zur Identifikation dieses Zählers.';

  @override
  String get utilitiesMeterFormSectionCustomTitle => 'Personalisierung';

  @override
  String get utilitiesMeterFormSectionCustomDesc =>
      'Aussehen und persönliche Notizen.';

  @override
  String get expensesFormTemplateSelector => 'Vorlage verwenden';

  @override
  String get expensesFormTemplateNone => 'Aus Vorlage starten';

  @override
  String get expensesFormAccountNone => 'Konto auswählen';

  @override
  String get expensesFormCategoryNone => 'Keine';

  @override
  String get expensesFormDestAccountLabel => 'Empfängerkonto';

  @override
  String get expensesFormDestAmountLabel => 'Empfangsbetrag';

  @override
  String get expensesFormDateTimeLabel => 'Datum & Uhrzeit';

  @override
  String get expensesFormTimeLabel => 'Uhrzeit';

  @override
  String get expensesFormTagsLabel => 'Schlagwörter';

  @override
  String get expensesFormTagsAddAction => 'Schlagwort hinzufügen';

  @override
  String get expensesFormTagsEmpty => 'Keine Schlagwörter';

  @override
  String get expensesFormLocationTitle => 'Standort';

  @override
  String get expensesFormLocationSet => 'Standort gesetzt';

  @override
  String get expensesFormLocationLatitudeLabel => 'Breitengrad';

  @override
  String get expensesFormLocationLongitudeLabel => 'Längengrad';

  @override
  String get expensesFormLocationNameLabel => 'Standortname';

  @override
  String get expensesFormLocationClear => 'Standort löschen';

  @override
  String expensesFormCommentCounter(int count) {
    return '$count/1000';
  }

  @override
  String get expensesFormSplitToggle => 'Transaktion aufteilen';

  @override
  String get expensesFormSplitAddLine => 'Aufteilung hinzufügen';

  @override
  String get expensesFormSplitRemove => 'Entfernen';

  @override
  String get expensesFormSplitRemaining => 'Verbleibend';

  @override
  String get expensesFormSplitInvalidSum =>
      'Die Teilbeträge müssen dem Gesamtbetrag entsprechen';

  @override
  String expensesFormPicturesQueueUploadError(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bilder konnten nicht hochgeladen werden.',
      one: '1 Bild konnte nicht hochgeladen werden.',
      zero: 'Keine Bilder hochgeladen.',
    );
    return '$_temp0';
  }

  @override
  String get expensesFormSaveAndAddAnother =>
      'Speichern und weitere hinzufügen';

  @override
  String get txFormReceiptPlaceholder =>
      'Beleg hier ablegen oder fotografieren';

  @override
  String get expensesFormErrorAccountInvalid =>
      'Wählen Sie ein gültiges Transaktionskonto.';

  @override
  String get expensesFormErrorDestAccountSame =>
      'Empfängerkonto muss sich vom Senderkonto unterscheiden.';

  @override
  String get expensesFormErrorDestAmountInvalid =>
      'Geben Sie den Empfangsbetrag in der Empfangswährung ein.';

  @override
  String get expensesFormErrorDateInvalid =>
      'Wählen Sie ein gültiges Transaktionsdatum und eine Uhrzeit.';

  @override
  String get expensesCategoryTypeBoth => 'Beides';

  @override
  String get expensesCategoryTypeIncome => 'Nur Einnahmen';

  @override
  String get expensesCategoryTypeExpense => 'Nur Ausgaben';

  @override
  String get expensesCategoryTypeLabel => 'Gilt für';

  @override
  String get expensesFormTagsAddNew => 'Neuen Tag hinzufügen…';

  @override
  String get expensesFormTagsCreateError => 'Tag konnte nicht erstellt werden';

  @override
  String get expensesFormTagsNewTagHint => 'Neuer Tag-Name';

  @override
  String get expensesFormLocationUseGps => 'Meinen Standort verwenden';

  @override
  String get expensesFormLocationPickOnMap => 'Auf Karte auswählen';

  @override
  String get expensesFormLocationPickOnMapTitle =>
      'Tippe auf die Karte, um den Standort zu setzen';

  @override
  String get expensesFormLocationConfirmSelection =>
      'Diesen Standort verwenden';

  @override
  String get expensesFormLocationPermissionDenied =>
      'Standortberechtigung verweigert';

  @override
  String get expensesFormLocationPermissionOpenSettings =>
      'Einstellungen öffnen';

  @override
  String get expensesFormLocationGpsError =>
      'Standort konnte nicht ermittelt werden';

  @override
  String get expensesFormLocationGpsServiceOff => 'Standortdienste aktivieren';

  @override
  String get expensesFormLocationNotPicked => 'Nicht ausgewählt';

  @override
  String get expensesTransactionsAllApply => 'Anwenden';

  @override
  String get expensesTransactionsAllCalendarView => 'Kalender';

  @override
  String get expensesTransactionsAllClear => 'Auswahl aufheben';

  @override
  String get expensesTransactionsAllDateRangeError =>
      'Das Enddatum muss nach dem Startdatum liegen. Der Datumsfilter wird erst nach der Korrektur angewendet.';

  @override
  String get expensesTransactionsAllDeleteBody =>
      'Möchten Sie die ausgewählten Transaktionen wirklich löschen?';

  @override
  String get expensesTransactionsAllDeleteError =>
      'Löschen fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String expensesTransactionsAllDeleteSelected(int count) {
    return 'Löschen ($count)';
  }

  @override
  String get expensesTransactionsAllDeleteTitle => 'Transaktionen löschen';

  @override
  String get expensesTransactionsAllEmptyHeading =>
      'Keine passenden Transaktionen';

  @override
  String get expensesTransactionsAllExport => 'Exportieren';

  @override
  String get expensesExportConfirmBody =>
      'Alle passenden Transaktionen als CSV exportieren?';

  @override
  String expensesExportConfirmSelectedBody(int count) {
    return '$count ausgewählte Transaktionen als CSV exportieren?';
  }

  @override
  String expensesTagPickerMore(int count) {
    return '+$count weitere';
  }

  @override
  String get expensesTransactionsAllFilteredNet => 'Gefilterter Saldo';

  @override
  String get expensesTransactionsAllFiltersTitle => 'Filter';

  @override
  String get expensesTransactionsAllListView => 'Liste';

  @override
  String expensesTransactionsAllPageSize(int count) {
    return '$count / Seite';
  }

  @override
  String get expensesTransactionsAllReset => 'Filter zurücksetzen';

  @override
  String get expensesTransactionsAllSearch => 'Notiz, Händler oder Ort suchen';

  @override
  String expensesTransactionsAllSelected(int count) {
    return '$count ausgewählt';
  }

  @override
  String get expensesTransactionsAllSelectedCount => 'Ausgewählt';

  @override
  String expensesTransactionsAllShowing(int start, int end, int total) {
    return 'Zeige $start-$end von $total';
  }

  @override
  String get expensesTransactionsAllSortAmount => 'Betrag';

  @override
  String get expensesTransactionsAllSortAsc => 'Aufsteigend';

  @override
  String get expensesTransactionsAllSortDate => 'Datum';

  @override
  String get expensesTransactionsAllSortDesc => 'Absteigend';

  @override
  String get expensesTransactionsAllSortType => 'Typ';

  @override
  String get expensesTransactionsAllTagExcludeAll =>
      'Alle ausgewählten Tags ausschließen';

  @override
  String get expensesTransactionsAllTagExcludeAny =>
      'Übereinstimmende Tags ausschließen';

  @override
  String get expensesTransactionsAllTagMatchAll =>
      'Alle Tags müssen übereinstimmen';

  @override
  String get expensesTransactionsAllTagMatchAny => 'Ein beliebiges Tag';

  @override
  String get expensesTransactionsAllViewMode => 'Ansichtsmodus';

  @override
  String get expensesFilterAccountLabel => 'Konto';

  @override
  String get expensesFilterAccountAll => 'Alle Konten';

  @override
  String get expensesFilterCategoryLabel => 'Kategorie';

  @override
  String get expensesFilterCategoryAll => 'Alle Kategorien';

  @override
  String get expensesFilterTypeLabel => 'Typ';

  @override
  String get expensesFilterTypeAll => 'Alle Typen';

  @override
  String get expensesFilterDateAll => 'Alle Daten';

  @override
  String get expensesTotalsIncome => 'Einnahmen';

  @override
  String get expensesTotalsExpense => 'Ausgaben';

  @override
  String get expensesTotalsNet => 'Netto';

  @override
  String get expensesTableCommentColumn => 'Kommentar';

  @override
  String get expensesTableAccountColumn => 'Konto';

  @override
  String get expensesTableActionsColumn => 'Aktionen';

  @override
  String get expensesPaginationPrevious => 'Vorherige Seite';

  @override
  String get expensesPaginationNext => 'Nächste Seite';

  @override
  String get expensesFormDetailsSection => 'Details';

  @override
  String get templatesToolsImportTitle => 'Vorlagen importieren';

  @override
  String get templatesToolsExportTitle => 'Vorlagen exportieren';

  @override
  String get templatesToolsPickFile => 'JSON-Datei auswählen';

  @override
  String get templatesToolsNoFileSelected => 'Keine Datei ausgewählt.';

  @override
  String get templatesToolsExportShared => 'Export bereit zum Teilen';

  @override
  String get templatesToolsRuleBuilderTitle => 'Importregeln';

  @override
  String get templatesToolsRulePatternLabel => 'Zahlungspflichtiger';

  @override
  String get templatesToolsRulePatternHint => 'z. B. *amazon*';

  @override
  String get templatesToolsRulePatternRequired =>
      'Zahlungspflichtiger ist erforderlich.';

  @override
  String get templatesToolsRuleCategoryLabel => 'Kategorie (optional)';

  @override
  String get templatesToolsRulePriorityLabel => 'Priorität';

  @override
  String get templatesToolsRuleAdd => 'Regel hinzufügen';

  @override
  String get templatesToolsRuleEmpty => 'Noch keine Regeln.';

  @override
  String get templatesToolsRuleDelete => 'Regel löschen';

  @override
  String get templatesToolsPresetTitle => 'Tag-Vorlagen';

  @override
  String get templatesToolsPresetSubtitle =>
      'Vorgeschlagene Tags für eine Kategorie erstellen';

  @override
  String get templatesToolsPresetFood => 'Essen';

  @override
  String get templatesToolsPresetTransportation => 'Transport';

  @override
  String get templatesToolsPresetHealth => 'Gesundheit';

  @override
  String get templatesToolsPresetEntertainment => 'Unterhaltung';

  @override
  String get templatesToolsPresetHome => 'Haushalt';

  @override
  String get templatesToolsPresetCreate => 'Vorlage erstellen';

  @override
  String templatesToolsPresetCreated(int n) {
    return '$n Tags erstellt';
  }

  @override
  String get templatesToolsPresetAlreadyExists =>
      'Alle Tags für diese Vorlage existieren bereits.';

  @override
  String get templatesToolsPresetGroupLabel => 'Ziel-Tag-Gruppe';

  @override
  String get templatesToolsPresetGroupRequired =>
      'Bitte zuerst eine Tag-Gruppe auswählen.';

  @override
  String get templatesToolsClose => 'Schließen';

  @override
  String get expensesTagsSearchHint => 'Tags suchen...';

  @override
  String get expensesTagGroupsSearchHint => 'Tag-Gruppen suchen...';

  @override
  String get expensesTagGroupNoTags => 'Keine Tags in dieser Gruppe.';

  @override
  String get expensesDeleteTagBody =>
      'Dieser Tag wird dauerhaft gelöscht und von zugehörigen Elementen entfernt.';

  @override
  String get expensesTagViewModeList => 'Listenansicht';

  @override
  String get expensesTagViewModeGrid => 'Gitteransicht';

  @override
  String get locationsLoadErrorFull =>
      'Hoomi konnte die Orte nicht laden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get locationsReload => 'Orte neu laden';

  @override
  String get maintenanceNoItemsFound => 'Keine Gegenstände gefunden';

  @override
  String moduleOffNotice(String module) {
    return '$module ist ausgeschaltet';
  }

  @override
  String get moduleOffTurnOn => 'Einschalten';

  @override
  String get inventoryModuleDescription =>
      'Alles, was du besitzt, Raum für Raum katalogisieren und verfolgen.';

  @override
  String get locationsModuleDescription =>
      'Lagerorte, Räume und Behälter organisieren.';

  @override
  String get tagsModuleDescription =>
      'Gegenstände für schnelles Filtern kennzeichnen und gruppieren.';

  @override
  String get scannerModuleDescription =>
      'Barcodes scannen, um Gegenstände in Sekunden hinzuzufügen.';

  @override
  String get maintenanceModuleDescription =>
      'Wartungsaufgaben und Serviceerinnerungen für deine Sachen verfolgen.';

  @override
  String get calendarModuleDescription =>
      'Wartung, Abos und andere Termine an einem Ort sehen.';

  @override
  String get reportsModuleDescription =>
      'Versicherungs-, Stücklisten- und Etikettenberichte erstellen.';

  @override
  String get utilitiesModuleDescription =>
      'Zählerstände erfassen und Nebenkosten im Zeitverlauf verfolgen.';

  @override
  String get expensesModuleDescription =>
      'Transaktionen, Budgets und Ausgaben über Konten hinweg verfolgen.';

  @override
  String get printingModuleDescription =>
      '3D-Drucker, Filamentspulen und Druckaufträge verwalten.';

  @override
  String get recipesModuleDescription =>
      'Mahlzeiten planen und deine Rezeptsammlung organisieren.';

  @override
  String get shoppingModuleDescription =>
      'Einkaufslisten erstellen und Ladenbesuche verfolgen.';

  @override
  String get shoppingStoreAddAisleFailed =>
      'Gang konnte nicht hinzugefügt werden. Bitte erneut versuchen.';

  @override
  String get shoppingStoreAddAisleTitle => 'Gang hinzufügen';

  @override
  String get shoppingStoreAddressOptional => 'Adresse (optional)';

  @override
  String get shoppingStoresClearSearch => 'Suche löschen';

  @override
  String shoppingStoresNoMatches(String query) {
    return 'Keine Geschäfte passen zu „$query“';
  }

  @override
  String get shoppingStoresSearchHint => 'Geschäfte suchen…';

  @override
  String get shoppingStoresSortName => 'Name (A–Z)';

  @override
  String get shoppingStoresSortRecent => 'Zuletzt aktualisiert';

  @override
  String get shoppingStoresSortTooltip => 'Geschäfte sortieren';

  @override
  String get subscriptionTrackerModuleDescription =>
      'Wiederkehrende Abos und anstehende Verlängerungen verfolgen.';

  @override
  String get templatesModuleDescription =>
      'Vorlagen wiederverwenden, um die Dateneingabe zu beschleunigen.';

  @override
  String get wardrobeModuleDescription =>
      'Deinen Kleiderschrank organisieren, Outfits planen und Tragehäufigkeit verfolgen.';

  @override
  String wardrobeDashboardWidgetWornToday(int count) {
    return '$count heute getragen';
  }

  @override
  String get wardrobeDashboardWidgetLendingDue => 'Ausleihen fällig';

  @override
  String get wardrobeDashboardWidgetTopCostPerWear => 'Bester Preis pro Tragen';

  @override
  String get wardrobeDashboardWidgetEmpty =>
      'Trage etwas oder verleihe einen Gegenstand, um es hier zu sehen';

  @override
  String get dashboardUpcomingTitle => 'Anstehend';

  @override
  String get dashboardUpcomingEmpty =>
      'In den nächsten 7 Tagen steht nichts an';

  @override
  String get dashboardUpcomingViewCalendar => 'Kalender';

  @override
  String get dashboardCustomizeTooltip => 'Dashboard anpassen';

  @override
  String get dashboardCustomizeTitle => 'Dashboard anpassen';

  @override
  String get dashboardCustomizeReset => 'Auf Standard zurücksetzen';

  @override
  String get dashboardCustomizeDone => 'Fertig';

  @override
  String get dashboardDiscoverTitle => 'Weitere Module entdecken';

  @override
  String dashboardDiscoverBody(int count) {
    return 'Es gibt noch $count weitere Module, die du einschalten kannst.';
  }

  @override
  String get dashboardDiscoverBrowse => 'Module durchsuchen';

  @override
  String dashboardDiscoverMoreCount(int count) {
    return '+$count weitere';
  }

  @override
  String dashboardGreetingAfternoonWithUser(String firstName) {
    return 'Guten Tag, $firstName';
  }

  @override
  String get dashboardGreetingAfternoon => 'Guten Tag';

  @override
  String dashboardGreetingEveningWithUser(String firstName) {
    return 'Guten Abend, $firstName';
  }

  @override
  String get dashboardGreetingEvening => 'Guten Abend';

  @override
  String get dashboardStatLoading => 'Wird geladen';

  @override
  String get dashboardNoHomeTitle => 'Kein Zuhause gefunden';

  @override
  String get dashboardNoHomeBody =>
      'Du bist noch kein Mitglied eines Zuhauses. Erstelle dein eigenes oder tritt mit einer Einladung von jemandem aus deinem Haushalt einem bei.';

  @override
  String get dashboardNoHomeCreateAction => 'Zuhause erstellen';

  @override
  String get dashboardNoHomeJoinAction => 'Mit Einladungscode beitreten';

  @override
  String get dashboardNoHomeNameLabel => 'Name des Zuhauses';

  @override
  String get dashboardNoHomeNameHint => 'z. B. Unsere Wohnung';

  @override
  String get dashboardNoHomeNameRequired =>
      'Gib einen Namen für dein Zuhause ein';

  @override
  String get dashboardNoHomeCreateSubmit => 'Zuhause erstellen';

  @override
  String get dashboardNoHomeCreateError =>
      'Das Zuhause konnte nicht erstellt werden. Versuche es erneut.';

  @override
  String get dashboardNoHomeCreateLimit =>
      'Dein Tarif erlaubt keine weiteren Zuhause.';

  @override
  String get dashboardNoHomeJoinTitle => 'Einem Zuhause beitreten';

  @override
  String get dashboardNoHomeJoinBody =>
      'Gib den Einladungscode ein oder füge den Einladungslink ein, den du erhalten hast.';

  @override
  String get dashboardNoHomeCodeLabel => 'Einladungscode oder -link';

  @override
  String get dashboardNoHomeCodeRequired =>
      'Gib einen Einladungscode oder -link ein';

  @override
  String get dashboardNoHomeCodeInvalid =>
      'Das ist kein gültiger Einladungscode oder -link';

  @override
  String get dashboardNoHomeJoinSubmit => 'Beitreten';

  @override
  String get dashboardNoHomeJoinNotFound =>
      'Zu diesem Code gibt es keine Einladung. Prüfe ihn und versuche es erneut.';

  @override
  String get dashboardNoHomeJoinUnusable =>
      'Diese Einladung kann nicht verwendet werden. Sie ist möglicherweise abgelaufen oder aufgebraucht, oder du bist bereits Mitglied.';

  @override
  String get dashboardNoHomeJoinFull =>
      'Dieses Zuhause hat die maximale Mitgliederzahl erreicht.';

  @override
  String get dashboardNoHomeJoinExpired =>
      'Diese Einladung ist abgelaufen. Bitte um eine neue.';

  @override
  String get dashboardNoHomeJoinUsedUp =>
      'Diese Einladung wurde bereits verwendet. Bitte um eine neue.';

  @override
  String get dashboardNoHomeJoinAlreadyMember =>
      'Du bist bereits Mitglied dieses Zuhauses.';

  @override
  String get dashboardNoHomeOffline =>
      'Du bist offline. Stelle eine Internetverbindung her und versuche es erneut.';

  @override
  String dashboardNoHomeWelcome(String name) {
    return 'Willkommen in $name';
  }

  @override
  String get noHomeTitle => 'Gib deinem Zuhause einen Namen';

  @override
  String get noHomeSubtitle =>
      'Familienmitglieder, die du einlädst, sehen diesen Namen.';

  @override
  String get noHomeInvitePrompt =>
      'Hast du eine Einladung bekommen? Dann kannst du stattdessen diesem Zuhause beitreten.';

  @override
  String get noHomeJoin => 'Beitreten';

  @override
  String get dashboardHomeLoadErrorTitle =>
      'Dein Zuhause konnte nicht geladen werden';

  @override
  String get dashboardHomeLoadErrorBody =>
      'Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get dashboardSignOut => 'Abmelden';

  @override
  String get dashboardCustomizeHint =>
      'Zum Sortieren ziehen. Schalte Bereiche aus, die du nicht brauchst.';

  @override
  String dashboardCustomizeDragHandle(String section) {
    return '$section zum Sortieren ziehen';
  }

  @override
  String get dashboardAllHiddenTitle => 'Dein Dashboard ist leer';

  @override
  String get dashboardAllHiddenBody =>
      'Alle Bereiche sind ausgeblendet. Wähle aus, was hier angezeigt werden soll.';

  @override
  String get dashboardUpcomingToday => 'Heute';

  @override
  String get dashboardUpcomingTomorrow => 'Morgen';

  @override
  String expensesStatisticsHeatmapCellTooltip(
    String date,
    int count,
    String amount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buchungen',
      one: '1 Buchung',
    );
    return '$date: $_temp0 · $amount';
  }

  @override
  String get expensesExplorerNameRequired => 'Gib einen Namen ein';

  @override
  String get expensesExplorerDetailsSection => 'Details';

  @override
  String get expensesExplorerSettingsSection => 'Einstellungen';

  @override
  String get expensesExplorerEndBeforeStart =>
      'Das Enddatum muss am oder nach dem Startdatum liegen.';

  @override
  String get expensesExplorerNotFound =>
      'Dieser Explorer existiert nicht mehr.';

  @override
  String get expensesExplorerDeleteError =>
      'Der Explorer konnte nicht gelöscht werden.';

  @override
  String get expensesExplorerResultsTimeBased =>
      'Explorer für Monatsverlauf und Heatmap haben keine gruppierten Ergebnisse. Öffne die Statistik, um den Verlauf zu sehen.';

  @override
  String get expensesExplorerOpenStatistics => 'Statistik öffnen';

  @override
  String get expensesClusterUnnamed => 'Unbenannte Gruppe';

  @override
  String get expensesClusterAcceptedSuccess => 'Gruppe übernommen';

  @override
  String get expensesClusterRejectedSuccess => 'Gruppe abgelehnt';

  @override
  String get expensesClusterRejectConfirmTitle => 'Diese Gruppe ablehnen?';

  @override
  String get expensesClusterRejectConfirmBody =>
      'Diese Händlernamen bleiben getrennt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get expensesClusterAcceptCategoryLabel => 'Kategorie (optional)';

  @override
  String get expensesClustersLoadError =>
      'Händlergruppen konnten nicht geladen werden.';

  @override
  String get expensesNormalizationRulesLoadError =>
      'Normalisierungsregeln konnten nicht geladen werden.';

  @override
  String expensesClusterSampleMore(int count) {
    return '+$count weitere';
  }

  @override
  String get expensesEnvelopeFormKindLabel => 'Umschlagtyp';

  @override
  String get expensesEnvelopeFormCadenceLabel => 'Einzahlungsrhythmus';

  @override
  String get expensesEnvelopeFormTargetAmountLabel => 'Zielbetrag';

  @override
  String get expensesEnvelopeFormAmountPerOccurrenceLabel =>
      'Betrag pro Einzahlung';

  @override
  String get expensesEnvelopeFormStartDateLabel => 'Startdatum (optional)';

  @override
  String get expensesEnvelopeFormFundingAccountPickerLabel =>
      'Finanzierungskonto';

  @override
  String get expensesEnvelopeFormNoAccounts =>
      'Lege zuerst ein Konto an, um diesen Umschlag zu füllen.';

  @override
  String get expensesEnvelopeFormAmountInvalid =>
      'Gib einen Betrag größer als 0 ein';

  @override
  String get expensesEnvelopeFormDueDateRequired =>
      'Wähle ein Fälligkeitsdatum';

  @override
  String get expensesEnvelopeFormEditTitle => 'Umschlag bearbeiten';

  @override
  String get expensesEnvelopesLoadError =>
      'Umschläge konnten nicht geladen werden.';

  @override
  String get expensesEnvelopeLoadError =>
      'Dieser Umschlag konnte nicht geladen werden.';

  @override
  String get expensesEnvelopeSaveError =>
      'Der Umschlag konnte nicht gespeichert werden.';

  @override
  String get expensesEnvelopeArchiveError =>
      'Der Umschlag konnte nicht archiviert werden.';

  @override
  String get expensesEnvelopeArchiveCta => 'Archivieren';

  @override
  String get expensesEnvelopeFundingEventsEmpty => 'Noch keine Einzahlungen.';

  @override
  String expensesEnvelopeDueOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String get expensesEnvelopeStatusCompleted => 'Abgeschlossen';

  @override
  String expensesEnvelopeProgress(int percent) {
    return '$percent % des Ziels';
  }

  @override
  String get expensesCategoryIconGroupFood => 'Essen & Trinken';

  @override
  String get expensesCategoryIconGroupTransport => 'Verkehr & Reisen';

  @override
  String get expensesCategoryIconGroupHome => 'Wohnen & Haushalt';

  @override
  String get expensesCategoryIconGroupHealth => 'Gesundheit & Wohlbefinden';

  @override
  String get expensesCategoryIconGroupShopping => 'Einkaufen';

  @override
  String get expensesCategoryIconGroupEntertainment => 'Unterhaltung';

  @override
  String get expensesCategoryIconGroupFinance => 'Finanzen';

  @override
  String get expensesCategoryIconGroupGeneral => 'Allgemein';

  @override
  String get expensesCategoryNameDuplicate =>
      'Hier gibt es bereits eine Kategorie mit diesem Namen';

  @override
  String get expensesCategoryParentLockedHasChildren =>
      'Diese Kategorie hat Unterkategorien und muss daher auf oberster Ebene bleiben.';

  @override
  String get expensesCategoriesSearchHint => 'Kategorien suchen…';

  @override
  String get expensesClearSearch => 'Suche löschen';

  @override
  String get expensesCategoryFilterAll => 'Alle';

  @override
  String expensesDeleteCategoryBodyInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Buchungen verwenden diese Kategorie. Die Kategorie wird ausgeblendet, die Buchungen behalten sie aber.',
      one:
          '1 Buchung verwendet diese Kategorie. Die Kategorie wird ausgeblendet, die Buchung behält sie aber.',
    );
    return '$_temp0';
  }

  @override
  String expensesDeleteCategoryBodyChildren(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Die $count Unterkategorien werden ebenfalls gelöscht.',
      one: 'Die Unterkategorie wird ebenfalls gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String get expensesCategoryResetDefaultsWarning =>
      'Dadurch werden alle deine Kategorien gelöscht und die Standardkategorien wiederhergestellt. Buchungen und Budgets, die sie verwenden, verlieren ihre Kategorie. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get expensesCategorySubcategoryLabel => 'Unterkategorie';

  @override
  String get expensesBudgetPeriodQuarterly => 'Vierteljährlich';

  @override
  String get expensesBudgetPeriodYearly => 'Jährlich';

  @override
  String expensesBudgetOverBy(String amount) {
    return '$amount über dem Budget';
  }

  @override
  String expensesBudgetRemaining(String amount) {
    return '$amount übrig';
  }

  @override
  String get expensesBudgetProgressLoadError =>
      'Budgetfortschritt konnte nicht geladen werden.';

  @override
  String get expensesBudgetNotFound => 'Dieses Budget existiert nicht mehr.';

  @override
  String budgetDetailOfLimit(String amount) {
    return 'von $amount';
  }

  @override
  String budgetDetailOver(String amount) {
    return '$amount über dem Budget';
  }

  @override
  String budgetDetailPerDay(int days, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Etwa $amount pro Tag für $days Tage',
      one: 'Etwa $amount für den letzten Tag',
    );
    return '$_temp0';
  }

  @override
  String budgetDetailDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Noch $days Tage',
      one: 'Noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get budgetDetailLower => 'Limit senken';

  @override
  String get budgetDetailRaise => 'Limit erhöhen';

  @override
  String budgetDetailSpentOn(String name) {
    return 'Ausgaben für $name';
  }

  @override
  String get budgetDetailNoSpending =>
      'In diesem Zeitraum wurden hier noch keine Ausgaben erfasst.';

  @override
  String budgetListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Budgets',
      one: '1 Budget',
      zero: 'Keine Budgets',
    );
    return '$_temp0';
  }

  @override
  String get budgetFormBasics => 'Name und Betrag';

  @override
  String get expensesDeleteTagSuccess => 'Tag gelöscht';

  @override
  String get expensesEditTagTitle => 'Tag bearbeiten';

  @override
  String get expensesTagNameDuplicate =>
      'Es gibt bereits einen Tag mit diesem Namen';

  @override
  String get expensesRenameTagGroup => 'Gruppe umbenennen';

  @override
  String get expensesTagGroupNameDuplicate =>
      'Es gibt bereits eine Gruppe mit diesem Namen';

  @override
  String get expensesDeleteTagGroupSuccess => 'Tag-Gruppe gelöscht';

  @override
  String get expensesCalendarPreviousMonth => 'Vorheriger Monat';

  @override
  String get expensesCalendarNextMonth => 'Nächster Monat';

  @override
  String expensesTransactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Transaktionen',
      one: '1 Transaktion',
      zero: 'Keine Transaktionen',
    );
    return '$_temp0';
  }

  @override
  String get expensesExportError =>
      'Transaktionen konnten nicht exportiert werden. Bitte erneut versuchen.';

  @override
  String get expensesTransactionTagsSaveError =>
      'Transaktion gespeichert, aber die Schlagwörter konnten nicht aktualisiert werden.';

  @override
  String get expensesTransactionsAllEmptyFilteredBody =>
      'Ändere oder entferne deine Filter.';

  @override
  String get expensesFormCalculatorTooltip => 'Rechner';

  @override
  String get expensesFormModifyBalanceHint =>
      'Gib den neuen Kontostand ein. Null und negative Werte sind erlaubt.';

  @override
  String get expensesWalletCategoryCash => 'Bargeld';

  @override
  String get expensesWalletCategoryChecking => 'Girokonto';

  @override
  String get expensesWalletCategoryCreditCard => 'Kreditkarte';

  @override
  String get expensesWalletCategoryVirtual => 'Virtuell';

  @override
  String get expensesWalletCategoryDebt => 'Schulden';

  @override
  String get expensesWalletCategoryReceivables => 'Forderungen';

  @override
  String get expensesWalletCategoryInvestment => 'Geldanlage';

  @override
  String get expensesWalletCategorySavings => 'Sparkonto';

  @override
  String get expensesWalletCategoryDeposit => 'Festgeld';

  @override
  String get expensesWalletsActiveEmpty => 'Keine aktiven Geldbörsen';

  @override
  String get expensesWalletsFirstRunBody =>
      'Eine Geldbörse ist der Ort, an dem dein Geld liegt – Bargeld, ein Bankkonto oder eine Karte. Lege die erste an und erfasse dann Ausgaben und Einnahmen darauf.';

  @override
  String get expensesWalletInitialBalanceInvalid =>
      'Gib einen gültigen Betrag ein';

  @override
  String get expensesWalletSetOnceHint =>
      'Kann nach dem Anlegen der Geldbörse nicht mehr geändert werden.';

  @override
  String expensesExchangeRateRefreshedSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aus $count Quellen aktualisiert',
      one: 'Aus 1 Quelle aktualisiert',
      zero: 'Keine Kursquelle aktualisiert',
    );
    return '$_temp0';
  }

  @override
  String get expensesExchangeRatesEmptyHint =>
      'Kurse werden täglich automatisch abgerufen. Tippe auf „Aktualisieren“, um sie jetzt zu laden, oder lege einen eigenen Kurs fest.';

  @override
  String get expensesExchangeRateSamePair =>
      'Wähle zwei verschiedene Währungen';

  @override
  String get expensesExchangeRateInvalid => 'Gib einen Kurs größer als 0 ein';

  @override
  String get expensesFormatDateTokensHelper => 'z. B. YYYY-MM-DD, DD/MM/YYYY';

  @override
  String get expensesFormatValueRequired => 'Dieses Feld ist erforderlich';

  @override
  String get expensesMcpProbeError =>
      'Der MCP-Endpunkt ist nicht erreichbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get expensesImportAccountHelper =>
      'Importierte Buchungen werden diesem Konto hinzugefügt.';

  @override
  String get expensesImportAccountLabel => 'In Konto importieren';

  @override
  String get expensesImportAccountsLoadError =>
      'Deine Konten konnten nicht geladen werden.';

  @override
  String get expensesImportAnother => 'Weitere Datei importieren';

  @override
  String get expensesImportBatchesEmptyBody =>
      'Jede importierte Datei erscheint hier, damit du den Import später rückgängig machen kannst.';

  @override
  String get expensesImportChangeFile => 'Andere Datei wählen';

  @override
  String get expensesImportClustersLoadError =>
      'Händlergruppen konnten nicht geladen werden.';

  @override
  String expensesImportClustersTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buchungen',
      one: '1 Buchung',
    );
    return '$_temp0';
  }

  @override
  String get expensesImportFileEmpty => 'Diese Datei ist leer.';

  @override
  String get expensesImportFileReadError =>
      'Die ausgewählte Datei konnte nicht gelesen werden. Versuche es erneut.';

  @override
  String expensesImportFileTooLarge(int mb) {
    return 'Diese Datei ist zu groß. Das Limit liegt bei $mb MB.';
  }

  @override
  String get expensesImportFormatCsvDefault => 'CSV (Hoomi-Vorlage)';

  @override
  String get expensesImportFormatHelper =>
      'Anhand des Dateinamens erkannt. Ändere es, falls die Vorschau falsch aussieht.';

  @override
  String get expensesImportJobPollError =>
      'Importstatus konnte nicht abgerufen werden. Neuer Versuch …';

  @override
  String get expensesImportJobResume => 'Erneut prüfen';

  @override
  String get expensesImportJobStalledTitle =>
      'Der Import dauert länger als erwartet';

  @override
  String get expensesImportJobStoppedTracking =>
      'Verfolgung beendet – der Import läuft im Hintergrund weiter.';

  @override
  String get expensesImportJobStopTracking => 'Nicht mehr verfolgen';

  @override
  String get expensesImportNoAccounts =>
      'Lege zuerst ein Konto an und importiere dann hinein.';

  @override
  String get expensesImportNormalizationRulesLoadError =>
      'Normalisierungsregeln konnten nicht geladen werden.';

  @override
  String get expensesImportPreviewNoRows =>
      'Es wurden keine Buchungen gefunden. Prüfe, ob das Format zu deiner Datei passt.';

  @override
  String get expensesImportReviewHint =>
      'Tippe auf „Vorschau“, um die ersten Zeilen vor dem Import zu prüfen.';

  @override
  String expensesImportRollbackBody(int count, String filename) {
    return 'Alle $count aus „$filename“ importierten Buchungen werden gelöscht. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get expensesImportRuleFormDescription =>
      'Enthält die Beschreibung einer Buchung das Muster, erhält sie diese Kategorie.';

  @override
  String get expensesImportRulePatternHintContains =>
      'z. B. amazon (Groß-/Kleinschreibung egal)';

  @override
  String get expensesImportRulePriorityHelper =>
      'Höhere Zahlen werden zuerst geprüft.';

  @override
  String get expensesImportRulesEmptyBody =>
      'Regeln weisen automatisch eine Kategorie zu, wenn eine importierte Beschreibung passt.';

  @override
  String expensesImportRunConfirmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buchungen importieren',
      one: '1 Buchung importieren',
    );
    return '$_temp0';
  }

  @override
  String get expensesImportStepFile => 'Datei wählen';

  @override
  String get expensesImportStepImport => 'Importieren';

  @override
  String get expensesImportStepImportHint =>
      'Bereits importierte Buchungen werden automatisch übersprungen.';

  @override
  String get expensesImportStepReview => 'Prüfen';

  @override
  String get expensesImportStepSettings => 'Konto und Format';

  @override
  String get expensesImportTabNew => 'Neuer Import';

  @override
  String get expensesImportUnsupportedFile =>
      'Dieser Dateityp wird nicht unterstützt. Wähle eine CSV-, OFX-, QFX-, QIF-, Excel- oder Kontoauszugsdatei.';

  @override
  String get expensesImportViewBatches => 'Importverlauf ansehen';

  @override
  String get expensesTemplateActions => 'Vorlagenaktionen';

  @override
  String get expensesTemplateClearDate => 'Datum entfernen';

  @override
  String expensesTemplateCopyName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get expensesTemplateDayOfMonthHelper =>
      'In kürzeren Monaten wird der letzte Tag verwendet.';

  @override
  String expensesTemplateDeleteConfirmBody(String name) {
    return '„$name“ wird gelöscht. Bereits erstellte Buchungen bleiben erhalten.';
  }

  @override
  String get expensesTemplateEndDate => 'Enddatum';

  @override
  String get expensesTemplateEnds => 'Endet';

  @override
  String get expensesTemplateEndsAfter => 'Nach';

  @override
  String get expensesTemplateEndsNever => 'Nie';

  @override
  String get expensesTemplateEndsOnDate => 'Am Datum';

  @override
  String get expensesTemplateErrorAccountRequired =>
      'Wähle ein Konto – geplante Vorlagen buchen darauf.';

  @override
  String get expensesTemplateErrorDayOfMonth =>
      'Der Tag muss zwischen 1 und 31 liegen.';

  @override
  String get expensesTemplateErrorEndBeforeStart =>
      'Das Enddatum muss nach dem Startdatum liegen.';

  @override
  String get expensesTemplateErrorOccurrences => 'Gib 1 oder mehr ein.';

  @override
  String expensesTemplateEveryNMonths(int n) {
    return 'Alle $n Monate';
  }

  @override
  String expensesTemplateEveryNWeeks(int n) {
    return 'Alle $n Wochen';
  }

  @override
  String expensesTemplateEveryNYears(int n) {
    return 'Alle $n Jahre';
  }

  @override
  String get expensesTemplateMonth => 'Monat';

  @override
  String get expensesTemplateMonthlyOnDay => 'Am Tag';

  @override
  String get expensesTemplateMonthlyOnWeekday => 'Am';

  @override
  String get expensesTemplateNextRun => 'Nächste Ausführung';

  @override
  String get expensesTemplateOccurrences => 'Anzahl der Wiederholungen';

  @override
  String get expensesTemplateOrdinal1 => '1.';

  @override
  String get expensesTemplateOrdinal2 => '2.';

  @override
  String get expensesTemplateOrdinal3 => '3.';

  @override
  String get expensesTemplateOrdinal4 => '4.';

  @override
  String get expensesTemplateOrdinal5 => '5.';

  @override
  String get expensesTemplatePause => 'Pausieren';

  @override
  String get expensesTemplatePausedSnackbar => 'Vorlage pausiert';

  @override
  String expensesTemplatePreviewEndsAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Endet nach $count Mal',
      one: 'Endet nach 1 Mal',
    );
    return '$_temp0';
  }

  @override
  String expensesTemplatePreviewEndsOn(String date) {
    return 'Endet am $date';
  }

  @override
  String get expensesTemplateRepeatEvery => 'Wiederholen alle';

  @override
  String get expensesTemplateResume => 'Fortsetzen';

  @override
  String get expensesTemplateResumedSnackbar => 'Vorlage fortgesetzt';

  @override
  String get expensesTemplateScheduledHint =>
      'Erstellt die Buchung automatisch nach Zeitplan.';

  @override
  String get expensesTemplateScheduleEveryNDays => 'Alle N Tage';

  @override
  String get expensesTemplateStartDate => 'Beginnt am (optional)';

  @override
  String get expensesTemplateTimezoneHint => 'z. B. Europe/Berlin';

  @override
  String get expensesTemplateTypeLocked =>
      'Kann nach dem Erstellen der Vorlage nicht geändert werden.';

  @override
  String get expensesTemplateUnitDays => 'Tage';

  @override
  String get expensesTemplateUnitMonths => 'Monate';

  @override
  String get expensesTemplateUnitWeeks => 'Wochen';

  @override
  String get expensesTemplateUnitYears => 'Jahre';

  @override
  String get commonKeep => 'Behalten';

  @override
  String get imageViewerRotateLeft => 'Nach links drehen';

  @override
  String get imageViewerRotateRight => 'Nach rechts drehen';

  @override
  String get imageViewerSetPrimaryFailed =>
      'Hauptfoto konnte nicht aktualisiert werden';

  @override
  String get imageViewerLoadFailed => 'Bild konnte nicht geladen werden';

  @override
  String get safeAsyncSectionLoadFailed =>
      'Dieser Bereich konnte nicht geladen werden.';

  @override
  String get biometricAuthRequired => 'Authentifizierung erforderlich';

  @override
  String get biometricAdminReason =>
      'Authentifiziere dich, um auf die Admin-Einstellungen zuzugreifen';

  @override
  String templatesCopyName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get recipesListLoadMore => 'Weitere Rezepte laden';

  @override
  String recipesMealPlanRangeTooLong(int count) {
    return 'Ein Zeitraum umfasst höchstens $count Tage, daher wurde das Enddatum angepasst.';
  }

  @override
  String recipesAddToListNotAdded(String names) {
    return 'Nicht hinzugefügt: $names';
  }

  @override
  String get recipesDuplicateAction => 'Duplizieren';

  @override
  String recipesDuplicateName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get recipesDuplicateSuccess => 'Rezept dupliziert';

  @override
  String get recipesDuplicateFailure =>
      'Das Rezept konnte nicht dupliziert werden. Bitte erneut versuchen.';

  @override
  String get recipesSortName => 'Name (A–Z)';

  @override
  String get recipesClearAllFilters => 'Alle entfernen';

  @override
  String recipesRemoveFilter(String label) {
    return 'Filter entfernen: $label';
  }

  @override
  String get recipeTagsNameDuplicate =>
      'Ein Tag mit diesem Namen existiert bereits.';

  @override
  String get recipeTagsViewRecipes => 'Rezepte anzeigen';

  @override
  String get sharedViewerTitle => 'Geteiltes Inventar';

  @override
  String get sharedViewerOpenApp => 'Hoomi öffnen';

  @override
  String sharedViewerItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
    );
    return '$_temp0';
  }

  @override
  String get sharedViewerEmpty => 'Diese Freigabe enthält keine Artikel';

  @override
  String get sharedViewerExpiredTitle => 'Dieser Link ist abgelaufen';

  @override
  String get sharedViewerExpiredBody =>
      'Bitte den Besitzer um einen neuen Link.';

  @override
  String get sharedViewerNotFoundTitle => 'Link nicht gefunden';

  @override
  String get sharedViewerNotFoundBody =>
      'Er wurde eventuell entfernt oder ist unvollständig.';

  @override
  String get sharedViewerLoadError =>
      'Die geteilten Artikel konnten nicht geladen werden.';

  @override
  String get sharedViewerSearchHint => 'Geteilte Artikel durchsuchen';

  @override
  String sharedViewerNoMatches(String query) {
    return 'Keine Artikel für „$query“';
  }

  @override
  String sharedViewerQuantity(int count) {
    return 'Menge $count';
  }

  @override
  String sharedViewerSharedBy(String name) {
    return 'Geteilt von $name';
  }

  @override
  String sharedViewerAvailableUntil(String date) {
    return 'Verfügbar bis $date';
  }

  @override
  String get notificationsUnreadSemantics => 'Ungelesen';

  @override
  String get notificationsJustNow => 'Gerade eben';

  @override
  String notificationsMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Minuten',
      one: 'vor 1 Minute',
    );
    return '$_temp0';
  }

  @override
  String notificationsHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Stunden',
      one: 'vor 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String notificationsDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get notificationsDeleted => 'Benachrichtigung gelöscht';

  @override
  String get notificationsUndo => 'Rückgängig';

  @override
  String get notificationsUnreadEmptyTitle =>
      'Keine ungelesenen Benachrichtigungen';

  @override
  String get notificationsUnreadEmptyBody =>
      'Du hast alles gelesen. Wechsle zu „Alle“, um frühere Benachrichtigungen zu sehen.';

  @override
  String get notificationsShowAll => 'Alle anzeigen';

  @override
  String get notificationsSectionToday => 'Heute';

  @override
  String get notificationsSectionYesterday => 'Gestern';

  @override
  String get notificationsSectionEarlier => 'Früher';

  @override
  String get notificationsLoadMoreError =>
      'Weitere Benachrichtigungen konnten nicht geladen werden.';

  @override
  String get notificationsFilterAll => 'Alle';

  @override
  String get notificationsFilterUnread => 'Ungelesen';

  @override
  String notificationsFilterUnreadCount(int count) {
    return 'Ungelesen ($count)';
  }

  @override
  String get notificationsPrefSaveError =>
      'Die Änderung konnte nicht gespeichert werden und wurde zurückgesetzt.';

  @override
  String get notificationsPrefChannelsHint =>
      'Push, E-Mail-Zusammenfassung und Ruhezeiten';

  @override
  String get notificationsPrefTriggersTitle => 'Webhook-Auslöser';

  @override
  String get notificationsPrefTriggersHint =>
      'Lege fest, welche Hinweise jeder Webhook-Benachrichtiger sendet. Ist für einen Hinweis keiner ausgewählt, senden ihn alle aktiven Benachrichtiger.';

  @override
  String get notificationsPrefExternalLabel => 'Webhook-Benachrichtiger';

  @override
  String get notificationsPrefExternalHint =>
      'Diesen Hinweis auch an deine Webhook-Benachrichtiger senden';

  @override
  String get notificationsTopicLowStock => 'Niedriger Bestand';

  @override
  String get notificationsTopicWarrantyExpiration => 'Garantie läuft ab';

  @override
  String get notificationsTopicMaintenanceDue => 'Wartung fällig';

  @override
  String get notificationsQuietHoursHint =>
      'Lege Beginn und Ende in der Zeitzone dieses Geräts fest. Während der Ruhezeiten werden Push-Benachrichtigungen und Webhook-Hinweise pausiert.';

  @override
  String notificationsQuietHoursClear(String label) {
    return '$label löschen';
  }

  @override
  String get scannerLookingUp => 'Code wird gesucht…';

  @override
  String get scannerCameraErrorTitle => 'Kamera nicht verfügbar';

  @override
  String get scannerCameraErrorBody =>
      'Hoomi konnte die Kamera nicht starten. Du kannst den Code unten trotzdem eingeben.';

  @override
  String get scannerRetryCamera => 'Erneut versuchen';

  @override
  String get scannerSwitchCamera => 'Kamera wechseln';

  @override
  String get scannerUnavailableTitle => 'Artikel nicht verfügbar';

  @override
  String get scannerUnavailableBody =>
      'Dieses Etikett gehört zu einem gelöschten Artikel oder zu einer anderen Sammlung. Wechsle die Sammlung und scanne erneut.';

  @override
  String get scannerLookupFailed =>
      'Dieser Code konnte nicht nachgeschlagen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get scannerScanAgain => 'Erneut scannen';

  @override
  String scannerQrLabelShareSubject(String itemName) {
    return 'Hoomi-QR-Etikett: $itemName';
  }

  @override
  String get scannerQrLabelPrint => 'Drucken';

  @override
  String get scannerQrLabelPrintError =>
      'Etikett konnte nicht gedruckt werden.';

  @override
  String get foodQuantityWholeNumber => 'Gib eine ganze Zahl größer als 0 ein.';

  @override
  String get foodDiscardChangesTitle => 'Änderungen verwerfen?';

  @override
  String get foodDiscardChangesBody =>
      'Deine nicht gespeicherten Änderungen an diesem Artikel gehen verloren.';

  @override
  String get foodDiscardAction => 'Verwerfen';

  @override
  String get foodKeepEditing => 'Weiter bearbeiten';

  @override
  String get foodBarcodeNotFound =>
      'Kein Produkt zu diesem Barcode gefunden. Gib die Details manuell ein.';

  @override
  String get foodBarcodeInvalidForLookup =>
      'Für die Produktsuche wird ein EAN-Barcode mit 8–14 Ziffern benötigt.';

  @override
  String get foodDetailManageBatches => 'Chargen verwalten';

  @override
  String foodCategoryDeleteInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Artikel nutzen diese Kategorie und sind danach keiner Kategorie mehr zugeordnet.',
      one:
          '1 Artikel nutzt diese Kategorie und ist danach keiner Kategorie mehr zugeordnet.',
    );
    return '$_temp0';
  }

  @override
  String get foodRemoveFilterTooltip => 'Filter entfernen';

  @override
  String get foodBarcodeLookupUnavailable =>
      'Die Produktsuche ist gerade nicht verfügbar. Versuche es später erneut oder gib die Details manuell ein.';

  @override
  String get foodNameDuplicate =>
      'Ein Lebensmittel mit diesem Namen gibt es bereits.';

  @override
  String get foodCategoryNameDuplicate =>
      'Eine Kategorie mit diesem Namen gibt es bereits.';

  @override
  String get itemsListAddFirstItem => 'Ersten Gegenstand hinzufügen';

  @override
  String itemsListSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände in deinem Zuhause',
      one: '1 Gegenstand in deinem Zuhause',
    );
    return '$_temp0';
  }

  @override
  String get itemsListSearchHint => 'Gegenstand finden';

  @override
  String itemsListShown(int count) {
    return '$count angezeigt';
  }

  @override
  String get itemsListAddItem => 'Gegenstand hinzufügen';

  @override
  String get itemsListBulkEdit => 'Mehrfach bearbeiten…';

  @override
  String get itemsListViewList => 'Listenansicht';

  @override
  String get itemsListFilterAll => 'Alle';

  @override
  String get itemsListSelectAll => 'Alle auswählen';

  @override
  String get itemsListSelectItem => 'Auswählen';

  @override
  String get itemsListBulkDelete => 'Löschen';

  @override
  String itemsListBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände löschen?',
      one: '1 Gegenstand löschen?',
    );
    return '$_temp0';
  }

  @override
  String get itemsListBulkDeleteConfirmBody =>
      'Gelöschte Gegenstände landen im Papierkorb und können dort wiederhergestellt werden.';

  @override
  String itemsListBulkDeleteSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände in den Papierkorb verschoben',
      one: '1 Gegenstand in den Papierkorb verschoben',
    );
    return '$_temp0';
  }

  @override
  String itemsListBulkDeletePartial(int deleted, int failed) {
    return '$deleted gelöscht, $failed konnten nicht gelöscht werden';
  }

  @override
  String itemsListBulkEditErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände konnten nicht aktualisiert werden',
      one: '1 Gegenstand konnte nicht aktualisiert werden',
    );
    return '$_temp0';
  }

  @override
  String get itemsListArchivedChip => 'Inkl. archivierte';

  @override
  String itemsListExcludedTagChip(String name) {
    return 'Nicht: $name';
  }

  @override
  String get itemsListAssetLookupError =>
      'Die Inventarnummer konnte nicht gesucht werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String itemsListQuantitySemantics(int count) {
    return 'Menge $count';
  }

  @override
  String itemsListLocationSemantics(String name) {
    return 'Ort $name';
  }

  @override
  String get itemsListQuantityHelper =>
      'Setzt bei allen ausgewählten Gegenständen dieselbe Menge.';

  @override
  String get itemsListQuantityInvalid => 'Gib eine ganze Zahl ab 0 ein.';

  @override
  String get itemsListFilterReset => 'Zurücksetzen';

  @override
  String get itemsListRemoveFieldFilter => 'Feldfilter entfernen';

  @override
  String itemsListTrashExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wird in $count Tagen endgültig gelöscht',
      one: 'Wird in 1 Tag endgültig gelöscht',
      zero: 'Wird heute endgültig gelöscht',
    );
    return '$_temp0';
  }

  @override
  String get itemsListTrashEmptyAction => 'Papierkorb leeren';

  @override
  String get itemsListTrashEmptyConfirmTitle => 'Papierkorb leeren?';

  @override
  String itemsListTrashEmptyConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Gegenstände werden endgültig gelöscht. Das kann nicht rückgängig gemacht werden.',
      one:
          '1 Gegenstand wird endgültig gelöscht. Das kann nicht rückgängig gemacht werden.',
    );
    return '$_temp0';
  }

  @override
  String itemsListTrashEmptyPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände konnten nicht gelöscht werden',
      one: '1 Gegenstand konnte nicht gelöscht werden',
    );
    return '$_temp0';
  }

  @override
  String get itemsListConflictViewItem => 'Gegenstand ansehen';

  @override
  String get itemsListConflictMarkAll => 'Alle als geprüft markieren';

  @override
  String itemsListConflictResolvedAt(String date) {
    return 'Gelöst am $date';
  }

  @override
  String get itemsListConflictUnnamed => 'Unbenannter Gegenstand';

  @override
  String get itemFormPurchasePriceLabel => 'Kaufpreis';

  @override
  String get itemFormInvalidNumber => 'Gib eine gültige Zahl ab 0 ein.';

  @override
  String get itemFormInvalidAssetId => 'Nur Ziffern verwenden, z. B. 000-123.';

  @override
  String get itemFormAssetIdNumericHint => 'z. B. 000-123';

  @override
  String get itemFormDateBeforePurchase =>
      'Darf nicht vor dem Kaufdatum liegen.';

  @override
  String get itemFormDateBeforeStart =>
      'Darf nicht vor dem Versicherungsbeginn liegen.';

  @override
  String get itemFormDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get itemFormDiscardBody =>
      'Deine nicht gespeicherten Änderungen an diesem Gegenstand gehen verloren.';

  @override
  String get itemFormDiscardAction => 'Verwerfen';

  @override
  String get itemFormKeepEditing => 'Weiter bearbeiten';

  @override
  String get itemFormSectionBasics => 'Grunddaten';

  @override
  String get itemFormSectionPlacement => 'Ort & Tags';

  @override
  String get itemFormSectionIdentification => 'Identifikation';

  @override
  String get itemFormDuplicateTitle => 'Mögliches Duplikat';

  @override
  String get itemFormDuplicateBody => 'Ähnliche Gegenstände gibt es bereits:';

  @override
  String get itemFormDuplicateSaveAnyway => 'Trotzdem speichern';

  @override
  String get itemFormMediaFailed =>
      'Gegenstand gespeichert, aber einige Anhänge wurden nicht hochgeladen.';

  @override
  String get itemFormTitleNew => 'Neuer Gegenstand';

  @override
  String get itemFormTitleEditItem => 'Gegenstand bearbeiten';

  @override
  String get itemFormPhotoPlaceholder => 'Tippen, um ein Foto hinzuzufügen';

  @override
  String get itemFormTakePhoto => 'Foto aufnehmen';

  @override
  String get itemFormWhatIsIt => 'Was ist es?';

  @override
  String get itemFormNameHint => 'z. B. Werkzeugkasten';

  @override
  String get itemFormNameRequired => 'Bitte gib ihm einen Namen';

  @override
  String get itemFormWhichRoom => 'Welcher Raum?';

  @override
  String itemFormWhereInRoom(String room) {
    return 'Wo in „$room“?';
  }

  @override
  String get itemFormOtherPlace => 'Anderer Ort…';

  @override
  String get itemFormNewSpot => 'Neuer Platz';

  @override
  String get itemFormHowMany => 'Wie viele?';

  @override
  String get itemFormWorthOptional => 'Wert (optional)';

  @override
  String get itemFormMoreDetails => 'Weitere Details';

  @override
  String itemFormFilledCount(int count) {
    return '$count ausgefüllt';
  }

  @override
  String get itemFormSaveItem => 'Gegenstand speichern';

  @override
  String get itemFormSavedOfflinePartial =>
      'Offline gespeichert. Fotos und weitere Details nach der Synchronisierung hinzufügen.';

  @override
  String get itemFormSaving => 'Wird gespeichert…';

  @override
  String get itemFormSaveErrorNetwork =>
      'Du bist offline. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get itemFormSaveErrorInvalid =>
      'Einige Angaben sind ungültig. Prüfe das Formular und versuche es erneut.';

  @override
  String get itemFormFixErrors => 'Prüfe die markierten Felder.';

  @override
  String get itemFormDeleteAttachmentTitle => 'Anhang löschen?';

  @override
  String itemFormDeleteAttachmentBody(String name) {
    return '„$name“ wird endgültig gelöscht.';
  }

  @override
  String itemFormRenameAttachmentLabel(String name) {
    return '$name umbenennen';
  }

  @override
  String itemFormReorderAttachmentLabel(String name) {
    return '$name verschieben';
  }

  @override
  String itemFormUploadingAttachmentLabel(String name) {
    return '$name wird hochgeladen';
  }

  @override
  String get itemFormCoverPhotoHint =>
      'Das erste Foto ist das Titelbild. Zum Sortieren ziehen.';

  @override
  String get itemFormRemoveField => 'Feld entfernen';

  @override
  String get itemFormEditField => 'Feld bearbeiten';

  @override
  String get itemFormFieldNameRequired => 'Gib einen Feldnamen ein.';

  @override
  String get itemFormFieldTypeBoolean => 'Ja/Nein';

  @override
  String get itemFormAttachmentsNone => 'Noch keine Anhänge.';

  @override
  String get itemFormParentIsDescendant =>
      'Dieser Gegenstand liegt in diesem hier und kann daher nicht sein übergeordneter Gegenstand sein.';

  @override
  String get itemFormParentLoadError =>
      'Gegenstände konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get itemDetailOverdue => 'Überfällig';

  @override
  String itemDetailLendingLentOn(String date) {
    return 'Verliehen am $date';
  }

  @override
  String itemDetailLendingDueOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String itemDetailLendingReturnedOn(String date) {
    return 'Zurückgegeben am $date';
  }

  @override
  String get itemDetailMoreActions => 'Weitere Aktionen';

  @override
  String itemDetailLendingReturnConfirmBody(String borrower) {
    return 'Den an $borrower verliehenen Gegenstand als heute zurückgegeben markieren?';
  }

  @override
  String get itemDetailLendingReturnBeforeLent =>
      'Das Rückgabedatum darf nicht vor dem Verleihdatum liegen.';

  @override
  String itemDetailLendingCreated(String borrower) {
    return 'An $borrower verliehen.';
  }

  @override
  String itemDetailMaintenanceEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Tage',
      one: 'Täglich',
    );
    return '$_temp0';
  }

  @override
  String get itemDetailMaintenanceCompletedOn => 'Erledigt am';

  @override
  String get itemDetailMaintenanceCostInvalid =>
      'Gib einen gültigen Betrag ein, z. B. 12,50.';

  @override
  String get itemDetailMaintenanceDateRequired =>
      'Wähle ein geplantes Datum oder markiere den Eintrag als erledigt.';

  @override
  String get itemDetailActivityUnknownField => 'Ein Feld';

  @override
  String get itemDetailActivityEmptyValue => '(leer)';

  @override
  String get itemDetailActivityCreated => 'Erstellt';

  @override
  String get itemDetailActivityDeleted => 'Gelöscht';

  @override
  String get itemDetailActivityEdited => 'Bearbeitet';

  @override
  String get itemDetailActivityMoved => 'Verschoben';

  @override
  String get itemDetailActivityCondition => 'Zustand';

  @override
  String get itemDetailActivityLent => 'Verliehen';

  @override
  String get itemDetailActivityCreatedBody => 'Gegenstand erstellt';

  @override
  String get itemDetailActivityDeletedBody =>
      'Gegenstand in den Papierkorb verschoben';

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
    return 'Von $from nach $to verschoben';
  }

  @override
  String itemDetailActivityConditionBody(String from, String to) {
    return 'Zustand von $from zu $to geändert';
  }

  @override
  String get itemDetailActivityLentBody => 'Gegenstand verliehen';

  @override
  String get itemDetailActivityReturnedBody => 'Gegenstand zurückgegeben';

  @override
  String get itemDetailActivityFilterEmptyTitle =>
      'Nichts passt zu diesem Filter';

  @override
  String get itemDetailActivityFilterEmptyBody =>
      'Wähle „Alle“, um alle Ereignisse dieses Gegenstands zu sehen.';

  @override
  String get itemDetailDeleteBody =>
      'Er wird in den Papierkorb verschoben und kann dort wiederhergestellt werden.';

  @override
  String get itemDetailDeleteConfirm => 'In den Papierkorb';

  @override
  String get itemDetailDeleteKeep => 'Behalten';

  @override
  String get itemDetailMovedToTrash =>
      'Gegenstand in den Papierkorb verschoben.';

  @override
  String get itemDetailUndo => 'Rückgängig';

  @override
  String itemDetailDuplicateSuccess(String name) {
    return '$name erstellt.';
  }

  @override
  String get itemDetailDuplicateError =>
      'Der Gegenstand konnte nicht dupliziert werden. Versuch es erneut.';

  @override
  String itemDetailPhotoCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get itemDetailSubItemsError =>
      'Untergeordnete Gegenstände konnten nicht geladen werden.';

  @override
  String get itemDetailFieldYes => 'Ja';

  @override
  String get itemDetailFieldNo => 'Nein';

  @override
  String get itemDetailDuplicateCopyPrefix => 'Kopie von ';

  @override
  String get itemDetailShare => 'Teilen';

  @override
  String get itemDetailShareLinkCopied => 'Freigabelink kopiert';

  @override
  String get itemDetailActionMove => 'Verschieben';

  @override
  String get itemDetailActionLend => 'Verleihen';

  @override
  String get itemDetailActionLabel => 'Etikett';

  @override
  String get itemDetailActionCopy => 'Kopieren';

  @override
  String get itemDetailMoved => 'Gegenstand verschoben';

  @override
  String get itemDetailMoveError =>
      'Der Gegenstand konnte nicht verschoben werden.';

  @override
  String get itemDetailFactWorth => 'Wert';

  @override
  String get itemDetailFactBought => 'Gekauft';

  @override
  String get itemDetailFactWarrantyUntil => 'Garantie bis';

  @override
  String get itemDetailFactHowMany => 'Anzahl';

  @override
  String get itemDetailHistoryTitle => 'Verlauf';

  @override
  String get itemDetailSeeAll => 'Alle anzeigen';

  @override
  String itemDetailLentSince(String date) {
    return 'Seit $date';
  }

  @override
  String itemDetailServiceDueOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String itemDetailWarrantyUntil(String date) {
    return 'Bis $date';
  }

  @override
  String get itemDetailMarkDone => 'Als erledigt markieren';

  @override
  String get itemDetailSaveReceipt => 'Beleg speichern';

  @override
  String get itemDetailSectionEmpty => 'Noch nichts eingetragen';

  @override
  String get itemsListImportDone =>
      'Import abgeschlossen. Deine Artikelliste ist aktuell.';

  @override
  String get locationBulkDuplicatePrefixLabel => 'Namenspräfix (optional)';

  @override
  String get locationBulkDuplicateDefaultPrefix => 'Kopie von ';

  @override
  String get taxonomyPickerSelect => 'Auswählen';

  @override
  String get taxonomyPickerNone => 'Keine Auswahl';

  @override
  String get locationsUiExpand => 'Aufklappen';

  @override
  String get locationsUiCollapse => 'Zuklappen';

  @override
  String locationsUiRowActions(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get locationsUiEdit => 'Ort bearbeiten';

  @override
  String get locationsUiDelete => 'Ort löschen';

  @override
  String get locationsUiAddChild => 'Unterort hinzufügen';

  @override
  String get locationsUiOpenItem => 'Artikel öffnen';

  @override
  String get locationsUiEmptyTitle => 'Noch keine Orte';

  @override
  String get locationsUiEmptyBody =>
      'Beginne mit einem Raum und lege darin Regale, Schubladen oder Kisten an, damit du immer weißt, wo etwas liegt.';

  @override
  String get locationsUiEmptyAction => 'Ersten Ort anlegen';

  @override
  String get locationsUiFilterEmptyTitle => 'Keine Orte passen zum Filter';

  @override
  String get locationsUiFilterEmptyBody =>
      'Passe den Filter an oder setze ihn zurück, um mehr Orte zu sehen.';

  @override
  String get locationsUiSearchHint => 'Orte durchsuchen';

  @override
  String locationsUiSearchEmpty(String query) {
    return 'Keine Orte passen zu „$query“';
  }

  @override
  String get locationsUiClearSearch => 'Suche löschen';

  @override
  String get locationsUiRefreshPartial =>
      'Gespeichert, aber die Liste konnte nicht aktualisiert werden.';

  @override
  String get locationsUiFormCreateTitle => 'Neuer Ort';

  @override
  String get locationsUiFormName => 'Name';

  @override
  String get locationsUiFormNameHint => 'z. B. Garage, Küchenschublade';

  @override
  String get locationsUiFormDescription => 'Beschreibung';

  @override
  String get locationsUiFormNameRequired =>
      'Gib einen Namen für diesen Ort ein.';

  @override
  String get locationsUiFormNameDuplicate =>
      'Hier gibt es bereits einen Ort mit diesem Namen.';

  @override
  String get locationsUiFormCreateError =>
      'Hoomi konnte diesen Ort nicht anlegen. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get locationsUiFormUpdateError =>
      'Hoomi konnte diesen Ort nicht speichern. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get locationsUiFormDetailsLoadError =>
      'Die aktuelle Beschreibung konnte nicht geladen werden. Beim Speichern wird sie durch den angezeigten Text ersetzt.';

  @override
  String get locationsUiFormCreateAction => 'Ort anlegen';

  @override
  String get locationsUiFormSaveAction => 'Änderungen speichern';

  @override
  String get locationsUiCreated => 'Ort angelegt';

  @override
  String get locationsUiUpdated => 'Ort aktualisiert';

  @override
  String get locationsUiDeleted => 'Ort gelöscht';

  @override
  String get locationsUiDeleteError =>
      'Hoomi konnte diesen Ort nicht löschen. Versuche es erneut.';

  @override
  String get locationsUiParentLabel => 'Übergeordneter Ort';

  @override
  String get locationsUiNoParent => 'Keiner (oberste Ebene)';

  @override
  String get locationsUiParentPickerTitle => 'Übergeordneten Ort wählen';

  @override
  String get locationsUiParentBlocked =>
      'Ein Ort kann nicht in sich selbst verschoben werden';

  @override
  String get locationsUiParentNoMatches => 'Keine passenden Orte';

  @override
  String locationsUiDeleteTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String locationsUiDeleteItemsWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Die $count Artikel, die direkt an diesem Ort liegen, werden endgültig gelöscht.',
      one:
          'Der 1 Artikel, der direkt an diesem Ort liegt, wird endgültig gelöscht.',
      zero:
          'Alle Artikel, die direkt an diesem Ort liegen, werden endgültig gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String locationsUiDeleteChildrenNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Die $count Unterorte werden auf die oberste Ebene verschoben und behalten ihre Artikel.',
      one:
          'Der Unterort wird auf die oberste Ebene verschoben und behält seine Artikel.',
    );
    return '$_temp0';
  }

  @override
  String get locationsUiDeleteKeep => 'Ort behalten';

  @override
  String get locationsUiBackToLocations => 'Zurück zu den Orten';

  @override
  String get locationsUiAddItemHere => 'Artikel hier hinzufügen';

  @override
  String get locationsUiSubLocations => 'Unterorte';

  @override
  String locationsUiInParent(String parent) {
    return 'In $parent';
  }

  @override
  String get locationsUiBulkMove => 'An Ort verschieben';

  @override
  String get locationsUiBulkSetQuantity => 'Menge festlegen';

  @override
  String get locationsUiBulkMaintenance => 'Wartungseintrag hinzufügen';

  @override
  String get locationsUiBulkDuplicate => 'Duplizieren';

  @override
  String get locationsUiBulkQuantityInvalid => 'Gib eine ganze Zahl ab 0 ein.';

  @override
  String get locationsUiBulkContinue => 'Weiter';

  @override
  String get locationsUiCostInvalid => 'Gib einen gültigen Betrag ein.';

  @override
  String get floorPlanReplace => 'Bild ersetzen';

  @override
  String get floorPlanReplaceTitle => 'Grundriss ersetzen?';

  @override
  String floorPlanReplaceBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Das aktuelle Bild wird ersetzt. Die $count Markierungen bleiben an ihrer Stelle – verschiebe sie, falls das neue Bild anders aufgebaut ist.',
      one:
          'Das aktuelle Bild wird ersetzt. Die Markierung bleibt an ihrer Stelle – verschiebe sie, falls das neue Bild anders aufgebaut ist.',
      zero: 'Das aktuelle Bild wird ersetzt.',
    );
    return '$_temp0';
  }

  @override
  String get floorPlanReplaceConfirm => 'Ersetzen';

  @override
  String locationsDeleteItemsQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel liegen direkt an diesem Ort. Wohin sollen sie?',
      one: '1 Artikel liegt direkt an diesem Ort. Wohin soll er?',
    );
    return '$_temp0';
  }

  @override
  String get locationsDeleteEmptyNote =>
      'Direkt an diesem Ort liegen keine Artikel.';

  @override
  String locationsDeleteMoveToParent(String name) {
    return 'Nach „$name“ verschieben';
  }

  @override
  String get locationsDeleteMoveToTrash =>
      'In den Papierkorb verschieben (später wiederherstellbar)';

  @override
  String get locationsDeleteHasItemsError =>
      'An diesem Ort liegen noch Artikel. Lade neu und versuche es erneut.';

  @override
  String get locationsInvalidParentError =>
      'Dieser übergeordnete Ort ist nicht möglich. Wähle einen anderen Ort.';

  @override
  String get locationsFormDescriptionKeepHint =>
      'Leer lassen, um die aktuelle Beschreibung zu behalten.';

  @override
  String get floorPlanSourceGallery => 'Aus Galerie wählen';

  @override
  String get floorPlanSourceCamera => 'Foto aufnehmen';

  @override
  String get floorPlanUploadUnsupported =>
      'Verwende ein JPG-, PNG-, GIF-, WebP- oder HEIC-Bild.';

  @override
  String get floorPlanUploadTooLarge =>
      'Dieses Bild ist größer als 10 MB. Wähle ein kleineres.';

  @override
  String get floorPlanUploaded => 'Grundriss gespeichert';

  @override
  String get floorPlanDeleted => 'Grundriss gelöscht';

  @override
  String get floorPlanDeleteError =>
      'Hoomi konnte den Grundriss nicht löschen. Versuche es erneut.';

  @override
  String get floorPlanImageError =>
      'Hoomi konnte das Grundrissbild nicht laden.';

  @override
  String floorPlanMarkerSemantics(String itemName) {
    return 'Markierung: $itemName';
  }

  @override
  String get floorPlanMarkerOpenItem => 'Gegenstand öffnen';

  @override
  String get floorPlanMarkerRemove => 'Markierung entfernen';

  @override
  String get floorPlanMoveHint =>
      'Tippe auf eine Markierung für Optionen. Lange drücken und ziehen, um sie zu verschieben.';

  @override
  String get floorPlanCancelPlacement => 'Platzieren abbrechen';

  @override
  String get floorPlanSaving => 'Änderungen werden gespeichert…';

  @override
  String get floorPlanUnnamedItem => 'Unbenannter Gegenstand';

  @override
  String get floorPlanNoPermissionBody =>
      'Bitte eine Person mit Adminrechten der Sammlung, einen Grundriss hinzuzufügen.';

  @override
  String get floorPlanAddPreview => 'Grundriss hinzufügen';

  @override
  String get roomsViewTree => 'Baum';

  @override
  String roomsSummary(int rooms, int items) {
    String _temp0 = intl.Intl.pluralLogic(
      rooms,
      locale: localeName,
      other: '$rooms Räume',
      one: '1 Raum',
    );
    String _temp1 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items Artikel',
      one: '1 Artikel',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String roomsCardCounts(int items, int spots) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items Artikel',
      one: '1 Artikel',
    );
    String _temp1 = intl.Intl.pluralLogic(
      spots,
      locale: localeName,
      other: '$spots Plätze',
      one: '1 Platz',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get roomsAddRoom => 'Raum hinzufügen';

  @override
  String get roomsSpotsTitle => 'Plätze in diesem Raum';

  @override
  String get roomsEverywhere => 'Überall';

  @override
  String get roomsSpotOpenHint => 'Diesen Platz öffnen';

  @override
  String get roomsRecentlyAdded => 'Kürzlich hier hinzugefügt';

  @override
  String get catalogTypeFilament => 'Filament';

  @override
  String get catalogTypeResin => 'Harz';

  @override
  String get catalogTypeSpool => 'Spule';

  @override
  String get catalogTypeSpare => 'Ersatzteile';

  @override
  String get catalogTypeReceipt => 'Beleg';

  @override
  String get catalogTypeIngredient => 'Zutat';

  @override
  String get catalogTypeCleaning => 'Reinigung';

  @override
  String get catalogTypeHardware => 'Werkzeug & Material';

  @override
  String get catalogTypeOffice => 'Büro';

  @override
  String get catalogTypeClothing => 'Kleidung';

  @override
  String get catalogTypeShoes => 'Schuhe';

  @override
  String get catalogTypeAccessory => 'Accessoire';

  @override
  String get catalogTypeWatch => 'Uhr';

  @override
  String get catalogTypeBag => 'Tasche';

  @override
  String get catalogTypeJewelry => 'Schmuck';

  @override
  String get catalogTypePerfume => 'Parfüm';

  @override
  String get catalogTypeMeter => 'Zähler';

  @override
  String get taxonomyPickerSelectLocations => 'Orte auswählen';

  @override
  String get taxonomyPickerSelectLocation => 'Ort auswählen';

  @override
  String get taxonomyPickerSelectTags => 'Tags auswählen';

  @override
  String get taxonomyPickerApply => 'Übernehmen';

  @override
  String get taxonomyPickerSearchLabel => 'Suchen';

  @override
  String get taxonomyPickerRefresh => 'Aktualisieren';

  @override
  String get taxonomyPickerClear => 'Auswahl aufheben';

  @override
  String taxonomyPickerSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgewählt',
      one: '1 ausgewählt',
      zero: 'Nichts ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get taxonomyPickerLoadError =>
      'Die Optionen konnten nicht geladen werden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get taxonomyPickerNoLocations => 'Noch keine Orte';

  @override
  String get taxonomyPickerNoTags => 'Noch keine Tags';

  @override
  String get taxonomyPickerNoMatches => 'Keine Treffer';

  @override
  String get taxonomyPickerNoMatchesBody =>
      'Versuche einen anderen Suchbegriff.';

  @override
  String taxonomyPickerItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände',
      one: '1 Gegenstand',
    );
    return '$_temp0';
  }

  @override
  String taxonomyPickerRemove(String label) {
    return '$label entfernen';
  }

  @override
  String get itemSearchSheetError =>
      'Gegenstände konnten nicht geladen werden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get itemSearchSheetNoItems =>
      'An diesem Ort gibt es noch keine Gegenstände.';

  @override
  String get profilePageDescription =>
      'Deine Kontodaten und Anmeldesicherheit.';

  @override
  String get profileChangePasswordDescription =>
      'Wähle ein neues Passwort für die Anmeldung.';

  @override
  String get editProfileDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get editProfileDiscardBody =>
      'Deine Profiländerungen sind noch nicht gespeichert. Wenn du jetzt gehst, gehen sie verloren.';

  @override
  String get editProfileKeepEditing => 'Weiter bearbeiten';

  @override
  String get editProfileDiscard => 'Verwerfen';

  @override
  String get securityEventPasswordChanged => 'Passwort geändert';

  @override
  String get securityEventTwoFactorEnabled =>
      'Zwei-Faktor-Authentifizierung aktiviert';

  @override
  String get securityEventTwoFactorDisabled =>
      'Zwei-Faktor-Authentifizierung deaktiviert';

  @override
  String get securityEventRecoveryCodesRegenerated =>
      'Neue Wiederherstellungscodes erstellt';

  @override
  String get securityEventLinkedAccountAdded => 'Verknüpftes Konto hinzugefügt';

  @override
  String get securityEventLinkedAccountRemoved => 'Verknüpftes Konto entfernt';

  @override
  String get securityTotpCodeInvalid =>
      'Dieser Code hat nicht funktioniert. Prüfe deine Authenticator-App und versuche es erneut.';

  @override
  String get securityTotpSecretLabel => 'Geheimer Schlüssel';

  @override
  String get securityTotpCopySecret => 'Geheimen Schlüssel kopieren';

  @override
  String get securityTotpRecoveryCodesBody =>
      'Bewahre diese Codes sicher auf. Jeder Code funktioniert einmal, falls du keinen Zugriff mehr auf deine Authenticator-App hast. Sie werden nicht erneut angezeigt.';

  @override
  String get securityTotpRecoveryCodesDone => 'Ich habe sie gespeichert';

  @override
  String get securityRegenerateCodesTitle =>
      'Neue Wiederherstellungscodes erstellen?';

  @override
  String get securityRegenerateCodesBody =>
      'Deine aktuellen Wiederherstellungscodes funktionieren dann sofort nicht mehr.';

  @override
  String get securityRegenerateCodesConfirm => 'Neue Codes erstellen';

  @override
  String get securityLinkedAccountUnlinked => 'Konto getrennt.';

  @override
  String get securityTotpTurnedOn =>
      'Zwei-Faktor-Authentifizierung ist aktiviert.';

  @override
  String get securityTotpTurnedOff => 'Authenticator-App entfernt.';

  @override
  String get securityTotpOpenApp => 'In Authenticator-App öffnen';

  @override
  String get securityTotpOpenAppFailed =>
      'Keine Authenticator-App gefunden. Kopiere den geheimen Schlüssel und füge ihn manuell hinzu.';

  @override
  String get stFormEssentials => 'Das Wichtigste';

  @override
  String get stFormEssentialsDescription =>
      'Was es ist, was es kostet und wann es sich verlängert.';

  @override
  String get stFormMoreDetails => 'Weitere Angaben';

  @override
  String get stFormMoreDetailsDescription =>
      'Optional: Anbieter, Website, Startdatum, Zahlung, Vertrag und Notizen.';

  @override
  String get stFormCustomDays => 'Wiederholt sich alle (Tage)';

  @override
  String get stFormCustomDaysInvalid =>
      'Gib eine ganze Zahl von 1 bis 3650 Tagen ein';

  @override
  String get stFormAmountInvalid =>
      'Gib einen Betrag größer als 0 ein, z. B. 9,99';

  @override
  String get stFormNameTooLong => 'Verwende höchstens 255 Zeichen';

  @override
  String get stFormStartDate => 'Startdatum';

  @override
  String get stFormNextBeforeStart =>
      'Die nächste Abrechnung kann nicht vor dem Startdatum liegen';

  @override
  String get stFormNotSet => 'Nicht festgelegt';

  @override
  String get stFormClearDate => 'Datum entfernen';

  @override
  String stFormSelectDate(String label) {
    return '$label auswählen';
  }

  @override
  String get stFormPaymentMethodHint => 'z. B. Visa mit Endung 4242, PayPal';

  @override
  String get stFormUrlHint => 'z. B. netflix.com';

  @override
  String get stFormAutoRenewSubtitle =>
      'Verlängert sich am Ende jedes Zeitraums automatisch';

  @override
  String get stFormContractNone => 'Kein fester Vertrag';

  @override
  String get stFormDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get stFormDiscardBody =>
      'Du hast ungespeicherte Änderungen. Wenn du jetzt gehst, gehen sie verloren.';

  @override
  String get stFormKeepEditing => 'Weiter bearbeiten';

  @override
  String get stFormDiscard => 'Verwerfen';

  @override
  String get stFormNoPermission =>
      'Nur der Haushaltsbesitzer kann Abos ändern.';

  @override
  String get stFormOpenWebsite => 'Website öffnen';

  @override
  String get stFormOpenLinkError => 'Der Link konnte nicht geöffnet werden.';

  @override
  String get stFormMoreActions => 'Weitere Aktionen';

  @override
  String stFormPausedUntil(String date) {
    return 'Pausiert bis $date';
  }

  @override
  String stFormEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Tage',
      one: 'Jeden Tag',
    );
    return '$_temp0';
  }

  @override
  String get stFormNotFoundTitle => 'Abo nicht gefunden';

  @override
  String get stFormNotFoundBody =>
      'Es wurde möglicherweise auf einem anderen Gerät gelöscht.';

  @override
  String get stFormBackToList => 'Zurück zu den Abos';

  @override
  String get stFormDocumentOpen => 'Dokument öffnen';

  @override
  String stFormDocumentDeleteTitle(String title) {
    return '„$title“ löschen?';
  }

  @override
  String get stFormDocumentDeleteBody =>
      'Das Dokument wird von diesem Abo entfernt.';

  @override
  String get stFormDocumentDelete => 'Dokument löschen';

  @override
  String get stFormDocumentDeleted => 'Dokument gelöscht';

  @override
  String get stFormDocumentAdded => 'Dokument hinzugefügt';

  @override
  String get stFormDocumentType => 'Art';

  @override
  String get stFormDocTypeDocument => 'Dokument';

  @override
  String get stFormDocTypeInvoice => 'Rechnung';

  @override
  String get stFormDocTypeContract => 'Vertrag';

  @override
  String get stFormDocTypeReceipt => 'Beleg';

  @override
  String get stFormDocumentUrlHint =>
      'Link zur Datei, z. B. in deinem Cloud-Speicher';

  @override
  String get stFormBudgetDelete => 'Budget entfernen';

  @override
  String get stFormBudgetClearAll => 'Alle Budgets löschen';

  @override
  String get stFormBudgetClearBody =>
      'Alle monatlichen Limits werden entfernt. Abos bleiben unverändert.';

  @override
  String stFormBudgetRemoveTitle(String currency) {
    return 'Budget für $currency entfernen?';
  }

  @override
  String get stFormBudgetSaved => 'Budget gespeichert';

  @override
  String get stFormBudgetRemoved => 'Budget entfernt';

  @override
  String stFormBudgetPercentUsed(String percent) {
    return '$percent genutzt';
  }

  @override
  String stFormBudgetExcluded(String currencies) {
    return 'Nicht berücksichtigt (kein Budget): $currencies';
  }

  @override
  String stFormBudgetEdit(String currency) {
    return 'Budget für $currency bearbeiten';
  }

  @override
  String get stFormExportError =>
      'Der Export konnte nicht erstellt werden. Versuche es erneut.';

  @override
  String get stFormMixedCurrencies => 'Summen je Währung';

  @override
  String get stFormImportMapsTo => 'Zuordnen zu';

  @override
  String stFormImportReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen bereit zum Import',
      one: '1 Zeile bereit zum Import',
      zero: 'Keine Zeilen bereit',
    );
    return '$_temp0';
  }

  @override
  String stFormImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen werden übersprungen',
      one: '1 Zeile wird übersprungen',
    );
    return '$_temp0';
  }

  @override
  String stFormImportMissingColumns(String fields) {
    return 'Wähle eine Spalte für: $fields';
  }

  @override
  String get stFormImportErrName => 'Name fehlt';

  @override
  String get stFormImportErrAmount => 'Betrag ist keine positive Zahl';

  @override
  String get stFormImportErrCurrency =>
      'Währung muss ein dreistelliger Code wie EUR sein';

  @override
  String get stFormImportErrCycle =>
      'Abrechnungszeitraum ist nicht wöchentlich, monatlich, vierteljährlich oder jährlich';

  @override
  String get stFormImportErrDate => 'Datum ist ungültig (JJJJ-MM-TT verwenden)';

  @override
  String stFormImportCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Abos importieren',
      one: '1 Abo importieren',
    );
    return '$_temp0';
  }

  @override
  String stFormImportTruncated(int shown, int total) {
    return 'Nur die ersten $shown von $total Zeilen können auf einmal importiert werden.';
  }

  @override
  String get stFormImportFailedRows => 'Fehlgeschlagene Zeilen';

  @override
  String get stFormImportViewList => 'Abos anzeigen';

  @override
  String get stFormImportChooseAnother => 'Andere Datei wählen';

  @override
  String get stFormImportDefaultsNote =>
      'Fehlende Kategorie wird zu Sonstiges. Fehlendes Startdatum wird heute; ein fehlendes nächstes Abrechnungsdatum wird aus Startdatum und Zeitraum berechnet.';

  @override
  String stFormRequiredMark(String label) {
    return '$label *';
  }

  @override
  String stListMoreCurrencies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count weitere Währungen',
      one: '+1 weitere Währung',
    );
    return '$_temp0';
  }

  @override
  String get stListRenewingSoon => 'Bald fällig';

  @override
  String stListResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Abonnements',
      one: '1 Abonnement',
      zero: 'Keine Abonnements',
    );
    return '$_temp0';
  }

  @override
  String get stListDashboardEmptyBody =>
      'Füge Dienste hinzu, für die du regelmäßig zahlst, etwa Streaming, Software oder Versicherungen, um deine monatlichen Ausgaben und anstehenden Verlängerungen an einem Ort zu sehen. Du hast schon eine Liste? Importiere sie aus einer CSV-Datei.';

  @override
  String stListRenewalInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verlängert sich in $count Tagen',
      one: 'Verlängert sich morgen',
      zero: 'Verlängert sich heute',
    );
    return '$_temp0';
  }

  @override
  String get stListHealthOk => 'In Ordnung';

  @override
  String get stListHealthMissingPayment => 'Keine Zahlungsmethode';

  @override
  String get stListActivityCreated => 'Hinzugefügt';

  @override
  String get stListActivityUpdated => 'Aktualisiert';

  @override
  String get stListActivityPaused => 'Pausiert';

  @override
  String get stListActivityResumed => 'Fortgesetzt';

  @override
  String get stListActivityCancelled => 'Gekündigt';

  @override
  String get stListActivityReactivated => 'Reaktiviert';

  @override
  String get stListActivityReminded => 'Erinnerung gesendet';

  @override
  String subsRegularPayments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regelmäßige Zahlungen',
      one: '1 regelmäßige Zahlung',
      zero: 'Keine regelmäßigen Zahlungen',
    );
    return '$_temp0';
  }

  @override
  String get subsHeroLead => 'Du zahlst etwa';

  @override
  String subsHeroYearly(String amount) {
    return 'Das sind etwa $amount im Jahr.';
  }

  @override
  String get subsPerWeek => 'pro Woche';

  @override
  String get subsPerMonth => 'im Monat';

  @override
  String get subsPerQuarter => 'pro Quartal';

  @override
  String get subsPerYear => 'im Jahr';

  @override
  String get subsEveryWeek => 'jede Woche';

  @override
  String get subsEveryMonth => 'jeden Monat';

  @override
  String get subsEveryQuarter => 'jedes Quartal';

  @override
  String get subsEveryYear => 'jedes Jahr';

  @override
  String subsNextPayment(String date) {
    return 'Nächste Zahlung: $date';
  }

  @override
  String subsPaidFromBanner(String method) {
    return 'Von $method';
  }

  @override
  String get subsDetailsSection => 'Details';

  @override
  String get subsFactYearly => 'Pro Jahr';

  @override
  String get subsFactPaidFrom => 'Bezahlt von';

  @override
  String get subsFactStarted => 'Seit';

  @override
  String get subsCancelledThis => 'Ich habe gekündigt';

  @override
  String get maintenanceStatusOverdue => 'Überfällig';

  @override
  String get maintenanceFilterAll => 'Alle';

  @override
  String get maintenanceFilterOverdue => 'Überfällig';

  @override
  String get maintenanceFilterThisWeek => 'Diese Woche';

  @override
  String get maintenanceFilterThisMonth => 'Diesen Monat';

  @override
  String get maintenanceFilterEmptyTitle => 'Keine Einträge für diesen Filter';

  @override
  String get maintenanceFilterEmptyBody =>
      'Wähle einen anderen Filter, um weitere Einträge zu sehen.';

  @override
  String get maintenanceShowAll => 'Alle anzeigen';

  @override
  String get maintenanceSearchHint => 'Wartung durchsuchen';

  @override
  String get maintenanceEntryGoneSnackbar =>
      'Dieser Eintrag existiert nicht mehr.';

  @override
  String get subTrackerConflictAlreadyCancelled =>
      'Dieses Abonnement ist bereits gekündigt.';

  @override
  String get subTrackerConflictNotCancelled =>
      'Dieses Abonnement ist nicht gekündigt.';

  @override
  String get subTrackerConflictPauseCancelled =>
      'Ein gekündigtes Abonnement kann nicht pausiert werden.';

  @override
  String get subTrackerConflictAlreadyPaused =>
      'Dieses Abonnement ist bereits pausiert.';

  @override
  String get subTrackerConflictNotPaused =>
      'Dieses Abonnement ist nicht pausiert.';

  @override
  String get subTrackerConflictChanged =>
      'Dieses Abonnement wurde auf einem anderen Gerät geändert. Prüfe es und versuche es erneut.';

  @override
  String subTrackerHistoryCurrencyNote(String currency) {
    return 'Beträge in $currency. Andere Währungen sind nicht enthalten.';
  }

  @override
  String get maintenanceSnoozeAction => 'Verschieben';

  @override
  String get maintenanceSnoozeTitle => 'Verschieben bis';

  @override
  String get maintenanceSnoozeOneWeek => '1 Woche';

  @override
  String get maintenanceSnoozeTwoWeeks => '2 Wochen';

  @override
  String get maintenanceSnoozeOneMonth => '1 Monat';

  @override
  String get maintenanceSnoozePickDate => 'Datum wählen';

  @override
  String maintenanceSnoozedSnackbar(String date) {
    return 'Verschoben auf $date';
  }

  @override
  String get maintenanceSnoozeErrorSnackbar =>
      'Verschieben fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get maintenanceLoadMoreAction => 'Mehr laden';

  @override
  String get maintenanceLoadMoreError =>
      'Weitere Einträge konnten nicht geladen werden.';

  @override
  String get maintenanceSelectItemTitle => 'Gegenstand wählen';

  @override
  String get maintenanceSelectItemHint => 'Gegenstände suchen';

  @override
  String get maintenanceItemsLoadError =>
      'Deine Gegenstände konnten nicht geladen werden.';

  @override
  String maintenanceDueOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String maintenanceCompletedOnDate(String date) {
    return 'Erledigt am $date';
  }

  @override
  String get maintenanceNoDate => 'Kein Datum';

  @override
  String maintenanceThisWeekCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben diese Woche',
      one: '1 Aufgabe diese Woche',
      zero: 'Diese Woche nichts zu tun',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceGroupLate => 'Überfällig';

  @override
  String get maintenanceGroupLater => 'Später';

  @override
  String maintenanceDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage überfällig',
      one: '1 Tag überfällig',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceDueToday => 'Heute';

  @override
  String get maintenanceDueTomorrow => 'Morgen';

  @override
  String maintenanceDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Tagen',
      one: 'In 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceDoneAction => 'Erledigt';

  @override
  String maintenanceDoneNextIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erledigt. Nächstes Mal in $count Tagen',
      one: 'Erledigt. Nächstes Mal in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceAddReminder => 'Erinnerung hinzufügen';

  @override
  String get maintenanceDetailDueToday => 'Heute fällig';

  @override
  String maintenanceDetailDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Tagen fällig',
      one: 'Morgen fällig',
    );
    return '$_temp0';
  }

  @override
  String get maintenanceNextWeekAction => 'Nächste Woche';

  @override
  String get maintenanceMarkDoneAction => 'Als erledigt markieren';

  @override
  String get maintenanceHowToTitle => 'So geht\'s';

  @override
  String get maintenanceDetailsTitle => 'Details';

  @override
  String get maintenanceRepeatsLabel => 'Wiederholung';

  @override
  String get maintenanceRepeatsNever => 'Keine Wiederholung';

  @override
  String get maintenanceForItemLabel => 'Für';

  @override
  String maintenanceOpenItem(String name) {
    return 'Gegenstand $name öffnen';
  }

  @override
  String payWizardStepOf(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get payWizardStep1Body =>
      'Mit einer einmaligen Lizenz betreibst du Hoomi auf deinem eigenen Server. Nach dem Kauf verbindest du die App damit.';

  @override
  String get payGuardUpgradeBody =>
      'Wechsle in einen höheren Tarif, um diese Funktion freizuschalten.';

  @override
  String payGuardVerifyError(String featureName) {
    return 'Dein Zugriff auf $featureName konnte nicht geprüft werden.';
  }

  @override
  String get payGuardVerifyErrorGeneric =>
      'Dein Zugriff auf diese Funktion konnte nicht geprüft werden.';

  @override
  String get payCheckoutOpened =>
      'Die Kasse wurde im Browser geöffnet. Dein Tarif wird aktualisiert, sobald du zu Hoomi zurückkehrst.';

  @override
  String get printingExtraFieldCreateTitle => 'Zusatzfeld erstellen';

  @override
  String get printingExtraFieldEditTitle => 'Zusatzfeld bearbeiten';

  @override
  String get printingExtraFieldCreateAction => 'Erstellen';

  @override
  String get printingExtraFieldNameLabel => 'Name';

  @override
  String get printingExtraFieldNameRequired => 'Name ist erforderlich';

  @override
  String get printingExtraFieldTypeLabel => 'Feldtyp';

  @override
  String get printingExtraFieldTypeText => 'Text';

  @override
  String get printingExtraFieldTypeNumber => 'Zahl';

  @override
  String get printingExtraFieldTypeSelect => 'Einfachauswahl';

  @override
  String get printingExtraFieldTypeMultiselect => 'Mehrfachauswahl';

  @override
  String get printingExtraFieldTypeDate => 'Datum';

  @override
  String get printingExtraFieldTypeBoolean => 'Ja / Nein';

  @override
  String get printingExtraFieldUnitLabel => 'Einheit (optional)';

  @override
  String get printingExtraFieldUnitHint => 'mm, g, °C, …';

  @override
  String get printingExtraFieldDefaultLabel => 'Standardwert (optional)';

  @override
  String get printingExtraFieldDefaultHintNumber => 'z. B. 1,75';

  @override
  String get printingExtraFieldDefaultHintDate => 'JJJJ-MM-TT';

  @override
  String get printingExtraFieldDefaultHintBoolean => 'true oder false';

  @override
  String get printingExtraFieldDefaultInvalid =>
      'Dieser Wert passt nicht zum Feldtyp';

  @override
  String get printingExtraFieldChoiceLabel => 'Option';

  @override
  String get printingExtraFieldAddChoice => 'Option hinzufügen';

  @override
  String get printingExtraFieldChoicesRequired =>
      'Mindestens eine Option hinzufügen';

  @override
  String get printingExtraFieldSortOrderLabel => 'Sortierreihenfolge';

  @override
  String get printingExtraFieldWholeNumber => 'Bitte eine ganze Zahl eingeben';

  @override
  String printingExtraFieldAppliesTo(String entity) {
    return 'Gilt für: $entity';
  }

  @override
  String printingExtraFieldSaved(String name) {
    return 'Zusatzfeld „$name“ gespeichert';
  }

  @override
  String get printingExtraFieldSaveFailed =>
      'Das Zusatzfeld konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get printingWidgetStatCardsSubtitle =>
      'Übersichtskarten zu Bestand, Kosten und Aufträgen';

  @override
  String get printingWidgetConsumptionSubtitle =>
      'Filamentverbrauch im Zeitverlauf';

  @override
  String get printingWidgetSpendSubtitle => 'Entwicklung der Ausgaben';

  @override
  String get printingWidgetUsageByTypeSubtitle =>
      'Aufschlüsselung nach Filamenttyp';

  @override
  String get printingWidgetCostByMaterialSubtitle =>
      'Kosten nach Material gruppiert';

  @override
  String get printingWidgetTimeByMaterialSubtitle =>
      'Druckstunden nach Material';

  @override
  String get printingWidgetTimeByPrinterSubtitle => 'Druckstunden pro Drucker';

  @override
  String get printingSettingsMonthsSuffix => 'Mon.';

  @override
  String get printingSettingsDiscardTitle =>
      'Nicht gespeicherte Änderungen verwerfen?';

  @override
  String get printingSettingsKeepEditing => 'Weiter bearbeiten';

  @override
  String get printingBackupInvalidFile =>
      'Diese Datei ist keine gültige 3D-Druck-Sicherung.';

  @override
  String get printingPrinterAutoJobsTitle => 'Automatisch erfasste Aufträge';

  @override
  String get printingPrinterAutoJobsEmpty =>
      'Für diesen Drucker wurden noch keine Aufträge automatisch erfasst.';

  @override
  String get printingPrinterAutoJobsError =>
      'Aufträge konnten nicht geladen werden.';

  @override
  String get printingJobUntitled => 'Unbenannter Auftrag';

  @override
  String get printingPrinterTestLoopbackRejected =>
      'Ein Drucker unter einer Loopback- oder Link-Local-Adresse kann nicht getestet werden';

  @override
  String get printingPrinterUrlInvalid =>
      'Gültige URL eingeben, die mit http://, https://, ws:// oder wss:// beginnt';

  @override
  String get printingLabelPresetWholeNumberMin1 =>
      'Bitte eine ganze Zahl ab 1 eingeben.';

  @override
  String get printingFilamentFormResinTypeLabel => 'Harztyp (optional)';

  @override
  String get printingFilamentFormMaterialHint => 'z. B. PLA, PETG';

  @override
  String get printingFilamentFormResinTypeHint => 'z. B. Standard, ABS-ähnlich';

  @override
  String get printingFilamentFormSectionBasics => 'Grunddaten';

  @override
  String get printingFilamentFormSectionFilament => 'Filament-Einstellungen';

  @override
  String get printingFilamentFormSectionResin => 'Harz-Einstellungen';

  @override
  String get printingFilamentFormSectionCosts => 'Kosten & Details';

  @override
  String get printingFilamentFormManufacturerNone => 'Keiner';

  @override
  String get printingFilamentFormDensityInvalid =>
      'Dichte größer als 0 eingeben';

  @override
  String get printingFilamentFormNumberInvalid => 'Gültige Zahl eingeben';

  @override
  String get printingFilamentFormTempRangeInvalid =>
      'Max darf nicht unter Min liegen';

  @override
  String get printingFilamentFormColorNameLabel => 'Farbname (optional)';

  @override
  String printingFilamentFormColorsLabel(int count) {
    return 'Farben ($count/5)';
  }

  @override
  String get printingFilamentFormMaxColors => 'Maximal 5 Farben';

  @override
  String printingFilamentFormRemoveColor(String color) {
    return 'Farbe $color entfernen';
  }

  @override
  String get printingTriStateYes => 'Ja';

  @override
  String get printingTriStateNo => 'Nein';

  @override
  String get printingFilamentFormNetWeight => 'Nettogewicht (g)';

  @override
  String get printingFilamentFormSpoolWeight => 'Leerspulengewicht (g)';

  @override
  String get printingFilamentFormArticleNumber => 'Artikelnummer (optional)';

  @override
  String get printingFilamentDeleteHasSpools =>
      'Dieses Material wird noch von Spulen verwendet. Lösche sie oder weise ihnen zuerst ein anderes Material zu.';

  @override
  String get printingFilamentDeleteFailed =>
      'Material konnte nicht gelöscht werden. Bitte erneut versuchen.';

  @override
  String get printingCatalogEmptyFiltersBody =>
      'Keine Katalogeinträge entsprechen den aktiven Filtern.';

  @override
  String get printingCatalogFilterCustomMaterial => 'Eigenes…';

  @override
  String get printingCatalogFilterCustomMaterialHint => 'z. B. PLA-CF';

  @override
  String printingCatalogSelectionCapHint(int max) {
    return 'Wähle bis zu $max Einträge zum Importieren';
  }

  @override
  String get printingCatalogBulkResultConflicts => 'Namenskonflikte';

  @override
  String get printingImportSheetErrorGeneric =>
      'Filament konnte nicht importiert werden. Bitte erneut versuchen.';

  @override
  String get printingSpoolArchiveConfirmTitle => 'Spule archivieren?';

  @override
  String get printingSpoolUnarchiveConfirmTitle => 'Spule wiederherstellen?';

  @override
  String get printingSpoolArchiveConfirmBody =>
      'Sie wird in aktiven Listen ausgeblendet. Du kannst sie jederzeit wiederherstellen.';

  @override
  String get printingSpoolUnarchiveConfirmBody =>
      'Sie erscheint wieder in den aktiven Listen.';

  @override
  String get printingSpoolArchivedSnackbar => 'Spule archiviert';

  @override
  String get printingSpoolUnarchivedSnackbar => 'Spule wiederhergestellt';

  @override
  String printingSpoolOpenLocationSemantics(String name) {
    return 'Ort $name öffnen';
  }

  @override
  String get printingSpoolDeleteError =>
      'Spule konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get printingJobDeleteError =>
      'Auftrag konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get printingJobFormContinue => 'Fortfahren';

  @override
  String get printingJobFormPrinterNone => 'Kein Drucker';

  @override
  String get printingJobFormPrinterLabel => 'Drucker (optional)';

  @override
  String get printingJobFormNameRequired => 'Gib einen Auftragsnamen ein';

  @override
  String get printingJobFormInvalidNumber => 'Gib eine Zahl ab 0 ein';

  @override
  String printingJobFormSpoolRemaining(String grams) {
    return 'Restmenge auf der Spule: $grams g';
  }

  @override
  String printingJobFormExceedsRemaining(String grams) {
    return 'Der Verbrauch übersteigt die Restmenge der Spule ($grams g)';
  }

  @override
  String get printingJobFormLockedHelper =>
      'Kann nach dem Anlegen des Auftrags nicht geändert werden';

  @override
  String get printingPriceInvalid => 'Gib einen gültigen Preis ein';

  @override
  String printingSelectedCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String printingWeightHistoryJobRef(String id) {
    return 'Auftrag $id';
  }

  @override
  String get printingSpendFilterOneYear => '1J';

  @override
  String get printingSpendFilterTwoYears => '2J';

  @override
  String get printingSpendFilterAll => 'Alle';

  @override
  String get printingChartNoData => 'Noch keine Daten';

  @override
  String get printingSpoolMoveFailed =>
      'Spule konnte nicht verschoben werden. Versuche es erneut.';

  @override
  String get reportsExportsHeader => 'Exportieren';

  @override
  String get reportsInsightsHeader => 'Auswertungen';

  @override
  String get reportsGlassSubtitle =>
      'Einfache Übersichten zum Teilen oder Drucken';

  @override
  String get reportsGlassTabSummary => 'Übersicht';

  @override
  String get reportsGlassWorthTitle => 'Was deine Sachen wert sind';

  @override
  String reportsGlassWorthSubtitle(String total) {
    return '$total insgesamt, nach Raum';
  }

  @override
  String get reportsGlassSpendingTitle => 'Ausgaben diesen Monat';

  @override
  String get reportsGlassSpendingSubtitle => 'Nach Budget';

  @override
  String get reportsGlassWarrantiesTitle => 'Bald endende Garantien';

  @override
  String reportsGlassWarrantyUntil(String date) {
    return 'Bis $date';
  }

  @override
  String get reportsGlassPrintTitle => 'Drucken oder teilen';

  @override
  String get reportsGlassPrintSubtitle =>
      'Für Versicherung, Umzug oder zum Beschriften von Kisten';

  @override
  String get reportsInsuranceAllLocations => 'Alle Standorte';

  @override
  String get reportsInsuranceAllTags => 'Alle Tags';

  @override
  String get reportsInsuranceNoLocations => 'Noch keine Standorte';

  @override
  String get reportsInsuranceNoTags => 'Noch keine Tags';

  @override
  String get reportsInsuranceFiltersError =>
      'Die Filteroptionen konnten nicht geladen werden.';

  @override
  String get reportsLabelRows => 'Zeilen';

  @override
  String get reportsLabelPageSetup => 'Seite einrichten';

  @override
  String get reportsLabelSheetWidth => 'Bogenbreite (mm)';

  @override
  String get reportsLabelSheetHeight => 'Bogenhöhe (mm)';

  @override
  String get reportsLabelTopMargin => 'Rand oben/unten (mm)';

  @override
  String get reportsLabelSideMargin => 'Rand seitlich (mm)';

  @override
  String get reportsLabelStartPosition => 'Beginnen bei Etikett';

  @override
  String get reportsLabelStartPositionHint =>
      'Bereits benutzte Etiketten auf dem ersten Bogen überspringen.';

  @override
  String reportsLabelLayoutInvalid(int min) {
    return 'Die Etiketten passen nicht: Jedes braucht mindestens $min mm. Prüfe Zeilen, Spalten, Ränder und Startposition.';
  }

  @override
  String reportsLabelCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Etiketten',
      one: '1 Etikett',
    );
    return '$_temp0';
  }

  @override
  String reportsLabelPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten',
      one: '1 Seite',
    );
    return '$_temp0';
  }

  @override
  String get reportsErrorForbidden =>
      'Du hast keine Berechtigung, Berichte zu exportieren.';

  @override
  String get reportsErrorGeneric =>
      'Die Datei konnte nicht erstellt werden. Versuche es erneut.';

  @override
  String reportsCachedCopyShared(String date) {
    return 'Server nicht erreichbar – die am $date gespeicherte Kopie wurde geteilt.';
  }

  @override
  String get tagsSearchHint => 'Tags durchsuchen';

  @override
  String tagsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände',
      one: '1 Gegenstand',
      zero: 'Keine Gegenstände',
    );
    return '$_temp0';
  }

  @override
  String get tagsEmptyTitle => 'Noch keine Tags';

  @override
  String get tagsEmptySubtitle =>
      'Tags gruppieren Gegenstände über Orte hinweg, z. B. „Zerbrechlich“ oder „Mit Garantie“.';

  @override
  String get tagsCreateFirst => 'Ersten Tag erstellen';

  @override
  String tagsNoMatches(String query) {
    return 'Keine Tags passend zu „$query“';
  }

  @override
  String get tagsFieldName => 'Name';

  @override
  String get tagsFieldNameRequired => 'Gib einen Tag-Namen ein';

  @override
  String get tagsFieldDescription => 'Beschreibung (optional)';

  @override
  String get tagsFieldColor => 'Farbe';

  @override
  String get tagsColorCustom => 'Eigene Farbe';

  @override
  String tagsColorOption(String color) {
    return 'Farbe $color';
  }

  @override
  String get tagsCreateAction => 'Tag erstellen';

  @override
  String get tagsSaveFailed =>
      'Der Tag konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get tagsDeleteFailed =>
      'Der Tag konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get tagsActionForbidden =>
      'Du hast keine Berechtigung, Tags zu ändern.';

  @override
  String get tagsActionOffline =>
      'Du bist offline. Stelle eine Internetverbindung her und versuche es erneut.';

  @override
  String tagsDeleteTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String tagsDeleteDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Er wird von $count Gegenständen entfernt.',
      one: 'Er wird von 1 Gegenstand entfernt.',
      zero: 'Kein Gegenstand verwendet diesen Tag.',
    );
    return '$_temp0 Die Gegenstände selbst bleiben erhalten.';
  }

  @override
  String get tagsDeleteKeep => 'Tag behalten';

  @override
  String tagsDeleted(String name) {
    return 'Tag „$name“ gelöscht';
  }

  @override
  String get tagDetailItemsHeader => 'Getaggte Gegenstände';

  @override
  String get tagDetailEmptyTitle => 'Keine Gegenstände mit diesem Tag';

  @override
  String get tagDetailEmptySubtitle =>
      'Füge diesen Tag einem Gegenstand hinzu, um ihn hier zu sehen.';

  @override
  String get tagDetailLoadFailed =>
      'Dieser Tag konnte nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get tagDetailNotFound => 'Dieser Tag existiert nicht mehr.';

  @override
  String get tagDetailLoadMore => 'Weitere Gegenstände laden';

  @override
  String get itemTemplatesDefaultsSection => 'Standardwerte für Gegenstände';

  @override
  String get itemTemplatesDefaultsHint =>
      'Neue Gegenstände aus dieser Vorlage beginnen mit diesen Werten.';

  @override
  String get itemTemplatesItemName => 'Name des Gegenstands';

  @override
  String get itemTemplatesItemNameHelper =>
      'Leer lassen, um den Vorlagennamen zu verwenden.';

  @override
  String get itemTemplatesItemNameRequired =>
      'Name des Gegenstands ist erforderlich.';

  @override
  String get itemTemplatesItemDescription => 'Beschreibung des Gegenstands';

  @override
  String get itemTemplatesQuantity => 'Menge';

  @override
  String get itemTemplatesQuantityInvalid => 'Gib eine ganze Zahl ab 1 ein.';

  @override
  String get itemTemplatesLocation => 'Ort';

  @override
  String get itemTemplatesNoLocation => 'Kein Ort';

  @override
  String get itemTemplatesLocationRequired =>
      'Wähle, wo der Gegenstand hinkommt.';

  @override
  String get itemTemplatesClearLocation => 'Ort entfernen';

  @override
  String get itemTemplatesTags => 'Tags';

  @override
  String get itemTemplatesNoTags => 'Keine Tags';

  @override
  String get itemTemplatesManufacturer => 'Hersteller';

  @override
  String get itemTemplatesModelNumber => 'Modellnummer';

  @override
  String get itemTemplatesInsured => 'Versichert';

  @override
  String get itemTemplatesLifetimeWarranty => 'Lebenslange Garantie';

  @override
  String get itemTemplatesWarrantyDetails => 'Garantiedetails';

  @override
  String get itemTemplatesNotes => 'Notizen';

  @override
  String get itemTemplatesCustomFields => 'Eigene Felder';

  @override
  String get itemTemplatesYes => 'Ja';

  @override
  String get itemTemplatesNo => 'Nein';

  @override
  String itemTemplatesCreatedOn(String date) {
    return 'Erstellt am $date';
  }

  @override
  String itemTemplatesUpdatedOn(String date) {
    return 'Aktualisiert am $date';
  }

  @override
  String get itemTemplatesNotFoundTitle => 'Vorlage nicht gefunden';

  @override
  String get itemTemplatesNotFoundBody =>
      'Sie wurde vielleicht auf einem anderen Gerät gelöscht.';

  @override
  String get itemTemplatesBackToList => 'Zurück zu den Vorlagen';

  @override
  String get itemTemplatesDetailLoadError =>
      'Diese Vorlage konnte nicht geladen werden.';

  @override
  String get itemTemplatesCreateItemTitle => 'Gegenstand aus Vorlage erstellen';

  @override
  String itemTemplatesCreateItemBody(String name) {
    return 'Die Werte stammen aus „$name“. Ändere sie bei Bedarf vor dem Erstellen.';
  }

  @override
  String itemTemplatesMoreActions(String name) {
    return 'Weitere Aktionen für $name';
  }

  @override
  String get wardrobeAiStatusPending => 'Ausstehend';

  @override
  String get wardrobeAiStatusAccepted => 'Angenommen';

  @override
  String get wardrobeAiStatusRejected => 'Abgelehnt';

  @override
  String get wardrobeAiStatusSuppressed => 'Ausgeblendet';

  @override
  String get wardrobeAiStatusFailed => 'Fehlgeschlagen';

  @override
  String get wardrobeAiStatusRunning => 'Läuft';

  @override
  String get wardrobeAiStatusSucceeded => 'Abgeschlossen';

  @override
  String get wardrobeAiStatusUnavailable => 'Anbieter nicht verfügbar';

  @override
  String get wardrobeAiBatchKindPhoto => 'Fotoanalyse';

  @override
  String get wardrobeAiBatchKindLabel => 'Pflegeetikett';

  @override
  String get wardrobeAiBatchKindReceipt => 'Kassenbon';

  @override
  String get wardrobeAiSourceOcr => 'Texterkennung';

  @override
  String get wardrobeAiSourceClassify => 'Klassifizierung';

  @override
  String get wardrobeAiSourceColour => 'Farberkennung';

  @override
  String get wardrobeAiSourceMaterial => 'Materialerkennung';

  @override
  String get wardrobeAiSourceGenerated => 'KI-generiert';

  @override
  String get wardrobeAiErrorPolicyDenied =>
      'der Anbieter hat die Anfrage abgelehnt';

  @override
  String get wardrobeAiErrorInvalidApiKey =>
      'der API-Schlüssel wurde abgelehnt';

  @override
  String get wardrobeAiErrorModelUnavailable =>
      'das gewählte Modell ist nicht verfügbar';

  @override
  String get wardrobeAiErrorProviderUnavailable =>
      'der Anbieter ist nicht erreichbar';

  @override
  String get wardrobeAiErrorUnknown => 'unbekannter Fehler';

  @override
  String get wardrobeAiSuggestionWaiting => 'Wartet auf den KI-Anbieter';

  @override
  String wardrobeAiProposalConfidence(String percent) {
    return '$percent Konfidenz';
  }

  @override
  String get wardrobeAiActionFailed =>
      'Deine Entscheidung konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get wardrobeAiActionConflict =>
      'Darüber wurde bereits an anderer Stelle entschieden. Die Liste wurde aktualisiert.';

  @override
  String get wardrobeAiSuggestionAcceptedToast => 'Vorschlag angenommen';

  @override
  String get wardrobeAiSuggestionRejectedToast => 'Vorschlag verworfen';

  @override
  String get wardrobeAiProposalAcceptedToast => 'Auf den Artikel angewendet';

  @override
  String get wardrobeAiProposalRejectedToast => 'Vorschlag abgelehnt';

  @override
  String get wardrobeAiProposalRestoredToast => 'Vorschlag wiederhergestellt';

  @override
  String get wardrobeAiConsentProviderFallback =>
      'deinen konfigurierten KI-Anbieter';

  @override
  String get wardrobeAiSuggestionDetailsEmpty => 'Noch keine Details.';

  @override
  String wardrobeAiAuditDurationMs(String duration) {
    return '$duration ms';
  }

  @override
  String wardrobeAiAuditBatchSummary(String accepted, String total) {
    return '$accepted von $total angenommen';
  }

  @override
  String get wardrobeAiSettingsOwnerOnly =>
      'Nur der Besitzer der Sammlung kann die KI-Einstellungen ändern.';

  @override
  String get wardrobeAiSettingsModelRequired =>
      'Gib ein Modell an, um den Anbieter zu aktivieren';

  @override
  String get wardrobeAiSettingsBaseUrlInvalid =>
      'Gib eine gültige http(s)-Adresse ohne Abfrage oder Zugangsdaten ein';

  @override
  String get wardrobeAiSettingsClearKeyConfirmTitle =>
      'API-Schlüssel entfernen?';

  @override
  String get wardrobeAiSettingsClearKeyConfirmBody =>
      'Der KI-Anbieter und die Vorschläge werden deaktiviert, bis du einen neuen Schlüssel speicherst.';

  @override
  String get wardrobeAiSettingsClearKeyAction => 'Entfernen';

  @override
  String get wardrobeAiSettingsKeyCleared => 'API-Schlüssel entfernt';

  @override
  String get wardrobeAiSettingsFlagError =>
      'Diese Einstellung konnte nicht geändert werden. Versuche es erneut.';

  @override
  String get wardrobeAiSettingsInvalidInput =>
      'Einige Einstellungen wurden abgelehnt. Prüfe Adresse, Modell und Zeitlimit.';

  @override
  String get wardrobeAiTestRequestError =>
      'Der Verbindungstest konnte nicht ausgeführt werden. Versuche es erneut.';

  @override
  String get wardrobeAiTestUseModelHint =>
      'Tippe auf ein Modell, um es zu verwenden';

  @override
  String get wardrobeAiTestSelectedModelMissing =>
      'Das eingegebene Modell wird von diesem Anbieter nicht angeboten.';

  @override
  String get wardrobeAiTestSaveHint =>
      'Speichere deine Einstellungen, um dieses Ergebnis zu behalten.';

  @override
  String get wardrobeImportSourcePasteDesc =>
      'Füge eine Produktbeschreibung oder einen Angebotstext ein';

  @override
  String get wardrobeImportSourceBarcodeDesc =>
      'Scanne den Barcode auf dem Etikett oder tippe ihn ein';

  @override
  String get wardrobeImportSourceUrlDesc =>
      'Details von einer Produktseite übernehmen';

  @override
  String get wardrobeImportSourceSpreadsheetDesc =>
      'Viele Artikel auf einmal aus einer CSV-Datei importieren';

  @override
  String get wardrobeImportUrlInvalid =>
      'Gib eine vollständige Webadresse ein, die mit http:// oder https:// beginnt';

  @override
  String get wardrobeImportSourceUnavailable =>
      'Diese Importquelle ist auf diesem Server nicht verfügbar.';

  @override
  String get wardrobeImportNetworkError =>
      'Keine Verbindung. Prüfe deine Internetverbindung und versuche es erneut.';

  @override
  String get wardrobeImportSelectAtLeastOne =>
      'Wähle mindestens ein Feld zum Importieren aus';

  @override
  String get wardrobeImportPreviewHint =>
      'Entferne die Häkchen bei allem, was du nicht möchtest. Du kannst den Artikel vor dem Speichern prüfen.';

  @override
  String get wardrobeImportFieldBrand => 'Marke';

  @override
  String get wardrobeImportFieldSubcategory => 'Unterkategorie';

  @override
  String get wardrobeImportFieldMaterial => 'Material';

  @override
  String get wardrobeImportFieldEan => 'EAN / Barcode';

  @override
  String get wardrobeImportFieldSku => 'SKU / Artikelnummer';

  @override
  String wardrobeImportSpreadsheetColumnLetter(String letter) {
    return 'Spalte $letter';
  }

  @override
  String wardrobeImportSpreadsheetColumnSample(String value) {
    return 'z. B. $value';
  }

  @override
  String wardrobeImportSpreadsheetRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen zum Importieren',
      one: '1 Zeile zum Importieren',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSpreadsheetMappingHint =>
      'Ordne jede Spalte einem Garderobenfeld zu. Spalten mit „Überspringen“ werden ignoriert. Der Import wird sofort gespeichert.';

  @override
  String get wardrobeImportSpreadsheetNameRequired =>
      'Ordne einer Spalte „Name“ zu. Jeder Artikel braucht einen Namen.';

  @override
  String get wardrobeImportSpreadsheetImportAction => 'Artikel importieren';

  @override
  String wardrobeImportSpreadsheetSkippedRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen wurden übersprungen',
      one: '1 Zeile wurde übersprungen',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSpreadsheetReadError =>
      'Diese Datei konnte nicht gelesen werden. Wähle eine CSV- oder TSV-Datei mit Datenzeilen.';

  @override
  String get wardrobeImportSpreadsheetTooManyRows =>
      'Diese Datei hat mehr als 5.000 Zeilen. Teile sie in kleinere Dateien auf.';

  @override
  String get wardrobeImportImportMore => 'Weitere importieren';

  @override
  String get wardrobeExportCsvPreparing => 'Export wird vorbereitet …';

  @override
  String wardrobeExportCsvSaved(String path) {
    return 'Export gespeichert unter $path';
  }

  @override
  String get wardrobeExportCsvSaveDialogTitle => 'Garderobe-Export speichern';

  @override
  String wardrobeShareExpiresOn(String date) {
    return 'Läuft ab am $date';
  }

  @override
  String wardrobeShareExpiredOn(String date) {
    return 'Abgelaufen am $date';
  }

  @override
  String wardrobeShareRevokedOn(String date) {
    return 'Widerrufen am $date';
  }

  @override
  String wardrobeShareCreatedOn(String date) {
    return 'Erstellt am $date';
  }

  @override
  String get wardrobeShareNeverExpires => 'Läuft nie ab';

  @override
  String get wardrobeShareRevokedToast => 'Link widerrufen';

  @override
  String get wardrobeShareRevokeError =>
      'Dieser Link konnte nicht widerrufen werden. Versuche es erneut.';

  @override
  String get wardrobeShareShareLinkAction => 'Link teilen';

  @override
  String get wardrobeSharesEmptyHint =>
      'Wähle zum Teilen Artikel in deiner Garderobe aus und tippe auf „Teilen“.';

  @override
  String get wardrobeShareExpiryLabel => 'Link läuft ab';

  @override
  String wardrobeShareExpiresEndOfDay(String date) {
    return 'Am Ende von $date';
  }

  @override
  String get wardrobeShareClearExpiry => 'Ablaufdatum entfernen';

  @override
  String get wardrobeShareWhatIsShared =>
      'Alle mit dem Link sehen Name, Kategorie, Farben, Größe und nicht private Fotos jedes Artikels. Kauf-, Verkaufs- und Verleihdetails bleiben verborgen.';

  @override
  String get wardrobeShareShowDescription => 'Beschreibung anzeigen';

  @override
  String wardrobeShareItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeOwnerOnlyTitle =>
      'Nur der Besitzer der Sammlung kann dies öffnen.';

  @override
  String get wardrobeShareLinkReadyTitle => 'Link bereit';

  @override
  String wardrobeShareLinkReadyBody(String label) {
    return 'Sende diesen Link an $label. Du kannst ihn jederzeit unter „Geteilte Links“ widerrufen.';
  }

  @override
  String wardrobeShareMoreActions(String label) {
    return 'Weitere Aktionen für $label';
  }

  @override
  String get wardrobeShareRecipientHint => 'Für wen ist das? z. B. Mama';

  @override
  String wardrobeSharedViewerAvailableUntil(String date) {
    return 'Verfügbar bis $date';
  }

  @override
  String get wardrobeSharedViewerSeasons => 'Jahreszeiten';

  @override
  String get wardrobeSharedViewerOccasions => 'Anlässe';

  @override
  String get wardrobeSharedViewerStyle => 'Stil';

  @override
  String get wardrobeSharedViewerMaterials => 'Materialien';

  @override
  String get wardrobeSharedViewerColors => 'Farben';

  @override
  String wardrobeSharedViewerPhotoLabel(String name) {
    return 'Foto von $name';
  }

  @override
  String get wardrobeHomeLoadingItems => 'Kleiderschrank wird geladen…';

  @override
  String get wardrobeHomeSearchHint => 'Nach Name, Marke oder Notizen suchen';

  @override
  String get wardrobeHomeSortTooltip => 'Artikel sortieren';

  @override
  String get wardrobeHomeSortNameAsc => 'Name (A–Z)';

  @override
  String get wardrobeHomeSortNameDesc => 'Name (Z–A)';

  @override
  String get wardrobeHomeSortType => 'Typ';

  @override
  String get wardrobeHomeSortNewest => 'Zuletzt hinzugefügt';

  @override
  String wardrobeHomeAppliedView(String name) {
    return 'Gespeicherte Ansicht: $name';
  }

  @override
  String wardrobeHomeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
      zero: 'Noch keine Artikel',
    );
    return '$_temp0';
  }

  @override
  String wardrobeHomeUnknownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel brauchen einen Ort',
      one: '1 Artikel braucht einen Ort',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeHomeUnknownChecking =>
      'Orte deiner Artikel werden geprüft…';

  @override
  String get wardrobeHomeUnknownAllPlacedTitle => 'Jeder Artikel hat einen Ort';

  @override
  String get wardrobeHomeUnknownAllPlacedBody =>
      'Gerade wartet nichts auf einen Ort.';

  @override
  String get wardrobeHomeLoadMoreError =>
      'Weitere Ergebnisse konnten nicht geladen werden';

  @override
  String wardrobeHomePieces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teile',
      one: '1 Teil',
    );
    return '$_temp0';
  }

  @override
  String wardrobeHomeOutfits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Outfits',
      one: '1 Outfit',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeHomeClothesTab => 'Kleidung';

  @override
  String get wardrobeHomeOutfitsTab => 'Outfits';

  @override
  String get wardrobeHomeTodaysOutfit => 'Outfit für heute';

  @override
  String get wardrobeHomeWearThis => 'Das trage ich';

  @override
  String get wardrobeHomeWearThisDone => 'Als heute getragen gespeichert';

  @override
  String get wardrobeHomeOutfitWornToday => 'Heute getragen';

  @override
  String wardrobeHomeWornTimes(int count) {
    return '$count× getragen';
  }

  @override
  String get wardrobeHomeAddClothing => 'Kleidung hinzufügen';

  @override
  String get wardrobeHomeAiStylist => 'KI-Stylist';

  @override
  String get wardrobeHomeAllOutfits => 'Alle Outfits';

  @override
  String get wardrobeSavedViewUpdateError =>
      'Gespeicherte Ansicht konnte nicht aktualisiert werden';

  @override
  String get wardrobeSavedViewPinError =>
      'Anheften konnte nicht geändert werden';

  @override
  String get wardrobeSavedViewPinLimitError =>
      'Du kannst bis zu 4 Ansichten anheften. Löse zuerst eine.';

  @override
  String get wardrobeSavedViewInvalidFilterError =>
      'Diese gespeicherte Ansicht nutzt einen Filter, der nicht mehr unterstützt wird. Lösche sie und speichere sie neu.';

  @override
  String get wardrobeSavedViewNotFoundError =>
      'Diese gespeicherte Ansicht gibt es nicht mehr.';

  @override
  String get wardrobeCareSearchClearAction => 'Filter zurücksetzen';

  @override
  String get wardrobeCareSearchIdleHint =>
      'Wähle eine oder mehrere Pflegeangaben und tippe dann auf Suchen.';

  @override
  String get wardrobeTodayCameraError => 'Kamera konnte nicht geöffnet werden';

  @override
  String get wardrobeDashboardWidgetOpenTooltip => 'Kleiderschrank öffnen';

  @override
  String get wardrobeDashboardWidgetUnknownItem => 'Unbenannter Artikel';

  @override
  String get wardrobeLookOccasionAny => 'Jeder Anlass';

  @override
  String get wardrobeLookOccasionCasual => 'Freizeit';

  @override
  String get wardrobeLookOccasionWork => 'Arbeit';

  @override
  String get wardrobeLookOccasionFormal => 'Formell';

  @override
  String get wardrobeLookOccasionAthletic => 'Sport';

  @override
  String get wardrobeLookOccasionLoungewear => 'Gemütlich zu Hause';

  @override
  String get wardrobeLookOccasionOutdoor => 'Draußen';

  @override
  String get wardrobeLookOccasionWedding => 'Hochzeit';

  @override
  String get wardrobeLookOccasionFuneral => 'Beerdigung';

  @override
  String get wardrobeLookOccasionDate => 'Verabredung';

  @override
  String get wardrobeLookOccasionParty => 'Party';

  @override
  String get wardrobeLookOccasionTravel => 'Reise';

  @override
  String get wardrobeLookSeasonAllSeason => 'Ganzjährig';

  @override
  String get wardrobeLookSeasonSpring => 'Frühling';

  @override
  String get wardrobeLookSeasonSummer => 'Sommer';

  @override
  String get wardrobeLookSeasonAutumn => 'Herbst';

  @override
  String get wardrobeLookSeasonWinter => 'Winter';

  @override
  String get wardrobeLookWeatherAny => 'Jedes Wetter';

  @override
  String get wardrobeLookWeatherHot => 'Heiß';

  @override
  String get wardrobeLookWeatherWarm => 'Warm';

  @override
  String get wardrobeLookWeatherMild => 'Mild';

  @override
  String get wardrobeLookWeatherCool => 'Kühl';

  @override
  String get wardrobeLookWeatherCold => 'Kalt';

  @override
  String get wardrobeLookWeatherRainy => 'Regnerisch';

  @override
  String get wardrobeLookWeatherSnowy => 'Verschneit';

  @override
  String get wardrobeLookDressCodeNone => 'Kein Dresscode';

  @override
  String get wardrobeLookDressCodeBusiness => 'Business';

  @override
  String get wardrobeLookDressCodeBusinessCasual => 'Business Casual';

  @override
  String get wardrobeLookDressCodeSmartCasual => 'Smart Casual';

  @override
  String get wardrobeLookDressCodeCasual => 'Leger';

  @override
  String get wardrobeLookDressCodeBlackTie => 'Black Tie';

  @override
  String get wardrobeLookDressCodeCocktail => 'Cocktail';

  @override
  String get wardrobeLookDressCodeCostume => 'Kostüm';

  @override
  String get wardrobeLookDressCodeActivewear => 'Sportbekleidung';

  @override
  String get wardrobeLookRoleTop => 'Oberteil';

  @override
  String get wardrobeLookRoleBottom => 'Unterteil';

  @override
  String get wardrobeLookRoleOuterwear => 'Oberbekleidung';

  @override
  String get wardrobeLookRoleFootwear => 'Schuhe';

  @override
  String get wardrobeLookRoleAccessory => 'Accessoire';

  @override
  String get wardrobeLookRoleOnesie => 'Einteiler';

  @override
  String get wardrobeLookRoleOther => 'Sonstiges';

  @override
  String get wardrobeRuleKindExcludes => 'Nie zusammen tragen';

  @override
  String get wardrobeRuleKindRequires => 'Immer kombinieren mit';

  @override
  String get wardrobeRuleKindClashesWith => 'Farben beißen sich';

  @override
  String get wardrobeRuleKindRestrictedTo => 'Beschränkt auf';

  @override
  String get wardrobeRuleKindHelpExcludes =>
      'Markiert einen Look, der beide Artikel enthält.';

  @override
  String get wardrobeRuleKindHelpRequires =>
      'Markiert einen Look mit dem ersten Artikel, aber ohne den zweiten.';

  @override
  String get wardrobeRuleKindHelpClashesWith =>
      'Markiert einen Look, der diese beiden Farben kombiniert.';

  @override
  String get wardrobeRuleKindHelpRestrictedTo =>
      'Markiert einen Look, der dieses Teil oder diese Kategorie für einen anderen Anlass verwendet.';

  @override
  String get wardrobeRuleOccasionsLabel => 'Erlaubte Anlässe';

  @override
  String get wardrobeRuleDimensionItem => 'Artikel';

  @override
  String get wardrobeRuleDimensionCategory => 'Kategorie';

  @override
  String get wardrobeRuleDimensionSubcategory => 'Unterkategorie';

  @override
  String get wardrobeRuleDimensionColour => 'Farbe';

  @override
  String get wardrobeRuleDimensionSeason => 'Saison';

  @override
  String get wardrobeRuleDimensionFormality => 'Formalität';

  @override
  String get wardrobeRuleDimensionCareClass => 'Pflegeklasse';

  @override
  String get wardrobeRuleDimensionAny => 'Beliebig';

  @override
  String get wardrobeRuleSeverityWarning => 'Warnen';

  @override
  String get wardrobeRuleSeverityBlock => 'Speichern verhindern';

  @override
  String get wardrobeRuleColourHint => 'Farbname, z. B. rot';

  @override
  String get wardrobeRuleCategoryHint => 'Kategoriename, z. B. Jacken';

  @override
  String get wardrobeRuleChooseItemAction => 'Artikel wählen';

  @override
  String wardrobeRuleEnableToggle(String reason) {
    return 'Regel aktiv: $reason';
  }

  @override
  String get wardrobeLendingConditionNotRecorded => 'Nicht erfasst';

  @override
  String get wardrobeLendingDueToday => 'Heute fällig';

  @override
  String get wardrobeLendingReturnTitle => 'Als zurückgegeben markieren?';

  @override
  String get wardrobeLendingReturnBody =>
      'Der Artikel wird wieder als in deinem Besitz geführt.';

  @override
  String get wardrobeBorrowingReturnBody =>
      'Er wird aus deiner Liste der geliehenen Artikel entfernt.';

  @override
  String get wardrobeLendingReturnNotesLabel => 'Notizen zur Rückgabe';

  @override
  String get wardrobeLendingEmptyHint =>
      'Um etwas zu verleihen, öffne den Artikel und wähle „Verleihen“.';

  @override
  String wardrobeLendingDepositValue(String amount) {
    return 'Kaution: $amount';
  }

  @override
  String get wardrobePlanningUnknownItem => 'Unbekannter Artikel';

  @override
  String wardrobePlanningActionsFor(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get wardrobePlanningUndoAction => 'Rückgängig';

  @override
  String get wardrobePlanningOpenAction => 'Öffnen';

  @override
  String get wardrobeLookNotFoundTitle => 'Diesen Look gibt es nicht mehr';

  @override
  String get wardrobeLookBackToLooksAction => 'Zurück zu den Looks';

  @override
  String get wardrobeLookSaveAnywayAction => 'Trotzdem speichern';

  @override
  String get wardrobeLookBlockedBody =>
      'Das verstößt gegen eine Regel, die das Speichern verhindert. Du kannst trotzdem speichern.';

  @override
  String get wardrobeLookWarningsTitle => 'Mit Regelwarnungen gespeichert';

  @override
  String get wardrobeLookItemRequiredLabel => 'Pflichtteil';

  @override
  String get wardrobeLookItemRequiredHint =>
      'Für optionale Extras wie einen Schal ausschalten.';

  @override
  String get wardrobeLookItemOptionalBadge => 'Optional';

  @override
  String get wardrobeLookItemSearchHint => 'Deine Artikel durchsuchen';

  @override
  String get wardrobeLookItemPickerNoMatch => 'Keine Artikel passen zur Suche';

  @override
  String get wardrobeLookItemSlotHint => 'Optional, z. B. unterste Schicht';

  @override
  String wardrobeLookRatingStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sterne',
      one: '1 Stern',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeLookRulesHint =>
      'Regeln warnen dich, wenn ein Look Teile kombiniert, die nicht zusammenpassen.';

  @override
  String get wardrobeCalendarTodayAction => 'Heute';

  @override
  String get wardrobeCalendarHint =>
      'Tippe auf einen Tag, um einen Look zu planen oder zu sehen, was getragen wurde.';

  @override
  String get wardrobeCalendarNoLooksTitle => 'Erstelle zuerst einen Look';

  @override
  String get wardrobeCalendarNoLooksBody =>
      'Pläne verwenden deine gespeicherten Looks. Stelle einen zusammen und plane ihn dann hier ein.';

  @override
  String get wardrobeCalendarGoToLooksAction => 'Zu den Looks';

  @override
  String get wardrobeCalendarPlanStatePlanned => 'Geplant';

  @override
  String get wardrobeDetailEnumOther => 'Sonstiges';

  @override
  String get wardrobeDetailCategoryTops => 'Oberteile';

  @override
  String get wardrobeDetailCategoryBottoms => 'Hosen & Röcke';

  @override
  String get wardrobeDetailCategoryOuterwear => 'Oberbekleidung';

  @override
  String get wardrobeDetailCategoryDress => 'Kleid';

  @override
  String get wardrobeDetailCategorySuit => 'Anzug';

  @override
  String get wardrobeDetailCategoryUnderwear => 'Unterwäsche';

  @override
  String get wardrobeDetailCategoryActivewear => 'Sportbekleidung';

  @override
  String get wardrobeDetailCategorySwimwear => 'Bademode';

  @override
  String get wardrobeDetailCategoryFootwear => 'Schuhe';

  @override
  String get wardrobeDetailCategoryAccessory => 'Accessoire';

  @override
  String get wardrobeDetailCategoryWatch => 'Uhr';

  @override
  String get wardrobeDetailCategoryBag => 'Tasche';

  @override
  String get wardrobeDetailCategoryJewelry => 'Schmuck';

  @override
  String get wardrobeDetailCategoryPerfume => 'Parfum';

  @override
  String get wardrobeDetailPatternSolid => 'Einfarbig';

  @override
  String get wardrobeDetailPatternStriped => 'Gestreift';

  @override
  String get wardrobeDetailPatternChecked => 'Kariert';

  @override
  String get wardrobeDetailPatternFloral => 'Geblümt';

  @override
  String get wardrobeDetailPatternGraphic => 'Grafisch';

  @override
  String get wardrobeDetailPatternAnimal => 'Tiermuster';

  @override
  String get wardrobeDetailPatternGeometric => 'Geometrisch';

  @override
  String get wardrobeDetailPatternTextured => 'Strukturiert';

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
  String get wardrobeDetailFitSlim => 'Schmal';

  @override
  String get wardrobeDetailFitRegular => 'Normal';

  @override
  String get wardrobeDetailFitRelaxed => 'Locker';

  @override
  String get wardrobeDetailFitOversized => 'Oversized';

  @override
  String get wardrobeDetailFitTailored => 'Tailliert';

  @override
  String get wardrobeDetailUsageDaily => 'Täglich';

  @override
  String get wardrobeDetailUsageWeekly => 'Wöchentlich';

  @override
  String get wardrobeDetailUsageMonthly => 'Monatlich';

  @override
  String get wardrobeDetailUsageOccasionally => 'Gelegentlich';

  @override
  String get wardrobeDetailUsageRarely => 'Selten';

  @override
  String get wardrobeDetailStatusWishlist => 'Auf der Wunschliste';

  @override
  String get wardrobeDetailStatusOrdered => 'Bestellt';

  @override
  String get wardrobeDetailStatusOwned => 'Im Besitz';

  @override
  String get wardrobeDetailStatusInUse => 'In Benutzung';

  @override
  String get wardrobeDetailStatusInLaundry => 'In der Wäsche';

  @override
  String get wardrobeDetailStatusAtTailor => 'Beim Schneider';

  @override
  String get wardrobeDetailStatusAtDryCleaner => 'In der Reinigung';

  @override
  String get wardrobeDetailStatusInRepair => 'In Reparatur';

  @override
  String get wardrobeDetailStatusLent => 'Verliehen';

  @override
  String get wardrobeDetailStatusForSale => 'Zu verkaufen';

  @override
  String get wardrobeDetailStatusReserved => 'Reserviert';

  @override
  String get wardrobeDetailStatusSold => 'Verkauft';

  @override
  String get wardrobeDetailStatusDonated => 'Gespendet';

  @override
  String get wardrobeDetailStatusLost => 'Verloren';

  @override
  String get wardrobeDetailStatusDisposed => 'Entsorgt';

  @override
  String get wardrobeDetailStatusArchived => 'Archiviert';

  @override
  String get wardrobeDetailStatusReasonLabel => 'Grund (optional)';

  @override
  String get wardrobeDetailStatusNewLabel => 'Neuer Status';

  @override
  String get wardrobeDetailPhotoTypeFront => 'Vorderseite';

  @override
  String get wardrobeDetailPhotoTypeBack => 'Rückseite';

  @override
  String get wardrobeDetailPhotoTypeSide => 'Seite';

  @override
  String get wardrobeDetailPhotoTypeDetail => 'Detail';

  @override
  String get wardrobeDetailPhotoTypeLabelTag => 'Etikett';

  @override
  String get wardrobeDetailPhotoTypeCare => 'Pflegeetikett';

  @override
  String get wardrobeDetailPhotoTypeReceipt => 'Beleg';

  @override
  String get wardrobeDetailPhotoTypeDamage => 'Schaden';

  @override
  String get wardrobeDetailPhotoTypeWorn => 'Getragen';

  @override
  String get wardrobeDetailPhotoSettingsTitle => 'Fotoeinstellungen';

  @override
  String get wardrobeDetailPhotoCutoutBadge => 'Freisteller';

  @override
  String get wardrobeDetailPhotoCutoutDiscardSuccess => 'Freisteller verworfen';

  @override
  String get wardrobeDetailPhotoCutoutSaveSuccess => 'Freisteller gespeichert';

  @override
  String get wardrobeDetailPhotoOpenActions => 'Fotooptionen';

  @override
  String get wardrobeDetailReturnStatusNone => 'Keine Rücksendung';

  @override
  String get wardrobeDetailReturnStatusRequested => 'Rücksendung angefragt';

  @override
  String get wardrobeDetailReturnStatusReturned => 'Zurückgeschickt';

  @override
  String get wardrobeDetailReturnStatusPartiallyRefunded =>
      'Teilweise erstattet';

  @override
  String get wardrobeDetailReturnStatusRefunded => 'Erstattet';

  @override
  String get wardrobeDetailPaymentMethodLabel => 'Zahlungsart';

  @override
  String get wardrobeDetailDiscountLabel => 'Rabatt';

  @override
  String get wardrobeDetailTaxLabel => 'Steuer';

  @override
  String get wardrobeDetailShippingLabel => 'Versand';

  @override
  String get wardrobeDetailReturnStatusLabel => 'Rücksendestatus';

  @override
  String get wardrobeDetailRefundLabel => 'Erstattung';

  @override
  String get wardrobeDetailLongTailFragrance => 'Duftkonzentration';

  @override
  String get wardrobeDetailLongTailWatchMovement => 'Uhrwerk';

  @override
  String get wardrobeDetailLongTailBagCapacity => 'Volumen (Liter)';

  @override
  String get wardrobeDetailUnknownLocation => 'Unbekannter Ort';

  @override
  String get wardrobeDetailMoveSpecialPlaceOption => 'Anderer Ort';

  @override
  String get wardrobeDetailMoveSpecialPlaceLabel => 'Wo ist es?';

  @override
  String get wardrobeDetailMoveSelectLocation => 'Wähle einen Ort';

  @override
  String get wardrobeDetailMoveLocationsLoadError =>
      'Orte konnten nicht geladen werden';

  @override
  String get wardrobeDetailMoveNoLocations =>
      'Noch keine Orte. Wähle stattdessen „Anderer Ort“.';

  @override
  String wardrobeDetailWearRateSemantics(int count) {
    return '$count von 5 bewerten';
  }

  @override
  String get wardrobeDetailConditionNew => 'Neu';

  @override
  String get wardrobeDetailConditionNewWithTags => 'Neu mit Etikett';

  @override
  String get wardrobeDetailConditionLikeNew => 'Wie neu';

  @override
  String get wardrobeDetailConditionExcellent => 'Ausgezeichnet';

  @override
  String get wardrobeDetailConditionGood => 'Gut';

  @override
  String get wardrobeDetailConditionFair => 'Akzeptabel';

  @override
  String get wardrobeDetailConditionPoor => 'Schlecht';

  @override
  String get wardrobeDetailConditionUnknown => 'Unbekannt';

  @override
  String get wardrobeCareValueWashCold => 'Kaltwäsche';

  @override
  String get wardrobeCareValueWash30 => '30 °C';

  @override
  String get wardrobeCareValueWash40 => '40 °C';

  @override
  String get wardrobeCareValueWash60 => '60 °C';

  @override
  String get wardrobeCareValueWash95 => '95 °C';

  @override
  String get wardrobeCareValueWashGentle => 'Schonwaschgang';

  @override
  String get wardrobeCareValueWashNormal => 'Normalwaschgang';

  @override
  String get wardrobeCareValueWashHand => 'Handwäsche';

  @override
  String get wardrobeCareValueBleachNone => 'Nicht bleichen';

  @override
  String get wardrobeCareValueBleachAny => 'Bleichen erlaubt';

  @override
  String get wardrobeCareValueBleachOnly => 'Nur chlorfreies Bleichmittel';

  @override
  String get wardrobeCareValueDryTumble => 'Trockner';

  @override
  String get wardrobeCareValueDryNatural => 'Lufttrocknen';

  @override
  String get wardrobeCareValueDryBoth => 'Trockner oder Lufttrocknen';

  @override
  String get wardrobeCareValueIronNone => 'Nicht bügeln';

  @override
  String get wardrobeCareValueIronLow => 'Bügeln bei niedriger Temperatur';

  @override
  String get wardrobeCareValueIronMedium => 'Bügeln bei mittlerer Temperatur';

  @override
  String get wardrobeCareValueIronHigh => 'Bügeln bei hoher Temperatur';

  @override
  String get wardrobeCareValueProfClean => 'Professionelle Reinigung';

  @override
  String get wardrobeCareValueProfNone => 'Keine professionelle Reinigung';

  @override
  String get wardrobeDetailRuleKindExcludes => 'Schließt aus';

  @override
  String get wardrobeDetailRuleKindRequires => 'Erfordert';

  @override
  String get wardrobeDetailRuleKindClashesWith => 'Passt nicht zu';

  @override
  String get wardrobeDetailRuleKindRestrictedTo => 'Beschränkt auf';

  @override
  String get wardrobeDetailWearingToday => 'Trage ich heute';

  @override
  String wardrobeDetailSizeValue(String size) {
    return 'Größe $size';
  }

  @override
  String get wardrobeDetailCleanState => 'Sauber';

  @override
  String get wardrobeDetailNeedsWashState => 'Muss gewaschen werden';

  @override
  String get wardrobeDetailWashAction => 'Waschen';

  @override
  String get wardrobeDetailMovedToLaundry => 'In den Wäschekorb gelegt';

  @override
  String get wardrobeDetailGiveAwayAction => 'Weggeben';

  @override
  String get wardrobeDetailGiveAwayTitle => 'Dieses Teil weggeben?';

  @override
  String get wardrobeDetailGiveAwayBody => 'Es wird als gespendet markiert.';

  @override
  String get wardrobeDetailGaveAway => 'Als gespendet markiert';

  @override
  String get wardrobeDetailFactsSection => 'Details';

  @override
  String get wardrobeDetailFactWorn => 'Getragen';

  @override
  String wardrobeDetailFactWornTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mal',
      one: '1 Mal',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeDetailFactLastWorn => 'Zuletzt getragen';

  @override
  String get wardrobeDetailFactBought => 'Gekauft';

  @override
  String get wardrobeFormNotSetOption => 'Nicht festgelegt';

  @override
  String get wardrobeFormOtherSpecifyLabel => 'Bitte angeben';

  @override
  String get wardrobeFormOtherSpecifyRequired => 'Beschreibe diese Option';

  @override
  String get wardrobeFormCurrencyHint => 'z. B. EUR';

  @override
  String get wardrobeFormCurrencyInvalid =>
      'Verwende einen 3-Buchstaben-Code wie EUR';

  @override
  String get wardrobeFormPriceInvalid => 'Gib einen gültigen Betrag ein';

  @override
  String get wardrobeFormFixErrors => 'Bitte die markierten Felder prüfen';

  @override
  String get wardrobeFormRemovePurchase => 'Kauf entfernen';

  @override
  String get wardrobeFormPurchaseRemovedNote =>
      'Die Kaufdetails werden beim Speichern entfernt.';

  @override
  String get wardrobeResaleRelistAction => 'Als inseriert markieren';

  @override
  String get wardrobeResaleRelistSuccess => 'Anzeige ist aktiv';

  @override
  String get wardrobeResaleAlreadyListed =>
      'Für diesen Artikel gibt es bereits eine Verkaufsanzeige.';

  @override
  String get wardrobeFormListHint => 'Werte mit Kommas trennen';

  @override
  String get wardrobeDedupIntro =>
      'Finde Artikel, die du schon besitzt, mit demselben Barcode, derselben Artikelnummer oder demselben Produktlink. Lass die Felder leer, um die bei diesem Artikel gespeicherten Werte zu verwenden.';

  @override
  String get wardrobeDedupBarcodeLabel => 'Barcode (EAN/UPC)';

  @override
  String get wardrobeDedupProductCodeLabel => 'Artikelnummer (SKU)';

  @override
  String get wardrobeDedupUrlLabel => 'Produktlink';

  @override
  String get wardrobeDedupExactBadge => 'Exakte Übereinstimmung';

  @override
  String wardrobeDedupMatchedOn(String keys) {
    return 'Übereinstimmung bei: $keys';
  }

  @override
  String get wardrobeDedupDismissError =>
      'Treffer konnte nicht verworfen werden';

  @override
  String get wardrobeDedupOpenItem => 'Artikel öffnen';

  @override
  String get wardrobeResaleNotListed => 'Noch nicht zum Verkauf eingestellt.';

  @override
  String get wardrobeResaleStatusOfferPending => 'Angebot ausstehend';

  @override
  String get wardrobeResaleStatusExpired => 'Abgelaufen';

  @override
  String get wardrobeResaleNoPlatform => 'Noch keine Plattform (Entwurf)';

  @override
  String get wardrobeResaleTitleRequired => 'Gib einen Titel ein';

  @override
  String get wardrobeResalePricePositive =>
      'Gib einen Preis größer als null ein';

  @override
  String get wardrobeResaleFloorAboveAsking =>
      'Das Minimum darf nicht über dem Angebotspreis liegen';

  @override
  String wardrobeResaleReduceTooHigh(String price) {
    return 'Gib einen Preis unter $price ein';
  }

  @override
  String get wardrobeResaleReduceReasonDefault => 'Preissenkung';

  @override
  String get wardrobeResaleConditionLabel => 'Zustand';

  @override
  String get wardrobeResaleConditionNotStated => 'Nicht angegeben';

  @override
  String wardrobeResaleSuggestedPrice(String price) {
    return 'Preisvorschlag: $price';
  }

  @override
  String get wardrobeResaleNetProceedsLabel => 'Nettoerlös';

  @override
  String get wardrobeResaleProfitLossLabel => 'Gewinn / Verlust';

  @override
  String get wardrobeResaleSoldOnLabel => 'Verkauft am';

  @override
  String get wardrobeResaleMarketplaceLabel => 'Marktplatz-Format';

  @override
  String get wardrobeResaleLoadError =>
      'Verkaufsanzeige konnte nicht geladen werden';

  @override
  String get wardrobeResaleActionError =>
      'Anzeige konnte nicht aktualisiert werden';

  @override
  String get wardrobeResaleCreateSuccess => 'Anzeige erstellt';

  @override
  String get wardrobeResaleReduceSuccess => 'Preis gesenkt';

  @override
  String get wardrobeResaleSoldSuccess => 'Als verkauft markiert';

  @override
  String get wardrobeResaleUnmarkSuccess => 'Verkauf rückgängig gemacht';

  @override
  String get wardrobeResaleDelistSuccess => 'Anzeige zurückgezogen';

  @override
  String get wardrobeResaleDelistConfirmTitle => 'Anzeige zurückziehen?';

  @override
  String get wardrobeResaleDelistConfirmBody =>
      'Die Anzeige bleibt im Verlauf, wird aber nicht mehr zum Verkauf angeboten.';

  @override
  String get wardrobeResaleUnmarkConfirmTitle => 'Verkauf rückgängig machen?';

  @override
  String get wardrobeResaleUnmarkConfirmBody =>
      'Der Artikel wird wieder „zu verkaufen“ und die Verkaufsdaten werden gelöscht.';

  @override
  String wardrobeResaleBelowFloorDetail(String net, String floor) {
    return 'Netto $net liegt unter deinem Minimum von $floor.';
  }

  @override
  String get wardrobeAiSuggestionApplyUnavailable =>
      'Dieser Vorschlag kann nicht angewendet werden. Ein verwendeter Artikel wurde eventuell entfernt.';

  @override
  String get wardrobeImportBarcodeInvalid => 'Gib 8 bis 14 Ziffern ein';

  @override
  String get wardrobeAiSuggestionDetailsTitle => 'Details';

  @override
  String wardrobeAiCreatedOn(String date) {
    return 'Angefordert am $date';
  }

  @override
  String wardrobePickerAddSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teile hinzufügen',
      one: '1 Teil hinzufügen',
      zero: 'Hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String get wardrobePickerItemsEmpty =>
      'Noch keine Kleidungsstücke. Füge zuerst Teile zu deiner Garderobe hinzu.';

  @override
  String get wardrobePickerItemsLoadError =>
      'Kleidungsstücke konnten nicht geladen werden';

  @override
  String get wardrobePickerLooksLoadError =>
      'Looks konnten nicht geladen werden';

  @override
  String get wardrobePickerUnnamedLook => 'Unbenannter Look';

  @override
  String get wardrobeReportKeepDescription =>
      'Teile, die du oft trägst. Sie verdienen ihren Platz.';

  @override
  String get wardrobeReportRepairDescription =>
      'Beschädigte oder von deinen Outfit-Regeln markierte Teile, die eine Reparatur wert sind.';

  @override
  String get wardrobeReportSellDescription =>
      'Teile, die du seit Monaten nicht getragen hast und die noch Wiederverkaufswert haben.';

  @override
  String get wardrobeReportDonateDescription =>
      'Teile, die du seit Monaten nicht getragen hast und die wenig Wiederverkaufswert haben.';

  @override
  String get wardrobeReportReplaceDescription =>
      'Lieblingsteile, die du oft trägst und die Abnutzung zeigen.';

  @override
  String get wardrobeReportBuyDescription =>
      'Lücken, die deine Outfit-Regeln und Looks gefunden haben.';

  @override
  String get wardrobeReportsCoverageStale =>
      'In letzter Zeit wurde wenig Tragen erfasst, daher kann dieser Bericht unvollständig sein.';

  @override
  String wardrobeReportsDaysOwned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seit $count Tagen im Besitz',
      one: 'Seit 1 Tag im Besitz',
    );
    return '$_temp0';
  }

  @override
  String wardrobeReportsWearCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal getragen',
      one: '1-mal getragen',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeReportsGapLabel => 'Noch nicht in deiner Garderobe';

  @override
  String get wardrobeStyleProfileRecomputeError =>
      'Stilprofil konnte nicht aktualisiert werden';

  @override
  String get wardrobeTripActivitiesLabel => 'Aktivitäten';

  @override
  String get wardrobeTripActivitiesHelp =>
      'Wird von „Packen prüfen“ genutzt, z. B. als Erinnerung an formelle Kleidung.';

  @override
  String get wardrobeTripActivityFormal => 'Formeller Anlass';

  @override
  String get wardrobeTripActivityBusiness => 'Geschäftlich';

  @override
  String get wardrobeTripActivityBeach => 'Strand';

  @override
  String get wardrobeTripActivityHiking => 'Wandern';

  @override
  String get wardrobeTripActivitySport => 'Sport';

  @override
  String get wardrobeTripBackToTrips => 'Zurück zu den Reisen';

  @override
  String get wardrobeTripDateOrderError =>
      'Das Enddatum muss am oder nach dem Startdatum liegen.';

  @override
  String get wardrobeTripDestinationHint => 'z. B. Paris';

  @override
  String get wardrobeTripDismissFindingError =>
      'Hinweis konnte nicht ausgeblendet werden';

  @override
  String wardrobeTripDurationLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripEvaluateWarningsError =>
      'Packliste konnte nicht geprüft werden';

  @override
  String get wardrobeTripFindingNoShoesTitle => 'Keine Schuhe eingepackt';

  @override
  String get wardrobeTripFindingNoShoesBody =>
      'Deine Reise hat einen formellen Anlass, aber auf der Packliste stehen keine Schuhe.';

  @override
  String get wardrobeTripFindingNoFormalTitle => 'Kein formelles Outfit';

  @override
  String get wardrobeTripFindingNoFormalBody =>
      'Ein formeller Anlass ist geplant, aber nichts Formelles steht auf der Packliste.';

  @override
  String get wardrobeTripFindingSimilarTitle => 'Sehr ähnliche Teile';

  @override
  String get wardrobeTripFindingSimilarBody =>
      'Zwei Teile auf der Packliste haben dieselbe Kategorie und Farbe. Eines reicht vielleicht.';

  @override
  String wardrobeTripFindingRuleTitle(String rule) {
    return 'Outfit-Regel: $rule';
  }

  @override
  String wardrobeTripFindingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Packhinweise gefunden',
      one: '1 Packhinweis gefunden',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripLoadError => 'Reise konnte nicht geladen werden';

  @override
  String wardrobeTripMarkPackedAction(String name) {
    return '$name als eingepackt markieren';
  }

  @override
  String wardrobeTripMissingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teile als fehlend markiert',
      one: '1 Teil als fehlend markiert',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripMoreActions => 'Weitere Reiseaktionen';

  @override
  String get wardrobeTripMoveToPacked => 'Als eingepackt markieren';

  @override
  String get wardrobeTripMoveToMissing => 'Als fehlend markieren';

  @override
  String get wardrobeTripMoveToReturned => 'Als zurückgebracht markieren';

  @override
  String get wardrobeTripNotFoundTitle => 'Reise nicht gefunden';

  @override
  String get wardrobeTripNotFoundBody =>
      'Diese Reise wurde gelöscht oder gehört zu einer anderen Sammlung.';

  @override
  String get wardrobeTripPackFromLookNothingAdded =>
      'Dieser Look hat keine Teile zum Einpacken.';

  @override
  String wardrobeTripPackItemActions(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get wardrobeTripPackItemAddError =>
      'Konnte nicht zur Packliste hinzugefügt werden';

  @override
  String get wardrobeTripPackItemEmptyBody =>
      'Füge Teile einzeln hinzu oder alles aus einem Look.';

  @override
  String get wardrobeTripPackItemPickerTitle => 'Zur Packliste hinzufügen';

  @override
  String get wardrobeTripPackItemRemoveAction => 'Von der Liste entfernen';

  @override
  String get wardrobeTripPackItemRemoveTitle => 'Von der Packliste entfernen?';

  @override
  String get wardrobeTripPackItemRemoveBody =>
      'Das Teil bleibt in deiner Garderobe.';

  @override
  String get wardrobeTripPackItemRemoveError =>
      'Teil konnte nicht entfernt werden';

  @override
  String get wardrobeTripPackItemRemoved => 'Von der Packliste entfernt';

  @override
  String get wardrobeTripPackItemUnknown => 'Kleidungsstück';

  @override
  String wardrobeTripPackItemsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teile hinzugefügt',
      one: '1 Teil hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripPackSourceFromLook => 'Aus einem Look';

  @override
  String get wardrobeTripPackStateError =>
      'Teil konnte nicht aktualisiert werden';

  @override
  String wardrobeTripPackedProgress(int done, int total) {
    return '$done von $total eingepackt';
  }

  @override
  String wardrobeTripTimingUpcoming(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days Tagen',
      one: 'Beginnt morgen',
      zero: 'Beginnt heute',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeTripTimingOngoing => 'Gerade unterwegs';

  @override
  String get wardrobeTripTimingPast => 'Vergangene Reise';

  @override
  String get wardrobeWishlistAdviceOwnSimilarTitle =>
      'Du besitzt bereits ähnliche Teile';

  @override
  String wardrobeWishlistAdviceOwnSimilarBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teile in deinem Besitz passen zu diesem Eintrag.',
      one: '1 Teil in deinem Besitz passt zu diesem Eintrag.',
    );
    return '$_temp0 Brauchst du wirklich noch eins?';
  }

  @override
  String get wardrobeWishlistAdviceColourFewTitle =>
      'Wenig Teile in dieser Farbe';

  @override
  String wardrobeWishlistAdviceColourCountBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Diese Farbe passt nur zu $count Teilen deiner Garderobe und ist daher schwer zu kombinieren.',
      one:
          'Diese Farbe passt nur zu einem Teil deiner Garderobe und ist daher schwer zu kombinieren.',
      zero:
          'Noch nichts in deiner Garderobe hat diese Farbe, daher ist sie schwer zu kombinieren.',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeWishlistFulfillNotFound =>
      'Dieser Wunschlisten-Eintrag existiert nicht mehr.';

  @override
  String get wardrobeWishlistFulfillAlreadyDone =>
      'Dieser Eintrag ist bereits als gekauft markiert.';

  @override
  String get wardrobeWishlistFulfillInvalidItem =>
      'Wähle ein Teil aus dieser Sammlung.';

  @override
  String wardrobeReportSlotGapName(String role, String look) {
    return '$role für $look';
  }

  @override
  String wardrobeReportReasonKeep(int wears, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: '$wears-mal getragen',
      one: '1-mal getragen',
    );
    return '$_temp0 in den letzten $days Tagen. Ein echtes Lieblingsteil.';
  }

  @override
  String wardrobeReportReasonReplace(int wears, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: '$wears-mal getragen',
      one: '1-mal getragen',
    );
    return '$_temp0 in den letzten $days Tagen trotz Schaden. Ersatz lohnt sich.';
  }

  @override
  String wardrobeReportReasonDonate(int days) {
    return 'In den letzten $days Tagen nicht getragen. Noch brauchbar, aber mit geringem Wiederverkaufswert.';
  }

  @override
  String wardrobeReportReasonSell(int days) {
    return 'In den letzten $days Tagen nicht getragen und hat noch einen Wiederverkaufswert.';
  }

  @override
  String wardrobeReportReasonSellPrice(int days, String price) {
    return 'In den letzten $days Tagen nicht getragen. Du könntest etwa $price zurückbekommen.';
  }

  @override
  String get wardrobeReportReasonInRepair => 'Gerade in Reparatur.';

  @override
  String get wardrobeReportReasonDamageNote => 'Hat eine Schadensnotiz.';

  @override
  String get wardrobeReportReasonRuleWarning =>
      'Eine deiner Outfit-Regeln markiert dieses Teil.';

  @override
  String wardrobeReportReasonCategoryGap(String category) {
    return 'Eine Outfit-Regel braucht etwas aus $category, und du hast dort nichts.';
  }

  @override
  String wardrobeReportReasonSlotGap(String role, String look) {
    return 'Im Look „$look“ fehlt: $role.';
  }

  @override
  String get wardrobeWishlistAdviceNoShoesTitle => 'Keine passenden Schuhe';

  @override
  String get wardrobeWishlistAdviceNoShoesBody =>
      'Du hast weniger als 2 Paar Schuhe in dieser Farbfamilie. Dieser Kauf bleibt vielleicht ungetragen.';

  @override
  String get wardrobeWishlistAdviceGapTitle => 'Schließt eine echte Lücke';

  @override
  String wardrobeWishlistAdviceGapBody(String color) {
    return 'Du besitzt noch nichts in $color.';
  }

  @override
  String get wardrobeWishlistAtTargetPrice =>
      'Der aktuelle Preis liegt bei oder unter deinem Zielpreis.';

  @override
  String get wardrobeWishlistBackToList => 'Zurück zur Wunschliste';

  @override
  String get wardrobeWishlistColourHint => 'z. B. Marineblau';

  @override
  String get wardrobeWishlistCountInvalid => 'Gib eine ganze Zahl ab 0 ein.';

  @override
  String wardrobeWishlistDeadlineChip(String date) {
    return 'Kaufen bis $date';
  }

  @override
  String get wardrobeWishlistDeadlineClear => 'Frist entfernen';

  @override
  String get wardrobeWishlistDeadlineNone => 'Keine Frist';

  @override
  String get wardrobeWishlistExpectedOutfitsHelp =>
      'Wie viele Outfits du damit zusammenstellen könntest.';

  @override
  String get wardrobeWishlistFabricHint => 'z. B. 100 % Wolle';

  @override
  String get wardrobeWishlistFulfillError =>
      'Konnte nicht als gekauft markiert werden';

  @override
  String get wardrobeWishlistFulfillPickerTitle =>
      'Welches Teil hast du gekauft?';

  @override
  String get wardrobeWishlistFulfillSuccess => 'Als gekauft markiert';

  @override
  String wardrobeWishlistFulfilledOn(String date) {
    return 'Gekauft am $date';
  }

  @override
  String get wardrobeWishlistItemLoadError =>
      'Wunschlisteneintrag konnte nicht geladen werden';

  @override
  String get wardrobeWishlistMoreActions => 'Weitere Wunschlisten-Aktionen';

  @override
  String get wardrobeWishlistNotFoundTitle =>
      'Wunschlisteneintrag nicht gefunden';

  @override
  String get wardrobeWishlistNotFoundBody =>
      'Er wurde entfernt oder gehört zu einer anderen Sammlung.';

  @override
  String get wardrobeWishlistOpenLink => 'Produktseite öffnen';

  @override
  String get wardrobeWishlistOpenLinkError =>
      'Link konnte nicht geöffnet werden';

  @override
  String wardrobeWishlistPriceChartSemantics(int count, String price) {
    return 'Preisdiagramm mit $count Beobachtungen, zuletzt $price';
  }

  @override
  String get wardrobeWishlistPriceEventAdded => 'Preis erfasst';

  @override
  String get wardrobeWishlistPriceEventError =>
      'Preis konnte nicht erfasst werden';

  @override
  String get wardrobeWishlistPriceEventSourceHint =>
      'z. B. Geschäft oder Website (optional)';

  @override
  String get wardrobeWishlistPriceHistoryEmpty => 'Noch keine Preise erfasst.';

  @override
  String get wardrobeWishlistPriceInvalid =>
      'Gib einen gültigen Preis ein, z. B. 49,90';

  @override
  String get wardrobeWishlistPriceSourceManual => 'Manuell erfasst';

  @override
  String wardrobeWishlistPriorityChip(String priority) {
    return 'Priorität: $priority';
  }

  @override
  String get wardrobeWishlistProductHint => 'z. B. Klassischer Trenchcoat';

  @override
  String get wardrobeWishlistSizeHint => 'z. B. M oder 40';

  @override
  String wardrobeWishlistTargetPriceChip(String price) {
    return 'Ziel $price';
  }

  @override
  String get wardrobeWishlistUrlInvalid =>
      'Gib einen Link ein, der mit http:// oder https:// beginnt';

  @override
  String get wardrobeWishlistViewBoughtItem => 'Teil ansehen';

  @override
  String wardrobeSharedViewerSharedWith(String label) {
    return 'Geteilt mit $label';
  }

  @override
  String get aboutLinkError => 'Der Link konnte nicht geöffnet werden.';

  @override
  String get settingsNoPermission =>
      'Dafür fehlt dir in dieser Sammlung die Berechtigung.';

  @override
  String get settingsOwnerRequired =>
      'Das kann nur der Eigentümer der Sammlung.';

  @override
  String get settingsSystemRoleLocked =>
      'Integrierte Rollen können nicht umbenannt oder gelöscht werden.';

  @override
  String get settingsSystemRoleNameHint =>
      'Der Name einer integrierten Rolle ist fest.';

  @override
  String get settingsRolesSystemHint =>
      'Integrierte Rollen behalten ihren Namen, aber du kannst ändern, was sie erlauben (außer Eigentümer). Für alles andere erstelle eine eigene Rolle.';

  @override
  String settingsLogRetryResult(int succeeded, int retried) {
    return '$succeeded von $retried Benachrichtigungen zugestellt.';
  }

  @override
  String get settingsLogLoadMore => 'Ältere Einträge laden';

  @override
  String get settingsTrashEmptyAction => 'Papierkorb leeren';

  @override
  String get settingsTrashEmptyTitle => 'Papierkorb leeren?';

  @override
  String get settingsTrashEmptyBody =>
      'Alle Gegenstände im Papierkorb werden endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String settingsTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gegenstände endgültig gelöscht.',
      one: '1 Gegenstand endgültig gelöscht.',
      zero: 'Der Papierkorb war bereits leer.',
    );
    return '$_temp0';
  }

  @override
  String get settingsBillingHistoryTitle => 'Zahlungsverlauf';

  @override
  String get settingsBillingPayment => 'Zahlung';

  @override
  String settingsBillingFailed(String date) {
    return '$date · Zahlung fehlgeschlagen';
  }

  @override
  String get payStoreReceiptInUse =>
      'Dieser Kauf ist bereits mit einem anderen Hoomi-Konto verknüpft.';

  @override
  String get payStorePending =>
      'Dein Kauf ist noch ausstehend. Dein Tarif wird aktualisiert, sobald der Store ihn bestätigt.';

  @override
  String get payStoreVerifyLater =>
      'Dein Kauf ist abgeschlossen, aber der Server konnte ihn noch nicht bestätigen. Hoomi versucht es beim nächsten Öffnen der App erneut.';

  @override
  String get payStoreReceiptInvalid =>
      'Der Store konnte diesen Kauf nicht bestätigen. Falls dir etwas berechnet wurde, wende dich an den Support.';

  @override
  String get settingsOfflineError =>
      'Du bist offline. Stelle eine Verbindung her und versuche es erneut.';

  @override
  String memberYou(String name) {
    return '$name (du)';
  }

  @override
  String settingsActionsFor(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get memberChangeRole => 'Rolle ändern';

  @override
  String memberChangeRoleTitle(String name) {
    return 'Rolle für $name';
  }

  @override
  String get memberRoleUnknown => 'Keine Rolle';

  @override
  String get roleSystemOwner => 'Besitzer';

  @override
  String get roleSystemAdmin => 'Admin';

  @override
  String get roleSystemMember => 'Mitglied';

  @override
  String get roleSystemGuest => 'Gast';

  @override
  String get membersNoMatches => 'Keine Mitglieder passen zu deiner Suche.';

  @override
  String get settingsShareLink => 'Teilen';

  @override
  String get inviteCreatedTitle => 'Einladungslink ist bereit';

  @override
  String get inviteCreatedBody =>
      'Sende diesen Link an die Personen, die du einladen möchtest. Er wird nur einmal angezeigt – kopiere oder teile ihn jetzt.';

  @override
  String get invitesListHint =>
      'Ein Link wird nur beim Erstellen angezeigt. Verloren? Lösche ihn und erstelle eine neue Einladung.';

  @override
  String get inviteCreateHint =>
      'Neue Mitglieder erhalten die Rolle „Mitglied“. Du kannst sie später unter „Mitglieder“ ändern.';

  @override
  String get inviteUsesLabel => 'Wie viele Personen ihn nutzen können';

  @override
  String get inviteValidForLabel => 'Gültig für';

  @override
  String inviteValidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String inviteUsesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Nutzungen',
      one: 'Noch 1 Nutzung',
      zero: 'Keine Nutzung mehr übrig',
    );
    return '$_temp0';
  }

  @override
  String get shareCreatedTitle => 'Freigabelink ist bereit';

  @override
  String get shareCreateScopeHint =>
      'Jeder mit dem Link kann alle Gegenstände dieser Sammlung ansehen – ohne Preise und private Details.';

  @override
  String get shareClearExpiry => 'Ablaufdatum entfernen';

  @override
  String get shareScopeAll => 'Ganze Sammlung';

  @override
  String get shareScopeFiltered => 'Ausgewählte Gegenstände';

  @override
  String get permCategoryItems => 'Gegenstände';

  @override
  String get permCategoryLocations => 'Orte';

  @override
  String get permCategoryTags => 'Tags';

  @override
  String get permCategoryLabels => 'Etiketten';

  @override
  String get permCategoryFinancial => 'Preise & Finanzen';

  @override
  String get permCategoryAttachments => 'Anhänge';

  @override
  String get permCategoryMaintenance => 'Wartung';

  @override
  String get permCategoryLending => 'Verleih';

  @override
  String get permCategoryShares => 'Freigabelinks';

  @override
  String get permCategoryBackups => 'Backups';

  @override
  String get permCategoryUsers => 'Mitglieder';

  @override
  String get permCategoryRoles => 'Rollen';

  @override
  String get permCategorySettings => 'Sammlungseinstellungen';

  @override
  String get permCategoryApiKeys => 'API-Schlüssel';

  @override
  String get permCategoryReports => 'Berichte';

  @override
  String get permCategoryNotifications => 'Benachrichtigungen';

  @override
  String get permActionView => 'Ansehen';

  @override
  String get permActionCreate => 'Erstellen';

  @override
  String get permActionEdit => 'Bearbeiten';

  @override
  String get permActionDelete => 'Löschen';

  @override
  String get permActionInvite => 'Einladen';

  @override
  String get permActionRemove => 'Entfernen';

  @override
  String get permActionRestore => 'Wiederherstellen';

  @override
  String get permActionManage => 'Verwalten';

  @override
  String rolePermissionsSelected(int selected, int total) {
    return '$selected von $total';
  }

  @override
  String roleDeleteInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Mitglieder haben diese Rolle noch. Weise zuerst eine andere Rolle zu.',
      one:
          '1 Mitglied hat diese Rolle noch. Weise zuerst eine andere Rolle zu.',
    );
    return '$_temp0';
  }

  @override
  String get apiKeyAccessInventory => 'Zugriff aufs Inventar';

  @override
  String get apiKeyAccessNotifications => 'Zugriff auf Benachrichtigungen';

  @override
  String get apiKeyAccessNone => 'Keiner';

  @override
  String get apiKeyAccessRead => 'Nur lesen';

  @override
  String get apiKeyAccessReadWrite => 'Lesen & schreiben';

  @override
  String get apiKeyExpiryLabel => 'Läuft ab nach';

  @override
  String get apiKeyExpiryNever => 'Nie';

  @override
  String get apiKeyExpired => 'Abgelaufen';

  @override
  String notifierDeleteTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get notifierDeleteBody =>
      'An dieses Ziel werden keine Benachrichtigungen mehr gesendet.';

  @override
  String get trashRetentionHint =>
      'Gelöschte Gegenstände bleiben eine Weile hier, danach entfernt der Server sie endgültig.';

  @override
  String trashDeletedOn(String date) {
    return 'Gelöscht am $date';
  }

  @override
  String trashPurgesOn(String date) {
    return 'Wird am $date endgültig entfernt';
  }

  @override
  String trashDeleteForeverTitle(String name) {
    return '„$name“ endgültig löschen?';
  }

  @override
  String get trashDeleteForeverBody =>
      'Der Gegenstand wird mit seinen Fotos und Dokumenten endgültig entfernt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get toolsSectionData => 'Import, Export & Backup';

  @override
  String get toolsRun => 'Ausführen';

  @override
  String toolsActionResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fertig. $count Gegenstände aktualisiert.',
      one: 'Fertig. 1 Gegenstand aktualisiert.',
      zero: 'Fertig. Es musste nichts geändert werden.',
    );
    return '$_temp0';
  }

  @override
  String toolsWipeResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inventar geleert. $count Gegenstände gelöscht.',
      one: 'Inventar geleert. 1 Gegenstand gelöscht.',
      zero: 'Inventar geleert. Es gab keine Gegenstände.',
    );
    return '$_temp0';
  }

  @override
  String get toolsUtilityEnsureAssetIdsDescription =>
      'Gibt jedem Gegenstand ohne Inventarnummer die nächste freie Nummer.';

  @override
  String get toolsUtilitySetPrimaryPhotosDescription =>
      'Macht bei Gegenständen ohne Hauptfoto das erste Foto zum Hauptfoto.';

  @override
  String get toolsUtilityCreateThumbnailsDescription =>
      'Erstellt fehlende Vorschaubilder, damit Listen schneller laden.';

  @override
  String get toolsUtilityZeroDatetimesDescription =>
      'Setzt die Uhrzeit von Kauf-, Verkaufs- und Garantiedaten auf Mitternacht. Behebt Daten, die um einen Tag verschoben sind.';

  @override
  String get toolsWipeDialogBody =>
      'Alle Gegenstände dieser Sammlung werden mit ihren Fotos und Dokumenten endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get toolsWipeAlsoTags => 'Auch alle Tags löschen';

  @override
  String get toolsWipeAlsoLocations => 'Auch alle Orte löschen';

  @override
  String get toolsWipeAlsoMaintenance => 'Auch alle Wartungseinträge löschen';

  @override
  String get collectionReadOnlyHint =>
      'Nur Mitglieder mit Berechtigung für die Sammlungseinstellungen können das ändern.';

  @override
  String get collectionWarrantyDaysHelp =>
      'Wie viele Tage vor Garantieende du erinnert wirst. 0 = am Tag selbst.';

  @override
  String get subscriptionUsageLoadError =>
      'Die Nutzung konnte nicht geladen werden. Zum Aktualisieren nach unten ziehen.';

  @override
  String get subscriptionStatusTrial => 'Testphase';

  @override
  String get subscriptionStatusExpired => 'Abgelaufen';

  @override
  String get subscriptionStatusSuspended => 'Gesperrt';

  @override
  String get subscriptionPaymentOverdue =>
      'Deine letzte Zahlung ist fehlgeschlagen. Aktualisiere deine Zahlungsdaten, um deinen Tarif zu behalten.';

  @override
  String get subscriptionUsageCollections => 'Sammlungen';

  @override
  String get subscriptionUsageStorageMb => 'Speicher (MB)';

  @override
  String get subscriptionUsageAiCalls => 'KI-Anfragen diesen Monat';

  @override
  String get notificationLogTopicLabel => 'Ereignis';

  @override
  String get notificationLogStatusLabel => 'Status';

  @override
  String get notificationLogUnknownNotifier => 'Gelöschter Notifier';

  @override
  String get notificationLogNotifier => 'Notifier';

  @override
  String itemsImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import abgeschlossen. $count Gegenstände importiert.',
      one: 'Import abgeschlossen. 1 Gegenstand importiert.',
      zero: 'Import abgeschlossen. Es wurden keine Zeilen importiert.',
    );
    return '$_temp0';
  }

  @override
  String get itemsBulkSetArchived => 'Archivieren oder wiederherstellen';

  @override
  String get itemsBulkArchivedSwitch => 'Archiviert';

  @override
  String get itemsDuplicateResetQuantity => 'Menge der Kopie auf 1 setzen';

  @override
  String get itemsLendingAlreadyLent =>
      'Dieser Gegenstand ist bereits verliehen. Markiere ihn zuerst als zurückgegeben.';

  @override
  String get itemsTabNoPermission =>
      'Du hast keine Berechtigung, dies in dieser Sammlung zu sehen.';

  @override
  String get tagsNameTaken =>
      'Es gibt bereits einen Tag mit diesem Namen. Wähle einen anderen Namen.';

  @override
  String get tagsNoLongerExists =>
      'Diesen Tag gibt es nicht mehr. Er wurde vielleicht auf einem anderen Gerät gelöscht.';

  @override
  String get templatesStaleReference =>
      'Der gewählte Ort oder ein Tag existiert nicht mehr. Wähle einen anderen und versuche es erneut.';

  @override
  String get authPasskeySignIn => 'Mit Passkey anmelden';

  @override
  String get authPasskeyFailed =>
      'Dieser Passkey hat nicht funktioniert. Versuche es erneut oder melde dich mit deinem Passwort an.';

  @override
  String get authPasskeyUnavailable =>
      'Passkeys sind auf diesem Server oder Gerät nicht verfügbar. Melde dich mit deinem Passwort an.';

  @override
  String get profilePasskeyAdd => 'Passkey hinzufügen';

  @override
  String get profilePasskeyAdded => 'Passkey hinzugefügt';

  @override
  String get profilePasskeyNone =>
      'Melde dich mit Fingerabdruck, Gesicht oder Displaysperre statt mit einem Passwort an.';

  @override
  String get profilePasskeyAddFailed =>
      'Der Passkey wurde nicht hinzugefügt. Versuche es erneut.';

  @override
  String get profilePasskeyAlreadyAdded =>
      'Dieses Gerät hat bereits einen Passkey für dein Konto.';

  @override
  String get recipeCreateReorderIngredientTooltip =>
      'Ziehen, um die Zutat neu anzuordnen';

  @override
  String get recipeFormReorderIngredientsFailed =>
      'Die Zutaten konnten nicht neu angeordnet werden. Versuche es erneut.';

  @override
  String get pantrySuppliesDiscardChangesTitle => 'Änderungen verwerfen?';

  @override
  String get pantrySuppliesDiscardChangesBody =>
      'Deine nicht gespeicherten Änderungen an diesem Vorrat gehen verloren.';

  @override
  String get pantrySuppliesDiscardAction => 'Verwerfen';

  @override
  String get pantrySuppliesKeepEditing => 'Weiter bearbeiten';

  @override
  String get scannerOtherCollectionTitle => 'In einer anderen Sammlung';

  @override
  String get scannerOtherCollectionBody =>
      'Dieser Artikel ist nicht in der Sammlung, die du gerade ansiehst. Wechsle die Sammlung, um ihn zu öffnen.';

  @override
  String get scannerOtherCollectionOpen => 'Wechseln und öffnen';

  @override
  String get scannerOtherCollectionSwitchFailed =>
      'Die Sammlung konnte nicht gewechselt werden. Versuche es erneut.';

  @override
  String get scanModeThings => 'Dinge';

  @override
  String get scanModeFood => 'Lebensmittel';

  @override
  String get scanLight => 'Licht';

  @override
  String get scanHintThings =>
      'Richte die Kamera auf ein Hoomi-Etikett oder einen Barcode';

  @override
  String get scanHintFood => 'Richte die Kamera auf den Barcode der Verpackung';

  @override
  String get scanHintAuto => 'Es scannt von selbst. Kein Knopfdruck nötig.';

  @override
  String get scanTypeInstead => 'Code stattdessen eingeben';

  @override
  String get scanTypeTitle => 'Code eingeben';

  @override
  String get scanTypeBody =>
      'Die Ziffern unter dem Barcode oder der Code auf einem Hoomi-Etikett.';

  @override
  String get scanTypePlaceholder => 'z. B. 4006381333931';

  @override
  String get scanBackToCamera => 'Zurück zur Kamera';

  @override
  String get scanFoundIt => 'Gefunden';

  @override
  String get scanOpen => 'Öffnen';

  @override
  String get scanProductRecognised => 'Produkt erkannt';

  @override
  String get scanProductUnknownTitle => 'Produkt nicht erkannt';

  @override
  String get scanAddToPantry => 'Zur Speisekammer hinzufügen';

  @override
  String get scanNewCode => 'Neuer Code';

  @override
  String get scanNotInHomeTitle => 'Das ist noch nicht in deinem Zuhause';

  @override
  String scanNotInHomeBody(String code) {
    return 'Code $code. Füge es jetzt hinzu, dann wird es beim nächsten Mal gefunden.';
  }

  @override
  String get scanTryAgain => 'Erneut versuchen';

  @override
  String get scanAddAsNew => 'Neu hinzufügen';

  @override
  String scanCodeLabel(String code) {
    return 'Code $code';
  }

  @override
  String get scanDeskTitle => 'Code scannen oder nachschlagen';

  @override
  String get scanDeskSubtitle =>
      'Die Kamera funktioniert am besten auf dem Handy. Am Computer gibst du den Code ein.';

  @override
  String get scanPhoneTitle => 'Mit dem Handy scannen';

  @override
  String get scanPhoneBody =>
      'Richte die Handykamera auf diesen Code, um dort den Scanner zu öffnen.';

  @override
  String get scanPhoneQrSemantic => 'QR-Code, der den Hoomi-Scanner öffnet';

  @override
  String get scanUseThisCamera => 'Kamera dieses Computers verwenden';

  @override
  String get utilitiesContractOverlapError =>
      'Diese Daten überschneiden sich mit einem anderen Vertrag dieses Zählers. Ändere die Daten oder beende zuerst den anderen Vertrag.';

  @override
  String get floorPlanMarkersRejected =>
      'Der Server hat diese Markierungspositionen abgelehnt, die Änderung wurde nicht gespeichert.';

  @override
  String get itemTemplatesItemsCreated => 'Erstellte Artikel';

  @override
  String templatesUsageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel erstellt',
      one: '1 Artikel erstellt',
      zero: 'Noch keine Artikel erstellt',
    );
    return '$_temp0';
  }

  @override
  String get foodBrandLabel => 'Marke';

  @override
  String get foodPackageSizeLabel => 'Packungsgröße';

  @override
  String get foodPackageSizeHint => 'z. B. 400 g';

  @override
  String get foodDetailProductFactsSection => 'Produktinfos';

  @override
  String get foodDetailAllergensLabel => 'Allergene';

  @override
  String get foodDetailNutriScoreLabel => 'Nutri-Score';

  @override
  String foodDetailNutriScoreSemantics(String grade) {
    return 'Nutri-Score $grade';
  }

  @override
  String get foodDetailNutritionPer100g => 'Nährwerte pro 100 g/ml';

  @override
  String get foodNutrientEnergy => 'Energie';

  @override
  String get foodNutrientFat => 'Fett';

  @override
  String get foodNutrientSaturatedFat => 'davon gesättigte Fettsäuren';

  @override
  String get foodNutrientCarbohydrates => 'Kohlenhydrate';

  @override
  String get foodNutrientSugars => 'davon Zucker';

  @override
  String get foodNutrientFiber => 'Ballaststoffe';

  @override
  String get foodNutrientProteins => 'Eiweiß';

  @override
  String get foodNutrientSalt => 'Salz';

  @override
  String foodNutrientKcal(String value) {
    return '$value kcal';
  }

  @override
  String foodNutrientGrams(String value) {
    return '$value g';
  }

  @override
  String get wardrobeImportPhotosTitle => 'Fotos von der Seite';

  @override
  String get wardrobeImportPhotosHint =>
      'Ausgewählte Fotos werden zum Teil hinzugefügt. Das erste wird das Titelbild.';

  @override
  String wardrobeImportPhotoLabel(int index) {
    return 'Foto $index';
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
      other: '$countString Fotos konnten nicht vom Shop übernommen werden.',
      one: '1 Foto konnte nicht vom Shop übernommen werden.',
    );
    return '$_temp0';
  }

  @override
  String get wardrobeImportSitesAction => 'Unterstützte Shops';

  @override
  String get wardrobeImportSitesTitle => 'Import-Regeln für Shops';

  @override
  String get wardrobeImportSitesHint =>
      'Integrierte Shops funktionieren sofort. Fehlen bei einem Shop Name, Preis oder Fotos, füge Regeln hinzu — deine Regeln haben Vorrang.';

  @override
  String get wardrobeImportSitesBuiltIn => 'Integriert';

  @override
  String get wardrobeImportSitesCustom => 'Deine Regeln';

  @override
  String get wardrobeImportSitesAdd => 'Shop hinzufügen';

  @override
  String get wardrobeImportSitesEmpty => 'Noch keine Shop-Regeln.';

  @override
  String get wardrobeImportSitesLoadError =>
      'Shop-Regeln konnten nicht geladen werden.';

  @override
  String get wardrobeImportSiteCustomize => 'Anpassen';

  @override
  String get wardrobeImportSiteEditTitle => 'Shop-Regeln';

  @override
  String get wardrobeImportSiteDomain => 'Shop-Domain';

  @override
  String get wardrobeImportSiteDomainHint => 'z. B. soliver.de';

  @override
  String get wardrobeImportSiteDomainInvalid =>
      'Gib eine Domain wie shop.de ein';

  @override
  String get wardrobeImportSiteLabel => 'Anzeigename (optional)';

  @override
  String get wardrobeImportSiteSelectorsHint =>
      'CSS-Selektoren auf der Produktseite, z. B. h1.product-name oder meta[property=\"og:image\"]. Leeres Feld = automatische Erkennung.';

  @override
  String get wardrobeImportSiteRuleName => 'Selektor Name';

  @override
  String get wardrobeImportSiteRuleBrand => 'Selektor Marke';

  @override
  String get wardrobeImportSiteRulePrice => 'Selektor Preis';

  @override
  String get wardrobeImportSiteRuleColor => 'Selektor Farbe';

  @override
  String get wardrobeImportSiteRuleDescription => 'Selektor Beschreibung';

  @override
  String get wardrobeImportSiteRuleImages => 'Selektor Fotos';

  @override
  String get wardrobeImportSiteRuleImageAttr =>
      'Attribut der Foto-URL (src, data-src, srcset, content)';

  @override
  String get wardrobeImportSiteNeedsRule =>
      'Fülle mindestens einen Selektor aus.';

  @override
  String get wardrobeImportSiteSaveError =>
      'Shop-Regeln konnten nicht gespeichert werden.';

  @override
  String wardrobeImportSiteDeleteConfirm(String domain) {
    return 'Deine Regeln für $domain löschen?';
  }

  @override
  String get wardrobeImportSiteDeleteError =>
      'Shop-Regeln konnten nicht gelöscht werden.';

  @override
  String wardrobeImportSiteAddForUrl(String domain) {
    return 'Import-Regeln für $domain hinzufügen';
  }

  @override
  String get moduleShortItems => 'Artikel';

  @override
  String get moduleShortRooms => 'Räume';

  @override
  String get moduleShortTags => 'Tags';

  @override
  String get moduleShortMaintenance => 'Wartung';

  @override
  String get moduleShortCalendar => 'Kalender';

  @override
  String get moduleShortPantry => 'Speisekammer';

  @override
  String get moduleShortShopping => 'Einkaufen';

  @override
  String get moduleShortRecipes => 'Rezepte';

  @override
  String get moduleShortSupplies => 'Vorräte';

  @override
  String get moduleShortMoney => 'Finanzen';

  @override
  String get moduleShortSubscriptions => 'Abos';

  @override
  String get moduleShortUtilities => 'Nebenkosten';

  @override
  String get moduleShortReports => 'Berichte';

  @override
  String get moduleShortWardrobe => 'Kleiderschrank';

  @override
  String get moduleShortPrinting => '3D-Druck';

  @override
  String get moduleShortTemplates => 'Vorlagen';

  @override
  String get moduleDescItems => 'Alles, was du besitzt, mit Fotos und Standort';

  @override
  String get moduleDescRooms => 'Räume, Regale und Kisten in deinem Zuhause';

  @override
  String get moduleDescTags => 'Labels, um Dinge nach deiner Art zu gruppieren';

  @override
  String get moduleDescMaintenance =>
      'Erinnerungen zum Reinigen, Warten und Reparieren';

  @override
  String get moduleDescCalendar => 'Alle Fälligkeiten an einem Ort';

  @override
  String get moduleDescPantry =>
      'Lebensmittel, die du hast, und wann sie ablaufen';

  @override
  String get moduleDescShopping => 'Gemeinsame Einkaufslisten';

  @override
  String get moduleDescRecipes =>
      'Deine Rezepte und was du jetzt kochen kannst';

  @override
  String get moduleDescSupplies => 'Seife, Batterien, Küchenrollen und mehr';

  @override
  String get moduleDescMoney => 'Ausgaben, Konten und Monatsbudgets';

  @override
  String get moduleDescSubscriptions =>
      'Streaming, Versicherungen und andere regelmäßige Zahlungen';

  @override
  String get moduleDescUtilities =>
      'Zählerstände und Rechnungen für Strom, Wasser, Gas';

  @override
  String get moduleDescReports => 'Übersichten und druckbare Listen';

  @override
  String get moduleDescWardrobe => 'Kleidung, Outfits und Packlisten';

  @override
  String get moduleDescPrinting => 'Filamentspulen und Drucker';

  @override
  String get moduleDescTemplates =>
      'Wiederverwendbare Vorlagen für neue Artikel';

  @override
  String get moduleGroupHome => 'Zuhause';

  @override
  String get moduleGroupFoodShopping => 'Essen & Einkaufen';

  @override
  String get moduleGroupMoney => 'Finanzen';

  @override
  String get moduleGroupHobbies => 'Hobbys';

  @override
  String get todayBlockTitle => 'Heute-Liste';

  @override
  String get todayBlockDesc => 'Dinge, die deine Aufmerksamkeit brauchen';

  @override
  String get shellOpenMenu => 'Menü öffnen';

  @override
  String get shellSearchAnything => 'Alles durchsuchen';

  @override
  String get shellAdd => 'Hinzufügen';

  @override
  String get shellAddSomething => 'Etwas hinzufügen';

  @override
  String get shellScanCode => 'Code scannen';

  @override
  String get shellYourApps => 'Deine Apps';

  @override
  String get shellFavourites => 'Favoriten';

  @override
  String get shellAllApps => 'Alle Apps';

  @override
  String get shellAddRemoveApps => 'Apps hinzufügen oder entfernen';

  @override
  String get shellLookAndFeel => 'Aussehen';

  @override
  String get shellEditMenu => 'Menü bearbeiten';

  @override
  String get shellSwitch => 'Wechseln';

  @override
  String get shellNavOverview => 'Übersicht';

  @override
  String get shellEditorHint =>
      'Zum Sortieren ziehen. Angeheftete Apps stehen oben.';

  @override
  String shellPinApp(String name) {
    return '$name anheften';
  }

  @override
  String shellUnpinApp(String name) {
    return '$name lösen';
  }

  @override
  String shellHideApp(String name) {
    return '$name ausblenden';
  }

  @override
  String shellShowApp(String name) {
    return '$name einblenden';
  }

  @override
  String get shellReset => 'Zurücksetzen';

  @override
  String get shellPinBarIdle =>
      'Wähle bis zu 3 Verknüpfungen für die untere Leiste.';

  @override
  String shellPinBarActive(int count) {
    return 'Tippen zum Hinzufügen oder Entfernen. $count von 3 belegt.';
  }

  @override
  String get shellChoose => 'Auswählen';

  @override
  String get shellDone => 'Fertig';

  @override
  String get shellNotTurnedOn => 'Nicht eingeschaltet';

  @override
  String shellTurnedOn(String name) {
    return '$name eingeschaltet';
  }

  @override
  String get shellManageApps => 'Apps verwalten';

  @override
  String get shellBarFull =>
      'Die Leiste fasst 3 Verknüpfungen. Entferne zuerst eine.';

  @override
  String get shellPinnedToBar => 'In der unteren Leiste';

  @override
  String get quickAddTitle => 'Was möchtest du hinzufügen?';

  @override
  String get quickAddScanInstead => 'Stattdessen Barcode scannen';

  @override
  String get quickAddItemTitle => 'Etwas, das ich besitze';

  @override
  String get quickAddItemSub => 'Ein Ding mit Foto und Platz';

  @override
  String get quickAddFoodTitle => 'Lebensmittel';

  @override
  String get quickAddFoodSub => 'Mit Ablaufdatum';

  @override
  String get quickAddShoppingTitle => 'Auf die Einkaufsliste';

  @override
  String get quickAddShoppingSub => 'Wocheneinkauf';

  @override
  String get quickAddExpenseTitle => 'Eine Ausgabe';

  @override
  String get quickAddExpenseSub => 'Was du bezahlt hast';

  @override
  String get quickAddLocationTitle => 'Ein Raum oder Regal';

  @override
  String get quickAddLocationSub => 'Wo Dinge wohnen';

  @override
  String get quickAddReminderTitle => 'Eine Erinnerung';

  @override
  String get quickAddReminderSub => 'Putzen, warten, reparieren';

  @override
  String get quickAddMeterTitle => 'Zählerstand';

  @override
  String get quickAddMeterSub => 'Strom, Wasser oder Gas';

  @override
  String get quickAddSubscriptionTitle => 'Ein Abo';

  @override
  String get quickAddSubscriptionSub => 'Etwas, das du regelmäßig zahlst';

  @override
  String get quickAddTagTitle => 'Ein Schlagwort';

  @override
  String get quickAddTagSub => 'Dinge raumübergreifend gruppieren';

  @override
  String get quickAddSupplyTitle => 'Ein Haushaltsvorrat';

  @override
  String get quickAddSupplySub => 'Was du verbrauchst und nachkaufst';

  @override
  String get quickAddRecipeTitle => 'Ein Rezept';

  @override
  String get quickAddRecipeSub => 'Zutaten und Schritte';

  @override
  String get quickAddClothingTitle => 'Ein Kleidungsstück';

  @override
  String get quickAddClothingSub => 'Für deinen Kleiderschrank';

  @override
  String get quickAddSpoolTitle => 'Eine Filamentspule';

  @override
  String get quickAddSpoolSub => 'Für den 3D-Druck';

  @override
  String todayAttentionFoodSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lebensmittel laufen bald ab',
      one: '1 Lebensmittel läuft bald ab',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionFoodExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lebensmittel sind abgelaufen',
      one: '1 Lebensmittel ist abgelaufen',
    );
    return '$_temp0';
  }

  @override
  String get todayAttentionDueToday => 'Heute fällig';

  @override
  String get todayAttentionDueTomorrow => 'Morgen fällig';

  @override
  String todayAttentionDueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fällig in $count Tagen',
      one: 'Fällig in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionOverdueDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage überfällig',
      one: '1 Tag überfällig',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionRenewsToday(String name) {
    return '$name verlängert sich heute';
  }

  @override
  String todayAttentionRenewsTomorrow(String name) {
    return '$name verlängert sich morgen';
  }

  @override
  String todayAttentionRenewsInDays(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name verlängert sich in $count Tagen',
      one: '$name verlängert sich in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionAmountFrom(String amount, String source) {
    return '$amount über $source';
  }

  @override
  String todayAttentionLentTitle(String name) {
    return 'Ein Gegenstand ist noch bei $name';
  }

  @override
  String todayAttentionLentDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vor $count Tagen verliehen',
      one: 'Vor 1 Tag verliehen',
    );
    return '$_temp0';
  }

  @override
  String todayAttentionOverBudget(String name) {
    return '$name liegt über dem Budget';
  }

  @override
  String todayAttentionBudgetUsed(int percent) {
    return '$percent % des Budgets verbraucht';
  }

  @override
  String get todayAttentionActionSee => 'Ansehen';

  @override
  String get todayAttentionActionDone => 'Erledigt';

  @override
  String get todayAttentionActionOk => 'OK';

  @override
  String get todayAttentionActionOpen => 'Öffnen';

  @override
  String get todayAttentionMarkedDone => 'Als erledigt markiert';

  @override
  String get todayAttentionGotIt => 'Verstanden';

  @override
  String get todayAttentionCompleteFailed =>
      'Konnte nicht als erledigt markiert werden';

  @override
  String get homeWidgetOpen => 'Öffnen';

  @override
  String get homeWidgetLoadError => 'Konnte nicht geladen werden';

  @override
  String get homeWidgetNothingSoon => 'Nichts in Sicht';

  @override
  String get homeTodayAllDone => 'Alles erledigt';

  @override
  String get homeTodayNothing => 'Heute steht nichts an';

  @override
  String homeTodayThings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sachen',
      one: '1 Sache',
    );
    return '$_temp0';
  }

  @override
  String homeFoodCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lebensmittel',
      one: '1 Lebensmittel',
    );
    return '$_temp0';
  }

  @override
  String homeFoodCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sollten bald verbraucht werden',
      one: 'sollte bald verbraucht werden',
    );
    return '$_temp0';
  }

  @override
  String get homeFoodExpired => 'abgelaufen';

  @override
  String get homeFoodToday => 'heute';

  @override
  String get homeFoodTomorrow => 'morgen';

  @override
  String homeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get homeExpensesSpent => 'diesen Monat ausgegeben';

  @override
  String homeExpensesSpentOf(String amount) {
    return 'von $amount diesen Monat ausgegeben';
  }

  @override
  String homeExpensesLeft(String amount) {
    return '$amount übrig';
  }

  @override
  String homeExpensesOver(String amount) {
    return '$amount drüber';
  }

  @override
  String get moneyHubSpentThisMonth => 'Diesen Monat ausgegeben';

  @override
  String moneyHubOverBudget(String amount) {
    return '$amount über dem Budget';
  }

  @override
  String moneyHubBudgetDaysLeft(String amount, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'noch $days Tage',
      one: 'noch 1 Tag',
    );
    return 'Budget $amount · $_temp0';
  }

  @override
  String get moneyHubSetBudget => 'Monatsbudget festlegen';

  @override
  String get moneyHubManage => 'Verwalten';

  @override
  String get moneyHubBudgets => 'Budgets';

  @override
  String moneyHubSpentOf(String spent, String limit) {
    return '$spent von $limit';
  }

  @override
  String get moneyHubRecent => 'Zuletzt';

  @override
  String get moneyHubSeeAll => 'Alle anzeigen';

  @override
  String get moneyHubNoRecent => 'Noch keine Transaktionen.';

  @override
  String get moneyHubTools => 'Finanz-Werkzeuge';

  @override
  String get moneyHubAddExpense => 'Ausgabe hinzufügen';

  @override
  String get moneyHubLoadError =>
      'Die Ausgaben dieses Monats konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get expenseSheetTitle => 'Ausgabe erfassen';

  @override
  String get expenseSheetHowMuch => 'Wie viel?';

  @override
  String get expenseSheetWhatFor => 'Wofür?';

  @override
  String get expenseSheetPaidFrom => 'Bezahlt von';

  @override
  String get expenseSheetSave => 'Ausgabe speichern';

  @override
  String get expenseSheetMoreCategories => 'Mehr…';

  @override
  String expenseSheetSaved(String amount) {
    return '$amount gespeichert';
  }

  @override
  String get expenseSheetAmountRequired => 'Gib einen Betrag über null ein';

  @override
  String get expenseSheetNoWallet =>
      'Füge zuerst eine Geldbörse hinzu, um Ausgaben zu erfassen.';

  @override
  String homeShoppingLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'noch zu kaufen',
      one: 'noch zu kaufen',
    );
    return '$_temp0';
  }

  @override
  String homeInventoryCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gegenstände in deinem Zuhause',
      one: 'Gegenstand in deinem Zuhause',
    );
    return '$_temp0';
  }

  @override
  String get homeSubsMonth => 'pro Monat';

  @override
  String homeSubsPayments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regelmäßige Zahlungen pro Monat',
      one: '1 regelmäßige Zahlung pro Monat',
    );
    return '$_temp0';
  }

  @override
  String homeUtilitiesCaption(String meter) {
    return '$meter diesen Monat';
  }

  @override
  String homeRecipesCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rezepte, die du jetzt kochen kannst',
      one: 'Rezept, das du jetzt kochen kannst',
    );
    return '$_temp0';
  }

  @override
  String homeLowCount(int count) {
    return '$count knapp';
  }

  @override
  String get homeSuppliesStocked => 'Alles vorrätig';

  @override
  String homeWardrobeCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kleidungsstücke',
      one: 'Kleidungsstück',
    );
    return '$_temp0';
  }

  @override
  String homeRoomsCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Räume',
      one: 'Raum',
    );
    return '$_temp0';
  }

  @override
  String homePrintingCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Filamentspulen',
      one: 'Filamentspule',
    );
    return '$_temp0';
  }

  @override
  String get homeLegacyAnalytics => 'Gegenstandsanalysen';

  @override
  String get homeLegacyUtilitiesMeters => 'Zählerübersicht';

  @override
  String get homeLegacyUtilitiesTrend => 'Verbrauchstrend';

  @override
  String get homeLegacyUtilitiesCost => 'Kostenaufschlüsselung der Zähler';

  @override
  String get homeLegacyUtilitiesHealth => 'Datenqualität der Zähler';

  @override
  String get homeLegacyRecentTransactions => 'Letzte Buchungen';

  @override
  String get homeLegacyLowBalance => 'Warnungen bei niedrigem Kontostand';

  @override
  String get homeLegacyBudgetProgress => 'Budgetfortschritt';

  @override
  String get homeLegacyFoodWarnings => 'Lebensmittelwarnungen';

  @override
  String get homeLegacyRecentFood => 'Zuletzt hinzugefügte Lebensmittel';

  @override
  String get homeBlockSheetPrompt =>
      'Wie soll das auf dem Startbildschirm aussehen?';

  @override
  String get homeBlockAppIcon => 'App-Symbol';

  @override
  String get homeBlockAppIconDesc => 'Klein, öffnet nur';

  @override
  String get homeBlockSmall => 'Kleines Widget';

  @override
  String get homeBlockSmallDesc => 'Zeigt eine Zahl';

  @override
  String get homeBlockWide => 'Breites Widget';

  @override
  String get homeBlockWideDesc => 'Zeigt mehr Details';

  @override
  String get homeMoveEarlier => 'Nach vorne';

  @override
  String get homeMoveLater => 'Nach hinten';

  @override
  String get homeRemoveFromHome => 'Vom Startbildschirm entfernen';

  @override
  String homeRemovedToast(String name) {
    return '$name vom Startbildschirm entfernt';
  }

  @override
  String get homeAddTitle => 'Zum Startbildschirm hinzufügen';

  @override
  String get homeStartFromLayout => 'Mit einem Layout beginnen';

  @override
  String get homePresetIcons => 'Symbole';

  @override
  String get homePresetIconsDesc => 'Wie ein Handy';

  @override
  String get homePresetWidgets => 'Widgets';

  @override
  String get homePresetWidgetsDesc => 'Zahlen zuerst';

  @override
  String get homePresetMix => 'Mix';

  @override
  String get homePresetMixDesc => 'Von beidem etwas';

  @override
  String get homeNotOnHomeYet => 'Noch nicht auf dem Startbildschirm';

  @override
  String get homeEverythingOnHome => 'Alles ist schon auf dem Startbildschirm.';

  @override
  String homeAddedToast(String name) {
    return '$name zum Startbildschirm hinzugefügt';
  }

  @override
  String get homeAddIcon => 'Symbol';

  @override
  String get homeAddWidget => 'Widget';

  @override
  String get homeMoreWidgets => 'Weitere Widgets';

  @override
  String get homeAdd => 'Hinzufügen';

  @override
  String get homeAllGood => 'Alles gut';

  @override
  String get homeLowBalanceNone => 'Kein Konto im Minus';

  @override
  String get homeFoodWarningsNone => 'Keine Lebensmittelwarnungen';

  @override
  String get homeAnalyticsUnavailable =>
      'Berichte sind für dich nicht verfügbar';

  @override
  String get homeEditHint =>
      'Zum Verschieben ziehen. Tippe auf eine Kachel, um sie zum Symbol oder Widget zu machen.';

  @override
  String get homeTodayTitle => 'Heute';

  @override
  String get searchFieldHint => 'Artikel, Essen, Räume suchen…';

  @override
  String get searchChipApps => 'Apps';

  @override
  String get searchChipFood => 'Lebensmittel';

  @override
  String get searchOpenApp => 'App öffnen';

  @override
  String get searchIdleTitle => 'Finde alles in deinem Zuhause';

  @override
  String get searchIdleBody => 'Gib einen Namen, einen Raum oder eine App ein.';

  @override
  String searchNothingFound(String query) {
    return 'Nichts gefunden für „$query“';
  }

  @override
  String get searchNothingFoundBody =>
      'Prüfe die Schreibweise oder versuche ein anderes Wort.';

  @override
  String get searchEsc => 'Esc';
}

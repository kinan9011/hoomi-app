# Hoomi store listing (v1.0)

Copy-paste sheet for Google Play Console and App Store Connect. Every character count below was computed by script (`len()` of the text in the block). Facts were checked against the source on 2026-10-22; items marked **TODO** or **UNVERIFIED** need a human.

Package / bundle id: `com.swovo.hoomi` (`Env.appPackageName`). Version in `pubspec.yaml`: `1.0.0+1`.

> Product positioning to keep consistent everywhere: Hoomi is a **client for self-hosted Hoomi servers**. No server ships in the store build. Users connect their own server.
> **No offline / on-device wording.** The local no-account mode is deferred (parked on branch `feature/local-mode`). Do not re-add offline sentences until it ships in the submitted build.

---

## 1. Listing text

Category (Play): **Productivity** (alternative: **House & Home**). Category (App Store): primary **Productivity**, secondary **Lifestyle**. Tags on Play: pick Home inventory / Organizer style tags offered by the console.

Languages: English (default), German, Arabic (matches `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb`).

Notes on the copy:
- The App Store name and subtitle must not repeat each other's words, and keywords must not repeat words already in the name or subtitle. Keyword field has no spaces after commas.
- The Arabic copy is a draft; have a native speaker review it before submission. The Arabic name is "Hoomi: Home Inventory" in meaning; the Latin brand name is kept in the English listing. Consider using the Latin "Hoomi" in the Arabic title too for searchability (TODO decision).
- App Store limits: name 30, subtitle 30, promo text 170, keywords 100, description 4000. Play limits: title 30, short 80, full 4000.

### 1.1 English (default)

**App name (Play title + App Store name)** (21/30)

```text
Hoomi: Home Inventory
```

**Play short description** (76/80)

```text
Organize your home: items, pantry, recipes and more. Self-hosted.
```

**Play full description / App Store description** (2356/4000)

```text
Hoomi keeps your whole household in one place: what you own, where it is, what is in the pantry, what to cook and what to buy.

Hoomi is a client app for self-hosted Hoomi servers. It does not come with a server and does not require an account with us. Connect it to your own Hoomi server and your data stays under your control.

WHAT YOU CAN DO
- Inventory: track items with photos, tags, notes, values, warranty and lending. Scan barcodes and QR codes to find or add things fast.
- Locations: build a tree of rooms, shelves and boxes, with floor plans and printable QR labels.
- Pantry: food and household supplies with quantities, batches and expiry dates, plus low-stock alerts.
- Shopping: shared lists, stores, templates and trip mode for the supermarket.
- Recipes: your own recipe book, meal planner and a step-by-step cooking mode.
- Expenses and subscriptions: log spending, see reports and keep track of recurring payments and renewal dates.
- Utilities: meters, contracts and readings, with photo-to-reading text recognition on your device.
- Maintenance and calendar: recurring chores, reminders and due dates in one calendar.
- 3D printing: filament spools, materials, printers and weight history.
- Wardrobe: clothes, looks and what is lent out.
- Reports: overviews, exports and labels.

FOR HOUSEHOLDS AND TEAMS
- Several members per collection with roles and permissions, invites and share links.
- Real-time updates between devices when you are connected.
- Sign in with email and password, a passkey, or your server's Google or GitHub login, with optional two-factor authentication.
- Import from Homebox, Spoolman and MoneyLover.

PRIVACY FIRST
- Free. No ads. No in-app purchases. No tracking.
- Your inventory is stored on your device or on your own server, never on ours.
- Crash reports and usage statistics are off until you opt in.
- Delete your account and its data from inside the app.

DESIGN
A calm glass interface with light and dark themes, an accent color you choose, adjustable density, and a layout you can customize: pick your bottom-bar shortcuts and arrange your Home screen. Available in English, German and Arabic, including right-to-left layout.

Hoomi is built by an independent developer. Questions or feedback: support@swovo.de
```

**App Store subtitle** (27/30)

```text
Home inventory, your server
```

**App Store promotional text** (137/170)

```text
Know what you own and where it is. Hoomi organizes items, pantry, recipes, shopping and bills. Connect your own server.
```

**App Store keywords (comma separated, no spaces after commas)** (99/100)

```text
home inventory,pantry,recipes,shopping list,barcode,expenses,self-hosted,homebox,organizer,warranty
```

**What's new (v1.0)** (216/500)

```text
First release.
- Inventory, locations, pantry, shopping, recipes, expenses, utilities and more
- Connect your own Hoomi server
- English, German and Arabic
- Free, no ads, no tracking
```

### 1.2 German (de-DE)

**App name (Play title + App Store name)** (24/30)

```text
Hoomi: Haushaltsinventar
```

**Play short description** (79/80)

```text
Haushalt ordnen: Dinge, Vorrat, Rezepte und mehr. Selbst gehostet.
```

**Play full description / App Store description** (2568/4000)

```text
Hoomi bringt deinen ganzen Haushalt an einen Ort: was du besitzt, wo es liegt, was im Vorrat ist, was du kochen und was du einkaufen willst.

Hoomi ist eine Client-App für selbst gehostete Hoomi-Server. Es gibt keinen mitgelieferten Server und kein Konto bei uns. Verbinde die App mit deinem eigenen Hoomi-Server, und deine Daten bleiben bei dir.

DAS KANNST DU TUN
- Inventar: Gegenstände mit Fotos, Tags, Notizen, Werten, Garantie und Verleih verwalten. Barcodes und QR-Codes scannen, um Dinge schnell zu finden oder anzulegen.
- Orte: Räume, Regale und Kisten als Baum, mit Grundrissen und druckbaren QR-Etiketten.
- Vorrat: Lebensmittel und Haushaltsbedarf mit Mengen, Chargen und Ablaufdaten sowie Warnungen bei niedrigem Bestand.
- Einkauf: gemeinsame Listen, Geschäfte, Vorlagen und ein Einkaufsmodus für den Supermarkt.
- Rezepte: dein eigenes Kochbuch, Essensplaner und ein Schritt-für-Schritt-Kochmodus.
- Ausgaben und Abos: Ausgaben erfassen, Berichte ansehen und wiederkehrende Zahlungen samt Verlängerungsdaten im Blick behalten.
- Verbrauch: Zähler, Verträge und Ablesungen, mit Texterkennung vom Foto direkt auf dem Gerät.
- Wartung und Kalender: wiederkehrende Aufgaben, Erinnerungen und Fristen in einem Kalender.
- 3D-Druck: Filamentspulen, Materialien, Drucker und Gewichtsverlauf.
- Kleiderschrank: Kleidung, Outfits und Verliehenes.
- Berichte: Übersichten, Exporte und Etiketten.

FÜR HAUSHALTE UND TEAMS
- Mehrere Mitglieder pro Sammlung mit Rollen und Rechten, Einladungen und Freigabelinks.
- Echtzeit-Updates zwischen Geräten bei bestehender Verbindung.
- Anmeldung mit E-Mail und Passwort, Passkey oder dem Google- oder GitHub-Login deines Servers, optional mit Zwei-Faktor-Authentifizierung.
- Import aus Homebox, Spoolman und MoneyLover.

DATENSCHUTZ ZUERST
- Kostenlos. Keine Werbung. Keine In-App-Käufe. Kein Tracking.
- Dein Inventar liegt auf deinem Gerät oder deinem eigenen Server, nie auf unserem.
- Absturzberichte und Nutzungsstatistiken sind aus, bis du zustimmst.
- Konto und Daten lassen sich direkt in der App löschen.

DESIGN
Eine ruhige Glas-Oberfläche mit hellem und dunklem Design, frei wählbarer Akzentfarbe, einstellbarer Dichte und anpassbarem Layout: wähle deine Verknüpfungen in der unteren Leiste und ordne deinen Startbildschirm. Verfügbar auf Deutsch, Englisch und Arabisch, einschließlich Rechts-nach-links-Layout.

Hoomi wird von einem unabhängigen Entwickler gebaut. Fragen oder Feedback: support@swovo.de
```

**App Store subtitle** (26/30)

```text
Inventar auf deinem Server
```

**App Store promotional text** (141/170)

```text
Wissen, was du besitzt und wo es liegt. Hoomi ordnet Dinge, Vorrat, Rezepte, Einkauf und Rechnungen. Mit eigenem Server.
```

**App Store keywords (comma separated, no spaces after commas)** (94/100)

```text
Inventar,Haushalt,Vorrat,Rezepte,Einkaufsliste,Barcode,Ausgaben,Selbst hosten,Homebox,Garantie
```

**What's new (v1.0)** (230/500)

```text
Erste Version.
- Inventar, Orte, Vorrat, Einkauf, Rezepte, Ausgaben, Verbrauch und mehr
- Mit deinem eigenen Hoomi-Server nutzbar
- Deutsch, Englisch und Arabisch
- Kostenlos, ohne Werbung, ohne Tracking
```

### 1.3 Arabic (ar)

**App name (Play title + App Store name)** (16/30)

```text
هومي: جرد المنزل
```

**Play short description** (68/80)

```text
نظّم منزلك: الأغراض والمؤونة والوصفات وأكثر. دون اتصال أو على خادمك.
```

**Play full description / App Store description** (2026/4000)

```text
يجمع هومي منزلك كله في مكان واحد: ما تملكه، وأين يوجد، وما في المؤونة، وماذا تطبخ، وماذا تشتري.

هومي تطبيق عميل لخوادم هومي المستضافة ذاتيًا. لا يأتي مع خادم ولا يحتاج إلى حساب لدينا. اربط التطبيق بخادم هومي الخاص بك وستبقى بياناتك تحت سيطرتك. ويمكنك أيضًا استخدام هومي دون اتصال على جهازك ثم نقل بياناتك إلى خادم لاحقًا.

ماذا يمكنك أن تفعل
- الجرد: تتبّع الأغراض مع الصور والوسوم والملاحظات والقيم والضمان والإعارة. امسح الباركود ورموز QR للعثور على الأغراض أو إضافتها بسرعة.
- الأماكن: شجرة من الغرف والرفوف والصناديق مع مخططات الطوابق وملصقات QR قابلة للطباعة.
- المؤونة: الطعام والمستلزمات المنزلية مع الكميات والدفعات وتواريخ الانتهاء وتنبيهات انخفاض المخزون.
- التسوق: قوائم مشتركة ومتاجر وقوالب ووضع الرحلة للسوبرماركت.
- الوصفات: كتاب وصفاتك الخاص ومخطط للوجبات ووضع طبخ خطوة بخطوة.
- المصاريف والاشتراكات: سجّل إنفاقك وشاهد التقارير وتابع المدفوعات المتكررة ومواعيد التجديد.
- المرافق: العدادات والعقود والقراءات مع التعرّف على النص من الصورة على جهازك.
- الصيانة والتقويم: مهام متكررة وتذكيرات ومواعيد استحقاق في تقويم واحد.
- الطباعة ثلاثية الأبعاد: بكرات الخيوط والمواد والطابعات وسجل الأوزان.
- خزانة الملابس: الملابس والإطلالات وما تمت إعارته.
- التقارير: نظرات عامة وتصدير وملصقات.

للعائلات والفرق
- عدة أعضاء في كل مجموعة مع أدوار وصلاحيات ودعوات وروابط مشاركة.
- تحديثات فورية بين الأجهزة عند الاتصال.
- تسجيل الدخول بالبريد وكلمة المرور أو مفتاح المرور أو بحساب Google أو GitHub الذي يوفره خادمك، مع مصادقة ثنائية اختيارية.
- استيراد من Homebox وSpoolman وMoneyLover.

الخصوصية أولًا
- مجاني. بلا إعلانات. بلا مشتريات داخل التطبيق. بلا تتبّع.
- يُحفظ جردك على جهازك أو على خادمك الخاص، وليس على خادمنا أبدًا.
- تقارير الأعطال والإحصاءات متوقفة حتى توافق عليها.
- احذف حسابك وبياناتك من داخل التطبيق.

التصميم
واجهة زجاجية هادئة بسمة فاتحة وداكنة، ولون مميّز تختاره، وكثافة قابلة للضبط، وتخطيط يمكنك تخصيصه: اختر اختصارات الشريط السفلي ورتّب شاشتك الرئيسية. متوفر بالعربية والإنجليزية والألمانية مع دعم كامل لاتجاه الكتابة من اليمين إلى اليسار.

يطوّر هومي مطوّر مستقل. للأسئلة والملاحظات: support@swovo.de
```

**App Store subtitle** (19/30)

```text
جرد منزلك على خادمك
```

**App Store promotional text** (116/170)

```text
اعرف ما تملكه وأين يوجد. يرتب هومي الأغراض والمؤونة والوصفات والمشتريات والفواتير. يعمل دون اتصال أو مع خادمك الخاص.
```

**App Store keywords (comma separated, no spaces after commas)** (70/100)

```text
جرد,منزل,مؤونة,وصفات,قائمة تسوق,باركود,مصاريف,استضافة ذاتية,ضمان,تنظيم
```

**What's new (v1.0)** (199/500)

```text
الإصدار الأول.
- الجرد والأماكن والمؤونة والتسوق والوصفات والمصاريف والمرافق وأكثر
- يعمل دون اتصال على جهازك أو مع خادم هومي الخاص بك
- العربية والإنجليزية والألمانية
- مجاني، بلا إعلانات، بلا تتبّع
```

---

## 2. URLs

| Field | Value | Source / status |
|---|---|---|
| Privacy policy | `https://hoomi.swovo.de/privacy` | `Env.privacyPolicyUrl`. **TODO** confirm the page is live and covers: self-hosted data, opt-in crash reports/analytics, FCM token, account deletion. Required by both stores. |
| Terms of service | `https://hoomi.swovo.de/terms` | `Env.termsOfServiceUrl`. **TODO** confirm live. |
| Marketing / website URL | `https://hoomi.swovo.de` | `Env.websiteUrl`. **TODO** confirm live. |
| Support URL (App Store, required) | `https://hoomi.swovo.de` (or a `/support` page) | **TODO** a dedicated support page is better; Apple wants a page with contact info, not only a mailbox. |
| Support email (Play, required) | `support@swovo.de` | `Env.supportEmail` default (build override `--dart-define=SUPPORT_EMAIL=...`). **TODO** confirm the mailbox exists. |
| Account deletion URL (Play, web) | **TODO** e.g. `https://hoomi.swovo.de/delete-account` | Play requires a public web page explaining how to delete the account and what data is removed, even though in-app deletion exists. Page must name the app/developer and the steps (below). |
| App Store URL (iOS) | `https://apps.apple.com/app/hoomi/id000000000` | `Env.appStoreUrlIos`. **TODO** real id via `--dart-define=APP_STORE_ID_IOS=id...` after the App Store Connect record exists. |
| Play Store URL | `https://play.google.com/store/apps/details?id=com.swovo.hoomi` | `Env.appStoreUrlAndroid` |
| Universal links / passkeys domain | `hoomi-backend.kinan.me` (`APP_LINK_HOST` in `configs/env.props`) | Android manifest host and iOS `applinks:`/`webcredentials:` entitlements both read `APP_LINK_HOST` (Gradle / `pod install`). **TODO** host `apple-app-site-association` (needs the Team ID) and Android `assetlinks.json` (see `android/ASSETLINKS_TEMPLATE.json`, includes `get_login_creds` for passkeys) on that host. |
| Donation links ("Support the developer") | **TODO** Buy Me a Coffee and PayPal URLs | Placeholders in the planned `lib/core/support_links.dart` (plan Part 5). Not on any store form. |

Text for the web account-deletion page (copy to the site):

```text
Delete your Hoomi account

In the app: open Profile, then Security, then "Delete account". Enter your account email to confirm. If your server asks, confirm with your password or a second factor. The account is deleted on the server you are connected to.

Hoomi is a client for self-hosted servers, so your inventory data is stored on your own Hoomi server. Deleting the account removes it from that server according to the server's configuration. If you run the server yourself you also control the database and backups. Uninstalling the app removes everything stored on the device.

Crash reports and usage statistics are only sent if you opted in; they do not contain an account identifier you can use to request deletion. Questions: support@swovo.de
```

---

## 3. Category, audience, ads

| Question | Answer |
|---|---|
| Category (Play) | Productivity (alt. House & Home) |
| Category (App Store) | Productivity, secondary Lifestyle |
| Price | Free |
| Contains ads (Play) | **No** |
| In-app purchases | **None** (`Env.paymentsEnabled = false`; the `in_app_purchase` package is present but no product is offered or fetched) |
| Target audience (Play) | **18 and over** only. Not designed for children. Do not select any under-18 age band. |
| Made for Kids / Kids category (Apple) | No |
| Families Policy (Play) | Not applicable (adult audience) |
| News app / COVID / health / financial-services declarations (Play) | None apply. The expense tracker is a personal log, not a financial service: answer "No" to the financial features declaration, and no loan or banking features exist. |
| Government app | No |
| Advertising ID declaration (Play) | **App does not use the advertising ID.** `AD_ID` and the `ACCESS_ADSERVICES_*` permissions are removed with `tools:node="remove"` in `android/app/src/main/AndroidManifest.xml`. |
| IDFA / App Tracking Transparency (Apple) | **Not used.** No `NSUserTrackingUsageDescription`; `NSPrivacyTracking` is `false` in `ios/Runner/PrivacyInfo.xcprivacy`. Answer "No" to "Does this app use the Advertising Identifier (IDFA)?". |

### Content rating (IARC questionnaire, Play; same answers for the Apple age rating)

| Question | Answer |
|---|---|
| Violence (any kind) | No |
| Sexual content / nudity | No |
| Profanity / crude humor | No |
| Controlled substances (drugs, alcohol, tobacco) | No (the app does not depict or sell them) |
| Gambling / simulated gambling / contests | No |
| Horror / fear | No |
| User-generated content shared with other users | The user's own data is shared only with members of their own collection on a server they choose. There is no public feed, no public profiles, no chat. Answer **No** to "users can interact or exchange content with each other publicly". If the form asks about "shares user-generated content", answer **Yes, limited to invited household members** only if the question cannot be answered No; expect rating Everyone / 4+ either way. |
| Shares the user's location with other users | No (location is only attached to a user's own expense entries) |
| Allows purchases of digital goods | No |
| Unrestricted web access | No in-app browser. External links open in the system browser. |
| Expected result | Everyone (IARC) / PEGI 3 / USK 0. Apple age rating: 4+ (set the "Frequent/Intense" rows to None; "Unrestricted Web Access" None). |

---

## 4. Google Play: Data safety

Basis (verified in source):
- Inventory and account data go from the app to **the server the user configured** (`DEFAULT_BASE_URL` default `https://hoomi-backend.kinan.me` is the developer's own instance used only if the user picks it; self-hosted users enter their own URL). The developer does not receive data from users of self-hosted servers.
- Crash reports (Sentry) are **opt-in**: `PrivacyConsent.crashReporting` defaults to `false`; `beforeSend` drops all events until the user opts in (`lib/main.dart`, `lib/core/privacy/privacy_consent.dart`).
- Analytics (Firebase Analytics) is **off by default** at build level (`Env.enableAnalytics`, `ENABLE_ANALYTICS` default `false`) and also needs user opt-in.
- Push uses Firebase Cloud Messaging (`Env.enablePush`, default `true`).
- The Hoomi API is HTTPS-only (enforced in code, default host cleartext-blocked in `network_security_config.xml`). Cleartext is allowed only for the "Import data" screens that read a Homebox/Spoolman server on the LAN, with a warning before credentials are sent.

Judgment call (decide before submitting): Google counts data as "collected" when the app transmits it off the device, including to a server the user chose. The conservative answer below declares it as collected (this also matches the iOS `PrivacyInfo.xcprivacy`, which already declares these types as collected and linked). Keep Play and Apple answers identical.

Top-level questions:

| Question | Answer |
|---|---|
| Does your app collect or share any of the required user data types? | Yes |
| Is all of the user data collected by your app encrypted in transit? | **Yes** (Hoomi API is https-only; see basis above) |
| Do you provide a way for users to request that their data be deleted? | **Yes**: in-app (Profile > Security > Delete account, `lib/features/profile/ui/widgets/security_danger_zone.dart`) plus the web URL from section 2 (**TODO**) |
| Committed to the Play Families Policy | No (not for children) |
| Independent security review (optional) | No |

Per data type (all "Shared: No"; "Processed ephemerally": No):

| Data type (Play category) | Collected | Optional or required | Purpose | Deletable by user | Notes |
|---|---|---|---|---|---|
| Personal info > Name | Yes | Required for an account on a server | App functionality, Account management | Yes (account deletion) | Stored on the user's server |
| Personal info > Email address | Yes | Required for an account on a server | App functionality, Account management | Yes | Login identifier |
| Personal info > User IDs | Yes | Required for an account | App functionality, Account management | Yes | Server-side account id |
| Financial info > Other financial info (or Purchase history, whichever the console offers for "expenses") | Yes | Optional | App functionality | Yes | Expense and subscription entries the user types in. No payment card data, no bank connection, no purchases processed. |
| Location > Precise location | Yes | **Optional** (runtime permission, only when tagging an expense) | App functionality | Yes (delete the entry) | `ACCESS_FINE_LOCATION`/`ACCESS_COARSE_LOCATION`; used in `lib/features/expenses/data/location_service.dart` |
| Photos and videos > Photos | Yes | **Optional** | App functionality | Yes | Item, recipe, receipt, meter photos uploaded to the user's server. OCR of meter photos runs on the device (ML Kit text recognition). |
| App activity > Other user-generated content | Yes | Required for core function | App functionality | Yes | Items, notes, recipes, lists, etc. |
| Device or other IDs > Device or other IDs | Yes | Optional (push notifications) | App functionality | Yes (sign out / disable push) | FCM registration token sent to the user's server |
| App info and performance > Crash logs | Yes | **Optional, opt-in, off by default** | Analytics (diagnostics) | No (anonymous) | Sentry; `Env.enableCrashReporting` build switch plus user consent |
| App info and performance > Diagnostics | Yes | **Optional, opt-in** | Analytics | No | Sentry performance traces (sample rate 0.2 in `prod`) |
| App activity > App interactions | **Only if the release build sets `ENABLE_ANALYTICS=true`**; otherwise declare **No** | Optional, opt-in | Analytics | No | Firebase Analytics. Default build: not collected. |

Not collected: contacts, SMS, call logs, calendar events from the device, health, audio, files and docs from the device, web browsing history, advertising ID. (The in-app calendar shows data from the user's own server; it does not read the device calendar. Source: no calendar plugin in `pubspec.yaml`.)

Data sharing: **none**. Firebase and Sentry act as service providers processing on the developer's behalf and do not need to be declared as "sharing" under Google's service-provider exemption.

---

## 5. Apple: App Privacy ("nutrition labels") and privacy manifest

Source: `ios/Runner/PrivacyInfo.xcprivacy` already declares `NSPrivacyTracking = false`, no tracking domains, and these collected types, all **linked to the user, not used for tracking, purpose App Functionality**: Email Address, Name, Photos or Videos, Precise Location, Other Financial Info, Device ID, plus Crash Data and Product Interaction (see the file for their purposes; they are the opt-in items). Enter the same in App Store Connect.

| Apple data type | Collected | Linked to identity | Used for tracking | Purpose |
|---|---|---|---|---|
| Contact Info > Email Address | Yes | Yes | No | App Functionality |
| Contact Info > Name | Yes | Yes | No | App Functionality |
| User Content > Photos or Videos | Yes | Yes | No | App Functionality |
| User Content > Other User Content (items, notes, recipes) | Yes | Yes | No | App Functionality (add to the manifest if you want the label complete; **TODO** decide) |
| Location > Precise Location | Yes (optional) | Yes | No | App Functionality |
| Financial Info > Other Financial Info (expense entries) | Yes (optional) | Yes | No | App Functionality |
| Identifiers > Device ID (push token) | Yes (optional) | Yes | No | App Functionality |
| Diagnostics > Crash Data | Yes (opt-in) | No in practice (**TODO** verify the manifest says "Linked" and the label matches) | No | Analytics / App Functionality |
| Usage Data > Product Interaction | Only if built with `ENABLE_ANALYTICS=true` | No | No | Analytics |

Required-reason APIs declared in the manifest: UserDefaults, File Timestamp, System Boot Time, Disk Space. **TODO** re-run the Xcode privacy report (Product > Archive > Generate Privacy Report) on the real archive, because plugins (Sentry, Firebase, ML Kit, mobile_scanner) ship their own manifests.

"Data used to track you": **None.** "Data not collected": Health, Browsing History, Search History (server-side search is the user's own data), Purchases, Contacts, Audio, Sensitive Info, Advertising Data.

Export compliance: `ITSAppUsesNonExemptEncryption = false` is already set in `ios/Runner/Info.plist`. The app uses only standard HTTPS/TLS and OS crypto, so it is exempt: answer "Yes, uses encryption" only if asked in the questionnaire, then "exempt: standard encryption in the OS / HTTPS". No ERN or annual report needed. Google Play has no equivalent form.

---

## 6. Permissions: what each is for

Sources: `android/app/src/main/AndroidManifest.xml`, `ios/Runner/Info.plist`.

| Permission | Platform | Why (store justification text) | Requested when |
|---|---|---|---|
| `INTERNET` | Android | Talk to the user's Hoomi server. | always |
| `CAMERA` / `NSCameraUsageDescription` | both | Scan barcodes and QR codes (mobile_scanner) and take photos of items, receipts, recipes and meter readings. Plist text: "Hoomi uses your camera to scan barcodes and QR codes and to take photos of items, receipts, recipes and meter readings." | first time the user opens the scanner or camera |
| `NSPhotoLibraryUsageDescription` | iOS | "Hoomi lets you choose photos from your library to attach to items, recipes and receipts." Android uses the system photo picker (no storage permission needed). | when the user picks an image |
| `NSPhotoLibraryAddUsageDescription` | iOS | "Hoomi saves QR label images and other images you export to your photo library." | when the user exports an image |
| `WRITE_EXTERNAL_STORAGE` (`maxSdkVersion=29`) | Android | Save exported label images/PDFs on Android 9 and 10 only. | only on API 29 and lower |
| `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION` / `NSLocationWhenInUseUsageDescription` | both | Optional: tag an expense with the place it was made. Foreground only; no background location. Plist text: "Hoomi uses your location to tag transactions with the place you made them." | only when the user taps the location button on an expense |
| `USE_BIOMETRIC` / `NSFaceIDUsageDescription` | both | Optional device authentication (fingerprint/Face ID/PIN, `local_auth`) in front of sensitive settings. Plist text: "Authenticate to access admin settings". The result never leaves the device. | when the user opens admin settings |
| Notifications (iOS permission prompt; Android 13+ `POST_NOTIFICATIONS`) | both | Reminders for expiring food, maintenance, subscription renewals and server notifications; Workmanager + local notifications, plus FCM push. | **UNVERIFIED**: `POST_NOTIFICATIONS` is not in the app manifest above; it is probably merged in by `flutter_local_notifications`. Check the merged manifest of the release AAB (`build/app/intermediates/merged_manifests`) before filling the form. |
| `NSLocalNetworkUsageDescription` | iOS | "Hoomi connects to a Homebox or Spoolman server on your network when you import your data." | only on the Import screens |
| Background modes `fetch`, `remote-notification` | iOS | Refresh reminders and receive push. | background |

Not requested (say so if asked): contacts, microphone, calendar, SMS, call log, background location, advertising ID, Bluetooth, NFC, "all files access".

---

## 7. App access and review notes

### Play Console: App access

Choose **"All or some functionality is restricted"** and give:

```text
Hoomi is a client for self-hosted Hoomi servers. The store build does not include a server. Sign-in needs a Hoomi server.

Demo server (reviewers):
  Server URL: TODO https://demo.hoomi.swovo.de
  Email:      TODO review@swovo.de
  Password:   TODO (rotate after review)
After the intro, on the sign-in screen the server field is open (**TODO** match the exact label of the final login screen): enter the URL above, then sign in with email and password. Google and GitHub sign-in are disabled on the demo server. The demo collection is pre-filled with items, pantry, recipes and shopping lists. Two-factor authentication is not enabled on the demo account.

```


### App Store Connect: Review notes (paste in "Notes") and Sign-in required = Yes

```text
Hoomi is a client app for self-hosted Hoomi servers (a home inventory tool people run on their own hardware). The app does not ship with a server and we do not run user accounts for the public. Users connect to their own server.

DEMO ACCESS
Server URL: TODO https://demo.hoomi.swovo.de
Email: TODO review@swovo.de
Password: TODO
Choose the connect-your-own-server option on the first screen (**TODO** exact label), enter the URL, and sign in with email and password. Social sign-in (Google/GitHub) is turned off on this server. Two-factor authentication is not enabled on the demo account.

SIGN IN WITH APPLE
Hoomi does not offer Sign in with Apple because it does not use third-party social login as its primary sign-in. Accounts are created on the user's own server with email and password; "Sign in with Google/GitHub" only appears when the operator of that server has configured their own identity provider, so it is an enterprise-style single sign-on to the server the user controls (this is the guideline 4.8 carve-out for apps that use their own account system or an organization's own sign-in; **TODO** confirm wording against the current guideline text). Passkeys and email+password are always available. The demo server has social login off.

ACCOUNT DELETION (5.1.1(v))
Profile > Security > Delete account. The user types their email to confirm; the account is deleted on the server.

CAMERA / PHOTOS / LOCATION
Camera: barcode and QR scanning, photos of items/receipts. Photos: attach images to items. Location: optional, tags an expense with where it was made. Local network: only when importing from a Homebox/Spoolman server on the LAN.

NO PAYMENTS
The app is free, has no ads, no subscriptions and no in-app purchases. (Payments code exists but is disabled with a build constant.)

SUPPORT THE DEVELOPER PAGE (3.2.1 / 3.1.1)
Settings > Support has a page with voluntary donation links to the developer (Buy Me a Coffee, PayPal). They open in the external browser. They unlock nothing, are not tied to any feature, content or account, and nothing is sold in the app. If review considers this a problem for the iOS build, we will hide the page on iOS in the next build; please tell us instead of rejecting.

AI CONTENT
Optional wardrobe suggestions (generated by the user's server, **UNVERIFIED** where exactly) have a "Report this suggestion" action that opens an email to support@swovo.de.

Contact: support@swovo.de
```

### Play Console: notes for the policy team (Payments / "App content" free-text where offered)

```text
Hoomi is free with no ads and no in-app purchases. A "Support the developer" screen lists voluntary donation links to the developer (Buy Me a Coffee, PayPal) that open in the external browser. Donations are not required for any feature, content or access, grant nothing in the app, and no digital goods or services are sold. We do not use Google Play Billing because nothing is sold. The app does not collect payment details.
```

Risk notes (read before submitting):
- Apple's rules (3.2.1 and 3.1.1) are strict about money flows inside apps; a link-out to PayPal/Buy Me a Coffee for a **developer tip** can be read as an external payment path for digital goods or a tip and be rejected. (Check the current text of the guidelines; this reading is a risk assessment, not a verified quote.) Google Play is more tolerant of voluntary external donation links to the developer when nothing is unlocked. **Recommendation:** hide the Support page on iOS from the first submission (platform check around the route and the More-menu row, and skip the 30-day nudge on iOS), and keep it on Android. Add it back on iOS only if Apple accepts it.
- If the "Support the developer" page is on in the Play build, keep the page wording free of benefits ("unlock", "premium", "remove ads").
- The `in_app_purchase` dependency and `Env.paymentsEnabled = false` mean no billing flow is reachable; consider whether to also leave the Play Billing declaration unselected.

---

## 8. Features list (for "What the app does" questions)

Modules in `lib/core/routing/generated/manifest.yaml` (primary roots): dashboard/Home, items (with lending), locations (floor plans, QR labels), tags, trash, pantry (food + supplies), shopping, recipes (meal plan, cook mode), 3D printing (spools, printers, materials), utilities (meters, contracts, readings), subscription tracker, expenses, maintenance, templates, calendar, reports, wardrobe, profile/security, settings (members, roles, invites, shares, API keys, imports, notifications, appearance), search and scanner.

Sign-in methods (from `lib/features/auth`, `lib/core/auth/passkeys.dart`): email + password (login, register, forgot password), passkeys (only on platforms where `passkeysSupportedPlatform`), server-configured Google/GitHub OIDC (providers come from the server's `/status`; the button list is empty if the server offers none), second-factor screen (`two_factor_screen.dart`), device authentication gate for admin settings (`local_auth`; this is not a full app-lock). Languages: English, German, Arabic (RTL).

SDKs to list where asked (pubspec.yaml): Sentry (`sentry_flutter` ^9, opt-in crash reports), Firebase Core/Analytics/Messaging (analytics off by default, FCM push), Google ML Kit text recognition (`google_mlkit_text_recognition`, on-device OCR for meter photos), `mobile_scanner` (barcodes), `geolocator`, `local_auth`, `passkeys`, `workmanager`, `flutter_local_notifications`, `image_picker`, `printing`/`pdf`, `in_app_purchase` (inactive).

---

## 9. Screenshot shot list

Use the demo server data. Same order on every device class. Caption text can be added in the EN/DE/AR versions (capture the Arabic set in RTL).

| # | Screen | What to show | Caption (EN) |
|---|---|---|---|
| 1 | Home | Customized Home blocks, glass theme | Your whole household at a glance |
| 2 | Items list + detail | Photos, tags, value, warranty | Know what you own |
| 3 | Locations | Tree of rooms/shelves, QR label | Know where it is |
| 4 | Scanner | Barcode scan in progress | Scan to find or add |
| 5 | Pantry | Expiry dates, low-stock badges | Stop wasting food |
| 6 | Shopping | List in trip mode | Shop together |
| 7 | Recipes | Recipe detail + meal plan | Plan what to cook |
| 8 | Expenses / subscriptions | Chart plus renewals | Keep an eye on costs |
| 9 | Server connect | Login screen with the server field open | Your server, your data |
| 10 | Dark theme + accent color | Appearance screen | Make it yours |

Device classes and required sizes (check the current console requirements before capturing):

| Store | Device class | Capture size | Min / max count |
|---|---|---|---|
| Play | Phone | 1080 x 1920 up to 1440 x 3200 (9:16 to 9:20), PNG/JPEG | 2 to 8 (use 8) |
| Play | 7-inch tablet | 1200 x 1920 | optional |
| Play | 10-inch tablet | 1600 x 2560 | optional, recommended since the adaptive layout (rail/sidebar) is a feature |
| Play | Feature graphic | 1024 x 500 | required |
| Play | App icon | 512 x 512 | required |
| App Store | iPhone 6.9" (iPhone 16/17 Pro Max) | 1320 x 2868 | 1 to 10, required |
| App Store | iPhone 6.5" | 1284 x 2778 or 1242 x 2688 | required only if 6.9" not supplied |
| App Store | iPad 13" (iPad Pro M4/M5) | 2064 x 2752 | **required if the app runs on iPad**; either supply iPad shots or restrict the target to iPhone only (decision TODO in checklist) |
| App Store | App icon | 1024 x 1024 (no alpha) | required |
| App Store | App preview video | optional | 15 to 30 s |

---

## 10. v1.0 What's new

Use the "What's new (v1.0)" blocks in section 1 (EN, DE, AR). For Apple, the first version has no "What's New" field; use it for Play release notes.

---

## 11. Open items (user-owned) checklist

From `store-readiness-2026-10-22` memory plus this document. Tick before submitting.

Signing, build, platform
- [ ] Android upload keystore created, secrets added to CI (release build fails without a keystore by design).
- [ ] Real `google-services.json` and `GoogleService-Info.plist` (a missing plist can crash iOS natively because `Env.enablePush` defaults to true; alternatively build with `ENABLE_PUSH=false`).
- [ ] Mac: `pod install`, Xcode 26 `flutter build ipa`, Team ID filled into the AASA file.
- [ ] Host `apple-app-site-association` and `assetlinks.json` on `hoomi.swovo.de` (universal links, passkeys on iOS).
- [ ] Real `APP_STORE_ID_IOS` and `PINNED_CERT_SHA256` passed via `--dart-define` for release (the pin placeholder means pinning is skipped; remember to rotate on certificate renewal).
- [ ] Decide `ENABLE_ANALYTICS` for the store build (default false); keep Data safety / App Privacy consistent with it.
- [ ] Real-device tests: `mobile_scanner` 7.x (Apple Vision on iOS) and the iOS OIDC return via SFSafariViewController.
- [ ] iPad screenshots, or restrict to iPhone only.

Web and accounts
- [ ] Privacy policy, terms, support page and marketing site live on `hoomi.swovo.de` (see section 2).
- [ ] Web account-deletion page published (Play requirement) and its URL entered.
- [ ] `support@swovo.de` mailbox working.
- [ ] Demo server up over valid HTTPS with Google/GitHub off, demo account and password in both consoles.

Store forms
- [ ] Play: Data safety, content rating, target audience (18+), ads = No, app access, news/health/financial declarations, privacy URL.
- [ ] Apple: App Privacy answers, age rating, export compliance, review notes, sign-in info, App Store Connect record, categories.
- [ ] Translations of the listing reviewed by native speakers (DE, especially AR).
- [x] Offline/local-mode wording removed (local mode is not in the build).
- [ ] Donation links (Buy Me a Coffee, PayPal) filled in; decide whether to hide the Support page on iOS (recommended for the first submission).

---

## 12. Facts I could not verify from source

- That the privacy, terms, website, support and deletion pages exist online (only the URLs in `Env` were checked).
- Whether `POST_NOTIFICATIONS` ends up in the merged release manifest (not declared in the app manifest).
- The local no-account mode and the Support page do not exist in the code yet at the time of writing (plan Parts 3 and 5); their text here follows the plan.
- The store ids and the demo server address.
- Whether Firebase Analytics is compiled in as enabled for the release build (`ENABLE_ANALYTICS` is a build flag).
- The "biometric unlock" mentioned in the brief: the code only has `BiometricGate`, which guards admin settings, so the copy says "device authentication in front of sensitive settings" and not "app lock".
- Native-speaker quality of the German and Arabic drafts.

# Redesign Baseline (2026-10-19, commit b9fcf449)

Recorded before any redesign code change. Later waves must not exceed these.

## Analyze

`flutter analyze`: **155 issues, all `info`** (0 errors, 0 warnings).

**Pass rule for later waves:** 0 errors, 0 warnings; and for each (rule, non-generated file) pair the info count is ≤ the list below (ignore line/col — edits shift them). Infos inside generated `*.g.dart` / `*.freezed.dart` are always allowed (new models add `use_null_aware_elements` there). Per-rule baseline (100 of the 155 sit in `*.g.dart`: all 99 use_null_aware_elements + 1 unnecessary_null_in_if_null_operators): use_null_aware_elements 99, deprecated_member_use 26 (`lib/main.dart`), avoid_print 14, use_super_parameters 9, unintended_html_in_doc_comment 2, unnecessary_underscores 2, library_private_types_in_public_api 1, unnecessary_import 1, unnecessary_null_in_if_null_operators 1.

```
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/auth/models/auth_models.g.dart:22:7 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/auth/models/auth_models.g.dart:124:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/expenses/models/expenses_models.g.dart:1584:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/expenses/models/expenses_models.g.dart:1586:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/food/models/food_models.g.dart:76:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/food/models/food_models.g.dart:82:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/food/models/food_models.g.dart:195:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/food/models/food_models.g.dart:237:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/food/models/food_models.g.dart:238:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/food/models/food_models.g.dart:239:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/food/models/food_models.g.dart:240:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/food/models/food_models.g.dart:241:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:421:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:431:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:484:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:485:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:492:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:494:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:496:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:507:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:510:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:513:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:515:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:517:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:526:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:541:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:542:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:619:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:621:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:630:24 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:724:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:726:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:729:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:748:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:750:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:753:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:774:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:775:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:776:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:839:7 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:973:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/items/models/item_models.g.dart:1105:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:556:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:558:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:597:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:598:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:616:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:617:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:618:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:619:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:620:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:621:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:623:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:624:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:954:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/printing/models/printing_models.g.dart:955:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/settings/models/settings_models.g.dart:23:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/settings/models/settings_models.g.dart:24:3 • use_null_aware_elements
info • Unnecessary use of '??' with 'null' • lib/features/settings/models/settings_models.g.dart:49:40 • unnecessary_null_in_if_null_operators
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/shopping/models/shopping_models.g.dart:186:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/shopping/models/shopping_models.g.dart:187:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/shopping/models/shopping_models.g.dart:208:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/shopping/models/shopping_models.g.dart:209:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:103:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:104:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:105:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:106:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:107:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:108:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:109:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:110:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:111:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:112:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:113:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:114:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:115:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:117:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:119:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:120:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:121:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:123:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:124:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:126:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:127:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:128:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:129:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/subscription_tracker/models/subscription_tracker_models.g.dart:214:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/supplies/models/supplies_models.g.dart:77:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/supplies/models/supplies_models.g.dart:82:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/supplies/models/supplies_models.g.dart:178:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_ai_models.g.dart:78:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_ai_models.g.dart:386:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_ai_models.g.dart:387:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_ai_models.g.dart:388:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_core_models.g.dart:254:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_planning_models.g.dart:103:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_planning_models.g.dart:511:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_planning_models.g.dart:512:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_planning_models.g.dart:514:3 • use_null_aware_elements
info • Use the null-aware marker '?' rather than a null check via an 'if' • lib/features/wardrobe/models/wardrobe_secondary_models.g.dart:690:3 • use_null_aware_elements
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:169:45 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:172:40 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:175:40 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:178:44 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:181:44 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:184:44 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:188:45 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:191:43 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:195:47 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:198:43 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:201:45 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:204:44 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:208:49 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:229:43 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:232:38 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:235:38 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:238:42 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:241:42 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:244:42 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:248:43 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:251:41 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:255:45 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:258:41 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:261:43 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:264:42 • deprecated_member_use
info • 'overrideWithProvider' is deprecated and shouldn't be used. Will be removed in 3.0.0. Use overrideWith instead • lib/main.dart:268:47 • deprecated_member_use
info • The import of 'package:hoomi_app/core/api/server_config_provider.dart' is unnecessary because all of the used elements are also provided by the import of 'package:hoomi_app/core/api/server_config_provider.dart' • test/app_smoke_test.dart:28:8 • unnecessary_import
info • Parameter 'prefs' could be a super parameter • test/app_smoke_test.dart:42:3 • use_super_parameters
info • Angle brackets will be interpreted as HTML • test/core/network/connectivity_service_test.dart:9:43 • unintended_html_in_doc_comment
info • Angle brackets will be interpreted as HTML • test/core/network/connectivity_service_test.dart:14:31 • unintended_html_in_doc_comment
info • Parameter 'repository' could be a super parameter • test/features/printing/data/printing_spool_event_listener_test.dart:38:3 • use_super_parameters
info • Parameter 'repository' could be a super parameter • test/features/printing/data/printing_spool_event_listener_test.dart:49:3 • use_super_parameters
info • Parameter 'repository' could be a super parameter • test/features/printing/data/printing_spool_event_listener_test.dart:60:3 • use_super_parameters
info • Parameter 'repository' could be a super parameter • test/features/printing/data/printing_spool_event_listener_test.dart:72:3 • use_super_parameters
info • Parameter 'repository' could be a super parameter • test/features/printing/data/printing_spool_event_listener_test.dart:83:3 • use_super_parameters
info • Parameters ''repository' and 'spoolId'' could be super parameters • test/features/printing/data/printing_spool_event_listener_test.dart:104:34 • use_super_parameters
info • Unnecessary use of multiple underscores • test/features/printing/data/printing_spool_event_listener_test.dart:185:64 • unnecessary_underscores
info • Parameter 'repository' could be a super parameter • test/features/printing/integration_test/printing_ws_crud_smoke_test.dart:38:3 • use_super_parameters
info • Unnecessary use of multiple underscores • test/features/printing/integration_test/printing_ws_crud_smoke_test.dart:78:64 • unnecessary_underscores
info • Parameter 'repository' could be a super parameter • test/features/printing/ui/printing_spool_detail_location_test.dart:22:3 • use_super_parameters
info • Invalid use of a private type in a public API • test/features/settings/settings_screens_test.dart:342:6 • library_private_types_in_public_api
info • Don't invoke 'print' in production code • test_catalog.dart:8:5 • avoid_print
info • Don't invoke 'print' in production code • test_catalog.dart:10:5 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:357:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:358:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:359:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:360:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:361:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:362:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:363:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:364:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:365:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/generate_matrix.dart:366:3 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/load_spec.dart:151:5 • avoid_print
info • Don't invoke 'print' in production code • tool/audit/walk_flutter.dart:237:5 • avoid_print
```

Re-verified 2026-10-20 (Wave 0, after `flutter pub get` + `dart run build_runner build --delete-conflicting-outputs`, no `lib/` diff): issue list above is byte-identical.

## Tests

`flutter test -j 2 --reporter expanded` (2026-10-20, tree = b9fcf449 + docs/test-only Wave 0 files): **+5158 passed, 27 skipped, 0 failed** (`All tests passed!`, exit 0, 11 min 10 s).

**Allowed failures: none.** Any failing test in a later wave is a regression unless it is proven flaky (fails once, passes on a re-run of the same file) — record it here as `flaky` then, never delete it.

- Flaky: none observed in this run. Earlier audits saw 10-min timeouts in `test/features/auth/auth_app_flow_test.dart` — if they reappear, re-run the file once before treating as a failure.
- Skipped (27, not failures): 24 `skip:` args in `test/features/items/item_detail_screen_test.dart`, `test/features/items/item_detail_sections_test.dart`, `test/features/settings/{about_screen,change_password_screen,locale_notifier,settings_repository,theme_mode_notifier}_test.dart` (the settings ones say "Wave 0 stub" — that is an older plan's Wave 0, not this redesign; leave them) + 3 `markTestSkipped` in `test/integration/live_round_trip_test.dart` (needs live-server env vars).
- The memory note of ≈21 printing/tags/templates failures is stale — they were fixed before b9fcf449.
- Note: the `expanded` reporter with `-j 2` omits the name line of many fast tests, so grep the log for `[E]` / the final totals, not for a test name, to prove a file ran.
- Guard: `flutter test test/redesign/route_inventory_test.dart` → 1 passed. `test/redesign/route_ids_baseline.txt` = 204 ids (= every `routes:` id in `manifest.yaml`, incl. the 6 `redirect_to` routes; `pantry`/`wardrobe` under `modules:` are module ids, not routes).

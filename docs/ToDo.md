Not done, waiting on you:

1. Utilities does not work; \[Dio\] ERROR 500 GET https://hoomi-backend.kinan.me/api/v1/utilities/meters , \ErrorInterceptor\ GET https://hoomi-backend.kinan.me/api/v1/utilities/meters -&gt; 500 (type: badResponse), \UtilitiesRepository\ request failed, [UtilitiesMetersController] load failed (https://hoomi-backend.kinan.me/api/v1/utilities/meters) 
2. ✅ Done: passkeys work (`passkeys` package, `lib/core/auth/passkeys.dart`). They only work on the domain set in `APP_LINK_HOST` (configs/env.props); host `assetlinks.json` (with `get_login_creds`) and the iOS association file there.
3. ✅ Done: the app sends the device's IANA zone (`flutter_timezone`, `lib/core/time/device_time_zone.dart`) for quiet hours and wardrobe "worn today".
4. Item value sorting. The "Value" column shows the insurance value when set, otherwise the purchase price, but the list sorts by purchase price only. Pick one to show or sort by. (Show purchase price in that column.)
5. ✅ Done: recipes start at 2 servings like the web (`RecipesRepository.defaultServings`).
6. The label presets screen stays switched off. Turning it back on is a product decision. (locations, printing and reports) (turn it on)
7. ✅ Done: the maintenance edit form works offline, including when it is opened from the Maintenance module.
8. ✅ Done for the Calendar and Wardrobe calendars (`CalendarMonthGrid`, one labelled node per day). The meal-plan calendar still uses table_calendar (it has a week view) with a labelled marker.
9. The pause sheet needs a scroll at 200% text size. (fix it) (maintenance, calendar and subscription tracker)
10. Hiding the reports module from users without the report permission would need changes to shared routing and drawer code. (make the change)
11. ✅ Done: floor plan upload and delete work offline (queued in the outbox, replayed by the sync engine).
12. Merging the duplicated food and supplies code, and tidying how quantity and unit are joined in six places. Both are refactors only. (do it)
13. Reordering ingredients, because the backend has no endpoint for it. (fix it) (shopping and recipes)
14. Unsaved-changes warnings on forms and offline saving for supplies, which are new features. (bring them ) (food and supplies)
15. A cosmetic toolbar issue at 2× text size. (fix it) (food and supplies)
16. Scanner finding an item in another collection: (implement it, it finds the items that user has access to it)



&nbsp;

Later:

- Payments stay switched off. Turning them on needs the store products set up, the server's HBOX_STORE\_* settings, and one test purchase in the store sandbox. The steps are in a comment in lib/core/env.dart. (settings and payments)
- iOS app links need the Apple team ID.
- German: all keys are translated (the old "~2,500 missing" note is outdated). Native-speaker review of the store copy is still open.

  
- New backend problems found, added at the end of .planning/[BACKEND-HANDOFF-realtime.md](http://BACKEND-HANDOFF-realtime.md):
  - The utilities readings-order fix is not in the backend source, so the app keeps its workaround.
  - In wardrobe, changes to looks, rules, lending, care, resale, photos and shares send no live update.
  - GET /search requires the items:view permission for every user.
  - Maintenance search results have no item id, and contract results have no meter id.
  - Two utilities gaps: a contract's "valid until" date can't be cleared, and CSV import drops notes.
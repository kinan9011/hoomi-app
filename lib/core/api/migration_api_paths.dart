/// Paths used by "import from other apps" (`lib/features/migration/`).
///
/// The Hoomi-side routes are called through the app's own Dio. The `source*`
/// paths belong to the user's own Homebox / Spoolman servers and are only ever
/// sent to a separate plain Dio (no Hoomi auth or pinning interceptors).
abstract final class MigrationApiPaths {
  // ── Hoomi ────────────────────────────────────────────────────────────────
  /// POST `{spools: [...raw Spoolman spools], location_map: {name: uuid}}`.
  static const String printingImportSpoolman =
      '/api/v1/printing/import/spoolman';

  // ── Homebox (user's server) ──────────────────────────────────────────────
  static const String homeboxLogin = '/api/v1/users/login';
  static const String homeboxEntities = '/api/v1/entities';
  static const String homeboxEntitiesTree = '/api/v1/entities/tree';
  static const String homeboxItems = '/api/v1/items';
  static const String homeboxLocationsTree = '/api/v1/locations/tree';
  static const String homeboxTags = '/api/v1/tags';
  static const String homeboxLabels = '/api/v1/labels';

  static String homeboxEntity(String id) => '/api/v1/entities/$id';
  static String homeboxItem(String id) => '/api/v1/items/$id';
  static String homeboxEntityAttachment(String id, String aId) =>
      '/api/v1/entities/$id/attachments/$aId';
  static String homeboxItemAttachment(String id, String aId) =>
      '/api/v1/items/$id/attachments/$aId';

  // ── Spoolman (user's server) ─────────────────────────────────────────────
  static const String spoolmanExportSpools = '/api/v1/export/spools';

  // ── Firefly III (user's server) ──────────────────────────────────────────
  static const String fireflyAccounts = '/api/v1/accounts';
  static const String fireflyTransactions = '/api/v1/transactions';

  // ── Mealie (user's server) ───────────────────────────────────────────────
  static const String mealieRecipes = '/api/recipes';
  static String mealieRecipe(String slug) => '/api/recipes/$slug';
  static String mealieImage(String id) =>
      '/api/media/recipes/$id/images/original.webp';

  // ── Tandoor (user's server) ──────────────────────────────────────────────
  static const String tandoorRecipes = '/api/recipe/';
  static String tandoorRecipe(int id) => '/api/recipe/$id/';

  // ── Grocy (user's server) ────────────────────────────────────────────────
  static String grocyObjects(String entity) => '/api/objects/$entity';
  static String grocyRecipePicture(String b64Name) =>
      '/api/files/recipepictures/${Uri.encodeComponent(b64Name)}';

  // ── Wallos (user's server) ───────────────────────────────────────────────
  static const String wallosSubscriptions =
      '/api/subscriptions/get_subscriptions.php';
  static const String wallosCurrencies = '/api/currencies/get_currencies.php';
}

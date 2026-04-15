//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntGroupEdges {
  /// Returns a new [EntGroupEdges] instance.
  EntGroupEdges({
    this.apiKeys = const [],
    this.backupJobs = const [],
    this.backupSchedules = const [],
    this.foodAuditLogs = const [],
    this.foodCategories = const [],
    this.foodItems = const [],
    this.foodPriceHistory = const [],
    this.invitationTokens = const [],
    this.itemShares = const [],
    this.itemTemplates = const [],
    this.items = const [],
    this.locations = const [],
    this.memberships = const [],
    this.modules = const [],
    this.notificationPreferences = const [],
    this.notificationTriggers = const [],
    this.notifiers = const [],
    this.owner,
    this.pantryTags = const [],
    this.recipeIngredients = const [],
    this.recipePhotos = const [],
    this.recipeSteps = const [],
    this.recipes = const [],
    this.roles = const [],
    this.shoppingItems = const [],
    this.shoppingLists = const [],
    this.shoppingPriceHistory = const [],
    this.stores = const [],
    this.suppliesAuditLogs = const [],
    this.suppliesItems = const [],
    this.tags = const [],
    this.userNotifications = const [],
  });

  /// APIKeys holds the value of the api_keys edge.
  List<EntApiKey> apiKeys;

  /// BackupJobs holds the value of the backup_jobs edge.
  List<EntBackupJob> backupJobs;

  /// BackupSchedules holds the value of the backup_schedules edge.
  List<EntBackupSchedule> backupSchedules;

  /// FoodAuditLogs holds the value of the food_audit_logs edge.
  List<EntFoodAuditLog> foodAuditLogs;

  /// FoodCategories holds the value of the food_categories edge.
  List<EntFoodCategory> foodCategories;

  /// FoodItems holds the value of the food_items edge.
  List<EntFoodItem> foodItems;

  /// FoodPriceHistory holds the value of the food_price_history edge.
  List<EntFoodPriceHistory> foodPriceHistory;

  /// InvitationTokens holds the value of the invitation_tokens edge.
  List<EntGroupInvitationToken> invitationTokens;

  /// ItemShares holds the value of the item_shares edge.
  List<EntItemShare> itemShares;

  /// ItemTemplates holds the value of the item_templates edge.
  List<EntItemTemplate> itemTemplates;

  /// Items holds the value of the items edge.
  List<EntItem> items;

  /// Locations holds the value of the locations edge.
  List<EntLocation> locations;

  /// Memberships holds the value of the memberships edge.
  List<EntGroupMember> memberships;

  /// Modules holds the value of the modules edge.
  List<EntGroupModule> modules;

  /// NotificationPreferences holds the value of the notification_preferences edge.
  List<EntNotificationPreference> notificationPreferences;

  /// NotificationTriggers holds the value of the notification_triggers edge.
  List<EntNotificationTrigger> notificationTriggers;

  /// Notifiers holds the value of the notifiers edge.
  List<EntNotifier> notifiers;

  /// Owner holds the value of the owner edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUser? owner;

  /// PantryTags holds the value of the pantry_tags edge.
  List<EntPantryTag> pantryTags;

  /// RecipeIngredients holds the value of the recipe_ingredients edge.
  List<EntRecipeIngredient> recipeIngredients;

  /// RecipePhotos holds the value of the recipe_photos edge.
  List<EntRecipePhoto> recipePhotos;

  /// RecipeSteps holds the value of the recipe_steps edge.
  List<EntRecipeStep> recipeSteps;

  /// Recipes holds the value of the recipes edge.
  List<EntRecipe> recipes;

  /// Roles holds the value of the roles edge.
  List<EntRole> roles;

  /// ShoppingItems holds the value of the shopping_items edge.
  List<EntShoppingItem> shoppingItems;

  /// ShoppingLists holds the value of the shopping_lists edge.
  List<EntShoppingList> shoppingLists;

  /// ShoppingPriceHistory holds the value of the shopping_price_history edge.
  List<EntShoppingPriceHistory> shoppingPriceHistory;

  /// Stores holds the value of the stores edge.
  List<EntStore> stores;

  /// SuppliesAuditLogs holds the value of the supplies_audit_logs edge.
  List<EntSuppliesAuditLog> suppliesAuditLogs;

  /// SuppliesItems holds the value of the supplies_items edge.
  List<EntSuppliesItem> suppliesItems;

  /// Tags holds the value of the tags edge.
  List<EntTag> tags;

  /// UserNotifications holds the value of the user_notifications edge.
  List<EntUserNotification> userNotifications;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntGroupEdges &&
    _deepEquality.equals(other.apiKeys, apiKeys) &&
    _deepEquality.equals(other.backupJobs, backupJobs) &&
    _deepEquality.equals(other.backupSchedules, backupSchedules) &&
    _deepEquality.equals(other.foodAuditLogs, foodAuditLogs) &&
    _deepEquality.equals(other.foodCategories, foodCategories) &&
    _deepEquality.equals(other.foodItems, foodItems) &&
    _deepEquality.equals(other.foodPriceHistory, foodPriceHistory) &&
    _deepEquality.equals(other.invitationTokens, invitationTokens) &&
    _deepEquality.equals(other.itemShares, itemShares) &&
    _deepEquality.equals(other.itemTemplates, itemTemplates) &&
    _deepEquality.equals(other.items, items) &&
    _deepEquality.equals(other.locations, locations) &&
    _deepEquality.equals(other.memberships, memberships) &&
    _deepEquality.equals(other.modules, modules) &&
    _deepEquality.equals(other.notificationPreferences, notificationPreferences) &&
    _deepEquality.equals(other.notificationTriggers, notificationTriggers) &&
    _deepEquality.equals(other.notifiers, notifiers) &&
    other.owner == owner &&
    _deepEquality.equals(other.pantryTags, pantryTags) &&
    _deepEquality.equals(other.recipeIngredients, recipeIngredients) &&
    _deepEquality.equals(other.recipePhotos, recipePhotos) &&
    _deepEquality.equals(other.recipeSteps, recipeSteps) &&
    _deepEquality.equals(other.recipes, recipes) &&
    _deepEquality.equals(other.roles, roles) &&
    _deepEquality.equals(other.shoppingItems, shoppingItems) &&
    _deepEquality.equals(other.shoppingLists, shoppingLists) &&
    _deepEquality.equals(other.shoppingPriceHistory, shoppingPriceHistory) &&
    _deepEquality.equals(other.stores, stores) &&
    _deepEquality.equals(other.suppliesAuditLogs, suppliesAuditLogs) &&
    _deepEquality.equals(other.suppliesItems, suppliesItems) &&
    _deepEquality.equals(other.tags, tags) &&
    _deepEquality.equals(other.userNotifications, userNotifications);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (apiKeys.hashCode) +
    (backupJobs.hashCode) +
    (backupSchedules.hashCode) +
    (foodAuditLogs.hashCode) +
    (foodCategories.hashCode) +
    (foodItems.hashCode) +
    (foodPriceHistory.hashCode) +
    (invitationTokens.hashCode) +
    (itemShares.hashCode) +
    (itemTemplates.hashCode) +
    (items.hashCode) +
    (locations.hashCode) +
    (memberships.hashCode) +
    (modules.hashCode) +
    (notificationPreferences.hashCode) +
    (notificationTriggers.hashCode) +
    (notifiers.hashCode) +
    (owner == null ? 0 : owner!.hashCode) +
    (pantryTags.hashCode) +
    (recipeIngredients.hashCode) +
    (recipePhotos.hashCode) +
    (recipeSteps.hashCode) +
    (recipes.hashCode) +
    (roles.hashCode) +
    (shoppingItems.hashCode) +
    (shoppingLists.hashCode) +
    (shoppingPriceHistory.hashCode) +
    (stores.hashCode) +
    (suppliesAuditLogs.hashCode) +
    (suppliesItems.hashCode) +
    (tags.hashCode) +
    (userNotifications.hashCode);

  @override
  String toString() => 'EntGroupEdges[apiKeys=$apiKeys, backupJobs=$backupJobs, backupSchedules=$backupSchedules, foodAuditLogs=$foodAuditLogs, foodCategories=$foodCategories, foodItems=$foodItems, foodPriceHistory=$foodPriceHistory, invitationTokens=$invitationTokens, itemShares=$itemShares, itemTemplates=$itemTemplates, items=$items, locations=$locations, memberships=$memberships, modules=$modules, notificationPreferences=$notificationPreferences, notificationTriggers=$notificationTriggers, notifiers=$notifiers, owner=$owner, pantryTags=$pantryTags, recipeIngredients=$recipeIngredients, recipePhotos=$recipePhotos, recipeSteps=$recipeSteps, recipes=$recipes, roles=$roles, shoppingItems=$shoppingItems, shoppingLists=$shoppingLists, shoppingPriceHistory=$shoppingPriceHistory, stores=$stores, suppliesAuditLogs=$suppliesAuditLogs, suppliesItems=$suppliesItems, tags=$tags, userNotifications=$userNotifications]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'api_keys'] = this.apiKeys;
      json[r'backup_jobs'] = this.backupJobs;
      json[r'backup_schedules'] = this.backupSchedules;
      json[r'food_audit_logs'] = this.foodAuditLogs;
      json[r'food_categories'] = this.foodCategories;
      json[r'food_items'] = this.foodItems;
      json[r'food_price_history'] = this.foodPriceHistory;
      json[r'invitation_tokens'] = this.invitationTokens;
      json[r'item_shares'] = this.itemShares;
      json[r'item_templates'] = this.itemTemplates;
      json[r'items'] = this.items;
      json[r'locations'] = this.locations;
      json[r'memberships'] = this.memberships;
      json[r'modules'] = this.modules;
      json[r'notification_preferences'] = this.notificationPreferences;
      json[r'notification_triggers'] = this.notificationTriggers;
      json[r'notifiers'] = this.notifiers;
    if (this.owner != null) {
      json[r'owner'] = this.owner;
    } else {
      json[r'owner'] = null;
    }
      json[r'pantry_tags'] = this.pantryTags;
      json[r'recipe_ingredients'] = this.recipeIngredients;
      json[r'recipe_photos'] = this.recipePhotos;
      json[r'recipe_steps'] = this.recipeSteps;
      json[r'recipes'] = this.recipes;
      json[r'roles'] = this.roles;
      json[r'shopping_items'] = this.shoppingItems;
      json[r'shopping_lists'] = this.shoppingLists;
      json[r'shopping_price_history'] = this.shoppingPriceHistory;
      json[r'stores'] = this.stores;
      json[r'supplies_audit_logs'] = this.suppliesAuditLogs;
      json[r'supplies_items'] = this.suppliesItems;
      json[r'tags'] = this.tags;
      json[r'user_notifications'] = this.userNotifications;
    return json;
  }

  /// Returns a new [EntGroupEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntGroupEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntGroupEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntGroupEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntGroupEdges(
        apiKeys: EntApiKey.listFromJson(json[r'api_keys']),
        backupJobs: EntBackupJob.listFromJson(json[r'backup_jobs']),
        backupSchedules: EntBackupSchedule.listFromJson(json[r'backup_schedules']),
        foodAuditLogs: EntFoodAuditLog.listFromJson(json[r'food_audit_logs']),
        foodCategories: EntFoodCategory.listFromJson(json[r'food_categories']),
        foodItems: EntFoodItem.listFromJson(json[r'food_items']),
        foodPriceHistory: EntFoodPriceHistory.listFromJson(json[r'food_price_history']),
        invitationTokens: EntGroupInvitationToken.listFromJson(json[r'invitation_tokens']),
        itemShares: EntItemShare.listFromJson(json[r'item_shares']),
        itemTemplates: EntItemTemplate.listFromJson(json[r'item_templates']),
        items: EntItem.listFromJson(json[r'items']),
        locations: EntLocation.listFromJson(json[r'locations']),
        memberships: EntGroupMember.listFromJson(json[r'memberships']),
        modules: EntGroupModule.listFromJson(json[r'modules']),
        notificationPreferences: EntNotificationPreference.listFromJson(json[r'notification_preferences']),
        notificationTriggers: EntNotificationTrigger.listFromJson(json[r'notification_triggers']),
        notifiers: EntNotifier.listFromJson(json[r'notifiers']),
        owner: EntUser.fromJson(json[r'owner']),
        pantryTags: EntPantryTag.listFromJson(json[r'pantry_tags']),
        recipeIngredients: EntRecipeIngredient.listFromJson(json[r'recipe_ingredients']),
        recipePhotos: EntRecipePhoto.listFromJson(json[r'recipe_photos']),
        recipeSteps: EntRecipeStep.listFromJson(json[r'recipe_steps']),
        recipes: EntRecipe.listFromJson(json[r'recipes']),
        roles: EntRole.listFromJson(json[r'roles']),
        shoppingItems: EntShoppingItem.listFromJson(json[r'shopping_items']),
        shoppingLists: EntShoppingList.listFromJson(json[r'shopping_lists']),
        shoppingPriceHistory: EntShoppingPriceHistory.listFromJson(json[r'shopping_price_history']),
        stores: EntStore.listFromJson(json[r'stores']),
        suppliesAuditLogs: EntSuppliesAuditLog.listFromJson(json[r'supplies_audit_logs']),
        suppliesItems: EntSuppliesItem.listFromJson(json[r'supplies_items']),
        tags: EntTag.listFromJson(json[r'tags']),
        userNotifications: EntUserNotification.listFromJson(json[r'user_notifications']),
      );
    }
    return null;
  }

  static List<EntGroupEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntGroupEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntGroupEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntGroupEdges> mapFromJson(dynamic json) {
    final map = <String, EntGroupEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntGroupEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntGroupEdges-objects as value to a dart map
  static Map<String, List<EntGroupEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntGroupEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntGroupEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}


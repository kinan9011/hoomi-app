// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NutritionInfo _$NutritionInfoFromJson(Map<String, dynamic> json) =>
    _NutritionInfo(
      protein: _nullableNumFromJson(json['protein']),
      fat: _nullableNumFromJson(json['fat']),
      carbs: _nullableNumFromJson(json['carbs']),
      fiber: _nullableNumFromJson(json['fiber']),
      sugar: _nullableNumFromJson(json['sugar']),
      sodium: _nullableNumFromJson(json['sodium']),
    );

Map<String, dynamic> _$NutritionInfoToJson(_NutritionInfo instance) =>
    <String, dynamic>{
      'protein': _nullableNumToJson(instance.protein),
      'fat': _nullableNumToJson(instance.fat),
      'carbs': _nullableNumToJson(instance.carbs),
      'fiber': _nullableNumToJson(instance.fiber),
      'sugar': _nullableNumToJson(instance.sugar),
      'sodium': _nullableNumToJson(instance.sodium),
    };

_TagOut _$TagOutFromJson(Map<String, dynamic> json) => _TagOut(
  id: json['id'] as String,
  name: json['name'] as String,
  recipeCount: (json['recipeCount'] as num).toInt(),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
);

Map<String, dynamic> _$TagOutToJson(_TagOut instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'recipeCount': instance.recipeCount,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_TagCreate _$TagCreateFromJson(Map<String, dynamic> json) =>
    _TagCreate(name: json['name'] as String);

Map<String, dynamic> _$TagCreateToJson(_TagCreate instance) =>
    <String, dynamic>{'name': instance.name};

_TagUpdate _$TagUpdateFromJson(Map<String, dynamic> json) =>
    _TagUpdate(name: json['name'] as String);

Map<String, dynamic> _$TagUpdateToJson(_TagUpdate instance) =>
    <String, dynamic>{'name': instance.name};

_SubStepData _$SubStepDataFromJson(Map<String, dynamic> json) => _SubStepData(
  text: json['text'] as String,
  durationMinutes: (json['durationMinutes'] as num).toInt(),
  position: (json['position'] as num).toInt(),
);

Map<String, dynamic> _$SubStepDataToJson(_SubStepData instance) =>
    <String, dynamic>{
      'text': instance.text,
      'durationMinutes': instance.durationMinutes,
      'position': instance.position,
    };

_RecipeStepCreate _$RecipeStepCreateFromJson(Map<String, dynamic> json) =>
    _RecipeStepCreate(
      title: json['title'] as String?,
      body: json['body'] as String?,
      durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
      subSteps: (json['subSteps'] as List<dynamic>?)
          ?.map((e) => SubStepData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecipeStepCreateToJson(_RecipeStepCreate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'durationMinutes': instance.durationMinutes,
      'subSteps': instance.subSteps?.map((e) => e.toJson()).toList(),
    };

_RecipeStepUpdate _$RecipeStepUpdateFromJson(Map<String, dynamic> json) =>
    _RecipeStepUpdate(
      title: json['title'] as String?,
      body: json['body'] as String?,
      durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
      subSteps: (json['subSteps'] as List<dynamic>?)
          ?.map((e) => SubStepData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecipeStepUpdateToJson(_RecipeStepUpdate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'durationMinutes': instance.durationMinutes,
      'subSteps': instance.subSteps?.map((e) => e.toJson()).toList(),
    };

_RecipeStepOut _$RecipeStepOutFromJson(Map<String, dynamic> json) =>
    _RecipeStepOut(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      position: (json['position'] as num).toInt(),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      imagePath: json['imagePath'] as String,
      subSteps:
          (json['subSteps'] as List<dynamic>?)
              ?.map((e) => SubStepData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SubStepData>[],
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$RecipeStepOutToJson(_RecipeStepOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'position': instance.position,
      'durationMinutes': instance.durationMinutes,
      'imagePath': instance.imagePath,
      'subSteps': instance.subSteps.map((e) => e.toJson()).toList(),
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_RecipePhotoOut _$RecipePhotoOutFromJson(Map<String, dynamic> json) =>
    _RecipePhotoOut(
      id: json['id'] as String,
      filePath: json['filePath'] as String,
      fileUrl: json['fileUrl'] as String,
      caption: json['caption'] as String?,
      position: (json['position'] as num).toInt(),
      isCover: json['isCover'] as bool,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$RecipePhotoOutToJson(_RecipePhotoOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'filePath': instance.filePath,
      'fileUrl': instance.fileUrl,
      'caption': instance.caption,
      'position': instance.position,
      'isCover': instance.isCover,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
    };

_RecipePhotoUpdate _$RecipePhotoUpdateFromJson(Map<String, dynamic> json) =>
    _RecipePhotoUpdate(caption: json['caption'] as String?);

Map<String, dynamic> _$RecipePhotoUpdateToJson(_RecipePhotoUpdate instance) =>
    <String, dynamic>{'caption': instance.caption};

_RecipeReadiness _$RecipeReadinessFromJson(Map<String, dynamic> json) =>
    _RecipeReadiness(
      status: RecipeReadinessStatus.fromJson(json['status'] as String),
      coveragePercent: _numFromJson(json['coveragePercent']),
      missingCount: (json['missingCount'] as num).toInt(),
      requiredCount: (json['requiredCount'] as num).toInt(),
      availableCount: (json['availableCount'] as num).toInt(),
      unlinkedCount: (json['unlinkedCount'] as num).toInt(),
    );

Map<String, dynamic> _$RecipeReadinessToJson(_RecipeReadiness instance) =>
    <String, dynamic>{
      'status': _recipeReadinessStatusToJson(instance.status),
      'coveragePercent': _numToJson(instance.coveragePercent),
      'missingCount': instance.missingCount,
      'requiredCount': instance.requiredCount,
      'availableCount': instance.availableCount,
      'unlinkedCount': instance.unlinkedCount,
    };

_RecipeOutSummary _$RecipeOutSummaryFromJson(Map<String, dynamic> json) =>
    _RecipeOutSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      coverUrl: json['coverUrl'] as String?,
      readiness: json['readiness'] == null
          ? null
          : RecipeReadiness.fromJson(json['readiness'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecipeOutSummaryToJson(_RecipeOutSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'coverUrl': instance.coverUrl,
      'readiness': instance.readiness,
    };

_RecipeCreate _$RecipeCreateFromJson(Map<String, dynamic> json) =>
    _RecipeCreate(
      name: json['name'] as String,
      description: json['description'] as String?,
      servings: (json['servings'] as num?)?.toInt(),
      prepTime: (json['prepTime'] as num?)?.toInt(),
      cookTime: (json['cookTime'] as num?)?.toInt(),
      instructions: json['instructions'] as String?,
      categoryId: json['categoryId'] as String?,
      notes: json['notes'] as String?,
      cuisine: json['cuisine'] as String?,
      calories: (json['calories'] as num?)?.toInt(),
      nutrition: json['nutrition'] == null
          ? null
          : NutritionInfo.fromJson(json['nutrition'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecipeCreateToJson(_RecipeCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'servings': instance.servings,
      'prepTime': instance.prepTime,
      'cookTime': instance.cookTime,
      'instructions': instance.instructions,
      'categoryId': instance.categoryId,
      'notes': instance.notes,
      'cuisine': instance.cuisine,
      'calories': instance.calories,
      'nutrition': instance.nutrition?.toJson(),
    };

_RecipeUpdate _$RecipeUpdateFromJson(Map<String, dynamic> json) =>
    _RecipeUpdate(
      name: json['name'] as String,
      description: json['description'] as String,
      servings: (json['servings'] as num?)?.toInt(),
      prepTime: (json['prepTime'] as num?)?.toInt(),
      cookTime: (json['cookTime'] as num?)?.toInt(),
      instructions: json['instructions'] as String?,
      categoryId: json['categoryId'] as String?,
      notes: json['notes'] as String?,
      cuisine: json['cuisine'] as String?,
      calories: (json['calories'] as num?)?.toInt(),
      nutrition: json['nutrition'] == null
          ? null
          : NutritionInfo.fromJson(json['nutrition'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecipeUpdateToJson(_RecipeUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'servings': instance.servings,
      'prepTime': instance.prepTime,
      'cookTime': instance.cookTime,
      'instructions': instance.instructions,
      'categoryId': instance.categoryId,
      'notes': instance.notes,
      'cuisine': instance.cuisine,
      'calories': instance.calories,
      'nutrition': instance.nutrition?.toJson(),
    };

_RecipeOut _$RecipeOutFromJson(Map<String, dynamic> json) => _RecipeOut(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  servings: (json['servings'] as num).toInt(),
  prepTime: (json['prepTime'] as num).toInt(),
  cookTime: (json['cookTime'] as num).toInt(),
  instructions: json['instructions'] as String,
  imagePath: json['imagePath'] as String,
  sourceType: json['sourceType'] as String,
  sourceName: json['sourceName'] as String?,
  sourceUrl: json['sourceUrl'] as String?,
  importedAt: _nullableDateTimeFromJson(json['importedAt']),
  notes: json['notes'] as String?,
  cuisine: json['cuisine'] as String?,
  calories: (json['calories'] as num?)?.toInt(),
  nutrition: json['nutrition'] == null
      ? null
      : NutritionInfo.fromJson(json['nutrition'] as Map<String, dynamic>),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  category: json['category'] == null
      ? null
      : FoodCategoryOut.fromJson(json['category'] as Map<String, dynamic>),
  ingredientCount: (json['ingredientCount'] as num).toInt(),
  ingredients:
      (json['ingredients'] as List<dynamic>?)
          ?.map((e) => RecipeIngredientOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <RecipeIngredientOut>[],
  tags:
      (json['tags'] as List<dynamic>?)
          ?.map((e) => TagOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TagOut>[],
  readiness: RecipeReadiness.fromJson(
    json['readiness'] as Map<String, dynamic>,
  ),
  steps:
      (json['steps'] as List<dynamic>?)
          ?.map((e) => RecipeStepOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <RecipeStepOut>[],
  totalStepTime: (json['totalStepTime'] as num).toInt(),
  photos:
      (json['photos'] as List<dynamic>?)
          ?.map((e) => RecipePhotoOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <RecipePhotoOut>[],
  coverUrl: json['coverUrl'] as String?,
  relatedRecipes:
      (json['relatedRecipes'] as List<dynamic>?)
          ?.map((e) => RecipeOutSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <RecipeOutSummary>[],
  isFavorite: json['isFavorite'] as bool,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$RecipeOutToJson(_RecipeOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'servings': instance.servings,
      'prepTime': instance.prepTime,
      'cookTime': instance.cookTime,
      'instructions': instance.instructions,
      'imagePath': instance.imagePath,
      'sourceType': instance.sourceType,
      'sourceName': instance.sourceName,
      'sourceUrl': instance.sourceUrl,
      'importedAt': apiDateTimeOrNull(instance.importedAt),
      'notes': instance.notes,
      'cuisine': instance.cuisine,
      'calories': instance.calories,
      'nutrition': instance.nutrition?.toJson(),
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
      'category': instance.category?.toJson(),
      'ingredientCount': instance.ingredientCount,
      'ingredients': instance.ingredients.map((e) => e.toJson()).toList(),
      'tags': instance.tags.map((e) => e.toJson()).toList(),
      'readiness': instance.readiness.toJson(),
      'steps': instance.steps.map((e) => e.toJson()).toList(),
      'totalStepTime': instance.totalStepTime,
      'photos': instance.photos.map((e) => e.toJson()).toList(),
      'coverUrl': instance.coverUrl,
      'relatedRecipes': instance.relatedRecipes.map((e) => e.toJson()).toList(),
      'isFavorite': instance.isFavorite,
      'version': instance.version,
    };

_FoodItemSummary _$FoodItemSummaryFromJson(Map<String, dynamic> json) =>
    _FoodItemSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      quantity: _numFromJson(json['quantity']),
      unit: json['unit'] as String,
      categoryId: json['categoryId'] as String?,
    );

Map<String, dynamic> _$FoodItemSummaryToJson(_FoodItemSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantity': _numToJson(instance.quantity),
      'unit': instance.unit,
      'categoryId': instance.categoryId,
    };

_SuppliesItemSummary _$SuppliesItemSummaryFromJson(Map<String, dynamic> json) =>
    _SuppliesItemSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      quantity: _numFromJson(json['quantity']),
      unit: json['unit'] as String,
      categoryId: json['categoryId'] as String?,
    );

Map<String, dynamic> _$SuppliesItemSummaryToJson(
  _SuppliesItemSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'categoryId': instance.categoryId,
};

_RecipeIngredientCreate _$RecipeIngredientCreateFromJson(
  Map<String, dynamic> json,
) => _RecipeIngredientCreate(
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: json['unit'] as String,
  optional: json['optional'] as bool,
  foodItemId: json['foodItemId'] as String?,
  suppliesItemId: json['suppliesItemId'] as String?,
);

Map<String, dynamic> _$RecipeIngredientCreateToJson(
  _RecipeIngredientCreate instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'optional': instance.optional,
  'foodItemId': instance.foodItemId,
  'suppliesItemId': instance.suppliesItemId,
};

_RecipeIngredientUpdate _$RecipeIngredientUpdateFromJson(
  Map<String, dynamic> json,
) => _RecipeIngredientUpdate(
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: json['unit'] as String,
  optional: json['optional'] as bool,
  foodItemId: json['foodItemId'] as String?,
  suppliesItemId: json['suppliesItemId'] as String?,
);

Map<String, dynamic> _$RecipeIngredientUpdateToJson(
  _RecipeIngredientUpdate instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'optional': instance.optional,
  'foodItemId': instance.foodItemId,
  'suppliesItemId': instance.suppliesItemId,
};

_RecipeIngredientOut _$RecipeIngredientOutFromJson(Map<String, dynamic> json) =>
    _RecipeIngredientOut(
      id: json['id'] as String,
      name: json['name'] as String,
      quantity: _numFromJson(json['quantity']),
      unit: json['unit'] as String,
      optional: json['optional'] as bool,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
      foodItem: json['foodItem'] == null
          ? null
          : FoodItemSummary.fromJson(json['foodItem'] as Map<String, dynamic>),
      suppliesItem: json['suppliesItem'] == null
          ? null
          : SuppliesItemSummary.fromJson(
              json['suppliesItem'] as Map<String, dynamic>,
            ),
      availabilityStatus: json['availabilityStatus'] as String,
      availableQuantity: _numFromJson(json['availableQuantity']),
      requiredQuantity: _numFromJson(json['requiredQuantity']),
      linkType: json['linkType'] as String,
    );

Map<String, dynamic> _$RecipeIngredientOutToJson(
  _RecipeIngredientOut instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'optional': instance.optional,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
  'foodItem': instance.foodItem?.toJson(),
  'suppliesItem': instance.suppliesItem?.toJson(),
  'availabilityStatus': instance.availabilityStatus,
  'availableQuantity': _numToJson(instance.availableQuantity),
  'requiredQuantity': _numToJson(instance.requiredQuantity),
  'linkType': instance.linkType,
};

_IngredientSelection _$IngredientSelectionFromJson(Map<String, dynamic> json) =>
    _IngredientSelection(
      ingredientId: json['ingredientId'] as String,
      include: json['include'] as bool,
      quantity: _numFromJson(json['quantity']),
    );

Map<String, dynamic> _$IngredientSelectionToJson(
  _IngredientSelection instance,
) => <String, dynamic>{
  'ingredientId': instance.ingredientId,
  'include': instance.include,
  'quantity': _numToJson(instance.quantity),
};

_AddToListRequest _$AddToListRequestFromJson(Map<String, dynamic> json) =>
    _AddToListRequest(
      shoppingListId: json['shoppingListId'] as String,
      servings: (json['servings'] as num).toInt(),
      mode: json['mode'] as String,
      ingredientSelections: (json['ingredientSelections'] as List<dynamic>)
          .map((e) => IngredientSelection.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AddToListRequestToJson(_AddToListRequest instance) =>
    <String, dynamic>{
      'shoppingListId': instance.shoppingListId,
      'servings': instance.servings,
      'mode': instance.mode,
      'ingredientSelections': instance.ingredientSelections
          .map((e) => e.toJson())
          .toList(),
    };

_AddToListSkipped _$AddToListSkippedFromJson(Map<String, dynamic> json) =>
    _AddToListSkipped(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      reason: json['reason'] as String? ?? '',
    );

Map<String, dynamic> _$AddToListSkippedToJson(_AddToListSkipped instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'reason': instance.reason,
    };

_AddToListResponse _$AddToListResponseFromJson(Map<String, dynamic> json) =>
    _AddToListResponse(
      created:
          (json['created'] as List<dynamic>?)
              ?.map((e) => ShoppingItemOut.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ShoppingItemOut>[],
      skipped:
          (json['skipped'] as List<dynamic>?)
              ?.map((e) => AddToListSkipped.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AddToListSkipped>[],
    );

Map<String, dynamic> _$AddToListResponseToJson(_AddToListResponse instance) =>
    <String, dynamic>{
      'created': instance.created.map((e) => e.toJson()).toList(),
      'skipped': instance.skipped.map((e) => e.toJson()).toList(),
    };

_ScrapedIngredient _$ScrapedIngredientFromJson(Map<String, dynamic> json) =>
    _ScrapedIngredient(
      quantity: _numFromJson(json['quantity']),
      unit: json['unit'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$ScrapedIngredientToJson(_ScrapedIngredient instance) =>
    <String, dynamic>{
      'quantity': _numToJson(instance.quantity),
      'unit': instance.unit,
      'name': instance.name,
    };

_ScrapedRecipeData _$ScrapedRecipeDataFromJson(Map<String, dynamic> json) =>
    _ScrapedRecipeData(
      name: json['name'] as String,
      description: json['description'] as String?,
      servings: (json['servings'] as num?)?.toInt(),
      prepTime: (json['prepTime'] as num?)?.toInt(),
      cookTime: (json['cookTime'] as num?)?.toInt(),
      instructions: json['instructions'] as String?,
      categoryId: json['categoryId'] as String?,
      notes: json['notes'] as String?,
      cuisine: json['cuisine'] as String?,
      calories: (json['calories'] as num?)?.toInt(),
      nutrition: json['nutrition'] == null
          ? null
          : NutritionInfo.fromJson(json['nutrition'] as Map<String, dynamic>),
      sourceUrl: json['sourceUrl'] as String?,
      sourceType: json['sourceType'] as String?,
      ingredients: (json['ingredients'] as List<dynamic>?)
          ?.map((e) => ScrapedIngredient.fromJson(e as Map<String, dynamic>))
          .toList(),
      steps: (json['steps'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ScrapedRecipeDataToJson(_ScrapedRecipeData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'servings': instance.servings,
      'prepTime': instance.prepTime,
      'cookTime': instance.cookTime,
      'instructions': instance.instructions,
      'categoryId': instance.categoryId,
      'notes': instance.notes,
      'cuisine': instance.cuisine,
      'calories': instance.calories,
      'nutrition': instance.nutrition?.toJson(),
      'sourceUrl': instance.sourceUrl,
      'sourceType': instance.sourceType,
      'ingredients': instance.ingredients?.map((e) => e.toJson()).toList(),
      'steps': instance.steps,
    };

_RecipeImportRequest _$RecipeImportRequestFromJson(
  Map<String, dynamic> json,
) => _RecipeImportRequest(
  sourceType: json['sourceType'] as String,
  sourceName: json['sourceName'] as String?,
  sourceUrl: json['sourceUrl'] as String?,
  imageUrl: json['imageUrl'] as String?,
  recipe: RecipeCreate.fromJson(json['recipe'] as Map<String, dynamic>),
  ingredients: (json['ingredients'] as List<dynamic>?)
      ?.map((e) => RecipeIngredientCreate.fromJson(e as Map<String, dynamic>))
      .toList(),
  steps: (json['steps'] as List<dynamic>?)?.map((e) => e as String).toList(),
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$RecipeImportRequestToJson(
  _RecipeImportRequest instance,
) => <String, dynamic>{
  'sourceType': instance.sourceType,
  'sourceName': instance.sourceName,
  'sourceUrl': instance.sourceUrl,
  'imageUrl': instance.imageUrl,
  'recipe': instance.recipe.toJson(),
  'ingredients': instance.ingredients?.map((e) => e.toJson()).toList(),
  'steps': instance.steps,
  'tags': instance.tags,
};

_RecipeScrapeResponse _$RecipeScrapeResponseFromJson(
  Map<String, dynamic> json,
) => _RecipeScrapeResponse(
  recipe: ScrapedRecipeData.fromJson(json['recipe'] as Map<String, dynamic>),
  imageUrl: json['imageUrl'] as String,
  partial: json['partial'] as bool,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$RecipeScrapeResponseToJson(
  _RecipeScrapeResponse instance,
) => <String, dynamic>{
  'recipe': instance.recipe.toJson(),
  'imageUrl': instance.imageUrl,
  'partial': instance.partial,
  'tags': instance.tags,
};

_MealPlanCreate _$MealPlanCreateFromJson(Map<String, dynamic> json) =>
    _MealPlanCreate(
      recipeId: json['recipeId'] as String,
      plannedDate: json['plannedDate'] as String,
      mealSlot: MealSlot.fromJson(json['mealSlot'] as String),
      notes: json['notes'] as String?,
      servings: (json['servings'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MealPlanCreateToJson(_MealPlanCreate instance) =>
    <String, dynamic>{
      'recipeId': instance.recipeId,
      'plannedDate': instance.plannedDate,
      'mealSlot': _mealSlotToJson(instance.mealSlot),
      'notes': instance.notes,
      'servings': instance.servings,
    };

_MealPlanUpdate _$MealPlanUpdateFromJson(Map<String, dynamic> json) =>
    _MealPlanUpdate(
      plannedDate: json['plannedDate'] as String,
      mealSlot: MealSlot.fromJson(json['mealSlot'] as String),
      notes: json['notes'] as String?,
      servings: (json['servings'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MealPlanUpdateToJson(_MealPlanUpdate instance) =>
    <String, dynamic>{
      'plannedDate': instance.plannedDate,
      'mealSlot': _mealSlotToJson(instance.mealSlot),
      'notes': instance.notes,
      'servings': instance.servings,
    };

_MealPlanOut _$MealPlanOutFromJson(Map<String, dynamic> json) => _MealPlanOut(
  id: json['id'] as String,
  recipeId: json['recipeId'] as String,
  recipeName: json['recipeName'] as String,
  coverUrl: json['coverUrl'] as String?,
  plannedDate: json['plannedDate'] as String,
  mealSlot: MealSlot.fromJson(json['mealSlot'] as String),
  notes: json['notes'] as String?,
  servings: (json['servings'] as num?)?.toInt(),
  recipeServings: (json['recipeServings'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$MealPlanOutToJson(_MealPlanOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'recipeId': instance.recipeId,
      'recipeName': instance.recipeName,
      'coverUrl': instance.coverUrl,
      'plannedDate': instance.plannedDate,
      'mealSlot': _mealSlotToJson(instance.mealSlot),
      'notes': instance.notes,
      'servings': instance.servings,
      'recipeServings': instance.recipeServings,
    };

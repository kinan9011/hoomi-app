// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NutritionInfoImpl _$$NutritionInfoImplFromJson(Map<String, dynamic> json) =>
    _$NutritionInfoImpl(
      protein: _nullableNumFromJson(json['protein']),
      fat: _nullableNumFromJson(json['fat']),
      carbs: _nullableNumFromJson(json['carbs']),
      fiber: _nullableNumFromJson(json['fiber']),
      sugar: _nullableNumFromJson(json['sugar']),
      sodium: _nullableNumFromJson(json['sodium']),
    );

Map<String, dynamic> _$$NutritionInfoImplToJson(_$NutritionInfoImpl instance) =>
    <String, dynamic>{
      'protein': _nullableNumToJson(instance.protein),
      'fat': _nullableNumToJson(instance.fat),
      'carbs': _nullableNumToJson(instance.carbs),
      'fiber': _nullableNumToJson(instance.fiber),
      'sugar': _nullableNumToJson(instance.sugar),
      'sodium': _nullableNumToJson(instance.sodium),
    };

_$TagOutImpl _$$TagOutImplFromJson(Map<String, dynamic> json) => _$TagOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  recipeCount: (json['recipeCount'] as num).toInt(),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
);

Map<String, dynamic> _$$TagOutImplToJson(_$TagOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'recipeCount': instance.recipeCount,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
    };

_$TagCreateImpl _$$TagCreateImplFromJson(Map<String, dynamic> json) =>
    _$TagCreateImpl(name: json['name'] as String);

Map<String, dynamic> _$$TagCreateImplToJson(_$TagCreateImpl instance) =>
    <String, dynamic>{'name': instance.name};

_$TagUpdateImpl _$$TagUpdateImplFromJson(Map<String, dynamic> json) =>
    _$TagUpdateImpl(name: json['name'] as String);

Map<String, dynamic> _$$TagUpdateImplToJson(_$TagUpdateImpl instance) =>
    <String, dynamic>{'name': instance.name};

_$SubStepDataImpl _$$SubStepDataImplFromJson(Map<String, dynamic> json) =>
    _$SubStepDataImpl(
      text: json['text'] as String,
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      position: (json['position'] as num).toInt(),
    );

Map<String, dynamic> _$$SubStepDataImplToJson(_$SubStepDataImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'durationMinutes': instance.durationMinutes,
      'position': instance.position,
    };

_$RecipeStepCreateImpl _$$RecipeStepCreateImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeStepCreateImpl(
  title: json['title'] as String?,
  body: json['body'] as String?,
  durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
  subSteps: (json['subSteps'] as List<dynamic>?)
      ?.map((e) => SubStepData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$RecipeStepCreateImplToJson(
  _$RecipeStepCreateImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'body': instance.body,
  'durationMinutes': instance.durationMinutes,
  'subSteps': instance.subSteps?.map((e) => e.toJson()).toList(),
};

_$RecipeStepUpdateImpl _$$RecipeStepUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeStepUpdateImpl(
  title: json['title'] as String?,
  body: json['body'] as String?,
  durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
  subSteps: (json['subSteps'] as List<dynamic>?)
      ?.map((e) => SubStepData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$RecipeStepUpdateImplToJson(
  _$RecipeStepUpdateImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'body': instance.body,
  'durationMinutes': instance.durationMinutes,
  'subSteps': instance.subSteps?.map((e) => e.toJson()).toList(),
};

_$RecipeStepOutImpl _$$RecipeStepOutImplFromJson(Map<String, dynamic> json) =>
    _$RecipeStepOutImpl(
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

Map<String, dynamic> _$$RecipeStepOutImplToJson(_$RecipeStepOutImpl instance) =>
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

_$RecipePhotoOutImpl _$$RecipePhotoOutImplFromJson(Map<String, dynamic> json) =>
    _$RecipePhotoOutImpl(
      id: json['id'] as String,
      filePath: json['filePath'] as String,
      fileUrl: json['fileUrl'] as String,
      caption: json['caption'] as String?,
      position: (json['position'] as num).toInt(),
      isCover: json['isCover'] as bool,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$$RecipePhotoOutImplToJson(
  _$RecipePhotoOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'filePath': instance.filePath,
  'fileUrl': instance.fileUrl,
  'caption': instance.caption,
  'position': instance.position,
  'isCover': instance.isCover,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_$RecipePhotoUpdateImpl _$$RecipePhotoUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$RecipePhotoUpdateImpl(caption: json['caption'] as String?);

Map<String, dynamic> _$$RecipePhotoUpdateImplToJson(
  _$RecipePhotoUpdateImpl instance,
) => <String, dynamic>{'caption': instance.caption};

_$RecipeReadinessImpl _$$RecipeReadinessImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeReadinessImpl(
  status: RecipeReadinessStatus.fromJson(json['status'] as String),
  coveragePercent: _numFromJson(json['coveragePercent']),
  missingCount: (json['missingCount'] as num).toInt(),
  requiredCount: (json['requiredCount'] as num).toInt(),
  availableCount: (json['availableCount'] as num).toInt(),
  unlinkedCount: (json['unlinkedCount'] as num).toInt(),
);

Map<String, dynamic> _$$RecipeReadinessImplToJson(
  _$RecipeReadinessImpl instance,
) => <String, dynamic>{
  'status': _recipeReadinessStatusToJson(instance.status),
  'coveragePercent': _numToJson(instance.coveragePercent),
  'missingCount': instance.missingCount,
  'requiredCount': instance.requiredCount,
  'availableCount': instance.availableCount,
  'unlinkedCount': instance.unlinkedCount,
};

_$RecipeOutSummaryImpl _$$RecipeOutSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeOutSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  coverUrl: json['coverUrl'] as String?,
  readiness: json['readiness'] == null
      ? null
      : RecipeReadiness.fromJson(json['readiness'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$RecipeOutSummaryImplToJson(
  _$RecipeOutSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'coverUrl': instance.coverUrl,
  'readiness': instance.readiness,
};

_$RecipeCreateImpl _$$RecipeCreateImplFromJson(Map<String, dynamic> json) =>
    _$RecipeCreateImpl(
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

Map<String, dynamic> _$$RecipeCreateImplToJson(_$RecipeCreateImpl instance) =>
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

_$RecipeUpdateImpl _$$RecipeUpdateImplFromJson(Map<String, dynamic> json) =>
    _$RecipeUpdateImpl(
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

Map<String, dynamic> _$$RecipeUpdateImplToJson(_$RecipeUpdateImpl instance) =>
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

_$RecipeOutImpl _$$RecipeOutImplFromJson(Map<String, dynamic> json) =>
    _$RecipeOutImpl(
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
              ?.map(
                (e) => RecipeIngredientOut.fromJson(e as Map<String, dynamic>),
              )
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

Map<String, dynamic> _$$RecipeOutImplToJson(_$RecipeOutImpl instance) =>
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

_$FoodItemSummaryImpl _$$FoodItemSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$FoodItemSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: json['unit'] as String,
  categoryId: json['categoryId'] as String?,
);

Map<String, dynamic> _$$FoodItemSummaryImplToJson(
  _$FoodItemSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'categoryId': instance.categoryId,
};

_$SuppliesItemSummaryImpl _$$SuppliesItemSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$SuppliesItemSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: json['unit'] as String,
  categoryId: json['categoryId'] as String?,
);

Map<String, dynamic> _$$SuppliesItemSummaryImplToJson(
  _$SuppliesItemSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'categoryId': instance.categoryId,
};

_$RecipeIngredientCreateImpl _$$RecipeIngredientCreateImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeIngredientCreateImpl(
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: json['unit'] as String,
  optional: json['optional'] as bool,
  foodItemId: json['foodItemId'] as String?,
  suppliesItemId: json['suppliesItemId'] as String?,
);

Map<String, dynamic> _$$RecipeIngredientCreateImplToJson(
  _$RecipeIngredientCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'optional': instance.optional,
  'foodItemId': instance.foodItemId,
  'suppliesItemId': instance.suppliesItemId,
};

_$RecipeIngredientUpdateImpl _$$RecipeIngredientUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeIngredientUpdateImpl(
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: json['unit'] as String,
  optional: json['optional'] as bool,
  foodItemId: json['foodItemId'] as String?,
  suppliesItemId: json['suppliesItemId'] as String?,
);

Map<String, dynamic> _$$RecipeIngredientUpdateImplToJson(
  _$RecipeIngredientUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'optional': instance.optional,
  'foodItemId': instance.foodItemId,
  'suppliesItemId': instance.suppliesItemId,
};

_$RecipeIngredientOutImpl _$$RecipeIngredientOutImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeIngredientOutImpl(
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

Map<String, dynamic> _$$RecipeIngredientOutImplToJson(
  _$RecipeIngredientOutImpl instance,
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

_$IngredientSelectionImpl _$$IngredientSelectionImplFromJson(
  Map<String, dynamic> json,
) => _$IngredientSelectionImpl(
  ingredientId: json['ingredientId'] as String,
  include: json['include'] as bool,
  quantity: _numFromJson(json['quantity']),
);

Map<String, dynamic> _$$IngredientSelectionImplToJson(
  _$IngredientSelectionImpl instance,
) => <String, dynamic>{
  'ingredientId': instance.ingredientId,
  'include': instance.include,
  'quantity': _numToJson(instance.quantity),
};

_$AddToListRequestImpl _$$AddToListRequestImplFromJson(
  Map<String, dynamic> json,
) => _$AddToListRequestImpl(
  shoppingListId: json['shoppingListId'] as String,
  servings: (json['servings'] as num).toInt(),
  mode: json['mode'] as String,
  ingredientSelections: (json['ingredientSelections'] as List<dynamic>)
      .map((e) => IngredientSelection.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$AddToListRequestImplToJson(
  _$AddToListRequestImpl instance,
) => <String, dynamic>{
  'shoppingListId': instance.shoppingListId,
  'servings': instance.servings,
  'mode': instance.mode,
  'ingredientSelections': instance.ingredientSelections
      .map((e) => e.toJson())
      .toList(),
};

_$AddToListSkippedImpl _$$AddToListSkippedImplFromJson(
  Map<String, dynamic> json,
) => _$AddToListSkippedImpl(
  id: json['id'] as String? ?? '',
  name: json['name'] as String? ?? '',
  reason: json['reason'] as String? ?? '',
);

Map<String, dynamic> _$$AddToListSkippedImplToJson(
  _$AddToListSkippedImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'reason': instance.reason,
};

_$AddToListResponseImpl _$$AddToListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$AddToListResponseImpl(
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

Map<String, dynamic> _$$AddToListResponseImplToJson(
  _$AddToListResponseImpl instance,
) => <String, dynamic>{
  'created': instance.created.map((e) => e.toJson()).toList(),
  'skipped': instance.skipped.map((e) => e.toJson()).toList(),
};

_$ScrapedIngredientImpl _$$ScrapedIngredientImplFromJson(
  Map<String, dynamic> json,
) => _$ScrapedIngredientImpl(
  quantity: _numFromJson(json['quantity']),
  unit: json['unit'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$$ScrapedIngredientImplToJson(
  _$ScrapedIngredientImpl instance,
) => <String, dynamic>{
  'quantity': _numToJson(instance.quantity),
  'unit': instance.unit,
  'name': instance.name,
};

_$ScrapedRecipeDataImpl _$$ScrapedRecipeDataImplFromJson(
  Map<String, dynamic> json,
) => _$ScrapedRecipeDataImpl(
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
  steps: (json['steps'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$$ScrapedRecipeDataImplToJson(
  _$ScrapedRecipeDataImpl instance,
) => <String, dynamic>{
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

_$RecipeImportRequestImpl _$$RecipeImportRequestImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeImportRequestImpl(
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

Map<String, dynamic> _$$RecipeImportRequestImplToJson(
  _$RecipeImportRequestImpl instance,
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

_$RecipeScrapeResponseImpl _$$RecipeScrapeResponseImplFromJson(
  Map<String, dynamic> json,
) => _$RecipeScrapeResponseImpl(
  recipe: ScrapedRecipeData.fromJson(json['recipe'] as Map<String, dynamic>),
  imageUrl: json['imageUrl'] as String,
  partial: json['partial'] as bool,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$$RecipeScrapeResponseImplToJson(
  _$RecipeScrapeResponseImpl instance,
) => <String, dynamic>{
  'recipe': instance.recipe.toJson(),
  'imageUrl': instance.imageUrl,
  'partial': instance.partial,
  'tags': instance.tags,
};

_$MealPlanCreateImpl _$$MealPlanCreateImplFromJson(Map<String, dynamic> json) =>
    _$MealPlanCreateImpl(
      recipeId: json['recipeId'] as String,
      plannedDate: json['plannedDate'] as String,
      mealSlot: MealSlot.fromJson(json['mealSlot'] as String),
      notes: json['notes'] as String?,
      servings: (json['servings'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$MealPlanCreateImplToJson(
  _$MealPlanCreateImpl instance,
) => <String, dynamic>{
  'recipeId': instance.recipeId,
  'plannedDate': instance.plannedDate,
  'mealSlot': _mealSlotToJson(instance.mealSlot),
  'notes': instance.notes,
  'servings': instance.servings,
};

_$MealPlanUpdateImpl _$$MealPlanUpdateImplFromJson(Map<String, dynamic> json) =>
    _$MealPlanUpdateImpl(
      plannedDate: json['plannedDate'] as String,
      mealSlot: MealSlot.fromJson(json['mealSlot'] as String),
      notes: json['notes'] as String?,
      servings: (json['servings'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$MealPlanUpdateImplToJson(
  _$MealPlanUpdateImpl instance,
) => <String, dynamic>{
  'plannedDate': instance.plannedDate,
  'mealSlot': _mealSlotToJson(instance.mealSlot),
  'notes': instance.notes,
  'servings': instance.servings,
};

_$MealPlanOutImpl _$$MealPlanOutImplFromJson(Map<String, dynamic> json) =>
    _$MealPlanOutImpl(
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

Map<String, dynamic> _$$MealPlanOutImplToJson(_$MealPlanOutImpl instance) =>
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

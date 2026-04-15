# hoomi_api.model.EntSubscriptionTier

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**aiCallsPerMonth** | **int** | AiCallsPerMonth holds the value of the \"ai_calls_per_month\" field. | [optional] 
**allowedModules** | **List<String>** | AllowedModules holds the value of the \"allowed_modules\" field. | [optional] [default to const []]
**apiRequestsPerHour** | **int** | APIRequestsPerHour holds the value of the \"api_requests_per_hour\" field. | [optional] 
**apiRequestsPerMinute** | **int** | APIRequestsPerMinute holds the value of the \"api_requests_per_minute\" field. | [optional] 
**billingInterval** | [**SubscriptiontierBillingInterval**](SubscriptiontierBillingInterval.md) | BillingInterval holds the value of the \"billing_interval\" field. | [optional] 
**createdAt** | **String** | CreatedAt holds the value of the \"created_at\" field. | [optional] 
**currency** | **String** | Currency holds the value of the \"currency\" field. | [optional] 
**description** | **String** | Description holds the value of the \"description\" field. | [optional] 
**edges** | [**EntSubscriptionTierEdges**](EntSubscriptionTierEdges.md) | Edges holds the relations/edges for other nodes in the graph. The values are being populated by the SubscriptionTierQuery when eager-loading is set. | [optional] 
**id** | **String** | ID of the ent. | [optional] 
**isActive** | **bool** | IsActive holds the value of the \"is_active\" field. | [optional] 
**isDefault** | **bool** | IsDefault holds the value of the \"is_default\" field. | [optional] 
**isTrial** | **bool** | IsTrial holds the value of the \"is_trial\" field. | [optional] 
**maxCollections** | **int** | MaxCollections holds the value of the \"max_collections\" field. | [optional] 
**maxGuestsPerCollection** | **int** | MaxGuestsPerCollection holds the value of the \"max_guests_per_collection\" field. | [optional] 
**maxMembersPerCollection** | **int** | MaxMembersPerCollection holds the value of the \"max_members_per_collection\" field. | [optional] 
**name** | **String** | Name holds the value of the \"name\" field. | [optional] 
**priceCents** | **int** | PriceCents holds the value of the \"price_cents\" field. | [optional] 
**priceDisplay** | **String** | PriceDisplay holds the value of the \"price_display\" field. | [optional] 
**slug** | **String** | Slug holds the value of the \"slug\" field. | [optional] 
**sortOrder** | **int** | SortOrder holds the value of the \"sort_order\" field. | [optional] 
**storageLimitMb** | **int** | StorageLimitMB holds the value of the \"storage_limit_mb\" field. | [optional] 
**stripeLink** | **String** | StripeLink holds the value of the \"stripe_link\" field. | [optional] 
**stripePriceIds** | **Map<String, String>** | StripePriceIds holds the value of the \"stripe_price_ids\" field. | [optional] [default to const {}]
**trialDurationDays** | **int** | TrialDurationDays holds the value of the \"trial_duration_days\" field. | [optional] 
**updatedAt** | **String** | UpdatedAt holds the value of the \"updated_at\" field. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



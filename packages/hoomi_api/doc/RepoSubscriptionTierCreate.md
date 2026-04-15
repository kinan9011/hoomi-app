# hoomi_api.model.RepoSubscriptionTierCreate

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**aiCallsPerMonth** | **int** |  | [optional] 
**allowedModules** | **List<String>** |  | [optional] [default to const []]
**apiRequestsPerHour** | **int** |  | [optional] 
**apiRequestsPerMinute** | **int** |  | [optional] 
**billingInterval** | [**SubscriptiontierBillingInterval**](SubscriptiontierBillingInterval.md) |  | [optional] 
**currency** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**isActive** | **bool** |  | [optional] 
**isDefault** | **bool** |  | [optional] 
**isTrial** | **bool** |  | [optional] 
**maxCollections** | **int** |  | [optional] 
**maxGuestsPerCollection** | **int** |  | [optional] 
**maxMembersPerCollection** | **int** |  | [optional] 
**name** | **String** |  | [optional] 
**priceCents** | **int** |  | [optional] 
**priceDisplay** | **String** |  | [optional] 
**slug** | **String** |  | [optional] 
**sortOrder** | **int** |  | [optional] 
**storageLimitMb** | **int** |  | [optional] 
**stripeLink** | **String** |  | [optional] 
**stripePriceIds** | **Map<String, String>** |  | [optional] [default to const {}]
**trialDurationDays** | **int** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



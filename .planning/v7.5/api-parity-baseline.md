# App-Wide Compliance Audit Matrix

**Generated:** 2026-07-12  
**Backend ops:** 233 · **Matched:** 149 · **Missing:** 84 · **Invented (Flutter-only):** 148

| Status | Count |
|--------|------:|
| ✓ MATCH | 149 |
| ✗ MISS | 84 |
| ? INVENTED | 148 |

Coverage: **63.9%** (149/233 ops)

## 2FA (9 ops, 8 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `POST` | `/api/v1/users/self/2fa/recovery-codes/regenerate` | Regenerate Recovery Codes | `lib/core/api/auth_api_paths.dart:20` |
| ✓ MATCH | `GET` | `/api/v1/users/self/2fa/status` | Get 2FA Status | `lib/core/api/auth_api_paths.dart:18` |
| ✓ MATCH | `POST` | `/api/v1/users/self/2fa/verify` | Verify 2FA during login | `lib/core/api/auth_api_paths.dart:19` |
| ✓ MATCH | `DELETE` | `/api/v1/users/self/totp` | Disable TOTP | `lib/core/api/auth_api_paths.dart:24` |
| ✓ MATCH | `POST` | `/api/v1/users/self/totp/setup` | Setup TOTP | `lib/core/api/auth_api_paths.dart:22` |
| ✓ MATCH | `POST` | `/api/v1/users/self/totp/verify` | Verify TOTP Setup | `lib/core/api/auth_api_paths.dart:23` |
| ✓ MATCH | `POST` | `/api/v1/users/self/webauthn/register/begin` | Begin WebAuthn Registration | `lib/core/api/auth_api_paths.dart:26` |
| ✓ MATCH | `POST` | `/api/v1/users/self/webauthn/register/finish` | Finish WebAuthn Registration | `lib/core/api/auth_api_paths.dart:27` |
| ✗ MISS | `DELETE` | `/api/v1/users/self/webauthn/{id}` | Delete WebAuthn Credential | — |

## API Keys (4 ops, 4 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/api-keys` | Get all API keys | `lib/features/settings/data/settings_repository.dart:446` |
| ✓ MATCH | `POST` | `/api/v1/api-keys` | Create an API key | `lib/features/settings/data/settings_repository.dart:446` |
| ✓ MATCH | `PUT` | `/api/v1/api-keys/{id}` | Update an API key | `lib/features/settings/data/settings_repository.dart:458` |
| ✓ MATCH | `DELETE` | `/api/v1/api-keys/{id}` | Delete an API key | `lib/features/settings/data/settings_repository.dart:458` |

## Actions (6 ops, 0 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✗ MISS | `POST` | `/api/v1/actions/create-missing-thumbnails` | Create Missing Thumbnails | — |
| ✗ MISS | `POST` | `/api/v1/actions/ensure-asset-ids` | Ensure Asset IDs | — |
| ✗ MISS | `POST` | `/api/v1/actions/ensure-import-refs` | Ensures Import Refs | — |
| ✗ MISS | `POST` | `/api/v1/actions/set-primary-photos` | Set Primary Photos | — |
| ✗ MISS | `POST` | `/api/v1/actions/wipe-inventory` | Wipe Inventory | — |
| ✗ MISS | `POST` | `/api/v1/actions/zero-item-time-fields` | Zero Out Time Fields | — |

## Admin (23 ops, 15 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/admin/auth/providers` | Get All Auth Providers | `lib/features/admin/data/admin_repository.dart:280` |
| ✓ MATCH | `POST` | `/api/v1/admin/auth/providers` | Create Auth Provider | `lib/features/admin/data/admin_repository.dart:291` |
| ✓ MATCH | `PUT` | `/api/v1/admin/auth/providers/{slug}` | Update Auth Provider | `lib/features/admin/data/admin_repository.dart:303` |
| ✓ MATCH | `DELETE` | `/api/v1/admin/auth/providers/{slug}` | Delete Auth Provider | `lib/features/admin/data/admin_repository.dart:315` |
| ✓ MATCH | `GET` | `/api/v1/admin/collections` | Get All Collections (Admin) | `lib/features/admin/data/admin_repository.dart:204` |
| ✓ MATCH | `DELETE` | `/api/v1/admin/collections/{collection_id}` | Delete Collection (Admin) | `lib/features/admin/data/admin_repository.dart:215` |
| ✗ MISS | `GET` | `/api/v1/admin/collections/{collection_id}/members` | Get Collection Members (Admin) | — |
| ✗ MISS | `DELETE` | `/api/v1/admin/collections/{collection_id}/members/{user_id}` | Remove Collection Member (Admin) | — |
| ✗ MISS | `PUT` | `/api/v1/admin/collections/{collection_id}/members/{user_id}/role` | Update Collection Member Role (Admin) | — |
| ✗ MISS | `GET` | `/api/v1/admin/collections/{collection_id}/roles` | Get Collection Roles (Admin) | — |
| ✓ MATCH | `PUT` | `/api/v1/admin/landing-page` | Update Landing Page Content | `lib/features/admin/data/admin_repository.dart:267` |
| ✓ MATCH | `GET` | `/api/v1/admin/settings` | Get Instance Settings | `lib/features/admin/data/admin_repository.dart:509` |
| ✓ MATCH | `PUT` | `/api/v1/admin/settings` | Update Instance Settings | `lib/features/admin/data/admin_repository.dart:509` |
| ✗ MISS | `POST` | `/api/v1/admin/subscription/bulk-assign` | Bulk Assign Default Subscription Tier (Admin) | — |
| ✗ MISS | `GET` | `/api/v1/admin/subscription/payments/{user_id}` | Get User Payment History (Admin) | — |
| ✓ MATCH | `GET` | `/api/v1/admin/subscription/tiers` | Get All Subscription Tiers (Admin) | `lib/features/admin/data/admin_repository.dart:114` |
| ✓ MATCH | `POST` | `/api/v1/admin/subscription/tiers` | Create Subscription Tier (Admin) | `lib/features/admin/data/admin_repository.dart:125` |
| ✓ MATCH | `PUT` | `/api/v1/admin/subscription/tiers/{id}` | Update Subscription Tier (Admin) | `lib/features/admin/data/admin_repository.dart:138` |
| ✓ MATCH | `DELETE` | `/api/v1/admin/subscription/tiers/{id}` | Delete Subscription Tier (Admin) | `lib/features/admin/data/admin_repository.dart:150` |
| ✗ MISS | `GET` | `/api/v1/admin/subscription/usage/{user_id}` | Get User Usage Summary (Admin) | — |
| ✓ MATCH | `GET` | `/api/v1/admin/subscription/users` | Get All User Subscriptions (Admin) | `lib/features/admin/data/admin_repository.dart:163` |
| ✓ MATCH | `PUT` | `/api/v1/admin/subscription/users/{user_id}` | Assign Subscription Tier to User (Admin) | `lib/features/admin/data/admin_repository.dart:180` |
| ✗ MISS | `GET` | `/api/v1/admin/telemetry/summary` | Get Admin Telemetry Summary | — |

## Authentication (7 ops, 5 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `POST` | `/api/v1/users/login` | User Login | `lib/core/api/auth_api_paths.dart:5` |
| ✓ MATCH | `GET` | `/api/v1/users/login/oidc` | OIDC Login Initiation | `lib/core/api/auth_api_paths.dart:12` |
| ✓ MATCH | `GET` | `/api/v1/users/login/oidc/callback` | OIDC Callback Handler | `lib/core/api/auth_api_paths.dart:13` |
| ✗ MISS | `GET` | `/api/v1/users/login/{slug}` | Dynamic Provider Login Initiation | — |
| ✗ MISS | `GET` | `/api/v1/users/login/{slug}/callback` | Dynamic Provider Callback Handler | — |
| ✓ MATCH | `POST` | `/api/v1/users/logout` | User Logout | `lib/core/api/auth_api_paths.dart:6` |
| ✓ MATCH | `POST` | `/api/v1/users/refresh` | User Token Refresh | `lib/core/api/auth_api_paths.dart:7` |

## Backups (18 ops, 2 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `POST` | `/api/v1/backups/export` | Start a backup export | `lib/features/settings/data/settings_repository.dart:365` |
| ✗ MISS | `GET` | `/api/v1/backups/files` | List backup files | — |
| ✗ MISS | `GET` | `/api/v1/backups/files/{id}` | Download a backup file | — |
| ✗ MISS | `DELETE` | `/api/v1/backups/files/{id}` | Delete a backup file | — |
| ✓ MATCH | `POST` | `/api/v1/backups/import` | Start a backup import | `lib/features/settings/data/settings_repository.dart:383` |
| ✗ MISS | `GET` | `/api/v1/backups/jobs` | List backup jobs | — |
| ✗ MISS | `GET` | `/api/v1/backups/jobs/{id}` | Get backup job status | — |
| ✗ MISS | `POST` | `/api/v1/backups/jobs/{id}/cancel` | Cancel a backup job | — |
| ✗ MISS | `GET` | `/api/v1/backups/modules` | List available backup modules | — |
| ✗ MISS | `GET` | `/api/v1/backups/schedules` | List backup schedules | — |
| ✗ MISS | `POST` | `/api/v1/backups/schedules` | Create backup schedule | — |
| ✗ MISS | `GET` | `/api/v1/backups/schedules/{id}` | Get backup schedule | — |
| ✗ MISS | `PUT` | `/api/v1/backups/schedules/{id}` | Update backup schedule | — |
| ✗ MISS | `DELETE` | `/api/v1/backups/schedules/{id}` | Delete backup schedule | — |
| ✗ MISS | `POST` | `/api/v1/backups/schedules/{id}/test-destinations` | Test schedule destinations | — |
| ✗ MISS | `GET` | `/api/v1/backups/settings` | Get backup settings (deprecated) | — |
| ✗ MISS | `PUT` | `/api/v1/backups/settings` | Update backup settings (deprecated) | — |
| ✗ MISS | `POST` | `/api/v1/backups/validate` | Validate a backup archive | — |

## Base (2 ops, 0 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✗ MISS | `GET` | `/api/v1/currency` | Currency | — |
| ✗ MISS | `GET` | `/api/v1/status` | Application Info | — |

## Branding (7 ops, 7 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/branding` | Get Branding | `lib/features/admin/data/admin_repository.dart:232` |
| ✓ MATCH | `PUT` | `/api/v1/branding` | Update Branding | `lib/features/admin/data/admin_repository.dart:232` |
| ✓ MATCH | `PUT` | `/api/v1/branding/help-links` | Update Help Links | `lib/features/admin/data/admin_repository.dart:483` |
| ✓ MATCH | `GET` | `/api/v1/branding/logo` | Serve Branding Logo | `lib/features/admin/data/admin_repository.dart:250` |
| ✓ MATCH | `POST` | `/api/v1/branding/logo` | Upload Branding Logo | `lib/features/admin/data/admin_repository.dart:239` |
| ✓ MATCH | `DELETE` | `/api/v1/branding/logo` | Delete Branding Logo | `lib/features/admin/data/admin_repository.dart:250` |
| ✓ MATCH | `PUT` | `/api/v1/branding/support-links` | Update Support Links | `lib/features/admin/data/admin_repository.dart:468` |

## Floor Plans (5 ops, 4 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/locations/{id}/floor-plan` | Get Floor Plan for Location | `lib/features/locations/data/locations_repository.dart:104` |
| ✓ MATCH | `POST` | `/api/v1/locations/{id}/floor-plan` | Create or replace Floor Plan for Location | `lib/features/locations/data/locations_repository.dart:120` |
| ✓ MATCH | `DELETE` | `/api/v1/locations/{id}/floor-plan` | Delete Floor Plan for Location | `lib/features/locations/data/locations_repository.dart:148` |
| ✗ MISS | `GET` | `/api/v1/locations/{id}/floor-plan/image` | Serve Floor Plan Image | — |
| ✓ MATCH | `PUT` | `/api/v1/locations/{id}/floor-plan/markers` | Update Floor Plan Markers | `lib/features/locations/data/locations_repository.dart:138` |

## Group (15 ops, 10 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/groups` | Get Group | `lib/features/settings/data/settings_repository.dart:89` |
| ✓ MATCH | `PUT` | `/api/v1/groups` | Update Group | `lib/features/settings/data/settings_repository.dart:89` |
| ✓ MATCH | `POST` | `/api/v1/groups` | Create Group | `lib/features/settings/data/settings_repository.dart:89` |
| ✓ MATCH | `DELETE` | `/api/v1/groups` | Delete Group | `lib/features/settings/data/settings_repository.dart:89` |
| ✓ MATCH | `GET` | `/api/v1/groups/all` | Get All Groups | `lib/features/settings/data/settings_repository.dart:73` |
| ✓ MATCH | `GET` | `/api/v1/groups/invitations` | Get All Group Invitations | `lib/features/settings/data/settings_repository.dart:136` |
| ✓ MATCH | `POST` | `/api/v1/groups/invitations` | Create Group Invitation | `lib/features/settings/data/settings_repository.dart:150` |
| ✓ MATCH | `POST` | `/api/v1/groups/invitations/{id}` | Accept Group Invitation | `lib/features/settings/data/settings_repository.dart:162` |
| ✓ MATCH | `DELETE` | `/api/v1/groups/invitations/{id}` | Delete Group Invitation | `lib/features/settings/data/settings_repository.dart:162` |
| ✗ MISS | `GET` | `/api/v1/groups/members` | Get All Group Members | — |
| ✗ MISS | `POST` | `/api/v1/groups/members` | Add User to Group | — |
| ✓ MATCH | `DELETE` | `/api/v1/groups/members/{user_id}` | Remove User from Group | `lib/features/settings/data/settings_repository.dart:118` |
| ✗ MISS | `PUT` | `/api/v1/groups/settings/require-2fa` | Update Group 2FA Requirement | — |
| ✗ MISS | `GET` | `/api/v1/groups/storage` | Get Group Storage Usage | — |
| ✗ MISS | `PUT` | `/api/v1/groups/storage` | Update Group Storage Limit | — |

## Item Maintenance (2 ops, 2 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/items/{id}/maintenance` | Get Maintenance Log | `lib/features/items/data/items_repository.dart:348` |
| ✓ MATCH | `POST` | `/api/v1/items/{id}/maintenance` | Create Maintenance Entry | `lib/features/items/data/items_repository.dart:348` |

## Item Templates (6 ops, 6 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/templates` | Get All Item Templates | `lib/features/templates/data/templates_repository.dart:24` |
| ✓ MATCH | `POST` | `/api/v1/templates` | Create Item Template | `lib/features/items/data/items_repository.dart:108` |
| ✓ MATCH | `GET` | `/api/v1/templates/{id}` | Get Item Template | `lib/features/templates/data/templates_repository.dart:70` |
| ✓ MATCH | `PUT` | `/api/v1/templates/{id}` | Update Item Template | `lib/features/templates/data/templates_repository.dart:60` |
| ✓ MATCH | `DELETE` | `/api/v1/templates/{id}` | Delete Item Template | `lib/features/templates/data/templates_repository.dart:70` |
| ✓ MATCH | `POST` | `/api/v1/templates/{id}/create-item` | Create Item from Template | `lib/features/templates/data/templates_repository.dart:88` |

## Items (24 ops, 12 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✗ MISS | `GET` | `/api/v1/assets/{id}` | Get Item by Asset ID | — |
| ✓ MATCH | `GET` | `/api/v1/items` | Query All Items | `lib/features/items/data/items_repository.dart:23` |
| ✓ MATCH | `POST` | `/api/v1/items` | Create Item | `lib/features/items/data/items_repository.dart:55` |
| ✓ MATCH | `POST` | `/api/v1/items/bulk-edit` | Bulk Edit Items | `lib/features/items/data/items_repository.dart:35` |
| ✓ MATCH | `GET` | `/api/v1/items/export` | Export Items | `lib/features/items/data/items_repository.dart:224` |
| ✗ MISS | `GET` | `/api/v1/items/fields` | Get All Custom Field Names | — |
| ✗ MISS | `GET` | `/api/v1/items/fields/values` | Get All Custom Field Values | — |
| ✓ MATCH | `POST` | `/api/v1/items/import` | Import Items | `lib/features/items/data/items_repository.dart:213` |
| ✓ MATCH | `GET` | `/api/v1/items/{id}` | Get Item | `lib/features/items/data/items_repository.dart:90` |
| ✓ MATCH | `PUT` | `/api/v1/items/{id}` | Update Item | `lib/features/items/data/items_repository.dart:67` |
| ✓ MATCH | `DELETE` | `/api/v1/items/{id}` | Delete Item | `lib/features/items/data/items_repository.dart:90` |
| ✓ MATCH | `PATCH` | `/api/v1/items/{id}` | Update Item | `lib/features/items/data/items_repository.dart:79` |
| ✓ MATCH | `GET` | `/api/v1/items/{id}/activity` | Get Item Activity Log | `lib/features/items/data/items_repository.dart:314` |
| ✗ MISS | `GET` | `/api/v1/items/{id}/condition-entries` | Get Condition History for Item | — |
| ✓ MATCH | `POST` | `/api/v1/items/{id}/duplicate` | Duplicate Item | `lib/features/items/data/items_repository.dart:97` |
| ✗ MISS | `GET` | `/api/v1/items/{id}/path` | Get the full path of an item | — |
| ✗ MISS | `GET` | `/api/v1/items/{id}/qrcode` | Get QR Code for Item | — |
| ✗ MISS | `GET` | `/api/v1/labelmaker/assets/{id}` | Get Asset label | — |
| ✓ MATCH | `GET` | `/api/v1/labelmaker/item/{id}` | Get Item label | `lib/core/api/printing_api_paths.dart:70` |
| ✗ MISS | `GET` | `/api/v1/products/search-from-barcode` | Search EAN from Barcode | — |
| ✗ MISS | `GET` | `/api/v1/qrcode` | Create QR Code | — |
| ✗ MISS | `GET` | `/api/v1/trash/items` | Get Trashed Items | — |
| ✗ MISS | `DELETE` | `/api/v1/trash/items/{id}/permanent` | Permanently Delete Trashed Item | — |
| ✗ MISS | `POST` | `/api/v1/trash/items/{id}/restore` | Restore Trashed Item | — |

## Items Attachments (4 ops, 4 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `POST` | `/api/v1/items/{id}/attachments` | Create Item Attachment | `lib/features/items/data/items_repository.dart:150` |
| ✓ MATCH | `GET` | `/api/v1/items/{id}/attachments/{attachment_id}` | Get Item Attachment | `lib/features/items/data/items_repository.dart:382` |
| ✓ MATCH | `PUT` | `/api/v1/items/{id}/attachments/{attachment_id}` | Update Item Attachment | `lib/features/items/data/items_repository.dart:172` |
| ✓ MATCH | `DELETE` | `/api/v1/items/{id}/attachments/{attachment_id}` | Delete Item Attachment | `lib/features/items/data/items_repository.dart:184` |

## Lending (5 ops, 4 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/items/{id}/lending` | Get Lending History for Item | `lib/features/items/data/items_repository.dart:276` |
| ✓ MATCH | `POST` | `/api/v1/items/{id}/lending` | Create Lending Record | `lib/features/items/data/items_repository.dart:276` |
| ✗ MISS | `GET` | `/api/v1/lending/active-count` | Get Active (unreturned) Lending Records for Group | — |
| ✓ MATCH | `DELETE` | `/api/v1/lending/{id}` | Delete Lending Record | `lib/features/items/data/items_repository.dart:301` |
| ✓ MATCH | `PATCH` | `/api/v1/lending/{id}/return` | Mark Lending Record as Returned | `lib/features/items/data/items_repository.dart:291` |

## Locations (7 ops, 6 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✗ MISS | `GET` | `/api/v1/labelmaker/location/{id}` | Get Location label | — |
| ✓ MATCH | `GET` | `/api/v1/locations` | Get All Locations | `lib/features/locations/data/locations_repository.dart:48` |
| ✓ MATCH | `POST` | `/api/v1/locations` | Create Location | `lib/features/locations/data/locations_repository.dart:63` |
| ✓ MATCH | `GET` | `/api/v1/locations/tree` | Get Locations Tree | `lib/features/locations/data/locations_repository.dart:21` |
| ✓ MATCH | `GET` | `/api/v1/locations/{id}` | Get Location | `lib/features/locations/data/locations_repository.dart:98` |
| ✓ MATCH | `PUT` | `/api/v1/locations/{id}` | Update Location | `lib/features/locations/data/locations_repository.dart:83` |
| ✓ MATCH | `DELETE` | `/api/v1/locations/{id}` | Delete Location | `lib/features/locations/data/locations_repository.dart:98` |

## MCP (2 ops, 0 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✗ MISS | `GET` | `/api/v1/mcp/config` | Get MCP configuration | — |
| ✗ MISS | `PUT` | `/api/v1/mcp/config` | Update MCP configuration | — |

## Maintenance (3 ops, 3 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/maintenance` | Query All Maintenance | `lib/features/dashboard/data/dashboard_repository.dart:47` |
| ✓ MATCH | `PUT` | `/api/v1/maintenance/{id}` | Update Maintenance Entry | `lib/features/items/data/items_repository.dart:363` |
| ✓ MATCH | `DELETE` | `/api/v1/maintenance/{id}` | Delete Maintenance Entry | `lib/features/items/data/items_repository.dart:373` |

## Notifications (14 ops, 9 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/notifications` | Get All User Notifications | `lib/features/notifications/data/notifications_repository.dart:26` |
| ✓ MATCH | `GET` | `/api/v1/notifications/log` | Get Notification Log | `lib/features/settings/data/settings_repository.dart:473` |
| ✓ MATCH | `DELETE` | `/api/v1/notifications/log` | Clear Notification Log | `lib/features/settings/data/settings_repository.dart:495` |
| ✗ MISS | `GET` | `/api/v1/notifications/log/export` | Export Notification Log as CSV | — |
| ✗ MISS | `POST` | `/api/v1/notifications/log/retry` | Retry Failed Notifications | — |
| ✓ MATCH | `POST` | `/api/v1/notifications/mark-all-read` | Mark All Notifications as Read | `lib/features/notifications/data/notifications_repository.dart:67` |
| ✓ MATCH | `GET` | `/api/v1/notifications/preferences` | Get Notification Preferences | `lib/features/notifications/data/notifications_repository.dart:75` |
| ✓ MATCH | `PUT` | `/api/v1/notifications/preferences` | Update Notification Preferences | `lib/features/notifications/data/notifications_repository.dart:90` |
| ✓ MATCH | `GET` | `/api/v1/notifications/triggers` | Get Notification Triggers | `lib/features/notifications/data/notifications_repository.dart:111` |
| ✓ MATCH | `PUT` | `/api/v1/notifications/triggers` | Update Notification Triggers | `lib/features/notifications/data/notifications_repository.dart:126` |
| ✗ MISS | `GET` | `/api/v1/notifications/unread-count` | Get Unread Notification Count | — |
| ✓ MATCH | `DELETE` | `/api/v1/notifications/{id}` | Delete Notification | `lib/features/notifications/data/notifications_repository.dart:60` |
| ✗ MISS | `GET` | `/api/v1/users/self/notification-channels` | Get Notification Channel Settings | — |
| ✗ MISS | `PUT` | `/api/v1/users/self/notification-channels` | Update Notification Channel Settings | — |

## Notifiers (5 ops, 5 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/notifiers` | Get Notifiers | `lib/features/settings/data/settings_repository.dart:228` |
| ✓ MATCH | `POST` | `/api/v1/notifiers` | Create Notifier | `lib/features/settings/data/settings_repository.dart:245` |
| ✓ MATCH | `POST` | `/api/v1/notifiers/test` | Test Notifier | `lib/features/settings/data/settings_repository.dart:280` |
| ✓ MATCH | `PUT` | `/api/v1/notifiers/{id}` | Update Notifier | `lib/features/settings/data/settings_repository.dart:264` |
| ✓ MATCH | `DELETE` | `/api/v1/notifiers/{id}` | Delete a Notifier | `lib/features/settings/data/settings_repository.dart:274` |

## Permissions (1 ops, 1 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/permissions` | Get All Permissions | `lib/features/settings/data/settings_repository.dart:179` |

## Public (2 ops, 2 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/landing-page` | Get Landing Page Content | `lib/core/api/auth_api_paths.dart:32` |
| ✓ MATCH | `GET` | `/api/v1/tiers` | Get Public Subscription Tiers | `lib/core/api/auth_api_paths.dart:31` |

## Reporting (2 ops, 2 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/reporting/bill-of-materials` | Export Bill of Materials | `lib/features/reports/data/reports_repository.dart:42` |
| ✓ MATCH | `GET` | `/api/v1/reporting/insurance` | Generate Insurance Report PDF | `lib/features/reports/data/reports_repository.dart:30` |

## Sharing (4 ops, 4 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/shared/{token}` | Get shared inventory | `lib/features/shared/data/shared_view_repository.dart:25` |
| ✓ MATCH | `GET` | `/api/v1/shares` | Get all share links | `lib/features/settings/data/settings_repository.dart:288` |
| ✓ MATCH | `POST` | `/api/v1/shares` | Create share link | `lib/features/settings/data/settings_repository.dart:301` |
| ✓ MATCH | `DELETE` | `/api/v1/shares/{id}` | Delete share link | `lib/features/settings/data/settings_repository.dart:315` |

## Statistics (7 ops, 4 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✗ MISS | `GET` | `/api/v1/groups/statistics` | Get Group Statistics | — |
| ✗ MISS | `GET` | `/api/v1/groups/statistics/locations` | Get Location Statistics | — |
| ✓ MATCH | `GET` | `/api/v1/groups/statistics/maintenance-costs` | Get Maintenance Costs by Month | `lib/features/dashboard/data/analytics_repository.dart:80` |
| ✓ MATCH | `GET` | `/api/v1/groups/statistics/most-expensive` | Get Most Expensive Items | `lib/features/dashboard/data/analytics_repository.dart:43` |
| ✓ MATCH | `GET` | `/api/v1/groups/statistics/purchase-price` | Get Purchase Price Statistics | `lib/features/dashboard/data/analytics_repository.dart:99` |
| ✗ MISS | `GET` | `/api/v1/groups/statistics/tags` | Get Tags Statistics | — |
| ✓ MATCH | `GET` | `/api/v1/groups/statistics/warranty-expiring` | Get Warranty Expiring Items | `lib/features/dashboard/data/analytics_repository.dart:58` |

## Subscription (9 ops, 3 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `POST` | `/api/v1/subscription/cancel` | Cancel Subscription | `lib/features/settings/data/settings_repository.dart:355` |
| ✓ MATCH | `POST` | `/api/v1/subscription/checkout` | Create Subscription Checkout Session | `lib/features/payments/data/payment_repository.dart:95` |
| ✗ MISS | `POST` | `/api/v1/subscription/portal` | Create Subscription Portal Session | — |
| ✗ MISS | `POST` | `/api/v1/subscription/self-assign` | Self-Assign Free Tier | — |
| ✗ MISS | `GET` | `/api/v1/subscription/tiers` | Get Available Subscription Tiers | — |
| ✓ MATCH | `GET` | `/api/v1/users/self/payments` | Get User Payment History | `lib/features/settings/data/settings_repository.dart:339` |
| ✗ MISS | `GET` | `/api/v1/users/self/subscription` | Get User Subscription | — |
| ✗ MISS | `PUT` | `/api/v1/users/self/subscription/renewal-reminder` | Update Renewal Reminder Preference | — |
| ✗ MISS | `GET` | `/api/v1/users/self/usage` | Get User Usage Summary | — |

## Subscriptions (23 ops, 15 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/subscriptions` | Get All Subscriptions | `lib/core/api/subscription_tracker_api_paths.dart:9` |
| ✓ MATCH | `POST` | `/api/v1/subscriptions` | Create Subscription | `lib/core/api/subscription_tracker_api_paths.dart:9` |
| ✓ MATCH | `POST` | `/api/v1/subscriptions/bulk/reminder` | Bulk Reminder | `lib/core/api/subscription_tracker_api_paths.dart:45` |
| ✓ MATCH | `GET` | `/api/v1/subscriptions/categories` | Get Subscription Categories | `lib/core/api/subscription_tracker_api_paths.dart:12` |
| ✗ MISS | `GET` | `/api/v1/subscriptions/dashboard-insights` | Dashboard Insights | — |
| ✓ MATCH | `POST` | `/api/v1/subscriptions/export` | Export Subscriptions | `lib/core/api/subscription_tracker_api_paths.dart:48` |
| ✗ MISS | `GET` | `/api/v1/subscriptions/monthly-history` | Get Monthly Expense History | — |
| ✓ MATCH | `GET` | `/api/v1/subscriptions/saved-views` | Get Saved Views | `lib/core/api/subscription_tracker_api_paths.dart:42` |
| ✓ MATCH | `POST` | `/api/v1/subscriptions/saved-views` | Save View | `lib/core/api/subscription_tracker_api_paths.dart:42` |
| ✗ MISS | `DELETE` | `/api/v1/subscriptions/saved-views/{key}` | Delete Saved View | — |
| ✓ MATCH | `GET` | `/api/v1/subscriptions/stats` | Get Subscription Stats | `lib/core/api/subscription_tracker_api_paths.dart:19` |
| ✓ MATCH | `GET` | `/api/v1/subscriptions/upcoming` | Get Upcoming Subscriptions | `lib/core/api/subscription_tracker_api_paths.dart:29` |
| ✓ MATCH | `GET` | `/api/v1/subscriptions/{id}` | Get Subscription | `lib/core/api/subscription_tracker_api_paths.dart:59` |
| ✓ MATCH | `PUT` | `/api/v1/subscriptions/{id}` | Update Subscription | `lib/core/api/subscription_tracker_api_paths.dart:59` |
| ✓ MATCH | `DELETE` | `/api/v1/subscriptions/{id}` | Delete Subscription | `lib/core/api/subscription_tracker_api_paths.dart:59` |
| ✓ MATCH | `POST` | `/api/v1/subscriptions/{id}/cancel` | Cancel Subscription | `lib/core/api/subscription_tracker_api_paths.dart:62` |
| ✗ MISS | `GET` | `/api/v1/subscriptions/{id}/documents` | Get Subscription Documents | — |
| ✗ MISS | `POST` | `/api/v1/subscriptions/{id}/documents` | Create Subscription Document | — |
| ✗ MISS | `DELETE` | `/api/v1/subscriptions/{id}/documents/{docID}` | Delete Subscription Document | — |
| ✗ MISS | `GET` | `/api/v1/subscriptions/{id}/insights` | Detail Insights | — |
| ✓ MATCH | `POST` | `/api/v1/subscriptions/{id}/pause` | Pause Subscription | `lib/core/api/subscription_tracker_api_paths.dart:69` |
| ✗ MISS | `POST` | `/api/v1/subscriptions/{id}/reactivate` | Reactivate Subscription | — |
| ✓ MATCH | `POST` | `/api/v1/subscriptions/{id}/resume` | Resume Subscription | `lib/core/api/subscription_tracker_api_paths.dart:72` |

## Tags (5 ops, 5 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `GET` | `/api/v1/tags` | Get All Tags | `lib/features/tags/data/tags_repository.dart:29` |
| ✓ MATCH | `POST` | `/api/v1/tags` | Create Tag | `lib/features/tags/data/tags_repository.dart:29` |
| ✓ MATCH | `GET` | `/api/v1/tags/{id}` | Get Tag | `lib/features/tags/data/tags_repository.dart:67` |
| ✓ MATCH | `PUT` | `/api/v1/tags/{id}` | Update Tag | `lib/features/tags/data/tags_repository.dart:45` |
| ✓ MATCH | `DELETE` | `/api/v1/tags/{id}` | Delete Tag | `lib/features/tags/data/tags_repository.dart:67` |

## User (11 ops, 7 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✓ MATCH | `PUT` | `/api/v1/users/change-password` | Change Password | `lib/features/settings/data/settings_repository.dart:53` |
| ✓ MATCH | `POST` | `/api/v1/users/register` | Register New User | `lib/core/api/auth_api_paths.dart:8` |
| ✓ MATCH | `GET` | `/api/v1/users/self` | Get User Self | `lib/core/api/auth_api_paths.dart:9` |
| ✓ MATCH | `PUT` | `/api/v1/users/self` | Update Account | `lib/features/settings/data/settings_repository.dart:35` |
| ✓ MATCH | `DELETE` | `/api/v1/users/self` | Delete Account | `lib/features/profile/data/security_repository.dart:150` |
| ✗ MISS | `GET` | `/api/v1/users/self/auth-links` | Get Linked Auth Accounts | — |
| ✓ MATCH | `DELETE` | `/api/v1/users/self/auth-links/{id}` | Unlink Auth Account | `lib/features/profile/data/security_repository.dart:125` |
| ✓ MATCH | `POST` | `/api/v1/users/self/auth-links/{slug}` | Initiate OAuth Account Linking | `lib/features/profile/data/security_repository.dart:134` |
| ✗ MISS | `GET` | `/api/v1/users/self/security-events` | Get Recent Security Events | — |
| ✗ MISS | `GET` | `/api/v1/users/self/sessions` | Get Active Sessions | — |
| ✗ MISS | `DELETE` | `/api/v1/users/self/sessions/{id}` | Revoke Session | — |

## Webhook (1 ops, 0 matched)

| Status | Method | Path | Summary | Flutter ref |
|--------|--------|------|---------|-------------|
| ✗ MISS | `POST` | `/api/v1/webhooks/stripe` | Stripe Webhook | — |

## INVENTED — Flutter-only paths (148 unique paths)

These paths are called by Flutter but have no match in the
Hoomi backend swagger spec. They likely belong to separate
module APIs (expenses, printing, pantry, utilities) or are
renamed endpoints that need fixing.

| Method | Path | Flutter ref |
|--------|------|-------------|
| `?` | `/api/v1/expenses/accounts` | `lib/core/api/expenses_api_paths.dart:7` |
| `?` | `/api/v1/expenses/accounts/{id}` | `lib/core/api/expenses_api_paths.dart:10` |
| `?` | `/api/v1/expenses/categories` | `lib/core/api/expenses_api_paths.dart:25` |
| `?` | `/api/v1/expenses/categories/{id}` | `lib/core/api/expenses_api_paths.dart:28` |
| `?` | `/api/v1/expenses/categories/reorder` | `lib/core/api/expenses_api_paths.dart:35` |
| `?` | `/api/v1/expenses/transactions` | `lib/core/api/expenses_api_paths.dart:38` |
| `?` | `/api/v1/expenses/transactions/{id}` | `lib/core/api/expenses_api_paths.dart:41` |
| `?` | `/api/v1/expenses/transactions/map` | `lib/core/api/expenses_api_paths.dart:56` |
| `?` | `/api/v1/expenses/tag-groups` | `lib/core/api/expenses_api_paths.dart:83` |
| `?` | `/api/v1/expenses/tag-groups/{id}` | `lib/core/api/expenses_api_paths.dart:86` |
| `?` | `/api/v1/expenses/tag-groups/reorder` | `lib/core/api/expenses_api_paths.dart:89` |
| `?` | `/api/v1/expenses/tags` | `lib/core/api/expenses_api_paths.dart:92` |
| `?` | `/api/v1/expenses/tags/{id}` | `lib/core/api/expenses_api_paths.dart:95` |
| `?` | `/api/v1/expenses/tags/reorder` | `lib/core/api/expenses_api_paths.dart:98` |
| `?` | `/api/v1/expenses/templates` | `lib/core/api/expenses_api_paths.dart:101` |
| `?` | `/api/v1/expenses/templates/match` | `lib/core/api/expenses_api_paths.dart:104` |
| `?` | `/api/v1/expenses/templates/{id}` | `lib/core/api/expenses_api_paths.dart:107` |
| `?` | `/api/v1/expenses/exchange-rates` | `lib/core/api/expenses_api_paths.dart:114` |
| `?` | `/api/v1/expenses/import/preview` | `lib/core/api/expenses_api_paths.dart:129` |
| `?` | `/api/v1/expenses/import/confirm` | `lib/core/api/expenses_api_paths.dart:132` |
| `?` | `/api/v1/expenses/import/batches` | `lib/core/api/expenses_api_paths.dart:135` |
| `?` | `/api/v1/expenses/import/rules` | `lib/core/api/expenses_api_paths.dart:142` |
| `?` | `/api/v1/expenses/import/rules/{id}` | `lib/core/api/expenses_api_paths.dart:145` |
| `?` | `/api/v1/expenses/import/template` | `lib/core/api/expenses_api_paths.dart:148` |
| `?` | `/api/v1/expenses/receipts/recognize` | `lib/core/api/expenses_api_paths.dart:151` |
| `?` | `/api/v1/expenses/statistics/monthly` | `lib/core/api/expenses_api_paths.dart:158` |
| `?` | `/api/v1/expenses/statistics/amounts` | `lib/core/api/expenses_api_paths.dart:165` |
| `?` | `/api/v1/expenses/statistics/sankey` | `lib/core/api/expenses_api_paths.dart:168` |
| `?` | `/api/v1/expenses/statistics/heatmap` | `lib/core/api/expenses_api_paths.dart:171` |
| `?` | `/api/v1/expenses/analysis-configs` | `lib/core/api/expenses_api_paths.dart:174` |
| `?` | `/api/v1/expenses/budgets` | `lib/core/api/expenses_api_paths.dart:185` |
| `?` | `/api/v1/expenses/budgets/{id}` | `lib/core/api/expenses_api_paths.dart:188` |
| `?` | `/api/v1/expenses/settings/format` | `lib/core/api/expenses_api_paths.dart:195` |
| `?` | `/api/v1/expenses/mcp` | `lib/core/api/expenses_api_paths.dart:198` |
| `?` | `/api/v1/food/items` | `lib/core/api/pantry_api_paths.dart:9` |
| `?` | `/api/v1/food/categories` | `lib/core/api/pantry_api_paths.dart:12` |
| `?` | `/api/v1/food/warnings` | `lib/core/api/pantry_api_paths.dart:15` |
| `?` | `/api/v1/food/warnings/check` | `lib/core/api/pantry_api_paths.dart:18` |
| `?` | `/api/v1/food/expiry-stats` | `lib/core/api/pantry_api_paths.dart:21` |
| `?` | `/api/v1/food/items/by-location` | `lib/core/api/pantry_api_paths.dart:24` |
| `?` | `/api/v1/food/audit` | `lib/core/api/pantry_api_paths.dart:27` |
| `?` | `/api/v1/food/barcode` | `lib/core/api/pantry_api_paths.dart:30` |
| `?` | `/api/v1/food/items/stats` | `lib/core/api/pantry_api_paths.dart:33` |
| `?` | `/api/v1/food/items/{id}` | `lib/core/api/pantry_api_paths.dart:36` |
| `?` | `/api/v1/food/items/{id}/consume` | `lib/core/api/pantry_api_paths.dart:39` |
| `?` | `/api/v1/food/items/{id}/batches` | `lib/core/api/pantry_api_paths.dart:42` |
| `?` | `/api/v1/food/categories/{id}` | `lib/core/api/pantry_api_paths.dart:49` |
| `?` | `/api/v1/supplies/items` | `lib/core/api/pantry_api_paths.dart:54` |
| `?` | `/api/v1/supplies/categories` | `lib/core/api/pantry_api_paths.dart:57` |
| `?` | `/api/v1/supplies/stats` | `lib/core/api/pantry_api_paths.dart:60` |
| `?` | `/api/v1/supplies/low-stock` | `lib/core/api/pantry_api_paths.dart:63` |
| `?` | `/api/v1/supplies/items/{id}` | `lib/core/api/pantry_api_paths.dart:66` |
| `?` | `/api/v1/supplies/items/{id}/restock` | `lib/core/api/pantry_api_paths.dart:69` |
| `?` | `/api/v1/supplies/items/{id}/batches` | `lib/core/api/pantry_api_paths.dart:72` |
| `?` | `/api/v1/supplies/categories/{id}` | `lib/core/api/pantry_api_paths.dart:79` |
| `?` | `/api/v1/shopping/lists` | `lib/core/api/pantry_api_paths.dart:84` |
| `?` | `/api/v1/shopping/stores` | `lib/core/api/pantry_api_paths.dart:87` |
| `?` | `/api/v1/shopping/templates` | `lib/core/api/pantry_api_paths.dart:90` |
| `?` | `/api/v1/shopping/analytics` | `lib/core/api/pantry_api_paths.dart:93` |
| `?` | `/api/v1/shopping/lists/{id}` | `lib/core/api/pantry_api_paths.dart:96` |
| `?` | `/api/v1/shopping/lists/{id}/items` | `lib/core/api/pantry_api_paths.dart:99` |
| `?` | `/api/v1/shopping/lists/{id}/complete` | `lib/core/api/pantry_api_paths.dart:110` |
| `?` | `/api/v1/shopping/stores/{id}` | `lib/core/api/pantry_api_paths.dart:121` |
| `?` | `/api/v1/shopping/stores/{id}/aisles` | `lib/core/api/pantry_api_paths.dart:124` |
| `?` | `/api/v1/shopping/templates/{id}` | `lib/core/api/pantry_api_paths.dart:139` |
| `?` | `/api/v1/shopping/lists/{id}/sse` | `lib/core/api/pantry_api_paths.dart:142` |
| `?` | `/api/v1/shopping/items/{id}/move` | `lib/core/api/pantry_api_paths.dart:157` |
| `?` | `/api/v1/recipes` | `lib/core/api/pantry_api_paths.dart:166` |
| `?` | `/api/v1/recipes/categories` | `lib/core/api/pantry_api_paths.dart:169` |
| `?` | `/api/v1/recipes/tags` | `lib/core/api/pantry_api_paths.dart:172` |
| `?` | `/api/v1/recipes/import` | `lib/core/api/pantry_api_paths.dart:175` |
| `?` | `/api/v1/recipes/search` | `lib/core/api/pantry_api_paths.dart:178` |
| `?` | `/api/v1/recipes/{id}` | `lib/core/api/pantry_api_paths.dart:181` |
| `?` | `/api/v1/recipes/{id}/ingredients` | `lib/core/api/pantry_api_paths.dart:184` |
| `?` | `/api/v1/recipes/{id}/steps` | `lib/core/api/pantry_api_paths.dart:191` |
| `?` | `/api/v1/recipes/{id}/steps/reorder` | `lib/core/api/pantry_api_paths.dart:198` |
| `?` | `/api/v1/recipes/{id}/photos` | `lib/core/api/pantry_api_paths.dart:205` |
| `?` | `/api/v1/recipes/{id}/tags` | `lib/core/api/pantry_api_paths.dart:220` |
| `?` | `/api/v1/recipes/{id}/favorite` | `lib/core/api/pantry_api_paths.dart:227` |
| `?` | `/api/v1/recipes/{id}/readiness` | `lib/core/api/pantry_api_paths.dart:230` |
| `?` | `/api/v1/recipes/{id}/related` | `lib/core/api/pantry_api_paths.dart:233` |
| `?` | `/api/v1/recipes/categories/{id}` | `lib/core/api/pantry_api_paths.dart:244` |
| `?` | `/api/v1/recipes/tags/{id}` | `lib/core/api/pantry_api_paths.dart:247` |
| `?` | `/api/v1/meal-plans` | `lib/core/api/pantry_api_paths.dart:252` |
| `?` | `/api/v1/meal-plans/{id}` | `lib/core/api/pantry_api_paths.dart:255` |
| `?` | `/api/v1/sse/token` | `lib/core/api/pantry_api_paths.dart:270` |
| `?` | `/api/v1/utilities/meters` | `lib/core/api/utilities_api_paths.dart:6` |
| `?` | `/api/v1/utilities/meters/{id}` | `lib/core/api/utilities_api_paths.dart:9` |
| `?` | `/api/v1/utilities/payments/{id}` | `lib/core/api/utilities_api_paths.dart:32` |
| `?` | `/api/v1/utilities/ingest` | `lib/core/api/utilities_api_paths.dart:63` |
| `?` | `/api/v1/subscriptions/calendar` | `lib/core/api/subscription_tracker_api_paths.dart:26` |
| `?` | `/api/v1/subscriptions/budgets` | `lib/core/api/subscription_tracker_api_paths.dart:36` |
| `?` | `/api/v1/subscriptions/tags` | `lib/core/api/subscription_tracker_api_paths.dart:39` |
| `?` | `/api/v1/printing/materials` | `lib/core/api/printing_api_paths.dart:11` |
| `?` | `/api/v1/printing/materials/{id}` | `lib/core/api/printing_api_paths.dart:14` |
| `?` | `/api/v1/printing/spools` | `lib/core/api/printing_api_paths.dart:19` |
| `?` | `/api/v1/printing/spools/low` | `lib/core/api/printing_api_paths.dart:22` |
| `?` | `/api/v1/printing/spools/{id}` | `lib/core/api/printing_api_paths.dart:25` |
| `?` | `/api/v1/printing/jobs/{id}` | `lib/core/api/printing_api_paths.dart:38` |
| `?` | `/api/v1/printing/stats` | `lib/core/api/printing_api_paths.dart:43` |
| `?` | `/api/v1/printing/analytics/summary` | `lib/core/api/printing_api_paths.dart:46` |
| `?` | `/api/v1/printing/analytics/time` | `lib/core/api/printing_api_paths.dart:59` |
| `?` | `/api/v1/printing/analytics/costs` | `lib/core/api/printing_api_paths.dart:62` |
| `?` | `/api/v1/labelmaker/spool/{id}` | `lib/core/api/printing_api_paths.dart:67` |
| `?` | `/api/v1/labelmaker/asset/{id}` | `lib/core/api/printing_api_paths.dart:73` |
| `?` | `/api/v1/printing/manufacturers` | `lib/core/api/printing_api_paths.dart:78` |
| `?` | `/api/v1/printing/extra-field-defs` | `lib/core/api/printing_api_paths.dart:93` |
| `?` | `/api/v1/printing/printers` | `lib/core/api/printing_api_paths.dart:101` |
| `?` | `/api/v1/printing/printers/{id}` | `lib/core/api/printing_api_paths.dart:103` |
| `?` | `/api/v1/printing/printers/test` | `lib/core/api/printing_api_paths.dart:108` |
| `?` | `/api/v1/printing/printers/{id}/test` | `lib/core/api/printing_api_paths.dart:110` |
| `?` | `/api/v1/printing/settings` | `lib/core/api/printing_api_paths.dart:117` |
| `?` | `/api/v1/printing/dashboard-config` | `lib/core/api/printing_api_paths.dart:119` |
| `?` | `/api/v1/printing/backup/export` | `lib/core/api/printing_api_paths.dart:123` |
| `?` | `/api/v1/printing/backup/import` | `lib/core/api/printing_api_paths.dart:125` |
| `?` | `/api/v1/printing/spools/bulk` | `lib/core/api/printing_api_paths.dart:129` |
| `?` | `/api/v1/printing/spools/batch` | `lib/core/api/printing_api_paths.dart:131` |
| `?` | `/api/v1/users/self/webauthn` | `lib/core/api/auth_api_paths.dart:28` |
| `POST` | `/api/v1/ocr/receipt` | `lib/features/items/data/items_repository.dart:196` |
| `POST` | `/api/v1/templates/{id}/duplicate` | `lib/features/templates/data/templates_repository.dart:75` |
| `PUT` | `/api/v1/admin/users/{id}/block` | `lib/features/admin/data/admin_repository.dart:47` |
| `PUT` | `/api/v1/admin/users/{id}/unblock` | `lib/features/admin/data/admin_repository.dart:54` |
| `DELETE` | `/api/v1/admin/users/{id}` | `lib/features/admin/data/admin_repository.dart:61` |
| `GET` | `/api/v1/admin/unblock-requests` | `lib/features/admin/data/admin_repository.dart:80` |
| `PUT` | `/api/v1/admin/unblock-requests/{id}/approve` | `lib/features/admin/data/admin_repository.dart:94` |
| `PUT` | `/api/v1/admin/mcp/config` | `lib/features/admin/data/admin_repository.dart:332` |
| `GET` | `/api/v1/admin/backups` | `lib/features/admin/data/admin_repository.dart:341` |
| `DELETE` | `/api/v1/admin/backups/{id}` | `lib/features/admin/data/admin_repository.dart:387` |
| `GET` | `/api/v1/admin/backups/schedules` | `lib/features/admin/data/admin_repository.dart:396` |
| `DELETE` | `/api/v1/admin/backups/schedules/{id}` | `lib/features/admin/data/admin_repository.dart:431` |
| `GET` | `/api/v1/admin/modules` | `lib/features/admin/data/admin_repository.dart:440` |
| `GET` | `/api/v1/admin/users` | `lib/features/admin/data/admin_repository.dart:26` |
| `PUT` | `/api/v1/admin/users/{id}/role` | `lib/features/admin/data/admin_repository.dart:68` |
| `PUT` | `/api/v1/admin/unblock-requests/{id}/deny` | `lib/features/admin/data/admin_repository.dart:101` |
| `POST` | `/api/v1/admin/subscription/users/bulk` | `lib/features/admin/data/admin_repository.dart:191` |
| `POST` | `/api/v1/admin/backups/export` | `lib/features/admin/data/admin_repository.dart:352` |
| `POST` | `/api/v1/admin/backups/import` | `lib/features/admin/data/admin_repository.dart:373` |
| `PUT` | `/api/v1/admin/modules/{id}` | `lib/features/admin/data/admin_repository.dart:451` |
| `GET` | `/api/v1/groups/members/details` | `lib/features/settings/data/settings_repository.dart:104` |
| `GET` | `/api/v1/roles` | `lib/features/settings/data/settings_repository.dart:170` |
| `DELETE` | `/api/v1/roles/{id}` | `lib/features/settings/data/settings_repository.dart:221` |
| `GET` | `/api/v1/trash` | `lib/features/settings/data/settings_repository.dart:392` |
| `POST` | `/api/v1/trash/{id}/restore` | `lib/features/settings/data/settings_repository.dart:407` |
| `POST` | `/api/v1/utils/{id}` | `lib/features/settings/data/settings_repository.dart:418` |
| `PUT` | `/api/v1/groups/members/{id}/role` | `lib/features/settings/data/settings_repository.dart:125` |
| `GET` | `/api/v1/auth/providers` | `lib/features/auth/data/auth_repository.dart:114` |
| `POST` | `/api/v1/users/forgot-password` | `lib/features/auth/data/auth_repository.dart:133` |
| `POST` | `/api/v1/users/self/unblock-request` | `lib/features/auth/data/auth_repository.dart:143` |


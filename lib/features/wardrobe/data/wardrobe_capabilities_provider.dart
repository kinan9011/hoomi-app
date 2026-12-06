// Wardrobe presentation-gating capabilities — derived from the active
// user's ACTIVE-GROUP role and published permissions, never from the
// global `isOwnerProvider` claim (that decodes the JWT's `is_owner` field,
// which is unrelated to Wardrobe ownership; Wardrobe ownership is tied to
// the active group's role).
//
// Every Phase 0 fixture confirms `requireWardrobeOwner` (backend) reads the
// active-group role via `services.UseGroupRoleCtx`, checking for exactly
// the string `"Owner"` — see `docs/wardrobe/CONTRACT.md`'s "resolved"
// blockers. `AuthUser.groupRole` mirrors that same active-group role, so it
// is the correct client-side signal to mirror the backend's write gate.
//
// This provider is presentation-only. It must never be treated as the
// source of truth for authorization — the backend's own 403 response
// remains final regardless of what this provider reports (see the plan's
// anti-pattern guard: "do not let presentation gating replace backend
// authorization").

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';

/// Named, typed Wardrobe capabilities for gating UI affordances. Every
/// `canManage*` flag mirrors a `requireWardrobeOwner`-gated route family;
/// `canRead` mirrors the many routes with no owner check at all (any
/// authenticated group member).
class WardrobeCapabilities {
  const WardrobeCapabilities({
    required this.canRead,
    required this.canManageItems,
    required this.canManageLifecycle,
    required this.canManagePlanning,
    required this.canManageSharing,
    required this.canManageAI,
  });

  /// No group membership at all — every capability is denied.
  static const none = WardrobeCapabilities(
    canRead: false,
    canManageItems: false,
    canManageLifecycle: false,
    canManagePlanning: false,
    canManageSharing: false,
    canManageAI: false,
  );

  /// Any authenticated group member can read: items/search/location/media
  /// listing, timeline, wear/cost-per-wear dashboards, care/wash/damage
  /// reads, lending/borrowing active lists, looks/rules/sets/calendar/
  /// reports listing — none of these routes call `requireWardrobeOwner`.
  final bool canRead;

  /// Gates item create/update/delete, photo upload/patch/delete/cutout,
  /// location move, saved-view writes, and manual status/wear-log writes
  /// (Core MVP slice, all owner-only per Phase 0).
  final bool canManageItems;

  /// Gates care/wash/damage-note writes and lend/return/borrow writes
  /// (Lifecycle slice, all owner-only per Phase 0).
  final bool canManageLifecycle;

  /// Gates looks/rules create/update/delete/clone/swap and calendar plan
  /// create/update/delete (Planning slice, all owner-only per Phase 0).
  /// Reports are never owner-gated — they are covered by [canRead].
  final bool canManagePlanning;

  /// Gates owner share create/revoke (Wave 6).
  final bool canManageSharing;

  /// Gates AI provider settings (owner-only PUT/test) and every AI action
  /// that mutates data (accept/reject/undo proposals and suggestions,
  /// submit a perception batch, create a suggestion) — Wave 7. Members
  /// without this flag can still open the AI inbox/audit screens read-only
  /// via [canRead] — the backend enforces no role check at all on those
  /// GETs (ai.md), matching every other read-only Wardrobe surface.
  final bool canManageAI;
}

/// Builds [WardrobeCapabilities] from the active user's `groupRole` (exact
/// match against the backend's own `"Owner"` check) with an explicit
/// permission-string escape hatch (`wardrobe:manage_*`) for future custom
/// role systems — but the group-role check alone already matches what the
/// backend actually enforces today, so a denial here is not a workaround
/// for backend authorization; it mirrors it.
final wardrobeCapabilitiesProvider = Provider<WardrobeCapabilities>((ref) {
  final AuthUser? user = ref.watch(authControllerProvider).user;
  if (user == null) {
    return WardrobeCapabilities.none;
  }

  // Backend `requireWardrobeOwner` also accepts "superuser" (instance
  // superusers hold every permission in every group).
  final bool isGroupOwner =
      user.isSuperuser ||
      user.groupRole == 'Owner' ||
      user.groupRole == 'superuser';
  bool manage(String action) => isGroupOwner || user.can('wardrobe:$action');

  return WardrobeCapabilities(
    canRead: true,
    canManageItems: manage('manage_items'),
    canManageLifecycle: manage('manage_lifecycle'),
    canManagePlanning: manage('manage_planning'),
    canManageSharing: manage('manage_sharing'),
    canManageAI: manage('manage_ai'),
  );
});

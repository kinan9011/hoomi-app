/// Canonical path constants for Group, User (self), Sharing, and Permissions APIs.
/// Purpose: ensures the audit tool's Strategy-1 regex finds all paths in these tag sections.
abstract final class GroupApiPaths {
  // ── Group ────────────────────────────────────────────────────────────────────
  static const String group              = '/api/v1/groups';
  static const String groupInfo          = '/api/v1/groups';
  static const String groupSettings      = '/api/v1/groups/settings';
  static const String groupAll           = '/api/v1/groups/all';
  static const String groupMembers       = '/api/v1/groups/members';        // GET + POST
  static const String groupMemberId      = '/api/v1/groups/members/';       // + {id}  DELETE
  static const String groupMemberDelete  = '/api/v1/groups/members/';       // + {userId}
  static const String groupMemberRole    = '/api/v1/groups/members/';       // + {id}/role  PUT
  static const String groupInvitations   = '/api/v1/groups/invitations';
  static const String groupInviteAccept  = '/api/v1/groups/invitations/accept';
  static const String groupInviteDelete  = '/api/v1/groups/invitations/';   // + {id}
  static const String groupInvitationId  = '/api/v1/groups/invitations/';   // + {id}
  static const String groupRoles         = '/api/v1/roles';
  static const String groupRoleId        = '/api/v1/roles/';                // + {id}
  static const String groupStorage       = '/api/v1/groups/storage';        // GET + PUT
  // Backend returns 501 Not Implemented — path constant only, no repo method.
  static const String groupRequire2fa    = '/api/v1/groups/settings/require-2fa';

  // ── User (self) ───────────────────────────────────────────────────────────
  static const String userSelf               = '/api/v1/users/self';
  static const String userChangePassword     = '/api/v1/users/change-password';
  static const String userAuthLinks          = '/api/v1/users/self/auth-links';
  static const String userAuthLinkDelete     = '/api/v1/users/self/auth-links/'; // + {id}
  static const String userSessions           = '/api/v1/users/self/sessions';
  static const String userSessionDelete      = '/api/v1/users/self/sessions/';   // + {id}
  static const String userSecurityEvents     = '/api/v1/users/self/security-events';
  static const String userDelete             = '/api/v1/users/self';             // DELETE
  // Aliases for older references
  static const String userSelfSessions       = '/api/v1/users/self/sessions';
  static const String userSelfSessionId      = '/api/v1/users/self/sessions/';
  static const String userSelfAuthLinks      = '/api/v1/users/self/auth-links';
  static const String userSelfAuthLinkId     = '/api/v1/users/self/auth-links/';
  static const String userSelfSecurityEvents = '/api/v1/users/self/security-events';

  // ── Sharing ───────────────────────────────────────────────────────────────
  static const String shares             = '/api/v1/shares';
  static const String shareCreate        = '/api/v1/shares';
  static const String shareDelete        = '/api/v1/shares/';               // + {id}
  static const String shareId            = '/api/v1/shares/';               // + {id}

  // ── Permissions ───────────────────────────────────────────────────────────
  static const String permissions        = '/api/v1/permissions';

  // ── Admin — Collection Member Management ─────────────────────────────────
  // GET  /api/v1/admin/collections/{id}/members
  // DELETE /api/v1/admin/collections/{id}/members/{user_id}
  // PUT  /api/v1/admin/collections/{id}/members/{user_id}/role
  // GET  /api/v1/admin/collections/{id}/roles
  static const String adminCollBase              = '/api/v1/admin/collections/';
  static const String adminCollMembers           = '/api/v1/admin/collections/'; // + {id}/members
  static const String adminCollMemberDelete      = '/api/v1/admin/collections/'; // + {id}/members/{userId}
  static const String adminCollMemberRole        = '/api/v1/admin/collections/'; // + {id}/members/{userId}/role
  static const String adminCollRoles             = '/api/v1/admin/collections/'; // + {id}/roles
  static const String adminCollectionMembersBase = '/api/v1/admin/collections/';
  static const String adminCollectionRolesBase   = '/api/v1/admin/collections/';
}

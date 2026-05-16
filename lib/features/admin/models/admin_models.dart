/// Plain Dart model classes for admin panel — no freezed, no JSON yet.
/// Stub classes for TDD phase 26 RED baseline.

class AdminUser {
  const AdminUser({
    required this.id,
    required this.name,
    required this.email,
    required this.isBlocked,
    required this.isSuperuser,
    required this.role,
  });

  final String id;
  final String name;
  final String email;
  final bool isBlocked;
  final bool isSuperuser;
  final String role;
}

class PaginatedUsers {
  const PaginatedUsers({
    required this.items,
    required this.total,
    required this.page,
    required this.pageSize,
  });

  final List<AdminUser> items;
  final int total;
  final int page;
  final int pageSize;
}

class UnblockRequest {
  const UnblockRequest({
    required this.id,
    required this.userName,
    required this.userEmail,
    required this.reason,
    required this.createdAt,
  });

  final String id;
  final String userName;
  final String userEmail;
  final String reason;
  final DateTime createdAt;
}

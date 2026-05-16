// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_models.freezed.dart';
part 'settings_models.g.dart';

/// Request body for PUT /api/v1/users/self.
/// Backend requires both name and email even for name-only updates.
@freezed
class UserUpdateRequest with _$UserUpdateRequest {
  const factory UserUpdateRequest({
    required String name,
    required String email,
  }) = _UserUpdateRequest;

  factory UserUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateRequestFromJson(json);
}

/// Group/collection info returned by GET /api/v1/groups.
@freezed
class GroupInfo with _$GroupInfo {
  const factory GroupInfo({
    required String id,
    required String name,
    required String currency,
    required int warrantyAlertDays,
  }) = _GroupInfo;

  factory GroupInfo.fromJson(Map<String, dynamic> json) =>
      _$GroupInfoFromJson(json);
}

/// A member of a group returned by GET /api/v1/groups/members.
@freezed
class GroupMember with _$GroupMember {
  const factory GroupMember({
    required String id,
    required String name,
    required String email,
    required String role,
    required DateTime joinedAt,
  }) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);
}

/// An invitation to a group returned by GET /api/v1/groups/invitations.
@freezed
class GroupInvitation with _$GroupInvitation {
  const factory GroupInvitation({
    required String id,
    required String token,
    required String role,
    required DateTime createdAt,
    DateTime? expiresAt,
  }) = _GroupInvitation;

  factory GroupInvitation.fromJson(Map<String, dynamic> json) =>
      _$GroupInvitationFromJson(json);
}

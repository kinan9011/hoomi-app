// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'mcp_models.freezed.dart';
part 'mcp_models.g.dart';

/// MCP (Model Context Protocol) server configuration returned by
/// GET /api/v1/mcp/config (Phase 118).
@freezed
class McpConfig with _$McpConfig {
  const factory McpConfig({
    @Default(false) bool enabled,
    @Default('read') String accessLevel,
    @Default(false) bool adminOperations,
    @Default({}) Map<String, dynamic> modules,
    @Default(0) int version,
  }) = _McpConfig;

  factory McpConfig.fromJson(Map<String, dynamic> json) =>
      _$McpConfigFromJson(json);
}

// Repository contract tests for WardrobeAiRepository. Mirrors the recording
// HttpClientAdapter pattern in wardrobe_items_repository_test.dart.

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_ai_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_ai_models.dart';

class _CapturedRequest {
  const _CapturedRequest({
    required this.path,
    required this.method,
    required this.queryParameters,
    this.body,
  });

  final String path;
  final String method;
  final Map<String, dynamic> queryParameters;
  final Object? body;
}

class _RecordingAdapter implements HttpClientAdapter {
  _CapturedRequest? lastRequest;
  int statusCode = 200;
  Object? responseData;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = _CapturedRequest(
      path: options.path,
      method: options.method,
      queryParameters: Map<String, dynamic>.from(options.queryParameters),
      body: options.data,
    );
    final payload = responseData == null ? '' : jsonEncode(responseData);
    return ResponseBody.fromString(
      payload,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  late Dio dio;
  late _RecordingAdapter adapter;
  late WardrobeAiRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    repository = WardrobeAiRepository(dio);
  });

  group('settings', () {
    test(
      'fetchSettings decodes credential_storage_available and never a key',
      () async {
        adapter.responseData = {
          'provider': 'codex_chatgpt_web',
          'base_url': 'https://chatgpt.example',
          'api_key_configured': true,
          'model': 'gpt-5-thinking',
          'request_timeout_seconds': 90,
          'provider_enabled': true,
          'generative_enabled': false,
          'perception_enabled': false,
          'last_check': {'status': 'ready'},
          'credential_storage_available': true,
        };

        final settings = await repository.fetchSettings();

        expect(adapter.lastRequest?.method, 'GET');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/ai/settings');
        expect(settings.apiKeyConfigured, isTrue);
        expect(settings.credentialStorageAvailable, isTrue);
      },
    );

    test(
      'updateSettings PUT sends every field — a full replace, never a patch',
      () async {
        adapter.responseData = {
          'provider': 'codex_chatgpt_web',
          'base_url': 'https://chatgpt.example',
          'api_key_configured': true,
          'model': 'gpt-5-thinking',
          'request_timeout_seconds': 90,
          'provider_enabled': true,
          'generative_enabled': true,
          'perception_enabled': false,
          'last_check': {'status': 'never'},
          'credential_storage_available': true,
        };

        await repository.updateSettings(
          const WardrobeAiSettingsUpdate(
            provider: 'codex_chatgpt_web',
            baseUrl: 'https://chatgpt.example',
            apiKey: 'sk-secret',
            model: 'gpt-5-thinking',
            requestTimeoutSeconds: 90,
            providerEnabled: true,
            generativeEnabled: true,
            perceptionEnabled: false,
          ),
        );

        expect(adapter.lastRequest?.method, 'PUT');
        final body = adapter.lastRequest?.body as Map<String, dynamic>;
        expect(body['base_url'], 'https://chatgpt.example');
        expect(body['api_key'], 'sk-secret');
        expect(body['model'], 'gpt-5-thinking');
        expect(body['request_timeout_seconds'], 90);
        expect(body['provider_enabled'], true);
        expect(body['generative_enabled'], true);
        expect(body['perception_enabled'], false);
      },
    );

    test(
      'testSettings parses the 422 "not ready" body as a normal result, not an error',
      () async {
        adapter.statusCode = 422;
        adapter.responseData = {
          'status': 'error',
          'error_code': 'invalid_api_key',
          'models': [],
          'selected_model_available': false,
          'live_prompt': 'not_run',
          'live_prompt_error_code': '',
          'persisted': false,
        };

        final result = await repository.testSettings(
          const WardrobeAiConnectionTestRequest(),
        );

        expect(result.status, 'error');
        expect(result.errorCode, 'invalid_api_key');
        expect(result.persisted, isFalse);
      },
    );

    test('testSettings parses a 200 "ready" body with models', () async {
      adapter.statusCode = 200;
      adapter.responseData = {
        'status': 'ready',
        'error_code': '',
        'models': [
          {'id': 'gpt-5-thinking', 'display_name': 'GPT-5 Thinking'},
        ],
        'selected_model_available': true,
        'live_prompt': 'not_run',
        'live_prompt_error_code': '',
        'persisted': true,
      };

      final result = await repository.testSettings(
        const WardrobeAiConnectionTestRequest(),
      );

      expect(result.status, 'ready');
      expect(result.models.single.displayName, 'GPT-5 Thinking');
      expect(result.selectedModelAvailable, isTrue);
    });
  });

  group('feature flags', () {
    test('setPerceptionFlag PUTs a single-field body', () async {
      adapter.responseData = {'enabled': true};
      await repository.setPerceptionFlag(true);

      expect(adapter.lastRequest?.method, 'PUT');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/perception/flag');
      expect(adapter.lastRequest?.body, {'enabled': true});
    });

    test('setSuggestionsFlag PUTs a single-field body', () async {
      adapter.responseData = {'enabled': false};
      await repository.setSuggestionsFlag(false);

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/suggestions/flag');
      expect(adapter.lastRequest?.body, {'enabled': false});
    });

    test('fetchSuggestionsFlag decodes per_kind stats', () async {
      adapter.responseData = {
        'enabled': true,
        'per_kind': [
          {
            'kind': 'outfit_idea',
            'accept_rate': 0.0,
            'total_30d': 0,
            'below_threshold': false,
          },
        ],
      };
      final flag = await repository.fetchSuggestionsFlag();
      expect(flag.perKind.single.kind, 'outfit_idea');
    });
  });

  group('perception', () {
    test(
      'submitPerceptionBatch serializes RawProposal with capitalized Go '
      'field names — the backend struct has no json tags at all (ai.md)',
      () async {
        adapter.statusCode = 503;
        try {
          await repository.submitPerceptionBatch(
            const WardrobePerceptionSubmitRequest(
              itemId: 'item-1',
              batchKind: 'photo',
              proposals: [
                WardrobeRawProposal(
                  source: 'vision_classify',
                  fieldKey: 'category',
                  value: 'jacket',
                  confidence: 0.8,
                  provider: 'codex',
                  modelVersion: 'v1',
                  aiShareableUsed: true,
                ),
              ],
            ),
          );
        } catch (_) {
          // A 503 maps to ServerException — expected on the installed
          // host; the request body is what this test actually checks.
        }

        final body = adapter.lastRequest?.body as Map<String, dynamic>;
        final proposal = (body['proposals'] as List).single as Map;
        expect(proposal.containsKey('Source'), isTrue);
        expect(proposal.containsKey('FieldKey'), isTrue);
        expect(proposal.containsKey('AIShareableUsed'), isTrue);
        expect(proposal.containsKey('field_key'), isFalse);
      },
    );

    test('a 503 submit maps to ServerException', () async {
      adapter.statusCode = 503;
      adapter.responseData = {'error': 'perception_runner_unavailable'};

      await expectLater(
        repository.submitPerceptionBatch(
          const WardrobePerceptionSubmitRequest(
            itemId: 'item-1',
            batchKind: 'photo',
            proposals: [],
          ),
        ),
        throwsA(isA<ServerException>()),
      );
    });

    test('fetchPerceptionProposals unwraps the "proposals" envelope', () async {
      adapter.responseData = {
        'proposals': [
          {
            'id': 'p1',
            'item_id': 'item-1',
            'source': 'vision_classify',
            'field_key': 'category',
            'value': 'jacket',
            'confidence': 0.8,
            'provider': 'codex',
            'model_version': 'v1',
            'ai_shareable_used': true,
            'status': 'pending',
            'created_at': '2026-09-28T10:00:00Z',
          },
        ],
      };
      final proposals = await repository.fetchPerceptionProposals();
      expect(proposals.single.fieldKey, 'category');
    });

    test('acceptPerceptionProposal POSTs to the accept sub-route', () async {
      adapter.responseData = {'accepted': true};
      await repository.acceptPerceptionProposal('p1');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/perception/proposals/p1/accept',
      );
    });
  });

  group('generative suggestions', () {
    test(
      'createSuggestion 409 maps to ConflictException (host flag off)',
      () async {
        adapter.statusCode = 409;
        adapter.responseData = {'error': 'generative_disabled'};

        await expectLater(
          repository.createSuggestion(
            const WardrobeSuggestionCreateRequest(kind: 'outfit_idea'),
          ),
          throwsA(isA<ConflictException>()),
        );
      },
    );

    test(
      'createSuggestion 422 maps to ValidationException (duplicate kind+seed)',
      () async {
        adapter.statusCode = 422;
        adapter.responseData = {'error': 'duplicate suggestion request'};

        await expectLater(
          repository.createSuggestion(
            const WardrobeSuggestionCreateRequest(kind: 'outfit_idea'),
          ),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test('fetchSuggestions unwraps the "suggestions" envelope', () async {
      adapter.responseData = {
        'suggestions': [
          {
            'id': 's1',
            'group_id': 'g1',
            'kind': 'outfit_idea',
            'payload': {'items': []},
            'reasoning': 'because',
            'apply_kind': 'create_look',
            'status': 'pending',
            'provider': 'codex',
            'model_version': 'v1',
            'manifest_version': 'v1',
            'correlation_id': 'c1',
            'created_at': '2026-09-28T10:00:00Z',
          },
        ],
      };
      final suggestions = await repository.fetchSuggestions();
      expect(suggestions.single.kind, 'outfit_idea');
    });

    test('fetchSuggestionAudit unwraps the "audit" envelope', () async {
      adapter.responseData = {
        'audit': [
          {
            'id': 'a1',
            'kind': 'outfit_idea',
            'provider': 'codex',
            'model_version': 'v1',
            'prompt_hash': 'h1',
            'input_bytes': 100,
            'duration_ms': 50,
            'status': 'ok',
            'correlation_id': 'c1',
            'occurred_at': '2026-09-28T10:00:00Z',
          },
        ],
      };
      final audit = await repository.fetchSuggestionAudit();
      expect(audit.single.provider, 'codex');
    });
  });
}

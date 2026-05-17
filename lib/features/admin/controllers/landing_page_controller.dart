import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class LandingPageState {
  const LandingPageState({required this.content, this.sectionError, this.isSubmitting = false});

  const LandingPageState.initial()
      : content = const AsyncLoading(),
        sectionError = null,
        isSubmitting = false;

  final AsyncValue<LandingPageContent> content;
  final String? sectionError;
  final bool isSubmitting;

  LandingPageState copyWith({
    AsyncValue<LandingPageContent>? content,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
  }) {
    return LandingPageState(
      content: content ?? this.content,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

final landingPageControllerProvider =
    StateNotifierProvider<LandingPageController, LandingPageState>(
      (ref) => LandingPageController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class LandingPageController extends StateNotifier<LandingPageState> {
  LandingPageController({required AdminRepository repository})
      : _repository = repository,
        super(const LandingPageState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    throw UnimplementedError();
  }

  Future<void> save(String content) async {
    throw UnimplementedError();
  }
}

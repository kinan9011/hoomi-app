import '../../../core/api/app_exception.dart';
import 'models/printing_models.dart';

/// HTTP 409 from `POST /printing/external/filaments/{id}/import` when the
/// group already has a filament with the same name. The backend echoes the
/// attempted [candidate] (parsed as a [CatalogCandidate]) and the
/// already-stored [existing] (parsed as a full [FilamentOut]) so the UI can
/// let the user open the existing filament or resubmit with a renamed
/// override. Distinct from the generic [ConflictException] because the
/// callers in the import sheet need both the candidate and the existing
/// payload — not just a message. Lives in the printing feature (not
/// `core/api/app_exception.dart`) to keep core free of feature imports.
class FilamentNameConflictException extends AppException {
  const FilamentNameConflictException({
    required super.message,
    required this.externalId,
    required this.candidate,
    required this.existing,
    super.code,
    super.details,
  });

  final String externalId;
  final CatalogCandidate candidate;
  final FilamentOut existing;
}

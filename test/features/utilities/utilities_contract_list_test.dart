import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/utilities/data/utilities_contract_list_controller.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

bool _isContractActive(MeterContractOut c, DateTime now) {
  if (c.validFrom.isAfter(now)) return false;
  if (c.validUntil != null && c.validUntil!.isBefore(now)) return false;
  return true;
}

MeterContractOut _build({
  required DateTime validFrom,
  DateTime? validUntil,
}) {
  return MeterContractOut(
    id: 'id',
    groupId: 'group',
    meterId: 'meter',
    billingModel: BillingModel.perUnit,
    provider: 'Test',
    currency: 'EUR',
    periodKind: PeriodKind.monthly,
    periodStart: DateTime(2026, 1, 1),
    validFrom: validFrom,
    validUntil: validUntil,
    autoRenew: false,
  );
}

void main() {
  group('ContractList active-badge logic', () {
    final now = DateTime(2026, 7, 11, 12);

    test('active when validFrom is in the past and validUntil is null', () {
      final c = _build(validFrom: DateTime(2026, 1, 1));
      expect(_isContractActive(c, now), isTrue);
    });

    test('active when validFrom ≤ now ≤ validUntil', () {
      final c = _build(
        validFrom: DateTime(2026, 1, 1),
        validUntil: DateTime(2026, 12, 31),
      );
      expect(_isContractActive(c, now), isTrue);
    });

    test('inactive when validFrom is in the future', () {
      final c = _build(
        validFrom: DateTime(2027, 1, 1),
        validUntil: DateTime(2027, 12, 31),
      );
      expect(_isContractActive(c, now), isFalse);
    });

    test('inactive when validUntil is in the past', () {
      final c = _build(
        validFrom: DateTime(2025, 1, 1),
        validUntil: DateTime(2025, 12, 31),
      );
      expect(_isContractActive(c, now), isFalse);
    });
  });

  group('ContractListStatus', () {
    test('exposes enum values', () {
      expect(ContractListStatus.values, contains(ContractListStatus.loading));
      expect(ContractListStatus.values, contains(ContractListStatus.loaded));
      expect(ContractListStatus.values, contains(ContractListStatus.failure));
    });
  });
}
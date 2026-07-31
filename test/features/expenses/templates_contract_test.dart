import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  test('template create serializes recurrence and conditional fields', () {
    final json = const TemplateCreate(
      name: 'Rent',
      transactionType: TransactionType.expense,
      amount: '1200',
      scheduleType: ScheduleType.monthly,
      scheduleInterval: 1,
      scheduleNextTime: '2026-08-01T00:00:00Z',
      scheduleDayOfMonth: 1,
      scheduleTimezone: 'Europe/Berlin',
      autoExecute: true,
    ).toJson();

    expect(json['transactionType'], 'expense');
    expect(json['amount'], '1200');
    expect(json['scheduleType'], 'monthly');
    expect(json['scheduleInterval'], 1);
    expect(json['scheduleNextTime'], '2026-08-01T00:00:00Z');
    expect(json['scheduleDayOfMonth'], 1);
    expect(json['scheduleTimezone'], 'Europe/Berlin');
    expect(json['autoExecute'], true);
  });

  test('template update supports related account and recurrence-v2 fields', () {
    final json = const TemplateUpdate(
      relatedAccountId: 'account-2',
      relatedAccountAmount: '900',
      scheduleType: ScheduleType.everyNdays,
      scheduleInterval: 3,
      scheduleOccurrenceCount: 12,
      isActive: false,
    ).toJson();

    expect(json['relatedAccountId'], 'account-2');
    expect(json['relatedAccountAmount'], '900');
    expect(json['scheduleType'], 'every-n-days');
    expect(json['scheduleInterval'], 3);
    expect(json['scheduleOccurrenceCount'], 12);
    expect(json['isActive'], false);
  });
}

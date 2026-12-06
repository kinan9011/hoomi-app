import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/events/local_mutation_event.dart';

void main() {
  // Regression: emit() used to add the shared, mutable bus itself. Broadcast
  // delivery is async, so two back-to-back emits both arrived carrying the
  // second mutation's fields.
  test('back-to-back emits deliver each mutation\'s own fields', () async {
    final bus = LocalMutationEvent(0, '', '', '');
    addTearDown(bus.close);
    final received = <LocalMutationEvent>[];
    final sub = bus.events.listen(received.add);
    addTearDown(sub.cancel);

    bus
      ..groupId = 1
      ..entityType = 'item'
      ..operation = 'create'
      ..entityId = 'a'
      ..emit()
      ..operation = 'delete'
      ..entityId = 'b'
      ..emit();
    await pumpEventQueue();

    expect(received.map((e) => '${e.operation}:${e.entityId}'), [
      'create:a',
      'delete:b',
    ]);
  });
}

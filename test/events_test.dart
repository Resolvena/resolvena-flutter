import 'package:flutter_test/flutter_test.dart';
import 'package:resolvena_flutter/resolvena_flutter.dart';

void main() {
  group('what the messenger posts over the channel', () {
    test('ready', () {
      expect(
          ResolvenaEvent.parse(
              '{"source":"dastyar24","type":"ready","fallbackKey":"v_1"}'),
          isA<ResolvenaReady>());
    });

    test('state, with the unread count', () {
      final event = ResolvenaEvent.parse(
          '{"source":"dastyar24","type":"state","open":true,"unread":3}');
      expect(event, isA<ResolvenaState>());
      expect((event! as ResolvenaState).open, isTrue);
      expect((event as ResolvenaState).unread, 3);
    });

    test('close and error', () {
      expect(ResolvenaEvent.parse('{"source":"dastyar24","type":"close"}'),
          isA<ResolvenaCloseRequested>());
      final error = ResolvenaEvent.parse(
          '{"source":"dastyar24","type":"error","reason":"boot failed"}');
      expect((error! as ResolvenaError).reason, 'boot failed');
    });

    test('anything else is nothing', () {
      expect(ResolvenaEvent.parse('not json'), isNull);
      expect(ResolvenaEvent.parse('{"source":"other","type":"state"}'), isNull);
      expect(
          ResolvenaEvent.parse(
              '{"source":"dastyar24","type":"resize","width":"96px"}'),
          isNull);
      expect(ResolvenaEvent.parse('[1,2]'), isNull);
    });
  });
}

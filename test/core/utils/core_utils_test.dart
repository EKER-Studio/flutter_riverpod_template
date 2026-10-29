import 'package:flutter_riverpod_boilerplate/core/utils/cancellation_token.dart';
import 'package:flutter_riverpod_boilerplate/core/utils/crash_reporter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CancellationToken', () {
    test('starts uncancelled and transitions idempotently on cancel', () async {
      final token = CancellationToken();
      expect(token.isCancelled, isFalse);

      var completed = false;
      final future = token.whenCancelled.then((_) => completed = true);

      token.throwIfCancelled();
      token.cancel();
      token.cancel();

      await future;
      expect(token.isCancelled, isTrue);
      expect(completed, isTrue);
      expect(
        token.throwIfCancelled,
        throwsA(isA<OperationCancelledException>()),
      );
    });
  });

  group('redactPaths', () {
    test('redacts Unix, home, file://, and Windows paths', () {
      const input =
          'Failed reading /Users/alice/app/data.db and ~/docs/file.csv and '
          'file:///var/mobile/test.txt and C:\\Users\\Bob\\db.isar';
      final result = redactPaths(input);

      expect(result, isNot(contains('/Users/alice')));
      expect(result, isNot(contains('~/docs')));
      expect(result, isNot(contains('file:///var')));
      expect(result, isNot(contains('C:\\Users')));
      expect(
        result,
        'Failed reading [REDACTED_PATH] and [REDACTED_PATH] and '
        '[REDACTED_PATH] and [REDACTED_PATH]',
      );
    });
  });
}

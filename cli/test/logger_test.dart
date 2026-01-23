import 'dart:io';
import 'package:cli/src/logger.dart';
import 'package:test/test.dart';

void main() {
  test('Logger creates a file and writes logs', () async {
    final loggerName = 'test_logger';
    final logger = initFileLogger(loggerName);

    // Log a message
    final testMessage = 'This is a test error message';
    logger.severe(testMessage);

    // Give it a small moment to ensure the listener writes to disk
    await Future.delayed(Duration(milliseconds: 100));

    // Resolve the log file path logic (matching your src/logger.dart)
    final now = DateTime.now();
    final segments = Platform.script.path.split('/');
    final projectDir = segments.sublist(0, segments.length - 2).join('/');
    final logFilePath =
        '$projectDir/logs/${now.year}_${now.month}_${now.day}_$loggerName.txt';
    final logFile = File(logFilePath);

    expect(logFile.existsSync(), isTrue);
    expect(logFile.readAsStringSync(), contains(testMessage));

    // Cleanup after test
    // logFile.deleteSync();
  });
}

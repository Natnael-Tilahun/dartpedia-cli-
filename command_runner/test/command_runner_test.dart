import 'package:command_runner/command_runner.dart';
import 'package:test/test.dart';

void main() {
  group('CommandRunner', () {
    test('can add and run command', () async {
      final runner = CommandRunner();
      final command = TestCommand();
      runner.addCommand(command);

      await runner.run(['test-cmd', 'hello']);
      expect(command.wasCalled, isTrue);
      expect(command.receivedArg, equals('hello'));
    });
  });
}

class TestCommand extends Command {
  bool wasCalled = false;
  String? receivedArg;

  @override
  String get name => 'test-cmd';

  @override
  String get description => 'A test command';

  @override
  Future<String?> run(ArgResults args) async {
    wasCalled = true;
    receivedArg = args.commandArg;
    return 'Done';
  }
}

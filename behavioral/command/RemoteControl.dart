import 'Command.dart';

class RemoteControl {
  void press(Command command) {
    command.execute();
  }
}

import 'Command.dart';
import 'Light.dart';

class LightOnCommand implements Command {
  final Light device;
  LightOnCommand(this.device);
  @override
  void execute() {
    device.turnOn();
  }
}

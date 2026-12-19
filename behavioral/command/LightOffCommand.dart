import 'Command.dart';
import 'Light.dart';

class LightOffCommand implements Command {
  final Light device;
  LightOffCommand(this.device);
  @override
  void execute() {
    device.turnOff();
  }
}

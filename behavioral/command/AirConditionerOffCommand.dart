import 'Command.dart';
import 'AirConditioner.dart';

class AirConditionerOffCommand implements Command {
  final AirConditioner device;
  AirConditionerOffCommand(this.device);
  @override
  void execute() {
    device.turnOff();
  }
}

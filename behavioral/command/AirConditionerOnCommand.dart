import 'Command.dart';
import 'AirConditioner.dart';

class AirConditionerOnCommand implements Command {
  final AirConditioner device;
  AirConditionerOnCommand(this.device);
  @override
  void execute() {
    device.turnOn();
  }
}

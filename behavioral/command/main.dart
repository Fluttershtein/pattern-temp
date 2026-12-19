import 'RemoteControl.dart';
import 'Light.dart';
import 'LightOnCommand.dart';
import 'LightOffCommand.dart';
import 'AirConditioner.dart';
import 'AirConditionerOnCommand.dart';
import 'AirConditionerOffCommand.dart';

void main() {
  RemoteControl remote = RemoteControl();
  Light light = Light();
  AirConditioner ac = AirConditioner();
  remote.press(LightOnCommand(light));
  remote.press(AirConditionerOnCommand(ac));
  remote.press(LightOffCommand(light));
  remote.press(AirConditionerOffCommand(ac));
}

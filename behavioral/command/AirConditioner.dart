class AirConditioner {
  bool isOn = false;
  void turnOn() {
    isOn = true;
    print("Konditsioner yoqildi");
  }

  void turnOff() {
    isOn = false;
    print("Konditsioner o'chirildi");
  }
}

abstract interface class OrderState {
  void printStatus();
  OrderState next();
}

class Created implements OrderState {
  @override
  void printStatus() => print('Buyurtma yaratildi');

  @override
  OrderState next() => Paid();
}

class Paid implements OrderState {
  @override
  void printStatus() => print("Buyurtma to'landi");

  @override
  OrderState next() => Shipped();
}

class Shipped implements OrderState {
  @override
  void printStatus() => print("Buyurtma jo'natildi");

  @override
  OrderState next() => Delivered();
}

class Delivered implements OrderState {
  @override
  void printStatus() => print('Buyurtma yetkazildi');

  @override
  OrderState next() => this;
}

class Order {
  OrderState state;

  Order(this.state);

  void printStatus() => state.printStatus();

  void nextState() {
    state = state.next();
  }
}

void main() {
  final order = Order(Created());

  for (int i = 0; i < 5; i++) {
    order.printStatus();
    order.nextState();
  }
}
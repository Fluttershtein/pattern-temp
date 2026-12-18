class Order {
  final String drink;
  final String size;
  final bool withSugar;
  final bool withMilk;
  final List<String> toppings;

  Order._builder(OrderBuilder b)
      : drink = b._drink,
        size = b._size,
        withSugar = b._withSugar,
        withMilk = b._withMilk,
        toppings = List.unmodifiable(b._toppings);

  @override
  String toString() =>
      '$drink ($size), shakar: $withSugar, sut: $withMilk, qo\'shimchalar: $toppings';
}

class OrderBuilder {
  String _drink;
  String _size = 'M';
  bool _withSugar = false;
  bool _withMilk = false;
  final List<String> _toppings = [];

  OrderBuilder(this._drink);

  OrderBuilder size(String value) {
    _size = value;
    return this;
  }

  OrderBuilder sugar() {
    _withSugar = true;
    return this;
  }

  OrderBuilder milk() {
    _withMilk = true;
    return this;
  }

  OrderBuilder topping(String value) {
    _toppings.add(value);
    return this;
  }

  Order build() {
    if (_drink.isEmpty) {
      throw StateError('Ichimlik nomi bo\'sh bo\'lmasligi kerak');
    }
    return Order._builder(this);
  }
}

void main() {
  final order = OrderBuilder('Латте')
      .size('L')
      .milk()
      .sugar()
      .topping('Sirop')
      .topping('Doljin')
      .build();

  print(order);

  final simple = OrderBuilder('Чай').build();
  print(simple);
}
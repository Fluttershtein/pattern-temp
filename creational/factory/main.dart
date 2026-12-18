abstract class Drink {
  String name();
}

class Latte implements Drink {
  @override
  String name() => 'Латте';
}

class Tea implements Drink {
  @override
  String name() => 'Чай';
}

class DrinkFactory {
  static Drink create(String kind) {
    switch (kind) {
      case 'coffee':
        return Latte();
      case 'tea':
        return Tea();
      default:
        throw ArgumentError(kind);
    }
  }
}

class Cafe {
  final String kind;

  Cafe(this.kind);

  void order() {
    final drink = DrinkFactory.create(kind);
    print('Готовим и выдаём: ${drink.name()}');
  }
}

void main() {
  Cafe('coffee').order();
  Cafe('tea').order();
}
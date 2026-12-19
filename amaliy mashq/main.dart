abstract class Observer {
  void update(String product, int newPrice);
}

abstract class Observed {
  void addObserver(Observer o);
  void removeObserver(Observer o);
  void notifyObservers();
}

class Product implements Observed {
  final String name;
  int price;
  final List<Observer> _observers = [];

  Product(this.name, this.price);

  @override
  void addObserver(Observer o) => _observers.add(o);

  @override
  void removeObserver(Observer o) => _observers.remove(o);

  @override
  void notifyObservers() {
    for (final o in _observers) {
      o.update(name, price);
    }
  }

  void setPrice(int newPrice) {
    if (newPrice == price) return; 
    price = newPrice;
    notifyObservers();
  }
}

class EmailSubscriber implements Observer {
  final String email;
  EmailSubscriber(this.email);

  @override
  void update(String product, int newPrice) {
    print('Email -> $email: "$product" narxi o\'zgardi: $newPrice so\'m');
  }
}

class TelegramSubscriber implements Observer {
  final String username;
  TelegramSubscriber(this.username);

  @override
  void update(String product, int newPrice) {
    print('Telegram -> @$username: "$product" narxi o\'zgardi: $newPrice so\'m');
  }
}

void main() {
  final product = Product('Samsung A55', 5500000);

  final emailSub = EmailSubscriber('anas@mail.com');
  final tgSub = TelegramSubscriber('anasbek');

  product.addObserver(emailSub);
  product.addObserver(tgSub);

  print('--- Narx 5200000 ga o\'zgardi ---');
  product.setPrice(5200000);

  product.removeObserver(tgSub);

  print('--- Narx 4900000 ga o\'zgardi (Telegram obunachisi chiqarilgan) ---');
  product.setPrice(4900000);
}
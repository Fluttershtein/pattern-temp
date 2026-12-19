import 'Observer.dart';
import 'Observed.dart';

class Product implements Observed {
  final String name;
  int _price;
  final List<Observer> _observers = [];
  Product(this.name, this._price);
  int get price => _price;

  void setPrice(int newPrice) {
    if (newPrice == _price) {
      return;
    }
    _price = newPrice;
    notifyObservers();
  }

  @override
  void addObserver(Observer observer) {
    if (!_observers.contains(observer)) {
      _observers.add(observer);
    }
  }

  @override
  void removeObserver(Observer observer) {
    _observers.remove(observer);
  }

  @override
  void notifyObservers() {
    for (final observer in _observers) {
      observer.update(name, price);
    }
  }
}

import 'Observer.dart';

abstract class Observed {
  void addObserver(Observer observer);
  void removeObserver(Observer observer);
  void notifyObservers();
}

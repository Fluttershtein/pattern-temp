import 'Iterator.dart';

abstract class Collection<T> {
  Iterator<T> getIterator();
}

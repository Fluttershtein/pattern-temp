import 'Product.dart';
import 'EmailSubscriber.dart';
import 'TelegramSubscriber.dart';

void main() {
  Product product = Product("Samsung A55", 5500000);
  EmailSubscriber email = EmailSubscriber("user@example.com");
  TelegramSubscriber telegram = TelegramSubscriber("@user");
  product.addObserver(email);
  product.addObserver(telegram);

  product.setPrice(5200000);
  product.removeObserver(telegram);
  product.setPrice(4900000);
}

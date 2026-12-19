import 'ChatBot.dart';
import 'Operator.dart';
import 'Manager.dart';
import 'Ticket.dart';

void main() {
  ChatBot bot = ChatBot();
  Operator operator = Operator();
  bot.setNext(operator);
  operator.setNext(Manager());

  bot.handle(Ticket(1, "Parolni qanday o'zgartiraman?", 1));
  bot.handle(Ticket(2, "To'lov o'tmadi", 2));
  bot.handle(Ticket(3, "Pulni qaytarish", 3));
  bot.handle(Ticket(4, "Ma'lumotlar sizib chiqdi", 4));
}

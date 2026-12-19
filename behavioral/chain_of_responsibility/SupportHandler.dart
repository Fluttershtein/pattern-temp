import 'Ticket.dart';

abstract class SupportHandler {
  SupportHandler? next;
  void setNext(SupportHandler next) {
    this.next = next;
  }

  bool canHandle(Ticket t);
  void process(Ticket t);
  void handle(Ticket t) {
    if (canHandle(t)) {
      process(t);
      return;
    }
    if (next == null) {
      print("Tiket #${t.id} hal qilinmadi!");
      return;
    }
    next!.handle(t);
  }
}

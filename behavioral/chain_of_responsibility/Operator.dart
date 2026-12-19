import 'SupportHandler.dart';
import 'Ticket.dart';

class Operator extends SupportHandler {
  @override
  bool canHandle(Ticket t) => t.level == 2;
  @override
  void process(Ticket t) {
    print("[Operator] Tiket #${t.id} hal qilindi: ${t.message}");
  }
}

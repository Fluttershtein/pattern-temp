import 'SupportHandler.dart';
import 'Ticket.dart';

class Manager extends SupportHandler {
  @override
  bool canHandle(Ticket t) => t.level == 3;
  @override
  void process(Ticket t) {
    print("[Menejer] Tiket #${t.id} hal qilindi: ${t.message}");
  }
}

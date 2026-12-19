import 'SupportHandler.dart';
import 'Ticket.dart';

class ChatBot extends SupportHandler {
  @override
  bool canHandle(Ticket t) => t.level == 1;
  @override
  void process(Ticket t) {
    print("[Bot] Tiket #${t.id} hal qilindi: ${t.message}");
  }
}

abstract class NotificationService {
  void send(String recipient, String message);
}

class SmsNotificationService implements NotificationService {
  @override
  void send(String recipient, String message) {
    print('SMS yuborildi -> $recipient: $message');
  }
}

class TelegramClient {
  void sendTelegramMessage(String chatId, String text) {
    print('Telegram yuborildi -> chat $chatId: $text');
  }
}

class EmailClient {
  void sendEmail(String emailAddress, String subject, String body) {
    print('Email yuborildi -> $emailAddress | Mavzu: $subject | Matn: $body');
  }
}

class TelegramAdapter implements NotificationService {
  final TelegramClient _client;

  TelegramAdapter(this._client);

  @override
  void send(String recipient, String message) {
    _client.sendTelegramMessage(recipient, message);
  }
}

class EmailAdapter implements NotificationService {
  final EmailClient _client;
  final String subject;

  EmailAdapter(this._client, {this.subject = 'Bildirishnoma'});

  @override
  void send(String recipient, String message) {
    _client.sendEmail(recipient, subject, message);
  }
}

class NotificationManager {
  final NotificationService _service;

  NotificationManager(this._service);

  void notify(String recipient, String message) {
    _service.send(recipient, message);
  }
}

void main() {
  final sms = NotificationManager(SmsNotificationService());
  final telegram = NotificationManager(TelegramAdapter(TelegramClient()));
  final email = NotificationManager(
    EmailAdapter(EmailClient(), subject: 'Yangi xabar'),
  );

  sms.notify('+998992700128', 'Salom, bu SMS!');
  telegram.notify('123456789', 'Salom, bu Telegram!');
  email.notify('user@example.com', 'Salom, bu Email!');
}
class FlightBooking {
  void bookFlight(String from, String to, String date) {
    print('Aviachipta bron qilindi: $from -> $to, sana: $date');
  }

  void cancelFlight(String from, String to, String date) {
    print('Aviachipta bekor qilindi: $from -> $to, sana: $date');
  }
}

class HotelBooking {
  void bookHotel(String hotel, int nights) {
    print('Mehmonxona bron qilindi: $hotel, $nights kecha');
  }

  void cancelHotel(String hotel, int nights) {
    print('Mehmonxona bron bekor qilindi: $hotel, $nights kecha');
  }
}

class Payment {
  void pay(String customer, double amount) {
    print('To\'lov amalga oshirildi: $customer, $amount \$');
  }

  void refund(String customer, double amount) {
    print('To\'lov qaytarildi: $customer, $amount \$');
  }
}

class TravelFacade {
  final FlightBooking _flight = FlightBooking();
  final HotelBooking _hotel = HotelBooking();
  final Payment _payment = Payment();

  void bookTrip({
    required String customer,
    required String from,
    required String to,
    required String date,
    required String hotel,
    required int nights,
    required double amount,
  }) {
    print('=== Sayohat bron qilinmoqda ===');
    _flight.bookFlight(from, to, date);
    _hotel.bookHotel(hotel, nights);
    _payment.pay(customer, amount);
    print('Sayohat muvaffaqiyatli bron qilindi!\n');
  }

  void cancelTrip({
    required String customer,
    required String from,
    required String to,
    required String date,
    required String hotel,
    required int nights,
    required double amount,
  }) {
    print('=== Sayohat bekor qilinmoqda ===');
    _flight.cancelFlight(from, to, date);
    _hotel.cancelHotel(hotel, nights);
    _payment.refund(customer, amount);
    print('Sayohat bekor qilindi.\n');
  }
}

void main() {
  final travel = TravelFacade();

  travel.bookTrip(
    customer: 'Anasbek',
    from: 'Toshkent',
    to: 'Istanbul',
    date: '2026-12-25',
    hotel: 'Grand Hotel',
    nights: 5,
    amount: 850.0,
  );

  travel.cancelTrip(
    customer: 'Anasbek',
    from: 'Toshkent',
    to: 'Istanbul',
    date: '2026-12-25',
    hotel: 'Grand Hotel',
    nights: 5,
    amount: 850.0,
  );
}
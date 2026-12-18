abstract class BankAccount {
  void withdraw(double amount);
}

class RealBankAccount implements BankAccount {
  double _balance;

  RealBankAccount(this._balance);

  @override
  void withdraw(double amount) {
    if (amount > _balance) {
      print('Xatolik: hisobda mablag\' yetarli emas. Balans: $_balance');
      return;
    }
    _balance -= amount;
    print('Pul yechildi: $amount. Qolgan balans: $_balance');
  }
}

class BankAccountProxy implements BankAccount {
  final RealBankAccount _realAccount;
  bool _isLoggedIn = false;

  BankAccountProxy(this._realAccount);

  void login() {
    _isLoggedIn = true;
    print('Tizimga kirildi.');
  }

  void logout() {
    _isLoggedIn = false;
    print('Tizimdan chiqildi.');
  }

  @override
  void withdraw(double amount) {
    print('Pul yechish urinishi: $amount');
    if (!_isLoggedIn) {
      print('Ruxsat berilmadi: avval tizimga kiring!');
      return;
    }
    _realAccount.withdraw(amount);
  }
}

class BankApp {
  static void run() {
    final proxy = BankAccountProxy(RealBankAccount(1000));
    final BankAccount account = proxy;

    print('--- Tizimga kirmasdan ---');
    account.withdraw(200);

    print('\n--- Tizimga kirgandan keyin ---');
    proxy.login();
    account.withdraw(200);
    account.withdraw(900);

    print('\n--- Tizimdan chiqqandan keyin ---');
    proxy.logout();
    account.withdraw(100);
  }
}

void main() {
  BankApp.run();
}
abstract class Developer {
  void writeCode();
}

class JavaDeveloper implements Developer {
  @override
  void writeCode() {
    print('Java tilida kod yozilmoqda...');
  }
}

class CppDeveloper implements Developer {
  @override
  void writeCode() {
    print('C++ tilida kod yozilmoqda...');
  }
}

abstract class Game {
  final Developer developer;

  Game(this.developer);

  void develop();
}

class RacingGame extends Game {
  RacingGame(super.developer);

  @override
  void develop() {
    print('Poyga o\'yini yaratilmoqda:');
    developer.writeCode();
  }
}

class FootballGame extends Game {
  FootballGame(super.developer);

  @override
  void develop() {
    print('Futbol o\'yini yaratilmoqda:');
    developer.writeCode();
  }
}

void main() {
  final java = JavaDeveloper();
  final cpp = CppDeveloper();

  final games = <Game>[
    RacingGame(java),
    RacingGame(cpp),
    FootballGame(java),
    FootballGame(cpp),
  ];

  for (final game in games) {
    game.develop();
    print('');
  }
}
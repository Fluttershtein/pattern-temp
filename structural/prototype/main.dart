abstract class Copyable<T> {
  T clone();
}

class GameCharacter implements Copyable<GameCharacter> {
  int _id;
  String _name;
  int _level;
  String _weapon;

  GameCharacter(this._id, this._name, this._level, this._weapon);

  int get id => _id;
  String get name => _name;
  int get level => _level;
  String get weapon => _weapon;

  set id(int value) => _id = value;
  set name(String value) => _name = value;
  set level(int value) => _level = value;
  set weapon(String value) => _weapon = value;

  @override
  GameCharacter clone() => GameCharacter(_id, _name, _level, _weapon);

  @override
  String toString() =>
      'GameCharacter{id: $_id, name: $_name, level: $_level, weapon: $_weapon}';
}

class CharacterFactory {
  GameCharacter _prototype;

  CharacterFactory(this._prototype);

  void setCharacter(GameCharacter prototype) {
    _prototype = prototype;
  }

  GameCharacter cloneCharacter() => _prototype.clone();
}


class GameRunner {
  static void run() {

    final original = GameCharacter(1, 'Aragorn', 10, 'Qilich');


    final factory = CharacterFactory(original);


    final clone1 = factory.cloneCharacter();
    final clone2 = factory.cloneCharacter();

    clone1.name = 'Legolas';
    clone1.level = 15;
    clone1.weapon = 'Kamon';

    clone2.name = 'Gimli';
    clone2.level = 12;
    clone2.weapon = 'Boltа';

    print('Original: $original');
    print('Clone 1:  $clone1');
    print('Clone 2:  $clone2');

    print('original == clone1: ${original == clone1}'); 
    print('original == clone2: ${original == clone2}'); 
    print('clone1 == clone2:   ${clone1 == clone2}');  

    final unchanged = original.name == 'Aragorn' &&
        original.level == 10 &&
        original.weapon == 'Qilich';
    print('Original o\'zgarmadimi? $unchanged');
  }
}

void main() {
  GameRunner.run();
}
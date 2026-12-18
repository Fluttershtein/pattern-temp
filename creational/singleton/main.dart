class Logger {
  
  static final Logger _instance = Logger._internal();

  Logger._internal();

  factory Logger() => _instance;

  final List<String> _logs = [];

  void log(String message) {
    _logs.add(message);
    print('[LOG] $message');
  }

  List<String> get history => List.unmodifiable(_logs);
}

void main() {
  final a = Logger();
  final b = Logger();

  a.log('Birinchi xabar');
  b.log('Ikkinchi xabar');

  print(identical(a, b));
  print(a.history.length); 
}
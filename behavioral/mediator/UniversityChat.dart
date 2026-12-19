import 'Chat.dart';
import 'User.dart';

class UniversityChat implements Chat {
  final List<User> _students = [];
  void addStudent(User student) {
    if (!_students.contains(student)) {
      _students.add(student);
    }
  }

  @override
  void sendMessage(User sender, String message) {
    if (!_students.contains(sender)) {
      return;
    }
    for (final student in _students) {
      if (student != sender) {
        student.receiveMessage(message);
      }
    }
  }
}

import 'Student.dart';
import 'UniversityChat.dart';

void main() {
  UniversityChat chat = UniversityChat();
  Student muzaffar = Student("Muzaffar", chat);
  Student ali = Student("Ali", chat);
  Student aziz = Student("Aziz", chat);
  chat.addStudent(muzaffar);
  chat.addStudent(ali);
  chat.addStudent(aziz);

  muzaffar.sendMessage("Bugun dars qaysi xonada?");
  ali.sendMessage("219 da");
}

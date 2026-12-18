abstract class FileSystem {
  void show([int indent = 0]);
}

class File implements FileSystem {
  final String name;

  File(this.name);

  @override
  void show([int indent = 0]) {
    print('${' ' * indent}File: $name');
  }
}

class Folder implements FileSystem {
  final String name;

  final List<FileSystem> _children = [];

  Folder(this.name);

  void add(FileSystem item) {
    _children.add(item);
  }

  void remove(FileSystem item) {
    _children.remove(item);
  }

  @override
  void show([int indent = 0]) {
    print('${' ' * indent}Folder: $name');
    for (final child in _children) {
      child.show(indent + 4);
    }
  }
}


void main() {

  final resume = File('resume.pdf');
  final homework = File('homework.docx');
  final photo1 = File('photo1.jpg');
  final photo2 = File('photo2.jpg');
  final music = File('music.mp3');

  final computer = Folder('Computer');
  final documents = Folder('Documents');
  final photos = Folder('Photos');

  documents.add(resume);
  documents.add(homework);


  photos.add(photo1);
  photos.add(photo2);

  computer.add(documents);
  computer.add(photos);
  computer.add(music);

  print('--- Asosiy topshiriq ---');
  computer.show();

  final university = Folder('University');
  university.add(File('Java.java'));
  university.add(File('Python.py'));
  documents.add(university);

  print('\n--- Qo\'shimcha topshiriq ---');
  computer.show();

  computer.remove(music);
  print('\n--- music.mp3 o\'chirilgandan keyin ---');
  computer.show();
}
import 'Iterator.dart';
import 'Song.dart';

class SongIterator implements Iterator<Song> {
  final List<Song> _songs;
  int _index = 0;
  SongIterator(this._songs);
  @override
  bool hasNext() => _index < _songs.length;
  @override
  Song next() {
    if (!hasNext()) {
      throw StateError("Pleylist tugadi");
    }
    return _songs[_index++];
  }
}

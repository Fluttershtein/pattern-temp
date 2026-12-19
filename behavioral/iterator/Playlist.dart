import 'Collection.dart';
import 'Song.dart';
import 'SongIterator.dart';

class Playlist implements Collection<Song> {
  final List<Song> _songs = [];
  void add(Song song) {
    _songs.add(song);
  }

  @override
  SongIterator getIterator() => SongIterator(_songs);
}

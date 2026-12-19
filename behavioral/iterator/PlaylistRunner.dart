import 'Playlist.dart';
import 'Song.dart';

class PlaylistRunner {
  void run() {
    Playlist playlist = Playlist();
    playlist.add(Song("Yellow", "Coldplay", "4:26"));
    playlist.add(Song("Numb", "Linkin Park", "3:07"));
    playlist.add(Song("Shape of You", "Ed Sheeran", "3:53"));
    playlist.add(Song("Believer", "Imagine Dragons", "3:24"));
    playlist.add(Song("Blinding Lights", "The Weeknd", "3:20"));
    final iterator = playlist.getIterator();
    while (iterator.hasNext()) {
      final song = iterator.next();
      print("${song.artist} - ${song.title} (${song.duration})");
    }
  }
}

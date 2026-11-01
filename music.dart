import 'dart:convert';

// Playlist-Manager mit JSON-Serialization
void main() {
  print("######### getMusicApp #########");
  print('');
  Song novemberRain = Song(
    title: 'November Rain',
    artist: 'GunsNRoses',
    album: 'Use Your Illusion I',
    duration: 517,
    genre: 'Rock',
    isLiked: true,
    playCount: 2,
  );
  Song nothing = Song(
    title: 'Nothing else matters',
    artist: 'Metallica',
    album: 'Black album',
    duration: 386,
    genre: 'Rock',
    isLiked: true,
    playCount: 3,
  );
  Song jerusalema = Song(
    title: 'Jerusalema',
    artist: 'Master KG & Nomcebo Zikode',
    album: 'Jerusalema',
    duration: 255,
    genre: 'Gospel-House',
    isLiked: true,
    playCount: 4,
  );

  String serverSongString =
      '{"title":"Horizont","artist":"Udo Lindenberg","album":"Horizont","duration":237,"genre":"Pop-Rock","isLiked":true,"playCount":5}';

  String novemberRainString = jsonEncode(novemberRain.toJson());
  print('novemberRainString: $novemberRainString');
  print('');
  String nothingString = jsonEncode(nothing.toJson());
  print('nothingString: $nothingString');
  print('');
  String jerusalemaString = jsonEncode(jerusalema.toJson());
  print('jerusalemaString: $jerusalemaString');
  print('');
  print('serverSongString: $serverSongString');
  print('');

  Map<String, dynamic> novemberRainMap = jsonDecode(novemberRainString);
  Song novemberRainObject = Song.fromJson(novemberRainMap);
  print(novemberRainObject.toString());
  print('');
  Map<String, dynamic> nothingMap = jsonDecode(nothingString);
  Song nothingObject = Song.fromJson(nothingMap);
  print(nothingObject.toString());
  print('');
  Map<String, dynamic> jerusalemaMap = jsonDecode(jerusalemaString);
  Song jerusalemaObject = Song.fromJson(jerusalemaMap);
  print(jerusalemaObject.toString());
  print('');
  Map<String, dynamic> horizontMap = jsonDecode(serverSongString);
  Song horizontObject = Song.fromJson(horizontMap);
  print(horizontObject.toString());
  print('');
}

class Song {
  final String title;
  final String artist;
  final String album;
  final int duration;
  final String genre;
  final bool isLiked;
  final int playCount;

  Song({
    required this.title,
    required this.artist,
    required this.album,
    required this.duration,
    required this.genre,
    required this.isLiked,
    required this.playCount,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'artist': artist,
      'album': album,
      'duration': duration,
      'genre': genre,
      'isLiked': isLiked,
      'playCount': playCount,
    };
  }

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      title: json['title'] as String,
      artist: json['artist'] as String,
      album: json['album'] as String,
      duration: json['duration'] as int,
      genre: json['genre'] as String,
      isLiked: json['isLiked'] as bool,
      playCount: json['playCount'] as int,
    );
  }

  @override
  String toString() {
    return '"$title" von "$artist"($genre)';
    //return '"$title" von $artist aus dem Album "$album" in Genre "$genre" ist ${formatTime(duration)} Minuten lang und wurde $playCount Mal gespielt';
  }
}

String formatTime(int seconds) {
  final d = Duration(seconds: seconds);
  return '${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';
}

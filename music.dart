import 'dart:convert';

// Playlist-Manager mit JSON-Serialization
void main() {
  print("######### getMusicApp #########");
  Song novemberRain = Song(
    title: 'November Rain',
    artist: 'GunsNRoses',
    album: 'Use Your Illusions I',
    duration: 9,
    genre: 'rock',
    isLiked: true,
    playCount: 2,
  );
  Song nothing = Song(
    title: 'Nothing else matters',
    artist: 'Mettalica',
    album: 'Black album',
    duration: 6,
    genre: 'rock',
    isLiked: true,
    playCount: 3,
  );
  Song jerusalema = Song(
    title: 'Jerusalema',
    artist: 'Master KG & Nomcebo Zikode',
    album: 'Jerusalema',
    duration: 4,
    genre: 'Gospel-House ',
    isLiked: true,
    playCount: 4,
  );

  String novemberRainString = jsonEncode(novemberRain.toJson());
  String nothingString = jsonEncode(nothing.toJson());
  String jerusalemaString = jsonEncode(jerusalema.toJson());

  Map<String, dynamic> novemberRainMap = jsonDecode(novemberRainString);
  Song novemberRainObject = Song.fromJson(novemberRainMap);
  print(novemberRainObject.toString());

  Map<String, dynamic> nothingMap = jsonDecode(nothingString);
  Song nothingObject = Song.fromJson(nothingMap);
  print(nothingObject.toString());

  Map<String, dynamic> jerusalemaMap = jsonDecode(jerusalemaString);
  Song jerusalemaObject = Song.fromJson(jerusalemaMap);
  print(jerusalemaObject.toString());
}

class Song {
  final String title;
  final artist;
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
    return '"$title" von $artist aus dem Album "$album" in Genre "$genre" ist $duration Minuten lang und wurde $playCount Mal gespielt';
  }
}

class Movie {
  final String title;
  final String youtubeVideoId;
  final String introduction;
  final List<String> cast;
  final String director;
  final String writer;
  final String imdbRating;
  final String duration;
  final String releaseDate;
  final List<String> genres;
  final List<String> languages;
  final List<String> subtitles;
  final List<String> tags;
  final List<String> trailers;
  final List<String> seasons;
  final List<String> episodes;

  Movie({
    required this.title,
    required this.youtubeVideoId,
    required this.introduction,
    required this.cast,
    required this.director,
    required this.writer,
    required this.imdbRating,
    required this.duration,
    required this.releaseDate,
    required this.genres,
    required this.languages,
    required this.subtitles,
    required this.tags,
    required this.trailers,
    required this.seasons,
    required this.episodes,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'youtubeVideoId': youtubeVideoId,
      'introduction': introduction,
      'cast': cast,
      'director': director,
      'writer': writer,
      'imdbRating': imdbRating,
      'duration': duration,
      'releaseDate': releaseDate,
      'genres': genres,
      'languages': languages,
      'subtitles': subtitles,
      'tags': tags,
      'trailers': trailers,
      'seasons': seasons,
      'episodes': episodes,
    };
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'] ?? '',
      youtubeVideoId: json['youtubeVideoId'] ?? '',
      introduction: json['introduction'] ?? '',
      cast: List<String>.from(json['cast'] ?? []),
      director: json['director'] ?? '',
      writer: json['writer'] ?? '',
      imdbRating: json['imdbRating'] ?? '',
      duration: json['duration'] ?? '',
      releaseDate: json['releaseDate'] ?? '',
      genres: List<String>.from(json['genres'] ?? []),
      languages: List<String>.from(json['languages'] ?? []),
      subtitles: List<String>.from(json['subtitles'] ?? []),
      tags: List<String>.from(json['tags'] ?? []),
      trailers: List<String>.from(json['trailers'] ?? []),
      seasons: List<String>.from(json['seasons'] ?? []),
      episodes: List<String>.from(json['episodes'] ?? []),
    );
  }
}
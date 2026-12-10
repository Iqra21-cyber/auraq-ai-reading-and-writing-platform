
import 'package:flutter/material.dart';

import '../../../model/movies_model_class.dart';
import '../../../model/user_model_chat.dart';
import '../movie_details/movie_details.dart';
import 'package:firebase_auth/firebase_auth.dart';


// class MovieListScreen extends StatelessWidget {
//   final UserModelChat userModel;
//   final User firebaseUser;
//
//
//   String extractYoutubeId(String url) {
//     RegExp regExp = RegExp(
//       r'^.*(?:(?:youtu\.be\/|v\/|vi\/|u\/\w\/|embed\/)|(?:(?:watch)?\?v(?:i)?=|\&v(?:i)?=))([^#\&\?]*).*',
//       caseSensitive: false,
//     );
//     Match? match = regExp.firstMatch(url);
//     return match != null && match.group(1) != null ? match.group(1)! : url;
//   }
//   final List<Movie> movies = [
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'https://www.youtube.com/watch?v=JxzZxdht-XY&t=8344s',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['https://www.youtube.com/watch?v=LIF5BnugxYM', 'https://www.youtube.com/watch?v=dX8cybX7dSs'],
//         seasons: ['https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           // 'https://www.youtube.com/watch?v=gUOIa70i6XU',
//           'https://www.youtube.com/watch?v=ZdECSfn-qTc',
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM'
//
//         ],
//         episodes: ['https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           'https://www.youtube.com/watch?v=PNWOYSi7JAk']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//     Movie(
//         title: 'The Dark Knight',
//         youtubeVideoId: 'EXeTwQWrcwY',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: ['EXeTwQWrcwY', 'yrJL5JxEYIw'],
//         seasons: ['SE1', 'SE2'],
//         episodes: ['EP1', 'EP2', 'EP3']),
//
//   ];
//
//    MovieListScreen({super.key, required this.userModel, required this.firebaseUser});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Movie Library'),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(8),
//         itemCount: movies.length,
//         itemBuilder: (context, index) {
//           final movie = movies[index];
//           return Container(
//             margin: const EdgeInsets.only(bottom: 12),
//             decoration: BoxDecoration(
//               color: const Color(0xffEBEBF5),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 borderRadius: BorderRadius.circular(10),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => MovieDetailScreen(movie: movie,
//                       userModel: userModel,
//                         firebaseUser: firebaseUser,
//                       ),
//                     ),
//                   );
//                 },
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         width: 180,
//                         height: 120,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           image:
//                           DecorationImage(
//                             image: NetworkImage(
//                                 'https://img.youtube.com/vi/${extractYoutubeId(movie.youtubeVideoId)}/0.jpg'
//                             ),
//                             fit: BoxFit.fill,
//                           ),
//
//                           // DecorationImage(
//                           //   image: NetworkImage(
//                           //       'https://img.youtube.com/vi/${movie.youtubeVideoId}/0.jpg'),
//                           //   fit: BoxFit.fill,
//                           // ),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               maxLines: 1,
//                               overflow:
//                               TextOverflow.ellipsis,
//                               movie.title,
//                               style: const TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               maxLines: 1,
//                               overflow:
//                               TextOverflow.ellipsis,
//                               'Dir: ${movie.director}',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.grey[700],
//                               ),
//                             ),
//                             Text(
//                               maxLines: 1,
//                               overflow:
//                               TextOverflow.ellipsis,
//                               'Writer: ${movie.writer}',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.grey[700],
//                               ),
//                             ),
//                             Text(
//                               maxLines: 1,
//                               overflow:
//                               TextOverflow.ellipsis,
//                               'Languages: ${movie.languages.join(', ')}',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.grey[700],
//                               ),
//                             ),
//                             // const SizedBox(height: 8),
//                             // Wrap(
//                             //   spacing: 8,
//                             //   children: movie.genres
//                             //       .map((genre) => Chip(
//                             //     label: Text(genre),
//                             //     backgroundColor: Colors.white,
//                             //   ))
//                             //       .toList(),
//                             // ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
class MovieListScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final List<Movie> movies;
  final String title;



  MovieListScreen({super.key, required this.userModel, required this.firebaseUser, required this.movies ,
    required this.title
  });

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {


  TextEditingController _searchController = TextEditingController();
  List<Movie> _filteredMovies = [];

  @override
  void initState() {
    super.initState();
    _filteredMovies = widget.movies; // Initially show all books
  }

  void _filterBooks(String query) {
    setState(() {
      _filteredMovies = widget.movies
          .where((book) => book.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  String extractYoutubeId(String url) {
    RegExp regExp = RegExp(
      r'^.*(?:(?:youtu\.be\/|v\/|vi\/|u\/\w\/|embed\/)|(?:(?:watch)?\?v(?:i)?=|\&v(?:i)?=))([^#\&\?]*).*',
      caseSensitive: false,
    );
    Match? match = regExp.firstMatch(url);
    return match != null && match.group(1) != null ? match.group(1)! : url;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(widget.title, style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black),),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xffF5F5F5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _filterBooks,
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 9, vertical: 14),
                    prefixIcon: Icon(
                      Icons.search,
                      size: 20,
                      color: Colors.grey,
                    ),
                    hintText: 'Search movies...',
                    hintStyle: TextStyle(color: Colors.grey)),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _filteredMovies.length,
              itemBuilder: (context, index) {
                final movie = _filteredMovies[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xffEBEBF5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MovieDetailScreen(
                              movie: movie,
                              userModel: widget.userModel,
                              firebaseUser: widget.firebaseUser,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 180,
                              height: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://img.youtube.com/vi/${extractYoutubeId(movie.youtubeVideoId)}/0.jpg',
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    movie.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Dir: ${movie.director}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  Text(
                                    'Writer: ${movie.writer}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  Text(
                                    'Languages: ${movie.languages.join(', ')}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}
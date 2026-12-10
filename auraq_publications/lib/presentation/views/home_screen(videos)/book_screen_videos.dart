// import 'package:auraq_publications/model/movies_model_class.dart';
// import 'package:auraq_publications/model/short_model.dart';
// import 'package:auraq_publications/model/user_model_chat.dart';
// import 'package:auraq_publications/presentation/views/book_intro_screen_layout/books_intro_search.dart';
// import 'package:auraq_publications/presentation/views/book_intro_screen_layout/detail_screen.dart';
// import 'package:auraq_publications/presentation/views/bottom_navigation_bar/bottom_navigation_bar.dart';
// import 'package:auraq_publications/presentation/views/detail_movie_screen/detai_movie_screen_vindie.dart';
// import 'package:auraq_publications/presentation/views/home_screen(videos)/home_screen_movies.dart';
// import 'package:auraq_publications/presentation/views/home_screen(videos)/home_screen_series.dart';
// import 'package:auraq_publications/presentation/views/movie_details/movie_details.dart';
// import 'package:auraq_publications/presentation/views/shorts_screen/shorts_screen.dart';
// import 'package:auraq_publications/presentation/views/watchlist_movies/watchlist_movies.dart';
// import 'package:auraq_publications/widgets/action_button.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// class VideoScreen extends StatefulWidget {
//   final UserModelChat userModel;
//   final User firebaseUser;

//   const VideoScreen({
//     super.key,
//     required this.userModel,
//     required this.firebaseUser,
//   });

//   @override
//   State<VideoScreen> createState() => _VideoScreenState();
// }

// class _VideoScreenState extends State<VideoScreen> {
//   bool _isSearching = false;
//   final TextEditingController _searchController = TextEditingController();
//   List<Movie> _searchResults = [];
//   List<Movie> _allMovies = [];
//   late List<YoutubePlayerController> _featuredControllers;
//   late PageController _pageController;
//   late List<bool> _isPlayingList;
//   late PageController _tabPageController;
//   bool _isPlayerReady = false;
//   int _currentFeaturedIndex = 0;
//   bool _isInSaved = false;
//   void _performSearch(String query) {
//     if (query.isEmpty) {
//       setState(() => _searchResults.clear());
//       return;
//     }
//     final searchTerm = query.toLowerCase();
//     setState(() {
//       _searchResults = _allMovies.where((movie) {
//         return movie.title.toLowerCase().contains(searchTerm) ||
//             movie.cast.any(
//               (actor) => actor.toLowerCase().contains(searchTerm),
//             ) ||
//             movie.director.toLowerCase().contains(searchTerm);
//       }).toList();
//     });
//   }

//   final List<String> tabs = ['All', 'Movies', 'Series', 'Shorts', 'Books'];
//   int _selectedTabIndex = 0;
//   final List<String> featuredVideos = [
//     'https://youtu.be/pDEESCtwCL4?si=0mN3vmpMRLNYc2rG',
//     'https://youtu.be/aqOrmIegfoI?si=Pf3b_qfzjdzHHwpH',
//     'https://www.youtube.com/watch?v=31LZeMC5l3o',
//     'https://www.youtube.com/watch?v=7pMcMp8yAek',
//     'https://www.youtube.com/watch?v=S0RqHzm1r5E',
//     'https://www.youtube.com/watch?v=I6dFAgSTsE0',
//   ];
//   final List<Movie> movies = [
//     Movie(
//       title: 'Korolous Osman Season 1 Episode 67',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=ubCoHyH-zBk&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=1',
//       introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '1h 34m',
//       releaseDate: '2008-07-2021',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Urdu'],
//       subtitles: ['English', 'Urdu', 'Turkey'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
//         'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
//         'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
//         'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
//         'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=nDYdSxwi6B8',
//         'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
//         'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
//         'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
//         'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
//         'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
//       ],
//       episodes: [
//         'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
//         'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
//         'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
//         'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
//       ],
//     ),
//     Movie(
//       title: 'Korolous Osman Season 1 Episode 2',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=mOuiucnv6vc&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=67',
//       introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '1h 34m',
//       releaseDate: '2008-07-2021',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Urdu'],
//       subtitles: ['English', 'Urdu', 'Turkey'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
//         'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
//         'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
//         'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
//         'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=nDYdSxwi6B8',
//         'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
//         'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
//         'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
//         'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
//         'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
//       ],
//       episodes: [
//         'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
//         'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
//         'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
//         'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
//       ],
//     ),
//     Movie(
//       title: 'Korolous Osman Season 1 Episode 3',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=RyU2TYqfono&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=66',
//       introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '1h 34m',
//       releaseDate: '2008-07-2021',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Urdu'],
//       subtitles: ['English', 'Urdu', 'Turkey'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
//         'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
//         'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
//         'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
//         'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=nDYdSxwi6B8',
//         'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
//         'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
//         'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
//         'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
//         'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
//       ],
//       episodes: [
//         'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
//         'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
//         'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
//         'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
//       ],
//     ),
//     Movie(
//       title: 'Korolous Osman Season 1 Episode 4',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=YMYbZr18PYE&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=65',
//       introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '1h 34m',
//       releaseDate: '2008-07-2021',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Urdu'],
//       subtitles: ['English', 'Urdu', 'Turkey'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
//         'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
//         'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
//         'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
//         'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=nDYdSxwi6B8',
//         'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
//         'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
//         'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
//         'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
//         'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
//       ],
//       episodes: [
//         'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
//         'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
//         'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
//         'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
//       ],
//     ),
//     Movie(
//       title: 'Korolous Osman Season 1 Episode 5',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=5AGmv01QjLE&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=64',
//       introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '1h 34m',
//       releaseDate: '2008-07-2021',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Urdu'],
//       subtitles: ['English', 'Urdu', 'Turkey'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
//         'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
//         'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
//         'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
//         'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=nDYdSxwi6B8',
//         'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
//         'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
//         'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
//         'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
//         'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
//       ],
//       episodes: [
//         'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
//         'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
//         'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
//         'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
//       ],
//     ),
//   ];
//   final List<Movie> featuredMovies = [
//     Movie(
//       title: 'Ertughral Ghazi Season 1 Episode 10',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=XCH3m8hE12k',
//       introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Christopher Nolan',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
//         'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
//         'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
//         'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
//         'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
//       ],
//       seasons: [
//         'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
//         'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
//         'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
//         'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
//         'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
//         'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
//       ],
//       episodes: [
//         'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
//         'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
//         'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
//         'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
//         'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
//         'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
//         'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
//       ],
//     ),
//     Movie(
//       title: 'Ertughral Ghazi Season 1 Episode 2',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=EXdtyUnUpGY&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=2',
//       introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
//         'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
//         'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
//         'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
//         'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
//       ],
//       seasons: [
//         'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
//         'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
//         'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
//         'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
//         'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
//         'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
//       ],
//       episodes: [
//         'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
//         'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
//         'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
//         'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
//         'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
//         'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
//         'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
//       ],
//     ),
//     Movie(
//       title: 'Ertughral Ghazi Season 1 Episode 3',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=U5sJ59S6mNs&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=3',
//       introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
//         'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
//         'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
//         'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
//         'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
//       ],
//       seasons: [
//         'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
//         'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
//         'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
//         'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
//         'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
//         'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
//       ],
//       episodes: [
//         'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
//         'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
//         'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
//         'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
//         'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
//         'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
//         'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
//       ],
//     ),
//     Movie(
//       title: 'Ertughral Ghazi Season 1 Episode 4',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=l0GN8_iwDwE&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=4',
//       introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
//         'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
//         'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
//         'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
//         'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
//       ],
//       seasons: [
//         'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
//         'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
//         'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
//         'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
//         'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
//         'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
//       ],
//       episodes: [
//         'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
//         'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
//         'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
//         'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
//         'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
//         'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
//         'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
//       ],
//     ),
//     Movie(
//       title: 'Ertughral Ghazi Season 1 Episode 5',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=WPwoF-RnqHU&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=5',
//       introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Mehmat Bozdagh',
//       writer: 'Mehmat Bozdagh',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
//         'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
//         'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
//         'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
//         'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
//       ],
//       seasons: [
//         'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
//         'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
//         'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
//         'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
//         'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
//         'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
//       ],
//       episodes: [
//         'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
//         'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
//         'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
//         'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
//         'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
//         'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
//         'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
//       ],
//     ),
//   ];
//   final List<Movie> trendingMovies = [
//     Movie(
//       title: 'Sultan Abdul Hamid Season 1 Episode 12',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=UfeDWvoPxMM',
//       introduction:
//           'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
//       cast: ['Christian Bale', 'Heath Ledger'],
//       director: 'Christopher Nolan',
//       writer: 'Jonathan Nolan',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
//         'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
//         'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
//         'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
//         'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
//         'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
//         'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
//         'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
//       ],
//       seasons: [
//         'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
//         'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
//         'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
//         'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
//         'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
//         'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
//         'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
//       ],
//       episodes: [
//         'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
//         'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
//         'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
//         'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
//         'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
//         'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
//         'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
//         'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
//         'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
//       ],
//     ),
//     Movie(
//       title: 'Sultan Abdul Hamid Season 1 Episode 2',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=Lj1UYTxvDjk&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=2',
//       introduction:
//           'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
//       cast: ['Emery Konak', 'Mehmat Bozdagh'],
//       director: 'Emery Konak',
//       writer: 'Emery Konak',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['Turkish', 'Arabic'],
//       subtitles: ['English', 'Urdu'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
//         'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
//         'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
//         'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
//         'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
//         'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
//         'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
//         'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
//       ],
//       seasons: [
//         'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
//         'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
//         'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
//         'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
//         'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
//         'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
//         'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
//       ],
//       episodes: [
//         'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
//         'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
//         'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
//         'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
//         'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
//         'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
//         'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
//         'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
//         'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
//       ],
//     ),
//     Movie(
//       title: 'Sultan Abdul Hamid Season 1 Episode 3',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=8ZqiaQ2lXbg&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=3',
//       introduction:
//           'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
//       cast: ['Emery Konak', 'Mehmat Bozdagh'],
//       director: 'Emery Konak',
//       writer: 'Emery Konak',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['Turkish', 'Arabic'],
//       subtitles: ['English', 'Urdu'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
//         'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
//         'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
//         'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
//         'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
//         'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
//         'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
//         'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
//       ],
//       seasons: [
//         'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
//         'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
//         'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
//         'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
//         'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
//         'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
//         'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
//       ],
//       episodes: [
//         'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
//         'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
//         'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
//         'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
//         'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
//         'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
//         'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
//         'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
//         'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
//       ],
//     ),
//     Movie(
//       title: 'Sultan Abdul Hamid Season 1 Episode 4',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=S_8Ulaj6QTs&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=4',
//       introduction:
//           'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
//       cast: ['Emery Konak', 'Mehmat Bozdagh'],
//       director: 'Emery Konak',
//       writer: 'Emery Konak',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['Turkish', 'Arabic'],
//       subtitles: ['English', 'Urdu'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
//         'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
//         'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
//         'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
//         'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
//         'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
//         'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
//         'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
//       ],
//       seasons: [
//         'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
//         'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
//         'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
//         'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
//         'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
//         'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
//         'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
//       ],
//       episodes: [
//         'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
//         'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
//         'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
//         'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
//         'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
//         'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
//         'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
//         'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
//         'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
//       ],
//     ),
//     Movie(
//       title: 'Sultan Abdul Hamid Season 1 Episode 5',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=vieVOUfzRSg&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=5',
//       introduction:
//           'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
//       cast: ['Emery Konak', 'Mehmat Bozdagh'],
//       director: 'Emery Konak',
//       writer: 'Emery Konak',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['Turkish', 'Arabic'],
//       subtitles: ['English', 'Urdu'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
//         'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
//         'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
//         'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
//         'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
//         'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
//         'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
//         'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
//       ],
//       seasons: [
//         'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
//         'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
//         'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
//         'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
//         'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
//         'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
//         'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
//       ],
//       episodes: [
//         'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
//         'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
//         'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
//         'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
//         'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
//         'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
//         'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
//         'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
//         'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
//       ],
//     ),
//     Movie(
//       title: 'Sultan Abdul Hamid Season 1 Episode 6',
//       youtubeVideoId:
//           'https://www.youtube.com/watch?v=gHwVP800K4k&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=6',
//       introduction:
//           'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
//       cast: ['Emery Konak', 'Mehmat Bozdagh'],
//       director: 'Emery Konak',
//       writer: 'Emery Konak',
//       imdbRating: '9.0',
//       duration: '2h 32m',
//       releaseDate: '2008-07-18',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['Turkish', 'Arabic'],
//       subtitles: ['English', 'Urdu'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
//         'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
//         'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
//         'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
//         'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
//         'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
//         'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
//         'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
//       ],
//       seasons: [
//         'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
//         'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
//         'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
//         'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
//         'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
//         'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
//         'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
//       ],
//       episodes: [
//         'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
//         'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
//         'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
//         'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
//         'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
//         'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
//         'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
//         'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
//         'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
//       ],
//     ),
//   ];
//   final List<Movie> barbarosaMovies = [
//     Movie(
//       title: 'Barbarosa Season 1 Episode 1',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=yxdnuhmhEeA',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title: 'Barbarosa Season 1 Episode 2',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=bM46sykU1Fo',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/rMfqZfY0WZo?si=tfzQByEmVqY3A9qi',
//         'https://youtu.be/toh3CBCxmSE?si=MfGeOWQP1T9xEapw',
//         'https://youtu.be/JDtTKnqJsQA?si=hkFeLD-19Tn_6R10',
//         'https://youtu.be/Y1pls0Vo7AQ?si=Hhjsgwi9fqWAMezH',
//         'https://youtu.be/WdmMqmSfpCU?si=DYTQRxzNkW7yo8T2',
//         'https://youtu.be/p6VFu2N3gao?si=6W0OiQKYWCwIeJJN',
//         'https://youtu.be/bFso6XHEpUE?si=gsnXHPvDRbVD6dwX',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
//         'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title: 'Barbarosa Season 1 Episode 3',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=2jQnDK5xUIQ',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
//         'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
//         'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
//         'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
//         'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
//         'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//       ],
//     ),
//     Movie(
//       title: 'Barbarosa Season 1 Episode 4',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=5mYfULsIy0o',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
//         'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
//         'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
//         'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
//         'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
//         'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//       ],
//     ),
//     Movie(
//       title: 'Barbarosa Season 1 Episode 5',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=oGioAp4B8Zw',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
//         'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
//         'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
//         'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
//         'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
//         'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//       ],
//     ),
//   ];
//   final List<Movie> alpArslanMovies = [
//     Movie(
//       title: 'Alparslan Season 1 Episode 1 in Urdu',
//       youtubeVideoId: 'https://youtu.be/kyXA-BqkXo0?si=JarhEbydpzD4FBGc',
//       introduction:
//           '''Going To Explain Alp Arslan Urdu | Episode 1 | Season 1 | Overview in detail , this video mainly focuses on Alp Arslan Urdu | Episode 1  | Season 1 | Overview | Alp Arslan Urdu | Review ''',
//       cast: [
//         'Alp Arslan',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title: 'Savaş Başladı! - Alparslan: Büyük Selçuklu',
//       youtubeVideoId: 'https://youtu.be/uWPascnfST0?si=us7UdkRfeZ6snpHa',
//       introduction:
//           '''Yemin ediyorum bu sahne de tüylerim diken diken bu nasıl bir oyunculuk Barış Arduç efsane bir sezon oynadı eminim ikinci sezon da daha farklı oyınculuk gösterecek sezon finali bölümü mükemmel''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title: 'Barbarosa Season 1 Episode 2',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=bM46sykU1Fo',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/rMfqZfY0WZo?si=tfzQByEmVqY3A9qi',
//         'https://youtu.be/toh3CBCxmSE?si=MfGeOWQP1T9xEapw',
//         'https://youtu.be/JDtTKnqJsQA?si=hkFeLD-19Tn_6R10',
//         'https://youtu.be/Y1pls0Vo7AQ?si=Hhjsgwi9fqWAMezH',
//         'https://youtu.be/WdmMqmSfpCU?si=DYTQRxzNkW7yo8T2',
//         'https://youtu.be/p6VFu2N3gao?si=6W0OiQKYWCwIeJJN',
//         'https://youtu.be/bFso6XHEpUE?si=gsnXHPvDRbVD6dwX',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
//         'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title: 'Barbarosa Season 1 Episode 3',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=2jQnDK5xUIQ',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
//         'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
//         'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
//         'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
//         'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
//         'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//       ],
//     ),
//     Movie(
//       title: 'Barbarosa Season 1 Episode 4',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=5mYfULsIy0o',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
//         'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
//         'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
//         'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
//         'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
//         'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//       ],
//     ),
//     Movie(
//       title: 'Barbarosa Season 1 Episode 5',
//       youtubeVideoId: 'https://www.youtube.com/watch?v=oGioAp4B8Zw',
//       introduction:
//           '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
//       cast: [
//         'Engin Altan Düzyatan Oruç Reis ',
//         'Ulaş Tuna Astepe Hızır Reis',
//         'Yetkin Dikinciler İshak Ağa',
//         'Caner Topçu İlyas Reis',
//         'Pelin Akil Altan Isabel',
//         'Yiğit Özşener Pietro',
//         'Bülent Alkis Kemal Reis',
//         'Emir Benderlioglu Muhiuddin Piri Reis',
//         'Bahadır Yenişehirlioğlu Derviş Huseyin',
//         'Cemre Gümeli Meryem/Maria',
//       ],
//       director: 'Dogan Umit Karaca',
//       writer: 'Mehmat Burak',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
//         'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
//         'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
//         'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
//         'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
//       ],
//       seasons: [
//         'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
//         'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//         'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//       ],
//     ),
//   ];
//   final List<Movie> sultanMehmatMovies = [
//     Movie(
//       title: 'Mehmed - Fatih Al Sultani Episode 01',
//       youtubeVideoId: 'https://youtu.be/ztRwP5C5DHE?si=cTWoB4bWOgBG56ER',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title:
//           'Fatih Al Sultanı: Mehmed - The Undefeated Warrior | Teaser 6 | Urdu Dubbed | Coming Soon | Green TV',
//       youtubeVideoId: 'https://youtu.be/pHUVvxTzfAo?si=ztlWtu5a_IxFGq9P',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title: 'Fatih Al Sultanı: Mehmed | Urdu Dubbed Trailer',
//       youtubeVideoId: 'https://youtu.be/5gMkYM7y1aI?si=IkzUWACgcK7czs4C',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title:
//           'Mehmed Fetihler Sultani Last Episode - Last Moment - Green TV Entertainment',
//       youtubeVideoId: 'https://youtu.be/eJbatXf5foI?si=PyvHnr_qAr2pi3Iy',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),

//     Movie(
//       title:
//           'Mehmed Fetihler Sultani 2nd Last Episode 65 - Best Moment 03 - Green TV Entertainment',
//       youtubeVideoId: 'https://youtu.be/lz9fyhAa1cI?si=JwkVNN3FI3dPZBP8',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title:
//           'Mehmed Fetihler Sultani 2nd Last Episode 65 - Best Moment 03 - Green TV Entertainment',
//       youtubeVideoId: 'https://youtu.be/bLB2QNGz5hs?si=AQzX9PO4jRDpqbR6',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title: 'Mehmed - Fatih Al Sultani Episode 01',
//       youtubeVideoId: 'https://youtu.be/ztRwP5C5DHE?si=cTWoB4bWOgBG56ER',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title:
//           'Mehmed Fetihler Sultani Last Episode - Last Moment - Green TV Entertainment',
//       youtubeVideoId: 'https://youtu.be/eJbatXf5foI?si=PyvHnr_qAr2pi3Iy',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title:
//           'Mehmed Fetihler Sultani 2nd Last Episode 65 - Best Moment 03 - Green TV Entertainment',
//       youtubeVideoId: 'https://youtu.be/lz9fyhAa1cI?si=JwkVNN3FI3dPZBP8',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//     Movie(
//       title:
//           'Mehmed Fetihler Sultani 2nd Last Episode 65 - Best Moment 03 - Green TV Entertainment',
//       youtubeVideoId: 'https://youtu.be/bLB2QNGz5hs?si=AQzX9PO4jRDpqbR6',
//       introduction:
//           '''Sultan Mehmed has a dream in his mind: to conquer Constantinople. Mehmed gathers the queens to achieve this goal. However, those around him do not understand Mehmed's purpose. A group led by Çandarlı tries to persuade Fatih Mehmed, thinking that it is difficult to take Constantinople. However, Sultan Mehmed is different from the others and determined. He orders them to start preparations.''',
//       cast: [
//         'SELIM BAYRAKTAR - ÇANDARLI HALIL PASHA',
//         'FIKRET KUSKAN - NOTARAS',
//         'SECKIN ÖZDEMIR -  KONSTANTINOS',
//         'SINAN ALBAYRAK - ZAGANOS PASHA',
//         'TUBA ÜNSAL - MARA HATUN',
//         'ESILA UMUT - GÜLBAHAR HATUN',
//       ],
//       director: 'SAFAK BAL',
//       writer: 'YASIN USTA/FATIH GÜLER',
//       imdbRating: '9.0',
//       duration: '42m 15s',
//       releaseDate: '11 Mar 2025',
//       genres: ['Action', 'Crime', 'Drama'],
//       languages: ['English', 'Mandarin'],
//       subtitles: ['English', 'Spanish'],
//       tags: ['IMAX', '4K', 'Dolby'],
//       trailers: [
//         'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
//         'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
//         'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
//         'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
//         'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
//         'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
//         'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
//       ],
//       seasons: [
//         'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
//         'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
//         'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
//         'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
//         'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
//       ],
//       episodes: [
//         'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//         'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
//         'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
//         'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
//         'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
//         'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
//         'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
//         'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
//       ],
//     ),
//   ];
//   List<MovieBook> religiousMovies = [
//     MovieBook(
//       rating: 5,
//       title: "Underpinnings of Islamic Economics Banking and Finance",
//       imageUrl: "assets/images/religious1.jpg",
//       tag: "Rs 700",
//       author:
//           "Dr. Muhammad Awais, Dr. Omar Khalid Bhatti, Dr. Ibrahim Guran Yumusak",
//     ),
//     MovieBook(
//       rating: 5,
//       title: "Muhammad The Greatest Strategist",
//       imageUrl: "assets/images/religious4.jpg",
//       tag: "RS 1,399",
//       author: "Saima Gul",
//     ),
//     MovieBook(
//       rating: 5,
//       title: "Political Analysis of Seerah Nabvi (PBUH)",
//       imageUrl: "assets/images/politicial_analysis.jpg",
//       tag: "RS 2,400",
//       author: "Dr Haroune Bobecrine",
//     ),
//     MovieBook(
//       rating: 4,
//       title: "Quran Journal",
//       imageUrl: "assets/images/religious3.jpeg",
//       tag: "Rs 2,299",
//       author: "Amna Bilal",
//     ),
//     MovieBook(
//       rating: 5,
//       title: "Qalb and Quran",
//       imageUrl: "assets/images/religious5.jpeg",
//       tag: "Rs 1,200",
//       author: "Amna Bilal",
//     ),
//     MovieBook(
//       rating: 5,
//       title: "An Invitation to Islam",
//       imageUrl: "assets/images/religious6.jpg",
//       tag: "Rs 10,000",
//       author: "Dr Rubina Aslam Khan",
//     ),
//     MovieBook(
//       rating: 5,
//       title: "The Wrapped One",
//       imageUrl: "assets/images/religious7.jpg",
//       tag: "Rs 1,299",
//       author: "Umer Javed",
//     ),
//     MovieBook(
//       rating: 5,
//       title: "Inspired By Quran",
//       imageUrl: "assets/images/religiousurdu6.jpg",
//       tag: "Rs 999",
//       author: "Ahmad Abrar",
//     ),
//     MovieBook(
//       description:
//           "The book is about Duniya and Jannah and how a one certain thing changed my whole life into Jannah by giving me love, breathe and woman of paradise.",
//       rating: 4,
//       title: "One Day in Jannah",
//       imageUrl: "assets/images/religious8.jpg",
//       tag: "Rs 799",
//       author: "Tahani Nadeem",
//     ),
//   ];
//   final List<ShortModel> demo = [
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/wvWCE_Hf0fo',
//       likes: 1123,
//       dislikes: 0,
//       shares: 36,
//       description: 'Suleman Shah Short Clip',
//       donate: 204,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/S09MN7MuLKs',
//       likes: 1234,
//       dislikes: 56,
//       shares: 78,
//       description:
//           'Sultan Abdul Hamid Season 5 Episode 2 Saying about history of Ertughral Ghazi , Gaza and motivite Ottoman Empire Soldiers. Very'
//           'Emotional , Motivated and Awesome scene of Sultan Abdul Hamid Drama.',
//       donate: 129,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/tKgNsX89YgU',
//       likes: 987,
//       dislikes: 12,
//       shares: 34,
//       description: 'Ertughral Short Clip',
//       donate: 67,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/kfjAf_LY7ps',
//       likes: 998,
//       dislikes: 1,
//       shares: 34,
//       description: 'Instagram Reel',
//       donate: 34,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/jyTtAXR6x2g',
//       likes: 998,
//       dislikes: 1,
//       shares: 34,
//       description: 'Salahuddin Ayyubi Short Clip',
//       donate: 234,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/7WnH79qlyCg',
//       likes: 1008,
//       dislikes: 1,
//       shares: 57,
//       description: 'Ertughral Drama Short Clip',
//       donate: 204,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/7WnH79qlyCg',
//       likes: 1008,
//       dislikes: 1,
//       shares: 57,
//       description: 'Ertughral Drama Short Clip',
//       donate: 204,
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _tabPageController = PageController(initialPage: _selectedTabIndex);
//     _pageController = PageController(initialPage: _currentFeaturedIndex);
//     _isPlayingList = List.generate(featuredVideos.length, (_) => false);

//     _allMovies = [
//       ...movies,
//       ...featuredMovies,
//       ...trendingMovies,
//       ...barbarosaMovies,
//       ...alpArslanMovies,
//       ...sultanMehmatMovies,
//     ];
//     _featuredControllers = featuredVideos.map((url) {
//       final videoId = _extractVideoId(url) ?? url;
//       return YoutubePlayerController(
//         initialVideoId: videoId,
//         flags: const YoutubePlayerFlags(
//           autoPlay: false,
//           mute: false,
//           disableDragSeek: true,
//           loop: false,
//           isLive: false,
//           forceHD: true,
//           enableCaption: true,
//         ),
//       )..addListener(_videoListener);
//     }).toList();
//   }

//   String? _extractVideoId(String url) {
//     if (url.contains('youtube.com')) {
//       final uri = Uri.parse(url);
//       return uri.queryParameters['v'];
//     } else if (url.contains('youtu.be')) {
//       final uri = Uri.parse(url);
//       return uri.pathSegments.last;
//     }
//     return url;
//   }

//   void _videoListener() {
//     if (_isPlayerReady && mounted) {
//       for (int i = 0; i < _featuredControllers.length; i++) {
//         final isPlaying = _featuredControllers[i].value.isPlaying;
//         if (_isPlayingList[i] != isPlaying) {
//           setState(() {
//             _isPlayingList[i] = isPlaying;
//           });
//         }
//       }
//     }
//   }

//   @override
//   void deactivate() {
//     super.deactivate();
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();

//     for (final controller in _featuredControllers) {
//       controller.dispose();
//     }

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     // return Scaffold(
//     //   backgroundColor: Colors.white,
//     //   appBar: _selectedTabIndex == 3
//     //       ? null
//     //       : AppBar(
//     //           backgroundColor: Colors.white,
//     //           leading: _isSearching
//     //               ? IconButton(
//     //                   icon: Icon(Icons.arrow_back, color: Colors.black),
//     //                   onPressed: () {
//     //                     setState(() {
//     //                       _isSearching = false;
//     //                       _searchController.clear();
//     //                     });
//     //                   },
//     //                 )
//     //               : IconButton(
//     //                   onPressed: () {
//     //                     Navigator.push(
//     //                         context,
//     //                         MaterialPageRoute(
//     //                             builder: (context) => NavigationScreen(
//     //                                   userModel: widget.userModel,
//     //                                   firebaseUser: widget.firebaseUser,
//     //                                 )));
//     //                   },
//     //                   icon: Icon(
//     //                     Icons.arrow_back,
//     //                     color: Colors.black,
//     //                   )),
//     //           title: _isSearching
//     //               ? TextField(
//     //                   controller: _searchController,
//     //                   autofocus: true,
//     //                   decoration: InputDecoration(
//     //                     hintText: 'Search movies...',
//     //                     border: InputBorder.none,
//     //                   ),
//     //                   onChanged: (value) {
//     //                     _performSearch(value);
//     //                   },
//     //                 )
//     //               : RichText(
//     //                   textAlign: TextAlign.start,
//     //                   text: TextSpan(children: [
//     //                     TextSpan(
//     //                       text: "Auraq\n",
//     //                       style: TextStyle(
//     //                           fontSize: 22,
//     //                           fontWeight: FontWeight.w600,
//     //                           color: Color(0xff013564),
//     //                           fontFamily: 'Roboto'),
//     //                     ),
//     //                     TextSpan(
//     //                       text: "Publications",
//     //                       style: TextStyle(
//     //                           fontSize: 21,
//     //                           fontWeight: FontWeight.w500,
//     //                           fontFamily: 'Roboto',
//     //                           color: Color(0xff0a6335)),
//     //                     ),
//     //                   ]),
//     //                 ),
//     //
//     //           actions: [
//     //             if (!_isSearching)
//     //               Padding(
//     //                 padding: const EdgeInsets.only(right: 9.0),
//     //                 child: InkWell(
//     //                   onTap: () {
//     //                     setState(() => _isSearching = true);
//     //                   },
//     //                   child: Container(
//     //                     padding: EdgeInsets.all(14),
//     //                     width: 52,
//     //                     height: 52,
//     //                     decoration: BoxDecoration(
//     //                       borderRadius: BorderRadius.circular(14),
//     //                       color: Color(0xffF5F5F5),
//     //                     ),
//     //                     child: Center(
//     //                         child: InkWell(
//     //                             onTap: () {
//     //                               setState(() => _isSearching = true);
//     //                             },
//     //                             child: Image.asset(
//     //                               "assets/images/search-normal.png",
//     //                               fit: BoxFit.fill,
//     //                               color: Colors.black,
//     //                             ))),
//     //                   ),
//     //                 ),
//     //               ),
//     //             if (_isSearching)
//     //               IconButton(
//     //                 icon: Icon(Icons.close, color: Colors.black),
//     //                 onPressed: () {
//     //                   setState(() {
//     //                     _searchController.clear();
//     //                     _searchResults.clear();
//     //                     _isSearching = false;
//     //                   });
//     //                 },
//     //               ),
//     //           ],
//     //         ),
//     //
//     //   body:
//     //   _selectedTabIndex == 3
//     //       ? ShortsScreen(
//     //           shorts: demo,
//     //           userModel: widget.userModel,
//     //           firebaseUser: widget.firebaseUser,
//     //         )
//     //       :
//     //   _isSearching
//     //           ? _buildSearchResults()
//     //           : Column(
//     //             mainAxisAlignment: MainAxisAlignment.center,
//     //               crossAxisAlignment: CrossAxisAlignment.center,
//     //
//     //               children: [
//     //
//     //                 _buildTabBar(),
//     //
//     //                 Expanded(
//     //                   child: PageView(
//     //                     controller: _tabPageController,
//     //                     onPageChanged: (index) {
//     //                       setState(() {
//     //                         _selectedTabIndex = index;
//     //                       });
//     //                     },
//     //                     children: [
//     //                       _getBody(context),
//     //                       HomeScreenMovies(
//     //                         userModel: widget.userModel,
//     //                         firebaseUser: widget.firebaseUser,
//     //                       ),
//     //                       HomeScreenSeries(
//     //                         userModel: widget.userModel,
//     //                         firebaseUser: widget.firebaseUser,
//     //                       ),
//     //                       HomeScreenSeries(
//     //                         userModel: widget.userModel,
//     //                         firebaseUser: widget.firebaseUser,
//     //                       ),
//     //                       BookScreenVideos(
//     //                         firebaseUser: widget.firebaseUser,
//     //                         userModel: widget.userModel,
//     //                       ),
//     //
//     //                     ],
//     //                   ),
//     //                 ),
//     //               ],
//     //             ),
//     // );
//     return Scaffold(
//       backgroundColor: Colors.white,

//       appBar: _selectedTabIndex == 3
//           ? null
//           : AppBar(
//               backgroundColor: Colors.white,
//               leading: _isSearching
//                   ? IconButton(
//                       icon: Icon(Icons.arrow_back, color: Colors.black),
//                       onPressed: () {
//                         setState(() {
//                           _isSearching = false;
//                           _searchController.clear();
//                         });
//                       },
//                     )
//                   : IconButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => NavigationScreen(
//                               userModel: widget.userModel,
//                               firebaseUser: widget.firebaseUser,
//                             ),
//                           ),
//                         );
//                       },
//                       icon: Icon(Icons.arrow_back, color: Colors.black),
//                     ),
//               title: _isSearching
//                   ? TextField(
//                       controller: _searchController,
//                       autofocus: true,
//                       decoration: InputDecoration(
//                         hintText: 'Search movies...',
//                         border: InputBorder.none,
//                       ),
//                       onChanged: (value) {
//                         _performSearch(value);
//                       },
//                     )
//                   : RichText(
//                       textAlign: TextAlign.start,
//                       text: TextSpan(
//                         children: [
//                           TextSpan(
//                             text: "Auraq\n",
//                             style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.w600,
//                               color: Color(0xff013564),
//                               fontFamily: 'Roboto',
//                             ),
//                           ),
//                           TextSpan(
//                             text: "Publications",
//                             style: TextStyle(
//                               fontSize: 21,
//                               fontWeight: FontWeight.w500,
//                               fontFamily: 'Roboto',
//                               color: Color(0xff0a6335),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//               actions: [
//                 if (!_isSearching)
//                   Padding(
//                     padding: const EdgeInsets.only(right: 9.0),
//                     child: InkWell(
//                       onTap: () {
//                         setState(() => _isSearching = true);
//                       },
//                       child: Container(
//                         padding: EdgeInsets.all(14),
//                         width: 52,
//                         height: 52,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: Color(0xffF5F5F5),
//                         ),
//                         child: Center(
//                           child: Image.asset(
//                             "assets/images/search-normal.png",
//                             fit: BoxFit.fill,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 if (_isSearching)
//                   IconButton(
//                     icon: Icon(Icons.close, color: Colors.black),
//                     onPressed: () {
//                       setState(() {
//                         _searchController.clear();
//                         _searchResults.clear();
//                         _isSearching = false;
//                       });
//                     },
//                   ),
//               ],
//             ),

//       body: _selectedTabIndex == 3
//           ? ShortsScreen(
//               shorts: demo,
//               userModel: widget.userModel,
//               firebaseUser: widget.firebaseUser,
//             )
//           : _isSearching
//           ? _buildSearchResults()
//           : Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 _buildTabBar(), // only show when not on Shorts screen
//                 Expanded(
//                   child: PageView(
//                     controller: _tabPageController,
//                     onPageChanged: (index) {
//                       setState(() {
//                         _selectedTabIndex = index;
//                       });
//                     },
//                     children: [
//                       _getBody(context),
//                       HomeScreenMovies(
//                         userModel: widget.userModel,
//                         firebaseUser: widget.firebaseUser,
//                       ),
//                       HomeScreenSeries(
//                         userModel: widget.userModel,
//                         firebaseUser: widget.firebaseUser,
//                       ),
//                       ShortsScreen(
//                         shorts: demo,
//                         userModel: widget.userModel,
//                         firebaseUser: widget.firebaseUser,
//                       ),
//                       BookScreenVideos(
//                         firebaseUser: widget.firebaseUser,
//                         userModel: widget.userModel,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }

//   Widget _buildSection({
//     required String title,
//     required List<Movie> movies,
//     required VoidCallback seeAll,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Colors.black,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               TextButton(
//                 onPressed: seeAll,
//                 child: const Text(
//                   'See all',
//                   style: TextStyle(color: Colors.black),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 178,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: movies.length,
//               itemBuilder: (context, index) {
//                 final movie = movies[index];
//                 final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';

//                 return GestureDetector(
//                   onTap: () async {
//                     final indexInFeatured = featuredVideos.indexWhere(
//                       (url) => _extractVideoId(url) == videoId,
//                     );
//                     if (indexInFeatured != -1) {
//                       for (var controller in _featuredControllers) {
//                         controller.pause();
//                       }

//                       await _pageController.animateToPage(
//                         indexInFeatured,
//                         duration: const Duration(milliseconds: 300),
//                         curve: Curves.easeInOut,
//                       );

//                       await Future.delayed(Duration(milliseconds: 300));
//                       final controller = _featuredControllers[indexInFeatured];
//                       controller.load(videoId);

//                       Future.delayed(const Duration(milliseconds: 200), () {
//                         controller.play();
//                       });

//                       setState(() {
//                         _currentFeaturedIndex = indexInFeatured;
//                       });
//                     }
//                   },
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => MovieDetailScreen(
//                             movie: movie,
//                             userModel: widget.userModel,
//                             firebaseUser: widget.firebaseUser,
//                           ),
//                         ),
//                       );
//                     },
//                     child: Container(
//                       width: 123,
//                       margin: const EdgeInsets.only(right: 12),
//                       decoration: BoxDecoration(
//                         color: Color(0xffF5F5F5),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(8),
//                             child: Image.network(
//                               'https://img.youtube.com/vi/$videoId/0.jpg',
//                               height: 100,
//                               width: 123,
//                               fit: BoxFit.fill,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Container(
//                                   height: 100,
//                                   width: 123,
//                                   color: Color(0xffF5F5F5),
//                                   child: const Icon(
//                                     Icons.error,
//                                     color: Colors.black,
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                           const SizedBox(height: 15),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               left: 4.0,
//                               right: 4.0,
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Image.asset(
//                                   "assets/images/video-circle.png",
//                                   width: 18,
//                                   height: 18,
//                                   color: Colors.black,
//                                 ),
//                                 SizedBox(width: 5),
//                                 Flexible(
//                                   child: Text(
//                                     movie.title,
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.black,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(height: 9),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               left: 4.0,
//                               right: 4.0,
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Image.asset(
//                                   "assets/images/profileicon.png",
//                                   width: 16,
//                                   height: 16,
//                                 ),
//                                 SizedBox(width: 5),
//                                 Flexible(
//                                   child: Text(
//                                     movie.writer,
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.black,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSectionBook({
//     required String title,
//     required List<MovieBook> books,
//     required VoidCallback seeAll,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Colors.black,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               TextButton(
//                 onPressed: seeAll,
//                 child: const Text(
//                   "See All",
//                   style: TextStyle(color: Colors.black),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 140,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: books.length,
//               itemBuilder: (context, index) {
//                 final book = books[index];
//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => DetailScreen(
//                           img: book.imageUrl,
//                           rating: book.rating!,
//                           firebaseUser: widget.firebaseUser,
//                           userModel: widget.userModel,
//                           tag: book.tag,
//                           author: book.author,
//                           name: book.title,
//                         ),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     margin: const EdgeInsets.only(right: 12),
//                     width: 100,

//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: Image.asset(
//                             height: 130,
//                             width: 100,
//                             book.imageUrl,
//                             fit: BoxFit.fill,
//                           ),
//                         ),

//                         const SizedBox(height: 8),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 6),
//         ],
//       ),
//     );
//   }

//   Widget _buildSearchResults() {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Search Results',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 16),
//             if (_searchResults.isEmpty)
//               Center(
//                 child: Text(
//                   _searchController.text.isEmpty
//                       ? 'Start typing to search'
//                       : 'No results found',
//                   style: TextStyle(color: Colors.grey),
//                 ),
//               )
//             else
//               GridView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 12,
//                   mainAxisSpacing: 12,
//                   childAspectRatio:
//                       1, // Is ko zyada krny sy height km ho gi 1 ka mtlb hy hitni height hy
//                   //itni hi width hy
//                 ),
//                 itemCount: _searchResults.length,

//                 itemBuilder: (context, index) {
//                   final movie = _searchResults[index];
//                   final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
//                   return GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => MovieDetailScreen(
//                             movie: movie,
//                             userModel: widget.userModel,
//                             firebaseUser: widget.firebaseUser,
//                           ),
//                         ),
//                       );
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Color(0xffF5F5F5),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min, // Add this line
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(8),
//                             child: Image.network(
//                               'https://img.youtube.com/vi/$videoId/0.jpg',
//                               height: 120,
//                               width: double.infinity,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Container(
//                                   height: 120,
//                                   color: Colors.grey[300],
//                                   child: Icon(Icons.error),
//                                 );
//                               },
//                             ),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               left: 8,
//                               right: 8,
//                               top: 8,
//                               bottom: 5, // Set bottom padding to 5px
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisSize: MainAxisSize.min, // Add this line
//                               children: [
//                                 Text(
//                                   movie.title,
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                                 SizedBox(height: 4),
//                                 Text(
//                                   movie.director,
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: TextStyle(
//                                     color: Colors.black54,
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showInfoScreen() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(title: Text("Info related to scren"));
//       },
//     );
//   }

//   void _showVideoInfo() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           backgroundColor: Colors.white,
//           title: const Text(
//             'Video Info',
//             style: TextStyle(color: Colors.black),
//           ),
//           content: const Text(
//             'This is the video information. You can add details like title, description, duration, etc.',
//             style: TextStyle(color: Colors.black),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Close'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   Widget _getBody(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 9.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 16),
//                 SizedBox(
//                   height: 250,
//                   child: PageView.builder(
//                     controller: _pageController,
//                     itemCount: featuredVideos.length,
//                     onPageChanged: (index) {
//                       setState(() {
//                         _currentFeaturedIndex = index;
//                       });
//                       for (int i = 0; i < _featuredControllers.length; i++) {
//                         if (i != index) _featuredControllers[i].pause();
//                       }
//                     },
//                     itemBuilder: (context, index) {
//                       return ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: YoutubePlayer(
//                           controller: _featuredControllers[index],
//                           showVideoProgressIndicator: true,
//                           progressIndicatorColor: Colors.blue,
//                           progressColors: const ProgressBarColors(
//                             playedColor: Colors.blue,
//                             handleColor: Colors.blueAccent,
//                           ),
//                           onReady: () {
//                             setState(() {
//                               _isPlayerReady = true;
//                             });
//                           },
//                           onEnded: (error) {
//                             debugPrint('YouTube player error: $error');
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text('Failed to load video: $error'),
//                               ),
//                             );
//                           },
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CustomActionButton(
//                       backgroundColor: Colors.teal,
//                       text: _isPlayingList[_currentFeaturedIndex]
//                           ? "Pause"
//                           : "Play Now",
//                       width: MediaQuery.of(context).size.width * 0.91,
//                       iconAssetPath: _isPlayingList[_currentFeaturedIndex]
//                           ? 'assets/images/pause.png'
//                           : 'assets/images/play.png',
//                       onPressed: () {
//                         final controller =
//                             _featuredControllers[_currentFeaturedIndex];
//                         if (controller.value.isPlaying) {
//                           controller.pause();
//                         } else {
//                           controller.play();
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     CustomActionButton(
//                       text: "Watchlist",
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => WatchListMoviesScreen(
//                               userModel: widget.userModel,
//                               firebaseUser: widget.firebaseUser,
//                             ),
//                           ),
//                         );
//                       },
//                       width: MediaQuery.of(context).size.width * 0.45,
//                       textColor: Colors.white,
//                       backgroundColor: Colors.teal.shade300,
//                       imageColor: Colors.white,
//                       imageHeight: 20,
//                       imageWidth: 20,
//                       iconAssetPath: "assets/images/add-circle.png",
//                       height: 44,
//                     ),
//                     CustomActionButton(
//                       text: "Info",
//                       onPressed: _showVideoInfo,
//                       width: MediaQuery.of(context).size.width * 0.45,
//                       textColor: Colors.white,
//                       imageColor: Colors.white,
//                       imageHeight: 20,
//                       imageWidth: 20,
//                       backgroundColor: Colors.teal.shade300,
//                       iconAssetPath: "assets/images/info-circle.png",
//                       height: 44,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           _buildSection(
//             title: 'Sultan Mehmat Fateh',
//             movies: sultanMehmatMovies,
//             seeAll: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => MovieListScreen(
//                     title: 'Sultan Mehmat Fateh',
//                     movies: movies,
//                     userModel: widget.userModel,
//                     firebaseUser: widget.firebaseUser,
//                   ),
//                 ),
//               );
//             },
//           ),
//           _buildSection(
//             title: 'Sultan Alp Arslan',
//             movies: alpArslanMovies,
//             seeAll: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => MovieListScreen(
//                     title: 'Sultan Alp Arslan',
//                     movies: movies,
//                     userModel: widget.userModel,
//                     firebaseUser: widget.firebaseUser,
//                   ),
//                 ),
//               );
//             },
//           ),
//           _buildSection(
//             title: 'Ertughral Gazi',
//             movies: featuredMovies,
//             seeAll: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => MovieListScreen(
//                     movies: featuredMovies,
//                     title: 'Ertughral Gazi',
//                     userModel: widget.userModel,
//                     firebaseUser: widget.firebaseUser,
//                   ),
//                 ),
//               );
//             },
//           ),
//           _buildSection(
//             title: 'Korolous Osman',
//             movies: movies,
//             seeAll: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => MovieListScreen(
//                     title: 'Korolous Osman',
//                     movies: movies,
//                     userModel: widget.userModel,
//                     firebaseUser: widget.firebaseUser,
//                   ),
//                 ),
//               );
//             },
//           ),

//           _buildSection(
//             title: 'Sultan Abdul Hameed',
//             movies: trendingMovies,
//             seeAll: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => MovieListScreen(
//                     title: 'Sultan Abdul Hameed',
//                     movies: trendingMovies,
//                     userModel: widget.userModel,
//                     firebaseUser: widget.firebaseUser,
//                   ),
//                 ),
//               );
//             },
//           ),
//           _buildSection(
//             title: 'Barbarosa',
//             movies: barbarosaMovies,
//             seeAll: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => MovieListScreen(
//                     title: 'Barbarosa',
//                     movies: barbarosaMovies,
//                     userModel: widget.userModel,
//                     firebaseUser: widget.firebaseUser,
//                   ),
//                 ),
//               );
//             },
//           ),
//           _buildSectionBook(
//             title: 'Top 50 Books',
//             books: religiousMovies,
//             seeAll: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => HorizontalMovieBooksIndex(
//                     userModel: widget.userModel,
//                     firebaseUser: widget.firebaseUser,
//                     listName: 'Religious Books',
//                     list: religiousMovies,
//                   ),
//                 ),
//               );
//             },
//           ),
//           const SizedBox(height: 10),
//         ],
//       ),
//     );
//   }

//   Widget _buildTabBar() {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         double tabItemWidth = 90; // Approximate width per tab including padding
//         double totalWidth = tabs.length * tabItemWidth;

//         if (totalWidth > constraints.maxWidth) {
//           // Too many tabs: make it scrollable
//           return SizedBox(
//             height: 40,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: tabs.length,
//               padding: const EdgeInsets.symmetric(horizontal: 8),
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                   child: _buildTabItem(index),
//                 );
//               },
//             ),
//           );
//         } else {
//           // Tabs fit on screen: center them perfectly
//           return Center(
//             child: SizedBox(
//               height: 35,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 mainAxisSize: MainAxisSize.min, // <<< This is very important
//                 children: List.generate(
//                   tabs.length,
//                   (index) => Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                     child: _buildTabItem(index),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }
//       },
//     );
//   }

//   Widget _buildTabItem(int index) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _selectedTabIndex = index;
//         });
//         _tabPageController.jumpToPage(index); // 🛠 Sync tab & PageView
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//         decoration: BoxDecoration(
//           color: _selectedTabIndex == index ? Colors.teal : Colors.transparent,
//           borderRadius: BorderRadius.circular(7),
//         ),
//         child: Center(
//           child: Text(
//             tabs[index],
//             style: TextStyle(
//               color: _selectedTabIndex == index ? Colors.white : Colors.black,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class MovieBook {
//   final String title;
//   final String imageUrl;
//   final String tag;
//   final String author;
//   final bool isNew;

//   // Optional fields
//   final String? description;
//   final String? published;
//   final String? isbn;
//   final String? language;
//   final int? totalPages;
//   final String? paperQuality;
//   final String? binding;
//   final String? genre;
//   final double? rating;
//   final String? backImage; // Added Back Image field

//   MovieBook({
//     required this.title,
//     required this.imageUrl,
//     required this.tag,
//     required this.author,
//     this.isNew = false,
//     this.description,
//     this.published,
//     this.isbn,
//     this.language,
//     this.totalPages,
//     this.paperQuality,
//     this.binding,
//     this.genre,
//     this.rating,
//     this.backImage, // Optional field
//   });

//   // Convert Movie object to JSON
//   Map<String, dynamic> toJson() => {
//     'title': title,
//     'imageUrl': imageUrl,
//     'tag': tag,
//     'author': author,
//     'isNew': isNew,
//     'description': description,
//     'published': published,
//     'isbn': isbn,
//     'language': language,
//     'totalPages': totalPages,
//     'paperQuality': paperQuality,
//     'binding': binding,
//     'genre': genre,
//     'rating': rating,
//     'backImage': backImage, // Included in JSON
//   };

//   // Convert JSON to a Movie object
//   factory MovieBook.fromJson(Map<String, dynamic> json) {
//     return MovieBook(
//       title: json['title'] ?? "Unknown Title",
//       imageUrl: json['imageUrl'] ?? "assets/images/default.jpg",
//       tag: json['tag'] ?? "No Tag",
//       author: json['author'] ?? "Unknown Author",
//       isNew: json['isNew'] ?? false,
//       description: json['description'],
//       published: json['published'],
//       isbn: json['isbn'],
//       language: json['language'],
//       totalPages: json['totalPages'],
//       paperQuality: json['paperQuality'],
//       binding: json['binding'],
//       genre: json['genre'],
//       rating: json['rating'],
//       backImage: json['backImage'], // Parsing backImage
//     );
//   }
// }

import 'package:auraq_publications/presentation/views/watchlist_movies/watchlist_movies.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../model/movies_model_class.dart';
import '../../../model/user_model_chat.dart';
import '../../../widgets/action_button.dart';
import '../content_detail_info_screen/content_detail_info_screen.dart';
import '../detail_movie_screen/detai_movie_screen_vindie.dart';
import '../movie_details/movie_details.dart';
import '../revision_intro/revision_intro.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreenSeries extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const HomeScreenSeries({
    super.key,
    required this.userModel,
    required this.firebaseUser,
  });

  @override
  State<HomeScreenSeries> createState() => _HomeScreenSeriesState();
}

class _HomeScreenSeriesState extends State<HomeScreenSeries> {
  /// The video ID is the value after v=
  /// https://www.youtube.com/watch?v=EB7I0ADlBsg&t=1451s
  /// v = EB7I0ADlBsg  ← This is your video ID

  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _searchResults = [];
  List<Movie> _allMovies = [];
  late List<YoutubePlayerController> _featuredControllers;
  late PageController _pageController;
  late List<bool> _isPlayingList;
  late PageController _tabPageController;
  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() => _searchResults.clear());
      return;
    }

    final searchTerm = query.toLowerCase();
    setState(() {
      _searchResults = _allMovies.where((movie) {
        return movie.title.toLowerCase().contains(searchTerm) ||
            movie.cast.any(
              (actor) => actor.toLowerCase().contains(searchTerm),
            ) ||
            movie.director.toLowerCase().contains(searchTerm);
      }).toList();
    });
  }

  final List<String> tabs = ['All', 'Movies', 'Series', 'Shorts', 'Books'];
  int _selectedTabIndex = 0;
   final List<String> featuredVideos = [
    'https://youtu.be/pDEESCtwCL4?si=0mN3vmpMRLNYc2rG',
    'https://youtu.be/aqOrmIegfoI?si=Pf3b_qfzjdzHHwpH',
    'https://www.youtube.com/watch?v=31LZeMC5l3o',
    'https://www.youtube.com/watch?v=7pMcMp8yAek',
    'https://www.youtube.com/watch?v=S0RqHzm1r5E',
    'https://www.youtube.com/watch?v=I6dFAgSTsE0',
  ];
  final List<Movie> movies = [
    Movie(
      
      title: 'Korolous Osman Season 1 Episode 67',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=ubCoHyH-zBk&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=1',
      introduction:
          "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '1h 34m',
      releaseDate: '2008-07-2021',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Urdu'],
      subtitles: ['English', 'Urdu', 'Turkey'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
        'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
        'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
        'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
        'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=nDYdSxwi6B8',
        'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
        'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
        'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
        'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
        'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
      ],
      episodes: [
        'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
        'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
        'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
        'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
      ],
    ),

    Movie(
      title: 'Korolous Osman Season 1 Episode 2',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=mOuiucnv6vc&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=67',
      introduction:
          "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '1h 34m',
      releaseDate: '2008-07-2021',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Urdu'],
      subtitles: ['English', 'Urdu', 'Turkey'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
        'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
        'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
        'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
        'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=nDYdSxwi6B8',
        'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
        'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
        'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
        'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
        'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
      ],
      episodes: [
        'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
        'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
        'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
        'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
      ],
    ),
    Movie(
      title: 'Korolous Osman Season 1 Episode 3',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=RyU2TYqfono&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=66',
      introduction:
          "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '1h 34m',
      releaseDate: '2008-07-2021',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Urdu'],
      subtitles: ['English', 'Urdu', 'Turkey'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
        'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
        'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
        'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
        'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=nDYdSxwi6B8',
        'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
        'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
        'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
        'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
        'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
      ],
      episodes: [
        'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
        'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
        'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
        'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
      ],
    ),
    Movie(
      title: 'Korolous Osman Season 1 Episode 4',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=YMYbZr18PYE&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=65',
      introduction:
          "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '1h 34m',
      releaseDate: '2008-07-2021',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Urdu'],
      subtitles: ['English', 'Urdu', 'Turkey'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
        'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
        'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
        'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
        'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=nDYdSxwi6B8',
        'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
        'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
        'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
        'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
        'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
      ],
      episodes: [
        'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
        'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
        'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
        'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
      ],
    ),
    Movie(
      title: 'Korolous Osman Season 1 Episode 5',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=5AGmv01QjLE&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=64',
      introduction:
          "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '1h 34m',
      releaseDate: '2008-07-2021',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Urdu'],
      subtitles: ['English', 'Urdu', 'Turkey'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/GRdPi5K0Twk?si=_0-L_1042G84rPsg',
        'https://youtu.be/IotG6KWACFM?si=4UI6JsDSW3vNvbUN',
        'https://youtu.be/Y1jyH6DRH9g?si=uhANC8tlBf0ivZKu',
        'https://youtu.be/1G0TIvZXflI?si=dZcWm672GvV0axiG',
        'https://youtu.be/Ph-KwIH0pK4?si=IJyLzUhYBqnyFj8F',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=nDYdSxwi6B8',
        'https://youtu.be/mOuiucnv6vc?si=tMeRq3dAjZT99yIF',
        'https://youtu.be/1VHLM8vI0Vw?si=Wqi7y5LtSV5SL60G',
        'https://youtu.be/HOH5c60BhEI?si=6EL2tE9z7HWvv9NB',
        'https://youtu.be/JreH9ISczag?si=jChBa4r0pi3a8Ogv',
        'https://youtu.be/TeJja59BpNk?si=71KvAWoUm3Gh1xI4',
      ],
      episodes: [
        'https://youtu.be/OQSqbxQZumc?si=NPQqQJJcKxsIA2RD',
        'https://youtu.be/X6lIF1S6FWY?si=x8trqkQBu5UmbukG',
        'https://youtu.be/LKFgq83_2II?si=1NAv91cuEuYCLcHo',
        'https://youtu.be/4iNn_TYxoA0?si=UyhOJuUkj7YI8_tm',
      ],
    ),
  ];
  final List<Movie> featuredMovies = [
    Movie(
      title: 'Ertughral Ghazi Season 1 Episode 10',
      youtubeVideoId: 'https://www.youtube.com/watch?v=XCH3m8hE12k',
      introduction:
          'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Christopher Nolan',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
        'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
        'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
        'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
        'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
      ],
      seasons: [
        'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
        'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
        'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
        'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
        'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
        'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
      ],
      episodes: [
        'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
        'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
        'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
        'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
        'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
        'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
        'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
      ],
    ),
    Movie(
      title: 'Ertughral Ghazi Season 1 Episode 2',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=EXdtyUnUpGY&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=2',
      introduction:
          'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
        'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
        'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
        'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
        'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
      ],
      seasons: [
        'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
        'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
        'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
        'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
        'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
        'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
      ],
      episodes: [
        'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
        'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
        'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
        'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
        'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
        'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
        'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
      ],
    ),
    Movie(
      title: 'Ertughral Ghazi Season 1 Episode 3',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=U5sJ59S6mNs&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=3',
      introduction:
          'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
        'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
        'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
        'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
        'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
      ],
      seasons: [
        'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
        'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
        'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
        'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
        'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
        'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
      ],
      episodes: [
        'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
        'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
        'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
        'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
        'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
        'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
        'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
      ],
    ),
    Movie(
      title: 'Ertughral Ghazi Season 1 Episode 4',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=l0GN8_iwDwE&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=4',
      introduction:
          'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
        'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
        'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
        'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
        'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
      ],
      seasons: [
        'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
        'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
        'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
        'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
        'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
        'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
      ],
      episodes: [
        'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
        'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
        'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
        'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
        'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
        'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
        'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
      ],
    ),
    Movie(
      title: 'Ertughral Ghazi Season 1 Episode 5',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=WPwoF-RnqHU&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=5',
      introduction:
          'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Mehmat Bozdagh',
      writer: 'Mehmat Bozdagh',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/XRPIScWNoj8?si=4HdHSb3p-lisBBpz',
        'https://youtu.be/UfWtD3SV4R8?si=73x4Qiq6YYgfG2nE',
        'https://youtu.be/TSPCw6dzAuM?si=2OC6xeXNhho5SCMY',
        'https://youtu.be/qG66yY0yUrI?si=IC-qCsldjV0q7-AQ',
        'https://youtu.be/Iq43ccZvw3c?si=IfyIABOxI5sNiE0n',
      ],
      seasons: [
        'https://youtu.be/vOA4VF5RYfM?si=v2hq8mH0gYpjh3sy',
        'https://youtu.be/t3hOrRZbCeA?si=h6VmL5ocr200d-m3',
        'https://youtu.be/mpV24_6g9WY?si=SWGRZKRENncyqvn-',
        'https://youtu.be/N6bRhUhMSgg?si=6_1yGb4KpIty4MbZ',
        'https://youtu.be/UHQZJ5c9rZI?si=enXldWlsG1fundnM',
        'https://youtu.be/2FBdusIu-wU?si=CCH7UuVt-pyqd8Dp',
      ],
      episodes: [
        'https://youtu.be/IusenshOz-Y?si=sKciSzBn3G-Zq8V7',
        'https://youtu.be/zRVvXNhm8s4?si=qiHMzb4OjotEFHP4',
        'https://youtu.be/SpprqJ8IhlA?si=N3KTUOgnLeLBf9lJ',
        'https://youtu.be/rlQCndgNisE?si=1zXVnuNqlJz9GyaK',
        'https://youtu.be/oXK7LF2nmBM?si=YjaTvPit0u9h6o-w',
        'https://youtu.be/36LcPWKTXNg?si=4QlnB5GwD4kstD1F',
        'https://youtu.be/4vU32mA9Sjo?si=lJ0nRjLgn1L-9QQy',
      ],
    ),
  ];
  final List<Movie> trendingMovies = [
    Movie(
      title: 'Sultan Abdul Hamid Season 1 Episode 12',
      youtubeVideoId: 'https://www.youtube.com/watch?v=UfeDWvoPxMM',
      introduction:
          'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',

      cast: ['Christian Bale', 'Heath Ledger'],
      director: 'Christopher Nolan',
      writer: 'Jonathan Nolan',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
        'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
        'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
        'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
        'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
        'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
        'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
        'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
      ],
      seasons: [
        'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
        'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
        'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
        'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
        'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
        'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
        'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
      ],
      episodes: [
        'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
        'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
        'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
        'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
        'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
        'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
        'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
        'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
        'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
      ],
    ),
    Movie(
      title: 'Sultan Abdul Hamid Season 1 Episode 2',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=Lj1UYTxvDjk&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=2',
      introduction:
          'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',

      cast: ['Emery Konak', 'Mehmat Bozdagh'],
      director: 'Emery Konak',
      writer: 'Emery Konak',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['Turkish', 'Arabic'],
      subtitles: ['English', 'Urdu'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
        'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
        'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
        'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
        'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
        'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
        'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
        'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
      ],
      seasons: [
        'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
        'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
        'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
        'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
        'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
        'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
        'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
      ],
      episodes: [
        'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
        'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
        'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
        'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
        'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
        'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
        'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
        'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
        'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
      ],
    ),
    Movie(
      title: 'Sultan Abdul Hamid Season 1 Episode 3',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=8ZqiaQ2lXbg&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=3',
      introduction:
          'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
      cast: ['Emery Konak', 'Mehmat Bozdagh'],
      director: 'Emery Konak',
      writer: 'Emery Konak',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['Turkish', 'Arabic'],
      subtitles: ['English', 'Urdu'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
        'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
        'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
        'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
        'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
        'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
        'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
        'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
      ],
      seasons: [
        'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
        'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
        'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
        'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
        'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
        'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
        'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
      ],
      episodes: [
        'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
        'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
        'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
        'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
        'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
        'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
        'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
        'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
        'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
      ],
    ),
    Movie(
      title: 'Sultan Abdul Hamid Season 1 Episode 4',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=S_8Ulaj6QTs&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=4',
      introduction:
          'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
      cast: ['Emery Konak', 'Mehmat Bozdagh'],
      director: 'Emery Konak',
      writer: 'Emery Konak',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['Turkish', 'Arabic'],
      subtitles: ['English', 'Urdu'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
        'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
        'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
        'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
        'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
        'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
        'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
        'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
      ],
      seasons: [
        'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
        'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
        'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
        'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
        'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
        'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
        'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
      ],
      episodes: [
        'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
        'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
        'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
        'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
        'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
        'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
        'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
        'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
        'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
      ],
    ),
    Movie(
      title: 'Sultan Abdul Hamid Season 1 Episode 5',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=vieVOUfzRSg&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=5',
      introduction:
          'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
      cast: ['Emery Konak', 'Mehmat Bozdagh'],
      director: 'Emery Konak',
      writer: 'Emery Konak',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['Turkish', 'Arabic'],
      subtitles: ['English', 'Urdu'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
        'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
        'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
        'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
        'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
        'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
        'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
        'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
      ],
      seasons: [
        'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
        'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
        'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
        'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
        'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
        'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
        'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
      ],
      episodes: [
        'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
        'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
        'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
        'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
        'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
        'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
        'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
        'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
        'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
      ],
    ),
    Movie(
      title: 'Sultan Abdul Hamid Season 1 Episode 6',
      youtubeVideoId:
          'https://www.youtube.com/watch?v=gHwVP800K4k&list=PLkNAZQemmH01lOguWGxvmbMOfEPDcr_LT&index=6',
      introduction:
          'Turkish series - Payitaht Sultan Abdulhamid with Urdu dubbing. Experience the might of the Ottoman Emperor Abdulhamid during the last 13 years of his reign. The Sultan faces adversity with a zest for justice and his determination to fight against all odds.',
      cast: ['Emery Konak', 'Mehmat Bozdagh'],
      director: 'Emery Konak',
      writer: 'Emery Konak',
      imdbRating: '9.0',
      duration: '2h 32m',
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['Turkish', 'Arabic'],
      subtitles: ['English', 'Urdu'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/wVASDAtivW8?si=DVU8GTxWQlrG5Lo2',
        'https://youtu.be/pvLk8q83o-M?si=9ma-ww8wK0rivC7z',
        'https://youtu.be/vHmy47DFuKc?si=bFTeW7gzgyEVUfj9',
        'https://youtu.be/0W5yq91iKoo?si=7D3iPHFDSxQGOhvq',
        'https://youtu.be/Y3aUfFZwrlk?si=cy_qyLW661wj40zG',
        'https://youtu.be/OZYQ2vNE5Oc?si=2DKtRC5vMnU0cPi4',
        'https://youtu.be/h0tHwi2YMxo?si=ILPYvmmOugXwWfOS',
        'https://youtu.be/dZIu6VgtyQY?si=zprT0frARTvfR8zg',
      ],
      seasons: [
        'https://youtu.be/GyqbUrT_7j8?si=WZWuWFP-n24JItmr',
        'https://youtu.be/Lj1UYTxvDjk?si=vJXrrnD3PlIKuNuy',
        'https://youtu.be/8ZqiaQ2lXbg?si=egABLoBMM3aUfCEn',
        'https://youtu.be/S_8Ulaj6QTs?si=bll7otBcOeW0ohxo',
        'https://youtu.be/vieVOUfzRSg?si=ZRhM2vrso-EPeub5',
        'https://youtu.be/gHwVP800K4k?si=yRZ3_0BAEeUVIu9r',
        'https://youtu.be/uhlz2cBZCUc?si=wBAqQaO1dKSmvzeI',
      ],
      episodes: [
        'https://youtu.be/O8FXZ1gLzpM?si=EnpSfKoycGFfFAF2',
        'https://youtu.be/5O4Z6Ou2nr4?si=qgBegMDt9YDAvX_D',
        'https://youtu.be/xh9diA9UzQg?si=5JKmLP0IBBAAMvPH',
        'https://youtu.be/kD-A5z8YzK4?si=hwvNlW5ZtyPDwIUc',
        'https://youtu.be/GSGe5j0U3gw?si=BWrSF6pogSROxT7M',
        'https://youtu.be/_J0K3jfKH8c?si=Rf_lVIE_Ta3qsT6K',
        'https://youtu.be/ZlYoHTVnIak?si=2JTEfA7gTkS4vIyt',
        'https://youtu.be/1UnD7_JLmYw?si=cUO-kdnP6a35XVIY',
        'https://youtu.be/osofrIjuhGc?si=l8ZhC12CePo4zQbN',
      ],
    ),
  ];
  final List<Movie> barbarosaMovies = [
    Movie(
      title: 'Barbarosa Season 1 Episode 1',
      youtubeVideoId: 'https://www.youtube.com/watch?v=yxdnuhmhEeA',
      introduction:
          '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
      cast: [
        'Engin Altan Düzyatan Oruç Reis ',
        'Ulaş Tuna Astepe Hızır Reis',
        'Yetkin Dikinciler İshak Ağa',
        'Caner Topçu İlyas Reis',
        'Pelin Akil Altan Isabel',
        'Yiğit Özşener Pietro',
        'Bülent Alkis Kemal Reis',
        'Emir Benderlioglu Muhiuddin Piri Reis',
        'Bahadır Yenişehirlioğlu Derviş Huseyin',
        'Cemre Gümeli Meryem/Maria',
      ],
      director: 'Dogan Umit Karaca',
      writer: 'Mehmat Burak',
      imdbRating: '9.0',
      duration: '42m 15s',
      releaseDate: '11 Mar 2025',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/XS0qsKibreY?si=ymTpbwiGhfjktSM-',
        'https://youtu.be/a_cLxXyK9hg?si=_X1T_XN2nP3qJKBv',
        'https://youtu.be/7RO_Y1l_oaM?si=EpGKamM5K_kcPaZO',
        'https://youtu.be/0TaEbdOiPHM?si=fNVOa1mHMJ80rUkK',
        'https://youtu.be/3qBBdF7CZq0?si=BbQGwQhCPkVQBMiA',
        'https://youtu.be/bFso6XHEpUE?si=y8VX8tJg9G5V6Mit',
        'https://youtu.be/ZIrz8QWUO9k?si=NfReyl0xyjXdGn2r',
      ],
      seasons: [
        'https://youtu.be/bM46sykU1Fo?si=XqMntP8PrmjznVc7',
        'https://youtu.be/zwswl2DC0Eg?si=Qssivwhcpkysh5mV',
        'https://youtu.be/dZ-V1AlAUKM?si=dsnlhTlXPHVxoiSO',
        'https://youtu.be/P-rgrS4KE1I?si=W9vBkx_bWKW88LT6',
        'https://youtu.be/ttL8qtdpH_8?si=WO67ZQ8XVr19J-kr',
      ],
      episodes: [
        'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
        'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
        'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
        'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
        'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
        'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
        'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
        'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
        'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
      ],
    ),
    Movie(
      title: 'Barbarosa Season 1 Episode 2',
      youtubeVideoId: 'https://www.youtube.com/watch?v=bM46sykU1Fo',
      introduction:
          '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
      cast: [
        'Engin Altan Düzyatan Oruç Reis ',
        'Ulaş Tuna Astepe Hızır Reis',
        'Yetkin Dikinciler İshak Ağa',
        'Caner Topçu İlyas Reis',
        'Pelin Akil Altan Isabel',
        'Yiğit Özşener Pietro',
        'Bülent Alkis Kemal Reis',
        'Emir Benderlioglu Muhiuddin Piri Reis',
        'Bahadır Yenişehirlioğlu Derviş Huseyin',
        'Cemre Gümeli Meryem/Maria',
      ],
      director: 'Dogan Umit Karaca',
      writer: 'Mehmat Burak',
      imdbRating: '9.0',
      duration: '42m 15s',
      releaseDate: '11 Mar 2025',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/rMfqZfY0WZo?si=tfzQByEmVqY3A9qi',
        'https://youtu.be/toh3CBCxmSE?si=MfGeOWQP1T9xEapw',
        'https://youtu.be/JDtTKnqJsQA?si=hkFeLD-19Tn_6R10',
        'https://youtu.be/Y1pls0Vo7AQ?si=Hhjsgwi9fqWAMezH',
        'https://youtu.be/WdmMqmSfpCU?si=DYTQRxzNkW7yo8T2',
        'https://youtu.be/p6VFu2N3gao?si=6W0OiQKYWCwIeJJN',
        'https://youtu.be/bFso6XHEpUE?si=gsnXHPvDRbVD6dwX',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
        'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
        'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
        'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
      ],
      episodes: [
        'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
        'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
        'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
        'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
        'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
        'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
        'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
        'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
        'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
      ],
    ),
    Movie(
      title: 'Barbarosa Season 1 Episode 3',
      youtubeVideoId: 'https://www.youtube.com/watch?v=2jQnDK5xUIQ',
      introduction:
          '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
      cast: [
        'Engin Altan Düzyatan Oruç Reis ',
        'Ulaş Tuna Astepe Hızır Reis',
        'Yetkin Dikinciler İshak Ağa',
        'Caner Topçu İlyas Reis',
        'Pelin Akil Altan Isabel',
        'Yiğit Özşener Pietro',
        'Bülent Alkis Kemal Reis',
        'Emir Benderlioglu Muhiuddin Piri Reis',
        'Bahadır Yenişehirlioğlu Derviş Huseyin',
        'Cemre Gümeli Meryem/Maria',
      ],
      director: 'Dogan Umit Karaca',
      writer: 'Mehmat Burak',
      imdbRating: '9.0',
      duration: '42m 15s',
      releaseDate: '11 Mar 2025',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
        'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
        'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
        'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
        'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
        'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
        'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
        'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
      ],
      episodes: [
        'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
        'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
        'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
        'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
        'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
        'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
        'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
        'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
      ],
    ),
    Movie(
      title: 'Barbarosa Season 1 Episode 4',
      youtubeVideoId: 'https://www.youtube.com/watch?v=5mYfULsIy0o',
      introduction:
          '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
      cast: [
        'Engin Altan Düzyatan Oruç Reis ',
        'Ulaş Tuna Astepe Hızır Reis',
        'Yetkin Dikinciler İshak Ağa',
        'Caner Topçu İlyas Reis',
        'Pelin Akil Altan Isabel',
        'Yiğit Özşener Pietro',
        'Bülent Alkis Kemal Reis',
        'Emir Benderlioglu Muhiuddin Piri Reis',
        'Bahadır Yenişehirlioğlu Derviş Huseyin',
        'Cemre Gümeli Meryem/Maria',
      ],
      director: 'Dogan Umit Karaca',
      writer: 'Mehmat Burak',
      imdbRating: '9.0',
      duration: '42m 15s',
      releaseDate: '11 Mar 2025',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
        'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
        'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
        'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
        'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
        'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
        'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
        'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
      ],
      episodes: [
        'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
        'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
        'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
        'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
        'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
        'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
        'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
        'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
      ],
    ),
    Movie(
      title: 'Barbarosa Season 1 Episode 5',
      youtubeVideoId: 'https://www.youtube.com/watch?v=oGioAp4B8Zw',
      introduction:
          '''Barbarossa - Sword of the Mediterranean will take viewers on a historic journey across the Ottoman Empire based on the life of 16th-century Ottoman admiral "Barbaros" Hayreddin Pasha and the adventures of four brothers who become seafarers. The drama series retells this adventure through the stories of four brothers; Ishak, Oruc, Hizir, and Ilyas, fighting high tides and the secrets of the seas. It focuses on their pursuit of a holy secret with the help of Master Suleyman, and during the course of their journey, they make enemies in, Pietro; the Pope's hand reaching out to the Mediterranean who is also pursuing the secret and organizes an attack against their ship. But this doesn't stop the brothers and they continue their original quest to find the holy secret all the while fighting their enemies at high tides.''',
      cast: [
        'Engin Altan Düzyatan Oruç Reis ',
        'Ulaş Tuna Astepe Hızır Reis',
        'Yetkin Dikinciler İshak Ağa',
        'Caner Topçu İlyas Reis',
        'Pelin Akil Altan Isabel',
        'Yiğit Özşener Pietro',
        'Bülent Alkis Kemal Reis',
        'Emir Benderlioglu Muhiuddin Piri Reis',
        'Bahadır Yenişehirlioğlu Derviş Huseyin',
        'Cemre Gümeli Meryem/Maria',
      ],
      director: 'Dogan Umit Karaca',
      writer: 'Mehmat Burak',
      imdbRating: '9.0',
      duration: '42m 15s',
      releaseDate: '11 Mar 2025',
      genres: ['Action', 'Crime', 'Drama'],
      languages: ['English', 'Mandarin'],
      subtitles: ['English', 'Spanish'],
      tags: ['IMAX', '4K', 'Dolby'],
      trailers: [
        'https://youtu.be/TTGIHiLwyDY?si=ACuhYu_yqtwyq-vf',
        'https://youtu.be/DP265tJqdUs?si=OrrRGZzXMFsGC7S0',
        'https://youtu.be/JQBwOohx88U?si=3UkhbEwt5zMEfxjl',
        'https://youtu.be/SXP5Dd3465E?si=0P0kllsKYyrjnIkX',
        'https://youtu.be/dDQmadTk1mE?si=rsx_1OOgu0ZMbGls',
      ],
      seasons: [
        'https://www.youtube.com/watch?v=yxdnuhmhEeA&list=PLj-INzURwZ452Wvhn0psd8uqTOgvFGXeB',
        'https://youtu.be/L6M7Gi-3HsI?si=1KB0g5H5uP8FdZBV',
        'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
        'https://youtu.be/x0S7noW2-9c?si=pdfyqXaHcYscIfSo',
      ],
      episodes: [
        'https://youtu.be/yxdnuhmhEeA?si=84z4cR2kzaVyuZ_z',
        'https://youtu.be/z47I1wmXltM?si=s3qBiYka5Pmb3Sz9',
        'https://youtu.be/0D8CRrRMqiE?si=JVuMhd1zlfosQ7zo',
        'https://youtu.be/lTOcNcYfbBg?si=cMrgm0y1rtA_4yDR',
        'https://youtu.be/5hDyTVCy_0g?si=RXjrctvU8OCok02V',
        'https://youtu.be/pyn6G4oM3Tk?si=Ql3toIm0PSdbEd0J',
        'https://youtu.be/N0rDfeZz_3M?si=Wp_lYneUlzTf2jUb',
        'https://youtu.be/9eQLCboFRZA?si=-Oap6NHgqu2AIPOW',
      ],
    ),
  ];

  int _currentFeaturedIndex = 0;
  @override
  void initState() {
    super.initState();
    _tabPageController = PageController(initialPage: _selectedTabIndex);
    _pageController = PageController(initialPage: _currentFeaturedIndex);
    _isPlayingList = List.generate(featuredVideos.length, (_) => false);

    _allMovies = [...movies, ...featuredMovies, ...trendingMovies];
    _featuredControllers = featuredVideos.map((url) {
      final videoId = YoutubePlayer.convertUrlToId(url) ?? '';
      return YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
          disableDragSeek: true,
          loop: false,
          isLive: false,
          forceHD: true,
          enableCaption: true,
          useHybridComposition: true,
        ),
      )..addListener(_videoListener);
    }).toList();
  }

  String? _extractVideoId(String url) {
    try {
      final uri = Uri.parse(url);
      if (uri.host.contains('youtu.be')) {
        if (uri.pathSegments.isNotEmpty) {
          return uri.pathSegments.first;
        }
      }
      return YoutubePlayer.convertUrlToId(url);
    } catch (e) {
      return null;
    }
  }

  void _toggleVideoPlayback() {
    if (_currentFeaturedIndex >= 0 &&
        _currentFeaturedIndex < _featuredControllers.length) {
      final controller = _featuredControllers[_currentFeaturedIndex];
      // Check if ID is present
      if (controller.initialVideoId.isEmpty) return;

      if (controller.value.isPlaying) {
        controller.pause();
      } else {
        if (!controller.value.isReady ||
            controller.value.playerState == PlayerState.unknown) {
          controller.load(controller.initialVideoId);
        } else {
          controller.play();
        }
      }
      setState(() {});
    }
  }

  void _videoListener() {
    if (mounted) {
      for (int i = 0; i < _featuredControllers.length; i++) {
        bool isPlaying = _featuredControllers[i].value.isPlaying;
        if (_isPlayingList[i] != isPlaying) {
          setState(() {
            _isPlayingList[i] = isPlaying;
          });
        }
      }
    }
  }

  @override
  void deactivate() {
    for (final controller in _featuredControllers) {
      if (controller.value.isPlaying) {
        controller.pause();
      }
    }
    super.deactivate();
  }

  @override
  void dispose() {
    _pageController.dispose();

    for (final controller in _featuredControllers) {
      controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: _isSearching
          ? _buildSearchResults()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: PageView(
                    controller: _tabPageController,
                    onPageChanged: (index) {
                      setState(() {
                        _selectedTabIndex = index;
                      });
                    },
                    children: [_getBody(context)],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Movie> movies,
    required VoidCallback seeAll,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: seeAll,
                child: const Text(
                  'See all',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 178,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';

                return GestureDetector(
                  onTap: () async {
                    final indexInFeatured = featuredVideos.indexWhere(
                      (url) => _extractVideoId(url) == videoId,
                    );
                    if (indexInFeatured != -1) {
                      for (var controller in _featuredControllers) {
                        controller.pause();
                      }

                      await _pageController.animateToPage(
                        indexInFeatured,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );

                      await Future.delayed(const Duration(milliseconds: 300));
                      final controller = _featuredControllers[indexInFeatured];

                      controller.load(videoId);

                      Future.delayed(const Duration(milliseconds: 200), () {
                        controller.play();
                      });

                      setState(() {
                        _currentFeaturedIndex = indexInFeatured;
                      });
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ContentDetailInfoScreen(
                            movie: movie,
                            userModel: widget.userModel,
                            firebaseUser: widget.firebaseUser,
                          ),
                        ),
                      );
                    }
                  },
                  child: Container(
                    width: 123,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: Color(0xffF5F5F5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            'https://img.youtube.com/vi/$videoId/0.jpg',
                            height: 100,
                            width: 123,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 100,
                                width: 123,
                                color: Color(0xffF5F5F5),
                                child: const Icon(
                                  Icons.error,
                                  color: Colors.black,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/video-circle.png",
                                width: 18,
                                height: 18,
                                color: Colors.black,
                              ),
                              SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  movie.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 9),
                        Padding(
                          padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/profileicon.png",
                                width: 16,
                                height: 16,
                              ),
                              SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  movie.writer,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  Widget _buildSearchResults() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search Results',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16),
          if (_searchResults.isEmpty)
            Center(
              child: Text(
                _searchController.text.isEmpty
                    ? 'Start typing to search'
                    : 'No results found',
                style: TextStyle(color: Colors.grey),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio:
                    1, // Is ko zyada krny sy height km ho gi 1 ka mtlb hy hitni height hy
                //itni hi width hy
              ),
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final movie = _searchResults[index];
                final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
                return GestureDetector(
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffF5F5F5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min, // Add this line
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            'https://img.youtube.com/vi/$videoId/0.jpg',
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 120,
                                color: Colors.grey[300],
                                child: Icon(Icons.error),
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8,
                            right: 8,
                            top: 8,
                            bottom: 5, // Set bottom padding to 5px
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min, // Add this line
                            children: [
                              Text(
                                movie.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                movie.director,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  void _showVideoInfo() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Video Info',
            style: TextStyle(color: Colors.black),
          ),
          content: const Text(
            'This is the video information. You can add details like title, description, duration, etc.',
            style: TextStyle(color: Colors.black),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                SizedBox(
                  height: 250,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: featuredVideos.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentFeaturedIndex = index;
                      });
                      for (int i = 0; i < _featuredControllers.length; i++) {
                        if (i != index) _featuredControllers[i].pause();
                      }
                    },
                    itemBuilder: (context, index) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: YoutubePlayer(
                          key: ValueKey(
                            _featuredControllers[index].initialVideoId,
                          ),
                          controller: _featuredControllers[index],
                          showVideoProgressIndicator: true,
                          progressIndicatorColor: Colors.blue,
                          progressColors: const ProgressBarColors(
                            playedColor: Colors.blue,
                            handleColor: Colors.blueAccent,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomActionButton(
                      backgroundColor: Colors.teal,
                      text: _isPlayingList[_currentFeaturedIndex]
                          ? "Pause"
                          : "Play Now",
                      width: MediaQuery.of(context).size.width * 0.91,
                      iconAssetPath: _isPlayingList[_currentFeaturedIndex]
                          ? 'assets/images/pause.png'
                          : 'assets/images/play.png',
                      onPressed: _toggleVideoPlayback,
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomActionButton(
                      text: "Watchlist",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WatchListMoviesScreen(
                              userModel: widget.userModel,
                              firebaseUser: widget.firebaseUser,
                            ),
                          ),
                        );
                      },
                      width: MediaQuery.of(context).size.width * 0.45,
                      textColor: Colors.white,
                      backgroundColor: Colors.teal.shade300,
                      imageColor: Colors.white,
                      imageHeight: 20,
                      imageWidth: 20,
                      iconAssetPath: "assets/images/add-circle.png",
                      height: 44,
                    ),
                    CustomActionButton(
                      text: "Info",
                      onPressed: _showVideoInfo,
                      width: MediaQuery.of(context).size.width * 0.45,
                      textColor: Colors.white,
                      imageColor: Colors.white,
                      imageHeight: 20,
                      imageWidth: 20,
                      backgroundColor: Colors.teal.shade300,
                      iconAssetPath: "assets/images/info-circle.png",
                      height: 44,
                    ),
                  ],
                ),
              ],
            ),
          ),
          _buildSection(
            title: 'Continue Watching',
            movies: featuredMovies,
            seeAll: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieListScreen(
                    title: 'Continue Watching',
                    movies: featuredMovies,
                    userModel: widget.userModel,
                    firebaseUser: widget.firebaseUser,
                  ),
                ),
              );
            },
          ),
          _buildSection(
            title: 'Trending Now',
            movies: movies,
            seeAll: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieListScreen(
                    movies: movies,
                    title: 'Trending Now',
                    userModel: widget.userModel,
                    firebaseUser: widget.firebaseUser,
                  ),
                ),
              );
            },
          ),
          _buildSection(
            title: 'Subscribed Creators',
            movies: trendingMovies,
            seeAll: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieListScreen(
                    title: 'Subscribed Creators',
                    movies: trendingMovies,
                    userModel: widget.userModel,
                    firebaseUser: widget.firebaseUser,
                  ),
                ),
              );
            },
          ),
          _buildSection(
            title: 'Barbarosa',
            movies: barbarosaMovies,
            seeAll: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieListScreen(
                    title: 'Barbarosa',
                    movies: barbarosaMovies,
                    userModel: widget.userModel,
                    firebaseUser: widget.firebaseUser,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

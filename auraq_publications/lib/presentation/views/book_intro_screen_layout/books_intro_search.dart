import 'dart:async';
import 'package:auraq_publications/presentation/views/book_intro_screen_layout/authors_module/horizontal_books_index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import 'books_intro_screen_layout.dart';
import 'detail_screen.dart';
import 'dramas_widget.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'movies_widget.dart';

List<Movie> movies = [
  Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1,890 PKR",
      author: "Ain Kawish"
  ),
  Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",
      author: "Ain Kawish"
  ),
  Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
  Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
  Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",   author: "Ain Kawish"),
  Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",   author: "Ain Kawish"),
  Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",   author: "Ain Kawish"),
  Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",   author: "Ain Kawish"),
  Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",   author: "Ain Kawish"),
  Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",   author: "Ain Kawish"),
  Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",   author: "Ain Kawish"),
  Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",   author: "Ain Kawish"),
  Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",   author: "Ain Kawish"),
  Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE" ,  author: "Ain Kawish"),
];
List<Movie> tvShows = [
  Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",   author: "Ain Kawish"),
  Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
  Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
  Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
  Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
  Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
  Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
  Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
  Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",   author: "Ain Kawish"),
  Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
  Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
  Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
  Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
  Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
];
class HomeScreenSearch extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  const HomeScreenSearch({super.key, required this.firebaseUser, required this.userModel});

  @override
  State<HomeScreenSearch> createState() => _HomeScreenSearchState();
}


class _HomeScreenSearchState extends State<HomeScreenSearch> {
  PageController _pageController = PageController();
  bool _isGlobalSearching = false;
  TextEditingController _globalSearchController = TextEditingController();
  List<Movie> _globalSearchResults = [];
  void _toggleGlobalSearch() {
    setState(() {
      _isGlobalSearching = !_isGlobalSearching;
      if (!_isGlobalSearching) {
        _globalSearchController.clear();
        _globalSearchResults.clear();
      }
    });
  }
  void _performGlobalSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _globalSearchResults.clear();
      } else {
        List<Movie> allMovies = _getAllMovies();
        _globalSearchResults = allMovies
            .where((movie) =>
            movie.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  List<Movie> _getAllMovies() {
    List<Movie> allMovies = [];
    allMovies.addAll(movies);
    allMovies.addAll(horrorMovies);
    allMovies.addAll(romanticMovies);
    allMovies.addAll(actionMovies);
    allMovies.addAll(fantasyMovies);
    allMovies.addAll(emotionalMovies);
    allMovies.addAll(educationMovies);
    allMovies.addAll(religiousMovies);
    allMovies.addAll(historicalDramas);
    allMovies.addAll(crimeDramas);
    allMovies.addAll(romanticDramas);
    allMovies.addAll(featuredContent);
    allMovies.addAll(trendingNow);
    allMovies.addAll(shorts);
    allMovies.addAll(tvShows);
    allMovies.addAll(recommendedForYou);
    allMovies.addAll(mangas);
    allMovies.addAll(graphicNovels);
    allMovies.addAll(comics);
    allMovies.addAll(afsany);
    allMovies.addAll(urduStories);
    allMovies.addAll(urduLiterature);
    return allMovies;
  }


  final Map<String, CategoryData> _categories = {};
  @override
  void initState() {
    super.initState();
    // Initialize categories
    _categories.addAll({
      'Recommended For You': CategoryData(
        original: featuredContent,
        filtered: List.from(featuredContent),
        controller: TextEditingController(),
        cardBuilder: (movie) => RecommendedCard(movie: movie, firebaseUser: widget.firebaseUser,
        userModel: widget.userModel,),
      ),
      'Trending Now': CategoryData(
        original: trendingNow,
        filtered: List.from(trendingNow),
        controller: TextEditingController(),
        cardBuilder: (movie) => TrendingCard(movie: movie, firebaseUser: widget.firebaseUser,
        userModel: widget.userModel,),
        listHeight: 220,
      ),
      'Latest': CategoryData(
        original: shorts,
        filtered: List.from(shorts),
        controller: TextEditingController(),
        cardBuilder: (movie) => ShortsCard(movie: movie,
        userModel: widget.userModel,
        firebaseUser: widget.firebaseUser,),
        listHeight: 264,
      ),
      'Bestsellers': CategoryData(
        original: tvShows,
        filtered: List.from(tvShows),
        controller: TextEditingController(),
        cardBuilder: (movie) => TVCard(movie: movie,
        userModel: widget.userModel,
        firebaseUser: widget.firebaseUser,),
        listHeight: 147,
      ),
      'Featured Content': CategoryData(
        original: recommendedForYou,
        filtered: List.from(recommendedForYou),
        controller: TextEditingController(),
        cardBuilder: (movie) => MovieCard(movie: movie, firebaseUser: widget.firebaseUser,
        userModel: widget.userModel,),
      ),
      'Upcoming': CategoryData(
        original: mangas,
        filtered: List.from(mangas),
        controller: TextEditingController(),
        cardBuilder: (movie) => MangasCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
        listHeight: 220,
      ),
      'E-Books': CategoryData(
        original: graphicNovels,
        filtered: List.from(graphicNovels),
        controller: TextEditingController(),
        cardBuilder: (movie) => GraphicCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
      ),
      'Traditional': CategoryData(
        original: comics,
        filtered: List.from(comics),
        controller: TextEditingController(),
        cardBuilder: (movie) => ComicsCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
        listHeight: 270,
      ),
    });
  }
  void _filterCategory(String categoryKey, String query) {
    setState(() {
      _categories[categoryKey]?.filtered = _categories[categoryKey]!.original
          .where((movie) =>
          movie.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }
  Widget _buildSearchableList(String categoryKey) {
    final category = _categories[categoryKey]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          // padding: const EdgeInsets.only(left: 10,right: 10, bottom: 4),
          padding: const EdgeInsets.only(left: 10,right: 10, bottom: 0),
          child: Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: category.isSearching
                      ? TextField(
                    controller: category.controller,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: "Search $categoryKey...",
                      hintStyle: TextStyle(color: Colors.black),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none, // Removes the default border
                      focusedBorder: InputBorder.none,
                    ),
                    style: TextStyle(color: Colors.black),
                    onChanged: (query) => _filterCategory(categoryKey, query),
                  )
                      : Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context) => HorizontalBooksIndex(
                     userModel: widget.userModel,
                     firebaseUser: widget.firebaseUser,
                     listName: categoryKey,
                     list: category.filtered,
                   )));
                      },
                      child: Text(
                        categoryKey,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  category.isSearching ? Icons.close : Icons.search,
                  color: Colors.black,
                ),
                onPressed: () =>
                    setState(() {
                      category.isSearching = !category.isSearching;
                      if (!category.isSearching) {
                        category.controller.clear();
                        _filterCategory(categoryKey, "");
                      }
                    }),
              ),
              // GestureDetector(
              //   onTap: (){
              //     setState(() {
              //       category.isSearching = !category.isSearching;
              //       if (!category.isSearching) {
              //         category.controller.clear();
              //         _filterCategory(categoryKey, "");
              //       }
              //     });
              //   },
              //   child: Icon(  category.isSearching ? Icons.close : Icons.search,
              //     color: Colors.black,),
              // )
            ],
          ),
        ),
        SizedBox(
          height: category.listHeight,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: category.filtered.length,
            itemBuilder: (context, index) =>
                category.cardBuilder(category.filtered[index]),
          ),
        ),
      ],
    );
  }
  int _currentIndex = 0;
  int _selectedIndex = 0;
  final List<String> banners = [

    "assets/images/cover3.jpg",
    "assets/images/cover5.jpg",
    "assets/images/banner.jpg",
    "assets/images/cover6.jpg",
    "assets/images/cover4.jpg",
    "assets/images/cover7.jpg",
    "assets/images/cover8.jpg",
  ];
  List<Movie> movies = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "3,200",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",   author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
  ];
  List<Movie> horrorMovies = [
    Movie(
        rating: 4,
        title: "An Introductory Guide to the Tax Department of Pakistan", imageUrl: "assets/images/gk1.jpg", tag: "Rs 999",   author: "Sanober Sultan Khan"),
    Movie(
        rating: 5,
        title: "Dividend Investing In Pakistan", imageUrl: "assets/images/gk3.jpg", tag: "Rs 899",  author: "Muhammad Irfan Azam"),
    Movie(
        rating: 4,
        title: "Pakistan Unveiled", imageUrl: "assets/images/pakistanbook.jpg", tag: "Rs 1,599",  author: "Makhdoom Shahabuddin"),
    Movie(
        rating: 3,
        title: "Regime Oscillations and Disruptions in Pakistan", imageUrl: "assets/images/gk2.jpg", tag: "Rs 999",  author: "Anish Mishra"),
    Movie(
        rating: 4,
        title: "The Trouble with Media Regulation in Pakistan", imageUrl: "assets/images/generalknowledge.jpg", tag: "Rs 999",   author: "Dr. Muhammad Sajjad"),
    Movie(
        rating: 4,
        title: "Can we Rise as Nation Again", imageUrl: "assets/images/gk4.jpg", tag: "Rs 1,000",   author: "Waseem Iqbal"),
    Movie(
        rating: 2,
        title: "Pakistan Problems Solutions", imageUrl: "assets/images/gk5.jpg", tag: "Rs 499",   author: "Agha Sher Hamid Zaman"),
    Movie(
      description : "The purpose of this book is to bring out that constant Indian belligerence, threats, and direct and indirect aggression, shaped Pakistan Army’s size, organization, weapons, and doctrine from 1947 to 2017."
        ,rating: 3,
        title: "Indian Military Threat And Pakistan Army", imageUrl: "assets/images/gk8.jpg", tag: "Rs 999",   author: "Maj Gen Syed Ithar Hussain Shah (R)"),



  ];
  List<Movie> romanticMovies = [
    Movie(
        rating: 4,
        title: "Organic Chemistry Workbook", imageUrl: "assets/images/romance2.jpg", tag: "Rs 1,199",  author: "Syeda Khair ul Bariyah"),
    Movie(
        rating: 3,
        title: "Circulate", imageUrl: "assets/images/romance3.jpg", tag: "Rs 1,299",  author: "Abdul Hadi Abbasi"),
    Movie(
        rating: 5,
        title: "Lunar Laments", imageUrl: "assets/images/romance4.jpg", tag: "Rs 1,350",  author: "Zahra Noor Awais"),
    Movie(
        rating: 5,
        title: "Homeopathic Fundamentals", imageUrl: "assets/images/romance5.jpg", tag: "Rs 1,199",   author: "H/Dr. Zubia Qureshi"),
    Movie(
        rating: 5,
        title: "Contemporary Management Theory and Practice", imageUrl: "assets/images/romance1.jpg", tag: "Rs 1,600",   author: "Irfan Ullah, Farrukh Abbas, Raja Mazhar Hameed, Muhammad Asif Zaheer"),
    Movie(
      description: "This book ‘Theories of International Relations’ presents the main conceptual systems that help understand the world and its myriad affairs.",
        rating: 4,
        title: "Theories of International Relations", imageUrl: "assets/images/education1.jpg", tag: "Rs 990",   author: "Khurshid Ali Singay"),

  ];
  List<Movie> actionMovies = [

    Movie(
        rating: 4,
        title: "Mudslinging", imageUrl: "assets/images/fantasy2.jpeg", tag: "Rs 899",  author: "Nauman Afzal"),
    Movie(
        rating: 3,
        title: "Life Lessons", imageUrl: "assets/images/fantasy4.jpg", tag: "Rs 1,200",   author: "Fatima Niaz Malook"),
    Movie(
        rating: 3,
        title: "The Human Infection And Selected Essays", imageUrl: "assets/images/fantasy1.jpg", tag: "Rs 999",   author: "Dr Muhammad Ahmed Abdullah"),
    Movie(
        rating: 4,
        title: "The Song She never Got to Sing", imageUrl: "assets/images/fantasy3.jpeg", tag: "Rs 999",  author: "F.K. Jadoon"),
    Movie(
        rating: 4,
        title: "Pakistan Traveller", imageUrl: "assets/images/fantasy5.jpg", tag: "Rs 1,600",  author: "Tim Blight"),
    Movie(
      description: "An aesthetic aroma of life and thoughts” is a collection of thought provoking prose poetry.",
        rating: 3,
        title: "An Aesthetic Aroma of Life And Thoughts", imageUrl: "assets/images/fantasy6.jpg", tag: "Rs 1,000",  author: "Afshan Kanwal"),



  ];
  List<Movie> fantasyMovies = [
    Movie(
        rating: 5,
        title: "Qalandar: Earth Needed A Superhero", imageUrl: "assets/images/suspense1.jpg", tag: "Rs 1,000",   author: "Faraz Ahmed"),
    Movie(
        rating: 4,
        title: "Divided Species", imageUrl: "assets/images/suspense2.jpg", tag: "Rs 695",   author: "Muhammad Omar Iftikhar"),
    Movie(
        rating: 3,
        title: "The Hawthorne Asylum", imageUrl: "assets/images/suspense3.jpg", tag: "Rs 1,499",   author: "Natasha Mubashar"),
    Movie(
        rating: 4,
        title: "The Biggest Sin", imageUrl: "assets/images/suspense4.jpg", tag: "Rs 999",  author: "Aasma Batool"),
    Movie(
        rating: 3,
        title: "Spectacle of a Deceit – True Story", imageUrl: "assets/images/suspense5.jpg", tag: "Rs 800",  author: "Haroon Qureshi"),
    Movie(
        rating: 4,
        title: "The Grim Hours", imageUrl: "assets/images/suspense6.jpg", tag: "Rs 1,399",   author: "Rafay Baloch"),
    Movie(
        rating: 5,
        title: "When the Heavens Split Asunder", imageUrl: "assets/images/suspense7.jpg", tag: "Rs 999",   author: "Seemeen Khan Yousufzai"),

   Movie(
     description: "Murder mystery 1 is about a murder of a magician who was killed while the performance of his trick.",
        rating: 4,
        title: "Murder Mystery 1", imageUrl: "assets/images/fantasy7.jpg", tag: "Rs 800",   author: "Shams uz Zoha"),
  ];
  List<Movie> emotionalMovies = [

    Movie(
        rating: 5,
        title: "Caged Butterfly", imageUrl: "assets/images/emotional1.jpg", tag: "Rs 1,800",   author: "Dua Baber"),
    Movie(
        rating: 3,
        title: "Sweet Depression", imageUrl: "assets/images/emotional2.jpg", tag: "Rs 1,200",  author: "Eman Fatima Nabil"),
    Movie(
        rating: 4,
        title: "Confessions of a Grandmother", imageUrl: "assets/images/emotional3.jpg", tag: "Rs 999",  author: "Yasmin Elahi"),
    Movie(
        rating: 5,
        title: "Chase of Beauty", imageUrl: "assets/images/emotional4.jpg", tag: "Rs 899",  author: "Konab Ghumman"),
    Movie(
        rating: 5,
        title: "Unthankful Society", imageUrl: "assets/images/emotional5.jpg", tag: "Rs 1,050",  author: "Safia Alam"),
    Movie(
        rating: 4,
        title: "Emotional Legacy", imageUrl: "assets/images/emotional6.jpg", tag: "Rs 1,099",  author: "Laila Sandlaeen"),
    Movie(
      description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
        rating: 3,
        title: "Gul – The Flower", imageUrl: "assets/images/romance6.jpg", tag: "Rs 799",  author: "Cydrah Asad"),
    Movie(
      description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 4,
        title: "I Have Sky in Place of Soul", imageUrl: "assets/images/romance7.jpg", tag: "Rs 800",  author: "Sara Nazir"),

  ];
  List<Movie> educationMovies = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",   author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),




  ];
  List<Movie> religiousMovies = [
    Movie(
        rating: 5,
        title: "Underpinnings of Islamic Economics Banking and Finance", imageUrl: "assets/images/religious1.jpg", tag: "Rs 700",   author: "Dr. Muhammad Awais, Dr. Omar Khalid Bhatti, Dr. Ibrahim Guran Yumusak"),
    Movie(
        rating: 5,
        title: "Muhammad The Greatest Strategist", imageUrl: "assets/images/religious4.jpg", tag: "RS 1,399",   author: "Saima Gul"),
    Movie(
        rating: 5,
        title: "Political Analysis of Seerah Nabvi (PBUH)", imageUrl: "assets/images/politicial_analysis.jpg", tag: "RS 2,400",   author: "Dr Haroune Bobecrine"),
    Movie(
        rating: 4,
        title: "Quran Journal", imageUrl: "assets/images/religious3.jpeg", tag: "Rs 2,299",  author: "Amna Bilal"),
    Movie(
        rating: 5,
        title: "Qalb and Quran", imageUrl: "assets/images/religious5.jpeg", tag: "Rs 1,200",   author: "Amna Bilal"),
    Movie(
        rating: 5,
        title: "An Invitation to Islam", imageUrl: "assets/images/religious6.jpg", tag: "Rs 10,000",   author: "Dr Rubina Aslam Khan"),
    Movie(
        rating: 5,
        title: "The Wrapped One", imageUrl: "assets/images/religious7.jpg", tag: "Rs 1,299",   author: "Umer Javed"),
    Movie(
        rating: 5,
        title: "Inspired By Quran", imageUrl: "assets/images/religiousurdu6.jpg", tag: "Rs 999",   author: "Ahmad Abrar"),
    Movie(
      description: "The book is about Duniya and Jannah and how a one certain thing changed my whole life into Jannah by giving me love, breathe and woman of paradise.",
        rating: 4,
        title: "One Day in Jannah", imageUrl: "assets/images/religious8.jpg", tag: "Rs 799",   author: "Tahani Nadeem"),



 ];
  List<Movie> historicalDramas = [
    Movie(
        rating: 5,
        title: "Khutbat Hajjatul Wida", imageUrl: "assets/images/religiousurdu1.jpg", tag: "Rs 999",   author: "Sajid Hussain Qureshi"),
    Movie(
        rating: 5,
        title: "Political Analysis of Seerah Nabvi (PBUH)", imageUrl: "assets/images/religiousurdu2.jpg", tag: "Rs 2,400",   author: "Dr Haroune Bobecrine"),
    Movie(
        rating: 3,
        title: "Aurad e Salik", imageUrl: "assets/images/religiousurdu3.png", tag: "Rs 2,000",   author: "Syed Shaukat Zoha"),
    Movie(
        rating: 4,
        title: "Dar e Aagahi", imageUrl: "assets/images/religiousurdu4.jpg", tag: "Rs 999",  author: "Eram Sadiq"),


    Movie(
        rating: 4,
        title: "Siraat e Mustaqeem", imageUrl: "assets/images/religiousurdu5.jpg", tag: "Rs 1,750",   author: "Syeda Milishq Jillani"),

  ];
  List<Movie> crimeDramas = [

    Movie(
        rating: 5,
        title: "Dast e Imtehan", imageUrl: "assets/images/novels1.jpg", tag: "Rs 1,250",   author: "Zaffar Manzoor Meeraki"),
    Movie(
        rating: 4,
        title: "Andaz e Rabt", imageUrl: "assets/images/novel2.jpg", tag: "Rs 1,199",   author: "Javeria Siddique"),

    Movie(
        rating: 3,
        title: "Tum bin Jiya Jae Kese", imageUrl: "assets/images/novel3.jpg", tag: "Rs 1,200",   author: "Sumaira Kulsoom"),
    Movie(
        rating: 3,
        title: "Ghaibana si Muhabbat", imageUrl: "assets/images/novel4.jpg", tag: "Rs 1,250",   author: "Safia Alam"),


    Movie(
        rating: 5,
        title: "Mohabbat Parast", imageUrl: "assets/images/novel5.jpg", tag: "Rs 800",   author: "Dr Atteeq"),

    Movie(
        rating: 3,
        title: "Thokren", imageUrl: "assets/images/novel6.jpg", tag: "Rs 1,050",  author: "Waqar Ahmed Pari"),

    Movie(
        rating: 5,
        title: "Siraat e Mustiqeem", imageUrl: "assets/images/story1.jpg", tag: "Rs 1,050",  author: "Shazia Rana"),






  ];
  List<Movie> romanticDramas = [
    Movie(
        rating: 5,
        title: "Ghazliat e Khalid", imageUrl: "assets/images/poetry1.jpg", tag: "Rs 1,499",  author: "Khalid Siddiqui"),
    Movie(
        rating: 3,
        title: "Rukh e Mehr o Maah", imageUrl: "assets/images/poetry4.jpg", tag: "Rs 1,250",  author: "Zarwa Roy"),
    Movie(
        rating: 4,
        title: "Imkaan Yaqeen", imageUrl: "assets/images/poetry2.jpg", tag: "Rs 999",  author: "Huma Maryam"),
   Movie(
        rating: 2,
        title: "Zindaan", imageUrl: "assets/images/poetry3.jpg", tag: "Rs 1,599",  author: "Mansoor Ahmed"),
    Movie(
        rating: 3,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 3,
        title: "Ummul Kainat", imageUrl: "assets/images/poetry5.jpg", tag: "Rs 1,399",   author: "Dr Rubina Aslam Khan"),
    Movie(
        rating: 4,
        title: "Peshter", imageUrl: "assets/images/poetry6.jpg", tag: "Rs 999",   author: "Zain Kamal Syed"),
    Movie(
        rating: 3,
        title: "Ik Ana Parast", imageUrl: "assets/images/poetry7.jpg", tag: "Rs 1,050",   author: "Safia Alam"),
    Movie(
        rating: 3,
        title: "Mehw e Ishq", imageUrl: "assets/images/poetry8.jpg", tag: "Rs 850",   author: "Samrooz Ahmed"),
    Movie(
        rating: 4,
        title: "La Hasil", imageUrl: "assets/images/poetry9.jpg", tag: "Rs 599",   author: "Osama Bin Rizwan"),
    Movie(
        rating: 3,
        title: "Ishq e Adan", imageUrl: "assets/images/poetry10.jpg", tag: "Rs 800",   author: "Adnan Adan"),
    Movie(
        rating: 2,
        title: "Cheekhta Sannata", imageUrl: "assets/images/poetry11.jpg", tag: "Rs 1,050",   author: "Asad Yousafzai"),
    Movie(
        rating: 4,
        title: "Ijtemai Khud Kashi", imageUrl: "assets/images/poetry12.jpg", tag: "Rs 1,500",   author: "Saba Muazzam Ali"),
    Movie(
        rating: 4,
        title: "Bia", imageUrl: "assets/images/poetry13.jpg", tag: "Rs 1,199",   author: "Jahanzeb Malik"),
    Movie(
        rating: 3,
        title: "Kachi Neend k Khawab", imageUrl: "assets/images/poetry14.jpg", tag: "Rs 999",   author: "Zehra Qamar"),
    Movie(
      description: "محمد حنیف شاہجہانپوری کی خوبصورت شاعری کا دیوان۔",
        rating: 3,
        title: "Kulyat e Hanif", imageUrl: "assets/images/poetry15.jpg", tag: "Rs 1,200",   author: "Muhammad Hanif Shahjahanpuri"),
    Movie(
      description: "امیر مہدی کے خوبصورت کلام کا مجموعہ",
        rating: 4,
        title: "Tazeen", imageUrl: "assets/images/poetry16.jpg", tag: "Rs 799",   author: "Amir Mehdi"),
    Movie(
      description: "حنا اکرام کی خوبصورت شاعری کا مجموعہ کلام۔",
        rating: 3,
        title: "Wo Meray Khawab Thay", imageUrl: "assets/images/poetry17.jpg", tag: "Rs 800",   author: "Hina Ikram"),












  ];
  List<Movie> afsany = [
    Movie(
        rating: 5,
        title: "Khaak", imageUrl: "assets/images/afsany1.jpg", tag: "Rs 1,200",  author: "Hafsa Saeed"),
    Movie(
        rating: 3,
        title: "Ishq Jazeera", imageUrl: "assets/images/afsany2.jpg", tag: "Rs 1,200",  author: "Kiran Dildar"),
    Movie(
        rating: 4,
        title: "Pehla Aasman", imageUrl: "assets/images/afsany3.jpg", tag: "Rs 899",  author: "Saleha Nauman"),
    Movie(
        rating: 2,
        title: "Illa Hu", imageUrl: "assets/images/afsany4.jpg", tag: "Rs 699",  author: "Sunehr Ishaq"),
    Movie(
        rating: 2,
        title: "Tere Rubroo", imageUrl: "assets/images/afsnay5.jpg", tag: "Rs 850",  author: "Shaikh Farooq Ahmed"),
    Movie(
        rating: 3,
        title: "Jaam e Bay Talab", imageUrl: "assets/images/afsany5.jpg", tag: "Rs 1,599",  author: "Shifa Huma"),
    Movie(
        rating: 2,
        title: "Zandagi Rehmat ya Zehmat", imageUrl: "assets/images/afsany6.jpg", tag: "Rs 1,000",  author: "Suriya Rasool Buksh, Nafeeza Abdul Jalil"),













  ];
  List<Movie> urduStories = [
    Movie(
        rating: 2,
        title: "Goongay Khayalat ka Maatam", imageUrl: "assets/images/story4.jpg", tag: "Rs 1,099",  author: "Kiran Abbas"),
    Movie(
        rating: 3,
        title: "Aks Beetian", imageUrl: "assets/images/story2.jpg", tag: "Rs 1,050",  author: "Pehchaan Group Members"),
    Movie(
        rating: 5,
        title: "Zra Sa Num", imageUrl: "assets/images/zrasanum.jpg", tag: "Rs 1,400",  author: "Bint-e-Muavia"),
    Movie(
        rating: 4,
        title: "Khawab Kahania", imageUrl: "assets/images/story5.jpg", tag: "Rs 1,199",  author: "Syed Ahtesham"),
    Movie(
        rating: 3,
        title: "Nazr ka Dhoka", imageUrl: "assets/images/story6.jpg", tag: "Rs 999",  author: "Aisohg Nafri"),
    Movie(
        rating: 4,
        title: "Tum bin Jiya Jae Kese", imageUrl: "assets/images/novel3.jpg", tag: "Rs 1,200",   author: "Sumaira Kulsoom"),
    Movie(
      description: "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
        rating: 5,
        title: "Ghaddari ka Dagh", imageUrl: "assets/images/story7.jpg", tag: "Rs 999",   author: "Zamra Irfan"),
  ];
  List<Movie> urduLiterature = [
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 4,
        title: "Ijtemai Khud Kashi", imageUrl: "assets/images/poetry12.jpg", tag: "Rs 1,500",   author: "Saba Muazzam Ali"),
    Movie(
        rating: 5,
        title: "Aks e Rawanee", imageUrl: "assets/images/literature1.jpg", tag: "Rs 1,200",   author: "A Selection Of Urdu Poetry"),
    Movie(
        rating: 3,
        title: "Kauma", imageUrl: "assets/images/literature2.jpg", tag: "Rs 1,199",   author: "Iftikhar Ahmed"),
    Movie(
      description: "داستان محبت مقابلے کا انعام یافتہ ناول ۔",
        rating: 5,
        title: "Salaad se Steak Tak", imageUrl: "assets/images/literature3.jpg", tag: "Rs 1,000",   author: "Fatima Rehamn"),
    Movie(
        description: "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
        rating: 5,
        title: "Ghaddari ka Dagh", imageUrl: "assets/images/story7.jpg", tag: "Rs 999",   author: "Zamra Irfan"),
    Movie(
        description: "یہ کتاب ہر اس انسان کے لیے ہے جو زندگی کو سمجھنے کی کوشش میں ہلکان ہوتا رہتا ہے اورزندگی کی کشمکش میں الجھ کے خدا کے ساتھ اپنا تعلق توڑتا اور جوڑتا رہتا ہے۔",
        rating: 4,
        title: "Daastan e Zeest", imageUrl: "assets/images/literature4.jpg", tag: "Rs 1,050",   author: "Advocate Iqra Tariq"),
    Movie(
        description: "اس کتاب میں ی اُن لطیف سے جذبوں کی عکاسی کی گئی ہے جن کو ہر لمحہ محسوس کرنے کی ضرورت ہوتی ہے اور اُن احساسات و جذبات کے رنگوں کی بات کی گئی ہے جن کو اگر انسان اپنے دل میں نہ صرف محسوس کرے بلکہ ان کو اگر وہ اپنے دل میں بسا لے تو اس کی زندگی گل و گلزار ہو سکتی ہے",
        rating: 4,
        title: "Muhabbat kay Rang", imageUrl: "assets/images/literature5.jpg", tag: "Rs 1,099",   author: "Afzal Ansari"),
    Movie(
        description: "اگر آپ “میں ہی کیوں؟ ” جیسے سوال کا جواب ڈھونڈ رہے ہیں تو اس کتاب کو پڑھنے میں دیر نہ کریں۔",
        rating: 5,
        title: "Qafas", imageUrl: "assets/images/afsany7.jpg", tag: "Rs 1,000",   author: "Mahwish Talib"),
    Movie(
        description: "سماج کےعناصر (اسلامی اورمغربی افکار) مصنف نےمعاشرےکےبیشترعناصراورخصوصیات کاتفصیلی تذکرہ کیاہے۔",
        rating: 3,
        title: "Samaj kay Anasir", imageUrl: "assets/images/literature6.jpg", tag: "Rs 799",   author: "Dr Azizullah Jan"),
    Movie(
        description: "سماج کےعناصر (اسلامی اورمغربی افکار) مصنف نےمعاشرےکےبیشترعناصراورخصوصیات کاتفصیلی تذکرہ کیاہے۔",
        rating: 4,
        title: "Fan e Tehqeeq", imageUrl: "assets/images/literature7.jpg", tag: "Rs 800",   author: "Ghosia Irfan"),
    Movie(
        description: "کتاب گونج، نثر، نظم اور غزل پر مشتمل دل پذیر نقش کی صورت یہ کتاب مرتب کی گئی ہے۔",
        rating: 3,
        title: "Goonj", imageUrl: "assets/images/literature8.jpg", tag: "Rs 1,199",   author: "Mariam Shoaib Admani"),

  ];






  List<Movie> featuredContent = [
    Movie(
        rating: 5,
        title: "Zra Sa Num", imageUrl: "assets/images/zrasanum.jpg", tag: "Rs 1,400",  author: "Bint-e-Muavia"),
    Movie(
        rating: 4,
        title: "Nehang", imageUrl: "assets/images/nhang2.jpg", tag: "Rs 2,000",  author: "Rabail Rani"),
    Movie(
        rating: 3,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 2,
        title: "Majboor Baap", imageUrl: "assets/images/majboorbaap.jpg", tag: "Rs 2,300",  author: "Shakeel Ahmed"),
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 1,
        title: "When I Was In China", imageUrl: "assets/images/china.jpg", tag: "Rs 2,000",  author: "M Majid Shah"),
    Movie(
        rating: 4,
        title: "Flying With Trimmed Wings", imageUrl: "assets/images/fly.jpg", tag: "Rs 1,200",  author: "Namra Nasir"),




  ];
  List<Movie> trendingNow = [

    Movie(
        rating: 3,
        title: "The Love That Could Not Be", imageUrl: "assets/images/trending2.jpg", tag: "Rs 1,400",  author: "Anny Kamal Laghari"),
    Movie(
        rating: 3,
        title: "The Face of the Moon", imageUrl: "assets/images/trending3.jpg", tag: "Rs 950",  author: "Mahrukh Siddiqui"),
    Movie(
        rating: 4,
        title: "Ember in the Dusk", imageUrl: "assets/images/trending4.jpg", tag: "Rs 1,199",  author: "Onaira Khan"),
    Movie(
        rating: 4,
        title: "Singing The Tale Of Serenity Shores", imageUrl: "assets/images/trending1.jpg", tag: "Rs 1,299",   author: "Humera Mehboob"),
    Movie(
        rating: 5,
        title: "Zra Sa Num", imageUrl: "assets/images/zrasanum.jpg", tag: "Rs 1,400",  author: "Ain Kawish"),
    Movie(
        rating: 4,
        title: "Nehang", imageUrl: "assets/images/nhang2.jpg", tag: "Rs 2,000",  author: "Rabail Rani"),
    Movie(
        rating: 2,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 3,
        title: "Majboor Baap", imageUrl: "assets/images/majboorbaap.jpg", tag: "Rs 2,300",  author: "Shakeel Ahmed"),
    Movie(
        rating: 4,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 4,
        title: "When I Was In China", imageUrl: "assets/images/china.jpg", tag: "Rs 2,000",  author: "M Majid Shah"),
    Movie(
        rating: 3,
        title: "Flying With Trimmed Wings", imageUrl: "assets/images/fly.jpg", tag: "Rs 1,200",  author: "Namra Nasir"),





  ];
  List<Movie> shorts = [
    Movie(
        rating: 4,
        title: "Organizational Resilience", imageUrl: "assets/images/latest1.jpg", tag: "Rs 1,790",  author: "Dr. Liaqat Amin Satti"),
    Movie(
        rating: 3,
        title: "Men aur Mera Mianwali", imageUrl: "assets/images/latest2.jpg", tag: "Rs 999",  author: "Dr Tariq Masood Khan Niazi Shahbaz Khel"),
    Movie(
        rating: 5,
        title: "A Rare Mirror of God", imageUrl: "assets/images/latest3.jpg", tag: "Rs 599",  author: "Afzal Askari"),
    Movie(
        rating: 3,
        title: "Roshan Gali ka Wali", imageUrl: "assets/images/latest4.jpg", tag: "Rs 1,199",   author: "Khaliq Razzaq Rajpoot"),

  ];
  List<Movie> comics = [
    Movie(
        rating: 3,
        title: "Umeed Ki Kiran", imageUrl: "assets/images/comic_one.jpg", tag: "Rs 1,400",   author: "Aneeta Yaqoob"),
    Movie(
        rating: 4,
        title: "The Loud Whispers in the Wilderness", imageUrl: "assets/images/comics1.jpg", tag: "Rs 999",  author: "Samiya Raheem"),
    Movie(
        rating: 3,
        title: "The Moon has My Heart", imageUrl: "assets/images/comics2.jpg", tag: "Rs 1,399",  author: "Khizra Zaheer"),
    Movie(
        rating: 5,
        title: "The Ice is Black", imageUrl: "assets/images/comics3.jpg", tag: "Rs 1,499",  author: "Akasious (Kinza Asghar Khan)"),
    Movie(
        rating: 5,
        title: "God is Near", imageUrl: "assets/images/comics4.jpg", tag: "Rs 1,600",  author: "Saad Imran"),
    Movie(
        rating: 3,
        title: "Women and Fractures", imageUrl: "assets/images/comcis5.jpg", tag: "Rs 999",  author: "Salvia Islam"),
    Movie(
        rating: 4,
        title: "Best of My Aches", imageUrl: "assets/images/comics6.jpg", tag: "Rs 1,400",  author: "Urwa Sheikh"),
    Movie(
        rating: 3,
        title: "Petals & Paradoxes", imageUrl: "assets/images/comics7.jpg", tag: "Rs 1,499",  author: "Zaryab Fatima"),

  ];
  List<Movie> tvShows = [
    Movie(
        rating: 3,
        title: "Gulab ka Phool", imageUrl: "assets/images/bestseller1.jpg", tag: "Rs 850",   author: "Sumayya Shahid"),
    Movie(
        rating: 4,
        title: "Afsana e Zindagi", imageUrl: "assets/images/bestseller2.jpg", tag: "Rs 799",  author: "Sunehar Ishaq"),
    Movie(
        rating: 3,
        title: "Dagh Dagh", imageUrl: "assets/images/bestseller3.jpg", tag: "Rs 1,300",  author: "Aftab Ahmed Kahn Chakwali"),
    Movie(
        rating: 4,
        title: "Nawisht-e-Sahar", imageUrl: "assets/images/bestseller4.jpg", tag: "Rs 1,400",  author: "Adnan Bin Junaid"),
    Movie(
        rating: 5,
        title: "Zra Sa Num", imageUrl: "assets/images/zrasanum.jpg", tag: "Rs 1,400",  author: "Bint-e-Muavia"),
    Movie(
        rating: 3,
        title: "Nehang", imageUrl: "assets/images/nhang2.jpg", tag: "Rs 2,000",  author: "Rabail Rani"),
    Movie(
        rating: 4,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 3,
        title: "Majboor Baap", imageUrl: "assets/images/majboorbaap.jpg", tag: "Rs 2,300",  author: "Shakeel Ahmed"),
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 4,
        title: "When I Was In China", imageUrl: "assets/images/china.jpg", tag: "Rs 2,000",  author: "M Majid Shah"),
    Movie(
        rating: 3,
        title: "Flying With Trimmed Wings", imageUrl: "assets/images/fly.jpg", tag: "Rs 1,200",  author: "Namra Nasir"),

  ];
  List<Movie> recommendedForYou = [
    Movie(
        rating: 5,
        title: "Political Analysis of Seerah Nabvi (PBUH)", imageUrl: "assets/images/politicial_analysis.jpg", tag: "RS 2,400",   author: "Dr Haroune Bobecrine"),
    Movie(
        rating: 4,
        title: "Pakistan Unveiled", imageUrl: "assets/images/pakistanbook.jpg", tag: "₨ 1,599",  author: "Makhdoom Shahabuddin"),
    Movie(
        rating: 3,
        title: "The Falcon In The Alps", imageUrl: "assets/images/falcon.jpg", tag: "RS 1,500",  author: "Shaheen Fazal"),
    Movie(
        rating: 4,
        title: "Ethereal Escapes", imageUrl: "assets/images/escapes.jpg", tag: "₨ 1,199",  author: "Alisha Rehman"),
    Movie(
        rating: 3,
        title: "Yes I am Mad", imageUrl: "assets/images/mad.jpg", tag: "₨ 1,499",  author: "Maria Arif Janjua"),
    Movie(
        rating: 3,
        title: "Journey and Surrender", imageUrl: "assets/images/surrender.jpg", tag: "₨ 1,299",  author: "Humera Mehboob"),

  ];
  List<Movie> mangas = [
    Movie(
        rating: 3,

        title: "Cosmos of Time", imageUrl: "assets/images/upcoming1.jpg", tag: "Rs 1,999",   author: "Hussnain Ali Hassan Mangi"),
    Movie(
        rating: 5,

        title: "Qalam k Sath Dosti", imageUrl: "assets/images/upcoming2.jpg", tag: "Rs 2,200",  author: "Kiran Qureshi"),
    Movie(
        rating: 4,

        title: "Haqeeqat e Muntazir", imageUrl: "assets/images/upcoming3.jpg", tag: "Rs 1,290",  author: "Umair Zafar"),
    Movie(
      rating: 2,
        title: "The Ashes of Feelings", imageUrl: "assets/images/upcoming4.jpg", tag: "Rs 1,499",  author: "Akasious"),
    Movie(
        rating: 3,
        title: "Nehang", imageUrl: "assets/images/nhang2.jpg", tag: "Rs 2,000",  author: "Rabail Rani"),
    Movie(
        rating: 4,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 3,
        title: "Majboor Baap", imageUrl: "assets/images/majboorbaap.jpg", tag: "Rs 2,300",  author: "Shakeel Ahmed"),
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 4,
        title: "When I Was In China", imageUrl: "assets/images/china.jpg", tag: "Rs 2,000",  author: "M Majid Shah"),
    Movie(
        rating: 3,
        title: "Flying With Trimmed Wings", imageUrl: "assets/images/fly.jpg", tag: "Rs 1,200",  author: "Namra Nasir"),

  ];
  List<Movie> graphicNovels = [
    Movie(
        rating: 5,

        title: "Mehwar", imageUrl: "assets/images/ebook1.jpg", tag: "Rs 1,899",   author: "Yahya Noori"),
    Movie(
        rating: 4,

        title: "Russia Under Putin", imageUrl: "assets/images/ebook2.jpg", tag: "Rs 999",  author: "Sanober Sultan Khan"),
    Movie(
        rating: 3,

        title: "Conscious Endurance", imageUrl: "assets/images/ebook3.jpg", tag: "Rs 850",  author: "Khadeja Shuja Ashrafi"),
    Movie(
        rating: 5,

        title: "Dividend Investing In Pakistan", imageUrl: "assets/images/ebook4.jpg", tag: "Rs 899",  author: "Muhammad Irfan Azam"),
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: (){
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => NavigationScreen(selectedIndex: 4, userModel: widget.userModel, firebaseUser:
                widget.firebaseUser,),
              ),
                  (route) => false,
            );
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0, bottom: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(41.5),
              child: CachedNetworkImage(
                width: 83,
                height: 83,
                imageUrl: widget.userModel.profilepic!,
                fit: BoxFit.fill,
                placeholder: (context, url) =>
                    Image.asset('assets/images/logo_two-removebg-preview.png'),
                errorWidget: (context, url, error) =>
                    Image.asset('assets/images/logo_two-removebg-preview.png'),
              ),
            ),
          ),
        ),
        centerTitle: true,
        // leading: IconButton(
        //   onPressed: () => Navigator.pop(context),
        //
        //   icon: const Icon(Icons.arrow_back, color: Colors.black),
        // ),
        title: _isGlobalSearching
            ?
        // TextField(
        //   controller: _globalSearchController,
        //   autofocus: true,
        //   style: const TextStyle(color: Colors.white),
        //   decoration: const InputDecoration(
        //     hintText: "Search all movies...",
        //     hintStyle: TextStyle(color: Colors.white70),
        //     border: InputBorder.none,
        //   ),
        //   onChanged: _performGlobalSearch,
        // )
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Container(
            width: double.infinity,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: _globalSearchController,
                autofocus: true,
              decoration: InputDecoration(
                fillColor: Colors.white,
                labelText: "Search all books...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colors.black, // Border color is black
                    width: 0.5, // Border width is 0.5px
                  ),
                ),
                // Border when the TextField is focused
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context)
                        .primaryColor, // Default color (theme-based)
                    width: 0.5, // Border width remains 0.5px
                  ),
                ),
              ),
              onChanged: _performGlobalSearch,
            ),
          ),
        )
            : const Text("E-Books Reader", style: TextStyle(color: Colors.black)),
        // actions: [
        //   IconButton(
        //     icon: Icon(
        //       _isGlobalSearching ? Icons.close : Icons.search,
        //       color: Colors.black,
        //     ),
        //     onPressed: _toggleGlobalSearch,
        //   ),
        // ],
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 9.0),
            child: Container(
              padding: EdgeInsets.all(8),
              width: 47,
              height: 47,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Color(0xffF5F5F5),
              ),
              child: Center(
                // child: IconButton(
                //   icon: Icon(
                //     _isGlobalSearching ? Icons.close : Icons.search,
                //     color: Colors.black,
                //   ),
                //   onPressed: _toggleGlobalSearch,
                // ),
                child: GestureDetector(
                  onTap: (){
                    _toggleGlobalSearch();
                  },
                  child: _isGlobalSearching ? Icon(Icons.close) : Image.asset(
                    "assets/images/search-normal.png" , fit: BoxFit.fill,
                    width: 17,
                    height:
                    17,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
        backgroundColor:  Colors.white,
      ),
      body:
      _isGlobalSearching
          ? _buildGlobalSearchResults()
          :
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(),
            // const SizedBox(height: 8),

            _buildSearchableList('Recommended For You'),
            // const SizedBox(height: 8),
            _buildSearchableList("Trending Now",),
            // const SizedBox(height: 8),
            _buildSearchableList("Latest",),
            // const SizedBox(height: 8),
            _buildSearchableList("Bestsellers"),
            // const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 2.0),
              child: _buildSearchableList("Featured Content",),
            ),
            const SizedBox(height: 8),
            _buildSearchableList("Upcoming"),
            // const SizedBox(height: 8),
            _buildSearchableList("E-Books"),
            // const SizedBox(height: 8),
            _buildSearchableList("Traditional",),
            const SizedBox(height: 8),
            Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 8.0),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      double screenWidth = constraints.maxWidth;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(height: 20, width: 5),
                          _buildTabButton("English", 0, screenWidth),
                          _buildTabButton("Urdu", 1, screenWidth),
                          const SizedBox(height: 20, width: 5),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  _selectedIndex == 0 ? _buildMoviesList() : _buildDramaList(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }


  // Widget _buildHeaderSection() {
  //   return Stack(
  //     children: [
  //       SizedBox(
  //         height: MediaQuery.of(context).size.height * 0.24,
  //         width: double.infinity,
  //         child: PageView.builder(
  //           controller: _pageController,
  //           itemCount: banners.length,
  //           onPageChanged: (index) {
  //             setState(() {
  //               _currentIndex = index;
  //             });
  //           },
  //           itemBuilder: (context, index) {
  //             return Image.asset(
  //               banners[index],
  //               fit: BoxFit.fill,
  //               width: double.infinity,
  //             );
  //           },
  //         ),
  //       ),
  //       // Positioned(
  //       //   bottom: 10,
  //       //   left: 10,
  //       //   child: Column(
  //       //     crossAxisAlignment: CrossAxisAlignment.start,
  //       //     children: [
  //       //       const Text(
  //       //         "Salahuddin",
  //       //         style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.transparent),
  //       //       ),
  //       //       const SizedBox(height: 5),
  //       //       Row(
  //       //         children: const [
  //       //           Icon(Icons.lock, color: Colors.transparent, size: 16),
  //       //           SizedBox(width: 5),
  //       //           Text("Free trial of Prime", style: TextStyle(color: Colors.transparent)),
  //       //         ],
  //       //       ),
  //       //     ],
  //       //   ),
  //       // ),
  //       Positioned(
  //         bottom: 20,
  //         left: MediaQuery.of(context).size.width / 2 - 20,
  //         child: SmoothPageIndicator(
  //           controller: _pageController,
  //           count: banners.length,
  //           effect: const ExpandingDotsEffect(
  //             dotHeight: 8,
  //             dotWidth: 8,
  //             activeDotColor: Colors.white,
  //             dotColor: Colors.grey,
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }
  Widget _buildHeaderSection() {
    return Stack(
      alignment: Alignment.bottomCenter,  // Aligns the SmoothPageIndicator to the center bottom
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.24,
          width: double.infinity,
          child: PageView.builder(
            controller: _pageController,
            itemCount: banners.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Image.asset(
                banners[index],
                fit: BoxFit.fill,
                width: double.infinity,
              );
            },
          ),
        ),
        Positioned(
          bottom: 10, // Fine-tune the distance from the bottom
          child: SmoothPageIndicator(
            controller: _pageController,
            count: banners.length,
            effect: const ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Colors.white,
              dotColor: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabButton(String title, int index, double screenWidth) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.08,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: _selectedIndex == index ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title,
            style: TextStyle(
              color: _selectedIndex == index ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: screenWidth * 0.035,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoviesList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCategorySection('Educational Books', romanticMovies),

          _romanticMoviesList(),
          _buildCategorySection('Emotional Books', emotionalMovies),

          _emotionalMoviesList(),
          _buildCategorySection('Religious Books', religiousMovies),

          _religiousMoviesList(),
          _buildCategorySection('General Knowledge Books', horrorMovies),
          _horrorMoviesList(),
          _buildCategorySection('Fantasy Books', actionMovies),
          _actionMoviesList(),

          _buildCategorySection('Thriller & Suspense', fantasyMovies),
          _fantasyMoviesList(),
          //
          // _buildCategorySection('Educational movies'),
          // _educationMoviesList(),

          SizedBox(height: 7),
        ],
      ),
    );
  }

  Widget _buildDramaList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCategorySection('Religious Books', historicalDramas),
          _historicalDramasList(),
          _buildCategorySection('Urdu Novels', crimeDramas),

          _crimeDramasList(),
          _buildCategorySection('Urdu Poetry', romanticDramas),

          _romanticDramasList(),
          _buildCategorySection('Afsany', afsany),
          _afsanyList(),
          _buildCategorySection('Urdu Stories', urduStories),
          _storyList(),
          _buildCategorySection('Urdu Literature', urduLiterature),

          _literatureList(),
          // _buildCategorySection('Religious Books', historicalDramas),
          //
          // _historicalDramasList(),
          SizedBox(height: 7),
        ],
      ),
    );
  }


  Widget _buildCategorySection(String title,
      List<Movie> itemList) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
              maxLines: 1,
              overflow:
              TextOverflow.ellipsis,
              title, style: TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.w600)),
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) =>
            HorizontalBooksIndex(listName: title, list: itemList, firebaseUser: widget.firebaseUser,
                userModel: widget.userModel)));

          }, icon: Icon(Icons.arrow_forward, color: Colors.black)),
        ],
      ),
    );
  }



  Widget _emotionalMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: emotionalMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie:emotionalMovies[index], firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,);
        },
      ),
    );
  }

  Widget _horrorMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: horrorMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: horrorMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _romanticMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: romanticMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: romanticMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }

  Widget _actionMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: actionMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: actionMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _fantasyMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: fantasyMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: fantasyMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }

  Widget _educationMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: educationMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: educationMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _religiousMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: religiousMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: religiousMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _historicalDramasList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: historicalDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: historicalDramas[index], userModel: widget.userModel,
          firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }

  Widget _afsanyList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: afsany.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: afsany[index], userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _storyList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: urduStories.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: urduStories[index], userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _literatureList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: urduLiterature.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: urduLiterature[index], userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _crimeDramasList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: crimeDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: crimeDramas[index],
          userModel: widget.userModel,
          firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _romanticDramasList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: romanticDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: romanticDramas[index],
            userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _buildGlobalSearchResults() {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.6,
        mainAxisSpacing: 10,
        crossAxisSpacing: 8,
      ),
      itemCount: _globalSearchResults.length,
      itemBuilder: (context, index) {
        Movie movie = _globalSearchResults[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  rating: movie.rating!,
                  userModel: widget.userModel,
                  firebaseUser: widget.firebaseUser,
                  tag: movie.tag,
                  author : movie.author,
                  img: movie.imageUrl,
                  name: movie.title,
                ),
              ),
            );
          },
          child:
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Color(0xffF5F5F5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        movie.imageUrl,
                        fit: BoxFit.fill,
                        width: double.infinity,
                        height: 150,
                      ),
                    ),


                  ],
                ),
                const SizedBox(height: 3),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,
                    movie.title,
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),

                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                  child: Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


class MovieCard extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie movie;
  const MovieCard({super.key, required this.movie, required this.userModel, required this.firebaseUser});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            userModel: userModel,
            firebaseUser: firebaseUser,
            tag: movie.tag,  author : movie.author, name: movie.title)));
      },
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: 130, height: 150),
                ),
                if (movie.isNew)
                  Positioned(

                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.tag,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                movie.title,
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),

              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              child: Text(
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}

class TrendingCard extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie movie;
  const TrendingCard({super.key, required this.movie, required this.userModel, required this.firebaseUser});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
             rating : movie.rating!,
             userModel: userModel,
            firebaseUser: firebaseUser,
            tag: movie.tag, author : movie.author,  name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.46,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 147),
                ),
                if (movie.isNew)
                  Positioned(

                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        movie.tag,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 5),
            //   child: Row(
            //     crossAxisAlignment: CrossAxisAlignment.center,
            //     children: [
            //       Image.asset(
            //         'assets/images/bookpage.png',
            //         width: 12,
            //         height: 12,
            //         color: Color(0xff323232),
            //       ),
            //       SizedBox(width: 4),
            //       Text(
            //         maxLines: 1,
            //         overflow:
            //         TextOverflow.ellipsis,
            //         movie.title,
            //         style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            //
            //       ),
            //     ],
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/bookpage.png',
                    width: 12,
                    height: 12,
                    color: Color(0xff323232),
                  ),
                  SizedBox(width: 4),
                  Flexible( // ✅ Prevents overflow
                    child: Text(
                      movie.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:  [
                  Image.asset(
                    'assets/images/profileicon.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/pricebook.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.tag, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MangasCard extends StatelessWidget {
  final Movie movie;
  final UserModelChat userModel;
  final User firebaseUser;

  const MangasCard({super.key, required this.movie, required this.userModel, required this.firebaseUser});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            userModel: userModel,
            firebaseUser: firebaseUser,
            tag: movie.tag,   author : movie.author,   name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.46,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 147),
                ),
                if (movie.isNew)
                  Positioned(

                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        movie.tag,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/bookpage.png',
                    width: 12,
                    height: 12,
                    color: Color(0xff323232),
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      movie.title,
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:  [
                  Image.asset(
                    'assets/images/profileicon.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/pricebook.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.tag, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ShortsCard extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie movie;
  const ShortsCard({super.key, required this.movie, required this.userModel, required this.firebaseUser});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            firebaseUser: firebaseUser,
            userModel: userModel,
            tag: movie.tag,       author : movie.author,  name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.46,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 190),
                ),
                if (movie.isNew)
                  Positioned(
                    top: 46,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        movie.tag,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/bookpage.png',
                    width: 12,
                    height: 12,
                    color: Color(0xff323232),
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.title,
                      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:  [
                  Image.asset(
                    'assets/images/profileicon.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/pricebook.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.tag, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TVCard extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie movie;
  const TVCard({super.key, required this.movie, required this.userModel, required this.firebaseUser});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            userModel: userModel,
            firebaseUser: firebaseUser,
            tag: movie.tag,   author : movie.author,   name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.21,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill,
                      width: MediaQuery.of(context).size.width * 0.21, height: 94),
                ),
                if (movie.isNew)
                  Positioned(

                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        movie.tag,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.title,
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),

              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
              child: Text(
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                 movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}

class RecommendedCard extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie movie;
  const RecommendedCard({super.key, required this.movie, required this.userModel,
  required this.firebaseUser});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            firebaseUser: firebaseUser,
            userModel: userModel,
            tag: movie.tag,
            author : movie.author, name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.31,
        margin: const EdgeInsets.only(left: 4, right: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width:
                  MediaQuery.of(context).size.width * 0.31, height: 150),
                ),
                if (movie.isNew)
                  Positioned(

                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.tag,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.title,
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              child: Text(
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
              movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}

class GraphicCard extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie movie;

  const GraphicCard({super.key, required this.userModel, required this.firebaseUser, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(

        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
              rating: movie.rating!,
              userModel: userModel,
              firebaseUser: firebaseUser,
              tag: movie.tag,   author : movie.author,   name: movie.title)));
        },

      child: Container(
        width: MediaQuery.of(context).size.width * 0.31,
        margin: const EdgeInsets.only(left: 4, right: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width:
                  MediaQuery.of(context).size.width * 0.31, height: 150),
                ),
                if (movie.isNew)
                  Positioned(

                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        movie.tag,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.title,
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              child: Text(
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}

class ComicsCard extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie movie;

  const ComicsCard({super.key, required this.userModel, required this.firebaseUser, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            userModel: userModel,
            firebaseUser: firebaseUser,
            tag: movie.tag,   author : movie.author,   name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.96,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.96, height: 197),
                ),
                if (movie.isNew)
                  Positioned(
                    top: 46,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.tag,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/bookpage.png',
                    width: 12,
                    height: 12,
                    color: Color(0xff323232),
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.title,
                      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:  [
                  Image.asset(
                    'assets/images/profileicon.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/pricebook.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.tag, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryData {
  List<Movie> original;
  List<Movie> filtered;
  TextEditingController controller;
  bool isSearching;
  Widget Function(Movie) cardBuilder;
  double listHeight;

  CategoryData({
    required this.original,
    required this.filtered,
    required this.controller,
    required this.cardBuilder,
    this.isSearching = false,
    this.listHeight = 204,
  });
}





class BookScreenVideos extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  const BookScreenVideos({super.key, required this.firebaseUser, required this.userModel});

  @override
  State<BookScreenVideos> createState() => _BookScreenVideosState();
}


class _BookScreenVideosState extends State<BookScreenVideos> {
  PageController _pageController = PageController();
  bool _isGlobalSearching = false;
  TextEditingController _globalSearchController = TextEditingController();
  List<Movie> _globalSearchResults = [];
  void _toggleGlobalSearch() {
    setState(() {
      _isGlobalSearching = !_isGlobalSearching;
      if (!_isGlobalSearching) {
        _globalSearchController.clear();
        _globalSearchResults.clear();
      }
    });
  }
  void _performGlobalSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _globalSearchResults.clear();
      } else {
        List<Movie> allMovies = _getAllMovies();
        _globalSearchResults = allMovies
            .where((movie) =>
            movie.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  List<Movie> _getAllMovies() {
    List<Movie> allMovies = [];
    allMovies.addAll(movies);
    allMovies.addAll(horrorMovies);
    allMovies.addAll(romanticMovies);
    allMovies.addAll(actionMovies);
    allMovies.addAll(fantasyMovies);
    allMovies.addAll(emotionalMovies);
    allMovies.addAll(educationMovies);
    allMovies.addAll(religiousMovies);
    allMovies.addAll(historicalDramas);
    allMovies.addAll(crimeDramas);
    allMovies.addAll(romanticDramas);
    allMovies.addAll(featuredContent);
    allMovies.addAll(trendingNow);
    allMovies.addAll(shorts);
    allMovies.addAll(tvShows);
    allMovies.addAll(recommendedForYou);
    allMovies.addAll(mangas);
    allMovies.addAll(graphicNovels);
    allMovies.addAll(comics);
    allMovies.addAll(afsany);
    allMovies.addAll(urduStories);
    allMovies.addAll(urduLiterature);
    return allMovies;
  }


  final Map<String, CategoryData> _categories = {};
  @override
  void initState() {
    super.initState();
    // Initialize categories
    _categories.addAll({
      'Recommended For You': CategoryData(
        original: featuredContent,
        filtered: List.from(featuredContent),
        controller: TextEditingController(),
        cardBuilder: (movie) => RecommendedCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
      ),
      'Trending Now': CategoryData(
        original: trendingNow,
        filtered: List.from(trendingNow),
        controller: TextEditingController(),
        cardBuilder: (movie) => TrendingCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
        listHeight: 220,
      ),
      'Latest': CategoryData(
        original: shorts,
        filtered: List.from(shorts),
        controller: TextEditingController(),
        cardBuilder: (movie) => ShortsCard(movie: movie,
          userModel: widget.userModel,
          firebaseUser: widget.firebaseUser,),
        listHeight: 264,
      ),
      'Bestsellers': CategoryData(
        original: tvShows,
        filtered: List.from(tvShows),
        controller: TextEditingController(),
        cardBuilder: (movie) => TVCard(movie: movie,
          userModel: widget.userModel,
          firebaseUser: widget.firebaseUser,),
        listHeight: 147,
      ),
      'Featured Content': CategoryData(
        original: recommendedForYou,
        filtered: List.from(recommendedForYou),
        controller: TextEditingController(),
        cardBuilder: (movie) => MovieCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
      ),
      'Upcoming': CategoryData(
        original: mangas,
        filtered: List.from(mangas),
        controller: TextEditingController(),
        cardBuilder: (movie) => MangasCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
        listHeight: 220,
      ),
      'E-Books': CategoryData(
        original: graphicNovels,
        filtered: List.from(graphicNovels),
        controller: TextEditingController(),
        cardBuilder: (movie) => GraphicCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
      ),
      'Traditional': CategoryData(
        original: comics,
        filtered: List.from(comics),
        controller: TextEditingController(),
        cardBuilder: (movie) => ComicsCard(movie: movie, firebaseUser: widget.firebaseUser,
          userModel: widget.userModel,),
        listHeight: 270,
      ),
    });
  }
  void _filterCategory(String categoryKey, String query) {
    setState(() {
      _categories[categoryKey]?.filtered = _categories[categoryKey]!.original
          .where((movie) =>
          movie.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }
  Widget _buildSearchableList(String categoryKey) {
    final category = _categories[categoryKey]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          // padding: const EdgeInsets.only(left: 10,right: 10, bottom: 4),
          padding: const EdgeInsets.only(left: 10,right: 10, bottom: 0),
          child: Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: category.isSearching
                      ? TextField(
                    controller: category.controller,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: "Search $categoryKey...",
                      hintStyle: TextStyle(color: Colors.black),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none, // Removes the default border
                      focusedBorder: InputBorder.none,
                    ),
                    style: TextStyle(color: Colors.black),
                    onChanged: (query) => _filterCategory(categoryKey, query),
                  )
                      : Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HorizontalBooksIndex(
                          userModel: widget.userModel,
                          firebaseUser: widget.firebaseUser,
                          listName: categoryKey,
                          list: category.filtered,
                        )));
                      },
                      child: Text(
                        categoryKey,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  category.isSearching ? Icons.close : Icons.search,
                  color: Colors.black,
                ),
                onPressed: () =>
                    setState(() {
                      category.isSearching = !category.isSearching;
                      if (!category.isSearching) {
                        category.controller.clear();
                        _filterCategory(categoryKey, "");
                      }
                    }),
              ),
              // GestureDetector(
              //   onTap: (){
              //     setState(() {
              //       category.isSearching = !category.isSearching;
              //       if (!category.isSearching) {
              //         category.controller.clear();
              //         _filterCategory(categoryKey, "");
              //       }
              //     });
              //   },
              //   child: Icon(  category.isSearching ? Icons.close : Icons.search,
              //     color: Colors.black,),
              // )
            ],
          ),
        ),
        SizedBox(
          height: category.listHeight,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: category.filtered.length,
            itemBuilder: (context, index) =>
                category.cardBuilder(category.filtered[index]),
          ),
        ),
      ],
    );
  }
  int _currentIndex = 0;
  int _selectedIndex = 0;
  final List<String> banners = [
    "assets/images/cover3.jpg",
    "assets/images/cover5.jpg",
    "assets/images/banner.jpg",
    "assets/images/cover6.jpg",
    "assets/images/cover4.jpg",
    "assets/images/cover7.jpg",
    "assets/images/cover8.jpg",

  ];
  List<Movie> movies = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "3,200",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",   author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
  ];
  List<Movie> horrorMovies = [
    Movie(
        rating: 4,
        title: "An Introductory Guide to the Tax Department of Pakistan", imageUrl: "assets/images/gk1.jpg", tag: "Rs 999",   author: "Sanober Sultan Khan"),
    Movie(
        rating: 5,
        title: "Dividend Investing In Pakistan", imageUrl: "assets/images/gk3.jpg", tag: "Rs 899",  author: "Muhammad Irfan Azam"),
    Movie(
        rating: 4,
        title: "Pakistan Unveiled", imageUrl: "assets/images/pakistanbook.jpg", tag: "Rs 1,599",  author: "Makhdoom Shahabuddin"),
    Movie(
        rating: 3,
        title: "Regime Oscillations and Disruptions in Pakistan", imageUrl: "assets/images/gk2.jpg", tag: "Rs 999",  author: "Anish Mishra"),
    Movie(
        rating: 4,
        title: "The Trouble with Media Regulation in Pakistan", imageUrl: "assets/images/generalknowledge.jpg", tag: "Rs 999",   author: "Dr. Muhammad Sajjad"),
    Movie(
        rating: 4,
        title: "Can we Rise as Nation Again", imageUrl: "assets/images/gk4.jpg", tag: "Rs 1,000",   author: "Waseem Iqbal"),
    Movie(
        rating: 2,
        title: "Pakistan Problems Solutions", imageUrl: "assets/images/gk5.jpg", tag: "Rs 499",   author: "Agha Sher Hamid Zaman"),
    Movie(
        description : "The purpose of this book is to bring out that constant Indian belligerence, threats, and direct and indirect aggression, shaped Pakistan Army’s size, organization, weapons, and doctrine from 1947 to 2017."
        ,rating: 3,
        title: "Indian Military Threat And Pakistan Army", imageUrl: "assets/images/gk8.jpg", tag: "Rs 999",   author: "Maj Gen Syed Ithar Hussain Shah (R)"),



  ];
  List<Movie> romanticMovies = [
    Movie(
        rating: 4,
        title: "Organic Chemistry Workbook", imageUrl: "assets/images/romance2.jpg", tag: "Rs 1,199",  author: "Syeda Khair ul Bariyah"),
    Movie(
        rating: 3,
        title: "Circulate", imageUrl: "assets/images/romance3.jpg", tag: "Rs 1,299",  author: "Abdul Hadi Abbasi"),
    Movie(
        rating: 5,
        title: "Lunar Laments", imageUrl: "assets/images/romance4.jpg", tag: "Rs 1,350",  author: "Zahra Noor Awais"),
    Movie(
        rating: 5,
        title: "Homeopathic Fundamentals", imageUrl: "assets/images/romance5.jpg", tag: "Rs 1,199",   author: "H/Dr. Zubia Qureshi"),
    Movie(
        rating: 5,
        title: "Contemporary Management Theory and Practice", imageUrl: "assets/images/romance1.jpg", tag: "Rs 1,600",   author: "Irfan Ullah, Farrukh Abbas, Raja Mazhar Hameed, Muhammad Asif Zaheer"),
    Movie(
        description: "This book ‘Theories of International Relations’ presents the main conceptual systems that help understand the world and its myriad affairs.",
        rating: 4,
        title: "Theories of International Relations", imageUrl: "assets/images/education1.jpg", tag: "Rs 990",   author: "Khurshid Ali Singay"),

  ];
  List<Movie> actionMovies = [

    Movie(
        rating: 4,
        title: "Mudslinging", imageUrl: "assets/images/fantasy2.jpeg", tag: "Rs 899",  author: "Nauman Afzal"),
    Movie(
        rating: 3,
        title: "Life Lessons", imageUrl: "assets/images/fantasy4.jpg", tag: "Rs 1,200",   author: "Fatima Niaz Malook"),
    Movie(
        rating: 3,
        title: "The Human Infection And Selected Essays", imageUrl: "assets/images/fantasy1.jpg", tag: "Rs 999",   author: "Dr Muhammad Ahmed Abdullah"),
    Movie(
        rating: 4,
        title: "The Song She never Got to Sing", imageUrl: "assets/images/fantasy3.jpeg", tag: "Rs 999",  author: "F.K. Jadoon"),
    Movie(
        rating: 4,
        title: "Pakistan Traveller", imageUrl: "assets/images/fantasy5.jpg", tag: "Rs 1,600",  author: "Tim Blight"),
    Movie(
        description: "An aesthetic aroma of life and thoughts” is a collection of thought provoking prose poetry.",
        rating: 3,
        title: "An Aesthetic Aroma of Life And Thoughts", imageUrl: "assets/images/fantasy6.jpg", tag: "Rs 1,000",  author: "Afshan Kanwal"),



  ];
  List<Movie> fantasyMovies = [
    Movie(
        rating: 5,
        title: "Qalandar: Earth Needed A Superhero", imageUrl: "assets/images/suspense1.jpg", tag: "Rs 1,000",   author: "Faraz Ahmed"),
    Movie(
        rating: 4,
        title: "Divided Species", imageUrl: "assets/images/suspense2.jpg", tag: "Rs 695",   author: "Muhammad Omar Iftikhar"),
    Movie(
        rating: 3,
        title: "The Hawthorne Asylum", imageUrl: "assets/images/suspense3.jpg", tag: "Rs 1,499",   author: "Natasha Mubashar"),
    Movie(
        rating: 4,
        title: "The Biggest Sin", imageUrl: "assets/images/suspense4.jpg", tag: "Rs 999",  author: "Aasma Batool"),
    Movie(
        rating: 3,
        title: "Spectacle of a Deceit – True Story", imageUrl: "assets/images/suspense5.jpg", tag: "Rs 800",  author: "Haroon Qureshi"),
    Movie(
        rating: 4,
        title: "The Grim Hours", imageUrl: "assets/images/suspense6.jpg", tag: "Rs 1,399",   author: "Rafay Baloch"),
    Movie(
        rating: 5,
        title: "When the Heavens Split Asunder", imageUrl: "assets/images/suspense7.jpg", tag: "Rs 999",   author: "Seemeen Khan Yousufzai"),

    Movie(
        description: "Murder mystery 1 is about a murder of a magician who was killed while the performance of his trick.",
        rating: 4,
        title: "Murder Mystery 1", imageUrl: "assets/images/fantasy7.jpg", tag: "Rs 800",   author: "Shams uz Zoha"),
  ];
  List<Movie> emotionalMovies = [

    Movie(
        rating: 5,
        title: "Caged Butterfly", imageUrl: "assets/images/emotional1.jpg", tag: "Rs 1,800",   author: "Dua Baber"),
    Movie(
        rating: 3,
        title: "Sweet Depression", imageUrl: "assets/images/emotional2.jpg", tag: "Rs 1,200",  author: "Eman Fatima Nabil"),
    Movie(
        rating: 4,
        title: "Confessions of a Grandmother", imageUrl: "assets/images/emotional3.jpg", tag: "Rs 999",  author: "Yasmin Elahi"),
    Movie(
        rating: 5,
        title: "Chase of Beauty", imageUrl: "assets/images/emotional4.jpg", tag: "Rs 899",  author: "Konab Ghumman"),
    Movie(
        rating: 5,
        title: "Unthankful Society", imageUrl: "assets/images/emotional5.jpg", tag: "Rs 1,050",  author: "Safia Alam"),
    Movie(
        rating: 4,
        title: "Emotional Legacy", imageUrl: "assets/images/emotional6.jpg", tag: "Rs 1,099",  author: "Laila Sandlaeen"),
    Movie(
        description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
        rating: 3,
        title: "Gul – The Flower", imageUrl: "assets/images/romance6.jpg", tag: "Rs 799",  author: "Cydrah Asad"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 4,
        title: "I Have Sky in Place of Soul", imageUrl: "assets/images/romance7.jpg", tag: "Rs 800",  author: "Sara Nazir"),

  ];
  List<Movie> educationMovies = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "NEW MOVIE",   author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Dharavi", imageUrl: "assets/images/adab.jpg", tag: "NEW SEASON",  author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/china.jpg", tag: "NEW MOVIE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/fly.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/zrasanum.jpg", tag: "NEW EPISODE",  author: "Ain Kawish"),




  ];
  List<Movie> religiousMovies = [
    Movie(
        rating: 5,
        title: "Underpinnings of Islamic Economics Banking and Finance", imageUrl: "assets/images/religious1.jpg", tag: "Rs 700",   author: "Dr. Muhammad Awais, Dr. Omar Khalid Bhatti, Dr. Ibrahim Guran Yumusak"),
    Movie(
        rating: 5,
        title: "Muhammad The Greatest Strategist", imageUrl: "assets/images/religious4.jpg", tag: "RS 1,399",   author: "Saima Gul"),
    Movie(
        rating: 5,
        title: "Political Analysis of Seerah Nabvi (PBUH)", imageUrl: "assets/images/politicial_analysis.jpg", tag: "RS 2,400",   author: "Dr Haroune Bobecrine"),
    Movie(
        rating: 4,
        title: "Quran Journal", imageUrl: "assets/images/religious3.jpeg", tag: "Rs 2,299",  author: "Amna Bilal"),
    Movie(
        rating: 5,
        title: "Qalb and Quran", imageUrl: "assets/images/religious5.jpeg", tag: "Rs 1,200",   author: "Amna Bilal"),
    Movie(
        rating: 5,
        title: "An Invitation to Islam", imageUrl: "assets/images/religious6.jpg", tag: "Rs 10,000",   author: "Dr Rubina Aslam Khan"),
    Movie(
        rating: 5,
        title: "The Wrapped One", imageUrl: "assets/images/religious7.jpg", tag: "Rs 1,299",   author: "Umer Javed"),
    Movie(
        rating: 5,
        title: "Inspired By Quran", imageUrl: "assets/images/religiousurdu6.jpg", tag: "Rs 999",   author: "Ahmad Abrar"),
    Movie(
        description: "The book is about Duniya and Jannah and how a one certain thing changed my whole life into Jannah by giving me love, breathe and woman of paradise.",
        rating: 4,
        title: "One Day in Jannah", imageUrl: "assets/images/religious8.jpg", tag: "Rs 799",   author: "Tahani Nadeem"),



  ];
  List<Movie> historicalDramas = [
    Movie(
        rating: 5,
        title: "Khutbat Hajjatul Wida", imageUrl: "assets/images/religiousurdu1.jpg", tag: "Rs 999",   author: "Sajid Hussain Qureshi"),
    Movie(
        rating: 5,
        title: "Political Analysis of Seerah Nabvi (PBUH)", imageUrl: "assets/images/religiousurdu2.jpg", tag: "Rs 2,400",   author: "Dr Haroune Bobecrine"),
    Movie(
        rating: 3,
        title: "Aurad e Salik", imageUrl: "assets/images/religiousurdu3.png", tag: "Rs 2,000",   author: "Syed Shaukat Zoha"),
    Movie(
        rating: 4,
        title: "Dar e Aagahi", imageUrl: "assets/images/religiousurdu4.jpg", tag: "Rs 999",  author: "Eram Sadiq"),


    Movie(
        rating: 4,
        title: "Siraat e Mustaqeem", imageUrl: "assets/images/religiousurdu5.jpg", tag: "Rs 1,750",   author: "Syeda Milishq Jillani"),

  ];
  List<Movie> crimeDramas = [

    Movie(
        rating: 5,
        title: "Dast e Imtehan", imageUrl: "assets/images/novels1.jpg", tag: "Rs 1,250",   author: "Zaffar Manzoor Meeraki"),
    Movie(
        rating: 4,
        title: "Andaz e Rabt", imageUrl: "assets/images/novel2.jpg", tag: "Rs 1,199",   author: "Javeria Siddique"),

    Movie(
        rating: 3,
        title: "Tum bin Jiya Jae Kese", imageUrl: "assets/images/novel3.jpg", tag: "Rs 1,200",   author: "Sumaira Kulsoom"),
    Movie(
        rating: 3,
        title: "Ghaibana si Muhabbat", imageUrl: "assets/images/novel4.jpg", tag: "Rs 1,250",   author: "Safia Alam"),


    Movie(
        rating: 5,
        title: "Mohabbat Parast", imageUrl: "assets/images/novel5.jpg", tag: "Rs 800",   author: "Dr Atteeq"),

    Movie(
        rating: 3,
        title: "Thokren", imageUrl: "assets/images/novel6.jpg", tag: "Rs 1,050",  author: "Waqar Ahmed Pari"),

    Movie(
        rating: 5,
        title: "Siraat e Mustiqeem", imageUrl: "assets/images/story1.jpg", tag: "Rs 1,050",  author: "Shazia Rana"),






  ];
  List<Movie> romanticDramas = [
    Movie(
        rating: 5,
        title: "Ghazliat e Khalid", imageUrl: "assets/images/poetry1.jpg", tag: "Rs 1,499",  author: "Khalid Siddiqui"),
    Movie(
        rating: 3,
        title: "Rukh e Mehr o Maah", imageUrl: "assets/images/poetry4.jpg", tag: "Rs 1,250",  author: "Zarwa Roy"),
    Movie(
        rating: 4,
        title: "Imkaan Yaqeen", imageUrl: "assets/images/poetry2.jpg", tag: "Rs 999",  author: "Huma Maryam"),
    Movie(
        rating: 2,
        title: "Zindaan", imageUrl: "assets/images/poetry3.jpg", tag: "Rs 1,599",  author: "Mansoor Ahmed"),
    Movie(
        rating: 3,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 3,
        title: "Ummul Kainat", imageUrl: "assets/images/poetry5.jpg", tag: "Rs 1,399",   author: "Dr Rubina Aslam Khan"),
    Movie(
        rating: 4,
        title: "Peshter", imageUrl: "assets/images/poetry6.jpg", tag: "Rs 999",   author: "Zain Kamal Syed"),
    Movie(
        rating: 3,
        title: "Ik Ana Parast", imageUrl: "assets/images/poetry7.jpg", tag: "Rs 1,050",   author: "Safia Alam"),
    Movie(
        rating: 3,
        title: "Mehw e Ishq", imageUrl: "assets/images/poetry8.jpg", tag: "Rs 850",   author: "Samrooz Ahmed"),
    Movie(
        rating: 4,
        title: "La Hasil", imageUrl: "assets/images/poetry9.jpg", tag: "Rs 599",   author: "Osama Bin Rizwan"),
    Movie(
        rating: 3,
        title: "Ishq e Adan", imageUrl: "assets/images/poetry10.jpg", tag: "Rs 800",   author: "Adnan Adan"),
    Movie(
        rating: 2,
        title: "Cheekhta Sannata", imageUrl: "assets/images/poetry11.jpg", tag: "Rs 1,050",   author: "Asad Yousafzai"),
    Movie(
        rating: 4,
        title: "Ijtemai Khud Kashi", imageUrl: "assets/images/poetry12.jpg", tag: "Rs 1,500",   author: "Saba Muazzam Ali"),
    Movie(
        rating: 4,
        title: "Bia", imageUrl: "assets/images/poetry13.jpg", tag: "Rs 1,199",   author: "Jahanzeb Malik"),
    Movie(
        rating: 3,
        title: "Kachi Neend k Khawab", imageUrl: "assets/images/poetry14.jpg", tag: "Rs 999",   author: "Zehra Qamar"),
    Movie(
        description: "محمد حنیف شاہجہانپوری کی خوبصورت شاعری کا دیوان۔",
        rating: 3,
        title: "Kulyat e Hanif", imageUrl: "assets/images/poetry15.jpg", tag: "Rs 1,200",   author: "Muhammad Hanif Shahjahanpuri"),
    Movie(
        description: "امیر مہدی کے خوبصورت کلام کا مجموعہ",
        rating: 4,
        title: "Tazeen", imageUrl: "assets/images/poetry16.jpg", tag: "Rs 799",   author: "Amir Mehdi"),
    Movie(
        description: "حنا اکرام کی خوبصورت شاعری کا مجموعہ کلام۔",
        rating: 3,
        title: "Wo Meray Khawab Thay", imageUrl: "assets/images/poetry17.jpg", tag: "Rs 800",   author: "Hina Ikram"),












  ];
  List<Movie> afsany = [
    Movie(
        rating: 5,
        title: "Khaak", imageUrl: "assets/images/afsany1.jpg", tag: "Rs 1,200",  author: "Hafsa Saeed"),
    Movie(
        rating: 3,
        title: "Ishq Jazeera", imageUrl: "assets/images/afsany2.jpg", tag: "Rs 1,200",  author: "Kiran Dildar"),
    Movie(
        rating: 4,
        title: "Pehla Aasman", imageUrl: "assets/images/afsany3.jpg", tag: "Rs 899",  author: "Saleha Nauman"),
    Movie(
        rating: 2,
        title: "Illa Hu", imageUrl: "assets/images/afsany4.jpg", tag: "Rs 699",  author: "Sunehr Ishaq"),
    Movie(
        rating: 2,
        title: "Tere Rubroo", imageUrl: "assets/images/afsnay5.jpg", tag: "Rs 850",  author: "Shaikh Farooq Ahmed"),
    Movie(
        rating: 3,
        title: "Jaam e Bay Talab", imageUrl: "assets/images/afsany5.jpg", tag: "Rs 1,599",  author: "Shifa Huma"),
    Movie(
        rating: 2,
        title: "Zandagi Rehmat ya Zehmat", imageUrl: "assets/images/afsany6.jpg", tag: "Rs 1,000",  author: "Suriya Rasool Buksh, Nafeeza Abdul Jalil"),













  ];
  List<Movie> urduStories = [
    Movie(
        rating: 2,
        title: "Goongay Khayalat ka Maatam", imageUrl: "assets/images/story4.jpg", tag: "Rs 1,099",  author: "Kiran Abbas"),
    Movie(
        rating: 3,
        title: "Aks Beetian", imageUrl: "assets/images/story2.jpg", tag: "Rs 1,050",  author: "Pehchaan Group Members"),
    Movie(
        rating: 5,
        title: "Zra Sa Num", imageUrl: "assets/images/zrasanum.jpg", tag: "Rs 1,400",  author: "Bint-e-Muavia"),
    Movie(
        rating: 4,
        title: "Khawab Kahania", imageUrl: "assets/images/story5.jpg", tag: "Rs 1,199",  author: "Syed Ahtesham"),
    Movie(
        rating: 3,
        title: "Nazr ka Dhoka", imageUrl: "assets/images/story6.jpg", tag: "Rs 999",  author: "Aisohg Nafri"),
    Movie(
        rating: 4,
        title: "Tum bin Jiya Jae Kese", imageUrl: "assets/images/novel3.jpg", tag: "Rs 1,200",   author: "Sumaira Kulsoom"),
    Movie(
        description: "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
        rating: 5,
        title: "Ghaddari ka Dagh", imageUrl: "assets/images/story7.jpg", tag: "Rs 999",   author: "Zamra Irfan"),
  ];
  List<Movie> urduLiterature = [
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 4,
        title: "Ijtemai Khud Kashi", imageUrl: "assets/images/poetry12.jpg", tag: "Rs 1,500",   author: "Saba Muazzam Ali"),
    Movie(
        rating: 5,
        title: "Aks e Rawanee", imageUrl: "assets/images/literature1.jpg", tag: "Rs 1,200",   author: "A Selection Of Urdu Poetry"),
    Movie(
        rating: 3,
        title: "Kauma", imageUrl: "assets/images/literature2.jpg", tag: "Rs 1,199",   author: "Iftikhar Ahmed"),
    Movie(
        description: "داستان محبت مقابلے کا انعام یافتہ ناول ۔",
        rating: 5,
        title: "Salaad se Steak Tak", imageUrl: "assets/images/literature3.jpg", tag: "Rs 1,000",   author: "Fatima Rehamn"),
    Movie(
        description: "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
        rating: 5,
        title: "Ghaddari ka Dagh", imageUrl: "assets/images/story7.jpg", tag: "Rs 999",   author: "Zamra Irfan"),
    Movie(
        description: "یہ کتاب ہر اس انسان کے لیے ہے جو زندگی کو سمجھنے کی کوشش میں ہلکان ہوتا رہتا ہے اورزندگی کی کشمکش میں الجھ کے خدا کے ساتھ اپنا تعلق توڑتا اور جوڑتا رہتا ہے۔",
        rating: 4,
        title: "Daastan e Zeest", imageUrl: "assets/images/literature4.jpg", tag: "Rs 1,050",   author: "Advocate Iqra Tariq"),
    Movie(
        description: "اس کتاب میں ی اُن لطیف سے جذبوں کی عکاسی کی گئی ہے جن کو ہر لمحہ محسوس کرنے کی ضرورت ہوتی ہے اور اُن احساسات و جذبات کے رنگوں کی بات کی گئی ہے جن کو اگر انسان اپنے دل میں نہ صرف محسوس کرے بلکہ ان کو اگر وہ اپنے دل میں بسا لے تو اس کی زندگی گل و گلزار ہو سکتی ہے",
        rating: 4,
        title: "Muhabbat kay Rang", imageUrl: "assets/images/literature5.jpg", tag: "Rs 1,099",   author: "Afzal Ansari"),
    Movie(
        description: "اگر آپ “میں ہی کیوں؟ ” جیسے سوال کا جواب ڈھونڈ رہے ہیں تو اس کتاب کو پڑھنے میں دیر نہ کریں۔",
        rating: 5,
        title: "Qafas", imageUrl: "assets/images/afsany7.jpg", tag: "Rs 1,000",   author: "Mahwish Talib"),
    Movie(
        description: "سماج کےعناصر (اسلامی اورمغربی افکار) مصنف نےمعاشرےکےبیشترعناصراورخصوصیات کاتفصیلی تذکرہ کیاہے۔",
        rating: 3,
        title: "Samaj kay Anasir", imageUrl: "assets/images/literature6.jpg", tag: "Rs 799",   author: "Dr Azizullah Jan"),
    Movie(
        description: "سماج کےعناصر (اسلامی اورمغربی افکار) مصنف نےمعاشرےکےبیشترعناصراورخصوصیات کاتفصیلی تذکرہ کیاہے۔",
        rating: 4,
        title: "Fan e Tehqeeq", imageUrl: "assets/images/literature7.jpg", tag: "Rs 800",   author: "Ghosia Irfan"),
    Movie(
        description: "کتاب گونج، نثر، نظم اور غزل پر مشتمل دل پذیر نقش کی صورت یہ کتاب مرتب کی گئی ہے۔",
        rating: 3,
        title: "Goonj", imageUrl: "assets/images/literature8.jpg", tag: "Rs 1,199",   author: "Mariam Shoaib Admani"),

  ];
  List<Movie> featuredContent = [
    Movie(
        rating: 5,
        title: "Zra Sa Num", imageUrl: "assets/images/zrasanum.jpg", tag: "Rs 1,400",  author: "Bint-e-Muavia"),
    Movie(
        rating: 4,
        title: "Nehang", imageUrl: "assets/images/nhang2.jpg", tag: "Rs 2,000",  author: "Rabail Rani"),
    Movie(
        rating: 3,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 2,
        title: "Majboor Baap", imageUrl: "assets/images/majboorbaap.jpg", tag: "Rs 2,300",  author: "Shakeel Ahmed"),
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 1,
        title: "When I Was In China", imageUrl: "assets/images/china.jpg", tag: "Rs 2,000",  author: "M Majid Shah"),
    Movie(
        rating: 4,
        title: "Flying With Trimmed Wings", imageUrl: "assets/images/fly.jpg", tag: "Rs 1,200",  author: "Namra Nasir"),




  ];
  List<Movie> trendingNow = [

    Movie(
        rating: 3,
        title: "The Love That Could Not Be", imageUrl: "assets/images/trending2.jpg", tag: "Rs 1,400",  author: "Anny Kamal Laghari"),
    Movie(
        rating: 3,
        title: "The Face of the Moon", imageUrl: "assets/images/trending3.jpg", tag: "Rs 950",  author: "Mahrukh Siddiqui"),
    Movie(
        rating: 4,
        title: "Ember in the Dusk", imageUrl: "assets/images/trending4.jpg", tag: "Rs 1,199",  author: "Onaira Khan"),
    Movie(
        rating: 4,
        title: "Singing The Tale Of Serenity Shores", imageUrl: "assets/images/trending1.jpg", tag: "Rs 1,299",   author: "Humera Mehboob"),
    Movie(
        rating: 5,
        title: "Zra Sa Num", imageUrl: "assets/images/zrasanum.jpg", tag: "Rs 1,400",  author: "Ain Kawish"),
    Movie(
        rating: 4,
        title: "Nehang", imageUrl: "assets/images/nhang2.jpg", tag: "Rs 2,000",  author: "Rabail Rani"),
    Movie(
        rating: 2,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 3,
        title: "Majboor Baap", imageUrl: "assets/images/majboorbaap.jpg", tag: "Rs 2,300",  author: "Shakeel Ahmed"),
    Movie(
        rating: 4,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 4,
        title: "When I Was In China", imageUrl: "assets/images/china.jpg", tag: "Rs 2,000",  author: "M Majid Shah"),
    Movie(
        rating: 3,
        title: "Flying With Trimmed Wings", imageUrl: "assets/images/fly.jpg", tag: "Rs 1,200",  author: "Namra Nasir"),





  ];
  List<Movie> shorts = [
    Movie(
        rating: 4,
        title: "Organizational Resilience", imageUrl: "assets/images/latest1.jpg", tag: "Rs 1,790",  author: "Dr. Liaqat Amin Satti"),
    Movie(
        rating: 3,
        title: "Men aur Mera Mianwali", imageUrl: "assets/images/latest2.jpg", tag: "Rs 999",  author: "Dr Tariq Masood Khan Niazi Shahbaz Khel"),
    Movie(
        rating: 5,
        title: "A Rare Mirror of God", imageUrl: "assets/images/latest3.jpg", tag: "Rs 599",  author: "Afzal Askari"),
    Movie(
        rating: 3,
        title: "Roshan Gali ka Wali", imageUrl: "assets/images/latest4.jpg", tag: "Rs 1,199",   author: "Khaliq Razzaq Rajpoot"),

  ];
  List<Movie> comics = [
    Movie(
        rating: 3,
        title: "Umeed Ki Kiran", imageUrl: "assets/images/comic_one.jpg", tag: "Rs 1,400",   author: "Aneeta Yaqoob"),
    Movie(
        rating: 4,
        title: "The Loud Whispers in the Wilderness", imageUrl: "assets/images/comics1.jpg", tag: "Rs 999",  author: "Samiya Raheem"),
    Movie(
        rating: 3,
        title: "The Moon has My Heart", imageUrl: "assets/images/comics2.jpg", tag: "Rs 1,399",  author: "Khizra Zaheer"),
    Movie(
        rating: 5,
        title: "The Ice is Black", imageUrl: "assets/images/comics3.jpg", tag: "Rs 1,499",  author: "Akasious (Kinza Asghar Khan)"),
    Movie(
        rating: 5,
        title: "God is Near", imageUrl: "assets/images/comics4.jpg", tag: "Rs 1,600",  author: "Saad Imran"),
    Movie(
        rating: 3,
        title: "Women and Fractures", imageUrl: "assets/images/comcis5.jpg", tag: "Rs 999",  author: "Salvia Islam"),
    Movie(
        rating: 4,
        title: "Best of My Aches", imageUrl: "assets/images/comics6.jpg", tag: "Rs 1,400",  author: "Urwa Sheikh"),
    Movie(
        rating: 3,
        title: "Petals & Paradoxes", imageUrl: "assets/images/comics7.jpg", tag: "Rs 1,499",  author: "Zaryab Fatima"),

  ];
  List<Movie> tvShows = [
    Movie(
        rating: 3,
        title: "Gulab ka Phool", imageUrl: "assets/images/bestseller1.jpg", tag: "Rs 850",   author: "Sumayya Shahid"),
    Movie(
        rating: 4,
        title: "Afsana e Zindagi", imageUrl: "assets/images/bestseller2.jpg", tag: "Rs 799",  author: "Sunehar Ishaq"),
    Movie(
        rating: 3,
        title: "Dagh Dagh", imageUrl: "assets/images/bestseller3.jpg", tag: "Rs 1,300",  author: "Aftab Ahmed Kahn Chakwali"),
    Movie(
        rating: 4,
        title: "Nawisht-e-Sahar", imageUrl: "assets/images/bestseller4.jpg", tag: "Rs 1,400",  author: "Adnan Bin Junaid"),
    Movie(
        rating: 5,
        title: "Zra Sa Num", imageUrl: "assets/images/zrasanum.jpg", tag: "Rs 1,400",  author: "Bint-e-Muavia"),
    Movie(
        rating: 3,
        title: "Nehang", imageUrl: "assets/images/nhang2.jpg", tag: "Rs 2,000",  author: "Rabail Rani"),
    Movie(
        rating: 4,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 3,
        title: "Majboor Baap", imageUrl: "assets/images/majboorbaap.jpg", tag: "Rs 2,300",  author: "Shakeel Ahmed"),
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 4,
        title: "When I Was In China", imageUrl: "assets/images/china.jpg", tag: "Rs 2,000",  author: "M Majid Shah"),
    Movie(
        rating: 3,
        title: "Flying With Trimmed Wings", imageUrl: "assets/images/fly.jpg", tag: "Rs 1,200",  author: "Namra Nasir"),

  ];
  List<Movie> recommendedForYou = [
    Movie(
        rating: 5,
        title: "Political Analysis of Seerah Nabvi (PBUH)", imageUrl: "assets/images/politicial_analysis.jpg", tag: "RS 2,400",   author: "Dr Haroune Bobecrine"),
    Movie(
        rating: 4,
        title: "Pakistan Unveiled", imageUrl: "assets/images/pakistanbook.jpg", tag: "₨ 1,599",  author: "Makhdoom Shahabuddin"),
    Movie(
        rating: 3,
        title: "The Falcon In The Alps", imageUrl: "assets/images/falcon.jpg", tag: "RS 1,500",  author: "Shaheen Fazal"),
    Movie(
        rating: 4,
        title: "Ethereal Escapes", imageUrl: "assets/images/escapes.jpg", tag: "₨ 1,199",  author: "Alisha Rehman"),
    Movie(
        rating: 3,
        title: "Yes I am Mad", imageUrl: "assets/images/mad.jpg", tag: "₨ 1,499",  author: "Maria Arif Janjua"),
    Movie(
        rating: 3,
        title: "Journey and Surrender", imageUrl: "assets/images/surrender.jpg", tag: "₨ 1,299",  author: "Humera Mehboob"),

  ];
  List<Movie> mangas = [
    Movie(
        rating: 3,

        title: "Cosmos of Time", imageUrl: "assets/images/upcoming1.jpg", tag: "Rs 1,999",   author: "Hussnain Ali Hassan Mangi"),
    Movie(
        rating: 5,

        title: "Qalam k Sath Dosti", imageUrl: "assets/images/upcoming2.jpg", tag: "Rs 2,200",  author: "Kiran Qureshi"),
    Movie(
        rating: 4,

        title: "Haqeeqat e Muntazir", imageUrl: "assets/images/upcoming3.jpg", tag: "Rs 1,290",  author: "Umair Zafar"),
    Movie(
        rating: 2,
        title: "The Ashes of Feelings", imageUrl: "assets/images/upcoming4.jpg", tag: "Rs 1,499",  author: "Akasious"),
    Movie(
        rating: 3,
        title: "Nehang", imageUrl: "assets/images/nhang2.jpg", tag: "Rs 2,000",  author: "Rabail Rani"),
    Movie(
        rating: 4,
        title: "Yaden Gungunati Hyn", imageUrl: "assets/images/yaden.jpg", tag: "Rs 1,150",   author: "M Ahsan Sami"),
    Movie(
        rating: 3,
        title: "Majboor Baap", imageUrl: "assets/images/majboorbaap.jpg", tag: "Rs 2,300",  author: "Shakeel Ahmed"),
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
    Movie(
        rating: 4,
        title: "When I Was In China", imageUrl: "assets/images/china.jpg", tag: "Rs 2,000",  author: "M Majid Shah"),
    Movie(
        rating: 3,
        title: "Flying With Trimmed Wings", imageUrl: "assets/images/fly.jpg", tag: "Rs 1,200",  author: "Namra Nasir"),

  ];
  List<Movie> graphicNovels = [
    Movie(
        rating: 5,

        title: "Mehwar", imageUrl: "assets/images/ebook1.jpg", tag: "Rs 1,899",   author: "Yahya Noori"),
    Movie(
        rating: 4,

        title: "Russia Under Putin", imageUrl: "assets/images/ebook2.jpg", tag: "Rs 999",  author: "Sanober Sultan Khan"),
    Movie(
        rating: 3,

        title: "Conscious Endurance", imageUrl: "assets/images/ebook3.jpg", tag: "Rs 850",  author: "Khadeja Shuja Ashrafi"),
    Movie(
        rating: 5,

        title: "Dividend Investing In Pakistan", imageUrl: "assets/images/ebook4.jpg", tag: "Rs 899",  author: "Muhammad Irfan Azam"),
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      body:
      _isGlobalSearching
          ? _buildGlobalSearchResults()
          :
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12),
            _buildHeaderSection(),
            // const SizedBox(height: 8),

            _buildSearchableList('Recommended For You'),
            // const SizedBox(height: 8),
            _buildSearchableList("Trending Now",),
            // const SizedBox(height: 8),
            _buildSearchableList("Latest",),
            // const SizedBox(height: 8),
            _buildSearchableList("Bestsellers"),
            // const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 2.0),
              child: _buildSearchableList("Featured Content",),
            ),
            const SizedBox(height: 8),
            _buildSearchableList("Upcoming"),
            // const SizedBox(height: 8),
            _buildSearchableList("E-Books"),
            // const SizedBox(height: 8),
            _buildSearchableList("Traditional",),
            const SizedBox(height: 8),
            Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 8.0),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      double screenWidth = constraints.maxWidth;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(height: 20, width: 5),
                          _buildTabButton("English", 0, screenWidth),
                          _buildTabButton("Urdu", 1, screenWidth),
                          const SizedBox(height: 20, width: 5),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  _selectedIndex == 0 ? _buildMoviesList() : _buildDramaList(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Stack(
      alignment: Alignment.bottomCenter,  // Aligns the SmoothPageIndicator to the center bottom
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.24,
          width: double.infinity,
          child: PageView.builder(
            controller: _pageController,
            itemCount: banners.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Image.asset(
                banners[index],
                fit: BoxFit.fill,
                width: double.infinity,
              );
            },
          ),
        ),
        Positioned(
          bottom: 10, // Fine-tune the distance from the bottom
          child: SmoothPageIndicator(
            controller: _pageController,
            count: banners.length,
            effect: const ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Colors.white,
              dotColor: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabButton(String title, int index, double screenWidth) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.08,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: _selectedIndex == index ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title,
            style: TextStyle(
              color: _selectedIndex == index ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: screenWidth * 0.035,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoviesList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCategorySection('Educational Books', romanticMovies),

          _romanticMoviesList(),
          _buildCategorySection('Emotional Books', emotionalMovies),

          _emotionalMoviesList(),
          _buildCategorySection('Religious Books', religiousMovies),

          _religiousMoviesList(),
          _buildCategorySection('General Knowledge Books', horrorMovies),
          _horrorMoviesList(),
          _buildCategorySection('Fantasy Books', actionMovies),
          _actionMoviesList(),

          _buildCategorySection('Thriller & Suspense', fantasyMovies),
          _fantasyMoviesList(),
          //
          // _buildCategorySection('Educational movies'),
          // _educationMoviesList(),

          SizedBox(height: 7),
        ],
      ),
    );
  }

  Widget _buildDramaList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCategorySection('Religious Books', historicalDramas),
          _historicalDramasList(),
          _buildCategorySection('Urdu Novels', crimeDramas),

          _crimeDramasList(),
          _buildCategorySection('Urdu Poetry', romanticDramas),

          _romanticDramasList(),
          _buildCategorySection('Afsany', afsany),
          _afsanyList(),
          _buildCategorySection('Urdu Stories', urduStories),
          _storyList(),
          _buildCategorySection('Urdu Literature', urduLiterature),

          _literatureList(),
          // _buildCategorySection('Religious Books', historicalDramas),
          //
          // _historicalDramasList(),
          SizedBox(height: 7),
        ],
      ),
    );
  }


  Widget _buildCategorySection(String title,
      List<Movie> itemList) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
              maxLines: 1,
              overflow:
              TextOverflow.ellipsis,
              title, style: TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.w600)),
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) =>
                HorizontalBooksIndex(listName: title, list: itemList, firebaseUser: widget.firebaseUser,
                    userModel: widget.userModel)));

          }, icon: Icon(Icons.arrow_forward, color: Colors.black)),
        ],
      ),
    );
  }



  Widget _emotionalMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: emotionalMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie:emotionalMovies[index], firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }

  Widget _horrorMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: horrorMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: horrorMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _romanticMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: romanticMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: romanticMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }

  Widget _actionMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: actionMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: actionMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _fantasyMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: fantasyMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: fantasyMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }

  Widget _educationMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: educationMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: educationMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _religiousMoviesList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: religiousMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: religiousMovies[index],firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _historicalDramasList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: historicalDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: historicalDramas[index], userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }

  Widget _afsanyList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: afsany.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: afsany[index], userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _storyList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: urduStories.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: urduStories[index], userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _literatureList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: urduLiterature.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: urduLiterature[index], userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _crimeDramasList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: crimeDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: crimeDramas[index],
            userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _romanticDramasList() {
    return SizedBox(
      height: 259,
      child: ListView.builder(
        itemCount: romanticDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(movie: romanticDramas[index],
            userModel: widget.userModel,
            firebaseUser: widget.firebaseUser,);
        },
      ),
    );
  }
  Widget _buildGlobalSearchResults() {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.6,
        mainAxisSpacing: 10,
        crossAxisSpacing: 8,
      ),
      itemCount: _globalSearchResults.length,
      itemBuilder: (context, index) {
        Movie movie = _globalSearchResults[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  rating: movie.rating!,
                  userModel: widget.userModel,
                  firebaseUser: widget.firebaseUser,
                  tag: movie.tag,
                  author : movie.author,
                  img: movie.imageUrl,
                  name: movie.title,
                ),
              ),
            );
          },
          child:
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Color(0xffF5F5F5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        movie.imageUrl,
                        fit: BoxFit.fill,
                        width: double.infinity,
                        height: 150,
                      ),
                    ),


                  ],
                ),
                const SizedBox(height: 3),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,
                    movie.title,
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),

                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                  child: Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
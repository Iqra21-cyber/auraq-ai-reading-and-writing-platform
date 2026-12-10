import 'dart:async';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../model/user_model_chat.dart';
import 'detail_screen.dart';
import 'dramas_widget.dart';
import 'movies_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';



class Movie {
  final String title;
  final String imageUrl;
  final String tag;
  final String author;
  final bool isNew;


  // Optional fields
  final String? description;
  final String? published;
  final String? isbn;
  final String? language;
  final int? totalPages;
  final String? paperQuality;
  final String? binding;
  final String? genre;
  final double? rating;
  final String? backImage; // Added Back Image field

  Movie({
    required this.title,
    required this.imageUrl,
    required this.tag,
    required this.author,
    this.isNew = false,
    this.description,
    this.published,
    this.isbn,
    this.language,
    this.totalPages,
    this.paperQuality,
    this.binding,
    this.genre,
    this.rating,
    this.backImage, // Optional field
  });

  // Convert Movie object to JSON
  Map<String, dynamic> toJson() => {
    'title': title,
    'imageUrl': imageUrl,
    'tag': tag,
    'author': author,
    'isNew': isNew,
    'description': description,
    'published': published,
    'isbn': isbn,
    'language': language,
    'totalPages': totalPages,
    'paperQuality': paperQuality,
    'binding': binding,
    'genre': genre,
    'rating': rating,
    'backImage': backImage, // Included in JSON
  };

  // Convert JSON to a Movie object
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'] ?? "Unknown Title",
      imageUrl: json['imageUrl'] ?? "assets/images/default.jpg",
      tag: json['tag'] ?? "No Tag",
      author: json['author'] ?? "Unknown Author",
      isNew: json['isNew'] ?? false,
      description: json['description'],
      published: json['published'],
      isbn: json['isbn'],
      language: json['language'],
      totalPages: json['totalPages'],
      paperQuality: json['paperQuality'],
      binding: json['binding'],
      genre: json['genre'],
      rating: json['rating'],
      backImage: json['backImage'], // Parsing backImage
    );
  }
}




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


class HomeScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const HomeScreen({super.key, required this.userModel,required this.firebaseUser});


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController _pageController = PageController();
  int _currentIndex = 0;
  int _selectedIndex = 0;
  final List<String> banners = [
    "assets/images/zrasanum.jpg",
    "assets/images/fly.jpg",
    "assets/images/majboorbaap.jpg",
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
  List<Movie> romanticMovies = [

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
  List<Movie> actionMovies = [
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
  List<Movie> fantasyMovies = [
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
  List<Movie> emotionalMovies = [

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
  List<Movie> historicalDramas = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> crimeDramas = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> romanticDramas = [

    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> featuredContent = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> trendingNow = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> shorts = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> comics = [
    Movie(title: "Umeed Ki Kiran", imageUrl: "assets/images/comic_one.jpg", tag: "Rs 1,400",   author: "Aneeta Yaqoob"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> tvShows = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> recommendedForYou = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> mangas = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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
  List<Movie> graphicNovels = [
    Movie(title: "After", imageUrl: "assets/images/nhang2.jpg", tag: "1890",   author: "Ain Kawish"),
    Movie(title: "Devdas", imageUrl: "assets/images/yaden.jpg", tag: "2000",  author: "Ain Kawish"),
    Movie(title: "Fall in love", imageUrl: "assets/images/majboorbaap.jpg", tag: "1290",  author: "Ain Kawish"),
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



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.black,)),
        title: GestureDetector(
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (context) => MoviesScreen()));
            },
            child: const Text("E-Book Reader", style: TextStyle(color: Colors.black),)),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(),
            const SizedBox(height: 8),
            _buildRecommendedList("Featured Content", recommendedForYou),
            const SizedBox(height: 8),
            _buildTrendingList("Trending Now", tvShows),
            const SizedBox(height: 8),
            _buildShortsList("Shorts", tvShows),
            const SizedBox(height: 8),
            _buildTVList("TV Shows", tvShows),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 2.0),
              child: _buildFeaturedList("Recommended For You", recommendedForYou),
            ),
            const SizedBox(height: 8),
            _buildMangasList("Mangas", mangas),
            const SizedBox(height: 8),
            _buildGraphicNovelsList("Graphic Novels", graphicNovels),
            const SizedBox(height: 8),
            _buildComicsList("Comics", comics),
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
                          _buildTabButton("Movies", 0, screenWidth),
                          _buildTabButton("Dramas", 1, screenWidth),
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
          bottom: 10,
          left: 10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Salahuddin",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.transparent),
              ),
              const SizedBox(height: 5),
              Row(
                children: const [
                  Icon(Icons.lock, color: Colors.transparent, size: 16),
                  SizedBox(width: 5),
                  Text("Free trial of Prime", style: TextStyle(color: Colors.transparent)),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 20,
          left: MediaQuery.of(context).size.width / 2 - 20,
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
  Widget _buildFeaturedList(String title, List<Movie> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 4.5),
        SizedBox(
          height: 204,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: featuredContent.length,
            itemBuilder: (context, index) {
              return MovieCard(movie: featuredContent[index], userModel: widget.userModel,
              firebaseUser: widget.firebaseUser,);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingList(String title, List<Movie> tvShows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            maxLines: 1,
            overflow:
            TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 4.5),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: trendingNow.length,
            itemBuilder: (context, index) {
              return TrendingCard(movie: trendingNow[index], firebaseUser: widget.firebaseUser,
              userModel: widget.userModel,);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMangasList(String title, List<Movie> tvShows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 4.5),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: mangas.length,
            itemBuilder: (context, index) {
              return MangasCard(movie: mangas[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildShortsList(String title, List<Movie> tvShows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 4.5),
        SizedBox(
          height: 264,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: shorts.length,
            itemBuilder: (context, index) {
              return ShortsCard(movie: shorts[index],
              userModel: widget.userModel,
              firebaseUser: widget.firebaseUser,);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildComicsList(String title, List<Movie> tvShows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 4.5),
        SizedBox(
          height: 270,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: comics.length,
            itemBuilder: (context, index) {
              return ComicsCard(movie : comics[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTVList(String title, List<Movie> tvShows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 4.5),
        SizedBox(
          height: 147,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: tvShows.length,
            itemBuilder: (context, index) {
              return TVCard(movie: tvShows[index],
              firebaseUser: widget.firebaseUser,
              userModel: widget.userModel,);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendedList(String title, List<Movie> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 4.5),
        SizedBox(
          height: 204,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return RecommendedCard(movie: movies[index], userModel: widget.userModel,
              firebaseUser: widget.firebaseUser,);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGraphicNovelsList(String title, List<Movie> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 4.5),
        SizedBox(
          height: 204,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: graphicNovels.length,
            itemBuilder: (context, index) {
              return GraphicCard(movie: graphicNovels[index]);
            },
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
          _buildCategorySection('Romance movies'),
          _romanticMoviesList(),
          _buildCategorySection('Action and adventure movies'),
          _actionMoviesList(),
          _buildCategorySection('Horror movies'),
          _horrorMoviesList(),
          _buildCategorySection('Fantasy movies'),
          _fantasyMoviesList(),
          _buildCategorySection('Emotional movies'),
          _emotionalMoviesList(),
          _buildCategorySection('Educational movies'),
          _educationMoviesList(),
          _buildCategorySection('Religious movies'),
          _religiousMoviesList(),
          SizedBox(height: 7),
        ],
      ),
    );
  }

  Widget _buildDramaList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCategorySection('Historical Dramas'),
          _historicalDramasList(),
          _buildCategorySection('Crime Dramas'),
          _crimeDramasList(),
          _buildCategorySection('Romantic Dramas'),
          _romanticDramasList(),
          _buildCategorySection('Medical Dramas'),
          _historicalDramasList(),
          _buildCategorySection('Family Dramas'),
          _crimeDramasList(),
          _buildCategorySection('Political Dramas'),
          _romanticDramasList(),
          _buildCategorySection('Psychological Dramas'),
          _historicalDramasList(),
          SizedBox(height: 7),
        ],
      ),
    );
  }

  Widget _buildCategorySection(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.w600)),
          IconButton(onPressed: () {

          }, icon: Icon(Icons.arrow_forward, color: Colors.black)),
        ],
      ),
    );
  }



  Widget _emotionalMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: emotionalMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: emotionalMovies[index],
            firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }

  Widget _horrorMoviesList() {
    return SizedBox(
      height: 204,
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
      height: 204,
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
      height: 204,
      child: ListView.builder(
        itemCount: actionMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(movie: actionMovies[index],
            firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,);
        },
      ),
    );
  }
  Widget _fantasyMoviesList() {
    return SizedBox(
      height: 204,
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
      height: 204,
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
      height: 204,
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
          return DramasWidget(movie: historicalDramas[index],
            userModel: widget.userModel,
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
          return DramasWidget(movie: crimeDramas[index], userModel: widget.userModel,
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
            tag: movie.tag,
            name: movie.title, author : movie.author,)));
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
              child: Row(
                children: const [
                  Icon(Icons.lock, color: Colors.yellow, size: 14),
                  SizedBox(width: 4),
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      "Free trial", style: TextStyle(color: Colors.black, fontSize: 12)),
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
  const MangasCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(context, MaterialPageRoute(builder: (context) => MangaNewsScreen()));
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
                  Text(
                    movie.title,
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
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
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.tag, style: TextStyle(color: Colors.black, fontSize: 12)),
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
  const ShortsCard({super.key, required this.movie, required this.firebaseUser, required this.userModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            userModel: userModel,
            firebaseUser: firebaseUser,

            tag: movie.tag,   author : movie.author,    name: movie.title)));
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
                  Text(
                    movie.title,
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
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
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.tag, style: TextStyle(color: Colors.black, fontSize: 12)),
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
  const TVCard({super.key, required this.movie, required this.firebaseUser, required this.userModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            userModel: userModel,
            firebaseUser: firebaseUser,
            tag: movie.tag,

            author : movie.author, name: movie.title)));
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
              child: Row(
                children: const [
                  Icon(Icons.lock, color: Colors.yellow, size: 14),
                  SizedBox(width: 4),
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      "Free trial", style: TextStyle(color: Colors.black, fontSize: 12)),
                ],
              ),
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
  final Movie movie;
  const GraphicCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(context, MaterialPageRoute(builder: (context) => ComicDetailScreen(img: movie.imageUrl,
        //     name: movie.title)));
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
              child: Row(
                children: const [
                  Icon(Icons.lock, color: Colors.yellow, size: 14),
                  SizedBox(width: 4),
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      "Free trial", style: TextStyle(color: Colors.black, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ComicsCard extends StatelessWidget {
  final Movie movie;
  const ComicsCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(context, MaterialPageRoute(builder: (context) =>
        //     ReelsScreens()));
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
                  Text(
                    movie.title,
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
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
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.tag, style: TextStyle(color: Colors.black, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

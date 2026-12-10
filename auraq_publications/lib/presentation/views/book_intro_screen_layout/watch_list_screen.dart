import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../../model/user_model_chat.dart';
import 'books_intro_screen_layout.dart';
import 'detail_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class WatchListScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const WatchListScreen({super.key, required this.userModel, required this.firebaseUser});
  @override
  _WatchListScreenState createState() => _WatchListScreenState();
}

class _WatchListScreenState extends State<WatchListScreen> {
  List<Movie> watchList = [];
  List<Movie> filteredMovies = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadWatchList();
    searchController.addListener(_filterMovies);
  }

  Future<void> _loadWatchList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? watchListString = prefs.getString('watchList');

    if (watchListString != null && watchListString.isNotEmpty) {
      List<dynamic> decodedList = json.decode(watchListString);

      setState(() {
        watchList = decodedList.map((item) => Movie.fromJson(item)).toList();
        filteredMovies = List.from(watchList); // Initialize filtered list
      });
    }
  }

  Future<void> _removeFromWatchList(String title) async {
    setState(() {
      watchList.removeWhere((movie) => movie.title == title);
      filteredMovies.removeWhere((movie) => movie.title == title); // Update search results
    });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String encodedList = json.encode(watchList.map((m) => m.toJson()).toList());
    await prefs.setString('watchList', encodedList);
  }

  void _filterMovies() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredMovies = watchList
          .where((movie) => movie.title.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),

      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              controller: searchController,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Search Movies",
                labelStyle: TextStyle(color: Colors.white),
                prefixIcon: Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: Color(0xff7d2de3),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Movies List
          Expanded(
            child: filteredMovies.isEmpty
                ? Center(
              child: Text("No movies in Watchlist",
                  style: TextStyle(color: Colors.white, fontSize: 18)),
            )
                : ListView.builder(
              itemCount: filteredMovies.length,
              itemBuilder: (context, index) {
                Movie movie = filteredMovies[index];
                return Card(
                  color: Color(0xff7d2de3),
                  margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  child: ListTile(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(
                        rating: movie.rating!,
                        userModel: widget.userModel,
                        firebaseUser: widget.firebaseUser,
                        tag: movie.tag,
                        author : movie.author,img: movie.imageUrl,
                        name: movie.title,
                      )));
                    },
                    leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(movie.imageUrl, width: 45, height: 45, fit: BoxFit.fill)),
                    title: Text(

                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.title, style: TextStyle(color: Colors.white,

                    )),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.white),
                      onPressed: () {
                        _removeFromWatchList(movie.title);
                      },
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

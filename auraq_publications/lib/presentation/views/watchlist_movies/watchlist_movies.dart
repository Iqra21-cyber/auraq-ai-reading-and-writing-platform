import 'dart:convert';
import 'package:auraq_publications/presentation/views/movie_details/movie_details.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../model/movies_model_class.dart';
import '../../../../model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';


class WatchListMoviesScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const WatchListMoviesScreen({super.key, required this.userModel, required this.firebaseUser});




  @override
  _WatchListMoviesScreenState createState() => _WatchListMoviesScreenState();
}
class _WatchListMoviesScreenState extends State<WatchListMoviesScreen> with WidgetsBindingObserver {
  List<Movie> _savedItems = [];
  List<Movie> _filteredSavedItems = [];
  final TextEditingController _searchController = TextEditingController();
  bool _savedModified = false;

  Future<void> _loadSavedItems() async {
    print("Loading saved items...");
    final prefs = await SharedPreferences.getInstance();
    final savedJson = prefs.getString('savedMovie');

    if (savedJson != null) {
      try {
        final List<dynamic> jsonList = json.decode(savedJson);
        final List<Movie> loadedMovies = jsonList.map((item) => Movie.fromJson(item)).toList();

        print("Loaded authors: ${loadedMovies.length}");
        loadedMovies.forEach((movie) => print(" - ${movie.title}"));

        setState(() {
          _savedItems = loadedMovies;
          _filteredSavedItems = loadedMovies;
        });
      } catch (e) {
        print("Error decoding follow items: $e");
      }
    } else {
      print("No follow items found");
      setState(() {
        _savedItems = [];
        _filteredSavedItems = [];
      });
    }
  }

  Future<void> _removeFromSaved(Movie movie) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedItems.removeWhere((b) => b.title == movie.title);
      _filteredSavedItems = _savedItems;
      _savedModified = true;
    });
    await prefs.setString('savedMovie', json.encode(_savedItems));
  }



  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadSavedItems();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadSavedItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, _savedModified);
        return true;
      },
      child: Scaffold(

        backgroundColor: Colors.teal.shade50,
        appBar: AppBar(
          title: const Text("Watchlist Movies",  style: TextStyle(color: Colors.white),),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _filteredSavedItems = _savedItems.where((movie) {
                      return movie.title.toLowerCase().contains(value.toLowerCase()) ||
                          movie.writer.toLowerCase().contains(value.toLowerCase());
                    }).toList();
                  });
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.teal),
                  hintText: "Search by movie name...",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child:
              _filteredSavedItems.isEmpty
                  ? Center(child: Text("No saved movie found!"))
                  :
              ListView.builder(
                itemCount: _filteredSavedItems.length,
                itemBuilder: (context, index) {
                  final movie = _filteredSavedItems[index];
                  return Dismissible(
                      key: Key(movie.title),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: EdgeInsets.only(right: 20),
                        child: Icon(Icons.favorite, color: Colors.white),
                      ),
                      confirmDismiss: (direction) async {
                        return await showDialog(
                          context: context,
                          builder: (context) => AlertDialog(

                            backgroundColor : Colors.white,
                            title: Text("Confirm Delete"),
                            content: Text("Remove ${movie.title} from saved?"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: Text("Delete", style: TextStyle(color: Colors.red)),
                              ),
                            ],
                          ),
                        );
                      },
                      onDismissed: (direction) => _removeFromSaved(movie),

                      child : Card(
                        color: Colors.white,
                        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        child: ListTile(

                        
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: (movie.youtubeVideoId.isEmpty)
                                ? Container(
                              color: Colors.grey[300],
                              width: 55,
                              height: 88,
                              child: Icon(Icons.broken_image, color: Colors.grey),
                            )
                                : Image.network(
                              "https://img.youtube.com/vi/${movie.youtubeVideoId}/0.jpg",
                              width: 55,
                              height: 88,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                color: Colors.grey[300],
                                width: 55,
                                height: 88,
                                child: Icon(Icons.broken_image, color: Colors.grey),
                              ),
                            ),
                          ),


                          title: Text(
                            movie.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                movie.writer,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                movie.director,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MovieDetailScreen(
                                      movie: movie,
                                      userModel: widget.userModel,
                                      firebaseUser: widget.firebaseUser,
                                    ),
                              ),
                            );
                          },

                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [

                              IconButton(
                                icon: Icon(Icons.favorite, color: Colors.red),
                                onPressed: () => _removeFromSaved(movie),
                              ),
                            ],
                          ),
                        ),
                      )

                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
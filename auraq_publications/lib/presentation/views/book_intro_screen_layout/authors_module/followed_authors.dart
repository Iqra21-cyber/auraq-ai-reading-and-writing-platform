import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'authors_detail_screen.dart';

class FollowedAuthorsScreen extends StatefulWidget {
  // final UserModelChat userModel;
  // final User firebaseUser;

  const FollowedAuthorsScreen({
    super.key,
  });

  @override
  _FollowedAuthorsScreenState createState() => _FollowedAuthorsScreenState();
}

class _FollowedAuthorsScreenState extends State<FollowedAuthorsScreen>
    with WidgetsBindingObserver {
  List<Author> _followItems = [];
  List<Author> _filteredFollowItems = [];
  final TextEditingController _searchController = TextEditingController();
  bool _followModified = false;

  Future<void> _loadFollowItems() async {
    print("Loading followed authors...");
    final prefs = await SharedPreferences.getInstance();
    final followJson = prefs.getString('follow');

    if (followJson != null) {
      try {
        final List<dynamic> jsonList = json.decode(followJson);
        final List<Author> loadedAuthors =
            jsonList.map((item) => Author.fromJson(item)).toList();

        print("Loaded authors: ${loadedAuthors.length}");
        loadedAuthors.forEach((author) => print(" - ${author.name}"));

        setState(() {
          _followItems = loadedAuthors;
          _filteredFollowItems = loadedAuthors;
        });
      } catch (e) {
        print("Error decoding follow items: $e");
      }
    } else {
      print("No follow items found");
      setState(() {
        _followItems = [];
        _filteredFollowItems = [];
      });
    }
  }

  Future<void> _removeFromFollow(Author author) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _followItems.removeWhere((b) => b.name == author.name);
      _filteredFollowItems = _followItems;
      _followModified = true;
    });
    await prefs.setString('follow', json.encode(_followItems));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadFollowItems();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadFollowItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, _followModified);
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.teal.shade50,
        appBar: AppBar(
          title: const Text(
            "Followed Authors",
            style: TextStyle(color: Colors.white),
          ),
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
                    _filteredFollowItems = _followItems.where((author) {
                      return author.name
                              .toLowerCase()
                              .contains(value.toLowerCase()) ||
                          author.nationality
                              .toLowerCase()
                              .contains(value.toLowerCase());
                    }).toList();
                  });
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.teal),
                  hintText: "Search by author name...",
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
              child: _filteredFollowItems.isEmpty
                  ? Center(child: Text("No followed author found!"))
                  : ListView.builder(
                      itemCount: _filteredFollowItems.length,
                      itemBuilder: (context, index) {
                        final author = _filteredFollowItems[index];
                        return Dismissible(
                            key: Key(author.name),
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
                                  backgroundColor: Colors.white,
                                  title: Text("Confirm Delete"),
                                  content: Text(
                                      "Remove ${author.name} from followers?"),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child: Text("Delete",
                                          style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                            },
                            onDismissed: (direction) =>
                                _removeFromFollow(author),
                            child: Card(
                              color: Colors.white,
                              margin: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              child: ListTile(
                                leading: Container(
                                  width: 55,
                                  height: 88,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    image: DecorationImage(
                                      image: AssetImage(
                                        author.image,
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  author.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      author.nationality,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      author.genres.first + "....",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AuthorDetailScreen(
                                        author: author,
                                      ),
                                    ),
                                  );
                                },
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: Icon(Icons.favorite,
                                          color: Colors.red),
                                      onPressed: () =>
                                          _removeFromFollow(author),
                                    ),
                                  ],
                                ),
                              ),
                            ));
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

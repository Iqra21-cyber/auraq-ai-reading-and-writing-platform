
import 'package:auraq_publications/model/user_model_chat.dart';
import 'package:auraq_publications/presentation/views/book_intro_screen_layout/books_intro_screen_layout.dart';
import 'package:auraq_publications/presentation/views/book_intro_screen_layout/detail_screen.dart';
import 'package:flutter/material.dart';


import 'package:firebase_auth/firebase_auth.dart';

class HorizontalBooksIndex extends StatefulWidget {
  final String listName;
  final List<Movie> list;
  final UserModelChat userModel;
  final User firebaseUser;

  const HorizontalBooksIndex({super.key, required this.listName, required this.list, required this.firebaseUser,
  required this.userModel});

  @override
  State<HorizontalBooksIndex> createState() => _HorizontalBooksIndexState();
}

class _HorizontalBooksIndexState extends State<HorizontalBooksIndex> {
  TextEditingController _searchController = TextEditingController();
  List<Movie> _filteredBooks = [];

  @override
  void initState() {
    super.initState();
    _filteredBooks = widget.list; // Initially show all books
  }

  void _filterBooks(String query) {
    setState(() {
      _filteredBooks = widget.list
          .where((book) => book.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Column(
          children: [
            Text(
              widget.listName,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
            ),

          ],
        ),
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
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
                      hintText: 'Search books...',
                      hintStyle: TextStyle(color: Colors.grey)),
                ),
              ),
            ),

            Center(
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(_filteredBooks.length, (index) => _shortCard(index)),
              ),
            ),
            SizedBox(height: 7),
          ],
        ),
      ),
    );
  }

  Widget _shortCard(int index) {
    Movie short = _filteredBooks[index];
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              rating: _filteredBooks[index].rating!,
              userModel: widget.userModel,
              firebaseUser: widget.firebaseUser,
              author : _filteredBooks[index].author,
              tag : _filteredBooks[index].tag,
              img: _filteredBooks[index].imageUrl,
              name: _filteredBooks[index].title,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 7, horizontal: 6),
        width: MediaQuery.of(context).size.width * 0.46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                _filteredBooks[index].imageUrl,
                fit: BoxFit.fill,
                width: double.infinity,
                height: 190,
              ),
            ),
            const SizedBox(height: 5),
            Row(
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
                    _filteredBooks[index].title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/profileicon.png',
                  color: Color(0xff323232),
                  width: 12,
                  height: 12,
                ),
                SizedBox(width: 4),
                Flexible(
                  child: Text(
                    _filteredBooks[index].author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Row(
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
                    _filteredBooks[index].tag,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
          ],
        ),
      ),
    );
  }
}

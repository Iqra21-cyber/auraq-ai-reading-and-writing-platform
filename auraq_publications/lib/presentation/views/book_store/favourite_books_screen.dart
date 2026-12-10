import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../model/bulk_model.dart';
import '../../../services/calculator_services.dart';
import '../../../shared_preferences/favourite_provider/favourite_provider.dart';
import 'book_detail.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite Books',
          style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xff1E1A15)),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Padding(
          //   padding: EdgeInsets.all(8.0),
          //   child: TextField(
          //     decoration: InputDecoration(
          //       labelText: 'Search',
          //       hintText: 'Enter book name...',
          //       prefixIcon: Icon(Icons.search),
          //       border: OutlineInputBorder(),
          //     ),
          //     onChanged: (value) {
          //       setState(() {
          //         _searchQuery = value;
          //       });
          //     },
          //   ),
          // ),
          Padding(
            padding: const EdgeInsets.only(left: 14, right: 14, bottom: 15, top: 8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 9, vertical: 14),
                    prefixIcon: Icon(
                      Icons.search,
                      size: 20,
                      color: Colors.grey,
                    ),
                    hintText: 'Search by Book Name',
                    hintStyle: TextStyle(color: Colors.grey)),
              ),
            ),
          ),
          Expanded(
            child: FavoriteBooksList(searchQuery: _searchQuery),
          ),
        ],
      ),
    );
  }
}

class FavoriteBooksList extends StatelessWidget {
  final String searchQuery;

  const FavoriteBooksList({Key? key, required this.searchQuery}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamProvider.value(
      value: CalculatorServices().getAllTasksforAnyoneFavorites(),
      initialData: [BulkModel()],
      child: Consumer2<List<BulkModel>, FavoritesProvider>(
        builder: (context, books, favorites, child) {
          // Filter favorite books
          final favoriteBooks = books.where((book) =>
              favorites.isFavorite(book.docId.toString())).toList();

          // Apply search filter
          final filteredBooks = favoriteBooks.where((book) =>
          book.bookName?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false
          ).toList();

          if (filteredBooks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/notfounbd.png",
                      width: 80, height: 80),
                  SizedBox(height: 10),
                  Text(
                    'No favorites found',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: filteredBooks.length,
            itemBuilder: (context, index) {
              final book = filteredBooks[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 4),
                child: Card(
                  color: Colors.white,
                  elevation: 4,
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BookDetailScreen(product: book),
                        ),
                      );
                    },
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: CachedNetworkImage(
                        imageUrl: book.productImage.toString(),
                        width: 50,
                        height: 50,
                        fit: BoxFit.fill,
                        placeholder: (context, url) => Image.asset(
                          'assets/images/logo_two-removebg-preview.png',
                          fit: BoxFit.cover,
                        ),
                        errorWidget: (context, url, error) => Image.asset(
                          'assets/images/logo_two-removebg-preview.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    title: Text(
                      book.bookName ?? 'No Name',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    subtitle: Text(
                      "Price: Rs ${NumberFormat("#,##0").format(book.grandtotalcost)} PKR",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      onPressed: () => favorites.toggleFavorite(book.docId.toString()),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
import 'dart:convert';
import 'dart:io';
import 'package:auraq_publications/presentation/views/book_intro_screen_layout/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import '../e_book_reader/e_book_reader.dart';
import '../feedback_list_screen/feedback_list_screen.dart';
import '../feedback_screen/feedback_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'books_intro_search.dart';

class DetailScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final String img;
  final String name;
  final String author;
  final String tag;
  final double rating;

  // final String description;
  // final String genre;
  // final int pages;
  // final String language;
  // final String isbn;
  const DetailScreen({
    super.key,
    required this.img,
    required this.name,
    required this.author,
    required this.tag,
    required this.userModel,
    required this.firebaseUser,
    required this.rating,
    // required this.description,
    // required this.genre,
    // required this.pages,
    // required this.language,
    // required this.isbn,
  });

  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  List<Map<String, dynamic>> _reviews = [];
  int _reviewCount = 0;
  int _selectedTab = 0;
  bool _isLiked = false;
  bool _isDisliked = false;
  bool _inWatchlist = false;

  List<Book> _watchlist = [];
  final List<Book> _relatedBooks = [];

  Future<void> _loadReviews() async {
    final prefs = await SharedPreferences.getInstance();
    final String? storedReviews = prefs.getString('reviews');
    if (storedReviews != null) {
      setState(() {
        _reviews = List<Map<String, dynamic>>.from(json.decode(storedReviews));
        _reviewCount = _reviews.length;
      });
    }
  }

  Future<void> _saveReviews() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('reviews', json.encode(_reviews));
  }

  void _showReviewDialog() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController reviewController = TextEditingController();
    int userRating = 0;
    File? selectedImage;

    Future<void> pickImage() async {
      final pickedFile =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          selectedImage = File(pickedFile.path);
        });
      }
    }

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: Colors.white,
            title: Text("Write a Review"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: pickImage,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundImage: selectedImage != null
                          ? FileImage(selectedImage!)
                          : null,
                      child: selectedImage == null
                          ? Icon(Icons.camera_alt,
                              size: 30, color: Colors.white)
                          : null,
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(labelText: "Your Name"),
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < userRating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 30,
                        ),
                        onPressed: () {
                          setState(() {
                            userRating = index + 1;
                          });
                        },
                      );
                    }),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: reviewController,
                    decoration: InputDecoration(labelText: "Your Review"),
                    maxLines: 3,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (nameController.text.isNotEmpty &&
                      reviewController.text.isNotEmpty &&
                      userRating > 0 &&
                      selectedImage != null) {
                    setState(() {
                      _reviews.insert(0, {
                        'user': nameController.text,
                        'rating': userRating,
                        'comment': reviewController.text,
                        'avatar': selectedImage!.path,
                        // Store image file path
                      });
                      _reviewCount++;
                    });

                    await _saveReviews();
                    Navigator.pop(context);
                  }
                },
                child: Text("Submit"),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildReviewsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Reader Reviews ($_reviewCount)",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            IconButton(
              icon: Icon(Icons.add_comment, color: Colors.amber),
              onPressed: _showReviewDialog,
            ),
          ],
        ),
        if (_reviews.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text(
              "No reviews yet. Be the first to review!",
              style: TextStyle(color: Colors.white70),
            ),
          )
        else
          ..._reviews.map((review) => _buildReviewTile(review)).toList(),
      ],
    );
  }

  Widget _buildReviewTile(Map<String, dynamic> review) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: FileImage(File(review['avatar'])),
                onBackgroundImageError: (_, __) {},
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review['user'],
                      style: TextStyle(
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      review['comment'],
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              ...List.generate(
                  5,
                  (index) => Icon(
                        Icons.star,
                        color: index < review['rating']
                            ? Colors.amber
                            : Colors.white30,
                        size: 16,
                      )),
            ],
          ),
        ],
      ),
    );
  }

  bool _isInCart = false;
  bool _isInFavourite = false;
  bool _isInSaved = false;

// Add these methods to handle cart functionality
  Future<void> _loadCartStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString('cart');

    if (cartJson != null) {
      try {
        final cartItems = (json.decode(cartJson) as List)
            .map((item) => Book.fromJson(item))
            .toList();

        setState(() {
          _isInCart = cartItems.any((b) => b.title == widget.name);
        });
      } catch (e) {
        print("Error loading cart status: $e");
      }
    }
  }

  Future<void> _toggleCart() async {
    final prefs = await SharedPreferences.getInstance();
    final book = Book(
      title: widget.name,
      author: widget.author,
      imageUrl: widget.img,
      tag: widget.tag,
      genre: "Novel",
      pages: 340,
    );

    try {
      final currentCart = await prefs.getString('cart');
      List<Book> cartItems = currentCart != null
          ? (json.decode(currentCart) as List)
              .map((e) => Book.fromJson(e))
              .toList()
          : [];

      final exists = cartItems.any((b) => b.title == book.title);

      if (exists) {
        cartItems.removeWhere((b) => b.title == book.title);
      } else {
        cartItems.add(book);
      }

      await prefs.setString('cart', json.encode(cartItems));
      print("Cart updated successfully");

      setState(() {
        _isInCart = !exists;
      });
    } catch (e) {
      print("Error updating cart: $e");
    }
  }

  Future<void> _loadFavouriteStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final favouriteJson = prefs.getString('favourite');

    if (favouriteJson != null) {
      try {
        final favouriteItems = (json.decode(favouriteJson) as List)
            .map((item) => Book.fromJson(item))
            .toList();

        setState(() {
          _isInFavourite = favouriteItems.any((b) => b.title == widget.name);
        });
      } catch (e) {
        print("Error loading cart status: $e");
      }
    }
  }

  Future<void> _toggleFavourite() async {
    final prefs = await SharedPreferences.getInstance();
    final book = Book(
      title: widget.name,
      author: widget.author,
      imageUrl: widget.img,
      tag: widget.tag,
      genre: "Novel",
      pages: 340,
    );

    try {
      final currentFavourite = await prefs.getString('favourite');
      List<Book> favouriteItems = currentFavourite != null
          ? (json.decode(currentFavourite) as List)
              .map((e) => Book.fromJson(e))
              .toList()
          : [];

      final exists = favouriteItems.any((b) => b.title == book.title);

      if (exists) {
        favouriteItems.removeWhere((b) => b.title == book.title);
      } else {
        favouriteItems.add(book);
      }

      await prefs.setString('favourite', json.encode(favouriteItems));
      print("Cart updated successfully");

      setState(() {
        _isInFavourite = !exists;
      });
    } catch (e) {
      print("Error updating cart: $e");
    }
  }

  Future<void> _loadSaveStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final saveJson = prefs.getString('save');

    if (saveJson != null) {
      try {
        final saveItems = (json.decode(saveJson) as List)
            .map((item) => Book.fromJson(item))
            .toList();

        setState(() {
          _isInSaved = saveItems.any((b) => b.title == widget.name);
        });
      } catch (e) {
        print("Error loading cart status: $e");
      }
    }
  }

  Future<void> _toggleSave() async {
    final prefs = await SharedPreferences.getInstance();
    final book = Book(
      title: widget.name,
      author: widget.author,
      imageUrl: widget.img,
      tag: widget.tag,
      genre: "Novel",
      pages: 340,
    );

    try {
      final currentSave = await prefs.getString('save');
      List<Book> saveItems = currentSave != null
          ? (json.decode(currentSave) as List)
              .map((e) => Book.fromJson(e))
              .toList()
          : [];

      final exists = saveItems.any((b) => b.title == book.title);

      if (exists) {
        saveItems.removeWhere((b) => b.title == book.title);
      } else {
        saveItems.add(book);
      }

      await prefs.setString('save', json.encode(saveItems));
      print("Save updated successfully");

      setState(() {
        _isInSaved = !exists;
      });
    } catch (e) {
      print("Error updating save: $e");
    }
  }

  void _showSaveDialog() {
    bool isChecked = _isInSaved;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          titlePadding: EdgeInsets.all(16),
          title: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: Image.asset(
                  widget.img,
                  width: 80,
                  height: 80,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: 10),
              Text(
                _isInSaved ? "Remove from ReadLater?" : "Save to ReadLater?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      _isInSaved
                          ? "Are you sure you want to remove ${widget.name} from ReadLater?"
                          : "Are you sure you want to add ${widget.name} to ReadLater?",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: TextStyle(color: Colors.red)),
            ),
            TextButton(
              onPressed: () async {
                if (isChecked) {
                  await _toggleSave();
                  if (mounted) setState(() {});
                }
                Navigator.pop(context);
              },
              child: Text(
                _isInSaved ? "Remove" : "Save",
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _loadData();
    _loadReviews();
    _loadCartStatus();
    _loadFavouriteStatus();
    _loadSaveStatus();
  }

  Future<void> _loadData() async {
    _loadReviews();
    _loadRelatedBooks();
  }

  void _loadRelatedBooks() {
    _relatedBooks.addAll([
      Book(
          title: "Zra Sa Num",
          author: "Bint-e-Muavia",
          imageUrl: "assets/images/zrasanum.jpg",
          tag: "Rs 1,499",
          genre: "Mystery",
          pages: 320,
          rating: 5),
      Book(
          title: "Nehang",
          author: "Rabail Rani",
          imageUrl: "assets/images/nhang2.jpg",
          tag: "Rs 1,799",
          genre: "Thriller",
          pages: 450,
          rating: 4),
      Book(
          title: "Yaden Gungunati Hain",
          author: "M.Ahsan Sami",
          imageUrl: "assets/images/yaden.jpg",
          tag: "Rs 999",
          genre: "Fiction",
          pages: 208,
          rating: 3),
      Book(
          title: "When I Was In China",
          author: "M.Majid Shah",
          imageUrl: "assets/images/china.jpg",
          tag: "Rs 1,299",
          genre: "Dystopian",
          pages: 328,
          // rating: widget.rating
          rating: 2),
      Book(
          rating: 5,
          title: "Qalandar: Earth Needed A Superhero",
          imageUrl: "assets/images/suspense1.jpg",
          tag: "Rs 1,000",
          author: "Faraz Ahmed"),
      Book(
          rating: 4,
          title: "Divided Species",
          imageUrl: "assets/images/suspense2.jpg",
          tag: "Rs 695",
          author: "Muhammad Omar Iftikhar"),
      Book(
          rating: 3,
          title: "The Hawthorne Asylum",
          imageUrl: "assets/images/suspense3.jpg",
          tag: "Rs 1,499",
          author: "Natasha Mubashar"),
      Book(
          rating: 4,
          title: "The Biggest Sin",
          imageUrl: "assets/images/suspense4.jpg",
          tag: "Rs 999",
          author: "Aasma Batool"),
      Book(
          rating: 3,
          title: "Spectacle of a Deceit – True Story",
          imageUrl: "assets/images/suspense5.jpg",
          tag: "Rs 800",
          author: "Haroon Qureshi"),
      Book(
          rating: 4,
          title: "The Grim Hours",
          imageUrl: "assets/images/suspense6.jpg",
          tag: "Rs 1,399",
          author: "Rafay Baloch"),
      Book(
          rating: 5,
          title: "When the Heavens Split Asunder",
          imageUrl: "assets/images/suspense7.jpg",
          tag: "Rs 999",
          author: "Seemeen Khan Yousufzai"),
      Book(
          description:
              "Murder mystery 1 is about a murder of a magician who was killed while the performance of his trick.",
          rating: 4,
          title: "Murder Mystery 1",
          imageUrl: "assets/images/fantasy7.jpg",
          tag: "Rs 800",
          author: "Shams uz Zoha"),
      Book(
          rating: 5,
          title: "Underpinnings of Islamic Economics Banking and Finance",
          imageUrl: "assets/images/religious1.jpg",
          tag: "Rs 700",
          author:
              "Dr. Muhammad Awais, Dr. Omar Khalid Bhatti, Dr. Ibrahim Guran Yumusak"),
      Book(
          rating: 5,
          title: "Muhammad The Greatest Strategist",
          imageUrl: "assets/images/religious4.jpg",
          tag: "RS 1,399",
          author: "Saima Gul"),
      Book(
          rating: 5,
          title: "Political Analysis of Seerah Nabvi (PBUH)",
          imageUrl: "assets/images/politicial_analysis.jpg",
          tag: "RS 2,400",
          author: "Dr Haroune Bobecrine"),
      Book(
          rating: 4,
          title: "Quran Journal",
          imageUrl: "assets/images/religious3.jpeg",
          tag: "Rs 2,299",
          author: "Amna Bilal"),
      Book(
          rating: 5,
          title: "Qalb and Quran",
          imageUrl: "assets/images/religious5.jpeg",
          tag: "Rs 1,200",
          author: "Amna Bilal"),
      Book(
          rating: 5,
          title: "An Invitation to Islam",
          imageUrl: "assets/images/religious6.jpg",
          tag: "Rs 10,000",
          author: "Dr Rubina Aslam Khan"),
      Book(
          rating: 5,
          title: "The Wrapped One",
          imageUrl: "assets/images/religious7.jpg",
          tag: "Rs 1,299",
          author: "Umer Javed"),
      Book(
          rating: 5,
          title: "Inspired By Quran",
          imageUrl: "assets/images/religiousurdu6.jpg",
          tag: "Rs 999",
          author: "Ahmad Abrar"),
      Book(
          description:
              "The book is about Duniya and Jannah and how a one certain thing changed my whole life into Jannah by giving me love, breathe and woman of paradise.",
          rating: 4,
          title: "One Day in Jannah",
          imageUrl: "assets/images/religious8.jpg",
          tag: "Rs 799",
          author: "Tahani Nadeem"),
      Book(
          rating: 2,
          title: "Goongay Khayalat ka Maatam",
          imageUrl: "assets/images/story4.jpg",
          tag: "Rs 1,099",
          author: "Kiran Abbas"),
      Book(
          rating: 3,
          title: "Aks Beetian",
          imageUrl: "assets/images/story2.jpg",
          tag: "Rs 1,050",
          author: "Pehchaan Group Members"),
      Book(
          rating: 5,
          title: "Zra Sa Num",
          imageUrl: "assets/images/zrasanum.jpg",
          tag: "Rs 1,400",
          author: "Bint-e-Muavia"),
      Book(
          rating: 4,
          title: "Khawab Kahania",
          imageUrl: "assets/images/story5.jpg",
          tag: "Rs 1,199",
          author: "Syed Ahtesham"),
      Book(
          rating: 3,
          title: "Nazr ka Dhoka",
          imageUrl: "assets/images/story6.jpg",
          tag: "Rs 999",
          author: "Aisohg Nafri"),
      Book(
          rating: 4,
          title: "Tum bin Jiya Jae Kese",
          imageUrl: "assets/images/novel3.jpg",
          tag: "Rs 1,200",
          author: "Sumaira Kulsoom"),
      Book(
          description:
              "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
          rating: 5,
          title: "Ghaddari ka Dagh",
          imageUrl: "assets/images/story7.jpg",
          tag: "Rs 999",
          author: "Zamra Irfan"),
      Book(
          rating: 5,
          title: "Khaak",
          imageUrl: "assets/images/afsany1.jpg",
          tag: "Rs 1,200",
          author: "Hafsa Saeed"),
      Book(
          rating: 3,
          title: "Ishq Jazeera",
          imageUrl: "assets/images/afsany2.jpg",
          tag: "Rs 1,200",
          author: "Kiran Dildar"),
      Book(
          rating: 4,
          title: "Pehla Aasman",
          imageUrl: "assets/images/afsany3.jpg",
          tag: "Rs 899",
          author: "Saleha Nauman"),
      Book(
          rating: 2,
          title: "Illa Hu",
          imageUrl: "assets/images/afsany4.jpg",
          tag: "Rs 699",
          author: "Sunehr Ishaq"),
      Book(
          rating: 2,
          title: "Tere Rubroo",
          imageUrl: "assets/images/afsnay5.jpg",
          tag: "Rs 850",
          author: "Shaikh Farooq Ahmed"),
      Book(
          rating: 3,
          title: "Jaam e Bay Talab",
          imageUrl: "assets/images/afsany5.jpg",
          tag: "Rs 1,599",
          author: "Shifa Huma"),
      Book(
          rating: 2,
          title: "Zandagi Rehmat ya Zehmat",
          imageUrl: "assets/images/afsany6.jpg",
          tag: "Rs 1,000",
          author: "Suriya Rasool Buksh, Nafeeza Abdul Jalil"),
      Book(
          rating: 5,
          title: "Khutbat Hajjatul Wida",
          imageUrl: "assets/images/religiousurdu1.jpg",
          tag: "Rs 999",
          author: "Sajid Hussain Qureshi"),
      Book(
          rating: 5,
          title: "Political Analysis of Seerah Nabvi (PBUH)",
          imageUrl: "assets/images/religiousurdu2.jpg",
          tag: "Rs 2,400",
          author: "Dr Haroune Bobecrine"),
      Book(
          rating: 3,
          title: "Aurad e Salik",
          imageUrl: "assets/images/religiousurdu3.png",
          tag: "Rs 2,000",
          author: "Syed Shaukat Zoha"),
      Book(
          rating: 4,
          title: "Dar e Aagahi",
          imageUrl: "assets/images/religiousurdu4.jpg",
          tag: "Rs 999",
          author: "Eram Sadiq"),
      Book(
          rating: 4,
          title: "Siraat e Mustaqeem",
          imageUrl: "assets/images/religiousurdu5.jpg",
          tag: "Rs 1,750",
          author: "Syeda Milishq Jillani"),
    ]);
  }

  void _shareBook() {
    Share.share(
      "Check out '${widget.name}' by ${widget.author}\n"
      // "Genre: ${widget.genre}\n"
      "Genre: Novel\n"
      "Rating: ⭐️ ${widget.rating}\n"
      // "Pages: ${widget.pages}\n"
      "Pages: 340\n"
      "Download now: [YourAppLink]",
    );
  }

  Widget _buildTabButton(String label, int index) {
    return TextButton(
      onPressed: () => setState(() => _selectedTab = index),
      style: TextButton.styleFrom(
        foregroundColor: _selectedTab == index ? Colors.amber : Colors.white70,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 16,
          fontWeight:
              _selectedTab == index ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildActionButton(
      IconData icon, String label, Function() onTap, bool isActive) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isActive ? Colors.amber[700] : Colors.white24,
              shape: BoxShape.circle,
            ),
            child: Icon(icon,
                size: 28, color: isActive ? Colors.white : Colors.amber),
          ),
        ),
        SizedBox(height: 8),
        Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color(0xFF2D2F41),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            backgroundColor: Colors.red,
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavouriteScreen(
                    userModel: widget.userModel,
                    rating: widget.rating,
                    firebaseUser: widget.firebaseUser,
                  ),
                  fullscreenDialog: true, // Ensures fresh instance
                ),
              );
              // Force reload cart status when returning
              await _loadFavouriteStatus();
            },
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => FavouriteBooksScreen(favouriteBooks: _favouritelist),
            //   ),
            // );

            child: Icon(
              Icons.favorite,
              color: Colors.white,
            ),
          ),
          SizedBox(
            width: 7,
          ),
          FloatingActionButton(
            backgroundColor: _isInCart ? Colors.green : Colors.amber,
            onPressed: () async {
              await _toggleCart();
              if (mounted) setState(() {});
            },
            child: Icon(
              _isInCart
                  ? Icons.shopping_cart_checkout
                  : Icons.add_shopping_cart,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            leading: IconButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NavigationScreen(
                      selectedIndex: 1,
                      userModel: widget.userModel,
                      firebaseUser: widget.firebaseUser,
                    ),
                  ),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),
            expandedHeight: 300,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(widget.img, fit: BoxFit.fill),
                  // Use BoxFit.cover for better blending
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          const Color(0xFF2D2F41), // Scaffold background color
                          Colors.black.withOpacity(0.5), // Mid transition
                          Colors.transparent, // Fully transparent at top
                          // Color(0xFF2D2F41), // Fully transparent at top
                        ],
                        stops: [
                          0.0,
                          0.3,
                          1.0
                        ], // Adjust stops for smoother blend
                      ),
                    ),
                  ),
                ],
              ),
            ),
            pinned: true,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: screenWidth * 0.42,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            )
                          ],
                          image: DecorationImage(
                            image: AssetImage(widget.img),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              widget.name,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "by ${widget.author}",
                              style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 18,
                                  fontStyle: FontStyle.italic),
                            ),
                            SizedBox(height: 8),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 5, // Space between stars and text
                              children: [
                                // Stars
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  // Make stars take minimal space
                                  children: List.generate(5, (index) {
                                    return Icon(
                                      Icons.star,
                                      color: index < widget.rating
                                          ? Colors.amber
                                          : Colors.grey,
                                      size: 20,
                                    );
                                  }),
                                ),
                                // Rating Text
                                Padding(
                                  padding: const EdgeInsets.only(top: 2.0),
                                  child: Text(
                                    "${widget.rating.toStringAsFixed(0)}/5",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Book Description",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    textAlign: TextAlign.justify,
                    // widget.description,

                    "Auraq Publications is one of the Pakistan’s well-functioning publishing house. Our aim is to facilitate writers in getting their words out there. We believe that any writer can become an author as long as they have proper help and support from an established publishing organization.",
                    style: TextStyle(
                        color: Colors.white70, fontSize: 16, height: 1.5),
                  ),
                  SizedBox(height: 24),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.spaceEvenly,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildActionButton(
                          _isInFavourite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          "Like",
                          () async {
                            await _toggleFavourite();
                            if (mounted) setState(() {});
                          },
                          _isInFavourite,
                        ),
                        _buildActionButton(
                          _isDisliked
                              ? Icons.thumb_down
                              : Icons.thumb_down_off_alt,
                          "Dislike",
                          () => setState(() {
                            _isDisliked = !_isDisliked;
                            if (_isDisliked) _isLiked = false;
                          }),
                          _isDisliked,
                        ),
                        _buildActionButton(
                          _isInSaved
                              ? Icons.bookmark_added
                              : Icons.bookmark_add,
                          "Save",
                          () async {
                            _showSaveDialog();
                            if (mounted) setState(() {});
                          },
                          _isInSaved,
                        ),
                        _buildActionButton(
                          Icons.picture_as_pdf,
                          "PDF",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PdfViewerScreen(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                                img: widget.img,
                                name: widget.name,
                                author: widget.author,
                                tag: widget.tag,
                                rating: widget.rating,
                              ),
                            ),
                          ),
                          // _downloadPdf(),

                          false,
                        ),
                        _buildActionButton(
                          Icons.comment,
                          "Feedback",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FeedbackScreen(
                                bookImg: widget.img,
                                bookName: widget.name,
                              ),
                            ),
                          ),
                          false,
                        ),
                        _buildActionButton(
                          Icons.collections_bookmark,
                          "Saved",
                          () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SavedScreen(
                                  userModel: widget.userModel,
                                  firebaseUser: widget.firebaseUser,
                                  rating: widget.rating,
                                ),
                                fullscreenDialog:
                                    true, // Ensures fresh instance
                              ),
                            );
                            // Force reload cart status when returning
                            await _loadSaveStatus();
                          },
                          false,
                        ),
                        _buildActionButton(
                          Icons.payment,
                          "Payment",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PaymentScreen(
                                book: Book(
                                  title: widget.name,
                                  author: widget.author,
                                  imageUrl: widget.img,
                                  tag: widget.tag,
                                  genre: "Novel",
                                  pages: 340,
                                ),
                              ),
                            ),
                          ),
                          false,
                        ),
                        _buildActionButton(
                          Icons.shopping_cart,
                          "Cart",
                          () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CartScreen(
                                  rating: widget.rating,
                                  userModel: widget.userModel,
                                  firebaseUser: widget.firebaseUser,
                                ),
                                fullscreenDialog:
                                    true, // Ensures fresh instance
                              ),
                            );
                            // Force reload cart status when returning
                            await _loadCartStatus();
                          },
                          false,
                        ),
                        _buildActionButton(
                          Icons.rate_review_sharp,
                          "Reviews",
                          () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FeedbackListScreen(
                                        img: widget.img,
                                      ))),
                          false,
                        ),
                        _buildActionButton(
                          Icons.share,
                          "Share",
                          () => _shareBook(),
                          false,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildTabButton('Synopsis', 0),
                      _buildTabButton('Details', 1),
                      _buildTabButton('Reviews', 2),
                    ],
                  ),
                  Divider(color: Colors.white24),
                  SizedBox(height: 20),
                  _buildSelectedTabContent(),
                  SizedBox(height: 30),
                  Text(
                    "Related Books",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 9),
                ],
              ),
            ),
          ),
          SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => _shortCard(_relatedBooks[index]),
              childCount: _relatedBooks.length,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedTabContent() {
    switch (_selectedTab) {
      case 0:
        return _buildSynopsisTab();
      case 1:
        return _buildDetailsTab();
      case 2:
        return _buildReviewsTab();
      default:
        return SizedBox.shrink();
    }
  }

  Widget _buildSynopsisTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Book Description",
          style: TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        Text(
          textAlign: TextAlign.justify,
          // widget.description,
          "Auraq Publications is one of the Pakistan’s well-functioning publishing house. Our aim is to facilitate writers in getting their words out there. We believe that any writer can become an author as long as they have proper help and support from an established publishing organization.",
          style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildDetailsTab() {
    return BookInfoCard(
      author: " " + widget.author,
      publishedDate: ' August 2021',
      price: ' ${widget.tag} PKR',
      isbn: ' 978-969-749-142-1',
      language: ' Urdu',
      totalPages: ' 654',
      paperQuality: ' Imported Cream Paper',
      binding: ' Paperback Perfect Bound',
      genre: ' Novel, Urdu',
    );
  }

  Widget _shortCard(Book book) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailScreen(
            rating: book.rating!,
            firebaseUser: widget.firebaseUser,
            userModel: widget.userModel,
            img: book.imageUrl,
            name: book.title,
            author: book.author,
            tag: book.tag,
            // description: book.description ?? '',

            // genre: book.genre ?? '',
            // pages: book.pages ?? 0,
            // language: book.language ?? '',
            // isbn: book.isbn ?? '',
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Color(0xFF404258),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                    color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.asset(
                    // widget.img,
                    book.imageUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.fill,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Icon(Icons.person, size: 14, color: Colors.white70),
                          SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              book.author,
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.attach_money,
                              size: 14, color: Colors.white70),
                          SizedBox(width: 4),
                          Text(
                            book.tag,
                            style: TextStyle(color: Colors.amber, fontSize: 14),
                          ),
                          Spacer(),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          SizedBox(width: 4),
                          Text(
                            // "4.5"
                            // ${widget.rating.toStringAsFixed(0)}/5,
                            // book.rating.toString(),
                            "${book.rating!.toStringAsFixed(0)}/5",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8)
        ],
      ),
    );
  }

  void _downloadPdf() {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Starting PDF download...")));
  }
}

class Book {
  final String title;
  final String author;
  final String imageUrl;
  final String tag;
  final String? description;
  final String? genre;
  final int? pages;
  final String? language;
  final String? isbn;
  final double? rating;
  int quantity;

  Book({
    required this.title,
    required this.author,
    required this.imageUrl,
    required this.tag,
    this.description,
    this.genre,
    this.pages,
    this.language,
    this.isbn,
    this.rating,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'author': author,
        'imageUrl': imageUrl,
        'tag': tag,
        'genre': genre,
        'pages': pages,
        'language': language,
        'isbn': isbn,
        'rating': rating,
        'quantity': quantity,
      };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'],
      author: json['author'],
      imageUrl: json['imageUrl'],
      tag: json['tag'],
      genre: json['genre'],
      pages: json['pages'],
      language: json['language'],
      isbn: json['isbn'],
      rating: json['rating'],
      quantity: json['quantity'] ?? 1,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Book &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          author == other.author);

  @override
  int get hashCode => title.hashCode ^ author.hashCode;

  double get parsedPrice {
    try {
      return double.parse(tag.replaceAll(RegExp(r'[^0-9]'), ''));
    } catch (e) {
      print("Error parsing book price: $e");
      return 0.0;
    }
  }
}

class SavedBooksScreen extends StatefulWidget {
  final List<Book> savedBooks;

  const SavedBooksScreen({super.key, required this.savedBooks});

  @override
  _SavedBooksScreenState createState() => _SavedBooksScreenState();
}

class _SavedBooksScreenState extends State<SavedBooksScreen> {
  List<Book> filteredBooks = [];
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    filteredBooks = widget.savedBooks;
  }

  void updateSearch(String query) {
    setState(() {
      searchQuery = query;
      filteredBooks = widget.savedBooks
          .where((book) =>
              book.title.toLowerCase().contains(query.toLowerCase()) ||
              book.author.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  Future<void> deleteBook(Book book) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      widget.savedBooks.remove(book);
      filteredBooks.remove(book);
    });

    // Convert the remaining books to JSON and save them
    List<String> booksJson =
        widget.savedBooks.map((book) => json.encode(book.toJson())).toList();
    await prefs.setStringList('savedBooks', booksJson);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D2F41),
      appBar: AppBar(
        title: const Text("Saved Books"),
        backgroundColor: Colors.transparent,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: updateSearch,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search books...",
                hintStyle: const TextStyle(color: Colors.white70),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                filled: true,
                fillColor: Colors.white12,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filteredBooks.length,
        itemBuilder: (context, index) {
          final book = filteredBooks[index];
          return Card(
            color: Colors.white12,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Image.asset(book.imageUrl,
                  width: 50, height: 80, fit: BoxFit.cover),
              title:
                  Text(book.title, style: const TextStyle(color: Colors.white)),
              subtitle: Text(book.author,
                  style: const TextStyle(color: Colors.white70)),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () => deleteBook(book),
              ),
              onTap: () {
                // Handle book tap here if needed
              },
            ),
          );
        },
      ),
    );
  }
}

class BookInfoCard extends StatelessWidget {
  final String author;
  final String publishedDate;
  final String price;
  final String isbn;
  final String language;
  final String totalPages;
  final String paperQuality;
  final String binding;
  final String genre;

  const BookInfoCard({
    Key? key,
    required this.author,
    required this.publishedDate,
    required this.price,
    required this.isbn,
    required this.language,
    required this.totalPages,
    required this.paperQuality,
    required this.binding,
    required this.genre,
  }) : super(key: key);

  Widget _buildInfoRow(String imagePath, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, color: Colors.white, width: 22, height: 22),
          const SizedBox(width: 5),
          Text(label,
              style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500)),
          Expanded(
              child: Text(value,
                  style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3, vertical: 5),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFF404258),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
          ],
        ),
        // border: Border.all(color: Colors.black, width: 0.5),

        child: Column(
          children: [
            _buildInfoRow('assets/images/profileicon.png', 'Author :', author),
            const Divider(color: Colors.grey, thickness: 0.5),
            _buildInfoRow(
                'assets/images/publish.png', 'Published :', publishedDate),
            const Divider(color: Colors.grey, thickness: 0.5),
            _buildInfoRow('assets/images/price.png', 'Price :', price),
            const Divider(color: Colors.grey, thickness: 0.5),
            _buildInfoRow('assets/images/isbn.png', 'ISBN :', isbn),
            const Divider(color: Colors.grey, thickness: 0.5),
            _buildInfoRow('assets/images/language.png', 'Language :', language),
            const Divider(color: Colors.grey, thickness: 0.5),
            _buildInfoRow(
                'assets/images/bookpageround.png', 'Total Pages :', totalPages),
            const Divider(color: Colors.grey, thickness: 0.5),
            _buildInfoRow('assets/images/paperquality.png', 'Paper Quality :',
                paperQuality),
            const Divider(color: Colors.grey, thickness: 0.5),
            _buildInfoRow('assets/images/binding.png', 'Binding :', binding),
            const Divider(color: Colors.grey, thickness: 0.5),
            _buildInfoRow('assets/images/genre.png', 'Genre :', genre),
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final double rating;

  const CartScreen(
      {super.key,
      required this.userModel,
      required this.firebaseUser,
      required this.rating});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> with WidgetsBindingObserver {
  List<Book> _cartItems = [];
  List<Book> _filteredCartItems = [];
  final TextEditingController _searchController = TextEditingController();
  bool _cartModified = false;

  Future<void> _loadCartItems() async {
    print("Loading cart items...");
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString('cart');

    if (cartJson != null) {
      try {
        final List<dynamic> jsonList = json.decode(cartJson);
        final List<Book> loadedBooks =
            jsonList.map((item) => Book.fromJson(item)).toList();

        print("Loaded books: ${loadedBooks.length}");
        loadedBooks.forEach((book) => print(" - ${book.title}"));

        setState(() {
          _cartItems = loadedBooks;
          _filteredCartItems = loadedBooks;
        });
      } catch (e) {
        print("Error decoding cart items: $e");
      }
    } else {
      print("No cart items found");
      setState(() {
        _cartItems = [];
        _filteredCartItems = [];
      });
    }
  }

  Future<void> _removeFromCart(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _cartItems.removeWhere((b) => b.title == book.title);
      _filteredCartItems = _cartItems;
      _cartModified = true;
    });
    await prefs.setString('cart', json.encode(_cartItems));
  }

  void _navigateToPayment(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(book: book),
      ),
    );
  }

  void _increaseQuantity(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      book.quantity += 1;
      _cartModified = true;
    });
    await prefs.setString('cart', json.encode(_cartItems));
  }

  void _decreaseQuantity(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (book.quantity > 1) {
        book.quantity -= 1;
        _cartModified = true;
        prefs.setString('cart', json.encode(_cartItems));
      } else {
        _removeFromCart(book);
      }
    });
  }

  String _formatCurrency(double amount) {
    return NumberFormat('#,##0', 'en_US').format(amount);
  }

  double _calculateTotalPrice() {
    return _cartItems.fold(
        0, (total, book) => total + book.parsedPrice * book.quantity);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadCartItems();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadCartItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, _cartModified);
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.teal.shade50,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.teal,
          title: const Text(
            "Shopping Cart",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _searchController,
                // decoration: InputDecoration(
                //   hintText: 'Search in cart...',
                //   prefixIcon: Icon(Icons.search, color: Colors.white70),
                // ),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.teal),
                  hintText: "Search by book title...",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _filteredCartItems = _cartItems.where((book) {
                      return book.title
                              .toLowerCase()
                              .contains(value.toLowerCase()) ||
                          book.author
                              .toLowerCase()
                              .contains(value.toLowerCase());
                    }).toList();
                  });
                },
              ),
            ),
            Expanded(
              child: _filteredCartItems.isEmpty
                  ? Center(child: Text("No book in cart found!"))
                  : ListView.builder(
                      itemCount: _filteredCartItems.length,
                      itemBuilder: (context, index) {
                        final book = _filteredCartItems[index];
                        return Dismissible(
                          key: Key(book.title),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: EdgeInsets.only(right: 20),
                            child: Icon(Icons.delete, color: Colors.white),
                          ),
                          confirmDismiss: (direction) async {
                            return await showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text("Confirm Delete"),
                                content:
                                    Text("Remove ${book.title} from cart?"),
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
                          onDismissed: (direction) => _removeFromCart(book),
                          child: Card(
                            color: Colors.white,
                            margin: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            child: ListTile(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailScreen(
                                      userModel: widget.userModel,
                                      firebaseUser: widget.firebaseUser,
                                      author: book.author,
                                      tag: book.parsedPrice.toString(),
                                      name: book.title,
                                      img: book.imageUrl,
                                      rating: widget.rating,
                                    ),
                                  ),
                                );
                              },
                              // leading: Image.asset(book.imageUrl, width: 50, height: 80, fit: BoxFit.cover),
                              leading: Container(
                                width: 55,
                                height: 88,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: AssetImage(
                                      book.imageUrl,
                                    ),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              title: Text(
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontWeight: FontWeight.bold),
                                book.title,
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    book.author,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    'Price: Rs ${_formatCurrency(book.parsedPrice * book.quantity)} PKR',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                      GestureDetector(
                                          onTap: () {
                                            _decreaseQuantity(book);
                                          },
                                          child: Icon(
                                            Icons.remove,
                                            color: Colors.black,
                                          )),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      // IconButton(
                                      //   icon: Icon(Icons.remove, color: Colors.black),
                                      //   onPressed: () => _decreaseQuantity(book),
                                      // ),
                                      Text(
                                        '${book.quantity}',
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 16),
                                      ),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      GestureDetector(
                                          onTap: () {
                                            _increaseQuantity(book);
                                          },
                                          child: Icon(
                                            Icons.add,
                                            color: Colors.black,
                                          ))

                                      // IconButton(
                                      //   icon: Icon(Icons.add, color: Colors.black),
                                      //   onPressed: () => _increaseQuantity(book),
                                      // ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  GestureDetector(
                                      onTap: () {
                                        _navigateToPayment(book);
                                      },
                                      child: Icon(
                                        Icons.payment,
                                        color: Colors.amber,
                                      ))
                                  // IconButton(
                                  //   icon: Icon(Icons.payment, color: Colors.amber),
                                  //   onPressed: () => _navigateToPayment(book),
                                  // ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Total: Rs ${_formatCurrency(_calculateTotalPrice())} PKR',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FavouriteScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final double rating;

  const FavouriteScreen(
      {super.key,
      required this.userModel,
      required this.firebaseUser,
      required this.rating});

  @override
  _FavouriteScreenState createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen>
    with WidgetsBindingObserver {
  List<Book> _favouriteItems = [];
  List<Book> _filteredFavouriteItems = [];
  final TextEditingController _searchController = TextEditingController();
  bool _favouriteModified = false;

  Future<void> _loadFavouriteItems() async {
    print("Loading cart items...");
    final prefs = await SharedPreferences.getInstance();
    final favouriteJson = prefs.getString('favourite');

    if (favouriteJson != null) {
      try {
        final List<dynamic> jsonList = json.decode(favouriteJson);
        final List<Book> loadedBooks =
            jsonList.map((item) => Book.fromJson(item)).toList();

        print("Loaded books: ${loadedBooks.length}");
        loadedBooks.forEach((book) => print(" - ${book.title}"));

        setState(() {
          _favouriteItems = loadedBooks;
          _filteredFavouriteItems = loadedBooks;
        });
      } catch (e) {
        print("Error decoding cart items: $e");
      }
    } else {
      print("No cart items found");
      setState(() {
        _favouriteItems = [];
        _filteredFavouriteItems = [];
      });
    }
  }

  Future<void> _removeFromFavourite(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _favouriteItems.removeWhere((b) => b.title == book.title);
      _filteredFavouriteItems = _favouriteItems;
      _favouriteModified = true;
    });
    await prefs.setString('favourite', json.encode(_favouriteItems));
  }

  void _navigateToPayment(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(book: book),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadFavouriteItems();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadFavouriteItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, _favouriteModified);
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.teal.shade50,
        appBar: AppBar(
          title: const Text(
            "Favourite Books",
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
                    _filteredFavouriteItems = _favouriteItems.where((book) {
                      return book.title
                              .toLowerCase()
                              .contains(value.toLowerCase()) ||
                          book.author
                              .toLowerCase()
                              .contains(value.toLowerCase());
                    }).toList();
                  });
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.teal),
                  hintText: "Search by book title...",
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
              child: _filteredFavouriteItems.isEmpty
                  ? Center(child: Text("No favourite book found!"))
                  : ListView.builder(
                      itemCount: _filteredFavouriteItems.length,
                      itemBuilder: (context, index) {
                        final book = _filteredFavouriteItems[index];
                        return Dismissible(
                            key: Key(book.title),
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
                                      "Remove ${book.title} from favourites?"),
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
                                _removeFromFavourite(book),
                            // child: ListTile(
                            //   leading: Image.asset(book.imageUrl,
                            //       width: 50, height: 80, fit: BoxFit.cover),
                            //   title: Text(book.title,
                            //       style: TextStyle(color: Colors.white)),
                            //   // subtitle: Text(book.author,
                            //   //     style: TextStyle(color: Colors.white70)),
                            //   subtitle: Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Text(book.author, style: TextStyle(color: Colors.white70)),
                            //       Text(
                            //         'Price: Rs ${book.parsedPrice.toStringAsFixed(0)} PKR',
                            //         style: TextStyle(color: Colors.amber, fontSize: 12),
                            //       ),
                            //     ],
                            //   ),
                            //   trailing: Row(
                            //     mainAxisSize: MainAxisSize.min,
                            //     children: [
                            //       IconButton(
                            //         icon: Icon(Icons.payment, color: Colors.amber),
                            //         onPressed: () => _navigateToPayment(book),
                            //       ),
                            //       IconButton(
                            //         icon: Icon(Icons.delete, color: Colors.red),
                            //         onPressed: () => _removeFromFavourite(book),
                            //       ),
                            //     ],
                            //   ),
                            // ),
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
                                        book.imageUrl,
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  book.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      book.author,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      "Rs ${book.parsedPrice.toStringAsFixed(0)} PKR",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetailScreen(
                                        userModel: widget.userModel,
                                        firebaseUser: widget.firebaseUser,
                                        author: book.author,
                                        tag: book.parsedPrice.toString(),
                                        name: book.title,
                                        img: book.imageUrl,
                                        rating: widget.rating,
                                      ),
                                    ),
                                  );
                                },
                                // trailing: Row(
                                //   mainAxisSize: MainAxisSize.min,
                                //   children: [
                                //     IconButton(
                                //       icon: Icon(Icons.edit, color: Colors.blue),
                                //       onPressed: () => _editFeedback(index),
                                //     ),
                                //     IconButton(
                                //       icon: Icon(Icons.delete, color: Colors.red),
                                //
                                //       onPressed: () => _deleteFeedback(index),
                                //     ),
                                //   ],
                                // ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: Icon(Icons.payment,
                                          color: Colors.amber),
                                      onPressed: () => _navigateToPayment(book),
                                    ),
                                    IconButton(
                                      icon: Icon(Icons.favorite,
                                          color: Colors.red),
                                      onPressed: () =>
                                          _removeFromFavourite(book),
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

class SavedScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final double rating;

  const SavedScreen(
      {super.key,
      required this.userModel,
      required this.firebaseUser,
      required this.rating});

  @override
  _SavedScreenState createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> with WidgetsBindingObserver {
  List<Book> _savedItems = [];
  List<Book> _filteredSavedItems = [];
  final TextEditingController _searchController = TextEditingController();
  bool _savedModified = false;

  Future<void> _loadSavedItems() async {
    print("Loading saved items...");
    final prefs = await SharedPreferences.getInstance();
    final saveJson = prefs.getString('save');

    if (saveJson != null) {
      try {
        final List<dynamic> jsonList = json.decode(saveJson);
        final List<Book> loadedBooks =
            jsonList.map((item) => Book.fromJson(item)).toList();

        print("Loaded books: ${loadedBooks.length}");
        loadedBooks.forEach((book) => print(" - ${book.title}"));

        setState(() {
          _savedItems = loadedBooks;
          _filteredSavedItems = loadedBooks;
        });
      } catch (e) {
        print("Error decoding cart items: $e");
      }
    } else {
      print("No cart items found");
      setState(() {
        _savedItems = [];
        _filteredSavedItems = [];
      });
    }
  }

  Future<void> _removeFromSaved(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedItems.removeWhere((b) => b.title == book.title);
      _filteredSavedItems = _savedItems;
      _savedModified = true;
    });
    await prefs.setString('save', json.encode(_savedItems));
  }

  void _navigateToPayment(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(book: book),
      ),
    );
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
          title: const Text(
            "Saved Books",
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
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: TextField(
            //     controller: _searchController,
            //     decoration: InputDecoration(
            //       hintText: 'Search in cart...',
            //       prefixIcon: Icon(Icons.search, color: Colors.white70),
            //     ),
            //     onChanged: (value) {
            //       setState(() {
            //         _filteredSavedItems = _savedItems.where((book) {
            //           return book.title.toLowerCase().contains(value.toLowerCase()) ||
            //               book.author.toLowerCase().contains(value.toLowerCase());
            //         }).toList();
            //       });
            //     },
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _filteredSavedItems = _savedItems.where((book) {
                      return book.title
                              .toLowerCase()
                              .contains(value.toLowerCase()) ||
                          book.author
                              .toLowerCase()
                              .contains(value.toLowerCase());
                    }).toList();
                  });
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.teal),
                  hintText: "Search by book title...",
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
              child: _filteredSavedItems.isEmpty
                  ? Center(child: Text("No saved book found!"))
                  : ListView.builder(
                      itemCount: _filteredSavedItems.length,
                      itemBuilder: (context, index) {
                        final book = _filteredSavedItems[index];
                        return Dismissible(
                            key: Key(book.title),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              color: Colors.red,
                              alignment: Alignment.centerRight,
                              padding: EdgeInsets.only(right: 20),
                              child: Icon(Icons.delete, color: Colors.white),
                            ),
                            confirmDismiss: (direction) async {
                              return await showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  backgroundColor: Colors.white,
                                  title: Text("Confirm Delete"),
                                  content:
                                      Text("Remove ${book.title} from saved?"),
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
                            onDismissed: (direction) => _removeFromSaved(book),
                            // child: ListTile(
                            //   leading: Image.asset(book.imageUrl,
                            //       width: 50, height: 80, fit: BoxFit.fill),
                            //   title: Text(book.title,
                            //       style: TextStyle(color: Colors.white)),
                            //   // subtitle: Text(book.author,
                            //   //     style: TextStyle(color: Colors.white70)),
                            //   subtitle: Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Text(book.author, style: TextStyle(color: Colors.white70)),
                            //       Text(
                            //         'Price: Rs ${book.parsedPrice.toStringAsFixed(0)} PKR',
                            //         style: TextStyle(color: Colors.amber, fontSize: 12),
                            //       ),
                            //     ],
                            //   ),
                            //   trailing: Row(
                            //     mainAxisSize: MainAxisSize.min,
                            //     children: [
                            //       IconButton(
                            //         icon: Icon(Icons.payment, color: Colors.amber),
                            //         onPressed: () => _navigateToPayment(book),
                            //       ),
                            //       IconButton(
                            //         icon: Icon(Icons.delete, color: Colors.red),
                            //         onPressed: () => _removeFromSaved(book),
                            //       ),
                            //     ],
                            //   ),
                            // ),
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
                                        book.imageUrl,
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  book.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      book.author,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      "Rs ${book.parsedPrice.toStringAsFixed(0)} PKR",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetailScreen(
                                        userModel: widget.userModel,
                                        firebaseUser: widget.firebaseUser,
                                        author: book.author,
                                        tag: book.parsedPrice.toString(),
                                        name: book.title,
                                        img: book.imageUrl,
                                        rating: widget.rating,
                                      ),
                                    ),
                                  );
                                },
                                // trailing: Row(
                                //   mainAxisSize: MainAxisSize.min,
                                //   children: [
                                //     IconButton(
                                //       icon: Icon(Icons.edit, color: Colors.blue),
                                //       onPressed: () => _editFeedback(index),
                                //     ),
                                //     IconButton(
                                //       icon: Icon(Icons.delete, color: Colors.red),
                                //
                                //       onPressed: () => _deleteFeedback(index),
                                //     ),
                                //   ],
                                // ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: Icon(Icons.payment,
                                          color: Colors.amber),
                                      onPressed: () => _navigateToPayment(book),
                                    ),
                                    IconButton(
                                      icon:
                                          Icon(Icons.delete, color: Colors.red),
                                      onPressed: () => _removeFromSaved(book),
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

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

import '../../../model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../book_intro_screen_layout/detail_screen.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';


class PdfViewerScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final String img;
  final String name;
  final String author;
  final String tag;
  final double rating;

  const PdfViewerScreen({super.key,
    required this.userModel,
    required this.firebaseUser,
    required this.img, required this.name, required this.author, required this.tag,
    required this.rating,
  });

  @override
  _PdfViewerScreenState createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  String? localPath;
  PDFViewController? _pdfViewController;
  // For(Jump specific page, track current page, Manage total page)
  bool isSearching = false;
  TextEditingController _searchController = TextEditingController();
  int currentPage = 0;
  int? totalPages;
  int? lastPage;
  // FlutterTts flutterTts = FlutterTts(); // Text-to-Speech instance
  // bool isTtsEnabled = false; // TTS state (on/off)
  // String extractedText = '';

  @override
  void initState() {
    super.initState();
    loadPdfFromAssets();
    loadLastPage(); // Load the last page when the screen initializes
  }

  Future<void> loadPdfFromAssets() async {
    //Ye function hmai koi data return nhi kry ga but task complete kry ga asynchrously
    final byteData = await rootBundle.load('assets/sample.pdf');
    //Assets ky andr jo sample.pdf nam ki file pri hy is ko load kry ga
    final file = File('${(await getTemporaryDirectory()).path}/sample.pdf');
    //getTemporaryDirectory() , system ki temporary directory ka path provide krta hai
    await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);
    //writeAsBytes() : used to write loaded byte data to the temporary file data on the devices
    setState(() {
      localPath = file.path;
    });
  }

  Future<void> saveLastPage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('lastPage', currentPage);
    print('Saved last page: $currentPage');
  }

  Future<void> loadLastPage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      lastPage = prefs.getInt('lastPage') ?? 0;
      print('Loaded last page: $lastPage');
    });
  }

  void sharePDF() {
    if (localPath != null) {
      Share.shareXFiles([XFile(localPath!)], text: 'Sharing PDF');
    }
  }

  void searchPage(String pageNumber) {
    final pageNum = int.tryParse(pageNumber);
    if (pageNum != null && pageNum > 0 && pageNum <= totalPages!) {
      _pdfViewController
          ?.setPage(pageNum - 1); // Page is 0-based, so subtract 1
    }
  }

  AppBar buildAppBar() {
    return AppBar(
      elevation: 0,
      title: isSearching
          ? TextField(
        controller: _searchController,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: 'Enter page number...',
          border: InputBorder.none,
        ),
        onSubmitted: (value) {
          searchPage(value); // Call the page search
          setState(() {
            isSearching = false; // Close search after submission
          });
        },
      )
          : Padding(
        padding: const EdgeInsets.only(top: 4.8),
        child: Text(
          'Jannat Ke Pattay',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xff1E1A15),
          ),
        ),
      ),
      backgroundColor: Colors.white,
      // centerTitle: true,
      leading: IconButton(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => DetailScreen(

                userModel: widget.userModel,
                firebaseUser: widget.firebaseUser,
                name: widget.name,
                author: widget.author,
                img: widget.img,
                tag: widget.tag,
                rating: widget.rating,
              )));
        },
        icon: Icon(
          Icons.arrow_back,
          color: Colors.black,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(isSearching ? Icons.close : Icons.search),
          color: Colors.black,
          onPressed: () {
            setState(() {
              isSearching = !isSearching;
              if (!isSearching) _searchController.clear();
            });
          },
        ),
        IconButton(
          icon: Icon(Icons.share),
          color: Colors.black,
          onPressed: sharePDF,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        saveLastPage(); // Save last page when user navigates back
        return true;
      },
      child: Scaffold(
        appBar: buildAppBar(),
        body: localPath != null
            ? PDFView(
          filePath: localPath,
          enableSwipe: true,
          // swipeHorizontal: true,
          // // Allow horizontal swiping
          // autoSpacing: false,
          // Disable auto-spacing to control it manually

          pageFling: true,
          fitPolicy: FitPolicy.BOTH,
          // Adjust fit for both dimensions
          onViewCreated: (PDFViewController pdfViewController) async {
            _pdfViewController = pdfViewController;
            if (lastPage != null) {
              await _pdfViewController?.setPage(
                  lastPage!); // Set the last page on view creation
              print('Jumped to last saved page: $lastPage');
            }
          },
          onPageChanged: (int? page, int? total) {
            setState(() {
              currentPage = page ?? 0;
              totalPages = total;
              print('Current page: $currentPage of $totalPages');
            });
          },
          fitEachPage: true,
          // Ensures the page occupies the entire screen
          onRender: (pages) {
            setState(() {
              totalPages = pages;
            });
          },
        )
            : Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

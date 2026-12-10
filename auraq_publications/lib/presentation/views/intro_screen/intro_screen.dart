import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../model/bulk_model.dart';
import '../../../model/firebase_helper.dart';
import '../../../model/user_model_chat.dart';
import '../about_us/about_us.dart';
import '../accomplishments/accomplishments.dart';
import '../author_registration_form/author_registration_form.dart';
import '../author_registration_form/authors_profile.dart';
import '../book_store/books_store.dart';
import '../book_store/dashboard_screen.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import '../chat_gpt/ai_chat_board.dart';
import '../chat_gpt_img/chat_gpt_img.dart';
import '../dashboard/dashboard.dart';
import '../e_book_reader/e_book_reader.dart';
import '../e_book_reader/e_books.dart';
import '../faqs/faqs.dart';
import '../input_screen/input_screen.dart';
import '../invoice/invoicer.dart';
import '../invoice/invoices.dart';
import '../invoice/selectInvoice.dart';
import '../live_chat/check_login.dart';
import '../logout/logout.dart';
import '../offered_services/offered_services.dart';
import '../pages/account_page.dart';
import '../video_player/video_player_widget.dart';

class IntroScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const IntroScreen({super.key, required this.userModel, required this.firebaseUser});
  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  int selectedIndex = -1;

  List navdraw = [
    {
      'image': 'assets/images/bn1.png',
      'title': 'Home',
      'subtitle': 'My Home',
    },
    {
      'image': 'assets/images/bn2.png',
      'title': 'Trending',
      'subtitle': "Today's trends "
    },
    {
      'image': 'assets/images/bn3.png',
      'title': 'Video',
      'subtitle': 'See videos here'
    },
    {
      'image': 'assets/images/bn4.png',
      'title': 'Search',
      'subtitle': 'Search from here'
    },
    {
      'image': 'assets/images/bn5.png',
      'title': 'More',
      'subtitle': 'Something more'
    },
    {
      'image': 'assets/images/bn6.png',
      'title': 'Share',
      'subtitle': 'Share this app'
    },
    {
      'image': 'assets/images/themeimg.png',
      'title': 'Theme',
      'subtitle': 'Change theme'
    },
  ];
  Future<void> loadUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      widget.userModel.fullname = prefs.getString('fullname') ?? "";
      widget.userModel.profilepic = prefs.getString('profilepic') ?? "";
    });
  }

  final String url = "https://chatgpt.com/g/g-aZ7DHC1X4-auraq-help-desk";
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      drawer: Drawer(
        child: Column(
          children: [
            Container(
              color: Colors.blue,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: Colors.blue,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 30),

                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,

                          ),
                          child: widget.userModel.profilepic == "" ?  Image.asset(
                            'assets/images/logo_two-removebg-preview.png',
                            width: 100,
                            height: 100,
                          )
                              : ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: CachedNetworkImage(
                              width: 100,
                              height: 100,
                              imageUrl: widget.userModel.profilepic.toString(),
                              fit: BoxFit.fill,
                              placeholder: (context, url) => Image.asset(
                                'assets/images/logo_two-removebg-preview.png',
                                fit: BoxFit.cover,
                                width: 100,
                              ),
                              errorWidget: (context, url, error) => Image.asset(
                                'assets/images/logo_two-removebg-preview.png',
                                fit: BoxFit.cover,
                                width: 100,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6, bottom: 2),
                    child: Container(
                      width: double.infinity,
                      child: Text(widget.userModel.fullname == "" ?
                      'Auraq Publications' : widget.userModel.fullname.toString(),
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Container(
                      width: double.infinity,
                      child: Text( widget.userModel.fullname == "" ?
                      'raabta@auraqpublications.com' : widget.userModel.email.toString(),
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: ListView.builder(
                    itemCount: navdraw.length,
                    itemBuilder: (context, i) {
                      return InkWell(
                        onTap: () {
                          selectedIndex = i;
                          setState(() {});
                          if (i == 0) {
                            Navigator.push(
                                context, MaterialPageRoute(builder: (context) =>
                                NavigationScreen(userModel: widget.userModel, firebaseUser: widget.firebaseUser,)));
                          } else if (i == 1) {
                            Navigator.push(
                                context, MaterialPageRoute(builder: (context) =>
                                BookStoreDashboard(
                                  userModel: widget.userModel,
                                  firebaseUser: widget.firebaseUser,
                                )));
                          } else if (i == 2) {
                            Navigator.push(
                                context, MaterialPageRoute(builder: (context) =>
                                VideoPlayerWidget()));
                          } else if (i == 3) {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => ChatScreen(
                                  userModel: widget.userModel,
                                  firebaseUser: widget.firebaseUser,
                                )));
                          } else if (i == 4) {
                            Navigator.push(
                                context, MaterialPageRoute(builder: (context) =>
                                FAQScreen()));
                          }
                          else if (i == 5) {
                            Navigator.push(
                                context, MaterialPageRoute(builder: (context) =>
                                ChatScreen(
                                  userModel: widget.userModel,
                                  firebaseUser: widget.firebaseUser,
                                )));

                          }

                          else {
                            showDialog(

                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  backgroundColor: Colors.white,
                                  title: Text("Select app theme"),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ListTile(
                                        onTap: () {
                                          Get.changeTheme(ThemeData.light());
                                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                              NavigationScreen(userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,)));
                                        },
                                        leading: Icon(Icons.light_mode_outlined),
                                        title: Padding(
                                          padding: const EdgeInsets.only(top: 2),
                                          child: Text("Light Theme"),
                                        ),
                                      ),
                                      ListTile(

                                        onTap: () {
                                          Get.changeTheme(ThemeData.dark());
                                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                              NavigationScreen(
                                                userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,
                                              )));
                                        },
                                        leading: Icon(Icons.dark_mode_outlined),
                                        title: Padding(
                                          padding: const EdgeInsets.only(top: 2),
                                          child: Text("Dark Theme"),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          }
                        },
                        child: ListTile(
                          leading: Image.asset(
                            navdraw[i]['image'],
                            width: 20,
                            height: 20,
                            color:
                            selectedIndex == i ? Colors.blue : Colors.black,
                          ),
                          title: Text(
                            navdraw[i]['title'],
                            style: TextStyle(
                                color: selectedIndex == i
                                    ? Colors.blue
                                    : Colors.black),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              navdraw[i]['subtitle'],
                              style: TextStyle(
                                  color: selectedIndex == i
                                      ? Colors.blue
                                      : Colors.black),
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            widget.userModel.fullname!.isEmpty ? 'DASHBOARD' : widget.userModel.fullname!,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.black),
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 4),
            child: widget.userModel.profilepic!.isEmpty
                ? Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(width: 0.5, color: Colors.black),
              ),
              child: Image.asset(
                "assets/images/auraqlogo.png",
                width: 40,
                height: 40,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            )
                : GestureDetector(
               onTap: () {
                 // Navigator.push(context, MaterialPageRoute(builder: (context) =>
                 //     AccountPage(
                 //         userModel: widget.userModel,
                 //         firebaseUser: widget.firebaseUser)));
               },
                  child: ClipRRect(
                                borderRadius: BorderRadius.circular(23),
                                child: CachedNetworkImage(
                  width: 46,
                  height: 46,
                  imageUrl: widget.userModel.profilepic.toString(),
                  fit: BoxFit.fill,
                  placeholder: (context, url) => Image.asset(
                    'assets/images/logo_two-removebg-preview.png',
                    fit: BoxFit.cover,
                    width: 46,
                  ),
                  errorWidget: (context, url, error) => Image.asset(
                    'assets/images/logo_two-removebg-preview.png',
                    fit: BoxFit.cover,
                    width: 46,
                  ),
                                ),
                              ),
                )
          ),
        ],
      ),
      body: _getBody(context),

    );
  }

  Widget _getBody(BuildContext context) {
    return Container(
      child: SingleChildScrollView(
        child: Column(
          children: [

            Center(child:
            Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.5),
                      spreadRadius: 3,
                      blurRadius: 5,
                      offset: Offset(0,3,),
                    ),
                  ],
                  shape: BoxShape.circle,
                  border: Border.all(width: 0.5, color: Colors.black),

                ),
                child: Image.asset(
                  'assets/images/logo_two-removebg-preview.png', width: 100,
                  height: 100,))),
            Padding(
              padding: const EdgeInsets.only(
                  left: 18, right: 18, bottom: 7, top: 7),
              child: Column(
                children: [
                  Text('Who We Are ?',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600,
                        color: Colors.black),
                    textAlign: TextAlign.center,),
                  SizedBox(height: 6,),
                  SelectableText(
                    'Auraq Publications is one of the Pakistan’s well-functioning publishing house. Our aim is to facilitate writers in getting their words out there. We believe that any writer can become an author as long as they have proper help and support from an established publishing organization.',
                    // Auraq provides a platform which gives them the space to grow and allows them to excel in their writing career. We don’t lead the writers, rather we work as a team side by side. This spirit of Auraq has helped us to win the trust of writers not just in Pakistan but across the world.
                    style: TextStyle(color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,),
                    textAlign: TextAlign.justify,
                  ),

                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      Container(

                          height: 200,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),
                                spreadRadius: 3,
                                blurRadius: 5,
                                offset: Offset(0,3,),
                              ),
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 0.5, color: Colors.black),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Conditional rendering of image
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                                  child: Image.asset(
                                    index == 0
                                        ? 'assets/images/stackofbook-removebg-preview.png' // Image for first container
                                        : 'assets/images/addbook-removebg-preview.png',
                                    // Image for second container
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                              ),
                              index == 0 ?
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              BookStoreDashboard(
                                                userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,
                                              )));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [

                                                Text(
                                                  'Book Store',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              BooksStore(
                                                  userModel: widget.userModel,
                                                  firebaseUser: widget.firebaseUser,
                                                  model: BulkModel(),
                                                  isUpdateMode: false)));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                // Icon(
                                                //   Icons.add,
                                                //   color: Colors.white,
                                                // ),
                                                // SizedBox(
                                                //   width: 7,
                                                // ),
                                                Text(
                                                  'Add Book',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                      ),
                      ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),

                                spreadRadius: 3,
                                blurRadius: 5,
                                offset: Offset(0,3,),
                              ),
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 0.5, color: Colors.black),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Conditional rendering of image
                              index ==0  ? Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                                  child: index == 0 ?
                                  Image.asset(
                                    'assets/images/calculation2-removebg-preview.png',
                                    width: 94,
                                    height: 94,
                                  ) :
                                  Image.asset(
                                    'assets/images/calculatecose.png',
                                    width: 105,
                                    height: 105,
                                  ) ,
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Center(
                                  child: index == 0 ?
                                  Image.asset(
                                    'assets/images/calculation2-removebg-preview.png',
                                    width: 94,
                                    height: 94,
                                  ) :
                                  Image.asset(
                                    'assets/images/calculatecose.png',
                                    width: 105,
                                    height: 105,
                                  ) ,
                                ),
                              ),
                              index == 0 ?
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              Dashboard(
                                                userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,
                                              )));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [

                                                Text(
                                                  'Bulk Calculator',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              InputScreen(
                                                  userModel: widget.userModel,
                                                  firebaseUser: widget.firebaseUser,
                                                  model: BulkModel(),
                                                  isUpdateMode: false)));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                Text(
                                                  'Calculate Price',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                      ),
                      ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),

                                spreadRadius: 3,
                                blurRadius: 5,
                                offset: Offset(0,3,),
                              ),
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 0.5, color: Colors.black),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Conditional rendering of image
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                                  child: Image.asset(
                                    index == 0
                                        ? 'assets/images/ebook.png' // Image for first container
                                        // : 'assets/images/invoice.png',
                                        : 'assets/images/dataimg.png',
                                    // Image for second container
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                              ),
                              index == 0 ?
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              EBooks(
                                                userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,
                                              )));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [

                                                Text(
                                                  'E-Books',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                      Accomplishments()));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                Text(
                                                  'Data',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                      ),
                      ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),

                                spreadRadius: 3,
                                blurRadius: 5,
                                offset: Offset(0,3,),
                              ),
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 0.5, color: Colors.black),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Conditional rendering of image
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                                  child: Image.asset(
                                    index == 0
                                        ? 'assets/images/invoicer.png' // Image for first container
                                    : 'assets/images/invoice.png',

                                    // Image for second container
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                              ),
                              index == 0 ?
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                          Invoicer(model: BulkModel(), isUpdateMode: false,
                                          userModel: widget.userModel,
                                          firebaseUser: widget.firebaseUser,
                                          
                                          )));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [

                                                Text(
                                                  'Invoicer',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                      Invoices(
                                        userModel: widget.userModel,
                                        firebaseUser: widget.firebaseUser,
                                      )));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                Text(
                                                  'Invoices',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                      ),
                      ),
                  ),
                ],
              ),
            ),






            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child: Container(

                          height: 200,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),
                                spreadRadius: 3,
                                blurRadius: 5,
                                offset: Offset(0,3,),
                              ),
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 0.5, color: Colors.black),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Conditional rendering of image
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                          child: index == 0 ?
                              Container(
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.5),
                                        spreadRadius: 3,
                                        blurRadius: 5,
                                        offset: Offset(0,3,),
                                      ),
                                    ],
                                    shape: BoxShape.circle,
                                    border: Border.all(width: 0.5, color: Colors.black),

                                  ),
                                  child: Image.asset(
                                    'assets/images/logo_two-removebg-preview.png', width: 85,
                                    height: 85,))
                           : Image.asset(
                              "assets/images/roudyoutubeicon.png",
                          width: 100, height: 100,),


                                  // child: Image.asset(
                                  //   index == 0
                                  //       ? 'assets/images/apiremovebg.png' // Image for first container
                                  //       : 'assets/images/roudyoutubeicon.png',
                                  //   // Image for second container
                                  //   width: 100,
                                  //   height: 100,
                                  // ),
                                ),
                              ),
                              index == 0 ?
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      // Navigator.push(context, MaterialPageRoute(
                                      //     builder: (context) =>
                                      //         LoginView()));
                                      if (await canLaunch(url)) {
    await launch(url);
    } else {
    // If the URL can't be launched, show an error message
    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Could not open the link")),
    );
    }
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                Text(
                                                  'Auraq GPT',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              VideoPlayerWidget()));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                // Icon(
                                                //   Icons.add,
                                                //   color: Colors.white,
                                                // ),
                                                // SizedBox(
                                                //   width: 7,
                                                // ),
                                                Text(
                                                  'Videos',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                      ),
                      ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),
                                spreadRadius: 3,
                                blurRadius: 5,
                                offset: Offset(0,3,),
                              ),
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 0.5, color: Colors.black),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Conditional rendering of image
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                                  child: Image.asset(
                                    index == 0
                                        ? 'assets/images/chatgptlogo.png' // Image for first container
                                        : 'assets/images/aboutusremovebg.png',
                                    // Image for second container
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                              ),
                              index == 0 ?
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              ChatScreen(
                                                userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,
                                              )));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                Text(
                                                  'AI ChatBoard',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              AboutUsPage()));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                // Icon(
                                                //   Icons.add,
                                                //   color: Colors.white,
                                                // ),
                                                // SizedBox(
                                                //   width: 7,
                                                // ),
                                                Text(
                                                  'About Us',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                      ),
                      ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),
                                spreadRadius: 3,
                                blurRadius: 5,
                                offset: Offset(0,3,),
                              ),
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 0.5, color: Colors.black),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Conditional rendering of image
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                                  child: Image.asset(
                                    index == 0
                                        ? 'assets/images/authorformimg.png' // Image for first container
                                        : 'assets/images/profileImg.png',
                                    // Image for second container
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                              ),
                              index == 0 ?
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              AuthorRegistrationForm(
                                                userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,
                                                model: BulkModel(), isUpdateMode: false)));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                Text(
                                                  "Author's Form",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              AuthorsProfile(
                                                userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,
                                              )));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                // Icon(
                                                //   Icons.add,
                                                //   color: Colors.white,
                                                // ),
                                                // SizedBox(
                                                //   width: 7,
                                                // ),
                                                Text(
                                                  "Author's Profile",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                      ),
                      ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(
                        child: Container(
                            height: 200,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white.withOpacity(0.5),
                                  spreadRadius: 3,
                                  blurRadius: 5,
                                  offset: Offset(0,3,),
                                ),
                              ],
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(width: 0.5, color: Colors.black),
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 6),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Conditional rendering of image
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Center(
                                    child: Image.asset(
                                      index == 0
                                          ? 'assets/images/serviceimg.png' // Image for first container
                                          : 'assets/images/faqsimg.png',
                                      // Image for second container
                                      width: 100,
                                      height: 100,
                                    ),
                                  ),
                                ),
                                index == 0 ?
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10, bottom: 10),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(context, MaterialPageRoute(
                                            builder: (context) =>
                                                OfferedServices(
                                                  model: BulkModel(),)));
                                      },
                                      child: Ink(
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0xff6a11cb),
                                                Color(0xff2575fc),
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            border: Border.all(
                                                width: 1, color: Colors.white),
                                            borderRadius: BorderRadius.circular(
                                                12),
                                          ),
                                          child: Container(
                                              alignment: Alignment.center,
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center,
                                                children: [
                                                  // Icon(
                                                  //   Icons.add,
                                                  //   color: Colors.white,
                                                  // ),
                                                  // SizedBox(
                                                  //   width: 7,
                                                  // ),
                                                  Text(
                                                    'Our Services',
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 18,
                                                        fontWeight: FontWeight
                                                            .w400),
                                                  ),
                                                ],
                                              ))),
                                      style: ElevatedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                        maximumSize: Size(double.infinity, 44),
                                      ),
                                    ),
                                  ),
                                ) :
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10, bottom: 10),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(context, MaterialPageRoute(
                                            builder: (context) =>
                                                FAQScreen()));
                                      },
                                      child: Ink(
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0xff6a11cb),
                                                Color(0xff2575fc),
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            border: Border.all(
                                                width: 1, color: Colors.white),
                                            borderRadius: BorderRadius.circular(
                                                12),
                                          ),
                                          child: Container(
                                              alignment: Alignment.center,
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center,
                                                children: [
                                                  // Icon(
                                                  //   Icons.add,
                                                  //   color: Colors.white,
                                                  // ),
                                                  // SizedBox(
                                                  //   width: 7,
                                                  // ),
                                                  Text(
                                                    'FAQs',
                                                    style: TextStyle(

                                                        color: Colors.white,
                                                        fontSize: 18,
                                                        fontWeight: FontWeight
                                                            .w400),
                                                  ),
                                                ],
                                              ))),
                                      style: ElevatedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                        maximumSize: Size(double.infinity, 44),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            )
                        ),
                      ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),
                                spreadRadius: 3,
                                blurRadius: 5,
                                offset: Offset(0,3,),
                              ),
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 0.5, color: Colors.black),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Conditional rendering of image
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                                  child: Image.asset(
                                    index == 0
                                        ? 'assets/images/livechaticon.png' // Image for first container
                                        : 'assets/images/logout-removebg-preview (1).png',
                                    // Image for second container
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                              ),
                              index == 0 ?
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () async{
                                      try {
                                        // Check if the user is logged in
                                        User? currentUser = FirebaseAuth.instance.currentUser;

                                        if (currentUser != null) {
                                          // If logged in, fetch the user model
                                          UserModelChat? thisUserModel = await FirebaseHelper.getUserModelById(currentUser.uid);

                                          if (thisUserModel != null) {
                                            // Navigate to AppChatLoggedIn if user is logged in
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => AppChatLoggedIn(
                                                  userModelChat: thisUserModel,
                                                  firebaseUser: currentUser,
                                                ),
                                              ),
                                            );
                                          } else {
                                            // Handle the case where the user model is null (fallback)
                                            print("User model is null, navigating to login.");
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(builder: (context) => MyAppChat()),
                                            );
                                          }
                                        } else {
                                          // If not logged in, navigate to MyAppChat
                                          print("User not logged in, navigating to login.");
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(builder: (context) => MyAppChat()),
                                          );
                                        }
                                      } catch (e) {
                                        print("Error occurred: $e");
                                        // Optionally, handle any errors gracefully here
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Error: ${e.toString()}')),
                                        );
                                      }

                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                Text(
                                                  'Live Chat',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              ) :
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) =>
                                              Logout()));
                                    },
                                    child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xff6a11cb),
                                              Color(0xff2575fc),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          border: Border.all(
                                              width: 1, color: Colors.white),
                                          borderRadius: BorderRadius.circular(
                                              12),
                                        ),
                                        child: Container(
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center,
                                              children: [
                                                // Icon(
                                                //   Icons.add,
                                                //   color: Colors.white,
                                                // ),
                                                // SizedBox(
                                                //   width: 7,
                                                // ),
                                                Text(
                                                  'Log Out',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight
                                                          .w400),
                                                ),
                                              ],
                                            ))),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      maximumSize: Size(double.infinity, 44),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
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
  }

  void copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Copied to clipboard')));
  }
}
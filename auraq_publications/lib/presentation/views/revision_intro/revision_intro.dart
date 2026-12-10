
import 'package:auraq_publications/presentation/views/home_screen(videos)/home_screen(videos).dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../model/bulk_model.dart';
import '../../../model/firebase_helper.dart';
import '../../../model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../VideoCall/main_wrapper.dart';
import '../about_us/about_us.dart';
import '../accomplishments/accomplishments.dart';
import '../analytics_dashboard/content_analytics.dart';
import '../author_registration_form/author_registration_form.dart';
import '../author_registration_form/authors_profile.dart';
import '../book_intro_screen_layout/authors_module/authors_dashboard_module.dart';
import '../book_intro_screen_layout/books_intro_search.dart';
import '../book_store/books_store.dart';
import '../book_store/dashboard_screen.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import '../chat_gpt/ai_chat_board.dart';
import '../dashboard/dashboard.dart';
import '../e_book_reader/card_swipper.dart';
import '../faqs/faqs.dart';
import '../google_map_screen/google_map_screen.dart';
import '../input_screen/input_screen.dart';
import '../invoice/invoicer.dart';
import '../invoice/invoices.dart';
import '../javis_ai_assistant/jarvis_ai_assistant.dart';
import '../live_chat/check_login.dart';
import '../logout/logout.dart';
import '../offered_services/offered_services.dart';
import '../terms_and_conditions/terms_and_conditions.dart';
import '../video_player/video_player_widget.dart';

import '../writers_workspace/publication_hub.dart';

class DashboardScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const DashboardScreen(
      {super.key, required this.userModel, required this.firebaseUser});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  bool _isExpanded = false;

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
      'image': 'assets/images/terms_icon.png',
      'title': 'Terms',
      'subtitle': 'Terms and Conditions'
    },
    // {
    //   'image': 'assets/images/themeimg.png',
    //   'title': 'Theme',
    //   'subtitle': 'Change theme'
    // },
  ];
  final String url = "https://chatgpt.com/g/g-aZ7DHC1X4-auraq-help-desk";

  Future<void> loadUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      widget.userModel.fullname = prefs.getString('fullname') ?? "";
      widget.userModel.profilepic = prefs.getString('profilepic') ?? "";
    });
  }

  @override
  void initState() {
    super.initState();
    loadUserData();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );

    _fadeInAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ));

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));

    _slideAnimation = Tween<Offset>(begin: Offset(0, 0.2), end: Offset(0, 0))
        .animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(widget.firebaseUser.uid)
          .snapshots(),
      builder: (context, snapshot) {
        // Update user model if data exists
        if (snapshot.hasData && snapshot.data!.exists) {
          final userData = snapshot.data!.data() as Map<String, dynamic>;
          widget.userModel.fullname =
              userData['fullname'] ?? widget.userModel.fullname;
          widget.userModel.email = userData['email'] ?? widget.userModel.email;
          widget.userModel.profilepic =
              userData['profilepic'] ?? widget.userModel.profilepic;
        }

        return Scaffold(
          backgroundColor: Colors.teal.shade50,
          drawer: AppDrawer(
            userModel: widget.userModel,
            navdraw: navdraw,
            firebaseUser: widget.firebaseUser,
          ),
          body: Stack(
            children: [
              FadeTransition(
                opacity: _fadeInAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        /// 🏞️ Banner with Profile Image & Drawer Icon
                        Stack(
                          alignment: Alignment.bottomCenter,
                          clipBehavior: Clip.none,
                          children: [
                            /// 🌟 Banner with Rounded Bottom Corners
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(30),
                                bottomRight: Radius.circular(30),
                              ),
                              child: Image.asset(
                                'assets/images/bannerbook.jpg',
                                width: double.infinity,
                                height: 230,
                                fit: BoxFit.fill,
                              ),
                            ),

                            /// 📜 Drawer Icon (Left Top Corner)
                            Positioned(
                              top: 30,
                              left: 16,
                              child: Builder(
                                builder: (context) {
                                  return IconButton(
                                    icon: Icon(Icons.menu,
                                        color: Colors.white, size: 26),
                                    onPressed: () {
                                      Scaffold.of(context).openDrawer();
                                    },
                                  );
                                },
                              ),
                            ),

                            /// 👤 Profile Image (Right Top Corner)
                            Positioned(
                              top: 33,
                              right: 16,
                              child: widget.userModel.profilepic!.isEmpty
                                  ? Container(
                                      // padding: EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            width: 0.5, color: Colors.black),
                                      ),
                                      child: Image.asset(
                                        "assets/images/auraqlogo.png",
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.fill,
                                      ),
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        Navigator.pushAndRemoveUntil(

                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => NavigationScreen(selectedIndex: 4, userModel: widget.userModel, firebaseUser:
                                            widget.firebaseUser,),
                                          ),
                                              (route) => false,
                                        );
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(26.5),
                                        child: CachedNetworkImage(
                                          width: 53,
                                          height: 53,
                                          imageUrl:
                                              widget.userModel.profilepic!,
                                          fit: BoxFit.fill,
                                          placeholder: (context, url) =>
                                              Image.network(
                                                  widget.userModel.profilepic!),
                                          errorWidget: (context, url, error) =>
                                              Image.asset(
                                                  'assets/images/logo_two-removebg-preview.png'),
                                        ),
                                      ),
                                    ),
                            ),

                            /// 🎭 Half Cut Logo Effect
                            Positioned(
                              bottom: -60,
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  'assets/images/logo_two-removebg-preview.png',
                                  width: 110,
                                  height: 110,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 60,
                        ),
                        Stack(
                          children: [
                            // Background container to maintain border radius initially
                            Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 18),
                              padding: EdgeInsets.only(top: 10),
                              decoration: BoxDecoration(
                                color: Colors.teal,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              height:
                                  85, // Adjust height to match the collapsed state
                            ),

                            // Apply padding when expanded
                            AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              padding: _isExpanded
                                  ? EdgeInsets.all(8)
                                  : EdgeInsets.zero,
                              // Apply padding when expanded
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                // Ensures rounded corners
                                child: Theme(
                                  data: Theme.of(context).copyWith(
                                    dividerColor: Colors.transparent,
                                    // Hide default divider
                                    expansionTileTheme: ExpansionTileThemeData(
                                      collapsedBackgroundColor:
                                          Colors.transparent,
                                      // Ensure transparent to show container
                                      backgroundColor: Colors.teal,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                  ),
                                  child: ExpansionTile(
                                    tilePadding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 10),
                                    // Proper padding
                                    title: Padding(
                                      padding: const EdgeInsets.only(top: 7.0),
                                      child: Text(
                                        'Who We Are?\nAuraq Publications empowers writers to turn their dreams into reality.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    trailing: SizedBox.shrink(),
                                    // Removes the trailing icon
                                    onExpansionChanged: (expanded) {
                                      setState(() {
                                        _isExpanded =
                                            expanded; // Update expansion state
                                      });
                                    },
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16),
                                        child: Column(
                                          children: [
                                            SizedBox(height: 7),
                                            SelectableText(
                                              'Auraq Publications is one of Pakistan’s well-functioning publishing houses. Our aim is to facilitate writers in getting their words out there. We believe that any writer can become an author as long as they have proper help and support from an established publishing organization.',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.white),
                                              textAlign: TextAlign.justify,
                                            ),
                                            SizedBox(height: 10),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),


                          ],
                        ),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.only(top: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30)),
                          ),
                          child: Column(
                            children: [
                              // SlideTransition(
                              //   position: _slideAnimation,
                              //   child: Padding(
                              //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                              //     child: Row(
                              //       children: [
                              //         _buildFeatureBox(
                              //           title: "Live Chat 🏬",
                              //           image: 'assets/images/livechaticon.png',
                              //           onTap: () {},
                              //         ),
                              //         _buildFeatureBox(
                              //           title: "Log Out ✍️",
                              //           image: 'assets/images/logout-removebg-preview (1).png',
                              //           onTap: () {},
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        title: "Book Store",
                                        image:
                                            'assets/images/stackofbook-removebg-preview.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      BookStoreDashboard(
                                                        userModel:
                                                            widget.userModel,
                                                        firebaseUser:
                                                            widget.firebaseUser,
                                                      )));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "Add Book",
                                        image:
                                            'assets/images/addbook-removebg-preview.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      BooksStore(
                                                          userModel:
                                                              widget.userModel,
                                                          firebaseUser: widget
                                                              .firebaseUser,
                                                          model: BulkModel(),
                                                          isUpdateMode:
                                                              false)));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        width: 94,
                                        height: 94,
                                        title: "Bulk Calculator",
                                        image:
                                            'assets/images/calculation2-removebg-preview.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      Dashboard(
                                                        userModel:
                                                            widget.userModel,
                                                        firebaseUser:
                                                            widget.firebaseUser,
                                                      )));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        width: 105,
                                        height: 105,
                                        title: "Calculate Price",
                                        image:
                                            'assets/images/calculatecose.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      InputScreen(
                                                          userModel:
                                                              widget.userModel,
                                                          firebaseUser: widget
                                                              .firebaseUser,
                                                          model: BulkModel(),
                                                          isUpdateMode:
                                                              false)));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        width: 102,
                                        height: 102,
                                        title: "Authors",
                                        // image: 'assets/images/ebook.png',
                                        image:
                                            'assets/images/famous_authors_logo.png',
                                        onTap: () {
                                          // Navigator.push(context, MaterialPageRoute(
                                          //     builder: (context) =>
                                          //         CardSwipper(
                                          //           userModel: widget.userModel,
                                          //           firebaseUser: widget.firebaseUser,
                                          //         )));
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProfileCardScreen2()));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "Data",
                                        image: 'assets/images/dataimg.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      Accomplishments()));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        title: "Invoicer",
                                        image: 'assets/images/invoicer.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      Invoicer(
                                                        userModel: widget.userModel,
                                                        firebaseUser: widget.firebaseUser,
                                                          model: BulkModel(),
                                                          isUpdateMode:
                                                              false)));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "Invoices",
                                        image: 'assets/images/invoice.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      Invoices(
                                                        userModel: widget.userModel,
                                                        firebaseUser: widget.firebaseUser,
                                                      )));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildContainerFeatureBox(
                                        title: "Auraq GPT",
                                        image:
                                            'assets/images/logo_two-removebg-preview.png',
                                        onTap: () async {
                                          if (await canLaunch(url)) {
                                            await launch(url);
                                          } else {
                                            // If the URL can't be launched, show an error message
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                  content: Text(
                                                      "Could not open the link")),
                                            );
                                          }
                                        },
                                      ),
                                       
                                      _buildFeatureBox(

                                        title: "Jarvis",
                                        image:
                                            'assets/images/jarvis_logo.png',
                                        onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                              builder: (context) =>
                                                  JarvisHome(userModel: widget.userModel,
                                                    firebaseUser: widget.firebaseUser,)));
                                        },
                                      ),
                                      // _buildFeatureBox(
                                      //   title: "Videos",
                                      //   image:
                                      //       'assets/images/roudyoutubeicon.png',
                                      //   onTap: () {
                                      //     Navigator.push(
                                      //         context,
                                      //         MaterialPageRoute(
                                      //             builder: (context) =>
                                      //                 VideoPlayerWidget()));
                                      //   },
                                      // ),
                                  
                                  
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        title: "AI Chatbot",
                                        image: 'assets/images/chatgptlogo.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ChatScreen(
                                                        userModel:
                                                            widget.userModel,
                                                        firebaseUser:
                                                            widget.firebaseUser,
                                                      )));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "About Us",
                                        image:
                                            'assets/images/aboutusremovebg.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      AboutUsPage()));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        title: "Author's Form",
                                        image:
                                            'assets/images/authorformimg.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      AuthorRegistrationForm(
                                                          model: BulkModel(),
                                                          userModel: widget.userModel,
                                                          firebaseUser: widget.firebaseUser,
                                                          isUpdateMode:
                                                              false)));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "Author's Profile",
                                        image: 'assets/images/profileImg.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      AuthorsProfile(
                                                        userModel: widget.userModel,
                                                        firebaseUser: widget.firebaseUser,
                                                      )));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        title: "Our Services",
                                        image: 'assets/images/serviceimg.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      OfferedServices(
                                                        model: BulkModel(),
                                                      )));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "FAQs",
                                        image: 'assets/images/faqsimg.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      FAQScreen()));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        title: "Analytics",
                                        image: 'assets/images/analysis.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ContentScreen()));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "Google Map",
                                        image: 'assets/images/google_map.png',
                                        onTap: () {
                                          // Navigator.push(context, MaterialPageRoute(
                                          //     builder: (context) =>
                                          //         FeedScreen()));
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      GoogleMapScreen(
                                                        userModel:
                                                            widget.userModel,
                                                        firebaseUser:
                                                            widget.firebaseUser,
                                                      )));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        title: "Book House",
                                        image: 'assets/images/Book Store.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    HomeScreenSearch(
                                                  userModel: widget.userModel,
                                                  firebaseUser:
                                                      widget.firebaseUser,
                                                ),
                                              ));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "Writers Hub",
                                        image:
                                            'assets/images/writer_hub_icon.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      PublicationHub(
                                                        userModel:
                                                            widget.userModel,
                                                        firebaseUser:
                                                            widget.firebaseUser,
                                                      )));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // SlideTransition(
                              //   position: _slideAnimation,
                              //   child: Padding(
                              //     padding: const EdgeInsets.symmetric(
                              //         horizontal: 10, vertical: 7),
                              //     child: Row(
                              //       children: [
                              //         // _buildFeatureBox(
                              //         //   width: 103,
                              //         //   height: 103,
                              //         //   title: "Videos",
                              //         //   image: 'assets/images/video_logo_ai.png',
                              //         //   onTap: (){
                              //         //     Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              //         //     VideoScreen(
                              //         //       userModel: widget.userModel,
                              //         //       firebaseUser: widget.firebaseUser,
                              //         //     )));
                              //         //   },
                              //         // ),
                                   
                                   
                              //         // _buildFeatureBox(

                              //         //   title: "Jarvis",
                              //         //   image:
                              //         //       'assets/images/jarvis_logo.png',
                              //         //   onTap: () {
                              //         //     Navigator.push(context, MaterialPageRoute(
                              //         //         builder: (context) =>
                              //         //             JarvisHome(userModel: widget.userModel,
                              //         //               firebaseUser: widget.firebaseUser,)));
                              //         //   },
                              //         // ),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              
                              
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        width: 98,
                                        height: 98,
                                        title: "Video Call",
                                        image: 'assets/images/video_call.png',
                                        onTap: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                              MainWrapper(
                                                userModel: widget.userModel,
                                                firebaseUser: widget.firebaseUser,
                                              )));
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "Live Chat",
                                        image: 'assets/images/livechaticon.png',
                                        onTap: () async {
                                          try {
                                            // Check if the user is logged in
                                            User? currentUser = FirebaseAuth
                                                .instance.currentUser;

                                            if (currentUser != null) {
                                              // If logged in, fetch the user model
                                              UserModelChat? thisUserModel =
                                              await FirebaseHelper
                                                  .getUserModelById(
                                                  currentUser.uid);

                                              if (thisUserModel != null) {
                                                // Navigate to AppChatLoggedIn if user is logged in
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        AppChatLoggedIn(
                                                          userModelChat:
                                                          thisUserModel,
                                                          firebaseUser: currentUser,
                                                        ),
                                                  ),
                                                );
                                              } else {
                                                // Handle the case where the user model is null (fallback)
                                                print(
                                                    "User model is null, navigating to login.");
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          MyAppChat()),
                                                );
                                              }
                                            } else {
                                              // If not logged in, navigate to MyAppChat
                                              print(
                                                  "User not logged in, navigating to login.");
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        MyAppChat()),
                                              );
                                            }
                                          } catch (e) {
                                            print("Error occurred: $e");
                                            // Optionally, handle any errors gracefully here
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                  content: Text(
                                                      'Error: ${e.toString()}')),
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SlideTransition(
                                position: _slideAnimation,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 7),
                                  child: Row(
                                    children: [
                                      _buildFeatureBox(
                                        title: "Profile",
                                        image: 'assets/images/profile_user.png',
                                        onTap: () {
                                          Navigator.pushAndRemoveUntil(

                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => NavigationScreen(selectedIndex: 4, userModel: widget.userModel, firebaseUser:
                                              widget.firebaseUser,),
                                            ),
                                                (route) => false,
                                          );
                                        },
                                      ),
                                      _buildFeatureBox(
                                        title: "Log Out",
                                        image:
                                        // 'assets/images/logout-removebg-preview (1).png',
                                        'assets/images/user_logout.png',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      Logout()));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _buildContainerFeatureBox({
  required String title,
  required String image,
  required VoidCallback onTap,
  double width = 85,
  double height = 85,
}) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 6),
        height: 200, // Same as original size
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(width: 0.5, color: Colors.black),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.5),
              spreadRadius: 3,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// 🌟 Circular Image Container
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(width: 0.5, color: Colors.black),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.5),
                        spreadRadius: 3,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Image.asset(image,
                      width: width, height: height), // Dynamic image size
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onTap,
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xff6a11cb), Color(0xff2575fc)],
                        begin: Alignment.topLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(width: 1, color: Colors.white),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      height: 44,
                      child: Text(
                        title,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    maximumSize: Size(double.infinity, 44),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildFeatureBox({
  required String title,
  required String image,
  required VoidCallback onTap,
  double width = 100,
  double height = 100, // Default height
}) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 6),
        height: 200, // Same as original size
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(1),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
          border: Border.all(width: 0.5, color: Colors.black),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Center(
                child: Image.asset(image,
                    width: width, height: height), // Dynamic width & height
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
              child: ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                ),
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xff6a11cb), Color(0xff2575fc)],
                      begin: Alignment.topLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    height: 44,
                    child: Text(
                      title,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class AppDrawer extends StatefulWidget {
  final dynamic userModel;
  final dynamic firebaseUser; // ✅ Added Firebase User
  final List navdraw;

  AppDrawer(
      {required this.userModel,
      required this.firebaseUser,
      required this.navdraw});

  @override
  _AppDrawerState createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(widget.firebaseUser.uid)
          .snapshots(),
      builder: (context, snapshot) {
        // Update user model if data exists
        if (snapshot.hasData && snapshot.data!.exists) {
          final userData = snapshot.data!.data() as Map<String, dynamic>;
          widget.userModel.fullname =
              userData['fullname'] ?? widget.userModel.fullname;
          widget.userModel.email = userData['email'] ?? widget.userModel.email;
          widget.userModel.profilepic =
              userData['profilepic'] ?? widget.userModel.profilepic;
        }

        // Return your original drawer implementation exactly as it was
        return Drawer(
          backgroundColor: Colors.white,
          child: Column(
            children: [
              /// 📌 Drawer Header (EXACTLY AS YOU HAD IT)
              Container(
                width: double.infinity,
                color: Colors.blue,
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipOval(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NavigationScreen(
                                selectedIndex: 4,
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              ),
                            ),
                            (route) => false,
                          );
                        },
                        child: CachedNetworkImage(
                          width: 100,
                          height: 100,
                          imageUrl: widget.userModel.profilepic,
                          fit: BoxFit.fill,
                          placeholder: (context, url) =>
                              Image.network(widget.userModel.profilepic),
                          errorWidget: (context, url, error) => Image.asset(
                              'assets/images/logo_two-removebg-preview.png'),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      widget.userModel.fullname.isEmpty
                          ? 'Auraq Publications'
                          : widget.userModel.fullname,
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 5),
                    Text(
                      widget.userModel.email.isEmpty
                          ? 'raabta@auraqpublications.com'
                          : widget.userModel.email,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              /// 📋 Drawer Menu (EXACTLY AS YOU HAD IT)
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  // ✅ Removes default ListView padding
                  itemCount: widget.navdraw.length,
                  itemBuilder: (context, i) {
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedIndex = i;
                        });

                        // 🎯 Navigate Based on Index
                        switch (i) {
                          case 0:
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => NavigationScreen(
                                        userModel: widget.userModel,
                                        firebaseUser: widget
                                            .firebaseUser))); // ✅ Passed firebaseUser
                            break;
                          case 1:
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => BookStoreDashboard(
                                        userModel: widget.userModel,
                                        firebaseUser: widget
                                            .firebaseUser))); // ✅ Passed firebaseUser
                            break;
                          case 2:
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => VideoPlayerWidget()));
                            break;
                          case 3:
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ChatScreen(
                                          userModel: widget.userModel,
                                          firebaseUser: widget.firebaseUser,
                                        )));
                            break;
                          case 4:
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => FAQScreen()));
                            break;
                          case 5:
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => TermsScreen(
                                          userModel: widget.userModel,
                                          firebaseUser: widget.firebaseUser,
                                        )));
                            break;
                          // case 7:
                          //   Navigator.pop(context);
                          //   _showThemeDialog(context);
                          //   break;
                          // default:
                          //   Navigator.pop(context);
                          //   _showThemeDialog(context);
                        }
                      },
                      child: ListTile(
                        leading: Image.asset(
                          widget.navdraw[i]['image'],
                          width: 20,
                          height: 20,
                          color:
                              selectedIndex == i ? Colors.blue : Colors.black,
                        ),
                        title: Text(
                          widget.navdraw[i]['title'],
                          style: TextStyle(
                              color: selectedIndex == i
                                  ? Colors.blue
                                  : Colors.black),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Text(
                            widget.navdraw[i]['subtitle'],
                            style: TextStyle(
                                color: selectedIndex == i
                                    ? Colors.blue
                                    : Colors.black),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// 🌙 **Theme Change Dialog**
  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text("Select App Theme"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.light_mode_outlined),
                title: Text("Light Theme"),
                onTap: () {
                  Get.changeTheme(ThemeData.light());
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => NavigationScreen(
                              userModel: widget.userModel,
                              firebaseUser: widget
                                  .firebaseUser))); // ✅ Passed firebaseUser
                },
              ),
              ListTile(
                leading: Icon(Icons.dark_mode_outlined),
                title: Text("Dark Theme"),
                onTap: () {
                  Get.changeTheme(ThemeData.dark());
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => NavigationScreen(
                              userModel: widget.userModel,
                              firebaseUser: widget
                                  .firebaseUser))); // ✅ Passed firebaseUser
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

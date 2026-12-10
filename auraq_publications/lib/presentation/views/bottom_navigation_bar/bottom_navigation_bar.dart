
import 'package:auraq_publications/presentation/views/book_intro_screen_layout/authors_module/authors_dashboard_module.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../model/user_model_chat.dart';
import '../book_intro_screen_layout/books_intro_search.dart';
import '../book_store/dashboard_screen.dart';
import '../chat_gpt/ai_chat_board.dart';
import '../dashboard/dashboard.dart';
import '../faqs/faqs.dart';
import '../intro_screen/intro_screen.dart';
import '../live_chat/home_page.dart';
import '../profile/profile.dart';
import '../revision_intro/revision_intro.dart';
import '../video_player/video_player_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NavigationScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final int selectedIndex;

  const NavigationScreen({super.key, required this.userModel, required this.firebaseUser,
    this.selectedIndex = 0, });
  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}
class _NavigationScreenState extends State<NavigationScreen> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex; // Initialize from the passed value
  }

  @override
  Widget build(BuildContext context) {
    // List<Widget> screenList = [
    //   IntroScreen(firebaseUser: widget.firebaseUser, userModel: widget.userModel,),
    //   BookStoreDashboard(userModel: widget.userModel, firebaseUser: widget.firebaseUser,),
    //   VideoPlayerWidget(),
    //   ChatScreen(),
    //   FAQScreen(),
    // ];
    final user = FirebaseAuth.instance.currentUser;
    List<Widget> screenList = [
      DashboardScreen(firebaseUser: widget.firebaseUser, userModel: widget.userModel),
      HomeScreenSearch(userModel: widget.userModel,
        firebaseUser: widget.firebaseUser,),
      // VideoPlayerWidget(),
      ProfileCardScreen2(),
      HomePageChat(userModel: widget.userModel, firebaseUser: widget.firebaseUser),
      user != null
          ? UserProfileScreenForRecommendation(uid: user.uid, userModel: widget.userModel,
        firebaseUser: widget.firebaseUser,)
          : Center(child: Text("Please sign in to view your profile")),
    ];

    return Scaffold(
      body: screenList.elementAt(selectedIndex),
      // The elementAt method is used to access an element at a specific index in the list.
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        elevation: 0,
        onTap: (val) {
          selectedIndex = val;
          setState(() {});
        },
        currentIndex: selectedIndex,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/bn1.png',
              width: 20,
              height: 20,
              color: selectedIndex == 0 ? Colors.blue : Colors.black,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/bn2.png',
              width: 20,
              height: 20,
              color: selectedIndex == 1 ? Colors.blue : Colors.black,
            ),
            label: 'Trending',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/bn3.png',
              width: 20,
              height: 20,
              color: selectedIndex == 2 ? Colors.blue : Colors.black,
            ),
            label: 'Authors',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/commentsicon.png',
              width: 20,
              height: 20,
              color: selectedIndex == 3 ? Colors.blue : Colors.black,
            ),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/profileicon.png',
              width: 20,
              height: 20,
              color: selectedIndex == 4 ? Colors.blue : Colors.black,
            ),
            label: 'Profile',
          ),
        ],
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,
        selectedLabelStyle: TextStyle(fontSize: 10, color: Colors.blue),
        unselectedLabelStyle: TextStyle(fontSize: 10, color: Colors.black),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}


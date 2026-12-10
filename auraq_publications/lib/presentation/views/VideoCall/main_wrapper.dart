import 'package:auraq_publications/presentation/views/VideoCall/pages/call_saved_page.dart';
import 'package:flutter/material.dart';
import '../../../model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'VideoCall.dart';

class MainWrapper extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const MainWrapper({super.key, required this.userModel, required this.firebaseUser});


  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int currentIndex = 0;
  final List<Widget> _screens = [
    VideoCall() , CallSavedPage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.home) , label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.history) , label: 'Saved'),
      ],
      currentIndex: currentIndex,
        onTap: (index){
         setState(() {
           currentIndex = index;
         });
        },
      ),
    );
  }
}

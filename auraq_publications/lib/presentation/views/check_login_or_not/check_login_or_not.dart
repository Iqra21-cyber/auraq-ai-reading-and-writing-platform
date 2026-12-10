import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../model/firebase_helper.dart';
import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import '../log_in/log_in.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  User? currentUser =  FirebaseAuth.instance.currentUser;

  if(currentUser != null) {
    UserModelChat? thisUserModel = await FirebaseHelper.getUserModelById(currentUser.uid);
    if(thisUserModel != null) {
      runApp(AppLoggedIn(userModelChat: thisUserModel, firebaseUser: currentUser));
    }
    else{
      runApp(AppNotLoggedIn());
    }

  }else {
    runApp(AppNotLoggedIn());
  }

}

class AppNotLoggedIn extends StatelessWidget{
  const AppNotLoggedIn({Key? key}) : super (key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Login(),
    );
  }
}

class AppLoggedIn extends StatelessWidget{
  final UserModelChat userModelChat;
  final User firebaseUser;

  const AppLoggedIn({super.key, required this.userModelChat, required this.firebaseUser});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavigationScreen(userModel: userModelChat, firebaseUser: firebaseUser,),
    );
  }
}

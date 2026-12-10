
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../model/firebase_helper.dart';
import '../../../model/user_model_chat.dart';
import 'home_page.dart';
import 'login_chat.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  User? currentUser =  FirebaseAuth.instance.currentUser;

  if(currentUser != null) {
    UserModelChat? thisUserModel = await FirebaseHelper.getUserModelById(currentUser.uid);
    if(thisUserModel != null) {
      runApp(AppChatLoggedIn(userModelChat: thisUserModel, firebaseUser: currentUser));
    }
    else{
      runApp(MyAppChat());
    }

  }else {
    runApp(MyAppChat());
  }

}

class MyAppChat extends StatelessWidget{
  const MyAppChat({Key? key}) : super (key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginChat(),
    );
  }
}

class AppChatLoggedIn extends StatelessWidget{
  final UserModelChat userModelChat;
  final User firebaseUser;

  const AppChatLoggedIn({super.key, required this.userModelChat, required this.firebaseUser});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePageChat(userModel: userModelChat, firebaseUser: firebaseUser),
    );
  }
}

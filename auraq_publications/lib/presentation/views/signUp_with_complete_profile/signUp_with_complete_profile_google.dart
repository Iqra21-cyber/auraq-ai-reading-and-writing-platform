import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_button/sign_in_button.dart';
import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import '../complete_profile_biblography/complete_profile_biblography_google.dart';
import '../onboarding_screen/onboarding_screen.dart';



class HomePageDashboard extends StatefulWidget {
  @override
  State<HomePageDashboard> createState() => _HomePageState();
}

class _HomePageState extends State<HomePageDashboard> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user;
bool isLoading = true;
  @override
  void initState() {
    super.initState();
    _auth.authStateChanges().listen((event) async {
      setState(() {
        _user = event;
      });

      if (_user != null) {
        await checkAndNavigate(_user!);
      }
        else {
        setState(() {
          isLoading = false; // <--- add this
        });
      }
    });
  }
Future<void> checkAndNavigate(User firebaseUser) async {
  String uid = firebaseUser.uid;
  DocumentSnapshot userDoc =
      await FirebaseFirestore.instance.collection("users").doc(uid).get();

  if (userDoc.exists) {
    UserModelChat userModel =
        UserModelChat.fromMap(userDoc.data() as Map<String, dynamic>);
    if (userModel.fullname!.isNotEmpty && userModel.profilepic!.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => NavigationScreen(
            firebaseUser: firebaseUser,
            userModel: userModel,
          ),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => CompleteProfileForRecommendationGoogle(
            firebaseUser: firebaseUser,
            userModel: userModel,
          ),
        ),
      );
    }
  } else {
    UserModelChat newUser = UserModelChat(
      uid: uid,
      email: firebaseUser.email ?? "",
      fullname: "",
      profilepic: "",
    );

    await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .set(newUser.toMap());

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => CompleteProfileForRecommendationGoogle(
          firebaseUser: firebaseUser,
          userModel: newUser,
        ),
      ),
    );
  }

  //safe fallback in case something breaks navigation
  setState(() {
    isLoading = false;
  });
}


  @override
  Widget build(BuildContext context) {
    
    if (isLoading) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: _buildColorfulLoader(),
      );
    }
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'Google Sign In',
          style: TextStyle(
              fontSize: 21, fontWeight: FontWeight.w600, color: Colors.black),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => OnboardingScreen()),
            );
          },
          icon: Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: 27,
          ),
        ),
        centerTitle: true,
      ),
      body: _user != null ? _userInfo() : googleSignIn(),
    );
  }

  Widget googleSignIn() {
    return Center(
      child: SizedBox(
        height: 50,
        child: SignInButton(
          elevation: 0,
          Buttons.google,
          onPressed: () {
            handleGoogleSignIn();
          },
          text: "SignIn with Google",
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.black, width: 0.5),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  Widget _userInfo() {
    return SizedBox();
  }

  void handleGoogleSignIn() async {
    try {
      // Initialize GoogleSignIn
      final GoogleSignIn googleSignIn = GoogleSignIn();

      // Start the sign-in process
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser != null) {
        // Get the authentication details from the signed-in Google user
        final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

        // Create a credential using the Google access token and ID token
        final OAuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        // Sign in to Firebase using the Google credential
        UserCredential userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);

        if (userCredential.user != null) {
          // Check and navigate based on user profile completion
          await checkAndNavigate(userCredential.user!);
        }
      } else {
        // User canceled the Google Sign-In
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Google Sign-In was canceled.")),
        );
      }
    } catch (e) {
      // Handle errors
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }
          Widget _buildColorfulLoader() {
  final colors = [Colors.green, Colors.red, Colors.yellow, Colors.blue];
  final color = colors[DateTime.now().second % colors.length];

  return Center(
    child: CircularProgressIndicator(
      valueColor: AlwaysStoppedAnimation<Color>(color),
    ),
  );
}
}

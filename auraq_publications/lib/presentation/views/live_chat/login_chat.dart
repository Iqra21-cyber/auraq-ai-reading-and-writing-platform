// import 'dart:developer';
//
// import 'package:auraq_bulk_calculator/model/ui_helper.dart';
// import 'package:auraq_bulk_calculator/model/user_model_chat.dart';
// import 'package:auraq_bulk_calculator/presentation/views/api_services/auth_services_apis.dart';
// import 'package:auraq_bulk_calculator/presentation/views/live_chat/home_page.dart';
// import 'package:auraq_bulk_calculator/presentation/views/live_chat/signup_chat.dart';
// import 'package:auraq_bulk_calculator/presentation/views/sign_up/sign_up.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:loading_overlay/loading_overlay.dart';
//
//
// import '../../../services/auth_services.dart';
// import '../bottom_navigation_bar/bottom_navigation_bar.dart';
//
//
// class LoginChat extends StatefulWidget {
//   LoginChat({super.key});
//
//   @override
//   State<LoginChat> createState() => _LoginViewState();
// }
// class _LoginViewState extends State<LoginChat> {
//   TextEditingController emailController = TextEditingController();
//   TextEditingController pwdController = TextEditingController();
//   bool isLoading = false;
//   bool _isObscured = true;
//   void checkValues() {
//     String email = emailController.text.trim();
//     String password = pwdController.text.trim();
//
//     if(email == "" || password == "") {
//       // UiHelper.showAlertDialog(context, "Incomplete Data", "Please fill all the fields");
//       print("Enter all fields");
//     }
//     else {
//       logIn(email, password);
//     }
//   }
//   void logIn(String email, String password) async{
//
//     UserCredential? credential;
//     // UiHelper.showLoadingDialog(context, "Loggin In...");
//     try{
//       credential = await FirebaseAuth.instance.signInWithEmailAndPassword
//         (email: email, password: password);
//
//
//       // Navigator.pop(context);
//     }on FirebaseAuthException catch(e) {
//       // Navigator.pop(context);
//       // UiHelper.showAlertDialog(context, "An error occured", e.message.toString());
//       print(e.code.toString());
//
//     }
//     if(credential != null) {
//       String uid = credential.user!.uid;
//       DocumentSnapshot userData = await FirebaseFirestore.instance.collection("users").doc(uid).get();
//       UserModelChat userModel = UserModelChat.fromMap(userData.data() as Map<String, dynamic>);
//       print("Login Successfully");
//         Navigator.push(context, MaterialPageRoute(builder: (context) =>
//             HomePageChat(userModel: userModel, firebaseUser: credential!.user!)
//         ));
//       // Navigator.popUntil(context, (route) => route.isFirst);
//       // Navigator.pushReplacement(context, MaterialPageRoute
//       //   (builder: (context) => HomePageChat(userModel: userModel, firebaseUser: credential!.user!)));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return LoadingOverlay(
//       isLoading: isLoading,
//       child: Scaffold(
//         extendBodyBehindAppBar: true,
//         appBar: AppBar(
//
//           leading: IconButton(onPressed: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context) => NavigationScreen()));
//           }, icon: Icon(Icons.arrow_back, color: Colors.black,)),
//
//           elevation: 0,
//           title: Text(
//             'Log In',
//             style: TextStyle(
//               fontWeight: FontWeight.w600,
//               fontSize: 25,
//               color: Colors.black,
//             ),
//           ),
//           centerTitle: true,
//         ),
//         body: Center(
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Center(child: Image.asset('assets/images/logo_two-removebg-preview.png', width: 150, height: 150,)),
//
//                 Center(
//                   child: Container(
//                     padding: EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       border: Border.all(width: 0.5, color: Colors.black),
//                       shape: BoxShape.circle,
//
//                     ),
//                     child: Image.asset(
//                       'assets/images/logo_two-removebg-preview.png',
//                       width: 100,
//                       height: 100,
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 24,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 28),
//                   child: Container(
//                     width: double.infinity,
//                     height: 48,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: TextField(
//                       controller: emailController,
//
//                       decoration: InputDecoration(
//                         contentPadding:
//                         EdgeInsets.symmetric(horizontal: 12, vertical: 15),
//                         hintText: 'Email Address',
//                         hintStyle: TextStyle(
//                           fontWeight: FontWeight.w400,
//                           color: Colors.grey,
//                           fontSize: 14,
//                         ),
//                         prefixIcon: Container(
//                             width: 24,
//                             height: 24,
//                             child: Icon(
//                               Icons.email,
//                               color: Colors.grey,
//                             )),
//
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide(
//                             color: Colors.black, // Border color is black
//                             width: 0.5, // Border width is 0.5px
//                           ),
//                         ),
//                         // Border when the TextField is focused
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide(
//                             color: Theme.of(context)
//                                 .primaryColor, // Default color (theme-based)
//                             width: 0.5, // Border width remains 0.5px
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 14,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 28),
//                   child: Container(
//                     width: double.infinity,
//                     height: 48,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: TextField(
//                       controller: pwdController,
//                       obscureText: _isObscured, // Hides the password
//                       keyboardType: TextInputType.visiblePassword,
//
//                       style: TextStyle(fontSize: 14),
//
//                       decoration: InputDecoration(
//
//                         contentPadding:
//                         EdgeInsets.symmetric(horizontal: 10, vertical: 12),
//                         hintText: 'Password',
//                         hintStyle: TextStyle(
//                           fontWeight: FontWeight.w400,
//                           color: Colors.grey,
//                           fontSize: 14,
//                         ),
//                         prefixIcon: Container(
//                             width: 24,
//                             height: 24,
//                             child: Icon(
//                               Icons.password,
//                               color: Colors.grey,
//                             )),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             _isObscured ? Icons.visibility_off : Icons.visibility,
//                             color: Colors.grey,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               _isObscured = !_isObscured; // Toggle password visibility
//                             });
//                           },
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide(
//                             color: Colors.black, // Border color is black
//                             width: 0.5, // Border width is 0.5px
//                           ),
//                         ),
//                         // Border when the TextField is focused
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide(
//                             color: Theme.of(context)
//                                 .primaryColor, // Default color (theme-based)
//                             width: 0.5, // Border width remains 0.5px
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 24,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 28),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: (){
//                         if(emailController.text == "" || pwdController.text.toString() == "") {
//                           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
//                             "Please fill all required fields!"
//                           )));
//                         }else {
//                           logIn(emailController.text.trim(), pwdController.text.trim());
//                         }
//
//                       },
//                       child: Ink(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(colors: [
//                             Color(0xff6a11cb),
//                             Color(0xff2575fc),
//                           ], begin: Alignment.topLeft, end: Alignment.centerRight),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: Colors.white, width: 1),
//                         ),
//                         child: Container(
//                           alignment: Alignment.center,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(
//                                 Icons.lock_open,
//                                 color: Colors.white,
//                               ),
//                               SizedBox(
//                                 width: 10,
//                               ),
//                               Text(
//                                 'Log In',
//                                 style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w600,
//                                     color: Colors.white),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                         padding: EdgeInsets.zero,
//                         maximumSize: Size(double.infinity, 48),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         elevation: 0,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         bottomNavigationBar: Container(
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "Don't have an account? ",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black,
//                   fontSize: 13,
//                 ),
//               ),
//               InkWell(
//                 onTap: () {
//                  Navigator.push(context, MaterialPageRoute(builder: (context) => SignupChat()));
//                 },
//                 child: Text(
//                   'Sign Up',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xff209CEE),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'dart:developer';
import 'package:auraq_publications/presentation/views/live_chat/signup_chat.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loading_overlay/loading_overlay.dart';

import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import 'home_page.dart';

class LoginChat extends StatefulWidget {
  LoginChat({super.key});

  @override
  State<LoginChat> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginChat> {
  TextEditingController emailController = TextEditingController();
  TextEditingController pwdController = TextEditingController();
  bool isLoading = false; // Loading state
  bool _isObscured = true;

  void checkValues() {
    String email = emailController.text.trim();
    String password = pwdController.text.trim();

    if (email == "" || password == "") {
      print("Please fill all the fields");
    } else {
      logIn(email, password);
    }
  }

  // Login function
  void logIn(String email, String password) async {
    setState(() {
      isLoading = true; // Show loading overlay
    });

    try {
      UserCredential credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      if (credential != null) {
        String uid = credential.user!.uid;
        DocumentSnapshot userData = await FirebaseFirestore.instance
            .collection("users")
            .doc(uid)
            .get();
        UserModelChat userModel =
        UserModelChat.fromMap(userData.data() as Map<String, dynamic>);

        setState(() {
          isLoading = false; // Hide loading overlay after login
        });
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return AlertDialog(
              backgroundColor: Colors.white,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/images/logo_two-removebg-preview.png",
                    width: 70,
                    height: 70,
                  ),
                  SizedBox(height: 8),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Welcome\n",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: credential.user!.email.toString() + "\n",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff00008B),
                          ),
                        ),
                        // TextSpan(
                        //   text: "to Auraq Publications",
                        //   style: TextStyle(
                        //     color: Colors.black,
                        //     fontSize: 13,
                        //     fontWeight: FontWeight.w500,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePageChat(
                          userModel: userModel,         // Pass userModel to HomePageChat
                          firebaseUser: credential.user!, // Pass firebaseUser
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'Next',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            );
          },
        );

        log("Login Successfully");
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoading = false; // Hide loading overlay on failure
      });
      print(e.message);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading, // Loading state
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
              // Navigator.push(
              //     context, MaterialPageRoute(builder: (context) => NavigationScreen()));
            },
            icon: Icon(Icons.arrow_back, color: Colors.black),
          ),
          elevation: 0,
          title: Padding(
            padding: const EdgeInsets.only(top: 4.8),
            child: Text(
              'Log In',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 25,
                color: Colors.black,
              ),
            ),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Center(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(width: 0.5, color: Colors.black),
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/images/logo_two-removebg-preview.png',
                      width: 100,
                      height: 100,
                    ),
                  ),
                ),
                SizedBox(height: 24),
                // Email Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                        hintText: 'Email Address',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(Icons.email, color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.black, width: 0.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 0.5),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 14),
                // Password Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: pwdController,
                      obscureText: _isObscured, // Hides the password
                      keyboardType: TextInputType.visiblePassword,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                        hintText: 'Password',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(Icons.password, color: Colors.grey),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscured ? Icons.visibility_off : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscured = !_isObscured; // Toggle password visibility
                            });
                          },
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.black, width: 0.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 0.5),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),
                // Log In Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if(emailController.text.toString() == "" || pwdController.text.toString() == ""){
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
                            "Please fill all required fields!"
                          )));
                        }else {
                          checkValues();
                        }
                       // Call checkValues() when clicked
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xff6a11cb), Color(0xff2575fc)],
                            begin: Alignment.topLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white, width: 1),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.lock_open, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                'Log In',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        maximumSize: Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account? ",
                style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black, fontSize: 13),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SignupChat()));
                },
                child: Text(
                  'Sign Up',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xff209CEE)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


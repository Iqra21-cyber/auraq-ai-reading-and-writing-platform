import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:loading_overlay/loading_overlay.dart';

import '../../../model/user_model_chat.dart';
import '../../../services/auth_services.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import '../forgot_password/forgot_password.dart';
import '../onboarding_screen/onboarding_screen.dart';
import '../sign_up/sign_up.dart';
import '../user_profile_saved_local_storage/user_profile_saved_local_storage.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String _bannerMessage = "";
  bool _showTopBanner = false;
  String _bannerType = "";
  void _triggerBanner(String message, {String type = 'error'}) {
    setState(() {
      _bannerMessage = message;
      _bannerType = type;
      _showTopBanner = true;
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showTopBanner = false;
        });
      }
    });
  }
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  bool _isObscured = true;

  // void checkValues() {
  //   String email = emailController.text.trim();
  //   String password = passwordController.text.trim();
  //
  //   if (email == "" || password == "") {
  //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please fill all required fields!")));
  //   } else {
  //     logIn(email, password);
  //   }
  // }

  void checkValues() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email == "" || password == "") {
      _triggerBanner("Please fill all required fields!");
    } else {
      logIn(email, password);
    }
  }

  // void logIn(String email, String password) async {
  //   setState(() {
  //     isLoading = true;
  //   });
  //
  //   try {
  //     UserCredential credential = await FirebaseAuth.instance
  //         .signInWithEmailAndPassword(email: email, password: password);
  //
  //     if (credential.user != null) {
  //       if (!credential.user!.emailVerified) {
  //         setState(() {
  //           isLoading = false;
  //         });
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text('Kindly verify your Email!')),
  //         );
  //         return;
  //       }
  //       String uid = credential.user!.uid;
  //       DocumentSnapshot userData = await FirebaseFirestore.instance
  //           .collection("users")
  //           .doc(uid)
  //           .get();
  //       UserModelChat userModel =
  //       UserModelChat.fromMap(userData.data() as Map<String, dynamic>);
  //
  //       setState(() {
  //         isLoading = false;
  //       });
  //
  //       showDialog(
  //         barrierDismissible: false,
  //         context: context,
  //         builder: (context) {
  //           return AlertDialog(
  //             backgroundColor: Colors.white,
  //             content: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 ClipRRect(
  //                   borderRadius: BorderRadius.circular(15),
  //                   child: Image.asset(
  //                     "assets/images/logo_two-removebg-preview.png",
  //                     width: 70,
  //                     height: 70,
  //                   ),
  //                 ),
  //                 SizedBox(height: 8),
  //                 RichText(
  //                   textAlign: TextAlign.center,
  //                   text: TextSpan(
  //                     children: [
  //                       TextSpan(
  //                         text: "Welcome\n",
  //                         style: TextStyle(
  //                           fontSize: 13,
  //                           fontWeight: FontWeight.w500,
  //                           color: Colors.black,
  //                         ),
  //                       ),
  //                       TextSpan(
  //                         text: credential.user!.email.toString() + "\n",
  //                         style: TextStyle(
  //                           fontSize: 13,
  //                           fontWeight: FontWeight.w600,
  //                           color: Color(0xff00008B),
  //                         ),
  //                       ),
  //                       TextSpan(
  //                         text: "to Auraq Publications",
  //                         style: TextStyle(
  //                           color: Colors.black,
  //                           fontSize: 13,
  //                           fontWeight: FontWeight.w500,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ],
  //             ),
  //             actions: [
  //               TextButton(
  //                 onPressed: () {
  //                   Navigator.push(
  //                     context,
  //                     MaterialPageRoute(
  //                       builder: (context) => NavigationScreen(
  //                           userModel: userModel,
  //                           firebaseUser: credential.user!
  //                       ),
  //                     ),
  //                   );
  //                 },
  //                 child: Text(
  //                   'Next',
  //                   style: TextStyle(
  //                     fontSize: 15,
  //                     fontWeight: FontWeight.w600,
  //                     color: Colors.black,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           );
  //         },
  //       );
  //     }
  //   } on FirebaseAuthException catch (e) {
  //     setState(() {
  //       isLoading = false;
  //     });
  //     print(e.message);
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text(e.message.toString())),
  //     );
  //   }
  // }

  void logIn(String email, String password) async {
    setState(() {
      isLoading = true;
    });

    try {
      UserCredential credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      if (credential.user != null) {
        if (!credential.user!.emailVerified) {
          setState(() {
            isLoading = false;
          });
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(content: Text('Kindly verify your Email!')),
          // );
          _triggerBanner('Kindly verify your Email!');
          return;
        }

        String uid = credential.user!.uid;
        DocumentSnapshot userData = await FirebaseFirestore.instance
            .collection("users")
            .doc(uid)
            .get();
        UserModelChat userModel =
        UserModelChat.fromMap(userData.data() as Map<String, dynamic>);

        // **Save user data in SharedPreferences**
        await saveUserData(userModel.fullname!, userModel.profilepic!);

        setState(() {
          isLoading = false;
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
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      "assets/images/logo_two-removebg-preview.png",
                      width: 70,
                      height: 70,
                    ),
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
                        TextSpan(
                          text: "to Auraq Publications",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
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
                        builder: (context) => NavigationScreen(
                            userModel: userModel,
                            firebaseUser: credential.user!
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
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoading = false;
      });
      print(e.message);
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text(e.message.toString())),
      // );
      _triggerBanner(e.message.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(

          leading: IconButton(
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => OnboardingScreen()));
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.black,
              )),
          backgroundColor: Colors.transparent,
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
        body: Stack(children: [ _getBody(context),
          Positioned(
            top: MediaQuery.of(context).padding.top + kToolbarHeight,
            left: 20,
            right: 20,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: _showTopBanner ? 1.0 : 0.0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.teal, width: 1),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Icon(Icons.error, color: Colors.red, size: 40),
                    Image.asset(
                      'assets/images/logo_two-removebg-preview.png',
                      height: 40,
                      width: 40,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _bannerMessage,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ]
      ),
      ),
    );
  }

  Widget _getBody(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/images/imgbg.png'), fit: BoxFit.cover)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [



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
              SizedBox(
                height: 24,
              ),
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
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                      hintText: 'Email Address',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.email,
                            color: Colors.grey,
                          )),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 14,
              ),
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
                    controller: passwordController,
                    obscureText: _isObscured, // Hides the password
                    keyboardType: TextInputType.visiblePassword,

                    style: TextStyle(fontSize: 14),

                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      hintText: 'Password',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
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
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.password,
                            color: Colors.grey,
                          )),
                      // border: OutlineInputBorder(
                      //   borderRadius: BorderRadius.circular(12),
                      // ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    // onPressed: () async {
                    //   if (emailController.text.isEmpty) {
                    //     ScaffoldMessenger.of(context).showSnackBar(
                    //         SnackBar(content: Text('Email can not be empty!')));
                    //     return;
                    //   }
                    //   if (passwordController.text.isEmpty) {
                    //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    //         content: Text('Password can not be empty!')));
                    //     return;
                    //   }
                    //
                    //   try {
                    //     isLoading = true;
                    //     setState(() {});
                    //     await AuthServices()
                    //         .loginUser(
                    //             email: emailController.text,
                    //             password: passwordController.text)
                    //         .then((value) {
                    //       isLoading = false;
                    //       setState(() {});
                    //       if (value!.emailVerified == false) {
                    //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    //             content: Text('Kindly verify your Email!')));
                    //       } else {
                    //         showDialog(
                    //             barrierDismissible: false,
                    //             context: context,
                    //             builder: (context) {
                    //               return AlertDialog(
                    //                 backgroundColor: Colors.white,
                    //                 content: Column(
                    //                   mainAxisSize: MainAxisSize.min,
                    //                   children: [
                    //                     Image.asset(
                    //                       "assets/images/logo_two-removebg-preview.png",
                    //                       width: 70,
                    //                       height: 70,
                    //                     ),
                    //                     SizedBox(
                    //                       height: 8,
                    //                     ),
                    //
                    //             RichText(
                    //               textAlign: TextAlign.center,
                    //               text: TextSpan(
                    //               children: [
                    //                 TextSpan(text: "Welcome\n" , style: TextStyle(fontSize: 13,
                    //                 fontWeight: FontWeight.w500, color: Colors.black,
                    //                 ),
                    //                 ),
                    //              TextSpan(text: value.email.toString() + "\n", style: TextStyle(fontSize: 13,
                    //              // fontStyle: FontStyle.italic,
                    //              fontWeight: FontWeight.w600, color: Color(0xff00008B),
                    //
                    //              )),
                    //                 TextSpan(text: "to Auraq Publications" , style: TextStyle(
                    //                   color: Colors.black, fontSize: 13, fontWeight: FontWeight.w500),
                    //                 )
                    //               ]
                    //             )
                    //               ,),
                    //                   ],
                    //                 ),
                    //                 actions: [
                    //                   TextButton(
                    //                       onPressed: () {
                    //                         Navigator.push(
                    //                             context,
                    //                             MaterialPageRoute(
                    //                                 builder: (context) =>
                    //                                     NavigationScreen(
                    //
                    //                                     )));
                    //                       },
                    //                       child: Text(
                    //                         'Next',
                    //                         style: TextStyle(
                    //                             fontSize: 15,
                    //                             fontWeight: FontWeight.w600,
                    //                             color: Colors.black),
                    //                       )),
                    //                 ],
                    //               );
                    //             });
                    //       }
                    //     });
                    //   } catch (e) {
                    //     isLoading = false;
                    //     setState(() {});
                    //     ScaffoldMessenger.of(context).showSnackBar(
                    //         SnackBar(content: Text(e.toString())));
                    //   }
                    // },
                    onPressed: checkValues,
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              Color(0xff6a11cb),
                              Color(0xff2575fc),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.centerRight),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.lock_open,
                              color: Colors.white,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              'Log In',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white),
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
              SizedBox(
                height: 24,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Center(
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ForgotPassword()));
                  },
                  child: Text(
                    ' Forgot your password?',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff000000)),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        fontSize: 13,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => Signup()));
                      },
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff209CEE),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 8,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

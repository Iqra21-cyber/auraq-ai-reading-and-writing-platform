// import 'dart:developer';
// import 'package:auraq_bulk_calculator/model/ui_helper.dart';
// import 'package:auraq_bulk_calculator/model/user_model_chat.dart';
// import 'package:auraq_bulk_calculator/presentation/views/api_services/auth_services_apis.dart';
// import 'package:auraq_bulk_calculator/presentation/views/live_chat/complete_profile.dart';
// import 'package:auraq_bulk_calculator/presentation/views/live_chat/login_chat.dart';
// import 'package:auraq_bulk_calculator/presentation/views/sign_up/sign_up.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:loading_overlay/loading_overlay.dart';
// import '../../../services/auth_services.dart';
// import '../bottom_navigation_bar/bottom_navigation_bar.dart';
// class SignupChat extends StatefulWidget {
//   SignupChat({super.key});
//
//   @override
//   State<SignupChat> createState() => _LoginViewState();
// }
// class _LoginViewState extends State<SignupChat> {
//   TextEditingController emailController = TextEditingController();
//   TextEditingController pwdController = TextEditingController();
//   TextEditingController confirmpwdController = TextEditingController();
//   bool isLoading = false;
//   bool _isObscured = true;
//
//   void checkValues() {
//     String email = emailController.text.trim();
//     String password = pwdController.text.trim();
//     String cPassword = confirmpwdController.text.trim();
//
//     if(email == "" || password == "" || cPassword == "") {
//       // UiHelper.showAlertDialog(context, "Incomplete Data", "Please fill all the fields");
//     }
//     else if(password != cPassword) {
//       // UiHelper.showAlertDialog(context, "Password Mismatch", "The passwords you entered do not match!");
//     }
//     else {
//       signUp(email, password);
//     }
//   }
//
//
//   void signUp(String email, String password) async {
//     UserCredential? credential;
//     // UiHelper.showLoadingDialog(context, "Creating new account..");
//     try{
//      credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
//
//     }on FirebaseAuthException catch(e){
//       // Navigator.pop(context);
//       //
//       // UiHelper.showAlertDialog(context, "An error occured", e.message.toString());
//     print(e.code.toString());
//
//     }
//     if(credential != null) {
//        String uid = credential.user!.uid;
//        UserModelChat newuser = UserModelChat(
//          uid: uid,
//          email: email,
//          fullname: "",
//          profilepic: "",
//        );
//        await FirebaseFirestore.instance.collection("users").
//        doc(uid).set(newuser.toMap());
//          print("New User Created!");
//          Navigator.push(context, MaterialPageRoute(builder: (context) =>
//          CompleteProfile(userModel: newuser, firebaseUser: credential!.user!)));
//
//        //   Navigator.popUntil(context, (route) => route.isFirst);
//        //   Navigator.pushReplacement(
//        //     context,
//        //     MaterialPageRoute(
//        //         builder: (context) {
//        //           return CompleteProfile(userModel: newuser, firebaseUser: credential!.user!);
//        //         }
//        //     ),
//        //   );
//        //
//        // });
//     }
//   }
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
//             'Sign Up',
//             style: TextStyle(
//               fontWeight: FontWeight.w600,
//               fontSize: 25,
//               color: Colors.black,
//             ),
//           ),
//           centerTitle: true,
//         ),
//         body:
//             Center(
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Center(
//                       child: Container(
//                         padding: EdgeInsets.all(10),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           border: Border.all(width: 0.5, color: Colors.black),
//                           shape: BoxShape.circle,
//
//                         ),
//                         child: Image.asset(
//                           'assets/images/logo_two-removebg-preview.png',
//                           width: 100,
//                           height: 100,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: 24,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 28),
//                       child: Container(
//                         width: double.infinity,
//                         height: 48,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: TextField(
//                           controller: emailController,
//
//                           decoration: InputDecoration(
//                             contentPadding:
//                             EdgeInsets.symmetric(horizontal: 12, vertical: 15),
//                             hintText: 'Email Address',
//                             hintStyle: TextStyle(
//                               fontWeight: FontWeight.w400,
//                               color: Colors.grey,
//                               fontSize: 14,
//                             ),
//                             prefixIcon: Container(
//                                 width: 24,
//                                 height: 24,
//                                 child: Icon(
//                                   Icons.email,
//                                   color: Colors.grey,
//                                 )),
//
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                               borderSide: BorderSide(
//                                 color: Colors.black, // Border color is black
//                                 width: 0.5, // Border width is 0.5px
//                               ),
//                             ),
//                             // Border when the TextField is focused
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                               borderSide: BorderSide(
//                                 color: Theme.of(context)
//                                     .primaryColor, // Default color (theme-based)
//                                 width: 0.5, // Border width remains 0.5px
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: 14,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 28),
//                       child: Container(
//                         width: double.infinity,
//                         height: 48,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: TextField(
//                           controller: pwdController,
//                           obscureText: _isObscured, // Hides the password
//                           keyboardType: TextInputType.visiblePassword,
//
//                           style: TextStyle(fontSize: 14),
//
//                           decoration: InputDecoration(
//
//                             contentPadding:
//                             EdgeInsets.symmetric(horizontal: 10, vertical: 12),
//                             hintText: 'Password',
//                             hintStyle: TextStyle(
//                               fontWeight: FontWeight.w400,
//                               color: Colors.grey,
//                               fontSize: 14,
//                             ),
//                             prefixIcon: Container(
//                                 width: 24,
//                                 height: 24,
//                                 child: Icon(
//                                   Icons.password,
//                                   color: Colors.grey,
//                                 )),
//                             suffixIcon: IconButton(
//                               icon: Icon(
//                                 _isObscured ? Icons.visibility_off : Icons.visibility,
//                                 color: Colors.grey,
//                               ),
//                               onPressed: () {
//                                 setState(() {
//                                   _isObscured = !_isObscured; // Toggle password visibility
//                                 });
//                               },
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                               borderSide: BorderSide(
//                                 color: Colors.black, // Border color is black
//                                 width: 0.5, // Border width is 0.5px
//                               ),
//                             ),
//                             // Border when the TextField is focused
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                               borderSide: BorderSide(
//                                 color: Theme.of(context)
//                                     .primaryColor, // Default color (theme-based)
//                                 width: 0.5, // Border width remains 0.5px
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: 14,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 28),
//                       child: Container(
//                         width: double.infinity,
//                         height: 48,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: TextField(
//                           controller: confirmpwdController,
//                           obscureText: _isObscured, // Hides the password
//                           keyboardType: TextInputType.visiblePassword,
//
//                           style: TextStyle(fontSize: 14),
//
//                           decoration: InputDecoration(
//
//                             contentPadding:
//                             EdgeInsets.symmetric(horizontal: 10, vertical: 12),
//                             hintText: 'Confirm Password',
//                             hintStyle: TextStyle(
//                               fontWeight: FontWeight.w400,
//                               color: Colors.grey,
//                               fontSize: 14,
//                             ),
//                             prefixIcon: Container(
//                                 width: 24,
//                                 height: 24,
//                                 child: Icon(
//                                   Icons.password,
//                                   color: Colors.grey,
//                                 )),
//                             suffixIcon: IconButton(
//                               icon: Icon(
//                                 _isObscured ? Icons.visibility_off : Icons.visibility,
//                                 color: Colors.grey,
//                               ),
//                               onPressed: () {
//                                 setState(() {
//                                   _isObscured = !_isObscured; // Toggle password visibility
//                                 });
//                               },
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                               borderSide: BorderSide(
//                                 color: Colors.black, // Border color is black
//                                 width: 0.5, // Border width is 0.5px
//                               ),
//                             ),
//                             // Border when the TextField is focused
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                               borderSide: BorderSide(
//                                 color: Theme.of(context)
//                                     .primaryColor, // Default color (theme-based)
//                                 width: 0.5, // Border width remains 0.5px
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(
//                       height: 20,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 28),
//                       child: SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: (){
//                           checkValues();
//
//                           },
//                           child: Ink(
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(colors: [
//                                 Color(0xff6a11cb),
//                                 Color(0xff2575fc),
//                               ], begin: Alignment.topLeft, end: Alignment.centerRight),
//                               borderRadius: BorderRadius.circular(12),
//                               border: Border.all(color: Colors.white, width: 1),
//                             ),
//                             child: Container(
//                               alignment: Alignment.center,
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.account_box,
//                                     color: Colors.white,
//                                   ),
//                                   SizedBox(
//                                     width: 10,
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 3.0),
//                                     child: Text(
//                                       'Sign Up',
//                                       style: TextStyle(
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.w600,
//                                           color: Colors.white),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           style: ElevatedButton.styleFrom(
//                             padding: EdgeInsets.zero,
//                             maximumSize: Size(double.infinity, 48),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             elevation: 0,
//                           ),
//                         ),
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ),
//             ),
//
//
//         bottomNavigationBar: Container(
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "Have an account already? ",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black,
//                   fontSize: 13,
//                 ),
//               ),
//               InkWell(
//                 onTap: () {
//                   Navigator.pop(context);
//                   Navigator.push(context, MaterialPageRoute(builder: (context) =>
//                   LoginChat()));
//                 },
//                 child: Text(
//                   'Log In',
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
//
//       ),
//     );
//   }
// }
import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'complete_profile.dart';
import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import 'login_chat.dart';

class SignupChat extends StatefulWidget {
  SignupChat({super.key});

  @override
  State<SignupChat> createState() => _SignupChatState();
}

class _SignupChatState extends State<SignupChat> {
  TextEditingController emailController = TextEditingController();
  TextEditingController pwdController = TextEditingController();
  TextEditingController confirmpwdController = TextEditingController();
  bool isLoading = false;
  bool _isObscured = true;

  void checkValues() {
    String email = emailController.text.trim();
    String password = pwdController.text.trim();
    String cPassword = confirmpwdController.text.trim();

    if (email == "" || password == "" || cPassword == "") {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please fill all the fields")));
    } else if (password != cPassword) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Passwords do not match")));
    } else {
      signUp(email, password);
    }
  }

  // SignUp Function
  void signUp(String email, String password) async {
    setState(() {
      isLoading = true; // Show loader
    });

    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      if (credential != null) {
        String uid = credential.user!.uid;
        UserModelChat newUser = UserModelChat(
          uid: uid,
          email: email,
          fullname: "",
          profilepic: "",
        );

        await FirebaseFirestore.instance
            .collection("users")
            .doc(uid)
            .set(newUser.toMap());

        setState(() {
          isLoading = false; // Hide loader
        });

        // Show success dialog
        showSuccessDialog(newUser, credential.user!);
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoading = false; // Hide loader on failure
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message.toString())));
    }
  }

  // Success Dialog
  void showSuccessDialog(UserModelChat userModel, User firebaseUser) {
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
                      text: "Account Created Successfully\n",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    TextSpan(
                      text: userModel.email.toString() + "\n",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff00008B),
                      ),
                    ),
                    TextSpan(
                      text: "Proceed to complete your profile",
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
                Navigator.pop(context); // Close the dialog
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CompleteProfile(
                      userModel: userModel,
                      firebaseUser: firebaseUser,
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

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading, // Show loading spinner when signing up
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
              'Sign Up',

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
                      obscureText: _isObscured, // Toggle password visibility
                      keyboardType: TextInputType.visiblePassword,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                        hintText: 'Password',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(Icons.lock, color: Colors.grey),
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
                SizedBox(height: 14),
                // Confirm Password Field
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
                      controller: confirmpwdController,
                      obscureText: _isObscured, // Toggle password visibility
                      keyboardType: TextInputType.visiblePassword,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                        hintText: 'Confirm Password',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(Icons.lock, color: Colors.grey),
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
                SizedBox(height: 20),
                // Sign Up Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      // onPressed: checkValues,
                      onPressed: (){
                        if(emailController.text.trim() == "" || pwdController.text.trim()
                        == "" || confirmpwdController.text.trim() == ""
                        ){
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
                            "Please fill all required fields!"
                          )));
                        }
                        else if(pwdController.text.trim() != confirmpwdController.text.trim()) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
                              "Passwords should be same!"
                          )));
                        }
                        else {
                          signUp(emailController.text.trim(), pwdController.text.trim());
                        }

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
                              Icon(Icons.account_box, color: Colors.white),
                              SizedBox(width: 10),
                              Padding(
                                padding: const EdgeInsets.only(top: 2.0),
                                child: Text(
                                  'Sign Up',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white),
                                ),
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
                "Have an account already? ",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  fontSize: 13,
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginChat()));
                },
                child: Text(
                  'Log In',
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
      ),
    );
  }
}

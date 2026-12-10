
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../model/user_model_chat.dart';
import '../../../model/user_model_profile.dart';
import '../../../services/auth_services.dart';
import '../complete_profile_biblography/complete_profile_biblography.dart';
import '../intro_screen/revision_search.dart';
import '../live_chat/complete_profile.dart';
import '../log_in/log_in.dart';
import '../onboarding_screen/onboarding_screen.dart';
import '../signUp_with_complete_profile/complete_profile_email/complete_profile_email.dart';
import '../signUp_with_complete_profile/signUp_with_complete_profile_email.dart';
import '../signUp_with_complete_profile/signUp_with_complete_profile_google.dart';

// class Signup extends StatefulWidget {
//   @override
//   State<Signup> createState() => _SignupState();
// }
//
// class _SignupState extends State<Signup> {
//   TextEditingController nameController = TextEditingController();
//
//   TextEditingController emailController = TextEditingController();
//
//   TextEditingController passwordController = TextEditingController();
//
//   TextEditingController addressController = TextEditingController();
//
//   TextEditingController confirmPasswordController = TextEditingController();
//
//   TextEditingController phoneControler = TextEditingController();
//
//   bool isLoading = false;
//   bool _isObscured = true;
//   bool _isConfirmPasswordObscured = true;
//
//   void checkValues() async {
//     String name = nameController.text.trim();
//     String phone = phoneControler.text.trim();
//     String email = emailController.text.trim();
//     String password = passwordController.text.trim();
//     String confirmPassword = confirmPasswordController.text.trim();
//
//     if (name.isEmpty ||
//         phone.isEmpty ||email.isEmpty ||
//         password.isEmpty ||
//         confirmPassword.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("Please fill all required fields!"),
//         ),
//       );
//     } else if (password.length < 6) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("Password must be six characters long!"),
//         ),
//       );
//     } else if (password != confirmPassword) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("Password and Confirm Password must be same!"),
//         ),
//       );
//     } else {
//       signUp(email, password);
//     }
//   }
//
//   void signUp(String email, String password) async {
//     setState(() {
//       isLoading = true;
//     });
//
//     try {
//       UserCredential credential = await FirebaseAuth.instance
//           .createUserWithEmailAndPassword(email: email, password: password);
//       await credential.user!.sendEmailVerification();
//
//       if (credential != null) {
//         String uid = credential.user!.uid;
//         UserModelChat newUser = UserModelChat(
//           uid: uid,
//           email: email,
//           fullname: "",
//           profilepic: "",
//         );
//         await FirebaseFirestore.instance
//             .collection("users")
//             .doc(uid)
//             .set(newUser.toMap());
//
//         setState(() {
//           isLoading = false;
//         });
//         showSuccessDialog(newUser, credential.user!);
//       }
//     } on FirebaseAuthException catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text(e.message.toString())));
//     }
//   }
//
//   void showSuccessDialog(UserModelChat userModel, User firebaseUser) {
//     showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           backgroundColor: Colors.white,
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(15),
//                 child: Image.asset(
//                   "assets/images/logo_two-removebg-preview.png",
//                   width: 70,
//                   height: 70,
//                 ),
//               ),
//               SizedBox(height: 8),
//               RichText(
//                 textAlign: TextAlign.center,
//                 text: TextSpan(
//                   children: [
//                     TextSpan(
//                       text: "Account Created Successfully\n",
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.black,
//                       ),
//                     ),
//                     TextSpan(
//                       text: userModel.email.toString() + "\n",
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w600,
//                         color: Color(0xff00008B),
//                       ),
//                     ),
//                     TextSpan(
//                       text: "Proceed to complete your profile",
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontSize: 13,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context); // Close the dialog
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) =>
//                         CompleteProfileAuraq(userModel: userModel, firebaseUser: firebaseUser),
//                   ),
//                 );
//
//               },
//               child: Text(
//                 'Next',
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return LoadingOverlay(
//       isLoading: isLoading,
//       child: Scaffold(
//         extendBodyBehindAppBar: true,
//         body: _getBody(context),
//       ),
//     );
//   }
//
//   Widget _getBody(BuildContext context) {
//     return SizedBox.expand(
//       child: Container(
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage('assets/images/imgbg.png'),
//             fit: BoxFit.cover,
//           ),
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(left: 12, right: 10, top: 40),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 6.4),
//                       child: IconButton(
//                           onPressed: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => Login()));
//                           },
//                           icon: Icon(
//                             Icons.arrow_back,
//                             color: Colors.black,
//                             size: 27,
//                           )),
//                     ),
//                     Text(
//                       'Sign Up',
//                       style: TextStyle(
//                           fontSize: 25,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black),
//                     ),
//                     SizedBox(),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//               Center(
//                 child: Container(
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     border: Border.all(width: 0.5, color: Colors.black),
//                     shape: BoxShape.circle,
//                   ),
//                   child: Image.asset(
//                     'assets/images/logo_two-removebg-preview.png',
//                     width: 110,
//                     height: 110,
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 28),
//                 child: Container(
//                   width: double.infinity,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: TextField(
//                     controller: nameController,
//                     keyboardType: TextInputType.text,
//                     decoration: InputDecoration(
//                       contentPadding:
//                       EdgeInsets.symmetric(horizontal: 12, vertical: 15),
//                       hintText: 'Name',
//                       hintStyle: TextStyle(
//                         fontWeight: FontWeight.w400,
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                       prefixIcon: Container(
//                           width: 24,
//                           height: 24,
//                           child: Icon(
//                             Icons.person,
//                             color: Colors.grey,
//                           )),
//
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Colors.black, // Border color is black
//                           width: 0.5, // Border width is 0.5px
//                         ),
//                       ),
//                       // Border when the TextField is focused
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Theme.of(context)
//                               .primaryColor, // Default color (theme-based)
//                           width: 0.5, // Border width remains 0.5px
//                         ),
//                       ),
//
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 28),
//                 child: Container(
//                   width: double.infinity,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: TextField(
//                     controller: phoneControler,
//                     keyboardType: TextInputType.number,
//                     decoration: InputDecoration(
//                       contentPadding:
//                       EdgeInsets.symmetric(horizontal: 12, vertical: 15),
//                       hintText: 'Phone no',
//                       hintStyle: TextStyle(
//                         fontWeight: FontWeight.w400,
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                       prefixIcon: Container(
//                           width: 24,
//                           height: 24,
//                           child: Icon(
//                             Icons.phone_android,
//                             color: Colors.grey,
//                           )),
//                       // suffixIcon: Container(
//                       //     width: 24,
//                       //     height: 24,
//                       //     child: Icon(
//                       //       Icons.cancel,
//                       //       color: Colors.grey,
//                       //     )),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Colors.black, // Border color is black
//                           width: 0.5, // Border width is 0.5px
//                         ),
//                       ),
//                       // Border when the TextField is focused
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Theme.of(context)
//                               .primaryColor, // Default color (theme-based)
//                           width: 0.5, // Border width remains 0.5px
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 28),
//                 child: Container(
//                   width: double.infinity,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: TextField(
//                     controller: emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     decoration: InputDecoration(
//                       contentPadding:
//                       EdgeInsets.symmetric(horizontal: 12, vertical: 15),
//                       hintText: 'Email Address',
//                       hintStyle: TextStyle(
//                         fontWeight: FontWeight.w400,
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                       prefixIcon: Container(
//                           width: 24,
//                           height: 24,
//                           child: Icon(
//                             Icons.email,
//                             color: Colors.grey,
//                           )),
//                       // suffixIcon: Container(
//                       //     width: 24,
//                       //     height: 24,
//                       //     child: Icon(
//                       //       Icons.cancel,
//                       //       color: Colors.grey,
//                       //     )),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Colors.black, // Border color is black
//                           width: 0.5, // Border width is 0.5px
//                         ),
//                       ),
//                       // Border when the TextField is focused
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Theme.of(context)
//                               .primaryColor, // Default color (theme-based)
//                           width: 0.5, // Border width remains 0.5px
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 28),
//                 child: Container(
//                   width: double.infinity,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: TextField(
//                     controller: passwordController,
//                     obscureText: _isObscured, // Hides the password
//                     keyboardType: TextInputType.visiblePassword,
//
//                     style: TextStyle(fontSize: 14),
//
//                     decoration: InputDecoration(
//                       contentPadding:
//                       EdgeInsets.symmetric(horizontal: 10, vertical: 12),
//                       hintText: 'Password',
//                       hintStyle: TextStyle(
//                         fontWeight: FontWeight.w400,
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                       prefixIcon: Container(
//                           width: 24,
//                           height: 24,
//                           child: Icon(
//                             Icons.lock,
//                             color: Colors.grey,
//                           )),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _isObscured ? Icons.visibility_off : Icons.visibility,
//                           color: Colors.grey,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             _isObscured = !_isObscured; // Toggle password visibility
//                           });
//                         },
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Colors.black, // Border color is black
//                           width: 0.5, // Border width is 0.5px
//                         ),
//                       ),
//                       // Border when the TextField is focused
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Theme.of(context)
//                               .primaryColor, // Default color (theme-based)
//                           width: 0.5, // Border width remains 0.5px
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 28),
//                 child: Container(
//                   width: double.infinity,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: TextField(
//                     controller: confirmPasswordController,
//                     obscureText: _isConfirmPasswordObscured, // Hides the password
//                     keyboardType: TextInputType.visiblePassword,
//
//                     style: TextStyle(fontSize: 14),
//                     decoration: InputDecoration(
//                       contentPadding:
//                       EdgeInsets.symmetric(horizontal: 10, vertical: 12),
//                       hintText: 'Confirm Password',
//                       hintStyle: TextStyle(
//                         fontWeight: FontWeight.w400,
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                       prefixIcon: Container(
//                           width: 24,
//                           height: 24,
//                           child: Icon(
//                             Icons.lock,
//                             color: Colors.grey,
//                           )),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _isConfirmPasswordObscured ? Icons.visibility_off : Icons.visibility,
//                           color: Colors.grey,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             _isConfirmPasswordObscured = !_isConfirmPasswordObscured; // Toggle password visibility
//                           });
//                         },
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Colors.black, // Border color is black
//                           width: 0.5, // Border width is 0.5px
//                         ),
//                       ),
//                       // Border when the TextField is focused
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: Theme.of(context)
//                               .primaryColor, // Default color (theme-based)
//                           width: 0.5, // Border width remains 0.5px
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//
//               Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                 ),
//                 child: Row(
//                   children: [
//                     ...List.generate(
//                       2,
//                           (index) => Expanded(
//                         child: Container(
//                           height: 52,
//                           margin: EdgeInsets.symmetric(horizontal: 5),
//                           child: index == 0
//                               ? ElevatedButton(
//                             onPressed: ()  {
//                               // if (nameController.text.isEmpty) {
//                               //   ScaffoldMessenger.of(context)
//                               //       .showSnackBar(SnackBar(
//                               //       content: Text(
//                               //           'Name can not be empty!')));
//                               //   return;
//                               // }
//                               // if (phoneControler.text.isEmpty) {
//                               //   ScaffoldMessenger.of(context)
//                               //       .showSnackBar(SnackBar(
//                               //       content: Text(
//                               //           'Phone no can not be empty!')));
//                               //   return;
//                               // }
//                               // if (emailController.text.isEmpty) {
//                               //   ScaffoldMessenger.of(context)
//                               //       .showSnackBar(SnackBar(
//                               //       content: Text(
//                               //           'Email can not be empty!')));
//                               //   return;
//                               // }
//                               // if (passwordController.text.isEmpty) {
//                               //   ScaffoldMessenger.of(context)
//                               //       .showSnackBar(SnackBar(
//                               //       content: Text(
//                               //           'Password can not be empty!')));
//                               //   return;
//                               // }
//                               // if (passwordController.text.length < 6) {
//                               //   ScaffoldMessenger.of(context)
//                               //       .showSnackBar(SnackBar(
//                               //       content: Text(
//                               //           'Password must be at least six characters!')));
//                               //   return;
//                               // }
//                               // if (confirmPasswordController
//                               //     .text.isEmpty) {
//                               //   ScaffoldMessenger.of(context)
//                               //       .showSnackBar(SnackBar(
//                               //       content: Text(
//                               //           'Confirm password can not be empty!')));
//                               //   return;
//                               // }
//                               // try {
//                               //   isLoading = true;
//                               //   setState(() {});
//                               //   await AuthServices()
//                               //       .signupUser(
//                               //       email: emailController.text,
//                               //       password: passwordController.text)
//                               //       .then((value) {
//                               //     isLoading = false;
//                               //     setState(() {});
//                               //     showDialog(
//                               //         context: context,
//                               //         builder: (context) {
//                               //           return AlertDialog(
//                               //             backgroundColor: Colors.white,
//                               //             content: Column(
//                               //               mainAxisSize: MainAxisSize.min,
//                               //               children: [
//                               //                 Image.asset(
//                               //                   "assets/images/logo_two-removebg-preview.png",
//                               //                   width: 70,
//                               //                   height: 70,
//                               //                 ),
//                               //                 SizedBox(
//                               //                   height: 8,
//                               //                 ),
//                               //
//                               //                 RichText(
//                               //                   textAlign: TextAlign.center,
//                               //                   text: TextSpan(
//                               //                       children: [
//                               //
//                               //                         TextSpan(text: emailController.text.toString() + "\n", style: TextStyle(fontSize: 13,
//                               //                           // fontStyle: FontStyle.italic,
//                               //                           fontWeight: FontWeight.w600, color: Color(0xff00008B),
//                               //
//                               //                         )),
//                               //                         TextSpan(text: "has been Registered Successfully" , style: TextStyle(
//                               //                             color: Colors.black, fontSize: 13, fontWeight: FontWeight.w500),
//                               //                         )
//                               //                       ]
//                               //                   )
//                               //                   ,),
//                               //               ],
//                               //             ),
//                               //             actions: [
//                               //               TextButton(
//                               //                   onPressed: () {
//                               //                     Navigator.push(
//                               //                         context,
//                               //                         MaterialPageRoute(
//                               //                             builder:
//                               //                                 (context) =>
//                               //                                 Login()));
//                               //                   },
//                               //                   child: Text(
//                               //                     'LogIn',
//                               //                     style: TextStyle(
//                               //                         fontSize: 15,
//                               //                         fontWeight:
//                               //                         FontWeight.w600,
//                               //                         color:
//                               //                         Colors.black),
//                               //                   )),
//                               //             ],
//                               //           );
//                               //         });
//                               //   });
//                               // } catch (e) {
//                               //   isLoading = false;
//                               //   setState(() {});
//                               //   ScaffoldMessenger.of(context)
//                               //       .showSnackBar(SnackBar(
//                               //       content: Text(e.toString())));
//                               // }
//                               checkValues();
//                             },
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   Icons.account_box_rounded,
//                                   color: Colors.white,
//                                 ),
//                                 SizedBox(
//                                   width: 5,
//                                 ),
//                                 Text(
//                                   'Sign Up',
//                                   style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w600),
//                                 ),
//                               ],
//                             ),
//                             style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.black,
//                                 elevation: 0,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(12),
//                                     side: BorderSide(
//                                         width: 0.5,
//                                         color: Colors.white))),
//                           )
//                               : ElevatedButton(
//                             onPressed: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => Login()));
//                             },
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   Icons.lock_open,
//                                   color: Colors.white,
//                                 ),
//                                 SizedBox(
//                                   width: 5,
//                                 ),
//                                 Text(
//                                   'Log In',
//                                   style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w600),
//                                 ),
//                               ],
//                             ),
//                             style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.black,
//                                 elevation: 0,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(12),
//                                     side: BorderSide(
//                                         width: 0.5,
//                                         color: Colors.white))),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: 10,
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Have an account already? ',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black,
//                       fontSize: 13,
//                     ),
//                   ),
//                   InkWell(
//                     onTap: () async {
//                       final prefs = await SharedPreferences.getInstance();
//                       bool isFirstTime = prefs.getBool('isFirstTime') ?? true;
//
//                       if (isFirstTime) {
//                         // Mark that the app has been opened before
//                         await prefs.setBool('isFirstTime', false);
//
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => Login(),
//                           ),
//                         );
//                       } else {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => Login(),
//                           ),
//                         );
//                       }
//                     },
//                     child: Text(
//                       'LogIn',
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                         color: Color(0xff209CEE),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class Signup extends StatefulWidget {
  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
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
  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  TextEditingController addressController = TextEditingController();

  TextEditingController confirmPasswordController = TextEditingController();

  TextEditingController phoneControler = TextEditingController();

  bool isLoading = false;
  bool _isObscured = true;
  bool _isConfirmPasswordObscured = true;

  void checkValues() async {
    String name = nameController.text.trim();
    String phone = phoneControler.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (
    // name.isEmpty ||
    //     phone.isEmpty ||

    email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: Text("Please fill all required fields!"),
      //   ),
      // );
      _triggerBanner("Please fill all required fields!");
    } else if (password.length < 6) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: Text("Password must be six characters long!"),
      //   ),
      // );
      _triggerBanner("Password must be six characters long!");
    } else if (password != confirmPassword) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: Text("Password and Confirm Password must be same!"),
      //   ),
      // );
      _triggerBanner("Password and Confirm Password must be same!");
    } else {
      signUp(email, password);
    }
  }

  void signUp(String email, String password) async {
    setState(() {
      isLoading = true;
    });

    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await credential.user!.sendEmailVerification();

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
          isLoading = false;
        });
        showSuccessDialog(newUser, credential.user!);
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoading = false;
      });
      // ScaffoldMessenger.of(context)
      //     .showSnackBar(SnackBar(content: Text(e.message.toString())));
      _triggerBanner(e.message.toString());
    }
  }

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
                    builder: (context) =>
                        CompleteProfileForRecommendation(userModel: userModel, firebaseUser: firebaseUser),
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
      isLoading: isLoading,
      child: Scaffold(
          extendBodyBehindAppBar: true,
          body: SingleChildScrollView(
            child: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 350,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              Color(0xff6a11cb),
                              Color(0xff2575fc),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.centerRight),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(25),
                          bottomRight: Radius.circular(25),
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 81,
                            left: 0,
                            right: 0,
                            child:
                            Center(
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  // border: Border.all(width: 0.5, color: Colors.black),
                                  shape: BoxShape.circle,

                                ),
                                child: Image.asset(
                                  'assets/images/logo_two-removebg-preview.png',
                                  width: 100,
                                  height: 100,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 203,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Text('Sign Up' , style: TextStyle(fontWeight: FontWeight.bold,
                                  fontSize: 24,
                                  color: Colors.white),),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 237),
                  child: Center(
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.85,
                      padding: const EdgeInsets.symmetric(
                          vertical: 30, horizontal: 25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 5,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          TextField(
                            controller: emailController,
                            decoration: InputDecoration(
                              hintText: 'Email',
                              prefixIcon: Icon(Icons.email, color : Colors.grey),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              fillColor: Colors.grey[200],
                              filled: true,
                            ),
                          ),
                          const SizedBox(height: 15),
                          TextField(
                            obscureText: _isObscured, // Hides the password
                            keyboardType: TextInputType.visiblePassword,
                            controller: passwordController,
                            decoration: InputDecoration(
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
                              prefixIcon: Icon(Icons.person, color : Colors.grey),
                              hintText: 'Password',
                              border: OutlineInputBorder(

                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              fillColor: Colors.grey[200],
                              filled: true,
                            ),
                          ),
                          const SizedBox(height: 15),
                          TextField(
                            obscureText: _isObscured, // Hides the password
                            keyboardType: TextInputType.visiblePassword,
                            controller: confirmPasswordController,
                            decoration: InputDecoration(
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
                              prefixIcon : Icon(Icons.person, color : Colors.grey),
                              hintText: 'Confirm Password',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              fillColor: Colors.grey[200],
                              filled: true,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(

                              onPressed: (){
                                checkValues();
                              },
                              child: Ink(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                      colors: [
                                        Color(0xff6a11cb),
                                        Color(0xff2575fc),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.centerRight),
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.white, width: 1),
                                ),
                                child: Container(
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.account_circle,
                                        color: Colors.white,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        'Sign Up',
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
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                elevation: 0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'By clicking this button, you agree with our',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          const Text(
                            'Terms and Conditions',
                            style: TextStyle(
                              color: Color(0xFF5C88FF),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                // Google Button
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    elevation: 1,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => HomePageDashboard()));
                                  },
                                  icon: Image.asset(
                                    "assets/images/gi.png",
                                    height: 20,
                                    width: 20,
                                  ),
                                  label: const Text(
                                    "Google",
                                    style: TextStyle(color: Colors.black87),
                                  ),
                                ),
                                // Facebook Button
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    elevation: 1,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) => Login()));
                                  },
                                  icon: Image.asset(
                                    "assets/images/emailimg.png",
                                    height: 20,
                                    width: 20,
                                  ),
                                  label: const Text(
                                    "Email",
                                    style: TextStyle(color: Colors.black87),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),
                          GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
                            },
                            child: RichText(
                              text: const TextSpan(
                                text: 'Already have an account? ',
                                style: TextStyle(color: Colors.grey, fontSize: 14),
                                children: [
                                  TextSpan(
                                    text: 'Sign in',
                                    style: TextStyle(
                                      color: Color(0xFF5C88FF),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                    top: MediaQuery.of(context).padding.top +
                        20, // Adjust position as needed
                    left: 20,
                    right: 20,
                    child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: _showTopBanner ? 1.0 : 0.0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.teal, width: 1),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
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
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )))
              ],
            ),
          )

        // _getBody(context),
      ),
    );
  }

  Widget _getBody(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/imgbg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 10, top: 40),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6.4),
                      child: IconButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Login()));
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                            size: 27,
                          )),
                    ),
                    Text(
                      'Sign Up',
                      style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                          color: Colors.black),
                    ),
                    SizedBox(),
                  ],
                ),
              ),
              SizedBox(
                height: 30,
              ),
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
                    width: 110,
                    height: 110,
                  ),
                ),
              ),
              SizedBox(
                height: 30,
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
                    controller: nameController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                      hintText: 'Name',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.person,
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
                height: 30,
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
                    controller: phoneControler,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                      hintText: 'Phone no',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.phone_android,
                            color: Colors.grey,
                          )),
                      // suffixIcon: Container(
                      //     width: 24,
                      //     height: 24,
                      //     child: Icon(
                      //       Icons.cancel,
                      //       color: Colors.grey,
                      //     )),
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
                height: 30,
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
                      // suffixIcon: Container(
                      //     width: 24,
                      //     height: 24,
                      //     child: Icon(
                      //       Icons.cancel,
                      //       color: Colors.grey,
                      //     )),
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
                height: 30,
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
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.lock,
                            color: Colors.grey,
                          )),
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
                height: 30,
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
                    controller: confirmPasswordController,
                    obscureText: _isConfirmPasswordObscured, // Hides the password
                    keyboardType: TextInputType.visiblePassword,

                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      hintText: 'Confirm Password',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.lock,
                            color: Colors.grey,
                          )),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmPasswordObscured ? Icons.visibility_off : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _isConfirmPasswordObscured = !_isConfirmPasswordObscured; // Toggle password visibility
                          });
                        },
                      ),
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
                height: 30,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Row(
                  children: [
                    ...List.generate(
                      2,
                          (index) => Expanded(
                        child: Container(
                          height: 52,
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          child: index == 0
                              ? ElevatedButton(
                            onPressed: ()  {
                            
                              checkValues();
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.account_box_rounded,
                                  color: Colors.white,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  'Sign Up',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(12),
                                    side: BorderSide(
                                        width: 0.5,
                                        color: Colors.white))),
                          )
                              : ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Login()));
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.lock_open,
                                  color: Colors.white,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  'Log In',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(12),
                                    side: BorderSide(
                                        width: 0.5,
                                        color: Colors.white))),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Have an account already? ',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      fontSize: 13,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      final prefs = await SharedPreferences.getInstance();
                      bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

                      if (isFirstTime) {
                        // Mark that the app has been opened before
                        await prefs.setBool('isFirstTime', false);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Login(),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Login(),
                          ),
                        );
                      }
                    },
                    child: Text(
                      'LogIn',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff209CEE),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

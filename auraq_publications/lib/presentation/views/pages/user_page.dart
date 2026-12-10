
//
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:loading_overlay/loading_overlay.dart';
// import 'dart:io';
//
// import '../../../model/chat_room_model.dart';
// import '../../../model/user_model_chat.dart';
// import '../live_chat/login_chat.dart';
// import 'account_page.dart';
//
// class UserProfileDetails extends StatefulWidget {
//   final UserModelChat? targetUser;
//   final ChatRoomModel? chatRoom;
//   final UserModelChat userModel;
//   final User firebaseUser;
//
//   const UserProfileDetails({
//     super.key,
//     this.targetUser,
//     this.chatRoom,
//     required this.userModel,
//     required this.firebaseUser,
//   });
//
//   @override
//   State<UserProfileDetails> createState() => _UserProfileDetailsState();
// }
//
// class _UserProfileDetailsState extends State<UserProfileDetails> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   File? _profileImage;
//   final ImagePicker _picker = ImagePicker();
//
//   @override
//   void initState() {
//     super.initState();
//     nameController.text = widget.userModel.fullname ?? '';
//     emailController.text = widget.userModel.email ?? '';
//   }
//
//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _profileImage = File(pickedFile.path);
//       });
//     }
//   }
//
//   Future<void> _updateProfile() async {
//     try {
//       isLoading = true;
//       setState(() {});
//       String? imageUrl;
//
//       if (_profileImage != null) {
//         // Upload new profile image to Firebase Storage (Assuming Storage instance setup)
//         final storageRef = FirebaseStorage.instance
//             .ref()
//             .child('profile_images/${widget.userModel.uid}');
//         await storageRef.putFile(_profileImage!);
//         imageUrl = await storageRef.getDownloadURL();
//       }
//
//       // Update Firestore user document
//       await FirebaseFirestore.instance
//           .collection('users')
//           .doc(widget.userModel.uid)
//           .update({
//         'fullname': nameController.text,
//         'profilepic': imageUrl ?? widget.userModel.profilepic,
//       });
//
//       setState(() {
//         widget.userModel.fullname = nameController.text;
//         if (imageUrl != null) widget.userModel.profilepic = imageUrl;
//       });
//       isLoading = false;
//       setState(() {});
//       showDialog(
//           context: context,
//           barrierDismissible: false,
//           builder: (context) {
//             return Container(
//               child: AlertDialog(
//                 title: Center(
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Image.asset(
//                         "assets/images/logo_two-removebg-preview.png",
//                         width: 70,
//                         height: 70,
//                       ),
//                       SizedBox(
//                         height: 8,
//                       ),
//                       Text(
//                         'Profile has been updated successfully!',
//                         style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w500,
//                             color: Color(0xff1E1A15)),
//                       ),
//                     ],
//                   ),
//                 ),
//                 actions: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 38),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         TextButton(
//                             onPressed: () {
//                               Navigator.pop(context);
//                             },
//                             child: Text(
//                               'Cancel',
//                               style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xff979797)),
//                             )),
//                         TextButton(
//                             onPressed: () {
//                               Navigator.pop(context);
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => AccountPage(
//                                           userModel: widget.userModel,
//                                           firebaseUser: widget.firebaseUser)));
//                             },
//                             child: Text(
//                               'Next',
//                               style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xffEA4235)),
//                             )),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           });
//
//       // ScaffoldMessenger.of(context).showSnackBar(
//       //   SnackBar(content: Text("Profile updated successfully")),
//       // );
//     } catch (e) {
//       isLoading = false;
//       setState(() {});
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Failed to update profile: $e")),
//       );
//     }
//   }
//
//   // Future<void> _deleteAccount() async {
//   //   try {
//   //     // Delete user data from Firestore
//   //     await FirebaseFirestore.instance
//   //         .collection('users')
//   //         .doc(widget.userModel.uid)
//   //         .delete();
//   //
//   //     // Delete Firebase Auth user
//   //     await widget.firebaseUser.delete();
//   //
//   //     // Redirect to login screen
//   //     Navigator.popUntil(context, (route) => route.isFirst);
//   //     Navigator.pushReplacement(
//   //       context,
//   //       MaterialPageRoute(builder: (context) => LoginChat()),
//   //     );
//   //
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(content: Text("Account deleted successfully")),
//   //     );
//   //   } catch (e) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(content: Text("Failed to delete account: $e")),
//   //     );
//   //   }
//   // }
//
//   Future<void> _deleteAccount() async {
//     await FirebaseAuth.instance.signOut();
//     Navigator.popUntil(context, (route) => route.isFirst);
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => LoginChat()),
//     );
//   }
//
//   bool isLoading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return LoadingOverlay(
//       isLoading: isLoading,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           leading: IconButton(onPressed: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) =>
//             AccountPage(userModel: widget.userModel, firebaseUser: widget.firebaseUser)));
//           }, icon: Icon(Icons.arrow_back,
//           color: Colors.black,)),
//           backgroundColor: Colors.white,
//           title: Padding(
//             padding: const EdgeInsets.only(top: 4.0),
//             child: Text(
//               "Edit Profile",
//               style: TextStyle(
//                   color: Colors.black,
//                   fontSize: 21,
//                   fontWeight: FontWeight.w600),
//             ),
//           ),
//           centerTitle: true,
//         ),
//         body: Container(
//           color: Colors.white,
//           child: Center(
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   GestureDetector(
//                     onTap: _pickImage,
//                     child: Center(
//                       child: CircleAvatar(
//                         radius: 60,
//                         backgroundColor: Colors.grey.shade300,
//                         backgroundImage: _profileImage != null
//                             ? FileImage(_profileImage!)
//                             : NetworkImage(
//                                     widget.userModel.profilepic.toString())
//                                 as ImageProvider,
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     height: 7,
//                   ),
//                   Center(
//                       child: Text(
//                     widget.userModel.fullname.toString(),
//                     style: TextStyle(
//                         fontSize: 21,
//                         color: Colors.black,
//                         fontWeight: FontWeight.w500),
//                   )),
//                   Center(
//                       child: Text(
//                     widget.userModel.email.toString(),
//                     style: TextStyle(
//                         fontSize: 19,
//                         color: Colors.black,
//                         fontWeight: FontWeight.w500),
//                   )),
//                   SizedBox(
//                     height: 15,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                     child: Divider(
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: 25),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 18,
//                     ),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Color(0xffF7F8FA),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: TextField(
//                         controller: nameController,
//                         decoration: InputDecoration(
//                           border: InputBorder.none,
//                           contentPadding: EdgeInsets.symmetric(
//                               horizontal: 12,
//                               vertical: 15),
//                           prefixIcon: Container(
//                             width: 24,
//                             height: 24,
//                             child: Icon(
//                               Icons.person,
//                               color: Colors.black,
//                             ),
//                           ),
//                           hintText: 'Full Name',
//                           hintStyle: TextStyle(
//                             fontWeight: FontWeight.w400,
//                             color: Colors.black,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 15),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 18,
//                     ),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Color(0xffF7F8FA),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: TextField(
//                         readOnly: true,
//                         controller: emailController,
//                         decoration: InputDecoration(
//                           border: InputBorder.none,
//                           contentPadding: EdgeInsets.symmetric(
//                               horizontal: 12, vertical: 15),
//                           prefixIcon: Container(
//                             width: 24,
//                             height: 24,
//                             child: Icon(
//                               Icons.email_rounded,
//                               color: Colors.black,
//                             ),
//                           ),
//                           hintText: 'Email',
//                           hintStyle: TextStyle(
//                             fontWeight: FontWeight.w400,
//                             color: Colors.black,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 15),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 18),
//                     child: SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: _updateProfile,
//                         child: Ink(
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: [Color(0xff0acffe), Color(0xff495aff)],
//                               begin: Alignment.topLeft,
//                               end: Alignment.centerRight,
//                             ),
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: Colors.white, width: 1),
//                           ),
//                           child: Container(
//                             alignment: Alignment.center,
//                             padding: const EdgeInsets.symmetric(vertical: 10),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(Icons.account_circle, color: Colors.white),
//                                 SizedBox(width: 10),
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 2.0),
//                                   child: Text(
//                                     'Save Changes',
//                                     style: TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.w600,
//                                         color: Colors.white),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         style: ElevatedButton.styleFrom(
//                           padding: EdgeInsets.zero,
//                           // maximumSize: Size(double.infinity, 35),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 0,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     height: 15,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 18),
//                     child: SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           showDialog(
//                               context: context,
//                               barrierDismissible: false,
//                               builder: (context) {
//                                 return Container(
//                                   child: AlertDialog(
//                                     title: Center(
//                                       child: Column(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           Image.asset(
//                                             "assets/images/logo_two-removebg-preview.png",
//                                             width: 70,
//                                             height: 70,
//                                           ),
//                                           SizedBox(
//                                             height: 8,
//                                           ),
//                                           Text(
//                                             'Are you sure you want to Delete account?',
//                                             style: TextStyle(
//                                                 fontSize: 18,
//                                                 fontWeight: FontWeight.w500,
//                                                 color: Color(0xff1E1A15)),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     actions: [
//                                       Padding(
//                                         padding: const EdgeInsets.only(top: 38),
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             TextButton(
//                                                 onPressed: () {
//                                                   Navigator.pop(context);
//                                                 },
//                                                 child: Text(
//                                                   'Cancel',
//                                                   style: TextStyle(
//                                                       fontSize: 18,
//                                                       fontWeight:
//                                                           FontWeight.w600,
//                                                       color: Color(0xff979797)),
//                                                 )),
//                                             TextButton(
//                                                 onPressed: () async {
//                                                   await FirebaseAuth.instance
//                                                       .signOut();
//                                                   Navigator.popUntil(context,
//                                                       (route) => route.isFirst);
//                                                   Navigator.pushReplacement(
//                                                     context,
//                                                     MaterialPageRoute(
//                                                         builder: (context) =>
//                                                             LoginChat()),
//                                                   );
//                                                 },
//                                                 child: Text(
//                                                   'LogOut',
//                                                   style: TextStyle(
//                                                       fontSize: 18,
//                                                       fontWeight:
//                                                           FontWeight.w600,
//                                                       color: Color(0xffEA4235)),
//                                                 )),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               });
//                         },
//                         child: Ink(
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: [Color(0xffdf1b1b), Color(0xffd62121)],
//                               begin: Alignment.topLeft,
//                               end: Alignment.centerRight,
//                             ),
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: Colors.white, width: 1),
//                           ),
//                           child: Container(
//                             alignment: Alignment.center,
//                             padding: const EdgeInsets.symmetric(vertical: 10),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(Icons.delete, color: Colors.white),
//                                 SizedBox(width: 10),
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 3.0),
//                                   child: Text(
//                                     'Delete Account',
//                                     style: TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.w600,
//                                         color: Colors.white),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         style: ElevatedButton.styleFrom(
//                           padding: EdgeInsets.zero,
//                           // maximumSize: Size(double.infinity, 35),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 0,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'dart:io';

import '../../../model/chat_room_model.dart';
import '../../../model/user_model_chat.dart';
import '../live_chat/login_chat.dart';
import 'account_page.dart';


class UserProfileDetails extends StatefulWidget {
  final UserModelChat? targetUser;
  final ChatRoomModel? chatRoom;
  final UserModelChat userModel;
  final User firebaseUser;

  const UserProfileDetails({
    super.key,
    this.targetUser,
    this.chatRoom,
    required this.userModel,
    required this.firebaseUser,
  });

  @override
  State<UserProfileDetails> createState() => _UserProfileDetailsState();
}

class _UserProfileDetailsState extends State<UserProfileDetails> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  // File? _profileImage;
  // final ImagePicker _picker = ImagePicker();
  CroppedFile? imageFile;

  @override
  void initState() {
    super.initState();
    nameController.text = widget.userModel.fullname ?? '';
    emailController.text = widget.userModel.email ?? '';
  }

  // Future<void> _pickImage() async {
  //   final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
  //   if (pickedFile != null) {
  //     setState(() {
  //       _profileImage = File(pickedFile.path);
  //     });
  //   }
  // }


  void selectImage(ImageSource source) async {
    XFile? pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      cropImage(pickedFile);
    }
  }

  void cropImage(XFile file) async {
    CroppedFile? croppedImage = await ImageCropper().cropImage(
      sourcePath: file.path,
      aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
      compressQuality: 20,
    );
    if (croppedImage != null) {
      setState(() {
        imageFile = croppedImage;
      });
    }
  }


  void showPhotoOptions() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text("Update Profile Picture"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  selectImage(ImageSource.gallery);
                },
                leading: Icon(Icons.photo),
                title: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text("Select from Gallery"),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  selectImage(ImageSource.camera);
                },
                leading: Icon(Icons.camera_alt),
                title: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text("Take a Photo"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }




  Future<void> _updateProfile() async {
    try {
      isLoading = true;
      setState(() {});

      String? imageUrl = widget.userModel.profilepic; // Default to current profile picture URL

      // Upload new image if selected
      if (imageFile != null) {
        File file = File(imageFile!.path);
        final storageRef = FirebaseStorage.instance
            .ref()
            .child('profile_images/${widget.userModel.uid}');
        await storageRef.putFile(file);
        imageUrl = await storageRef.getDownloadURL();
      }

      // Update Firestore with new data
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userModel.uid)
          .update({
        'fullname': nameController.text,
        'profilepic': imageUrl,
      });

      // Update local user model data
      setState(() {
        widget.userModel.fullname = nameController.text;
        widget.userModel.profilepic = imageUrl;
      });

      isLoading = false;
      setState(() {});
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            return Container(
              child: AlertDialog(
                backgroundColor: Colors.white,
                title: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "assets/images/logo_two-removebg-preview.png",
                        width: 70,
                        height: 70,
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Text(
                        'Profile has been updated successfully!',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff1E1A15)),
                      ),
                    ],
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(top: 38),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff979797)),
                            )),
                        TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          AccountPage(userModel: widget.userModel,
                                          firebaseUser: widget.firebaseUser,)
                                    // AccountPage(
                                    // userModel: widget.userModel,
                                    // firebaseUser: widget.firebaseUser)

                                  ));
                            },
                            child: Text(
                              'Next',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xffEA4235)),
                            )),
                      ],
                    ),
                  ),
                ],
              ),
            );
          });
    } catch (e) {
      isLoading = false;
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to update profile: $e")),
      );
    }
  }


  // Future<void> _deleteAccount() async {
  //   try {
  //     // Delete user data from Firestore
  //     await FirebaseFirestore.instance
  //         .collection('users')
  //         .doc(widget.userModel.uid)
  //         .delete();
  //
  //     // Delete Firebase Auth user
  //     await widget.firebaseUser.delete();
  //
  //     // Redirect to login screen
  //     Navigator.popUntil(context, (route) => route.isFirst);
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (context) => LoginChat()),
  //     );
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Account deleted successfully")),
  //     );
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Failed to delete account: $e")),
  //     );
  //   }
  // }

  Future<void> _deleteAccount() async {
    await FirebaseAuth.instance.signOut();
    Navigator.popUntil(context, (route) => route.isFirst);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginChat()),
    );
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) =>
                AccountPage(userModel: widget.userModel, firebaseUser: widget.firebaseUser)));
          }, icon: Icon(Icons.arrow_back,
            color: Colors.black,)),
          backgroundColor: Colors.white,
          title: Padding(
            padding: const EdgeInsets.only(top: 4.8),
            child: Text(
              "Edit Profile",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 21,
                  fontWeight: FontWeight.w600),
            ),
          ),
          centerTitle: true,
        ),
        body: Container(
          color: Colors.white,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    // onTap: _pickImage,
                    onTap: () {
                      showPhotoOptions();
                    },
                    child: Center(
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.grey.shade300,
                        backgroundImage: imageFile != null
                            ? FileImage(File(imageFile!.path))
                            : NetworkImage(
                            widget.userModel.profilepic.toString())
                        as ImageProvider,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 7,
                  ),
                  Center(
                      child: Text(
                        widget.userModel.fullname.toString(),
                        style: TextStyle(
                            fontSize: 21,
                            color: Colors.black,
                            fontWeight: FontWeight.w500),
                      )),
                  Center(
                      child: Text(
                        widget.userModel.email.toString(),
                        style: TextStyle(
                            fontSize: 19,
                            color: Colors.black,
                            fontWeight: FontWeight.w500),
                      )),
                  SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Divider(
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xffF7F8FA),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 15),
                          prefixIcon: Container(
                            width: 24,
                            height: 24,
                            child: Icon(
                              Icons.person,
                              color: Colors.black,
                            ),
                          ),
                          hintText: 'Full Name',
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xffF7F8FA),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        readOnly: true,
                        controller: emailController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 15),
                          prefixIcon: Container(
                            width: 24,
                            height: 24,
                            child: Icon(
                              Icons.email_rounded,
                              color: Colors.black,
                            ),
                          ),
                          hintText: 'Email',
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _updateProfile,
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xff0acffe), Color(0xff495aff)],
                              begin: Alignment.topLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white, width: 1),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.account_circle, color: Colors.white),
                                SizedBox(width: 10),
                                Padding(
                                  padding: const EdgeInsets.only(top: 2.0),
                                  child: Text(
                                    'Save Changes',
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
                          // maximumSize: Size(double.infinity, 35),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) {
                                return Container(
                                  child: AlertDialog(
                                    backgroundColor: Colors.white,
                                    title: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Image.asset(
                                            "assets/images/logo_two-removebg-preview.png",
                                            width: 70,
                                            height: 70,
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          Text(
                                            'Are you sure you want to Delete account?',
                                            style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xff1E1A15)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    actions: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 38),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            TextButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Text(
                                                  'Cancel',
                                                  style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      color: Color(0xff979797)),
                                                )),
                                            TextButton(
                                                onPressed: () async {
                                                  await FirebaseAuth.instance
                                                      .signOut();
                                                  Navigator.popUntil(context,
                                                          (route) => route.isFirst);
                                                  Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            LoginChat()),
                                                  );
                                                },
                                                child: Text(
                                                  'LogOut',
                                                  style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      color: Color(0xffEA4235)),
                                                )),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              });
                        },
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xffdf1b1b), Color(0xffd62121)],
                              begin: Alignment.topLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white, width: 1),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.delete, color: Colors.white),
                                SizedBox(width: 10),
                                Padding(
                                  padding: const EdgeInsets.only(top: 3.0),
                                  child: Text(
                                    'Delete Account',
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
                          // maximumSize: Size(double.infinity, 35),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

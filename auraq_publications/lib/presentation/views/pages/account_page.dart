import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:get/get.dart';
import '../../../model/chat_room_model.dart';
import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import '../faqs/faqs.dart';
import '../live_chat/home_page.dart';
import '../live_chat/login_chat.dart';
import 'package:share_plus/share_plus.dart';

class AccountPage extends StatefulWidget{
  final UserModelChat? targetUser;
  final ChatRoomModel? chatRoom;
  final UserModelChat userModel;
  final User firebaseUser;

  const AccountPage({super.key, this.targetUser,
    this.chatRoom,required this.userModel,
   required this.firebaseUser});
  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) =>
          HomePageChat(userModel: widget.userModel,
          firebaseUser: widget.firebaseUser,)));
        }, icon: Icon(Icons.arrow_back)),
        backgroundColor: Colors.white,
        title:Padding(
          padding: const EdgeInsets.only(top: 4.8),
          child: Text("Account", style: TextStyle(
              color: Colors.black, fontSize: 21, fontWeight: FontWeight.w600),),
        ),
        centerTitle: true,
      ),
      body: SizedBox.expand(
        child: Container(
                color: Colors.white,
                // padding: EdgeInsets.all(20),
                child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 15,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blue,
                    backgroundImage: NetworkImage(
                        widget.userModel.profilepic
                            .toString()),
                  ),
                  SizedBox(width: 10,),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(widget.userModel.fullname.toString(), style: TextStyle(
                        fontSize: 19,
                          fontWeight: FontWeight.w600),),
                      Text(widget.userModel.email.toString(),
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600),),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Divider(color: Colors.black,),
            ),
            SizedBox(height: 20,),
            ListTile(
              onTap: () {
                // Navigator.push(context, MaterialPageRoute(builder: (context) =>
                //     UserProfileDetails(userModel: widget.userModel,
                //       firebaseUser: widget.firebaseUser,) ));
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NavigationScreen(selectedIndex: 4, userModel: widget.userModel, firebaseUser:
                    widget.firebaseUser,),
                  ),
                      (route) => false,
                );
              },
              leading: Container(

                width: 55,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(Icons.account_circle, color: Colors.white,)),
              ),
              title: Text("Profile Details", style: TextStyle(color: Colors.black),),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.black, size: 14,),
            ),
            SizedBox(height: 20,),
            ListTile(
              leading: Container(
                width: 55,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(Icons.star_border, color: Colors.white,)),
              ),
              title: Text("Subscription", style: TextStyle(color: Colors.black),),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.black, size: 14,),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Divider(color: Colors.black,),
            ),
            SizedBox(height: 20,),

            ListTile(
              onTap: () {
                // Navigator.push(context, MaterialPageRoute(builder: (context) =>
                // FAQScreen()));
              },
              leading: Container(
                width: 55,
                height: 72,
                // width: 60,
                // height: 80,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(Icons.question_mark, color: Colors.white,)),
              ),
              title: Text("Help", style: TextStyle(color: Colors.black),),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.black, size: 14,),
            ),
            SizedBox(height: 20,),

            ListTile(
              onTap: () async{
                await _shareApkFile();
              },
              leading: Container(

                width: 55,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(Icons.share, color: Colors.white,)),
              ),
              title: Text("Share App", style: TextStyle(color: Colors.black),),

            ),
            SizedBox(height: 20,),
            ListTile(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) =>
                    FAQScreen()));
              },
              leading: Container(
                width: 55,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(Icons.info_outline, color: Colors.white,)),
              ),
              title: Text("FAQs", style: TextStyle(color: Colors.black),),

            ),
            // ListTile(
            //   onTap: (){
            //     showDialog(
            //
            //       context: context,
            //       builder: (context) {
            //         return AlertDialog(
            //           backgroundColor: Colors.white,
            //           title: Text("Select app theme"),
            //           content: Column(
            //             mainAxisSize: MainAxisSize.min,
            //             children: [
            //               ListTile(
            //                 onTap: () {
            //                   Get.changeTheme(ThemeData.light());
            //                   Navigator.pop(context);
            //                 },
            //                 leading: Icon(Icons.light_mode_outlined),
            //                 title: Padding(
            //                   padding: const EdgeInsets.only(top: 2),
            //                   child: Text("Light Theme"),
            //                 ),
            //               ),
            //               ListTile(
            //
            //                 onTap: () {
            //                   Get.changeTheme(ThemeData.dark());
            //                  Navigator.pop(context);
            //                 },
            //                 leading: Icon(Icons.dark_mode_outlined),
            //                 title: Padding(
            //                   padding: const EdgeInsets.only(top: 2),
            //                   child: Text("Dark Theme"),
            //                 ),
            //               ),
            //             ],
            //           ),
            //         );
            //       },
            //     );
            //   },
            //   leading: Container(
            //     width: 55,
            //     height: 72,
            //     decoration: BoxDecoration(
            //       color: Colors.blue,
            //       borderRadius: BorderRadius.circular(10),
            //     ),
            //     child: Center(child: Icon(Icons.dark_mode_outlined, color: Colors.white,)),
            //   ),
            //   title: Text("Dark Mode", style: TextStyle(color: Colors.black),),
            //
            // ),
            SizedBox(height: 20,),

            ListTile(
              leading: Container(
                width: 55,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(Icons.report_problem_outlined, color: Colors.white,)),
              ),
              title: Text("Report an issue", style: TextStyle(color: Colors.black),),

            ),
            SizedBox(height: 20,),

            ListTile(
              onTap: () {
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
                                Image.asset("assets/images/logo_two-removebg-preview.png",
                                  width: 70,
                                  height: 70,),
                                SizedBox(height: 8,),
                                Text(
                                  'Are you sure you want to LogOut from all devices?',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                      FontWeight.w500,
                                      color: Color(0xff1E1A15)),
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            Padding(
                              padding:
                              const EdgeInsets.only(
                                  top: 38),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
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
                                            FontWeight
                                                .w600,
                                            color: Color(
                                                0xff979797)),
                                      )),
                                  TextButton(
                                      onPressed: () async {
                                        await FirebaseAuth.instance.signOut();
                                        Navigator.popUntil(context, (route) => route.isFirst);
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(builder: (context) => LoginChat()),
                                        );
                                      },
                                      child: Text(
                                        'LogOut',
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight:
                                            FontWeight
                                                .w600,
                                            color: Color(
                                                0xffEA4235)),
                                      )),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    });



              },
              leading: Container(
                width: 55,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(Icons.exit_to_app, color: Colors.white,)),
              ),
              title: Text("Logout", style: TextStyle(color: Colors.black),),

            ),
            SizedBox(height: 20,),
          ],
        ),
                ),
              ),
      ),
    );
  }

  Future<void> _shareApkFile() async {
    try {
      // Replace with the actual path to your APK file
      String apkFilePath = 'D:/Flutter Course/auraq_admin/build/app/outputs/flutter-apk/app-release.apk';
      final file = File(apkFilePath);

      if (await file.exists()) {
        final xFile = XFile(apkFilePath);
        await Share.shareXFiles([xFile], text: "Check out this app!");
      } else {
        print("APK file not found at $apkFilePath");
      }

    } catch (e) {
      print("Error sharing APK file: $e");
    }
  }
}
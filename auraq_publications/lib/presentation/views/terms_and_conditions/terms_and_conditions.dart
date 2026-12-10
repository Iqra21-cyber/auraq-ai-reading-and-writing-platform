
import 'package:flutter/material.dart';

import '../../../model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../bottom_navigation_bar/bottom_navigation_bar.dart';


class TermsScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const TermsScreen({super.key, required this.userModel, required this.firebaseUser});
  @override
  _TermsScreenState createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> with SingleTickerProviderStateMixin {
  bool isAgreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 40),

                Center(
                  child: Column(
                    children: [

                      Text(
                        "📜 Terms & Conditions",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Read carefully before using the app!",
                        style: TextStyle(color: Colors.black87),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      // color: Colors.black12,
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ListView(
                      children: [
                        termsTile("1. 📌 Overview", "Auraq Publications is a platform for creative storytelling."),
                        termsTile("2. ❌ Prohibited Content", "Includes illegal, harmful, or misleading content."),
                        termsTile("3. 🚫 Violations", "Actions taken for violations include warnings and bans."),
                        termsTile("4. 📩 Reporting", "Users can report content that breaks the rules."),
                        termsTile("5. ⚖️ Ownership", "Creators retain ownership but grant licensing."),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),
                // Checkbox & Agree Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    children: [
                      Checkbox(
                        value: isAgreed,
                        onChanged: (value) {
                          setState(() {
                            isAgreed = value!;
                          });
                        },
                        activeColor: Colors.green,
                        checkColor: Colors.white, 
                        fillColor: MaterialStateProperty.resolveWith((states) {
                          if (states.contains(MaterialState.selected)) {
                            return Colors.green;
                          }
                          return Colors.white;
                        }),
                      ),
                      Expanded(
                        child: Text(
                          "I have read and accept the terms & conditions.",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
                  SizedBox(height: 5),

                GestureDetector(
                  onTap: isAgreed
                      ? () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          backgroundColor: Colors.white,
                          title: Text("Terms Accepted"),
                          content: Text("You have accepted the terms and conditions."),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context); // Close the alert box
                              },
                              child: Text("Skip"),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context); // Close the alert box
                               Navigator.push(context, MaterialPageRoute(builder: (context) =>
                               NavigationScreen(userModel: widget.userModel,
                                   firebaseUser: widget.firebaseUser)));
                              },
                              child: Text("Next"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                      : null, // If not agreed, do nothing
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: isAgreed ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        "Accept & Continue",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget termsTile(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          // color: Colors.black12,
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            SizedBox(height: 5),
            Text(
              desc,
              style: TextStyle(color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}

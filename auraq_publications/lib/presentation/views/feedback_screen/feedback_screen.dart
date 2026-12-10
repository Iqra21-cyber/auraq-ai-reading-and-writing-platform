import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../feedback_list_screen/feedback_list_screen.dart';


class FeedbackScreen extends StatefulWidget {
  final String bookName;
  final String bookImg;
  FeedbackScreen({required this.bookName, required this.bookImg});

  @override
  _FeedbackScreenState createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  int _selectedStars = 0;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _feedbackController = TextEditingController();

  final Map<int, String> ratingText = {
    0: "0/5",
    1: "1/5 - Poor",
    2: "2/5 - Fair",
    3: "3/5 - Good",
    4: "4/5 - Very Good",
    5: "5/5 - Excellent",
  };

  // Future<void> _saveFeedback() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   List<String> feedbackList = prefs.getStringList('feedbacks') ?? [];
  //
  //   Map<String, dynamic> newFeedback = {
  //     "bookName": widget.bookName,
  //     "bookImg": widget.bookImg,
  //     "userName": _nameController.text,
  //     "rating": _selectedStars,
  //     "comment": _feedbackController.text,
  //   };
  //
  //   feedbackList.add(jsonEncode(newFeedback));
  //   await prefs.setStringList('feedbacks', feedbackList);
  //
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(content: Text("Feedback Submitted Successfully!")),
  //   );
  //
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(builder: (context) => FeedbackListScreen(
  //       img: widget.bookImg,
  //     )),
  //   );
  // }
  Future<void> _saveFeedback() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> feedbackList = prefs.getStringList('feedbacks') ?? [];

    Map<String, dynamic> newFeedback = {
      "bookName": widget.bookName ?? "Unknown Book",
      "bookImg": widget.bookImg ?? "assets/images/logo_two-removebg-preview.png",
      "userName": _nameController.text.trim().isEmpty ? "Anonymous" : _nameController.text.trim(),
      "rating": _selectedStars ?? 0,  // Default to 0 if no rating is selected
      "comment": _feedbackController.text.trim().isEmpty ? "No comments" : _feedbackController.text.trim(),
    };

    feedbackList.add(jsonEncode(newFeedback));
    await prefs.setStringList('feedbacks', feedbackList);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Feedback Submitted Successfully!")),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => FeedbackListScreen(img: widget.bookImg ?? "assets/images/logo_two-removebg-preview.png"),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        title:
        Text(
          "Share Your Feedback",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      backgroundColor:  Colors.teal.shade50,
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                    height: 240,
                    decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(

                        image: AssetImage(widget.bookImg),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Book Name",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
                ),
                SizedBox(height: 8),
                Center(
                  child: TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                      // labelText: "Book Name",
                      border: OutlineInputBorder(),
                      filled: true,
                      hintStyle: TextStyle(color: Colors.black),
                      hintText: widget.bookName,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Enter your name",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
                ),
                SizedBox(height: 8),
                Center(
                  child: TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                      // labelText: "Enter your name",
                      hintStyle: TextStyle(color: Colors.grey),
                      hintText: "Enter your name",
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Your feedback helps us improve",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
                ),
                SizedBox(height: 8),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        onPressed: () {
                          setState(() {
                            _selectedStars = index + 1;
                          });
                        },
                        icon: Icon(
                          Icons.star,
                          size: 35,
                          color: _selectedStars > index ? Colors.amber : Colors.grey,
                        ),
                      );
                    }),
                  ),
                ),
                Center(
                  child: Text(
                    ratingText[_selectedStars] ?? "0/5",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Leave your comments (optional)",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
                ),
                SizedBox(height: 8),
                Center(
                  child: TextField(
                    controller: _feedbackController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                      // labelText: "Leave your comments (optional)",
                      hintText: "Enter your message",
                      hintStyle: TextStyle(color: Colors.grey, ),
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: _saveFeedback,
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
                              Icons.feed_outlined,
                              color: Colors.white,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              'Send Feedback',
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
                SizedBox(height: 8),
                GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Center(
                    child: Text(
                      "No, Thank You!",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
                    ),
                  ),
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}

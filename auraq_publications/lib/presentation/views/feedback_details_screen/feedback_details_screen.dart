import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FeedbackDetailScreen extends StatelessWidget {
  final Map<String, dynamic> feedback;

  FeedbackDetailScreen({required this.feedback});

  @override
  Widget build(BuildContext context) {
    // Get current date & time in formatted string
    String formattedDate = feedback['date'] ??
        DateFormat('dd MMM yyyy').format(DateTime.now());

    return Scaffold(
      backgroundColor:  Colors.teal.shade50,
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        title: Text(feedback['bookName'], style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 5,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(4.0),
          child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 6,
            shadowColor: Colors.blueGrey.withOpacity(0.5),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: 5,),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      feedback['bookImg'] ?? 'assets/images/default_book.png',
                      width: double.infinity,
                      height: 240,
                      fit: BoxFit.fill,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                    child: Divider(
                      color: Colors.teal,
                      height: 1,
                    ),
                  ),

                  SizedBox(height: 10),
              Center(
                child: Text(
                  "📖 Feedback Details",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ),
                  SizedBox(height: 6,),
                  _buildDetailRow("📚 Book Name:", feedback['bookName']),
                  SizedBox(height: 6,),
                  // User Name
                  _buildDetailRow("👤 User Name:", feedback['userName']),
                  SizedBox(height: 6,),
                  // Date & Time
                  _buildDetailRow("📅 Submitted On:", formattedDate),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                      child: Divider(
                        color: Colors.teal,
                        height: 1,
                      ),
                    ),
                  Text(
                    "⭐ Rating:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: List.generate(5, (index) {
                          return Icon(
                            Icons.star,
                            size: 30,
                            color: index < feedback['rating'] ? Colors.amber : Colors.grey.shade400,
                          );
                        }),
                      ),
                      Text("${feedback['rating']}/5",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  SizedBox(height: 15),

                  // Comment
                  Text(
                    "💬 Comment:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.teal.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.teal, width: 1),
                    ),
                    child: Text(
                      feedback['comment'],
                      style: TextStyle(fontSize: 16),
                    ),
                  ),

                  SizedBox(height: 25),

                  // Back Button
                  // Center(
                  //   child: ElevatedButton.icon(
                  //     onPressed: () {
                  //       Navigator.pop(context);
                  //     },
                  //     icon: Icon(Icons.arrow_back, color: Colors.white),
                  //     label: Text(
                  //       "Back",
                  //       style: TextStyle(fontSize: 18, color: Colors.white),
                  //     ),
                  //     style: ElevatedButton.styleFrom(
                  //       elevation: 0,
                  //       backgroundColor: Colors.teal,
                  //       padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Method for Detail Row
  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 18, color: Colors.black),
          children: [
            TextSpan(
              text: title + " ",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            TextSpan(text: value, style: TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../edit_screen_list/edit_feedback_screen.dart';
import '../feedback_details_screen/feedback_details_screen.dart';

class FeedbackListScreen extends StatefulWidget {
  final String img;
  const FeedbackListScreen({super.key, required this.img});

  @override
  _FeedbackListScreenState createState() => _FeedbackListScreenState();
}

class _FeedbackListScreenState extends State<FeedbackListScreen> {
  List<Map<String, dynamic>> feedbacks = [];
  List<Map<String, dynamic>> filteredFeedbacks = [];
  TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadFeedbacks();
    _searchController.addListener(_filterFeedbacks);
  }

  Future<void> _loadFeedbacks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> storedFeedbacks = prefs.getStringList('feedbacks') ?? [];

    setState(() {
      feedbacks = storedFeedbacks
          .map((feedback) => jsonDecode(feedback) as Map<String, dynamic>)
          .toList();
      filteredFeedbacks = feedbacks;
    });
  }

  void _filterFeedbacks() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      filteredFeedbacks = feedbacks
          .where((feedback) =>
          feedback['bookName'].toLowerCase().contains(query))
          .toList();
    });
  }

  Future<void> _deleteFeedback(int index) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> storedFeedbacks = prefs.getStringList('feedbacks') ?? [];
    storedFeedbacks.removeAt(index);
    await prefs.setStringList('feedbacks', storedFeedbacks);

    setState(() {
      feedbacks.removeAt(index);
      _filterFeedbacks();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Feedback Deleted Successfully!")),
    );
  }

  void _editFeedback(int index) async {
    final updatedFeedback = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditFeedbackScreen(
          feedback: filteredFeedbacks[index],
          img: widget.img,
        ),
      ),
    );

    if (updatedFeedback != null) {
      final prefs = await SharedPreferences.getInstance();
      int originalIndex = feedbacks.indexOf(filteredFeedbacks[index]);
      List<String> storedFeedbacks = prefs.getStringList('feedbacks') ?? [];
      storedFeedbacks[originalIndex] = jsonEncode(updatedFeedback);
      await prefs.setStringList('feedbacks', storedFeedbacks);

      setState(() {
        feedbacks[originalIndex] = updatedFeedback;
        _filterFeedbacks();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Feedback Updated Successfully!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: Text(
          "User Feedbacks",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.teal),
                hintText: "Search by book title...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Feedback List
          Expanded(
            child: filteredFeedbacks.isEmpty
                ? Center(child: Text("No feedback found!"))
                : ListView.builder(
              itemCount: filteredFeedbacks.length,
              itemBuilder: (context, index) {
                final feedback = filteredFeedbacks[index];
                return Card(
                  color: Colors.white,
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage(
                              feedback['bookImg'] ??
                                  'assets/images/logo_two-removebg-preview.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    title: Text(
                      "Name: ${feedback['userName']}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Book: ${feedback['bookName']}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          "Rated: ${feedback['rating']}/5",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              FeedbackDetailScreen(feedback: feedback),
                        ),
                      );
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _editFeedback(index),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),

                          onPressed: () => _deleteFeedback(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

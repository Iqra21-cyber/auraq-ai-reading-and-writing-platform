import 'package:flutter/material.dart';

class EditFeedbackScreen extends StatefulWidget {
  final String img;
  final Map<String, dynamic> feedback;

  EditFeedbackScreen({required this.feedback, required this.img});

  @override
  _EditFeedbackScreenState createState() => _EditFeedbackScreenState();
}

class _EditFeedbackScreenState extends State<EditFeedbackScreen> {
  late TextEditingController _nameController;
  late TextEditingController _feedbackController;
  int _selectedStars = 0;

  final Map<int, String> ratingText = {
    0: "0/5",
    1: "1/5 - Poor",
    2: "2/5 - Fair",
    3: "3/5 - Good",
    4: "4/5 - Very Good",
    5: "5/5 - Excellent",
  };

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.feedback['userName']);
    _feedbackController = TextEditingController(text: widget.feedback['comment']);
    _selectedStars = widget.feedback['rating'];
  }

  void _updateFeedback() {
    Navigator.pop(context, {
      "bookName": widget.feedback['bookName'],
      "bookImg": widget.feedback['bookImg'] ?? "assets/images/logo_two-removebg-preview.png",
      "userName": _nameController.text,
      "rating": _selectedStars,
      "comment": _feedbackController.text,
    });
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
          "Edit Feedback",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      backgroundColor:  Colors.teal.shade50,


      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 240,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(

                        image: AssetImage(widget.img),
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
                      // labelText: widget.feedback['bookName'],
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      hintText: widget.feedback['bookName'],
                      hintStyle: TextStyle(color: Colors.black),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Your name",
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
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Your feedback",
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
                  "Edit your comments",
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
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 20),

                Center(
                  child: ElevatedButton(
                    onPressed: _updateFeedback,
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
                              'Save Changes',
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

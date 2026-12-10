
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';



class ChatScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const ChatScreen({super.key, required this.userModel, required this.firebaseUser});


  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController _userInput = TextEditingController();

  static const apiKey = "AIzaSyAFJK3sN3aDEbZ--tfhJ3H-iReNp7VkAy0";

  final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: apiKey);

  // Gemini 1.5 Flash: This model offers a generous free tier,
  // allowing up to 1,500 requests per day and 1 million tokens per minute.

  // Gemini 2.5 Pro Experimental: This experimental model is currently accessible
  // for free via the API and supports advanced reasoning tasks.
  // final model = GenerativeModel(model: 'gemini-1.5-pro-latest', apiKey: apiKey);

  final List<Message> _messages = [];
  bool _isLoading = false;

  Future<void> sendMessage() async {
    final message = _userInput.text;
    _userInput.clear();
    setState(() {
      _messages.add(Message(

          profileImageUrl: widget.userModel.profilepic,
          isUser: true, message: message, date: DateTime.now()));
      _isLoading = true;
    });

    try {
      final content = [Content.text(message)];
      final response = await model.generateContent(content);

      if (response.text == null || response.text!.isEmpty) {
        throw Exception("Empty response from AI.");
      }

      setState(() {
        _messages.add(Message(isUser: false, message: response.text!, date: DateTime.now()));
        _isLoading = false;
      });
    } catch (e) {
      print("Error: $e");
      setState(() {
        _messages.add(Message(isUser: false, message: "Error: ${e.toString()}", date: DateTime.now()));
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(top: 4.8),
          child: Text(
            "AI Chatbot",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        backgroundColor: Color(0xff10A37F),
        centerTitle: true,
        leading: IconButton(
          iconSize: 26,
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _messages.length + (_isLoading ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _messages.length) {
                    return LoadingIndicator(); // Show loading animation
                  }
                  final message = _messages[index];
                  return Messages(
                    isUser: message.isUser,
                    message: message.message,
                    date: message.date,
                    profileImageUrl: message.profileImageUrl, // ✅ Now passed correctly
                  );

                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 15, bottom: 4),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: _userInput,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 10),
                            prefixIcon: Image.asset("assets/images/metaicon.png", width: 20, height: 20,),
                            hintText: 'Message AI Chatbot',
                            hintStyle: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  Padding(
                    padding: const EdgeInsets.only(top: 17, bottom: 4),
                    child: IconButton(
                      padding: EdgeInsets.all(11),
                      iconSize: 23,
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(Color(0xff10A37F)),
                        foregroundColor: MaterialStateProperty.all(Colors.white),
                        shape: MaterialStateProperty.all(CircleBorder()),
                      ),
                      onPressed: () {
                        sendMessage();
                      },
                      icon: Icon(Icons.send),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Message {
  final bool isUser;
  final String message;
  final DateTime date;
  final String? profileImageUrl;

  Message({required this.isUser, required this.message, required this.date,this.profileImageUrl,});
}
class Messages extends StatelessWidget {
  final bool isUser;
  final String message;
  final DateTime date;
  final String? profileImageUrl;

  const Messages({
    super.key,
    required this.isUser,
    required this.message,
    required this.date,
    this.profileImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    String formattedTime = DateFormat('hh:mm a').format(date);

    TextSpan parseMessage(String text) {
      final List<InlineSpan> spans = [];
      final RegExp boldRegex = RegExp(r'\*(.*?)\*');
      int startIndex = 0;

      for (final match in boldRegex.allMatches(text)) {
        if (match.start > startIndex) {
          spans.add(TextSpan(
            text: text.substring(startIndex, match.start),
            style: TextStyle(
              fontSize: 16,
              color: isUser ? Colors.white : Colors.black,
            ),
          ));
        }

        spans.add(TextSpan(
          text: match.group(1),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isUser ? Colors.white : Colors.black,
          ),
        ));

        startIndex = match.end;
      }

      if (startIndex < text.length) {
        spans.add(TextSpan(
          text: text.substring(startIndex),
          style: TextStyle(
            fontSize: 16,
            color: isUser ? Colors.white : Colors.black,
          ),
        ));
      }

      return TextSpan(children: spans);
    }

    final messageBubble = Container(
      constraints: BoxConstraints(
        maxWidth: isUser ? MediaQuery.of(context).size.width * 0.7 : double.infinity,
      ),
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isUser ? const Color(0xff10A37F) : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onLongPress: () {
              Clipboard.setData(ClipboardData(text: message));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Copied to clipboard"),
                  duration: Duration(seconds: 1),
                ),
              );
            },
            child: SelectableText.rich(
              parseMessage(message),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              formattedTime,
              style: TextStyle(
                fontSize: 10,
                color: isUser ? Colors.white : Colors.black,
              ),
            ),
          )
        ],
      ),
    );

    if (isUser && profileImageUrl != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(profileImageUrl!),
              ),
            ),
            const SizedBox(width: 7), // 👈 7px spacing between image & message
            messageBubble, // 👈 Natural width bubble
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: messageBubble, // 👈 Full width for AI
      ),
    );
  }
}



class LoadingIndicator extends StatefulWidget {
  @override
  _LoadingIndicatorState createState() => _LoadingIndicatorState();
}

class _LoadingIndicatorState extends State<LoadingIndicator> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    )..repeat(reverse: true);
    _animation = Tween(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAnimatedDot(Color(0xff10A37F), 0),
              SizedBox(width: 0.5),
              _buildAnimatedDot(Colors.teal.shade200, 1),
              SizedBox(width: 0.5),
              _buildAnimatedDot(Color(0xff10A37F), 2),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAnimatedDot(Color color, int index) {
    return Transform.translate(
      offset: Offset(0, -10 * (_animation.value - 0.5).abs() * 2), // Moves dots up and down
      child: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: Color.lerp(color, Colors.white, _animation.value), // Changes color
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}



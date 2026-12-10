// import 'dart:io';
//
// import 'package:auraq_bulk_calculator/presentation/views/intro_screen/intro_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
//
// void main() {
//   runApp(const ChatScreenImg());
// }
//
// class ChatScreenImg extends StatelessWidget {
//   const ChatScreenImg({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Chat GPT',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const ChatScreenUp(),
//     );
//   }
// }
//
// class ChatScreenUp extends StatefulWidget {
//   const ChatScreenUp({super.key});
//
//   @override
//   State<ChatScreenUp> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreenUp> {
//   final TextEditingController _userInput = TextEditingController();
//   final ImagePicker _picker = ImagePicker();
//   final List<Message> _messages = [];
//   bool _isLoading = false;
//
//   Future<void> sendMessage() async {
//     final message = _userInput.text;
//
//     if (message.isEmpty) return;
//
//     setState(() {
//       _messages.add(Message(isUser: true, message: message, date: DateTime.now()));
//       _isLoading = true; // Start loading animation
//     });
//
//     // Simulate a response from AI (replace with actual AI call)
//     await Future.delayed(Duration(seconds: 1));
//     final response = "This is a simulated AI response for: $message";
//
//     setState(() {
//       _messages.add(Message(isUser: false, message: response, date: DateTime.now()));
//       _isLoading = false; // Stop loading animation
//     });
//     _userInput.clear(); // Clear input after sending message
//   }
//
//   Future<void> uploadImage() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//     if (image == null) return;
//
//     setState(() {
//       _messages.add(Message(isUser: true, imagePath: image.path, date: DateTime.now()));
//     });
//
//     // Simulate image analysis response
//     await Future.delayed(Duration(seconds: 1));
//     final response = "Image analyzed: ${image.name}";
//
//     setState(() {
//       _messages.add(Message(isUser: false, message: response, date: DateTime.now()));
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         title: Text(
//           "AI ChatBoard",
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         backgroundColor: Colors.green,
//         centerTitle: true,
//         leading: IconButton(onPressed: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context) => IntroScreen()));
//         },
//              icon: Icon(Icons.arrow_back,
//         size: 27,
//         color: Colors.white,)),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               itemCount: _messages.length + (_isLoading ? 1 : 0),
//               itemBuilder: (context, index) {
//                 if (index == _messages.length && _isLoading) {
//                   return LoadingIndicator(); // Show loading animation
//                 }
//
//                 final message = _messages[index];
//                 return message.imagePath != null
//                     ? ImageMessage(imagePath: message.imagePath!, date: message.date)
//                     : Messages(
//                   isUser: message.isUser,
//                   message: message.message!,
//                   date: DateFormat('HH:mm').format(message.date),
//                 );
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   flex: 15,
//                   child: Padding(
//                     padding: const EdgeInsets.only(top: 15, bottom: 4),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: TextField(
//                         controller: _userInput,
//                         decoration: InputDecoration(
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(20),
//                             borderSide: BorderSide.none,
//                           ),
//                           filled: true,
//                           fillColor: Colors.white,
//                           contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 10),
//                           hintText: 'Message AI ChatBoard',
//                           prefixIcon: Image.asset("assets/images/metaicon.png", width: 20, height: 20,),
//                           hintStyle: TextStyle(color: Colors.grey),
//                           suffixIcon: IconButton(
//                             icon: Icon(Icons.image, ),
//                             onPressed: uploadImage,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 SizedBox(width: 5,),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 17, bottom: 4),
//                   child: IconButton(
//                     padding: EdgeInsets.all(11),
//                     iconSize: 23,
//                     style: ButtonStyle(
//                       backgroundColor: MaterialStateProperty.all(Colors.green),
//                       foregroundColor: MaterialStateProperty.all(Colors.white),
//                       shape: MaterialStateProperty.all(CircleBorder()),
//                     ),
//                     onPressed: () {
//                       sendMessage();
//                     },
//                     icon: Icon(Icons.send),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class Message {
//   final bool isUser;
//   final String? message;
//   final String? imagePath;
//   final DateTime date;
//
//   Message({
//     required this.isUser,
//     this.message,
//     this.imagePath,
//     required this.date,
//   });
// }
//
// class Messages extends StatelessWidget {
//   final bool isUser;
//   final String message;
//   final String date;
//
//   const Messages({
//     super.key,
//     required this.isUser,
//     required this.message,
//     required this.date,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(15),
//       margin: EdgeInsets.symmetric(vertical: 15).copyWith(
//         left: isUser ? 100 : 10,
//         right: isUser ? 10 : 100,
//       ),
//       decoration: BoxDecoration(
//         color: isUser ? Colors.green : Colors.white,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(10),
//           bottomLeft: isUser ? Radius.circular(10) : Radius.zero,
//           topRight: Radius.circular(10),
//           bottomRight: isUser ? Radius.zero : Radius.circular(10),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           GestureDetector(
//             onLongPress: () {
//               Clipboard.setData(ClipboardData(text: message));
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text("Copied to clipboard"),
//                   duration: Duration(seconds: 1),
//                 ),
//               );
//             },
//             child: SelectableText(
//               message,
//               style: TextStyle(
//                 fontSize: 16,
//                 color: isUser ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//           Text(
//             date,
//             style: TextStyle(
//               fontSize: 10,
//               color: isUser ? Colors.white : Colors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class ImageMessage extends StatelessWidget {
//   final String imagePath;
//   final DateTime date;
//
//   const ImageMessage({required this.imagePath, required this.date});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(15),
//       margin: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Image.file(
//             File(imagePath),
//             height: 150,
//             width: 150,
//             fit: BoxFit.cover,
//           ),
//           SizedBox(height: 8),
//           Text(
//             DateFormat('HH:mm').format(date),
//             style: TextStyle(fontSize: 10, color: Colors.black),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class LoadingIndicator extends StatefulWidget {
//   @override
//   _LoadingIndicatorState createState() => _LoadingIndicatorState();
// }
//
// class _LoadingIndicatorState extends State<LoadingIndicator> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 1),
//     )..repeat(reverse: true);
//     _animation = Tween(begin: 0.0, end: 1.0).animate(_controller);
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 16.0),
//       child: AnimatedBuilder(
//         animation: _animation,
//         builder: (context, child) {
//           return Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _buildAnimatedDot(Colors.black, 0),
//               SizedBox(width: 0.5),
//               _buildAnimatedDot(Colors.grey, 1),
//               SizedBox(width: 0.5),
//               _buildAnimatedDot(Colors.black, 2),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildAnimatedDot(Color color, int index) {
//     return Transform.translate(
//       offset: Offset(0, -10 * (_animation.value - 0.5).abs() * 2), // Moves dots up and down
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: 500),
//         width: 14,
//         height: 14,
//         decoration: BoxDecoration(
//           color: Color.lerp(color, Colors.white, _animation.value),
//           shape: BoxShape.circle,
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:developer';
import 'package:auraq_publications/presentation/views/writers_workspace/publication_hub.dart';
import 'package:auraq_publications/presentation/views/writers_workspace/writers_workspace_model_class.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:share_plus/share_plus.dart';

import '../../../main.dart';
import '../../../model/chat_room_model.dart';
import '../../../model/user_model_chat.dart';
import '../pages/chat_room_page.dart';
import 'save_post_screen.dart';
import 'edit_post_screen.dart';

// class PostDetailScreen extends StatefulWidget {
//   final Post post;
//   final UserModelChat userModel;
//   final User firebaseUser;
//
//   const PostDetailScreen({super.key, required this.post, required this.userModel, required this.firebaseUser});
//
//
//
//   @override
//   State<PostDetailScreen> createState() => _PostDetailScreenState();
// }
//
// class _PostDetailScreenState extends State<PostDetailScreen> {
//   final TextEditingController _commentController = TextEditingController();
//   final ScrollController _scrollController = ScrollController();
//   late Stream<DocumentSnapshot> _postStream;
//   final currentUser = FirebaseAuth.instance.currentUser;
//   int savedPostsCount = 0;
//   StreamSubscription? _savedPostsSubscription;
//
//
//
//   Future<ChatRoomModel?> _getChatRoomModel() async {
//     ChatRoomModel? chatRoom;
//
//     // Get the target user (post author) data
//     final targetUserData = await FirebaseFirestore.instance
//         .collection("users")
//         .doc(widget.post.authorId)
//         .get();
//
//     if (!targetUserData.exists) return null;
//
//     final targetUser = UserModelChat.fromMap(targetUserData.data()!);
//
//     QuerySnapshot snapshot = await FirebaseFirestore.instance
//         .collection("chatrooms")
//         .where("participants.${widget.userModel.uid}", isEqualTo: true)
//         .where("participants.${targetUser.uid}", isEqualTo: true)
//         .get();
//
//     if (snapshot.docs.isNotEmpty) {
//       // Fetch existing chat room
//       var docData = snapshot.docs[0].data();
//       chatRoom = ChatRoomModel.fromMap(docData as Map<String, dynamic>);
//     } else {
//       // Create new chat room
//       ChatRoomModel newChatRoom = ChatRoomModel(
//         chatroomid: uuid.v1(),
//         lastMessage: "",
//         participants: {
//           widget.userModel.uid.toString(): true,
//           targetUser.uid.toString(): true,
//         },
//       );
//
//       await FirebaseFirestore.instance
//           .collection("chatrooms")
//           .doc(newChatRoom.chatroomid)
//           .set(newChatRoom.toMap());
//
//       chatRoom = newChatRoom;
//     }
//
//     return chatRoom;
//   }
//
//   Future<void> _navigateToChat() async {
//     if (currentUser?.uid == widget.post.authorId) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("You can't chat with yourself")),
//       );
//       return;
//     }
//
//     final chatRoomModel = await _getChatRoomModel();
//     if (chatRoomModel == null) return;
//
//     // Get the target user (post author) data
//     final targetUserData = await FirebaseFirestore.instance
//         .collection("users")
//         .doc(widget.post.authorId)
//         .get();
//
//     if (!targetUserData.exists) return;
//
//     final targetUser = UserModelChat.fromMap(targetUserData.data()!);
//
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ChatRoomPage(
//           targetUser: targetUser,
//           chatRoom: chatRoomModel!,
//           userModel: widget.userModel,
//           firebaseUser: widget.firebaseUser,
//         ),
//       ),
//     );
//   }
//   void _setupSavedPostsStream() {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user == null) return;
//
//     _savedPostsSubscription = FirebaseFirestore.instance
//         .collection('posts')
//         .where('savedBy', arrayContains: user.uid)
//         .snapshots()
//         .listen((querySnapshot) {
//       if (mounted) {
//         setState(() {
//           savedPostsCount = querySnapshot.docs.length;
//         });
//       }
//     }, onError: (e) {
//       debugPrint('Error in saved posts stream: $e');
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _postStream = FirebaseFirestore.instance
//         .collection('posts')
//         .doc(widget.post.id)
//         .snapshots();
//     _incrementViews();
//     // _loadSavedPostsCount();
//     _setupSavedPostsStream();
//   }
//
//   bool _isExpanded = false;
//
//   Future<void> _loadSavedPostsCount() async {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user == null) return;
//
//     try {
//       final querySnapshot = await FirebaseFirestore.instance
//           .collection('posts')
//           .where('savedBy', arrayContains: user.uid)
//           .get();
//
//       setState(() {
//         savedPostsCount = querySnapshot.docs.length;
//       });
//     } catch (e) {
//       debugPrint('Error loading saved posts count: $e');
//     }
//   }
//   Future<void> _savePost() async {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Please login to save posts'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
//
//     try {
//       final postDoc = await FirebaseFirestore.instance
//           .collection('posts')
//           .doc(widget.post.id)
//           .get();
//
//       if (!postDoc.exists) return;
//
//       final postData = postDoc.data() as Map<String, dynamic>;
//       final savedBy = List<String>.from(postData['savedBy'] ?? []);
//       final isSaved = savedBy.contains(user.uid);
//
//       await FirebaseFirestore.instance
//           .collection('posts')
//           .doc(widget.post.id)
//           .update({
//         'saves': FieldValue.increment(isSaved ? -1 : 1),
//         'savedBy': isSaved
//             ? FieldValue.arrayRemove([user.uid])
//             : FieldValue.arrayUnion([user.uid])
//       });
//
//       // No need to manually refresh here - the stream will handle it automatically
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(isSaved
//               ? 'Post removed from saved'
//               : 'Post saved to your favorites!'),
//           backgroundColor: Colors.teal,
//         ),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error saving post: ${e.toString()}'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//   @override
//   void dispose() {
//     _savedPostsSubscription?.cancel();
//     _commentController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//
//   Future<void> _incrementViews() async {
//     if (currentUser?.uid != widget.post.authorId) {
//       await FirebaseFirestore.instance
//           .collection('posts')
//           .doc(widget.post.id)
//           .update({
//         'views': FieldValue.increment(1),
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         leading: IconButton(
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => PublicationHub(
//                 userModel: widget.userModel,
//                 firebaseUser: widget.firebaseUser,
//               )));
//             },
//             icon: Icon(
//               Icons.arrow_back,
//               color: Colors.white,
//             )),
//         title: GestureDetector(
//           onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context) => SavedPostsScreen(
//               userModel: widget.userModel,
//               firebaseUser: widget.firebaseUser,
//             )));
//           },
//           child: Text(
//             widget.post.title,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               shadows: [
//                 Shadow(
//                   color: Colors.black.withOpacity(0.2),
//                   blurRadius: 4,
//                   offset: Offset(1, 1),
//                 )
//               ],
//             ),
//           ),
//         ),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.teal.shade700, Colors.green.shade500],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.teal.withOpacity(0.3),
//                 blurRadius: 10,
//                 spreadRadius: 2,
//               ),
//             ],
//           ),
//         ),
//         actions: [
//           if (currentUser?.uid == widget.post.authorId)
//             IconButton(
//               icon: Icon(Icons.edit, color: Colors.white),
//               onPressed: () => _editPost(context),
//             ),
//           if (currentUser?.uid == widget.post.authorId)
//             IconButton(
//               icon: Icon(Icons.delete, color: Colors.white),
//               onPressed: _deletePost,
//             ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               controller: _scrollController,
//               padding: EdgeInsets.all(9),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Cover Image with Gradient Overlay
//                   if (widget.post.coverImage != null)
//                     Stack(
//                       alignment: Alignment.bottomLeft,
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(16),
//                           child: CachedNetworkImage(
//                             imageUrl: widget.post.coverImage!,
//                             width: double.infinity,
//                             height: 310,
//
//                             fit: BoxFit.fill,
//                             placeholder: (context, url) => Container(
//                               decoration: BoxDecoration(
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     Colors.teal.shade100,
//                                     Colors.green.shade100
//                                   ],
//                                   begin: Alignment.topLeft,
//                                   end: Alignment.bottomRight,
//                                 ),
//                               ),
//                               child: Center(child: CircularProgressIndicator()),
//                             ),
//                             errorWidget: (context, url, error) => Container(
//                               decoration: BoxDecoration(
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     Colors.teal.shade100,
//                                     Colors.green.shade100
//                                   ],
//                                   begin: Alignment.topLeft,
//                                   end: Alignment.bottomRight,
//                                 ),
//                               ),
//                               child: Icon(Icons.error),
//                             ),
//                           ),
//                         ),
//                         Container(
//                           height: 220,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(16),
//                             gradient: LinearGradient(
//                               begin: Alignment.bottomCenter,
//                               end: Alignment.topCenter,
//                               colors: [
//                                 Colors.black.withOpacity(0.7),
//                                 Colors.transparent
//                               ],
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           bottom: 16,
//                           left: 16,
//                           child: Text(
//                             widget.post.title,
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                               // shadows: [
//                               //   Shadow(
//                               //     color: Colors.black.withOpacity(0.8),
//                               //     blurRadius: 6,
//                               //     offset: Offset(1, 1),
//                               //   )
//                               // ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ).animate().fadeIn(duration: 500.ms),
//
//                   SizedBox(height: 24),
//
//                   // About Author Section Header
//                   Padding(
//                     padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
//                     child: Row(
//                       children: [
//                         Icon(Icons.account_circle,
//                             color: Colors.teal.shade700, size: 24),
//                         SizedBox(width: 8),
//                         Text(
//                           'About Author 👨‍💻',
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.teal.shade800,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   // Author Information Section with ExpansionTile
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16),
//                       gradient: LinearGradient(
//                         colors: [Colors.teal.shade50, Colors.green.shade50],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//
//                     ),
//                     child: Theme(
//                       data: Theme.of(context).copyWith(
//                         dividerColor:
//                         Colors.transparent, // Remove the divider line
//                       ),
//
//                       child: ExpansionTile(
//                         initiallyExpanded: false,
//                         onExpansionChanged: (expanded) {
//                           setState(() {
//                             _isExpanded = expanded;
//                           });
//                         },
//                         leading: AnimatedContainer(
//                           duration: const Duration(milliseconds: 300),
//                           width: _isExpanded ? 64 : 48,
//                           height: _isExpanded ? 64 : 48,
//                           child: CircleAvatar(
//                             radius: _isExpanded ? 32 : 24, // This WILL change size on tap
//                             backgroundColor: Colors.teal.shade100,
//                             backgroundImage: widget.post.authorProfileImage != null
//                                 ? CachedNetworkImageProvider(widget.post.authorProfileImage!)
//                                 : null,
//                             child: widget.post.authorProfileImage == null
//                                 ? Text(
//                               widget.post.authorName.isNotEmpty
//                                   ? widget.post.authorName[0].toUpperCase()
//                                   : '?',
//                               style: TextStyle(
//                                 fontSize: _isExpanded ? 28 : 20,
//                                 color: Colors.teal.shade800,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             )
//                                 : null,
//                           ),
//                         ),
//                         title: Text(
//                           widget.post.authorName,
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.teal.shade900,
//                           ),
//                         ),
//                         subtitle: Text(
//                           'Posted on ${DateFormat('MMM dd, yyyy').format(widget.post.timestamp)}',
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 12,
//                           ),
//                         ),
//                         children: [
//                           if (widget.post.about?.isNotEmpty ?? false)
//                             Padding(
//                               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                               child: Text(
//                                 widget.post.about!,
//                                 textAlign: TextAlign.justify,
//                                 style: TextStyle(
//                                   color: Colors.grey.shade700,
//                                   fontStyle: FontStyle.italic,
//                                 ),
//                               ),
//                             ),
//                         ],
//                       ),
//
//                     ),
//                   ).animate().slideX(begin: 0.1, end: 0, duration: 500.ms),
//
//                   SizedBox(height: 24),
//
//                   // Post Stats Section Header
//                   Padding(
//                     padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
//                     child: Row(
//                       children: [
//                         Icon(Icons.analytics,
//                             color: Colors.teal.shade700, size: 24),
//                         SizedBox(width: 8),
//                         Text(
//                           'Post Stats 📊',
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.teal.shade800,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   // Post Statistics
//                   StreamBuilder<DocumentSnapshot>(
//                     stream: _postStream,
//                     builder: (context, snapshot) {
//                       if (!snapshot.hasData) return SizedBox.shrink();
//                       final postData =
//                       snapshot.data!.data() as Map<String, dynamic>;
//
//                       return Container(
//                         padding: EdgeInsets.symmetric(horizontal: 5 , vertical: 10),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Colors.teal.shade50, Colors.green.shade50],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(20),
//
//                         ),
//                         child: Column(
//                           children: [
//                             // Stats Row - Centered and responsive
//                             Center(
//                               child: Wrap(
//                                 alignment: WrapAlignment.center,
//                                 spacing: 8,
//                                 runSpacing: 8,
//                                 children: [
//                                   _buildStatItem(
//                                     Icons.remove_red_eye,
//                                     postData['views']?.toString() ?? '0',
//                                     'Views',
//                                     Colors.teal,
//                                     Colors.teal.shade100,
//                                   ),
//                                   _buildStatItem(
//                                     Icons.favorite,
//                                     postData['likes']?.toString() ?? '0',
//                                     'Likes',
//                                     (postData['likedBy'] as List?)!
//                                         .contains(currentUser?.uid)
//                                         ? Colors.red
//                                         : Colors.pink,
//                                     (postData['likedBy'] as List?)!
//                                         .contains(currentUser?.uid)
//                                         ? Colors.red.shade100
//                                         : Colors.pink.shade100,
//                                     onTap: () => _handleLike(postData),
//                                   ),
//                                   _buildStatItem(
//                                     Icons.share,
//                                     postData['shares']?.toString() ?? '0',
//                                     'Shares',
//                                     Colors.green,
//                                     Colors.green.shade100,
//                                     onTap: () => _sharePost(),
//                                   ),
//                                   _buildStatItem(
//                                     Icons.comment,
//                                     postData['comments']?.toString() ?? '0',
//                                     'Comments',
//                                     Colors.blue,
//                                     Colors.blue.shade100,
//                                     onTap: _scrollToComments,
//                                   ),
//                                   _buildStatItem(
//                                     Icons.bookmark,
//                                     postData['saves']?.toString() ?? '0',
//                                     'Saves',
//                                     Colors.purple,
//                                     Colors.purple.shade100,
//                                     onTap: _savePost,
//                                   ),
//                                   // _buildStatItem(
//                                   //   Icons.star,
//                                   //   postData['rating']?.toStringAsFixed(1) ??
//                                   //       '0.0',
//                                   //   'Rating',
//                                   //   Colors.amber,
//                                   //   Colors.amber.shade100,
//                                   // ),
//
//                                   _buildStatItem(
//                                     Icons.collections_bookmark,
//                                     savedPostsCount.toString(),
//                                     'Saved',
//                                     Colors.orange,
//                                     Colors.orange.shade100,
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) => SavedPostsScreen(
//                                             userModel: widget.userModel,
//                                             firebaseUser: widget.firebaseUser,
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                   _buildStatItem(
//                                     Icons.chat,
//                                     'Chat',
//                                     'Message',
//                                     Colors.indigo,
//                                     Colors.indigo.shade100,
//
//                                     onTap: _navigateToChat,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             SizedBox(height: 16),
//                             // Action Buttons Row
//                             Wrap(
//                               alignment: WrapAlignment.center,
//                               spacing: 8,
//                               // Horizontal space between items
//                               runSpacing: 8,
//                               // Vertical space between lines if wrapped
//                               children: [
//                                 _buildActionButton(
//                                   'Like',
//                                   (postData['likedBy'] as List?)!
//                                       .contains(currentUser?.uid)
//                                       ? Icons.favorite
//                                       : Icons.favorite_border,
//                                   (postData['likedBy'] as List?)!
//                                       .contains(currentUser?.uid)
//                                       ? Colors.red
//                                       : Colors.grey.shade600,
//                                       () => _handleLike(postData),
//                                 ),
//                                 _buildActionButton(
//                                   'Comment',
//                                   Icons.comment,
//                                   Colors.grey.shade600,
//                                   _scrollToComments,
//                                 ),
//                                 _buildActionButton(
//                                   'Share',
//                                   Icons.share,
//                                   Colors.grey.shade600,
//                                       () => _sharePost(),
//                                 ),
//                                 _buildActionButton(
//                                   'Save',
//                                   postData['savedBy'] != null &&
//                                       (postData['savedBy'] as List)
//                                           .contains(currentUser?.uid)
//                                   // ? Icons.bookmark
//                                   // : Icons.bookmark_border,
//                                       ?   Icons.bookmark_added : Icons.bookmark_add,
//                                   postData['savedBy'] != null &&
//                                       (postData['savedBy'] as List)
//                                           .contains(currentUser?.uid)
//                                       ? Colors.teal
//                                       : Colors.grey.shade600,
//                                   _savePost,
//                                 ),
//                                 _buildActionButton(
//                                   'Chat',
//                                   Icons.chat,
//                                   Colors.grey.shade600,
//                                   _navigateToChat,
//                                 ),
//
//                               ],
//                             ),
//                           ],
//                         ),
//                       ).animate().fadeIn(delay: 200.ms);
//                     },
//                   ),
//
//                   SizedBox(height: 24),
//
//                   // Post Content Section Header
//                   Padding(
//                     padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
//                     child: Row(
//                       children: [
//                         Icon(Icons.article,
//                             color: Colors.teal.shade700, size: 24),
//                         SizedBox(width: 8),
//                         Text(
//                           'Post Content ✍️',
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.teal.shade800,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   // Post Content
//                   Container(
//                     padding: EdgeInsets.all(9),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16),
//                       gradient: LinearGradient(
//                         colors: [Colors.teal.shade50, Colors.green.shade50],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       // boxShadow: [
//                       //   BoxShadow(
//                       //     color: Colors.teal.withOpacity(0.1),
//                       //     blurRadius: 10,
//                       //     spreadRadius: 2,
//                       //   ),
//                       // ],
//                     ),
//                     child: Html(
//                       data: widget.post.content,
//                       style: {
//                         "body": Style(
//                           fontSize: FontSize(16.0),
//                           lineHeight: LineHeight(1.6),
//                           color: Colors.grey.shade800,
//                           textAlign: TextAlign.justify,
//                         ),
//                         "h1": Style(
//                           color: Colors.teal.shade800,
//                           fontWeight: FontWeight.bold,
//                           textAlign: TextAlign.justify,
//                         ),
//                         "h2": Style(
//                           color: Colors.teal.shade700,
//                           fontWeight: FontWeight.bold,
//                           textAlign: TextAlign.justify,
//                         ),
//                         "h3": Style(
//                           color: Colors.teal.shade600,
//                           fontWeight: FontWeight.bold,
//                           textAlign: TextAlign.justify,
//                         ),
//                         "a": Style(
//                           color: Colors.blue.shade600,
//                           textAlign: TextAlign.justify,
//                           textDecoration: TextDecoration.underline,
//                         ),
//                       },
//                     ),
//                   ).animate().slideY(begin: 0.1, end: 0, duration: 500.ms),
//
//                   SizedBox(height: 24),
//
//                   // Comments Section
//                   _buildCommentsSection(),
//                 ],
//               ),
//             ),
//           ),
//
//           // Comment Input
//           _buildCommentInput(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCommentTile(Map<String, dynamic> comment, String commentId) {
//     final timestamp = comment['timestamp'] as Timestamp?;
//     final isCurrentUser = comment['authorId'] == currentUser?.uid;
//     final isAuthor = comment['authorId'] == widget.post.authorId;
//     final authorName = comment['authorName'] ?? 'Anonymous';
//     final authorAvatar = comment['authorAvatar'];
//
//     return Container(
//       margin: EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         gradient: LinearGradient(
//           colors: [Colors.teal.shade50, Colors.green.shade50],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       child: Stack(
//         children: [
//           Padding(
//             padding: EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CircleAvatar(
//                       radius: 20,
//                       backgroundColor: isAuthor
//                           ? Colors.teal.shade200
//                           : Colors.teal.shade100,
//                       backgroundImage: authorAvatar != null
//                           ? NetworkImage(authorAvatar)
//                           : null,
//                       child: authorAvatar == null
//                           ? Text(
//                         authorName.isNotEmpty
//                             ? authorName[0].toUpperCase()
//                             : '?',
//                         style: TextStyle(
//                           color: isAuthor
//                               ? Colors.teal.shade900
//                               : Colors.teal.shade800,
//                           fontSize: 16,
//                         ),
//                       )
//                           : null,
//                     ),
//                     SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           if (isAuthor)
//                             Container(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 8, vertical: 2),
//                               decoration: BoxDecoration(
//                                 color: Colors.teal.withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                               child: Text(
//                                 'Author',
//                                 style: TextStyle(
//                                   color: Colors.teal.shade800,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           Text(
//                             authorName,
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.teal.shade900,
//                             ),
//                           ),
//                           SizedBox(height: 4),
//                           if (timestamp != null)
//                             Text(
//                               DateFormat('MMM dd, hh:mm a')
//                                   .format(timestamp.toDate()),
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey.shade600,
//                               ),
//                             )
//                           else
//                             Text(
//                               'Just now',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey.shade600,
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 12),
//                 Text(
//                   comment['content'],
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.grey.shade800,
//                     height: 1.4,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           if (isCurrentUser)
//             Positioned(
//               top: 8,
//               right: 8,
//               child: PopupMenuButton<String>(
// color: Colors.white,
//                 icon: Icon(Icons.more_vert, color: Colors.grey.shade600),
//                 itemBuilder: (context) => [
//                   PopupMenuItem(
//
//                     value: "edit",
//                     child: Row(
//                       children: [
//                         Icon(Icons.edit, color: Colors.teal, size: 20),
//                         SizedBox(width: 8),
//                         Text("Edit"),
//                       ],
//                     ),
//                   ),
//                   PopupMenuItem(
//                     value: "delete",
//                     child: Row(
//                       children: [
//                         Icon(Icons.delete, color: Colors.red, size: 20),
//                         SizedBox(width: 8),
//                         Text("Delete"),
//                       ],
//                     ),
//                   ),
//                 ],
//                 onSelected: (value) {
//                   if (value == "edit")
//                     _editComment(commentId, comment['content']);
//                   if (value == "delete") _deleteComment(commentId);
//                 },
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   void _editPost(BuildContext context) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => CreatePostScreen(existingPost: widget.post),
//       ),
//     );
//   }
//
//   Future<void> _deletePost() async {
//     bool confirm = await showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Delete Post'),
//         content: Text('Are you sure you want to delete this post?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context, false),
//             child: Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context, true),
//             child: Text('Delete', style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//
//     if (confirm) {
//       await FirebaseFirestore.instance
//           .collection('posts')
//           .doc(widget.post.id)
//           .delete();
//       Navigator.pop(context);
//     }
//   }
//
//
//   Widget _buildStatItem(
//       IconData icon, String value, String label, Color color, Color bgColor,
//       {VoidCallback? onTap}) {
//     return ConstrainedBox(
//       constraints: BoxConstraints(
//         minWidth: 80,  // Minimum width
//         maxWidth: 120, // Maximum width
//       ),
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 4), // Small horizontal margin
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(10),
//           child: Container(
//             padding: EdgeInsets.symmetric(vertical: 10, horizontal: 3),
//             decoration: BoxDecoration(
//               color: bgColor,
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(
//                 color: color.withOpacity(0.2),
//                 width: 1.0,
//               ),
//               // boxShadow: [
//               //   BoxShadow(
//               //     color: color.withOpacity(0.1),
//               //     blurRadius: 4,
//               //     spreadRadius: 1,
//               //     offset: Offset(0, 2),
//               //   ),
//               // ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   padding: EdgeInsets.all(6),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: color.withOpacity(0.1),
//                   ),
//                   child: Icon(icon, color: color, size: 18),
//                 ),
//                 SizedBox(height: 6),
//                 Text(
//                   value,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: color,
//                   ),
//                   textAlign: TextAlign.center,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 SizedBox(height: 2),
//                 Text(
//                   label.toUpperCase(),
//                   style: TextStyle(
//                     fontSize: 9,
//                     fontWeight: FontWeight.w500,
//                     color: color.withOpacity(0.7),
//                     letterSpacing: 0.5,
//                   ),
//                   textAlign: TextAlign.center,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<void> _handleLike(Map<String, dynamic> postData) async {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Please login to like posts'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
//
//     final postRef =
//     FirebaseFirestore.instance.collection('posts').doc(widget.post.id);
//
//     final likedBy = List<String>.from(postData['likedBy'] ?? []);
//     final isLiked = likedBy.contains(user.uid);
//
//     await postRef.update({
//       'likes': FieldValue.increment(isLiked ? -1 : 1),
//       'likedBy': isLiked
//           ? FieldValue.arrayRemove([user.uid])
//           : FieldValue.arrayUnion([user.uid])
//     });
//   }
//
//   Future<void> _sharePost() async {
//     await Share.share(
//       'Check out this post: ${widget.post.title}\n${widget.post.content.length > 100 ? widget.post.content.substring(0, 100) + '...' : widget.post.content}',
//     );
//
//     await FirebaseFirestore.instance
//         .collection('posts')
//         .doc(widget.post.id)
//         .update({'shares': FieldValue.increment(1)});
//   }
//
//   void _scrollToComments() {
//     final commentSectionPosition = _scrollController.position.maxScrollExtent;
//     _scrollController.animateTo(
//       commentSectionPosition,
//       duration: Duration(milliseconds: 500),
//       curve: Curves.easeInOut,
//     );
//   }
//
//
//
//   Widget _buildActionButton(
//       String label, IconData icon, Color color, VoidCallback onTap) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(20),
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           color: color.withOpacity(0.1),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(icon, color: color, size: 20),
//             SizedBox(width: 6),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: color,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCommentsSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.teal.shade100, Colors.green.shade100],
//               begin: Alignment.centerLeft,
//               end: Alignment.centerRight,
//             ),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Row(
//             children: [
//               Icon(Icons.comment, color: Colors.teal.shade800),
//               SizedBox(width: 8),
//               Text(
//                 'Comments',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.teal.shade900,
//                 ),
//               ),
//               Spacer(),
//               Icon(Icons.arrow_downward, size: 18, color: Colors.teal.shade800),
//             ],
//           ),
//         ),
//         SizedBox(height: 16),
//         StreamBuilder<QuerySnapshot>(
//           stream: FirebaseFirestore.instance
//               .collection('posts')
//               .doc(widget.post.id)
//               .collection('comments')
//               .orderBy('timestamp', descending: false)
//               .snapshots(),
//           builder: (context, snapshot) {
//             if (snapshot.hasError) return Text('Error: ${snapshot.error}');
//             if (!snapshot.hasData)
//               return Center(child: CircularProgressIndicator());
//
//             return ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: snapshot.data!.docs.length,
//               itemBuilder: (context, index) {
//                 final comment =
//                 snapshot.data!.docs[index].data() as Map<String, dynamic>;
//                 return _buildCommentTile(
//                     comment, snapshot.data!.docs[index].id);
//               },
//             );
//           },
//         )
//       ],
//     );
//   }
//
//   Widget _buildCommentInput() {
//     return Container(
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 2,
//             blurRadius: 8,
//             offset: Offset(0, -3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             radius: 20,
//             backgroundColor: Colors.teal.shade100,
//             backgroundImage: currentUser?.photoURL != null
//                 ? NetworkImage(currentUser!.photoURL!)
//                 : null,
//             child: currentUser?.photoURL == null
//                 ? Text(
//               currentUser?.displayName?.isNotEmpty ?? false
//                   ? currentUser!.displayName![0].toUpperCase()
//                   : '?',
//               style: TextStyle(
//                 color: Colors.teal.shade800,
//                 fontSize: 16,
//               ),
//             )
//                 : null,
//           ),
//           SizedBox(width: 12),
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: TextField(
//                 controller: _commentController,
//                 decoration: InputDecoration(
//                   hintText: '✍️ Write your comment...',
//                   border: InputBorder.none,
//                   contentPadding:
//                   EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//                   suffixIcon: IconButton(
//                     icon: Icon(Icons.send, color: Colors.teal),
//                     onPressed: _submitComment,
//                   ),
//                 ),
//                 maxLines: null,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Future<void> _editComment(String commentId, String currentContent) async {
//     final newContent = await showDialog<String>(
//       context: context,
//       builder: (context) {
//         final controller = TextEditingController(text: currentContent);
//         return AlertDialog(
//
//           backgroundColor: Colors.white,
//           title: Text('Edit Comment'),
//           content: TextField(
//             controller: controller,
//             maxLines: 3,
//             decoration: InputDecoration(
//               border: OutlineInputBorder(),
//               hintText: 'Edit your comment',
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text('Cancel'),
//             ),
//             TextButton(
//               onPressed: () => Navigator.pop(context, controller.text),
//               child: Text('Save'),
//             ),
//           ],
//         );
//       },
//     );
//
//     if (newContent != null &&
//         newContent.isNotEmpty &&
//         newContent != currentContent) {
//       await FirebaseFirestore.instance
//           .collection('posts')
//           .doc(widget.post.id)
//           .collection('comments')
//           .doc(commentId)
//           .update({
//         'content': newContent,
//         'edited': true,
//       });
//     }
//   }
//
//   Future<void> _deleteComment(String commentId) async {
//     bool confirm = await showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         backgroundColor: Colors.white,
//         title: Text('Delete Comment'),
//         content: Text('Are you sure you want to delete this comment?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context, false),
//             child: Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context, true),
//             child: Text('Delete', style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//
//     if (confirm) {
//       try {
//         final postRef =
//         FirebaseFirestore.instance.collection('posts').doc(widget.post.id);
//
//         final batch = FirebaseFirestore.instance.batch();
//
//         // Delete comment
//         batch.delete(postRef.collection('comments').doc(commentId));
//
//         // Decrement comment count
//         batch.update(postRef, {'comments': FieldValue.increment(-1)});
//
//         await batch.commit();
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Error deleting comment: ${e.toString()}'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }
//
//   Future<void> _submitComment() async {
//     if (_commentController.text.trim().isEmpty) return;
//
//     final user = FirebaseAuth.instance.currentUser;
//     if (user == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Please login to comment'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
//
//     try {
//       // Get user document from Firestore and convert to UserModelChat
//       final userDoc = await FirebaseFirestore.instance
//           .collection('users')
//           .doc(user.uid)
//           .get();
//
//       UserModelChat? userModel;
//       if (userDoc.exists) {
//         userModel = UserModelChat.fromMap(userDoc.data()!);
//       }
//
//       // Use fields from your UserModelChat
//       final displayName = userModel?.fullname ??
//           user.displayName ??
//           'Anonymous';
//
//       final photoUrl = userModel?.profilepic ??
//           user.photoURL;
//
//       final postRef = FirebaseFirestore.instance.collection('posts').doc(widget.post.id);
//       final batch = FirebaseFirestore.instance.batch();
//
//       final commentRef = postRef.collection('comments').doc();
//       batch.set(commentRef, {
//         'content': _commentController.text.trim(),
//         'authorId': user.uid,
//         'authorName': displayName,  // Using fullname from UserModelChat
//         'authorAvatar': photoUrl,   // Using profilepic from UserModelChat
//         'timestamp': FieldValue.serverTimestamp(),
//       });
//
//       // Update comment count
//       batch.update(postRef, {'comments': FieldValue.increment(1)});
//
//       await batch.commit();
//       _commentController.clear();
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error posting comment: ${e.toString()}'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//
//
//
//
//
//
//
//
//
// }

class PostDetailScreen extends StatefulWidget {
  final Post post;
  final UserModelChat userModel;
  final User firebaseUser;

  const PostDetailScreen({super.key, required this.post, required this.userModel, required this.firebaseUser});



  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final TextEditingController _commentController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late Stream<DocumentSnapshot> _postStream;
  final currentUser = FirebaseAuth.instance.currentUser;
  int savedPostsCount = 0;
  StreamSubscription? _savedPostsSubscription;
  Future<ChatRoomModel?> _getChatRoomModel() async {
    ChatRoomModel? chatRoom;

    // Get the target user (post author) data
    final targetUserData = await FirebaseFirestore.instance
        .collection("users")
        .doc(widget.post.authorId)
        .get();

    if (!targetUserData.exists) return null;

    final targetUser = UserModelChat.fromMap(targetUserData.data()!);

    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("chatrooms")
        .where("participants.${widget.userModel.uid}", isEqualTo: true)
        .where("participants.${targetUser.uid}", isEqualTo: true)
        .get();

    if (snapshot.docs.isNotEmpty) {
      // Fetch existing chat room
      var docData = snapshot.docs[0].data();
      chatRoom = ChatRoomModel.fromMap(docData as Map<String, dynamic>);
    } else {
      // Create new chat room
      ChatRoomModel newChatRoom = ChatRoomModel(
        chatroomid: uuid.v1(),
        lastMessage: "",
        participants: {
          widget.userModel.uid.toString(): true,
          targetUser.uid.toString(): true,
        },
      );

      await FirebaseFirestore.instance
          .collection("chatrooms")
          .doc(newChatRoom.chatroomid)
          .set(newChatRoom.toMap());

      chatRoom = newChatRoom;
    }

    return chatRoom;
  }

  Future<void> _navigateToChat() async {
    if (currentUser?.uid == widget.post.authorId) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("You can't chat with yourself")),
      );
      return;
    }

    final chatRoomModel = await _getChatRoomModel();
    if (chatRoomModel == null) return;

    // Get the target user (post author) data
    final targetUserData = await FirebaseFirestore.instance
        .collection("users")
        .doc(widget.post.authorId)
        .get();

    if (!targetUserData.exists) return;

    final targetUser = UserModelChat.fromMap(targetUserData.data()!);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatRoomPage(
          targetUser: targetUser,
          chatRoom: chatRoomModel!,
          userModel: widget.userModel,
          firebaseUser: widget.firebaseUser,
        ),
      ),
    );
  }
  void _setupSavedPostsStream() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    _savedPostsSubscription = FirebaseFirestore.instance
        .collection('posts')
        .where('savedBy', arrayContains: user.uid)
        .snapshots()
        .listen((querySnapshot) {
      if (mounted) {
        setState(() {
          savedPostsCount = querySnapshot.docs.length;
        });
      }
    }, onError: (e) {
      debugPrint('Error in saved posts stream: $e');
    });
  }

  @override
  void initState() {
    super.initState();
    _postStream = FirebaseFirestore.instance
        .collection('posts')
        .doc(widget.post.id)
        .snapshots();

    _incrementViews();
    // _loadSavedPostsCount();
    _setupSavedPostsStream();
  }

  bool _isExpanded = false;

  Future<void> _loadSavedPostsCount() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('posts')
          .where('savedBy', arrayContains: user.uid)
          .get();

      setState(() {
        savedPostsCount = querySnapshot.docs.length;
      });
    } catch (e) {
      debugPrint('Error loading saved posts count: $e');
    }
  }
  Future<void> _savePost() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please login to save posts'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      final postDoc = await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.post.id)
          .get();

      if (!postDoc.exists) return;

      final postData = postDoc.data() as Map<String, dynamic>;
      final savedBy = List<String>.from(postData['savedBy'] ?? []);
      final isSaved = savedBy.contains(user.uid);

      await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.post.id)
          .update({
        'saves': FieldValue.increment(isSaved ? -1 : 1),
        'savedBy': isSaved
            ? FieldValue.arrayRemove([user.uid])
            : FieldValue.arrayUnion([user.uid])
      });

      // No need to manually refresh here - the stream will handle it automatically

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isSaved
              ? 'Post removed from saved'
              : 'Post saved to your favorites!'),
          backgroundColor: Colors.teal,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving post: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  @override
  void dispose() {
    _savedPostsSubscription?.cancel();
    _commentController.dispose();
    _scrollController.dispose();
    super.dispose();
  }


  Future<void> _incrementViews() async {
    if (currentUser?.uid != widget.post.authorId) {
      await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.post.id)
          .update({
        'views': FieldValue.increment(1),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PublicationHub(
                  userModel: widget.userModel,
                  firebaseUser: widget.firebaseUser,
                )));
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),
          title: GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SavedPostsScreen(
                userModel: widget.userModel,
                firebaseUser: widget.firebaseUser,
              )));
            },
            child: Text(
              widget.post.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: Offset(1, 1),
                  )
                ],
              ),
            ),
          ),
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade700, Colors.green.shade500],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.teal.withOpacity(0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          actions: [
            if (currentUser?.uid == widget.post.authorId)
              IconButton(
                icon: Icon(Icons.edit, color: Colors.white),
                onPressed: () => _editPost(context),
              ),
            if (currentUser?.uid == widget.post.authorId)
              IconButton(
                icon: Icon(Icons.delete, color: Colors.white),
                onPressed: _deletePost,
              ),
          ],
        ),
        body: StreamBuilder<DocumentSnapshot>(
            stream: _postStream,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Center(child: CircularProgressIndicator());
              }

              final updatedPost = Post.fromFirestore(snapshot.data!);
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      padding: EdgeInsets.all(9),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          if (updatedPost.coverImage != null)
                            Stack(
                              alignment: Alignment.bottomLeft,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: CachedNetworkImage(
                                    imageUrl: updatedPost.coverImage!,
                                    width: double.infinity,
                                    height: 310,

                                    fit: BoxFit.fill,
                                    placeholder: (context, url) => Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.teal.shade100,
                                            Colors.green.shade100
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                      ),
                                      child: Center(child: CircularProgressIndicator()),
                                    ),
                                    errorWidget: (context, url, error) => Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.teal.shade100,
                                            Colors.green.shade100
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                      ),
                                      child: Icon(Icons.error),
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 220,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        Colors.black.withOpacity(0.7),
                                        Colors.transparent
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 16,
                                  left: 16,
                                  child: Text(
                                    updatedPost.title,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      // shadows: [
                                      //   Shadow(
                                      //     color: Colors.black.withOpacity(0.8),
                                      //     blurRadius: 6,
                                      //     offset: Offset(1, 1),
                                      //   )
                                      // ],
                                    ),
                                  ),
                                ),
                              ],
                            ).animate().fadeIn(duration: 500.ms),

                          SizedBox(height: 24),

                          // About Author Section Header
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
                            child: Row(
                              children: [
                                Icon(Icons.account_circle,
                                    color: Colors.teal.shade700, size: 24),
                                SizedBox(width: 8),
                                Text(
                                  'About Author 👨‍💻',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal.shade800,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Author Information Section with ExpansionTile
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [Colors.teal.shade50, Colors.green.shade50],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),

                            ),
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                dividerColor:
                                Colors.transparent, // Remove the divider line
                              ),

                              child: ExpansionTile(
                                initiallyExpanded: false,
                                onExpansionChanged: (expanded) {
                                  setState(() {
                                    _isExpanded = expanded;
                                  });
                                },
                                leading: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  width: _isExpanded ? 64 : 48,
                                  height: _isExpanded ? 64 : 48,
                                  child: CircleAvatar(
                                    radius: _isExpanded ? 32 : 24, // This WILL change size on tap
                                    backgroundColor: Colors.teal.shade100,
                                    backgroundImage: updatedPost.authorProfileImage != null
                                        ? CachedNetworkImageProvider(updatedPost.authorProfileImage!)
                                        : null,
                                    child: updatedPost.authorProfileImage == null
                                        ? Text(
                                      updatedPost.authorName.isNotEmpty
                                          ? updatedPost.authorName[0].toUpperCase()
                                          : '?',
                                      style: TextStyle(
                                        fontSize: _isExpanded ? 28 : 20,
                                        color: Colors.teal.shade800,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                        : null,
                                  ),
                                ),
                                title: Text(
                                  updatedPost.authorName,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal.shade900,
                                  ),
                                ),
                                subtitle: Text(
                                  'Posted on ${DateFormat('MMM dd, yyyy').format(widget.post.timestamp)}',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 12,
                                  ),
                                ),
                                children: [
                                  if (updatedPost.about?.isNotEmpty ?? false)
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                                      child: Text(
                                        updatedPost.about!,
                                        textAlign: TextAlign.justify,
                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ),
                                ],
                              ),

                            ),
                          ).animate().slideX(begin: 0.1, end: 0, duration: 500.ms),

                          SizedBox(height: 24),

                          // Post Stats Section Header
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
                            child: Row(
                              children: [
                                Icon(Icons.analytics,
                                    color: Colors.teal.shade700, size: 24),
                                SizedBox(width: 8),
                                Text(
                                  'Post Stats 📊',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal.shade800,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Post Statistics
                          // StreamBuilder<DocumentSnapshot>(
                          //   stream: _postStream,
                          //   builder: (context, snapshot) {
                          //     if (!snapshot.hasData) return SizedBox.shrink();
                          //     final postData =
                          //     snapshot.data!.data() as Map<String, dynamic>;
                          //
                          //     return Container(
                          //       padding: EdgeInsets.symmetric(horizontal: 5 , vertical: 10),
                          //       decoration: BoxDecoration(
                          //         gradient: LinearGradient(
                          //           colors: [Colors.teal.shade50, Colors.green.shade50],
                          //           begin: Alignment.topLeft,
                          //           end: Alignment.bottomRight,
                          //         ),
                          //         borderRadius: BorderRadius.circular(20),
                          //
                          //       ),
                          //       child: Column(
                          //         children: [
                          //           // Stats Row - Centered and responsive
                          //           Center(
                          //             child: Wrap(
                          //               alignment: WrapAlignment.center,
                          //               spacing: 8,
                          //               runSpacing: 8,
                          //               children: [
                          //                 _buildStatItem(
                          //                   Icons.remove_red_eye,
                          //                   postData['views']?.toString() ?? '0',
                          //                   'Views',
                          //                   Colors.teal,
                          //                   Colors.teal.shade100,
                          //                 ),
                          //                 _buildStatItem(
                          //                   Icons.favorite,
                          //                   postData['likes']?.toString() ?? '0',
                          //                   'Likes',
                          //                   (postData['likedBy'] as List?)!
                          //                       .contains(currentUser?.uid)
                          //                       ? Colors.red
                          //                       : Colors.pink,
                          //                   (postData['likedBy'] as List?)!
                          //                       .contains(currentUser?.uid)
                          //                       ? Colors.red.shade100
                          //                       : Colors.pink.shade100,
                          //                   onTap: () => _handleLike(postData),
                          //                 ),
                          //                 _buildStatItem(
                          //                   Icons.share,
                          //                   postData['shares']?.toString() ?? '0',
                          //                   'Shares',
                          //                   Colors.green,
                          //                   Colors.green.shade100,
                          //                   onTap: () => _sharePost(),
                          //                 ),
                          //                 _buildStatItem(
                          //                   Icons.comment,
                          //                   postData['comments']?.toString() ?? '0',
                          //                   'Comments',
                          //                   Colors.blue,
                          //                   Colors.blue.shade100,
                          //                   onTap: _scrollToComments,
                          //                 ),
                          //                 _buildStatItem(
                          //                   Icons.bookmark,
                          //                   postData['saves']?.toString() ?? '0',
                          //                   'Saves',
                          //                   Colors.purple,
                          //                   Colors.purple.shade100,
                          //                   onTap: _savePost,
                          //                 ),
                          //                 // _buildStatItem(
                          //                 //   Icons.star,
                          //                 //   postData['rating']?.toStringAsFixed(1) ??
                          //                 //       '0.0',
                          //                 //   'Rating',
                          //                 //   Colors.amber,
                          //                 //   Colors.amber.shade100,
                          //                 // ),
                          //
                          //                 _buildStatItem(
                          //                   Icons.collections_bookmark,
                          //                   savedPostsCount.toString(),
                          //                   'Saved',
                          //                   Colors.orange,
                          //                   Colors.orange.shade100,
                          //                   onTap: () {
                          //                     Navigator.push(
                          //                       context,
                          //                       MaterialPageRoute(
                          //                         builder: (context) => SavedPostsScreen(
                          //                           userModel: widget.userModel,
                          //                           firebaseUser: widget.firebaseUser,
                          //                         ),
                          //                       ),
                          //                     );
                          //                   },
                          //                 ),
                          //                 _buildStatItem(
                          //                   Icons.chat,
                          //                   'Chat',
                          //                   'Message',
                          //                   Colors.indigo,
                          //                   Colors.indigo.shade100,
                          //
                          //                   onTap: _navigateToChat,
                          //                 ),
                          //               ],
                          //             ),
                          //           ),
                          //           SizedBox(height: 16),
                          //           // Action Buttons Row
                          //           Wrap(
                          //             alignment: WrapAlignment.center,
                          //             spacing: 8,
                          //             // Horizontal space between items
                          //             runSpacing: 8,
                          //             // Vertical space between lines if wrapped
                          //             children: [
                          //               _buildActionButton(
                          //                 'Like',
                          //                 (postData['likedBy'] as List?)!
                          //                     .contains(currentUser?.uid)
                          //                     ? Icons.favorite
                          //                     : Icons.favorite_border,
                          //                 (postData['likedBy'] as List?)!
                          //                     .contains(currentUser?.uid)
                          //                     ? Colors.red
                          //                     : Colors.grey.shade600,
                          //                     () => _handleLike(postData),
                          //               ),
                          //               _buildActionButton(
                          //                 'Comment',
                          //                 Icons.comment,
                          //                 Colors.grey.shade600,
                          //                 _scrollToComments,
                          //               ),
                          //               _buildActionButton(
                          //                 'Share',
                          //                 Icons.share,
                          //                 Colors.grey.shade600,
                          //                     () => _sharePost(),
                          //               ),
                          //               _buildActionButton(
                          //                 'Save',
                          //                 postData['savedBy'] != null &&
                          //                     (postData['savedBy'] as List)
                          //                         .contains(currentUser?.uid)
                          //                 // ? Icons.bookmark
                          //                 // : Icons.bookmark_border,
                          //                     ? Icons.bookmark_added : Icons.bookmark_add,
                          //                 postData['savedBy'] != null &&
                          //                     (postData['savedBy'] as List)
                          //                         .contains(currentUser?.uid)
                          //                     ? Colors.teal
                          //                     : Colors.grey.shade600,
                          //                 _savePost,
                          //               ),
                          //               _buildActionButton(
                          //                 'Chat',
                          //                 Icons.chat,
                          //                 Colors.grey.shade600,
                          //                 _navigateToChat,
                          //               ),
                          //
                          //             ],
                          //           ),
                          //         ],
                          //       ),
                          //     ).animate().fadeIn(delay: 200.ms);
                          //   },
                          // ),
                          Builder(
                            builder: (context) {
                              final postData = snapshot.data!.data() as Map<String, dynamic>;
                              return Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 10),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.teal.shade50,
                                      Colors.green.shade50
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  children: [

                                    Center(
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 8,
                                        runSpacing: 8,
                                        children: [
                                          _buildStatItem(
                                            Icons.remove_red_eye,
                                            postData['views']?.toString() ??
                                                '0',
                                            'Views',
                                            Colors.teal,
                                            Colors.teal.shade100,
                                          ),
                                          _buildStatItem(
                                            Icons.favorite,
                                            postData['likes']?.toString() ??
                                                '0',
                                            'Likes',
                                            (postData['likedBy'] as List?)!
                                                .contains(currentUser?.uid)
                                                ? Colors.red
                                                : Colors.pink,
                                            (postData['likedBy'] as List?)!
                                                .contains(currentUser?.uid)
                                                ? Colors.red.shade100
                                                : Colors.pink.shade100,
                                            onTap: () => _handleLike(postData),
                                          ),
                                          _buildStatItem(
                                            Icons.share,
                                            postData['shares']?.toString() ??
                                                '0',
                                            'Shares',
                                            Colors.green,
                                            Colors.green.shade100,
                                            onTap: () => _sharePost(),
                                          ),
                                          _buildStatItem(
                                            Icons.comment,
                                            postData['comments']?.toString() ??
                                                '0',
                                            'Comments',
                                            Colors.blue,
                                            Colors.blue.shade100,
                                            onTap: _scrollToComments,
                                          ),
                                          _buildStatItem(
                                            Icons.bookmark,
                                            postData['saves']?.toString() ??
                                                '0',
                                            'Saves',
                                            Colors.purple,
                                            Colors.purple.shade100,
                                            onTap: _savePost,
                                          ),
                                          _buildStatItem(
                                            Icons.collections_bookmark,
                                            savedPostsCount.toString(),
                                            'Saved',
                                            Colors.orange,
                                            Colors.orange.shade100,
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      SavedPostsScreen(
                                                        userModel: widget.userModel,
                                                        firebaseUser:
                                                        widget.firebaseUser,
                                                      ),
                                                ),
                                              );
                                            },
                                          ),
                                          _buildStatItem(
                                            Icons.chat,
                                            'Chat',
                                            'Message',
                                            Colors.indigo,
                                            Colors.indigo.shade100,
                                            onTap: _navigateToChat,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    // Action Buttons Row
                                    Wrap(
                                      alignment: WrapAlignment.center,
                                      spacing: 8,
                                      // Horizontal space between items
                                      runSpacing: 8,
                                      // Vertical space between lines if wrapped
                                      children: [
                                        _buildActionButton(
                                          'Like',
                                          (postData['likedBy'] as List?)!
                                              .contains(currentUser?.uid)
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          (postData['likedBy'] as List?)!
                                              .contains(currentUser?.uid)
                                              ? Colors.red
                                              : Colors.grey.shade600,
                                              () => _handleLike(postData),
                                        ),
                                        _buildActionButton(
                                          'Comment',
                                          Icons.comment,
                                          Colors.grey.shade600,
                                          _scrollToComments,
                                        ),
                                        _buildActionButton(
                                          'Share',
                                          Icons.share,
                                          Colors.grey.shade600,
                                              () => _sharePost(),
                                        ),
                                        _buildActionButton(
                                          'Save',
                                          postData['savedBy'] != null &&
                                              (postData['savedBy'] as List)
                                                  .contains(
                                                  currentUser?.uid)
                                          // ? Icons.bookmark
                                          // : Icons.bookmark_border,
                                              ? Icons.bookmark_added
                                              : Icons.bookmark_add,
                                          postData['savedBy'] != null &&
                                              (postData['savedBy'] as List)
                                                  .contains(
                                                  currentUser?.uid)
                                              ? Colors.teal
                                              : Colors.grey.shade600,
                                          _savePost,
                                        ),
                                        _buildActionButton(
                                          'Chat',
                                          Icons.chat,
                                          Colors.grey.shade600,
                                          _navigateToChat,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ).animate().fadeIn(delay: 200.ms);
                            },
                          ),

                          SizedBox(height: 24),

                          // Post Content Section Header
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
                            child: Row(
                              children: [
                                Icon(Icons.article,
                                    color: Colors.teal.shade700, size: 24),
                                SizedBox(width: 8),
                                Text(
                                  'Post Content ✍️',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal.shade800,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Post Content
                          Container(
                            padding: EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [Colors.teal.shade50, Colors.green.shade50],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.teal.withOpacity(0.1),
                              //     blurRadius: 10,
                              //     spreadRadius: 2,
                              //   ),
                              // ],
                            ),
                            child: Html(
                              data: widget.post.content,
                              style: {
                                "body": Style(
                                  fontSize: FontSize(16.0),
                                  lineHeight: LineHeight(1.6),
                                  color: Colors.grey.shade800,
                                  textAlign: TextAlign.justify,
                                ),
                                "h1": Style(
                                  color: Colors.teal.shade800,
                                  fontWeight: FontWeight.bold,
                                  textAlign: TextAlign.justify,
                                ),
                                "h2": Style(
                                  color: Colors.teal.shade700,
                                  fontWeight: FontWeight.bold,
                                  textAlign: TextAlign.justify,
                                ),
                                "h3": Style(
                                  color: Colors.teal.shade600,
                                  fontWeight: FontWeight.bold,
                                  textAlign: TextAlign.justify,
                                ),
                                "a": Style(
                                  color: Colors.blue.shade600,
                                  textAlign: TextAlign.justify,
                                  textDecoration: TextDecoration.underline,
                                ),
                              },
                            ),
                          ).animate().slideY(begin: 0.1, end: 0, duration: 500.ms),

                          SizedBox(height: 24),

                          // Comments Section
                          _buildCommentsSection(),
                        ],
                      ),
                    ),
                  ),

                  // Comment Input
                  _buildCommentInput(),
                ],
              );
            }
        )
    );
  }

  Widget _buildCommentTile(Map<String, dynamic> comment, String commentId) {
    final timestamp = comment['timestamp'] as Timestamp?;
    final isCurrentUser = comment['authorId'] == currentUser?.uid;
    final isAuthor = comment['authorId'] == widget.post.authorId;
    final authorName = comment['authorName'] ?? 'Anonymous';
    final authorAvatar = comment['authorAvatar'];

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [Colors.teal.shade50, Colors.green.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: isAuthor
                          ? Colors.teal.shade200
                          : Colors.teal.shade100,
                      backgroundImage: authorAvatar != null
                          ? NetworkImage(authorAvatar)
                          : null,
                      child: authorAvatar == null
                          ? Text(
                        authorName.isNotEmpty
                            ? authorName[0].toUpperCase()
                            : '?',
                        style: TextStyle(
                          color: isAuthor
                              ? Colors.teal.shade900
                              : Colors.teal.shade800,
                          fontSize: 16,
                        ),
                      )
                          : null,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (isAuthor)
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.teal.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'Author',
                                style: TextStyle(
                                  color: Colors.teal.shade800,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          Text(
                            authorName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.teal.shade900,
                            ),
                          ),
                          SizedBox(height: 4),
                          if (timestamp != null)
                            Text(
                              DateFormat('MMM dd, hh:mm a')
                                  .format(timestamp.toDate()),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            )
                          else
                            Text(
                              'Just now',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  comment['content'],
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade800,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          if (isCurrentUser)
            Positioned(
              top: 8,
              right: 8,
              child: PopupMenuButton<String>(
                color: Colors.white,
                icon: Icon(Icons.more_vert, color: Colors.grey.shade600),
                itemBuilder: (context) => [
                  PopupMenuItem(

                    value: "edit",
                    child: Row(
                      children: [
                        Icon(Icons.edit, color: Colors.teal, size: 20),
                        SizedBox(width: 8),
                        Text("Edit"),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: "delete",
                    child: Row(
                      children: [
                        Icon(Icons.delete, color: Colors.red, size: 20),
                        SizedBox(width: 8),
                        Text("Delete"),
                      ],
                    ),
                  ),
                ],
                onSelected: (value) {
                  if (value == "edit")
                    _editComment(commentId, comment['content']);
                  if (value == "delete") _deleteComment(commentId);
                },
              ),
            ),
        ],
      ),
    );
  }



  // void _editPost(BuildContext context) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => CreatePostScreen(existingPost: widget.post),
  //     ),
  //   );
  // }
  void _editPost(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreatePostScreen(
          existingPost: widget.post,

        ),
      ),
    );

    if (result == true) {
      // This will automatically trigger the stream to update
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Post updated successfully')),
      );
    }
  }

  Future<void> _deletePost() async {
    bool confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Post'),
        content: Text('Are you sure you want to delete this post?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm) {
      await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.post.id)
          .delete();
      Navigator.pop(context);
    }
  }


  Widget _buildStatItem(
      IconData icon, String value, String label, Color color, Color bgColor,
      {VoidCallback? onTap}) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: 80,  // Minimum width
        maxWidth: 120, // Maximum width
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4), // Small horizontal margin
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 3),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: color.withOpacity(0.2),
                width: 1.0,
              ),
              // boxShadow: [
              //   BoxShadow(
              //     color: color.withOpacity(0.1),
              //     blurRadius: 4,
              //     spreadRadius: 1,
              //     offset: Offset(0, 2),
              //   ),
              // ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withOpacity(0.1),
                  ),
                  child: Icon(icon, color: color, size: 18),
                ),
                SizedBox(height: 6),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2),
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                    color: color.withOpacity(0.7),
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleLike(Map<String, dynamic> postData) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please login to like posts'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final postRef =
    FirebaseFirestore.instance.collection('posts').doc(widget.post.id);

    final likedBy = List<String>.from(postData['likedBy'] ?? []);
    final isLiked = likedBy.contains(user.uid);

    await postRef.update({
      'likes': FieldValue.increment(isLiked ? -1 : 1),
      'likedBy': isLiked
          ? FieldValue.arrayRemove([user.uid])
          : FieldValue.arrayUnion([user.uid])
    });
  }

  Future<void> _sharePost() async {
    await Share.share(
      'Check out this post: ${widget.post.title}\n${widget.post.content.length > 100 ? widget.post.content.substring(0, 100) + '...' : widget.post.content}',
    );

    await FirebaseFirestore.instance
        .collection('posts')
        .doc(widget.post.id)
        .update({'shares': FieldValue.increment(1)});
  }

  void _scrollToComments() {
    final commentSectionPosition = _scrollController.position.maxScrollExtent;
    _scrollController.animateTo(
      commentSectionPosition,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }



  Widget _buildActionButton(
      String label, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: color.withOpacity(0.1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommentsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal.shade100, Colors.green.shade100],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.comment, color: Colors.teal.shade800),
              SizedBox(width: 8),
              Text(
                'Comments',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal.shade900,
                ),
              ),
              Spacer(),
              Icon(Icons.arrow_downward, size: 18, color: Colors.teal.shade800),
            ],
          ),
        ),
        SizedBox(height: 16),
        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('posts')
              .doc(widget.post.id)
              .collection('comments')
              .orderBy('timestamp', descending: false)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return Center(child: CircularProgressIndicator());

            return ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final comment =
                snapshot.data!.docs[index].data() as Map<String, dynamic>;
                return _buildCommentTile(
                    comment, snapshot.data!.docs[index].id);
              },
            );
          },
        )
      ],
    );
  }

  Widget _buildCommentInput() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.teal.shade100,
            backgroundImage: currentUser?.photoURL != null
                ? NetworkImage(currentUser!.photoURL!)
                : null,
            child: currentUser?.photoURL == null
                ? Text(
              currentUser?.displayName?.isNotEmpty ?? false
                  ? currentUser!.displayName![0].toUpperCase()
                  : '?',
              style: TextStyle(
                color: Colors.teal.shade800,
                fontSize: 16,
              ),
            )
                : null,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                controller: _commentController,
                decoration: InputDecoration(
                  hintText: '✍️ Write your comment...',
                  border: InputBorder.none,
                  contentPadding:
                  EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.send, color: Colors.teal),
                    onPressed: _submitComment,
                  ),
                ),
                maxLines: null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _editComment(String commentId, String currentContent) async {
    final newContent = await showDialog<String>(
      context: context,
      builder: (context) {
        final controller = TextEditingController(text: currentContent);
        return AlertDialog(

          backgroundColor: Colors.white,
          title: Text('Edit Comment'),
          content: TextField(
            controller: controller,
            maxLines: 3,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Edit your comment',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: Text('Save'),
            ),
          ],
        );
      },
    );

    if (newContent != null &&
        newContent.isNotEmpty &&
        newContent != currentContent) {
      await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.post.id)
          .collection('comments')
          .doc(commentId)
          .update({
        'content': newContent,
        'edited': true,
      });
    }
  }

  Future<void> _deleteComment(String commentId) async {
    bool confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text('Delete Comment'),
        content: Text('Are you sure you want to delete this comment?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm) {
      try {
        final postRef =
        FirebaseFirestore.instance.collection('posts').doc(widget.post.id);

        final batch = FirebaseFirestore.instance.batch();

        // Delete comment
        batch.delete(postRef.collection('comments').doc(commentId));

        // Decrement comment count
        batch.update(postRef, {'comments': FieldValue.increment(-1)});

        await batch.commit();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting comment: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _submitComment() async {
    if (_commentController.text.trim().isEmpty) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please login to comment'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Get user document from Firestore and convert to UserModelChat
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      UserModelChat? userModel;
      if (userDoc.exists) {
        userModel = UserModelChat.fromMap(userDoc.data()!);
      }

      // Use fields from your UserModelChat
      final displayName = userModel?.fullname ??
          user.displayName ??
          'Anonymous';

      final photoUrl = userModel?.profilepic ??
          user.photoURL;

      final postRef = FirebaseFirestore.instance.collection('posts').doc(widget.post.id);
      final batch = FirebaseFirestore.instance.batch();

      final commentRef = postRef.collection('comments').doc();
      batch.set(commentRef, {
        'content': _commentController.text.trim(),
        'authorId': user.uid,
        'authorName': displayName,  // Using fullname from UserModelChat
        'authorAvatar': photoUrl,   // Using profilepic from UserModelChat
        'timestamp': FieldValue.serverTimestamp(),
      });

      // Update comment count
      batch.update(postRef, {'comments': FieldValue.increment(1)});

      await batch.commit();
      _commentController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error posting comment: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

}



class Comment {
  final String id;
  final String content;
  final String authorId;
  final String authorName;
  final String? authorAvatar;
  final DateTime timestamp;

  Comment({
    required this.id,
    required this.content,
    required this.authorId,
    required this.authorName,
    this.authorAvatar,
    required this.timestamp,
  });

  factory Comment.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Comment(
      id: doc.id,
      content: data['content'],
      authorId: data['authorId'],
      authorName: data['authorName'],
      authorAvatar: data['authorAvatar'],
      timestamp: data['timestamp'].toDate(),
    );
  }
}

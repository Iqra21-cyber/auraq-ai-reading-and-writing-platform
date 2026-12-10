//
// import 'package:auraq_bulk_calculator/model/chat_room_model.dart';
// import 'package:auraq_bulk_calculator/model/firebase_helper.dart';
// import 'package:auraq_bulk_calculator/model/ui_helper.dart';
// import 'package:auraq_bulk_calculator/model/user_model_chat.dart';
// import 'package:auraq_bulk_calculator/presentation/views/live_chat/login_chat.dart';
// import 'package:auraq_bulk_calculator/presentation/views/pages/chat_room_page.dart';
// import 'package:auraq_bulk_calculator/presentation/views/pages/search_page.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../bottom_navigation_bar/bottom_navigation_bar.dart';
//
// class HomePageChat extends StatefulWidget{
//   final UserModelChat userModel;
//   final User firebaseUser;
//
//   const HomePageChat({super.key, required this.userModel, required this.firebaseUser});
//   @override
//   State<HomePageChat> createState() => _HomePageChatState();
// }
//
//
// class _HomePageChatState extends State<HomePageChat> {
//   final TextEditingController searchController = TextEditingController();
//   String searchQuery = "";
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Chat Room",
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w600,
//             fontSize: 20,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         actions: [
//           IconButton(
//             onPressed: () async {
//               await FirebaseAuth.instance.signOut();
//               Navigator.popUntil(context, (route) => route.isFirst);
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => LoginChat()),
//               );
//             },
//             icon: Icon(Icons.exit_to_app, color: Colors.white),
//           ),
//         ],
//         leading: IconButton(
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => NavigationScreen()),
//             );
//           },
//           icon: Icon(Icons.arrow_back, color: Colors.white),
//         ),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: TextField(
//                   onChanged: (value) {
//                     setState(() {
//                       searchQuery = value.toLowerCase(); // Update search query
//                     });
//                   },
//                   controller: searchController,
//                   decoration: InputDecoration(
//                     border: InputBorder.none,
//                     contentPadding:
//                     EdgeInsets.symmetric(horizontal: 9, vertical: 14),
//                     prefixIcon: Icon(
//                       Icons.search,
//                       size: 20,
//                       color: Colors.grey,
//                     ),
//                     hintText: 'Search',
//                     hintStyle: TextStyle(color: Colors.grey),
//                   ),
//                 ),
//               ),
//             ),
//
//             // Chat Room List
//             Expanded(
//               child: StreamBuilder(
//                 stream: FirebaseFirestore.instance
//                     .collection("chatrooms")
//                     .where("participants.${widget.userModel.uid}",
//                     isEqualTo: true)
//                     .snapshots(),
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.active) {
//                     if (snapshot.hasData) {
//                       QuerySnapshot chatRoomSnapshot =
//                       snapshot.data as QuerySnapshot;
//
//                       // List of filtered chat rooms
//                       return ListView.builder(
//                         itemCount: chatRoomSnapshot.docs.length,
//                         itemBuilder: (context, index) {
//                           ChatRoomModel chatRoomModel = ChatRoomModel.fromMap(
//                             chatRoomSnapshot.docs[index].data()
//                             as Map<String, dynamic>,
//                           );
//                           Map<String, dynamic> participants =
//                           chatRoomModel.participants!;
//                           List<String> participantKeys =
//                           participants.keys.toList();
//                           participantKeys.remove(widget.userModel.uid);
//
//                           return FutureBuilder(
//                             future: FirebaseHelper.getUserModelById(
//                                 participantKeys[0]),
//                             builder: (context, userData) {
//                               if (userData.connectionState ==
//                                   ConnectionState.done) {
//                                 if (userData.data != null) {
//                                   UserModelChat targetUser =
//                                   userData.data as UserModelChat;
//
//                                   // Filtering by search query
//                                   if (targetUser.fullname!
//                                       .toLowerCase()
//                                       .contains(searchQuery)) {
//                                     return Padding(
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 9, vertical: 3),
//                                       child: Container(
//                                         width: double.infinity,
//                                         decoration: BoxDecoration(
//                                           color: Colors.white,
//                                           borderRadius:
//                                           BorderRadius.circular(7),
//                                         ),
//                                         child: ListTile(
//                                           onTap: () {
//                                             Navigator.push(
//                                               context,
//                                               MaterialPageRoute(
//                                                 builder: (context) =>
//                                                     ChatRoomPage(
//                                                       targetUser: targetUser,
//                                                       chatRoom: chatRoomModel,
//                                                       userModel: widget.userModel,
//                                                       firebaseUser:
//                                                       widget.firebaseUser,
//                                                     ),
//                                               ),
//                                             );
//                                           },
//                                           leading: CircleAvatar(
//                                             radius: 26,
//                                             backgroundColor: Colors.blue,
//                                             backgroundImage: NetworkImage(
//                                                 targetUser.profilepic
//                                                     .toString()),
//                                           ),
//                                           title: Text(
//                                             targetUser.fullname.toString(),
//                                           ),
//                                           subtitle: Row(
//                                             children: [
//                                               Flexible(
//                                                 child: Text(
//                                                   (chatRoomModel.lastMessage
//                                                       .toString() !=
//                                                       "")
//                                                       ? chatRoomModel
//                                                       .lastMessage
//                                                       .toString()
//                                                       : "Start chat with new friend!",
//                                                   maxLines: 1,
//                                                   overflow:
//                                                   TextOverflow.ellipsis,
//                                                   style: TextStyle(
//                                                     color: (chatRoomModel
//                                                         .lastMessage
//                                                         .toString() !=
//                                                         "")
//                                                         ? Colors.black
//                                                         : Colors.blue,
//                                                   ),
//                                                 ),
//                                               )
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     );
//                                   } else {
//                                     return Container(); // Don't show if fullname doesn't match search query
//                                   }
//                                 } else {
//                                   return Container();
//                                 }
//                               } else {
//                                 return Container();
//                               }
//                             },
//                           );
//                         },
//                       );
//                     } else if (snapshot.hasError) {
//                       return Center(
//                         child: Text(snapshot.error.toString()),
//                       );
//                     } else {
//                       return Center(child: Text("No Chats"));
//                     }
//                   } else {
//                     return Center(
//                       child: CircularProgressIndicator(
//                         color: Colors.blue,
//                       ),
//                     );
//                   }
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: ClipOval(
//         child: FloatingActionButton(
//           elevation: 0,
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => SearchPage(
//                   userModel: widget.userModel,
//                   firebaseUser: widget.firebaseUser,
//                 ),
//               ),
//             );
//           },
//           backgroundColor: Colors.blue,
//           child: Icon(
//             Icons.search,
//             color: Colors.white,
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../model/chat_room_model.dart';
import '../../../model/firebase_helper.dart';
import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import '../pages/account_page.dart';
import '../pages/chat_room_page.dart';
import '../pages/search_page.dart';

class HomePageChat extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const HomePageChat({super.key, required this.userModel, required this.firebaseUser});

  @override
  State<HomePageChat> createState() => _HomePageChatState();
}

class _HomePageChatState extends State<HomePageChat> {
  final TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  // Function to delete chat room from Firebase
  // Future<void> _deleteChatRoom(String chatRoomId) async {
  //   try {
  //     await FirebaseFirestore.instance
  //         .collection("chatrooms")
  //         .doc(chatRoomId)
  //         .delete();
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Chat room deleted")),
  //     );
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Failed to delete chat room")),
  //     );
  //   }
  // }


  Future<void> _deleteAllMessages(String chatRoomId, String userId, String otherUserId) async {
    try {
      // Reference to the messages collection inside the chatroom
      CollectionReference messagesRef = FirebaseFirestore.instance
          .collection("chatrooms")
          .doc(chatRoomId)
          .collection("messages");

      // Fetch messages sent by either the current user or the other participant
      QuerySnapshot userMessagesSnapshot = await messagesRef
          .where("senderId", whereIn: [userId, otherUserId])
          .get();

      if (userMessagesSnapshot.docs.isNotEmpty) {
        // Start a Firestore batch to delete multiple messages at once
        WriteBatch batch = FirebaseFirestore.instance.batch();

        // Loop through the messages and add them to the batch delete
        for (var doc in userMessagesSnapshot.docs) {
          batch.delete(doc.reference);
        }

        // Commit the batch
        await batch.commit();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("All messages between the users deleted")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("No messages found to delete")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to delete messages: $e")),
      );
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NavigationScreen(
                userModel: widget.userModel,
                firebaseUser: widget.firebaseUser,
              )),
            );
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Padding(
          padding: const EdgeInsets.only(top: 4.8),
          child: Text(
            "Chat Room",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) =>
                    AccountPage(
                        userModel: widget.userModel,
                        firebaseUser: widget.firebaseUser)));
              },
              child: CircleAvatar(
                radius: 23,
                backgroundColor: Colors.white,
                backgroundImage: NetworkImage(
                    widget.userModel.profilepic
                        .toString()),
              ),
            ),
          ),
        ],

      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value.toLowerCase(); // Update search query
                    });
                  },
                  controller: searchController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 9, vertical: 14),
                    prefixIcon: Icon(
                      Icons.search,
                      size: 20,
                      color: Colors.grey,
                    ),
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ),

            // Chat Room List
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("chatrooms")
                    .where("participants.${widget.userModel.uid}",
                    isEqualTo: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.active) {
                    if (snapshot.hasData) {
                      QuerySnapshot chatRoomSnapshot =
                      snapshot.data as QuerySnapshot;

                      // List of filtered chat rooms
                      return ListView.builder(
                        itemCount: chatRoomSnapshot.docs.length,
                        itemBuilder: (context, index) {
                          ChatRoomModel chatRoomModel = ChatRoomModel.fromMap(
                            chatRoomSnapshot.docs[index].data()
                            as Map<String, dynamic>,
                          );
                          Map<String, dynamic> participants =
                          chatRoomModel.participants!;
                          List<String> participantKeys =
                          participants.keys.toList();
                          participantKeys.remove(widget.userModel.uid);

                          return FutureBuilder(
                            future: FirebaseHelper.getUserModelById(
                                participantKeys[0]),
                            builder: (context, userData) {
                              if (userData.connectionState ==
                                  ConnectionState.done) {
                                if (userData.data != null) {
                                  UserModelChat targetUser =
                                  userData.data as UserModelChat;

                                  // Filtering by search query
                                  if (targetUser.fullname!
                                      .toLowerCase()
                                      .contains(searchQuery)) {
                                    return Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 9, vertical: 3),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                              BorderRadius.circular(7),
                                            ),
                                            child: GestureDetector(
                                              onLongPress: () {
                                                // _showPopupMenu(
                                                //     context, chatRoomModel);
                                              },
                                              child: ListTile(
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          ChatRoomPage(
                                                            targetUser: targetUser,
                                                            chatRoom: chatRoomModel,
                                                            userModel: widget.userModel,
                                                            firebaseUser:
                                                            widget.firebaseUser,
                                                          ),
                                                    ),
                                                  );
                                                },
                                                leading: CircleAvatar(
                                                  radius: 26,
                                                  backgroundColor: Colors.blue,
                                                  backgroundImage: NetworkImage(
                                                      targetUser.profilepic
                                                          .toString()),
                                                ),
                                                title: Text(
                                                  targetUser.fullname.toString(),
                                                ),
                                                subtitle: Row(
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        (chatRoomModel.lastMessage
                                                            .toString() !=
                                                            "")
                                                            ? chatRoomModel
                                                            .lastMessage
                                                            .toString()
                                                            : "Start chat with new friend!",
                                                        maxLines: 1,
                                                        overflow:
                                                        TextOverflow.ellipsis,
                                                        style: TextStyle(
                                                          color: (chatRoomModel
                                                              .lastMessage
                                                              .toString() !=
                                                              "")
                                                              ? Colors.black
                                                              : Colors.blue,
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 2,),
                                      ],
                                    );
                                  } else {
                                    return Container(); // Don't show if fullname doesn't match search query
                                  }
                                } else {
                                  return Container();
                                }
                              } else {
                                return Container();
                              }
                            },
                          );
                        },
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(snapshot.error.toString()),
                      );
                    } else {
                      return Center(child: Text("No Chats"));
                    }
                  } else {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Colors.blue,
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: ClipOval(
        child: FloatingActionButton(
          elevation: 0,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SearchPage(
                  userModel: widget.userModel,
                  firebaseUser: widget.firebaseUser,
                ),
              ),
            );
          },
          backgroundColor: Colors.blue,
          child: Icon(
            Icons.search,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // Show Popup Menu with Delete and Cancel
  void _showPopupMenu(BuildContext context, ChatRoomModel chatRoomModel) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text('Delete', style: TextStyle(color: Colors.red),),
              ),
              onTap: () {
                Navigator.pop(context);
                // _deleteAllMessages(chatRoomModel.chatroomid!, widget.userModel.uid!);
              },
            ),
            ListTile(
              leading: Icon(Icons.cancel),
              title: Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text('Cancel'),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }
}



import 'dart:ui';
import 'package:auraq_publications/presentation/views/writers_workspace/post_card.dart';
import 'package:auraq_publications/presentation/views/writers_workspace/writers_workspace_model_class.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import 'edit_post_screen.dart';

class PublicationHub extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  PublicationHub({super.key, required this.userModel, required this.firebaseUser});

  @override
  State<PublicationHub> createState() => _PublicationHubState();
}

class _PublicationHubState extends State<PublicationHub> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    return StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(widget.firebaseUser.uid)
            .snapshots(),
        builder: (context, snapshot) {
          // Update user model if data exists
          if (snapshot.hasData && snapshot.data!.exists) {
            final userData = snapshot.data!.data() as Map<String, dynamic>;
            widget.userModel.fullname =
                userData['fullname'] ?? widget.userModel.fullname;
            widget.userModel.email = userData['email'] ?? widget.userModel.email;
            widget.userModel.profilepic =
                userData['profilepic'] ?? widget.userModel.profilepic;
          }
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.teal,
          elevation: 0,
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CreatePostScreen()),);

          }, child: Icon(Icons.post_add, color: Colors.white,),),
        backgroundColor: Colors.teal.shade50,
        appBar: AppBar(
          leading: IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => NavigationScreen(userModel: widget.userModel, firebaseUser: widget.firebaseUser)));
          }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
          backgroundColor: Colors.teal,
          title: Text('Writers Hub', style: TextStyle(color: Colors.white),),

          bottom: PreferredSize(
            preferredSize: Size.fromHeight(90),
            child: Container(
              margin: EdgeInsets.only(
                left: 10,
                right: 10,
                bottom: 10,
              ),
              decoration: BoxDecoration(
                color: Colors.teal.shade50.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TabBar(
                dividerHeight: 0, // ← THIS REMOVES THE GREY LINE
                indicator: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.teal.shade400, Colors.teal.shade600],
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                indicatorPadding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.zero,
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.teal.shade800,
                tabs: [
                  _buildTabItem(Icons.account_circle, "Your Content"),
                  _buildTabItem(Icons.public, "All Content"),
                ],
              ),
            ),
          ),
          actions: [

            GestureDetector(
              onTap: (){
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NavigationScreen(selectedIndex: 4, userModel: widget.userModel, firebaseUser:
                    widget.firebaseUser,),
                  ),
                      (route) => false,
                );
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0, bottom: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(41.5),
                  child: CachedNetworkImage(
                    width: 51,
                    height: 83,
                    imageUrl: widget.userModel.profilepic!,
                    fit: BoxFit.fill,
                    placeholder: (context, url) =>
                        Image.asset('assets/images/logo_two-removebg-preview.png'),
                    errorWidget: (context, url, error) =>
                        Image.asset('assets/images/logo_two-removebg-preview.png'),
                  ),
                ),
              ),
            )
          ],
        ),
        body: TabBarView(
          children: [
            if (user != null)
              _buildUserContent(user.uid)
            else
              _buildAuthWarning(),
            _buildAllContent(),
          ],
        ),
      ),
    );
        },
    );
  }

  Widget _buildTabItem(IconData icon, String text) {
    return Tab(
      height: 72,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16), // Inner content padding
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22),
            SizedBox(height: 4),
            Text(text,

                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthWarning() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.warning, size: 50, color: Colors.amber),
          SizedBox(height: 20),
          Text('Please login to view your content',
              style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildUserContent(String userId) {
    print('[DEBUG] Fetching posts for user: $userId');

    return RefreshIndicator(
      onRefresh: () async {
        await FirebaseFirestore.instance
            .collection('posts')
            .where('authorId', isEqualTo: userId)
            .orderBy('timestamp', descending: true)
            .get()
            .catchError((e) => print('Force refresh error: $e'));
      },
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('posts')
            .where('authorId', isEqualTo: userId)
            .orderBy('timestamp', descending: true) // 🔥 added this line
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            print('[FIREBASE ERROR] ${snapshot.error}');
            print('[STACK TRACE] ${snapshot.stackTrace}');
            return _buildErrorWidget(snapshot.error.toString());
          }

          if (!snapshot.hasData) {
            print('[DEBUG] No data received yet');
            return Center(child: CircularProgressIndicator());
          }

          print('[DEBUG] Received ${snapshot.data!.docs.length} posts');
          return _buildContentList(snapshot, showActions: true);
        },
      ),
    );
  }


  Widget _buildErrorWidget(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: Colors.red, size: 50),
          SizedBox(height: 20),
          Text('Error: $error', style: TextStyle(fontSize: 16)),
          SizedBox(height: 10),
          Text('Check console for details', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildAllContent() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('posts')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        return _buildContentList(snapshot, showActions: false);
      },
    );
  }

  Widget _buildContentList(AsyncSnapshot<QuerySnapshot> snapshot, {required bool showActions}) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return Center(child: CircularProgressIndicator());
    }

    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
      return Center(child: Text('No posts found'));
    }

    return ListView.builder(
      itemCount: snapshot.data!.docs.length,
      itemBuilder: (context, index) {
        Post post = Post.fromFirestore(snapshot.data!.docs[index]);
        return PostCard(
          userModel: widget.userModel,
          firebaseUser: widget.firebaseUser,
          post: post,
          showActions: showActions,
        );
      },
    );
  }
}
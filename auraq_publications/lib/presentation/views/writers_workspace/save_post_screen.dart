import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../model/user_model_chat.dart';
import 'post_detail_screen.dart';
import 'writers_workspace_model_class.dart';

class SavedPostsScreen extends StatefulWidget {
  final VoidCallback? onPostRemoved;
  final UserModelChat userModel;
  final User firebaseUser;
  const SavedPostsScreen({super.key,this.onPostRemoved, required this.firebaseUser, required this.userModel});

  @override
  _SavedPostsScreenState createState() => _SavedPostsScreenState();
}

class _SavedPostsScreenState extends State<SavedPostsScreen> {
  List<Post> savedPosts = [];
  List<Post> filteredPosts = [];
  String searchQuery = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSavedPosts();
  }

  Future<void> _loadSavedPosts() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('posts')
          .where('savedBy', arrayContains: user.uid)
          .get();

      setState(() {
        savedPosts = querySnapshot.docs
            .map((doc) => Post.fromFirestore(doc))
            .toList();
        filteredPosts = savedPosts;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error loading saved posts: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void updateSearch(String query) {
    setState(() {
      searchQuery = query;
      filteredPosts = savedPosts
          .where((post) =>
      post.title.toLowerCase().contains(query.toLowerCase()) ||
          post.authorName.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  Future<void> _removePost(Post post) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      // 1. Update Firestore
      await FirebaseFirestore.instance
          .collection('posts')
          .doc(post.id)
          .update({
        'saves': FieldValue.increment(-1),
        'savedBy': FieldValue.arrayRemove([user.uid]),
      });

      // 2. Update local UI state
      setState(() {
        savedPosts.remove(post);
        filteredPosts.remove(post);
      });

      // 3. Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Post removed from saved'),
          backgroundColor: Colors.teal,
        ),
      );

      // 4. Notify parent to refresh saved posts count
      if (widget.onPostRemoved != null) {
        widget.onPostRemoved!(); // ✅ Correctly placed
      }
    } catch (e) {
      // Handle errors
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error removing post: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _showDeleteConfirmation(Post post) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Remove Post'),
          content: const Text('Are you sure you want to remove this post from your saved items?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text(
                'Remove',
                style: TextStyle(color: Colors.red),
              ),
              onPressed: () {
                Navigator.of(context).pop();
                _removePost(post);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        title: const Text("Saved Posts", style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.teal,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: updateSearch,
              // style: const TextStyle(color: Colors.white),
              // decoration: InputDecoration(
              //   hintText: "Search posts...",
              //   hintStyle: const TextStyle(color: Colors.white70),
              //   prefixIcon: const Icon(Icons.search, color: Colors.white70),
              //   filled: true,
              //   fillColor: Colors.white12,
              //   border: OutlineInputBorder(
              //     borderRadius: BorderRadius.circular(8),
              //     borderSide: BorderSide.none,
              //   ),
              // ),
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.teal),
                hintText: "Search posts...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : filteredPosts.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bookmark_border, size: 60, color: Colors.black),
            const SizedBox(height: 16),
            Text(
              searchQuery.isEmpty
                  ? 'No saved posts yet'
                  : 'No posts found for "$searchQuery"',
              style: const TextStyle(color: Colors.black, fontSize: 18),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filteredPosts.length,
        itemBuilder: (context, index) {
          final post = filteredPosts[index];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                // Navigate to post detail screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PostDetailScreen(post: post,
                    userModel: widget.userModel,
                      firebaseUser: widget.firebaseUser,
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Post cover image
                    if (post.coverImage != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(
                          imageUrl: post.coverImage!,
                          width: 84,
                          height: 105,
                          fit: BoxFit.fill,
                          placeholder: (context, url) => Container(
                            width: 84,
                            height: 105,
                            color: Colors.black,
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: 84,
                            height: 105,
                            color: Colors.black,
                            child: const Icon(Icons.error),
                          ),
                        ),
                      )
                    else
                      Container(
                        width: 84,
                        height: 105,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.article,
                            color: Colors.white54),
                      ),
                    const SizedBox(width: 12),
                    // Post details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.title,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            post.authorName,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            post.content,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('MMM dd, yyyy').format(post.timestamp),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Remove button
                    IconButton(
                      icon: const Icon(Icons.bookmark_remove,
                          color: Colors.redAccent),
                      onPressed: () => _showDeleteConfirmation(post),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}



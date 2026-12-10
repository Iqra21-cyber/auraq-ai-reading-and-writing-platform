import 'package:auraq_publications/presentation/views/writers_workspace/post_detail_screen.dart';
import 'package:auraq_publications/presentation/views/writers_workspace/writers_workspace_model_class.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../../model/user_model_chat.dart';
import 'edit_post_screen.dart';

class PostCard extends StatefulWidget {
  final Post post;
  final bool showActions;
  final bool isLastItem;
  final UserModelChat userModel;
  final User firebaseUser;

  const PostCard({
    super.key,
    required this.post,
    required this.showActions,
    required this.userModel,
    required this.firebaseUser,
    this.isLastItem = false,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  void _viewPost(BuildContext context) async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PostDetailScreen(post: widget.post,
      userModel: widget.userModel,
        firebaseUser: widget.firebaseUser,
      )),
    );
    await FirebaseFirestore.instance
        .collection('posts')
        .doc(widget.post.id)
        .update({'views': FieldValue.increment(1)});
  }

  void _editPost(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreatePostScreen(existingPost: widget.post),
      ),
    );
  }

  Future<void> _sharePost() async {
    await Share.share('Check out this post: ${widget.post.title}\n${widget.post.content.substring(0, 100)}...');

    await FirebaseFirestore.instance
        .collection('posts')
        .doc(widget.post.id)
        .update({
      'shares': FieldValue.increment(1)
    });
  }
  bool _showCommentField = false;
  late Post _currentPost;
  final TextEditingController _commentController = TextEditingController();
  // Future<void> _submitComment() async {
  //   final commentText = _commentController.text.trim();
  //   if (commentText.isEmpty) return;
  //
  //   final user = FirebaseAuth.instance.currentUser;
  //   if (user == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text('Please login to comment')));
  //     return;
  //   }
  //
  //   try {
  //     final postRef = FirebaseFirestore.instance
  //         .collection('posts')
  //         .doc(widget.post.id);
  //
  //     final batch = FirebaseFirestore.instance.batch();
  //
  //     // Add comment to subcollection
  //     final commentRef = postRef.collection('comments').doc();
  //     batch.set(commentRef, {
  //       'content': commentText,
  //       'authorId': user.uid,
  //       'authorName': user.displayName ?? 'Anonymous',
  //       'authorAvatar': user.photoURL,
  //       'timestamp': DateTime.now(),
  //     });
  //
  //     // Update comment count
  //     batch.update(postRef, {'comments': FieldValue.increment(1)});
  //
  //     await batch.commit();
  //
  //     setState(() {
  //       _currentPost = _currentPost.copyWith(
  //           comments: _currentPost.comments + 1
  //       );
  //       _commentController.clear();
  //     });
  //
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Error submitting comment: ${e.toString()}')));
  //   }
  // }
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


  late Stream<DocumentSnapshot> _postStream;

  @override
  void initState() {
    super.initState();

    _currentPost = widget.post;
    _postStream = FirebaseFirestore.instance
        .collection('posts')
        .doc(widget.post.id)
        .snapshots(); // Real-time updates
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: _postStream,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          // Update local state when Firestore changes
          _currentPost = Post.fromFirestore(snapshot.data!);
        }

        return _buildActualCard(_currentPost);
      },
    );
  }


  Widget _buildActualCard(Post post){
    final user = FirebaseAuth.instance.currentUser;
    final isAuthor = user != null && user.uid == widget.post.authorId;
    return Column(
      children: [
        Card(
          color: Colors.white,
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: () => _viewPost(context),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Side - Author Info
                      Expanded(
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: post.authorProfileImage != null
                                  ? CachedNetworkImageProvider(post.authorProfileImage!)
                                  : AssetImage('assets/images/profileImg.png') as ImageProvider,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    post.authorName,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (post.about.isNotEmpty)
                                    Text(
                                      post.about.split('\n').first,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Right Side - Three Dot Menu
                      if (isAuthor)
                        Container(
                          alignment: Alignment.topCenter,
                          child: _buildThreeDotMenu(context),
                        ),
                    ],
                  ),
                  SizedBox(height: 5,),
                  if (post.coverImage != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: post.coverImage!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.fill,
                      ),
                    ),
                  const SizedBox(height: 16),
                  Text(
                    post.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    post.content.substring(0, 100) + '...',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInteractionRow(context, post),
                ],
              ),
            ),
          ),
        ),

      ],
    );

  }
  Widget _buildThreeDotMenu(BuildContext context) {
    return PopupMenuButton<String>(
      color: Colors.white,
      icon: const Icon(Icons.more_vert, color: Colors.black),
      onSelected: (value) {
        switch (value) {
          case 'edit':
            _editPost(context);
            break;
          case 'delete':
            _deletePost();
            break;
          case 'share':
            _sharePost();
            break;
        }
      },
      itemBuilder: (BuildContext context) => [
        const PopupMenuItem(
          value: 'share',
          child: Row(
            children: [
              Icon(Icons.share, size: 20),
              SizedBox(width: 8),
              Text('Share'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit, size: 20),
              SizedBox(width: 8),
              Text('Edit'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, color: Colors.red, size: 20),
              SizedBox(width: 8),
              Text('Delete', style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInteractionRow(BuildContext context,Post post) {
    return Column(
      children: [
        Card(
          color: Color(0xffF5F5F5),
          child: Container(
            padding: EdgeInsets.all(8),
            // decoration: BoxDecoration(
            //   color: Colors.teal.shade50,
            //   borderRadius: BorderRadius.circular(9),
            //
            // ),
            child: Row(
              children: [
                _buildInteractionButton(
                  icon: post.likedBy.contains(FirebaseAuth.instance.currentUser?.uid)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  count: post.likes,

                  color: Colors.red,
                  onPressed: () => _toggleLike(post),
                ),
                _buildInteractionButton(
                  icon: Icons.comment,
                  // count: widget.post.comments,
                  count: post.comments,
                  color: Colors.blue,
                  onPressed: () {
                    setState(() {
                      _showCommentField = !_showCommentField;
                    });
                  },
                ),
                _buildInteractionButton(
                  icon: Icons.share,
                  count:post.shares,

                  color: Colors.green,
                  onPressed: _sharePost,
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(Icons.remove_red_eye, color: Colors.black),
                    const SizedBox(width: 4),
                    Text(
                      post.views.toString(),

                      style: const TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (_showCommentField) _buildCommentInputField(),
      ],
    );
  }

  Widget _buildInteractionButton({
    required IconData icon,
    required int count,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Row(
        children: [
          IconButton(
            icon: Icon(icon, color: color),
            onPressed: onPressed,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          Text(
            count.toString(),
            style: TextStyle(color: color),
          ),
        ],
      ),
    );
  }

  Future<void> _toggleLike(Post post) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final postRef = FirebaseFirestore.instance.collection('posts').doc(post.id);
    if (post.likedBy.contains(user.uid)) {
      await postRef.update({
        'likes': FieldValue.increment(-1),
        'likedBy': FieldValue.arrayRemove([user.uid])
      });
    } else {
      await postRef.update({
        'likes': FieldValue.increment(1),
        'likedBy': FieldValue.arrayUnion([user.uid])
      });
    }
  }

  Future<void> _deletePost() async {
    await FirebaseFirestore.instance.collection('posts').doc(widget.post.id).delete();
  }
  Widget _buildCommentInputField() {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: TextFormField(
        controller: _commentController,
        autofocus: true,
        maxLines: 3,
        minLines: 1,
        decoration: InputDecoration(
          hintText: 'Write a comment...',
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          suffixIcon: IconButton(
            icon: Icon(Icons.send, color: Colors.blue.shade700),
            onPressed: () async {
              if (_commentController.text.trim().isEmpty) {
                setState(() => _showCommentField = false);
                return;
              }

              await _submitComment();
              setState(() => _showCommentField = false);
            },
          ),
        ),
      ),
    );
  }
}

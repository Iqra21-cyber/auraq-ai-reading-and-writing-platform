
import 'dart:io';
import 'package:auraq_publications/presentation/views/writers_workspace/writers_workspace_model_class.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreatePostScreen extends StatefulWidget {
  final Post? existingPost;
  const CreatePostScreen({super.key, this.existingPost});

  @override
  _CreatePostScreenState createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  String? _category;
  File? _imageFile;
  bool _isLoading = false;
  File? _profileImageFile;
  String? _profileImageUrl;
  final TextEditingController _aboutController = TextEditingController();

  Widget _buildImagePicker() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.blueGrey.withOpacity(0.3)),
        ),
        child: _imageFile != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.file(_imageFile!, fit: BoxFit.fill),
        )
            : widget.existingPost?.coverImage != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: CachedNetworkImage(
            imageUrl: widget.existingPost!.coverImage!,
            fit: BoxFit.fill,
            placeholder: (context, url) => Center(
              child: CircularProgressIndicator(),
            ),
          ),
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_photo_alternate,
                size: 40, color: Colors.blueGrey),
            SizedBox(height: 10),
            Text('Add Cover Image',
                style: TextStyle(color: Colors.blueGrey)),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1920,
      maxHeight: 1080,
    );

    if (pickedFile != null) {
      setState(() => _imageFile = File(pickedFile.path));
    }
  }
  Widget _buildProfileImagePicker() {
    return GestureDetector(
      onTap: _pickProfileImage,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blueGrey.withOpacity(0.3), width: 2),
        ),
        child: ClipOval(
          child: _profileImageFile != null
              ? Image.file(_profileImageFile!, fit: BoxFit.cover)
              : (_profileImageUrl != null
              ? CachedNetworkImage(
            imageUrl: _profileImageUrl!,
            fit: BoxFit.cover,
            placeholder: (context, url) => CircularProgressIndicator(),
          )
              : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_a_photo,
                  size: 40, color: Colors.blueGrey),
              SizedBox(height: 4),
              Text('Add Profile',
                  style: TextStyle(color: Colors.blueGrey, fontSize: 12)),
            ],
          )),
        ),
      ),
    );
  }


  Widget _buildAboutField() {
    return TextFormField(
      controller: _aboutController,
      maxLines: 5,
      maxLength: 500,
      decoration: InputDecoration(
        labelText: 'About yourself',
        alignLabelWithHint: true,
        prefixIcon: Icon(Icons.info, color: Colors.blue.shade700),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
        ),
        // Move buildCounter INSIDE InputDecoration
        counter: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              '${_aboutController.text.length}/500',
              style: TextStyle(
                color: _aboutController.text.length == 500
                    ? Colors.red
                    : Colors.blueGrey,
              ),
            ),
          ],
        ),
      ),
      validator: (v) => v!.isEmpty ? 'About yourself is required' : null,
      onChanged: (value) {
        setState(() {}); // Update the counter
      },
    );
  }
  Future<void> _pickProfileImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 800,
    );

    if (pickedFile != null) {
      setState(() => _profileImageFile = File(pickedFile.path));
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.existingPost != null) {
      _titleController.text = widget.existingPost!.title;
      _contentController.text = widget.existingPost!.content;
      _category = widget.existingPost!.category;
      _authorController.text = widget.existingPost!.authorName;
      _profileImageUrl = widget.existingPost!.authorProfileImage;
      _aboutController.text = widget.existingPost!.about;
    }
  }


  // Future<void> _submitPost() async {
  //   if (!_formKey.currentState!.validate()) return;
  //   if (_contentController.text.length < 100) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Content must be at least 100 characters')));
  //     return;
  //   }
  //   if (_imageFile == null && widget.existingPost?.coverImage == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Please upload a cover image')));
  //     return;
  //   }
  //
  //   setState(() => _isLoading = true);
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (context) => Center(child: CircularProgressIndicator()),
  //   );
  //
  //   try {
  //     String? imageUrl = widget.existingPost?.coverImage;
  //     String? profileImageUrl = widget.existingPost?.authorProfileImage;
  //     if (_imageFile != null) {
  //       final ref = FirebaseStorage.instance.ref().child(
  //           'post_covers/${DateTime.now().millisecondsSinceEpoch}');
  //       await ref.putFile(_imageFile!);
  //       imageUrl = await ref.getDownloadURL();
  //     }
  //     if (_profileImageFile != null) {
  //       final profileRef = FirebaseStorage.instance.ref()
  //           .child('profile_images/${DateTime.now().millisecondsSinceEpoch}');
  //       await profileRef.putFile(_profileImageFile!);
  //       profileImageUrl = await profileRef.getDownloadURL();
  //     }
  //
  //     final post = Post(
  //       id: widget.existingPost?.id ?? '',
  //       title: _titleController.text,
  //       content: _contentController.text,
  //       authorId: FirebaseAuth.instance.currentUser!.uid,
  //       authorName: _authorController.text,
  //       timestamp: widget.existingPost?.timestamp ?? DateTime.now(),
  //       category: _category!,
  //       coverImage: imageUrl,
  //       views: widget.existingPost?.views ?? 0,
  //       likes: widget.existingPost?.likes ?? 0,
  //       shares: widget.existingPost?.shares ?? 0,
  //       comments: widget.existingPost?.comments ?? 0,
  //       authorProfileImage: profileImageUrl,
  //       about: _aboutController.text,
  //     );
  //
  //     if (widget.existingPost == null) {
  //       await FirebaseFirestore.instance.collection('posts').add(post.toMap());
  //     } else {
  //       await FirebaseFirestore.instance
  //           .collection('posts')
  //           .doc(post.id)
  //           .update(post.toMap());
  //     }
  //
  //     Navigator.pop(context); // Close loading dialog
  //     _showSuccessDialog();
  //   } catch (e) {
  //     Navigator.pop(context); // Close loading dialog
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Error: ${e.toString()}')));
  //   } finally {
  //     setState(() => _isLoading = false);
  //   }
  // }
  Future<void> _submitPost() async {
    if (!_formKey.currentState!.validate()) return;
    if (_contentController.text.length < 100) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Content must be at least 100 characters')));
      return;
    }
    if (_imageFile == null && widget.existingPost?.coverImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please upload a cover image')));
      return;
    }

    // Show Terms and Conditions dialog first
    final acceptedTerms = await _showTermsDialog();
    if (!acceptedTerms) {
      return; // User didn't accept terms
    }

    setState(() => _isLoading = true);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(child: CircularProgressIndicator()),
    );

    try {
      String? imageUrl = widget.existingPost?.coverImage;
      String? profileImageUrl = widget.existingPost?.authorProfileImage;
      if (_imageFile != null) {
        final ref = FirebaseStorage.instance.ref().child(
            'post_covers/${DateTime.now().millisecondsSinceEpoch}');
        await ref.putFile(_imageFile!);
        imageUrl = await ref.getDownloadURL();
      }
      if (_profileImageFile != null) {
        final profileRef = FirebaseStorage.instance.ref()
            .child('profile_images/${DateTime.now().millisecondsSinceEpoch}');
        await profileRef.putFile(_profileImageFile!);
        profileImageUrl = await profileRef.getDownloadURL();
      }

      final post = Post(
        id: widget.existingPost?.id ?? '',
        title: _titleController.text,
        content: _contentController.text,
        authorId: FirebaseAuth.instance.currentUser!.uid,
        authorName: _authorController.text,
        timestamp: widget.existingPost?.timestamp ?? DateTime.now(),
        category: _category!,
        coverImage: imageUrl,
        views: widget.existingPost?.views ?? 0,
        likes: widget.existingPost?.likes ?? 0,
        shares: widget.existingPost?.shares ?? 0,
        comments: widget.existingPost?.comments ?? 0,
        authorProfileImage: profileImageUrl,
        about: _aboutController.text,
      );

      if (widget.existingPost == null) {
        await FirebaseFirestore.instance.collection('posts').add(post.toMap());
      } else {
        await FirebaseFirestore.instance
            .collection('posts')
            .doc(post.id)
            .update(post.toMap());
      }

      Navigator.pop(context); // Close loading dialog
      _showSuccessDialog();
    } catch (e) {
      Navigator.pop(context); // Close loading dialog
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')));
    } finally {
      setState(() => _isLoading = false);
    }
  }


  void _showSuccessDialog() {
    showDialog(

      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 10),
            Text('Success!'),
          ],
        ),
        content: Text('Post ${widget.existingPost == null ? 'published' : 'updated'} successfully'),
        actions: [
          TextButton(
            child: Text('OK'),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
          leading: IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back , color: Colors.white,)),
        title: Text(widget.existingPost == null ? 'Create New Post' : 'Edit Post', style: TextStyle(
          color: Colors.white,
        ),),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal.shade700, Colors.teal.shade400],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                _buildImagePicker(),
                SizedBox(height: 20),
                _buildInputField(
                  controller: _titleController,
                  label: 'Post Title',
                  icon: Icons.title,
                  validator: (v) => v!.isEmpty ? 'Title required' : null,
                ),
                SizedBox(height: 15),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildInputField(
                        controller: _authorController,
                        label: 'Author Name',
                        icon: Icons.person,
                        validator: (v) => v!.isEmpty ? 'Author name required' : null,
                      ),
                    ),
                    SizedBox(width: 10),
                    _buildProfileImagePicker(),
                  ],
                ),
                SizedBox(height: 15),
                _buildCategoryDropdown(),
                SizedBox(height: 15),
                _buildContentField(),
                SizedBox(height: 15),
                _buildAboutField(),
                SizedBox(height: 30),
                _buildPublishButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blue.shade700),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blueGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildCategoryDropdown() {
    return DropdownButtonFormField<String>(
      value: _category,
      decoration: InputDecoration(
        labelText: 'Category',
        prefixIcon: Icon(Icons.category, color: Colors.blue.shade700),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blueGrey),
        ),
      ),
      items: ['Story', 'Novel', 'Essay', 'Blog']
          .map((cat) => DropdownMenuItem(
        value: cat,
        child: Text(cat, style: TextStyle(fontSize: 16)),
      ))
          .toList(),
      onChanged: (value) => setState(() => _category = value),
      validator: (value) => value == null ? 'Category required' : null,
    );
  }
  Widget _buildContentField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _contentController,
          maxLines: 10,
          minLines: 5,
          maxLength: 5000, // Set your maximum length if needed
          decoration: InputDecoration(
            labelText: 'Content',
            alignLabelWithHint: true,
            prefixIcon: Padding(
              padding: EdgeInsets.only(bottom: 100),
              child: Icon(Icons.edit_note, color: Colors.blue.shade700),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
            ),
            // Remove default counter
            counterText: '',
          ),
          validator: (v) {
            if (v == null || v.isEmpty) {
              return 'Content required';
            }
            if (v.length < 100) {
              return 'Content must be at least 100 characters';
            }
            return null;
          },
          onChanged: (value) {
            setState(() {}); // To update the counter
          },
        ),
        // Custom counter positioned at bottom right
        Align(
          alignment: Alignment.bottomRight,
          child: Container(
            margin: EdgeInsets.only(top: 4),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
                children: [
                  TextSpan(
                    text: '${_contentController.text.length}',
                    style: TextStyle(
                      color: _contentController.text.length < 100
                          ? Colors.red
                          : Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(text: '/100 '),
                  TextSpan(
                    text: 'Minimum',
                    style: TextStyle(
                      color: _contentController.text.length < 100
                          ? Colors.red
                          : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPublishButton() {
    return ElevatedButton.icon(
      icon: Icon(Icons.upload, color: Colors.white),
      label: Text(
        widget.existingPost == null ? 'PUBLISH NOW' : 'UPDATE POST',

        style: TextStyle(
            color: Colors.white,
            fontSize: 16, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        padding: EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)),
        elevation: 5,
        shadowColor: Colors.blue.shade100,
      ),
      onPressed: _isLoading ? null : _submitPost,
    );
  }



  Future<bool> _showTermsDialog() async {
    bool isAgreed = false;

    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              insetPadding: EdgeInsets.all(20),
              contentPadding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              content: SingleChildScrollView(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header Section
                      Container(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Text(
                              "📜 Terms & Conditions",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Read carefully before using the app!",
                              style: TextStyle(color: Colors.black87),
                            ),
                          ],
                        ),
                      ),

                      // Terms Content
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            _buildTermTile("1. 📌 Overview", "Auraq Publications is a platform for creative storytelling."),
                            _buildTermTile("2. ❌ Prohibited Content", "Includes illegal, harmful, or misleading content."),
                            _buildTermTile("3. 🚫 Violations", "Actions taken for violations include warnings and bans."),
                            _buildTermTile("4. 📩 Reporting", "Users can report content that breaks the rules."),
                            _buildTermTile("5. ⚖️ Ownership", "Creators retain ownership but grant licensing."),
                          ],
                        ),
                      ),

                      // Checkbox & Buttons
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  value: isAgreed,
                                  onChanged: (value) {
                                    setState(() {
                                      isAgreed = value!;
                                    });
                                  },
                                  activeColor: Colors.green,
                                  checkColor: Colors.white,
                                  fillColor: MaterialStateProperty.resolveWith((states) {
                                    if (states.contains(MaterialState.selected)) {
                                      return Colors.green;
                                    }
                                    return Colors.white;
                                  }),
                                ),
                                Expanded(
                                  child: Text(
                                    "I have read and accept the terms & conditions.",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, false);
                                    },
                                    style: TextButton.styleFrom(
                                      backgroundColor: Colors.grey[300],
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      padding: EdgeInsets.symmetric(vertical: 14),
                                    ),
                                    child: Text(
                                      "Decline",
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: TextButton(
                                    onPressed: isAgreed
                                        ? () {
                                      Navigator.pop(context, true);
                                    }
                                        : null,
                                    style: TextButton.styleFrom(
                                      backgroundColor: isAgreed ? Colors.green : Colors.grey,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      padding: EdgeInsets.symmetric(vertical: 14),
                                    ),
                                    child: Text(
                                      "Accept",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    ) ?? false;
  }

  Widget _buildTermTile(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            SizedBox(height: 5),
            Text(
              desc,
              style: TextStyle(color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
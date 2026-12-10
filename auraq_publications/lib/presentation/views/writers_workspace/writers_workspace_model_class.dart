import 'package:cloud_firestore/cloud_firestore.dart';

// class Post {
//
//   String id;
//   String title;
//   String content;
//   String authorId;
//   String authorName;
//   DateTime timestamp;
//   int views;
//   int likes;
//   String category;
//   List<String> likedBy;
//   String? coverImage;
//
//
//   Post({
//     required this.id,
//     required this.title,
//     required this.content,
//     required this.authorId,
//     required this.authorName,
//     required this.timestamp,
//     this.views = 0,
//     this.likes = 0,
//     required this.category,
//     this.likedBy = const [],
//     this.coverImage,
//   });
//
//   factory Post.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//
//     return Post(
//       id: doc.id,
//       title: data['title'] ?? 'Untitled', // Handle null title
//       content: data['content'] ?? '', // Handle null content
//       authorId: data['authorId'] ?? 'unknown_author', // Handle null author
//       authorName: data['authorName'] ?? 'Anonymous', // Handle anonymous
//       timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
//       views: (data['views'] as int?) ?? 0,
//       likes: (data['likes'] as int?) ?? 0,
//       category: data['category'] ?? 'General',
//       likedBy: List<String>.from(data['likedBy'] ?? []),
//       coverImage: data['coverImage'] as String?,
//     );
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       'title': title,
//       'content': content,
//       'authorId': authorId,
//       'authorName': authorName,
//       'timestamp': timestamp,
//       'views': views,
//       'likes': likes,
//       'category': category,
//       'likedBy': likedBy,
//       'coverImage': coverImage,
//     };
//   }
// }

class Post {


  String id;
  String title;
  String content;
  String authorId;
  String authorName;
  DateTime timestamp;
  int views;
  int likes;
  String category;
  List<String> likedBy;
  String? coverImage;
  final int shares;
  final int comments;
  final String? authorProfileImage; // Add this
  final String about;


  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.authorId,
    required this.authorName,
    required this.timestamp,
    this.views = 0,
    this.likes = 0,
    required this.category,
    this.likedBy = const [],
    this.coverImage,
    required this.shares,
    required this.comments,
    this.authorProfileImage,
    required this.about,
  });

  // factory Post.fromFirestore(DocumentSnapshot doc) {
  //   Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //   return Post(
  //     id: doc.id,
  //     title: data['title'] ?? 'Untitled', // Handle null title
  //     content: data['content'] ?? '', // Handle null content
  //     authorId: data['authorId'] ?? 'unknown_author', // Handle null author
  //     authorName: data['authorName'] ?? 'Anonymous', // Handle anonymous
  //     about: data['about'] ?? 'Stranger', // Handle anonymous
  //     timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
  //     views: (data['views'] as int?) ?? 0,
  //     likes: (data['likes'] as int?) ?? 0,
  //     category: data['category'] ?? 'General',
  //     likedBy: List<String>.from(data['likedBy'] ?? []),
  //     coverImage: data['coverImage'] as String?,
  //     authorProfileImage: data['authorProfileImage'] as String?,
  //     shares: data['shares'] ?? 0,
  //     comments: data['comments'] ?? 0,
  //   );
  // }
  factory Post.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    return Post(
      id: doc.id,
      title: data['title']?.toString() ?? 'Untitled',
      content: data['content']?.toString() ?? '',
      authorId: data['authorId']?.toString() ?? 'unknown_author',
      authorName: data['authorName']?.toString() ?? 'Anonymous',
      about: data['about']?.toString() ?? 'Stranger',
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      views: (data['views'] as int?) ?? 0,
      likes: (data['likes'] as int?) ?? 0,
      shares: (data['shares'] as int?) ?? 0,
      comments: (data['comments'] as int?) ?? 0,
      category: data['category']?.toString() ?? 'General',
      likedBy: List<String>.from(data['likedBy'] ?? []),
      coverImage: data['coverImage']?.toString(),
      authorProfileImage: data['authorProfileImage']?.toString(),
    );
  }



  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'authorId': authorId,
      'authorName': authorName,
      'timestamp': timestamp,
      'views': views,
      'likes': likes,
      'category': category,
      'likedBy': likedBy,
      'coverImage': coverImage,
      'shares': shares,
      'comments': comments,
      'authorProfileImage': authorProfileImage, // Add this
      'about': about,
    };
  }
  Post copyWith({
    String? id,
    String? title,
    String? content,
    String? authorId,
    String? authorName,
    DateTime? timestamp,
    String? category,
    String? coverImage,
    int? views,
    int? likes,
    int? shares,
    int? comments,
    String? authorProfileImage,
    String? about,
  }) {
    return Post(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      timestamp: timestamp ?? this.timestamp,
      category: category ?? this.category,
      coverImage: coverImage ?? this.coverImage,
      views: views ?? this.views,
      likes: likes ?? this.likes,
      shares: shares ?? this.shares,
      comments: comments ?? this.comments,
      authorProfileImage: authorProfileImage ?? this.authorProfileImage,
      about: about ?? this.about,
    );
  }


}
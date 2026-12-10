
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'followed_authors.dart';

class Review {
  final String userName;
  final String userImage;
  final String comment;
  final double rating;
  final String timeAgo;
  final String? reviewImage;
  final bool hasImage;

  const Review({
    required this.userName,
    required this.userImage,
    required this.comment,
    required this.rating,
    required this.timeAgo,
    this.reviewImage,
    this.hasImage = false,
  });

  Map<String, dynamic> toJson() => {
    'userName': userName,
    'userImage': userImage,
    'comment': comment,
    'rating': rating,
    'timeAgo': timeAgo,
    'reviewImage': reviewImage,
    'hasImage': hasImage,
  };

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      userName: json['userName'],
      userImage: json['userImage'],
      comment: json['comment'],
      rating: (json['rating'] as num).toDouble(),
      timeAgo: json['timeAgo'],
      reviewImage: json['reviewImage'],
      hasImage: json['hasImage'] ?? false,
    );
  }
}
class Author {
  String whatsapp;
  final List<Review> reviews;
  String telegram;
  String chatLink;
  String giftLink;
  final String coverImage;
  final String name;
  final String image;
  final String bio;
  final int views;
  final int likes;
  final int followers;
  final String nationality;
  final int publishedBooks;
  final String phone;
  final List<String> genres;
  final List<Book> books;
  final double rating;
  final List<String> awards;
  final String id;
  final String website;
  final String facebook;
  final String instagram;
  final String twitter;
  final String linkedin;
  final String tiktok;
  final String youtube;
  final String goodreads;

  Author({
    required this.reviews,
    required this.giftLink,
    required this.chatLink,
    required this.whatsapp,
    required this.telegram,
    required this.coverImage,
    required this.name,
    required this.image,
    required this.bio,
    required this.phone,
    required this.nationality,
    required this.publishedBooks,
    required this.genres,
    required this.books,
    required this.rating,
    required this.awards,
    required this.id,
    required this.views,
    required this.followers,
    required this.likes,
    required this.website,
    required this.facebook,
    required this.instagram,
    required this.twitter,
    required this.linkedin,
    required this.youtube,
    required this.tiktok,
    required this.goodreads,
  });

  Map<String, dynamic> toJson() => {
    'whatsapp': whatsapp,
    'reviews': reviews.map((x) => x.toJson()).toList(),
    'telegram': telegram,
    'chatLink': chatLink,
    'giftLink': giftLink,
    'coverImage': coverImage,
    'name': name,
    'image': image,
    'bio': bio,
    'views': views,
    'likes': likes,
    'followers': followers,
    'nationality': nationality,
    'publishedBooks': publishedBooks,
    'phone': phone,
    'genres': genres,
    'books': books.map((x) => x.toJson()).toList(),
    'rating': rating,
    'awards': awards,
    'id': id,
    'website': website,
    'facebook': facebook,
    'instagram': instagram,
    'twitter': twitter,
    'linkedin': linkedin,
    'tiktok': tiktok,
    'youtube': youtube,
    'goodreads': goodreads,
  };

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      whatsapp: json['whatsapp'],
      reviews: (json['reviews'] as List<dynamic>)
          .map((x) => Review.fromJson(x))
          .toList(),
      telegram: json['telegram'],
      chatLink: json['chatLink'],
      giftLink: json['giftLink'],
      coverImage: json['coverImage'],
      name: json['name'],
      image: json['image'],
      bio: json['bio'],
      views: json['views'],
      likes: json['likes'],
      followers: json['followers'],
      nationality: json['nationality'],
      publishedBooks: json['publishedBooks'],
      phone: json['phone'],
      genres: List<String>.from(json['genres']),
      books: (json['books'] as List<dynamic>)
          .map((x) => Book.fromJson(x))
          .toList(),
      rating: json['rating']?.toDouble() ?? 0.0,
      awards: List<String>.from(json['awards']),
      id: json['id'],
      website: json['website'],
      facebook: json['facebook'],
      instagram: json['instagram'],
      twitter: json['twitter'],
      linkedin: json['linkedin'],
      tiktok: json['tiktok'],
      youtube: json['youtube'],
      goodreads: json['goodreads'],
    );
  }
}
class Book {
  final String title;
  final String cover;
  final int year;

  Book({
    required this.title,
    required this.cover,
    required this.year,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'cover': cover,
    'year': year,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'],
      cover: json['cover'],
      year: json['year'],
    );
  }
}
final authors = [
  Author(
    reviews: [
      Review(
        userName: "Robert Langdon Fan",
        userImage: "assets/images/actor-matt-damon-166137_large.jpg",
        comment: "Dan Brown’s novels are packed with suspense and historical intrigue. Can't put them down!",
        rating: 5.0,
        timeAgo: "1 week ago",
        reviewImage: "assets/images/review_dance.jpg",
        hasImage: true,
      ),
      Review(
        userName: "MysterySeeker101",
        userImage: "assets/images/seeker.jpg",
        comment: "Perfect mix of puzzles, action, and secrets. Dan Brown keeps readers on edge.",
        rating: 4.7,
        timeAgo: "5 days ago",
      ),
    ],
    id: "3",
    name: "Dan Brown",
    image: "assets/images/dan_image.jpg",
    bio: "Dan Brown is an American author best known for his thriller novels that combine codes, symbols, and conspiracies. "
        "His most famous work, *The Da Vinci Code*, sparked global intrigue and sold millions of copies worldwide.",
    nationality: "American",
    publishedBooks: 8,
    phone: "+1 617-555-3344",
    genres: ["Thriller", "Mystery", "Conspiracy Fiction"],
    rating: 4.8,
    coverImage: "assets/images/dan_brown_cover.jpg",
    website: "https://www.danbrown.com",
    facebook: "https://www.facebook.com/DanBrown",
    instagram: "https://www.instagram.com/authordanbrown",
    twitter: "https://twitter.com/authordanbrown",
    linkedin: "https://www.linkedin.com/in/danbrown-author",
    youtube: "https://www.youtube.com/@DanBrownBooks",
    tiktok: "https://www.tiktok.com/@danbrownbooks",
    // whatsapp: "https://wa.me/16175553344",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    // chatLink: "https://www.danbrown.com/contact",

    telegram: "https://t.me/danbrownfans",
    giftLink: "https://shop.danbrown.com",
    goodreads: "https://www.goodreads.com/author/show/630.Dan_Brown",
    views: 220,
    likes: 180,
    followers: 160,
    awards: [
      "Book Sense Book of the Year",
      "British Book Awards",
    ],
    books: [
      Book(title: "The Da Vinci Code", cover: "assets/images/dan.jpg", year: 2003),
      Book(title: "Angels & Demons", cover: "assets/images/angles.jpg", year: 2000),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "Emma Watson",
        userImage: "assets/images/ema.jpg",
        comment: "Rowling's wizarding world shaped my childhood! The depth of characters is unparalleled.",
        rating: 5.0,
        timeAgo: "1 week ago",
        reviewImage: "assets/images/hp_set.jpg",
        hasImage: true,
      ),
      Review(
        userName: "BookLover92",
        userImage: "assets/images/lover.jpg",
        comment: "Masterful storytelling that transcends age barriers. Every re-read reveals new layers!",
        rating: 4.8,
        timeAgo: "3 days ago",
      ),
    ],
    id: "1",
    name: "J.K. Rowling",
    image: "assets/images/rowling.jpg",
    bio: "Joanne Rowling, best known by her pen name J.K. Rowling, is a British "
        "author and philanthropist. She is best known for writing the Harry Potter "
        "fantasy series, which has won multiple awards and sold more than 500 million "
        "copies, becoming the best-selling book series in history.",
    nationality: "British",
    publishedBooks: 24,
    phone: "+44 20 8741 0777",
    genres: ["Fantasy", "Fiction", "Drama"],
    rating: 4.9,
    coverImage: "assets/images/bannerbook.jpg",
    website: "https://www.jkrowling.com",
    facebook: "https://www.facebook.com/JKRowlingAuthor",
    instagram: "https://www.instagram.com/jkrowling_official",
    twitter: "https://twitter.com/jk_rowling",
    linkedin: "https://www.linkedin.com/in/jkrowling",
    youtube: "https://www.youtube.com/@jkrowling",
    tiktok: "https://www.tiktok.com/@jkrowling",

    telegram: "https://t.me/jkrowlingofficial",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    giftLink: "https://shop.harrypottershop.com",
    goodreads: "https://www.goodreads.com/author/show/1077326.J_K_Rowling",
    views: 150,
    likes: 120,
    followers: 95,
    awards: [
      "Hugo Award",
      "British Book Awards",
      "Locus Award",

    ],
    books: [
      Book(title: "Harry Potter and the Philosopher's Stone", cover: "assets/images/harrypotter.jpg", year: 1997),
      Book(title: "The Casual Vacancy", cover: "assets/images/vacancy.jpg", year: 2012),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "Game of Thrones Fan",
        userImage: "assets/images/game.jpeg",
        comment: "Martin's world-building is phenomenal! The political intrigue keeps you hooked for hours.",
        rating: 4.7,
        timeAgo: "2 days ago",
        reviewImage: "assets/images/iron_throne.jpeg",
        hasImage: true,
      ),
    ],
    id: "2",
    name: "George R.R. Martin",
    image: "assets/images/martin.jpg",
    bio: "American novelist best known for A Song of Ice and Fire series. Multiple Hugo and Nebula Award winner.",
    nationality: "American",
    publishedBooks: 27,
    phone: "+1 505-555-0199",
    genres: ["Fantasy", "Science Fiction"],
    rating: 4.8,
    coverImage: "assets/images/bannerbook.jpg",
    website: "https://georgerrmartin.com",
    facebook: "https://www.facebook.com/GeorgeRRMartinOfficial",
    instagram: "https://www.instagram.com/grrmspeaking",
    twitter: "https://twitter.com/GRRMspeaking",
    linkedin: "https://www.linkedin.com/in/george-r-r-martin-23456789",
    youtube: "https://www.youtube.com/user/GeorgeRRMartin",
    tiktok: "https://www.tiktok.com/@grrmspeaking",
    whatsapp: "https://wa.me/15055550199",
    telegram: "https://t.me/grrmnews",
    chatLink: "https://georgerrmartin.com/contact",
    giftLink: "https://www.randomhousebooks.com/author/1183/george-r-r-martin",
    goodreads: "https://www.goodreads.com/author/show/346732.George_R_R_Martin",
    views: 200,
    likes: 180,
    followers: 150,
    awards: ["Hugo Award", "Nebula Award"],
    books: [
      Book(title: "A Game of Thrones", cover: "assets/images/gameofthrone.jpg", year: 1996),
      Book(title: "Fire & Blood", cover: "assets/images/fire_blood.jpg", year: 2018),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "Game of Thrones Fan",
        userImage: "assets/images/game.jpeg",
        comment: "Martin's world-building is phenomenal! The political intrigue keeps you hooked for hours.",
        rating: 4.7,
        timeAgo: "2 days ago",
        reviewImage: "assets/images/iron_throne.jpeg",
        hasImage: true,
      ),
    ],
    id: "3",
    name: "Agatha Christie",
    image: "assets/images/christie.jpg",
    bio: "The Queen of Mystery, best-selling novelist of all time. Creator of Hercule Poirot and Miss Marple.",
    nationality: "British",
    publishedBooks: 66,
    phone: "+44 20 7946 0555",
    genres: ["Mystery", "Crime"],
    rating: 4.7,
    coverImage: "assets/images/bannerbook.jpg",
    website: "https://www.agathachristie.com",
    facebook: "https://www.facebook.com/AgathaChristieOfficial",
    instagram: "https://www.instagram.com/agathachristieofficial",
    twitter: "https://twitter.com/agathachristie",
    linkedin: "https://www.linkedin.com/company/agatha-christie-limited",
    youtube: "https://www.youtube.com/user/agathachristieltd",
    tiktok: "https://www.tiktok.com/@agathachristieofficial",

    telegram: "https://t.me/agathachristieofficial",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    giftLink: "https://shop.agathachristie.com",
    goodreads: "https://www.goodreads.com/author/show/123715.Agatha_Christie",
    views: 180,
    likes: 160,
    followers: 130,
    awards: ["Edgar Award", "Mystery Writers of America Grand Master"],
    books: [
      Book(title: "Murder on the Orient Express", cover: "assets/images/aghata.jpg", year: 1934),
      Book(title: "And Then There Were None", cover: "assets/images/none.jpg", year: 1939),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "Game of Thrones Fan",
        userImage: "assets/images/game.jpeg",
        comment: "Martin's world-building is phenomenal! The political intrigue keeps you hooked for hours.",
        rating: 4.7,
        timeAgo: "2 days ago",
        reviewImage: "assets/images/iron_throne.jpeg",
        hasImage: true,
      ),
    ],
    id: "4",
    name: "Ernest Hemingway",
    image: "assets/images/emest.jpeg",
    bio: "Nobel Prize-winning American novelist known for terse prose style. Key works include The Old Man and the Sea.",
    nationality: "American",
    publishedBooks: 10,
    phone: "+1 305-555-0199",
    genres: ["Literary Fiction", "Adventure"],
    rating: 4.5,
    coverImage: "assets/images/bannerbook.jpg",
    website: "https://www.hemingwaysociety.org",
    facebook: "https://www.facebook.com/ErnestHemingwayAuthor",
    instagram: "https://www.instagram.com/ernesthemingway",
    twitter: "https://twitter.com/Hemingway",
    linkedin: "https://www.linkedin.com/company/hemingway-society",
    youtube: "https://www.youtube.com/user/HemingwaySociety",
    tiktok: "https://www.tiktok.com/@hemingwayofficial",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    telegram: "https://t.me/hemingwaynews",

    giftLink: "https://www.simonandschuster.com/authors/Ernest-Hemingway/2126",
    goodreads: "https://www.goodreads.com/author/show/1455.Ernest_Hemingway",
    views: 220,
    likes: 200,
    followers: 180,
    awards: ["Nobel Prize in Literature", "Pulitzer Prize"],
    books: [
      Book(title: "The Old Man and the Sea", cover: "assets/images/oldman.jpeg", year: 1952),
      Book(title: "A Farewell to Arms", cover: "assets/images/firewall.jpg", year: 1929),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "Game of Thrones Fan",
        userImage: "assets/images/game.jpeg",
        comment: "Martin's world-building is phenomenal! The political intrigue keeps you hooked for hours.",
        rating: 4.7,
        timeAgo: "2 days ago",
        reviewImage: "assets/images/iron_throne.jpeg",
        hasImage: true,
      ),
    ],
    id: "5",
    name: "Haruki Murakami",
    image: "assets/images/haroki.jpg",
    bio: "Japanese writer blending magical realism with postmodern themes. Translated into 50 languages worldwide.",
    nationality: "Japanese",
    publishedBooks: 14,
    phone: "+81 3-5555-0199",
    genres: ["Magical Realism", "Surrealism"],
    rating: 4.6,
    coverImage: "assets/images/banner_haruki.jpg",
    website: "https://www.harukimurakami.com",
    facebook: "https://www.facebook.com/harukimurakauriauthor",
    instagram: "https://www.instagram.com/harukimurakami_author",
    twitter: "https://twitter.com/HarukiMurakami",
    linkedin: "https://www.linkedin.com/company/haruki-murakami",
    youtube: "https://www.youtube.com/user/HarukiMurakamiCH",
    tiktok: "https://www.tiktok.com/@harukimurakami",

    telegram: "https://t.me/murakamiofficial",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    giftLink: "https://www.penguinrandomhouse.com/authors/16653/haruki-murakami",
    goodreads: "https://www.goodreads.com/author/show/3354.Haruki_Murakami",
    views: 170,
    likes: 150,
    followers: 120,
    awards: ["Franz Kafka Prize", "World Fantasy Award"],
    books: [
      Book(title: "Norwegian Wood", cover: "assets/images/wood.jpg", year: 1987),
      Book(title: "1Q84", cover: "assets/images/1q84.jpg", year: 2009),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "FantasyWorldFan",
        userImage: "assets/images/lover_tolkie.jpg",
        comment: "Tolkien created a world so immersive that it still shapes the genre today. Pure brilliance!",
        rating: 5.0,
        timeAgo: "3 weeks ago",
        reviewImage: "assets/images/lotr_rev.jpeg",
        hasImage: true,
      ),
      Review(
        userName: "MiddleEarthLover",
        userImage: "assets/images/middle.jpg",
        comment: "Epic storytelling, deep lore, and unforgettable characters. Tolkien is the father of fantasy.",
        rating: 4.9,
        timeAgo: "1 week ago",
      ),
    ],
    id: "5",
    name: "J.R.R. Tolkien",
    image: "assets/images/tolkien_img.png",
    bio: "John Ronald Reuel Tolkien was an English writer, philologist, and academic. "
        "He is best known for authoring *The Hobbit* and *The Lord of the Rings* trilogy, "
        "pioneering the modern fantasy genre and constructing a richly detailed mythical universe.",
    nationality: "British",
    publishedBooks: 30,
    phone: "+44 208 123 4567",
    genres: ["Fantasy", "Mythology", "Adventure"],
    rating: 5.0,
    coverImage: "assets/images/cover_tolkien.jpg",
    website: "https://www.tolkienestate.com",
    facebook: "https://www.facebook.com/jrrtolkien",
    instagram: "https://www.instagram.com/tolkien",
    twitter: "https://twitter.com/tolkien",
    linkedin: "https://www.linkedin.com/in/jrrtolkienlegacy",
    youtube: "https://www.youtube.com/@tolkienworld",
    tiktok: "https://www.tiktok.com/@jrrtolkien",
    whatsapp: "https://wa.me/923207539323",
    telegram: "https://t.me/tolkienfans",
    chatLink: "https://www.tolkienestate.com/contact",
    giftLink: "https://shop.middleearth.com",
    goodreads: "https://www.goodreads.com/author/show/656983.J_R_R_Tolkien",
    views: 400,
    likes: 370,
    followers: 340,
    awards: [
      "International Fantasy Award",
      "Prometheus Hall of Fame Award",
    ],
    books: [
      Book(title: "The Lord of the Rings", cover: "assets/images/lotr.jpg", year: 1954),
      Book(title: "The Hobbit", cover: "assets/images/HOBB.jpg", year: 1937),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "احمد فراز",
        userImage: "assets/images/ahmed.jpg",
        comment: "غالب کی شاعری انسان کو اس کے اپنے وجود سے روشناس کراتی ہے۔ ہر شعر ایک مکمل فلسفہ!",
        rating: 5.0,
        timeAgo: "1 ماہ پہلے",
        reviewImage: "assets/images/ghalib_cover.jpg",
        hasImage: true,
      ),
      Review(
        userName: "شبنم شکیل",
        userImage: "assets/images/shabanum.jpg",
        comment: "اردو غزل کو غالب نے جو بلندیاں بخشیں، وہ آج تک کوئی دوسرا شاعر نہ دے سکا۔",
        rating: 4.9,
        timeAgo: "2 ہفتے پہلے",
      ),
    ],
    id: "6",
    name: "مرزا اسد اللہ خان غالب",
    image: "assets/images/mirzaghalib.jpg",
    bio: "اردو شاعری کے عظیم ستارے، غزل کو نئی بلندیوں تک پہنچانے والے۔ مغلیہ سلطنت کے آخری عہد کے نمائندہ شاعر۔",
    nationality: "بھارتی",
    publishedBooks: 15,
    phone: "+92 300 123 4567",
    genres: ["شاعری", "خطوط"],
    rating: 4.9,
    coverImage: "assets/images/ghalib_cover2.jpg",
    website: "https://www.rekhta.org/poets/mirza-ghalib",
    facebook: "https://www.facebook.com/GhalibOfficial",
    instagram: "https://www.instagram.com/mirza_ghalib",
    twitter: "https://twitter.com/GhalibPoetry",
    linkedin: "https://www.linkedin.com/in/mirza-ghalib-123456",
    youtube: "https://www.youtube.com/c/GhalibPoetry",
    tiktok: "https://www.tiktok.com/@ghalib_poetry",

    telegram: "https://t.me/ghalibpoetry",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    giftLink: "https://www.urdubooks.com/ghalib",
    goodreads: "https://www.goodreads.com/author/show/123456.Mirza_Ghalib",
    views: 500,
    likes: 450,
    followers: 400,
    awards: ["نگار ایوارڈ", "صدارتی اعزاز"],
    books: [
      Book(title: "دیوانِ غالب", cover: "assets/images/dewan_ghalib.jpeg", year: 1841),
      Book(title: "خطوطِ غالب", cover: "assets/images/khatoot.jpg", year: 1869),
    ],

  ),
  Author(
    reviews: [
      Review(
        userName: "فیض احمد فیض",
        userImage: "assets/images/faiz.jpg",
        comment: "اقبال کی شاعری انسان کو خودی کے رازوں سے آشنا کرتی ہے، ایک روحانی سفر کی مانند۔",
        rating: 5.0,
        timeAgo: "2 ماہ پہلے",
        reviewImage: "assets/images/cover_review_iqbal.jpg",
        hasImage: true,
      ),
      Review(
        userName: "جون ایلیا",
        userImage: "assets/images/jaun.jpg",
        comment: "فلسفہ اور شاعری کا امتزاج، اقبال کی تحریریں آج بھی دل و دماغ کو جھنجھوڑ دیتی ہیں۔",
        rating: 4.8,
        timeAgo: "3 ہفتے پہلے",
      ),
    ],
    id: "7",
    name: "علامہ محمد اقبال",
    image: "assets/images/allama_iqbal.jpg",
    bio: "شاعرِ مشرق، مفکرِ پاکستان اور ایک عظیم فلسفی شاعر جنہوں نے مسلمانوں کو خوابِ خودی دکھایا۔",
    nationality: "پاکستانی",
    publishedBooks: 20,
    phone: "+92 300 765 4321",
    genres: ["فلسفہ", "شاعری", "اسلامی فکر"],
    rating: 5.0,
    coverImage: "assets/images/iqbal_grave.jpg",
    website: "https://www.allamaiqbal.com",
    facebook: "https://www.facebook.com/IqbalOfficial",
    instagram: "https://www.instagram.com/allama.iqbal",
    twitter: "https://twitter.com/IqbalThoughts",
    linkedin: "https://www.linkedin.com/in/allama-iqbal-789101",
    youtube: "https://www.youtube.com/c/IqbalPoetry",
    tiktok: "https://www.tiktok.com/@iqbalpoetry",

    telegram: "https://t.me/iqbalthoughts",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    giftLink: "https://www.urdubooks.com/iqbal",
    goodreads: "https://www.goodreads.com/author/show/456789.Allama_Iqbal",
    views: 1000,
    likes: 950,
    followers: 900,
    awards: ["ستارہ امتیاز", "نشان پاکستان"],
    books: [
      Book(title: "بانگِ درا", cover: "assets/images/bang_dra.jpeg", year: 1924),
      Book(title: "بالِ جبریل", cover: "assets/images/1320-Bal-e-Jibrael.jpg", year: 1935),
      Book(title: "ضربِ کلیم", cover: "assets/images/zrb_kaleem.jpg", year: 1936),
      Book(title: "کلیات اقبال", cover: "assets/images/kulyat_e_iqbal.jpg", year: 1937),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "علی سردار جعفری",
        userImage: "assets/images/ali.jpg",
        comment: "منٹو کے افسانوں میں سماج کی وہ تصویر کشی ملتی ہے جو ہمیں اپنے آپ سے متعارف کراتی ہے۔",
        rating: 4.8,
        timeAgo: "5 دن پہلے",
        reviewImage: "assets/images/cover_manto.jpg",
        hasImage: true,
      ),
      Review(
        userName: "نئی نسل کا قاری",
        userImage: "assets/images/book_lover.jpg",
        comment: "ٹوبہ ٹیک سنگھ پڑھ کر رونے پر مجبور ہو گیا۔ منٹو کی کہانیاں آج بھی اتنی ہی متعلقہ ہیں!",
        rating: 4.7,
        timeAgo: "1 گھنٹہ پہلے",
      ),
    ],
    id: "7",
    name: "سعادت حسن منٹو",
    image: "assets/images/manto.jpeg",
    bio: "افسانہ نگاری کے بادشاہ، تقسیم ہند کے المیے کو الفاظ میں ڈھالنے والے منفرد ادیب۔",
    nationality: "پاکستانی",
    publishedBooks: 22,
    phone: "+92 321 765 4321",
    genres: ["افسانے", "ڈرامے"],
    rating: 4.8,
    coverImage: "assets/images/covermanto3.jpg",
    website: "https://www.rekhta.org/poets/saadat-hasan-manto",
    facebook: "https://www.facebook.com/SaadatHasanMantoOfficial",
    instagram: "https://www.instagram.com/saadat_manto",
    twitter: "https://twitter.com/MantoStories",
    linkedin: "https://www.linkedin.com/in/saadat-manto-789012",
    youtube: "https://www.youtube.com/c/MantoStories",
    tiktok: "https://www.tiktok.com/@manto_stories",

    telegram: "https://t.me/mantostories",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    giftLink: "https://www.urdubooks.com/manto",
    goodreads: "https://www.goodreads.com/author/show/234567.Saadat_Hasan_Manto",
    views: 450,
    likes: 420,
    followers: 380,
    awards: ["نیشنل بک فاؤنڈیشن ایوارڈ"],
    books: [
      Book(title: "ٹوبہ ٹیک سنگھ", cover: "assets/images/toba_tek_singh.jpg", year: 1955),
      Book(title: "منٹو نامہ", cover: "assets/images/mantonama.jpg", year: 1944),
      Book(title: "کھول دو", cover: "assets/images/khol_do.jpg", year: 1948),
      Book(title: "منٹو کہانیاں", cover: "assets/images/minto_khaniyan.jpg", year: 1970),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "طاہرہ سید",
        userImage: "assets/images/tahira_syed.jpg",
        comment: "انشا جی کے سفرنامے پڑھ کر ایسا لگتا ہے جیسے خود وہاں گھوم آئے ہوں۔ بے مثال انداز!",
        rating: 4.6,
        timeAgo: "1 ہفتہ پہلے",
      ),
    ],
    id: "8",
    name: "قرۃ العین حیدر",
    image: "assets/images/quratulain_haider.jpg",
    bio: "عصمت چغتائی کے بعد اردو کی سب سے اہم ناول نگار، جدید اردو فکشن کی معمار۔",
    nationality: "بھارتی/پاکستانی",
    publishedBooks: 12,
    phone: "+92 333 987 6543",
    genres: ["ناول", "افسانے"],
    rating: 4.7,
    coverImage: "assets/images/cover_haider.jpg",
    website: "https://www.rekhta.org/poets/quratulain-haider",
    facebook: "https://www.facebook.com/QuratulainHyderOfficial",
    instagram: "https://www.instagram.com/quratulain_hyder",
    twitter: "https://twitter.com/QuratulainHyder",
    linkedin: "https://www.linkedin.com/in/quratulain-hyder-345678",
    youtube: "https://www.youtube.com/c/QuratulainHyder",
    tiktok: "https://www.tiktok.com/@quratulain_hyder",

    telegram: "https://t.me/quratulainhyder",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    giftLink: "https://www.urdubooks.com/quratulain",
    goodreads: "https://www.goodreads.com/author/show/345678.Quratulain_Hyder",
    views: 400,
    likes: 380,
    followers: 350,
    awards: ["جناح ایوارڈ", "ساہتیہ اکادمی ایوارڈ"],
    books: [
      Book(title: "آگ کا دریا", cover: "assets/images/agkadarya.jpg", year: 1959),
      Book(title: "میرے بھی صنم خانے", cover: "assets/images/merybhi.jpg", year: 1949),
    ],
  ),
  Author(
    reviews: [
      Review(
        userName: "طاہرہ سید",
        userImage: "assets/images/tahira_syed.jpg",
        comment: "انشا جی کے سفرنامے پڑھ کر ایسا لگتا ہے جیسے خود وہاں گھوم آئے ہوں۔ بے مثال انداز!",
        rating: 4.6,
        timeAgo: "1 ہفتہ پہلے",
      ),
    ],
    id: "9",
    name: "ابن انشا",
    image: "assets/images/ibn_insha.jpeg",
    bio: "منفرد انداز کے شاعر، مزاح نگار اور سفرنامہ نگار۔ اردو ادب کو نئی جہتیں دینے والا ہمہ جہت شخصیت۔",
    nationality: "پاکستانی",
    publishedBooks: 25,
    phone: "+92 304 567 8901",
    genres: ["شاعری", "مزاح", "سفرنامے"],
    rating: 4.6,
    coverImage: "assets/images/bannerbook.jpg",
    website: "https://www.rekhta.org/poets/ibn-e-insha",
    facebook: "https://www.facebook.com/IbneInshaOfficial",
    instagram: "https://www.instagram.com/ibn_e_insha",
    twitter: "https://twitter.com/IbneInshaPoetry",
    linkedin: "https://www.linkedin.com/in/ibn-e-insha-456789",
    youtube: "https://www.youtube.com/c/IbneInsha",
    tiktok: "https://www.tiktok.com/@ibn_e_insha",

    telegram: "https://t.me/ibneinsha",
    whatsapp: "https://wa.me/923207539323",
    chatLink: "https://wa.me/923207539323",
    giftLink: "https://www.urdubooks.com/ibneinsha",
    goodreads: "https://www.goodreads.com/author/show/456789.Ibne_Insha",
    views: 380,
    likes: 360,
    followers: 320,
    awards: ["آدم جی ادبی انعام"],
    books: [
      Book(title: "اردو کی آخری کتاب", cover: "assets/images/akhri_kitab.jpeg", year: 1969),
      Book(title: "دنیا گول ہے", cover: "assets/images/dunya_gol_hy.jpg", year: 1973),
    ],
  ),

  Author(
    reviews: [
      Review(
        userName: "اشفاق احمد",
        userImage: "assets/images/lover_tolkie.jpg",
        comment: "اشتیاق احمد نے بچوں کو پڑھنے کی لت لگائی، ان کے کردار آج بھی ذہن میں زندہ ہیں۔",
        rating: 5.0,
        timeAgo: "1 ماہ پہلے",
        reviewImage: "assets/images/imran.jpeg",
        hasImage: true,
      ),
      Review(
        userName: "محبِ ادب",
        userImage: "assets/images/book_lover.jpg",
        comment: "عمران سیریز اور شوکی برگیڈ جیسے کرداروں نے ایک نسل کو متاثر کیا۔",
        rating: 4.9,
        timeAgo: "2 ہفتے پہلے",
      ),
    ],
    id: "8",
    name: "اشتیاق احمد",
    image: "assets/images/ishtiaq_ahmed.jpg",
    bio: "پاکستان کے مشہور بچوں کے جاسوسی ناول نگار، جنہوں نے بچوں کے لیے سنسنی خیز ادب تخلیق کیا۔ ان کے ناول اخلاقی تعلیمات، حب الوطنی اور تجسس سے بھرپور ہوتے تھے۔",
    nationality: "پاکستانی",
    publishedBooks: 800,
    phone: "+92 321 654 9870",
    genres: ["بچوں کا ادب", "جاسوسی", "سسپنس"],
    rating: 5.0,
    coverImage: "assets/images/cover8.jpg",
    website: "https://www.urdunovels.org/ishtiaq-ahmed",
    facebook: "https://www.facebook.com/ishtiaqahmedfans",
    instagram: "https://www.instagram.com/ishtiaqahmedbooks",
    twitter: "https://twitter.com/ishtiaqahmedpk",
    linkedin: "https://www.linkedin.com/in/ishtiaq-ahmed-legacy",
    youtube: "https://www.youtube.com/@ishtiaqahmedseries",
    tiktok: "https://www.tiktok.com/@ishtiaqahmed",
    whatsapp: "https://wa.me/923207539323",
    telegram: "https://t.me/ishtiaqahmedfans",
    chatLink: "https://wa.me/923216549870",
    giftLink: "https://www.urdubooks.com/ishtiaq",
    goodreads: "https://www.goodreads.com/author/show/1327439.Ishtiaq_Ahmed",
    views: 1200,
    likes: 1100,
    followers: 980,
    awards: ["ادبی خدمات ایوارڈ", "پاکستان لٹریچر ایوارڈ"],
    books: [
      Book(title: "عمران کی واپسی", cover: "assets/images/imran_wapsi.jpg", year: 1973),
      Book(title: "نیا کارنامہ", cover: "assets/images/shoki.jpeg", year: 1980),
      Book(title: "فائل کا انتقام", cover: "assets/images/novel2.jpeg", year: 1980),

      Book(title: "خوفزدہ آدمی", cover: "assets/images/novel_ish2.jpg", year: 1985),
      Book(title: "سازش کا تیر", cover: "assets/images/ish3.jpeg", year: 1990),
    ],
  ),


  Author(
    reviews: [
      Review(
        userName: "Rabindranath Admirer",
        userImage: "assets/images/game.jpeg",
        comment: "Tagore's poetry speaks directly to the soul, a timeless voice of the East.",
        rating: 5.0,
        timeAgo: "2 weeks ago",
        reviewImage: "assets/images/tagore.jpeg",
        hasImage: true,
      ),
      Review(
        userName: "Literary Devotee",
        userImage: "assets/images/lover_tolkie.jpg",
        comment: "Gitanjali changed my perception of literature and spirituality.",
        rating: 4.8,
        timeAgo: "1 month ago",
      ),
    ],
    id: "9",
    name: "رابندر ناتھ ٹیگور",
    image: "assets/images/tagore_img.jpg",
    bio: "بنگالی شاعر، فلسفی، اور نوبیل انعام یافتہ ادیب جنہوں نے عالمی ادب کو نئی جہت دی۔ ان کی تخلیقات میں روحانیت، انسان دوستی، اور مشرقی فلسفہ نمایاں ہیں۔",
    nationality: "بھارتی",
    publishedBooks: 100,
    phone: "+91 98765 43210",
    genres: ["شاعری", "افسانہ", "فلسفہ"],
    rating: 5.0,
    coverImage: "assets/images/tagore_cover.jpg",
    website: "https://www.visvabharati.ac.in/tagore",
    facebook: "https://www.facebook.com/rabindranathtagore",
    instagram: "https://www.instagram.com/tagorelegacy",
    twitter: "https://twitter.com/tagore_quotes",
    linkedin: "https://www.linkedin.com/in/tagore",
    youtube: "https://www.youtube.com/@tagoreclassics",
    tiktok: "https://www.tiktok.com/@tagoreworld",
    whatsapp: "https://wa.me/923207539323",
    telegram: "https://t.me/tagorefans",
    chatLink: "https://wa.me/919876543210",
    giftLink: "https://www.tagorebooks.com",
    goodreads: "https://www.goodreads.com/author/show/969.Rabindranath_Tagore",
    views: 2400,
    likes: 2000,
    followers: 1800,
    awards: ["نوبیل انعام برائے ادب", "ایشیا کا عظیم مصنف ایوارڈ"],
    books: [
      Book(title: "گیتانجلی", cover: "assets/images/geta_ngli.jpg", year: 1910),
      Book(title: "گورا", cover: "assets/images/gora_urdu.jpg", year: 1910),
      Book(title: "کابلی والا", cover: "assets/images/khani.jpg", year: 1892),

    ],
  ),



  // Continuing with remaining authors following same pattern
  // [Add similar entries for Toni Morrison, Dan Brown, J.R.R. Tolkien,
  //  Chimamanda Ngozi Adichie, Jane Austen, Gabriel García Márquez]
];
final sampleAuthor = Author(
  reviews: [
    Review(
      userName: "طاہرہ سید",
      userImage: "assets/images/tahira.jpg",
      comment: "انشا جی کے سفرنامے پڑھ کر ایسا لگتا ہے جیسے خود وہاں گھوم آئے ہوں۔ بے مثال انداز!",
      rating: 4.6,
      timeAgo: "1 ہفتہ پہلے",
    ),
  ],
  youtube: "https://www.youtube.com/@jkrowling",
  chatLink: 'https://wa.me/03207539323', // Replace with actual WhatsApp number
  giftLink: 'https://www.paypal.me/jkrowling',
  whatsapp: 'https://wa.me/15555555555',
  telegram: 'https://t.me/jkrowling_official',
  views: 20,
  likes: 10,
  followers: 7,
  goodreads: "https://www.goodreads.com/author/show/1077326.J_K_Rowling",
  website: "https://www.jkrowling.com",
  facebook: "https://www.facebook.com/JKRowlingAuthor",
  tiktok: "https://www.tiktok.com/@jkrowling",
  twitter: "https://twitter.com/jk_rowling",
  linkedin: "https://www.linkedin.com/in/jkrowling",
  id: "1",
  instagram: "https://www.instagram.com/jkrowling_official",
  name: "J.K. Rowling",
  image: "assets/images/literature3.jpg",
  bio: "Joanne Rowling, best known by her pen name J.K. Rowling, is a British "
      "author and philanthropist. She is best known for writing the Harry Potter "
      "fantasy series, which has won multiple awards and sold more than 500 million "
      "copies, becoming the best-selling book series in history.",
  nationality: "British",
  publishedBooks: 24,
  phone: "+44 20 8741 0777", // Actual UK contact number format
  genres: ["Fantasy", "Fiction", "Drama"],
  rating: 4.8,
  coverImage: "assets/images/bannerbook.jpg",
  awards: [
    "Hugo Award",
    "British Book Awards",
    "Locus Award",
  ],
  books: [
    Book(
      title: "Harry Potter and the Philosopher's Stone",
      cover: "assets/images/literature3.jpg",
      year: 1997,
    ),
    Book(
      title: "Harry Potter and the Chamber of Secrets",
      cover: "assets/images/literature3.jpg",
      year: 1998,
    ),
  ],
);

class AuthorListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        title: Text('Famous Authors', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 5),
        child: ListView.builder(
          itemCount: authors.length,
          itemBuilder: (context, index) {
            final author = authors[index];
        
            return GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AuthorDetailScreen(author: author),
                  ),
                );
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 4.0),
                padding: EdgeInsets.all(9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  color: Colors.white,
                  border: Border.all(width: 0.5, color: Colors.teal),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  height: 100,
                                  width: constraints.maxWidth * 0.24,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(author.image),
                                      fit: BoxFit.fill,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                SizedBox(width: 6),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      maxLines: 1,
                                      overflow:
                                      TextOverflow.ellipsis,
                                  author.name,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      maxLines: 1,
                                      overflow:
                                      TextOverflow.ellipsis,
                                  author.nationality,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      maxLines: 1,
                                      overflow:
                                      TextOverflow.ellipsis,
                                      author.genres.join(", "),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: 7),
                                    // Container(
                                    //   padding: EdgeInsets.symmetric(
                                    //       horizontal: 8, vertical: 4),
                                    //   decoration: BoxDecoration(
                                    //     color: Colors.red,
                                    //     borderRadius: BorderRadius.circular(12.0),
                                    //   ),
                                    //   child: Row(
                                    //     mainAxisSize: MainAxisSize.min,
                                    //     children: [
                                    //       Icon(Icons.favorite,
                                    //           color: Colors.white, size: 14),
                                    //       SizedBox(width: 4),
                                    //       Text(
                                    //         "${user.matchPercentage}%",
                                    //         style: TextStyle(
                                    //           color: Colors.white,
                                    //           fontSize: 13,
                                    //           fontWeight: FontWeight.w400,
                                    //         ),
                                    //       ),
                                    //     ],
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ],
                            ),
                            // Container(
                            //   padding:
                            //   EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            //   decoration: BoxDecoration(
                            //     color: Color(0xffF7F8FA),
                            //     borderRadius: BorderRadius.circular(12.0),
                            //   ),
                            //   child: Row(
                            //     mainAxisSize: MainAxisSize.min,
                            //     children: [
                            //       Icon(Icons.pin_drop,
                            //           size: 14, color: Colors.black),
                            //       SizedBox(width: 4),
                            //       Text(
                            //         user.distance,
                            //         style: TextStyle(
                            //           fontSize: 12,
                            //           color: Colors.black,
                            //         ),
                            //       ),
                            //     ],
                            //   ),
                            // ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildIcon(context, Icons.account_circle, () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => VideoCallScreenDetailsLogin(
                          //       location: user.location,
                          //       img: user.image,
                          //       name: user.name,
                          //     ),
                          //   ),
                          // );
                        }),
                        _buildIcon(context, Icons.card_giftcard,
                                () => _showGiftPopup(context)),
                        _buildChatIcon(
                          context,
                          Icons.message_outlined,
                              () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (context) => ChatScreen(
                            //       image: user.image,
                            //       name: user.name,
                            //       location: user.location,
                            //     ),
                            //   ),
                            // );
                          },
                        ),
                        _buildIcon(context, Icons.visibility,
                                () => _showVisibilityPopup(context)),
                        _buildIcon(context, Icons.block,
                                () => _showBlockPopup(context, author)),
                      ],
                    ),
                    SizedBox(height: 5,),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }


  Widget _buildIcon(BuildContext context, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xffF7F8FA),
        ),
        child: Icon(icon, size: 24, color: Colors.black),
      ),
    );
  }

  void _showGiftPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Send a Gift'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/giftimage-removebg-preview.png', height: 100),
              SizedBox(height: 10),
              Text('Send a special gift to this user!'),
            ],
          ),
          actions: [
            TextButton(
              child: Text('Close', style: TextStyle(fontWeight: FontWeight.w600),),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  void _showVisibilityPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Visibility Options'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.visibility),
                title: Text('Visible to Everyone'),
                onTap: () => Navigator.of(context).pop(),
              ),
              ListTile(
                leading: Icon(Icons.visibility_off),
                title: Text('Hidden from Everyone'),
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: Text('Cancel', style: TextStyle(fontWeight: FontWeight.w600),),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  void _showBlockPopup(BuildContext context, Author user) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Block ${user.name}?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // CircleAvatar(
              //   radius: 40,
              //   backgroundImage: AssetImage(user.image),
              // ),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(user.image),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text('Are you sure you want to block ${user.name}?'),
              SizedBox(height: 10),
              Text('This action cannot be undone.'),
            ],
          ),
          actions: [
            TextButton(
              child: Text(
                'Cancel',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text(
                'Block',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Add block logic here
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }


  Widget _buildChatIcon(BuildContext context, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffF7F8FA),
            ),
            child: Icon(icon, size: 24, color: Colors.black),
          ),
          Positioned(
            right: 4,
            top: 4,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

}



enum StatType { views, likes, followers }

class AuthorDetailScreen extends StatefulWidget {
  final Author author;
  const AuthorDetailScreen({super.key, required this.author});

  @override
  _AuthorDetailScreenState createState() => _AuthorDetailScreenState();
}

class _AuthorDetailScreenState extends State<AuthorDetailScreen>
    with TickerProviderStateMixin{

  bool _isFavorite = false;
  bool _isFollow = false;

  Future<void> _loadFollowStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final followJson = prefs.getString('follow');

    if (followJson != null) {
      try {
        final followItems = (json.decode(followJson) as List)
            .map((item) => Author.fromJson(item))
            .toList();

        setState(() {
          _isFollow = followItems.any((b) => b.name == widget.author.name);
        });
      } catch (e) {
        print("Error loading follow status: $e");
      }
    }
  }
  Future<void> _toggleFollow() async {
    final prefs = await SharedPreferences.getInstance();
    final author = Author(
      name: widget.author.name,
      rating: widget.author.rating,
      image: widget.author.image,
      reviews: widget.author.reviews,
      giftLink: widget.author.giftLink,
      chatLink: widget.author.chatLink,
      whatsapp: widget.author.whatsapp,
      telegram: widget.author.telegram,
      coverImage: widget.author.coverImage,
      bio: widget.author.bio,
      phone: widget.author.phone,
      nationality: widget.author.nationality,
      publishedBooks: widget.author.publishedBooks,
      genres: widget.author.genres,
      books : widget.author.books,
      awards : widget.author.awards,
      id : widget.author.id,
      views: widget.author.views,
      followers: widget.author.followers,
      likes: widget.author.likes,
      website: widget.author.website,
      facebook: widget.author.facebook,
      instagram: widget.author.instagram,
      twitter: widget.author.twitter,
      linkedin: widget.author.linkedin,
      youtube : widget.author.youtube,
      tiktok: widget.author.tiktok,
      goodreads: widget.author.goodreads,
    );

    try {
      final currentFollow = await prefs.getString('follow');
      List<Author> followItems = currentFollow != null
          ? (json.decode(currentFollow) as List).map((e) => Author.fromJson(e)).toList()
          : [];

      final exists = followItems.any((b) => b.name == author.name);

      if (exists) {
        followItems.removeWhere((b) => b.name == author.name);
      } else {
        followItems.add(author);
      }

      await prefs.setString('follow', json.encode(followItems));
      print("Follow updated successfully");

      setState(() {
        _isFollow = !exists;
      });
    } catch (e) {
      print("Error updating follow: $e");
    }
  }

  late AnimationController _controller;
  late AnimationController _socialController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _socialScaleAnimation;

  late Map<StatType, bool> _statStates;
  late Map<StatType, int> _statCounts;

  final Map<String, Color> _socialColors = {
    'website': Colors.deepPurple,
    'facebook': const Color(0xFF1877F2),
    'instagram': const Color(0xFFE4405F),
    'twitter': const Color(0xFF1DA1F2),
    'linkedin': const Color(0xFF0A66C2),
    'tiktok': const Color(0xFF000000),
    'youtube': const Color(0xFFFF0000),
    'goodreads': const Color(0xFF553B08),
    'whatsapp': const Color(0xFF25D366),
    'telegram': const Color(0xFF0088CC),
    'chat_now': Colors.green,  // Changed from 'chat'
    'send_gift': Colors.pink,
  };

  @override
  void initState() {
    super.initState();
    _loadFollowStatus();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _socialController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _socialScaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _socialController, curve: Curves.easeOutBack),
    );

    _statStates = {
      StatType.views: false,
      StatType.likes: false,
      StatType.followers: false,
    };

    _statCounts = {
      StatType.views: widget.author.views,
      StatType.likes: widget.author.likes,
      StatType.followers: widget.author.followers,
    };

    _loadSavedStates();
  }

  Future<void> _loadSavedStates() async {
    final prefs = await SharedPreferences.getInstance();
    final authorKey = 'author_${widget.author.id}';

    setState(() {
      _statStates[StatType.views] =
          prefs.getBool('${authorKey}_views') ?? false;
      _statStates[StatType.likes] =
          prefs.getBool('${authorKey}_likes') ?? false;
      _statStates[StatType.followers] =
          prefs.getBool('${authorKey}_followers') ?? false;

      _statCounts[StatType.views] =
          prefs.getInt('${authorKey}_views_count') ?? widget.author.views;
      _statCounts[StatType.likes] =
          prefs.getInt('${authorKey}_likes_count') ?? widget.author.likes;
      _statCounts[StatType.followers] =
          prefs.getInt('${authorKey}_followers_count') ??
              widget.author.followers;
    });
  }

  Future<void> _saveAuthorState() async {
    final prefs = await SharedPreferences.getInstance();
    final authorKey = 'author_${widget.author.id}';

    await prefs.setBool('${authorKey}_views', _statStates[StatType.views]!);
    await prefs.setBool('${authorKey}_likes', _statStates[StatType.likes]!);
    await prefs.setBool(
        '${authorKey}_followers', _statStates[StatType.followers]!);

    await prefs.setInt(
        '${authorKey}_views_count', _statCounts[StatType.views]!);
    await prefs.setInt(
        '${authorKey}_likes_count', _statCounts[StatType.likes]!);
    await prefs.setInt(
        '${authorKey}_followers_count', _statCounts[StatType.followers]!);
  }

  void _handleStatTap(StatType type) {
    setState(() {
      _statStates[type] = !_statStates[type]!;
      _statCounts[type] = _statCounts[type]! + (_statStates[type]! ? 1 : -1);
    });
    _saveAuthorState();
  }

  Future<void> _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
      await _socialController.forward();
      await _socialController.reverse();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch $url')),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: MediaQuery
                .of(context)
                .size
                .height * 0.25,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  _buildParallaxImage(),
                  _buildGradientOverlay(),
                  _buildAuthorAvatar(),
                  _buildFloatingElements(),
                ],
              ),
            ),
            pinned: true,
            actions: [_buildFavoriteButton()],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildAuthorHeader(),
                  const SizedBox(height: 30),
                  _buildStatsRow(),
                  const SizedBox(height: 30),
                  _buildSocialGrid(),
                  const SizedBox(height: 30),
                  _buildAuthorInfo(),
                  const SizedBox(height: 30),
                  _buildAwardsSection(),
                  const SizedBox(height: 30),
                  _buildBooksSection(),
                  const SizedBox(height: 30),
                  _buildReviewsSection(),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _buildAnimatedFollowButton(),
    );
  }
  Widget _buildStatsRow() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(StatType.views),
          _buildStatItem(StatType.likes),
          _buildStatItem(StatType.followers),
        ],
      ),
    );
  }
  Widget _buildStatItem(StatType type) {
    final icon = {
      StatType.views: Icons.remove_red_eye,
      StatType.likes: Icons.favorite,
      StatType.followers: Icons.people_alt,
    }[type]!;

    final label = {
      StatType.views: ['Views', 'Viewed'],
      StatType.likes: ['Likes', 'Liked'],
      StatType.followers: ['Followers', 'Followed'],
    }[type]!;

    return GestureDetector(
      onTap: () => _handleStatTap(type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: _statStates[type]! ? Colors.amber[50] : Colors.white,
          border: Border.all(
            color: _statStates[type]! ? Colors.amber : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(icon,
                color: _statStates[type]! ? Colors.amber[700] : Colors
                    .grey[600],
                size: 28),
            const SizedBox(height: 5),
            Text(
              _statCounts[type].toString(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[900],
              ),
            ),
            Text(
              _statStates[type]! ? label[1] : label[0],
              style: TextStyle(
                fontSize: 12,
                color: _statStates[type]! ? Colors.amber[700] : Colors
                    .grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildSocialGrid() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            children: [
              Text('Connect with Author',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800])),
              const Spacer(),
              Icon(Icons.emoji_emotions, color: Colors.amber[700]),
            ],
          ),
        ),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          childAspectRatio: 0.8,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,

         children: [
           _buildSocialItem('Website', FontAwesomeIcons.globe, widget.author.website),
           _buildSocialItem('Facebook', FontAwesomeIcons.facebook, widget.author.facebook),
           _buildSocialItem('Instagram', FontAwesomeIcons.instagram, widget.author.instagram),
           _buildSocialItem('Twitter', FontAwesomeIcons.twitter, widget.author.twitter),
           _buildSocialItem('LinkedIn', FontAwesomeIcons.linkedin, widget.author.linkedin),
           _buildSocialItem('WhatsApp', FontAwesomeIcons.whatsapp, widget.author.whatsapp),
           _buildSocialItem('Telegram', FontAwesomeIcons.telegram, widget.author.telegram),
           _buildSocialItem('Chat Now', Icons.chat, widget.author.chatLink),
           _buildSocialItem('Send Gift', Icons.card_giftcard, widget.author.giftLink),
           _buildSocialItem('TikTok', FontAwesomeIcons.tiktok, widget.author.tiktok),
           _buildSocialItem('YouTube', FontAwesomeIcons.youtube, widget.author.youtube),
           _buildSocialItem('Goodreads', FontAwesomeIcons.goodreads, widget.author.goodreads),
         ],

        ),
      ],
    );
  }
  Widget _buildSocialItem(String platform, IconData icon, String? url) {
    if (url == null || url.isEmpty) {
      return const SizedBox.shrink(); // Hide if no link
    }

    final colorKey = platform.toLowerCase().replaceAll(' ', '_');
    final color = _socialColors[colorKey] ?? Colors.grey;

    return AnimatedBuilder(
      animation: _socialController,
      builder: (context, child) {
        return Transform.scale(
          scale: _socialScaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color, color.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
              BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, 5),
              )
              ],
            ),
            child: InkWell(
              onTap: () => _launchURL(url),
              borderRadius: BorderRadius.circular(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FaIcon(icon, color: Colors.white, size: 28),
                  const SizedBox(height: 8),
                  Text(platform,
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),

                ],
              ),
            ),
          ),
        );
      },
    );
  }
  Widget _buildAuthorInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("📖 About",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.grey[900])),
            Icon(Icons.auto_awesome, color: Colors.amber[700]),
          ],
        ),
        const SizedBox(height: 16),
        Text.rich(
          TextSpan(
            children: _addEmojisToBio(widget.author.bio),
          ),
          style: TextStyle(
              color: Colors.grey[700],
              height: 1.6,
              fontSize: 16),
        ),
        const SizedBox(height: 24),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.5,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          children: [
            _buildInfoItem(
                Icons.flag, "Nationality", widget.author.nationality),
            _buildInfoItem(Icons.menu_book, "Published Books",
                widget.author.publishedBooks.toString()),
            _buildInfoItem(Icons.emoji_events, "Awards Won",
                widget.author.awards.length.toString()),
            _buildInfoItem(Icons.star, "Rating", widget.author.rating.toString()),
          ],
        ),
      ],
    );
  }
  List<InlineSpan> _addEmojisToBio(String bio) {
    final emojiMap = {
      'book': '📚',
      'award': '🏆',
      'write': '✍️',
      'best': '⭐',
      'read': '📖',
      'success': '🎯',
    };

    return bio.split(' ').map((word) {
      final emoji = emojiMap[word.toLowerCase()];
      return TextSpan(
        text: emoji != null ? '$word $emoji ' : '$word ',
        style: TextStyle(
          color: emoji != null ? Colors.amber[700] : Colors.grey[700],
        ),
      );
    }).toList();
  }
  Widget _buildBooksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("📚 Popular Works",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.grey[900])),
            Icon(Icons.auto_awesome, color: Colors.amber[700]),
          ],
        ),
        const SizedBox(height: 16),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.author.books.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) => _buildAnimatedBookItem(index),
        ),
      ],
    );
  }
  Widget _buildAnimatedBookItem(int index) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + (index * 100)),
      curve: Curves.easeInOutBack,
      builder: (context, double value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 20),
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: const Offset(0, 3)),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              widget.author.books[index].cover,
              width: 60,
              height: 90,
              fit: BoxFit.fill,
            ),
          ),
          title: Text(widget.author.books[index].title,
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[900])),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber[700], size: 16),
                  const SizedBox(width: 4),
                  Text(widget.author.rating.toString(),
                      style: TextStyle(color: Colors.grey[600])),
                ],
              ),
              Text("Published: ${widget.author.books[index].year}",
                  style: TextStyle(color: Colors.grey[600])),
            ],
          ),
          trailing: Icon(Icons.arrow_forward_ios,
              size: 16, color: Colors.grey[500]),
        ),
      ),
    );
  }
  @override
  void dispose() {
    _controller.dispose();
    _socialController.dispose();
    super.dispose();
  }
  Widget _buildParallaxImage() {
    return Hero(
      tag: widget.author.id,
      child: Image.asset(
        widget.author.coverImage,
        fit: BoxFit.fill,
        errorBuilder: (_, __, ___) => Container(color: Colors.grey[200]),
      ),
    );
  }
  Widget _buildGradientOverlay() {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black.withOpacity(0.7), Colors.transparent],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          stops: const [0.0, 0.5],
        ),
      ),
    );
  }
  Widget _buildAuthorAvatar() {
    return Positioned(
      bottom: 20,
      left: 20,

      child: Container(
        width: 115,
        height: 115,
        decoration: BoxDecoration(
          border: Border.all(width: 4, color: Colors.white),
          color: Colors.white,
          shape: BoxShape.circle,
          image: DecorationImage(image: AssetImage(widget.author.image,), fit: BoxFit.fill)
        ),
      ),
    );
  }
  Widget _buildFloatingElements() {
    return Positioned(
      right: 20,
      bottom: 40,
      child: Column(
        children: [
          FloatingActionButton(
            mini: true,
            backgroundColor: Colors.amber[700],
            child: const Icon(Icons.share, color: Colors.white),
            onPressed: _shareAuthor,
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            mini: true,
            backgroundColor: Colors.deepPurple,
            child: const Icon(Icons.star, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
  Widget _buildFavoriteButton() {
    return IconButton(
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: Icon(
          _isFavorite ? Icons.favorite : Icons.favorite_border,
          color: _isFavorite ? Colors.red : Colors.white,
          key: ValueKey<bool>(_isFavorite),
        ),
      ),
      // onPressed: () => setState(() => _isFavorite = !_isFavorite),
      onPressed: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FollowedAuthorsScreen(

            ),
            fullscreenDialog: true, // Ensures fresh instance
          ),
        );
        // Force reload cart status when returning
        await _loadFollowStatus();
      },
    );
  }
  Widget _buildAuthorHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.author.name,
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w900,
            color: Colors.grey[900],
            letterSpacing: -1.2,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          children: widget.author.genres.map((genre) => Chip(
            label: Text(genre.toUpperCase()),
            backgroundColor: Colors.amber.withOpacity(0.1),
            labelStyle: TextStyle(
              color: Colors.amber[800],
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          )).toList(),
        ),
      ],
    );
  }
  Widget _buildAnimatedFollowButton() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: FloatingActionButton.extended(
        icon: Icon(_isFollow ? Icons.check : Icons.person_add,
            color: Colors.white),
        label: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            _isFollow ? "FOLLOWING" : "FOLLOW",
            key: ValueKey<bool>(_isFollow),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
        backgroundColor: _isFollow ? Colors.deepPurple : Colors.amber[700],
        onPressed: () async {
          await _toggleFollow();
          if(mounted) setState(() {

          });
          // setState(() => _isFollowing = !_isFollowing);

          _controller.forward().then((_) => _controller.reverse());
        },
      ),
    );
  }
  Widget _buildInfoItem(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon,
              color: Colors.amber[700],
              size: 20), // Further reduced icon size
          const SizedBox(width: 4),
          Expanded( // Added Expanded to prevent row overflow
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12, // Smaller font size
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.grey[900],
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildAwardsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Notable Awards",
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Colors.grey[900])),
        SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: widget.author.awards.length,
            separatorBuilder: (_, __) => SizedBox(width: 16),
            itemBuilder: (context, index) => Container(
              width: 200,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.amber[50]!, Colors.amber[100]!],
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.emoji_events, color: Colors.amber[700]),
                  SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      widget.author.awards[index],
                      style: TextStyle(
                          color: Colors.grey[900],
                          fontWeight: FontWeight.w600),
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
  void _shareAuthor() {
    Share.share(
      "Check out author ${widget.author.name}!\n"
          "⭐ Rating: ${widget.author.rating}\n"
          "📚 Published Books: ${widget.author.publishedBooks}\n"
          "🏆 Awards: ${widget.author.awards.join(', ')}\n\n"
          "${widget.author.bio}",
    );
  }
  Widget _buildReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("🌟 Reader Reviews",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.grey[900])),
            Icon(Icons.emoji_emotions, color: Colors.amber[700]),
          ],
        ),
        const SizedBox(height: 20),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.author.reviews.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) => _buildAnimatedReviewItem(index),
        ),
      ],
    );
  }
  Widget _buildAnimatedReviewItem(int index) {
    final review = widget.author.reviews[index];
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 600 + (index * 150)),
      curve: Curves.easeInOutBack,
      builder: (context, double value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset((1 - value) * 20, 0),
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.amber[50]!, Colors.amber[100]!],
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [

                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(review.userImage), fit: BoxFit.fill),
                    shape: BoxShape.circle,
                  ),
                ),

                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(review.userName,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.grey[900])),
                      Text(review.timeAgo,
                          style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12)),
                    ],
                  ),
                ),
                Icon(Icons.star, color: Colors.amber[700], size: 20),
                Text(review.rating.toString(),
                    style: TextStyle(
                        color: Colors.grey[900],
                        fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            Text(review.comment,
                style: TextStyle(
                    color: Colors.grey[800],
                    height: 1.4,
                    fontSize: 14)),
            if (review.hasImage) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  review.reviewImage!,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}



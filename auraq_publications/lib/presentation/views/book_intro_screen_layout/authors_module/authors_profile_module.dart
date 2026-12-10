import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:url_launcher/url_launcher.dart';

import '../books_intro_screen_layout.dart';
import 'authors_dashboard_module.dart';
import 'authors_detail_screen.dart';
import 'followed_authors.dart';
import 'liked_profile_screen.dart';


class CircularImageCarousel extends StatefulWidget {
  @override
  _CircularImageCarouselState createState() => _CircularImageCarouselState();
}

class _CircularImageCarouselState extends State<CircularImageCarousel> {
  int _currentIndex = 0;
  int _selectedIndex = 0;


  final sampleAuthor = Author(
    reviews: [
      Review(
        userName: "طاہرہ سید",
        userImage: "assets/images/reviewers/tahira.jpg",
        comment: "انشا جی کے سفرنامے پڑھ کر ایسا لگتا ہے جیسے خود وہاں گھوم آئے ہوں۔ بے مثال انداز!",
        rating: 4.6,
        timeAgo: "1 ہفتہ پہلے",
      ),
    ],
    youtube: "https://www.youtube.com/@jkrowling",
    chatLink: 'https://wa.me/923207539323', // Replace with actual WhatsApp number
    giftLink: 'https://www.paypal.me/jkrowling',
    // whatsapp: 'https://wa.me/15555555555',
    whatsapp: 'https://wa.me/923207539323',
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
  final String url = "https://wa.me/923207539323";
  final List<String> images = [
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
    'assets/images/literature4.jpg',
  ];
  final List<User> users = [
    User(
      name: "Karen",
      age: 23,
      location: "Lahore, Pakistan",
      image: "assets/images/literature4.jpg",
      matchPercentage: 90,
      distance: "13 miles away",
    ),
    User(
      name: "John",
      age: 27,
      location: "New York, USA",
      image: "assets/images/literature4.jpg",
      matchPercentage: 85,
      distance: "5 miles away",
    ),
    User(
      name: "Jessica",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),
    User(
      name: "Vanessa",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),
    User(
      name: "Michael",
      age: 35,
      location: "Sydney, Australia",
      image: "assets/images/literature4.jpg",
      matchPercentage: 92,
      distance: "8 miles away",
    ),
    User(
      name: "Alice",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),

    User(
      name: "Karen",
      age: 23,
      location: "Lahore, Pakistan",
      image: "assets/images/literature4.jpg",
      matchPercentage: 90,
      distance: "13 miles away",
    ),
    User(
      name: "John",
      age: 27,
      location: "New York, USA",
      image: "assets/images/literature4.jpg",
      matchPercentage: 85,
      distance: "5 miles away",
    ),
    User(
      name: "Jessica",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),
    User(
      name: "Vanessa",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),
    User(
      name: "Michael",
      age: 35,
      location: "Sydney, Australia",
      image: "assets/images/literature4.jpg",
      matchPercentage: 92,
      distance: "8 miles away",
    ),
    User(
      name: "Alice",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),
    User(
      name: "Karen",
      age: 23,
      location: "Lahore, Pakistan",
      image: "assets/images/literature4.jpg",
      matchPercentage: 90,
      distance: "13 miles away",
    ),
    User(
      name: "John",
      age: 27,
      location: "New York, USA",
      image: "assets/images/literature4.jpg",
      matchPercentage: 85,
      distance: "5 miles away",
    ),
    User(
      name: "Jessica",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),
    User(
      name: "Vanessa",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),
    User(
      name: "Michael",
      age: 35,
      location: "Sydney, Australia",
      image: "assets/images/literature4.jpg",
      matchPercentage: 92,
      distance: "8 miles away",
    ),
    User(
      name: "Alice",
      age: 30,
      location: "London, UK",
      image: "assets/images/literature4.jpg",
      matchPercentage: 78,
      distance: "20 miles away",
    ),



  ];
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _selectedIndex == 0 ?
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CarouselSlider.builder(
                      itemCount: authors.length,
                      options: CarouselOptions(
                        height: 130,
                        enlargeCenterPage: true,
                        autoPlay: true,
                        autoPlayInterval: Duration(seconds: 1),
                        autoPlayAnimationDuration: Duration(seconds: 1),
                        autoPlayCurve: Curves.linear,
                        viewportFraction: 0.25, // Controls how many images are visible
                        onPageChanged: (index, reason) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                      ),
                      itemBuilder: (context, index, realIndex) {
                        double scale = index == _currentIndex ? 1.1 : 0.8; // Center image is larger
                        return Transform.scale(
                          scale: scale,
                          child: GestureDetector(
                            onTap: (){
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AuthorDetailScreen(author: authors[index]),
                                ),
                              );
                            },
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image:
                                  AssetImage( authors[index].image),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                LayoutBuilder(
                  builder: (_, constraints) {
                    final isSmall = constraints.maxWidth < 400;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 11.0, vertical: 8),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade50,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            // BoxShadow(
                            //   color: Colors.teal.withOpacity(0.05),
                            //   blurRadius: 10,
                            //   offset: const Offset(0, 4),
                            // ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Famous Authors",
                              style: TextStyle(
                                fontSize: isSmall ? 16 : 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            Row(
                              children: [
                                _AnimatedActionButton(
                                  label: "Favourites",
                                  icon: Icons.favorite,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>  LikedProfilesScreen(),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(width: 8),
                                _AnimatedActionButton(
                                  label: "Followed",
                                  icon: Icons.account_circle,
                                  onTap: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const FollowedAuthorsScreen(),
                                        fullscreenDialog: true,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                    // SizedBox(height: 5,),
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    //   child: Divider(
                    //     color: Colors.grey,
                    //     thickness: 1,
                    //   ),
                    // ),
                    // SizedBox(height: 4,),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListView.builder(
                          itemCount: authors.length,
                          itemBuilder: (context, index) {
                            return _buildUserCard(context ,authors[index]);
                          },
                        ),
                      ),
                    ),
                  ],
                ) : ProfileCardScreen2(),
              ),

            ],
          ),
        ),
      ),
    );
  }





  Widget _buildUserCard(BuildContext context, Author author) {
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
                            SizedBox(height: 4),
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

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AuthorDetailScreen(author: author),
                    ),
                  );
                }),
                _buildIcon(context, Icons.card_giftcard,
                        () => _showGiftPopup(context, author)),
                _buildChatIcon(
                  context,
                  Icons.message_outlined,
                      () async {
                        if (await canLaunch(url)) {
                        await launch(url);
                        } else {
                        // If the URL can't be launched, show an error message
                        ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Could not open the link")),
                        );
                        }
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

  void _showGiftPopup(BuildContext context,Author author) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Send a Gift'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/512.gif', height: 100),
              SizedBox(height: 10),
              Text('Send a special gift to  ${author.name}!'),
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



class User {
  final String name;
  final int age;
  final String location;
  final String image;
  final int matchPercentage;
  final String distance;

  User({
    required this.name,
    required this.age,
    required this.location,
    required this.image,
    required this.matchPercentage,
    required this.distance,
  });
}


class _AnimatedActionButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _AnimatedActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_AnimatedActionButton> createState() => _AnimatedActionButtonState();
}

class _AnimatedActionButtonState extends State<_AnimatedActionButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: _hovering ? Colors.teal.shade700 : Colors.teal,
            borderRadius: BorderRadius.circular(12),
            boxShadow: _hovering
                ? [
              // BoxShadow(
              //   color: Colors.white.withOpacity(0.3),
              //   blurRadius: 8,
              //   offset: const Offset(0, 2),
              // ),
            ]
                : [],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(widget.icon, color: Colors.white, size: 16),
              const SizedBox(width: 4),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14.5,
                  // fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
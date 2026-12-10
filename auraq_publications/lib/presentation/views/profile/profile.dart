
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../model/user_model_chat.dart';

import '../book_intro_screen_layout/books_intro_screen_layout.dart';

import '../onboarding_screen/onboarding_screen.dart';
import 'edit_profile.dart';
import 'package:firebase_auth/firebase_auth.dart';

// class UserProfileScreenForRecommendation extends StatefulWidget {
//   final UserModelChat userModel;
//   final User firebaseUser;
//   final String uid;
//
//   const UserProfileScreenForRecommendation({super.key, required this.uid, required this.firebaseUser,
//   required this.userModel});
//
//   @override
//   State<UserProfileScreenForRecommendation> createState() =>
//       _UserProfileScreenForRecommendationState();
// }
//
// class _UserProfileScreenForRecommendationState extends State<UserProfileScreenForRecommendation> {
//   late Future<UserModelChat?> userFuture;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchUserData();
//   }
//
//   List<Movie> classicLiterature = [
//     Movie(
//         description: "داستان محبت مقابلے کا انعام یافتہ ناول ۔",
//         rating: 5,
//         title: "Salaad se Steak Tak", imageUrl: "assets/images/literature3.jpg", tag: "Rs 1,000",   author: "Fatima Rehamn"),
//     Movie(
//         rating: 4,
//         title: "Ijtemai Khud Kashi", imageUrl: "assets/images/poetry12.jpg", tag: "Rs 1,500",   author: "Saba Muazzam Ali"),
//     Movie(
//         description: "یہ کتاب ہر اس انسان کے لیے ہے جو زندگی کو سمجھنے کی کوشش میں ہلکان ہوتا رہتا ہے اورزندگی کی کشمکش میں الجھ کے خدا کے ساتھ اپنا تعلق توڑتا اور جوڑتا رہتا ہے۔",
//         rating: 4,
//         title: "Daastan e Zeest", imageUrl: "assets/images/literature4.jpg", tag: "Rs 1,050",   author: "Advocate Iqra Tariq"),
//     Movie(
//         rating: 5,
//         title: "Aks e Rawanee", imageUrl: "assets/images/literature1.jpg", tag: "Rs 1,200",   author: "A Selection Of Urdu Poetry"),
//     Movie(
//         rating: 3,
//         title: "Kauma", imageUrl: "assets/images/literature2.jpg", tag: "Rs 1,199",   author: "Iftikhar Ahmed"),
//
//     Movie(
//         description: "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
//         rating: 5,
//         title: "Ghaddari ka Dagh", imageUrl: "assets/images/story7.jpg", tag: "Rs 999",   author: "Zamra Irfan"),
//
//     Movie(
//         description: "اس کتاب میں ی اُن لطیف سے جذبوں کی عکاسی کی گئی ہے جن کو ہر لمحہ محسوس کرنے کی ضرورت ہوتی ہے اور اُن احساسات و جذبات کے رنگوں کی بات کی گئی ہے جن کو اگر انسان اپنے دل میں نہ صرف محسوس کرے بلکہ ان کو اگر وہ اپنے دل میں بسا لے تو اس کی زندگی گل و گلزار ہو سکتی ہے",
//         rating: 4,
//         title: "Muhabbat kay Rang", imageUrl: "assets/images/literature5.jpg", tag: "Rs 1,099",   author: "Afzal Ansari"),
//     Movie(
//         description: "اگر آپ “میں ہی کیوں؟ ” جیسے سوال کا جواب ڈھونڈ رہے ہیں تو اس کتاب کو پڑھنے میں دیر نہ کریں۔",
//         rating: 5,
//         title: "Qafas", imageUrl: "assets/images/afsany7.jpg", tag: "Rs 1,000",   author: "Mahwish Talib"),
//     Movie(
//         description: "سماج کےعناصر (اسلامی اورمغربی افکار) مصنف نےمعاشرےکےبیشترعناصراورخصوصیات کاتفصیلی تذکرہ کیاہے۔",
//         rating: 3,
//         title: "Samaj kay Anasir", imageUrl: "assets/images/literature6.jpg", tag: "Rs 799",   author: "Dr Azizullah Jan"),
//     Movie(
//         description: "سماج کےعناصر (اسلامی اورمغربی افکار) مصنف نےمعاشرےکےبیشترعناصراورخصوصیات کاتفصیلی تذکرہ کیاہے۔",
//         rating: 4,
//         title: "Fan e Tehqeeq", imageUrl: "assets/images/literature7.jpg", tag: "Rs 800",   author: "Ghosia Irfan"),
//     Movie(
//         description: "کتاب گونج، نثر، نظم اور غزل پر مشتمل دل پذیر نقش کی صورت یہ کتاب مرتب کی گئی ہے۔",
//         rating: 3,
//         title: "Goonj", imageUrl: "assets/images/literature8.jpg", tag: "Rs 1,199",   author: "Mariam Shoaib Admani"),
//     Movie(
//         rating: 3,
//         title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
//     ];
//   List<Movie> novels = [
//     Movie(
//         rating: 5,
//         title: "Dast e Imtehan", imageUrl: "assets/images/novels1.jpg", tag: "Rs 1,250",   author: "Zaffar Manzoor Meeraki"),
//     Movie(
//         rating: 4,
//         title: "Andaz e Rabt", imageUrl: "assets/images/novel2.jpg", tag: "Rs 1,199",   author: "Javeria Siddique"),
//
//     Movie(
//         rating: 3,
//         title: "Tum bin Jiya Jae Kese", imageUrl: "assets/images/novel3.jpg", tag: "Rs 1,200",   author: "Sumaira Kulsoom"),
//     Movie(
//         rating: 3,
//         title: "Ghaibana si Muhabbat", imageUrl: "assets/images/novel4.jpg", tag: "Rs 1,250",   author: "Safia Alam"),
//
//
//     Movie(
//         rating: 5,
//         title: "Mohabbat Parast", imageUrl: "assets/images/novel5.jpg", tag: "Rs 800",   author: "Dr Atteeq"),
//
//     Movie(
//         rating: 3,
//         title: "Thokren", imageUrl: "assets/images/novel6.jpg", tag: "Rs 1,050",  author: "Waqar Ahmed Pari"),
//
//     Movie(
//         rating: 5,
//         title: "Siraat e Mustiqeem", imageUrl: "assets/images/story1.jpg", tag: "Rs 1,050",  author: "Shazia Rana"),
//
//   ];
//   List<Movie> dramas = [
//     Movie(
//         rating: 5,
//         title: "Khaak", imageUrl: "assets/images/afsany1.jpg", tag: "Rs 1,200",  author: "Hafsa Saeed"),
//     Movie(
//         rating: 3,
//         title: "Ishq Jazeera", imageUrl: "assets/images/afsany2.jpg", tag: "Rs 1,200",  author: "Kiran Dildar"),
//     Movie(
//         rating: 4,
//         title: "Pehla Aasman", imageUrl: "assets/images/afsany3.jpg", tag: "Rs 899",  author: "Saleha Nauman"),
//     Movie(
//         rating: 2,
//         title: "Illa Hu", imageUrl: "assets/images/afsany4.jpg", tag: "Rs 699",  author: "Sunehr Ishaq"),
//     Movie(
//         rating: 2,
//         title: "Tere Rubroo", imageUrl: "assets/images/afsnay5.jpg", tag: "Rs 850",  author: "Shaikh Farooq Ahmed"),
//     Movie(
//         rating: 3,
//         title: "Jaam e Bay Talab", imageUrl: "assets/images/afsany5.jpg", tag: "Rs 1,599",  author: "Shifa Huma"),
//     Movie(
//         rating: 2,
//         title: "Zandagi Rehmat ya Zehmat", imageUrl: "assets/images/afsany6.jpg", tag: "Rs 1,000",  author: "Suriya Rasool Buksh, Nafeeza Abdul Jalil"),
//     Movie(
//         description: "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
//         rating: 5,
//         title: "Ghaddari ka Dagh", imageUrl: "assets/images/story7.jpg", tag: "Rs 999",   author: "Zamra Irfan"),
//     ];
//   List<Movie> fantasyBooks = [
//     Movie(
//         rating: 4,
//         title: "Mudslinging", imageUrl: "assets/images/fantasy2.jpeg", tag: "Rs 899",  author: "Nauman Afzal"),
//     Movie(
//         rating: 3,
//         title: "Life Lessons", imageUrl: "assets/images/fantasy4.jpg", tag: "Rs 1,200",   author: "Fatima Niaz Malook"),
//     Movie(
//         rating: 3,
//         title: "The Human Infection And Selected Essays", imageUrl: "assets/images/fantasy1.jpg", tag: "Rs 999",   author: "Dr Muhammad Ahmed Abdullah"),
//     Movie(
//         rating: 4,
//         title: "The Song She never Got to Sing", imageUrl: "assets/images/fantasy3.jpeg", tag: "Rs 999",  author: "F.K. Jadoon"),
//     Movie(
//         rating: 4,
//         title: "Pakistan Traveller", imageUrl: "assets/images/fantasy5.jpg", tag: "Rs 1,600",  author: "Tim Blight"),
//     Movie(
//         description: "An aesthetic aroma of life and thoughts” is a collection of thought provoking prose poetry.",
//         rating: 3,
//         title: "An Aesthetic Aroma of Life And Thoughts", imageUrl: "assets/images/fantasy6.jpg", tag: "Rs 1,000",  author: "Afshan Kanwal"),
//     ];
//   List<Movie> scienceFiction = [
//     Movie(
//         rating: 4,
//         title: "Inqilabi Ejadat Or Dryaftain", imageUrl: "assets/images/science6.jpg", tag: "Rs 1,099",  author: "Jameel Ahmed"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 4,
//         title: "Aik Tha Algorithm", imageUrl: "assets/images/science8.jpg", tag: "Rs 800",  author: "Zeeshan ul Hassan Usmani, Aleem Ahmed"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 5,
//         title: "Bible Quran Or Jadeed Science", imageUrl: "assets/images/science9.jpg", tag: "Rs 2,800",  author: "Dr Zakir Naik"),
//     Movie(
//         description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
//         rating: 3,
//         title: "Ghareeb Heray", imageUrl: "assets/images/science7.jpg", tag: "Rs 799",  author: "Ishtiaq Ahmed"),
//     Movie(
//         rating: 2,
//         title: "Muslims Scholars And Scientist", imageUrl: "assets/images/science5.jpg", tag: "Rs 1,050",  author: "Junaid Siddiqui"),
//     Movie(
//         rating: 5,
//         title: "Hide And Seek", imageUrl: "assets/images/science1.webp", tag: "Rs 1,800",   author: "Olivia Wilsion"),
//     Movie(
//         rating: 3,
//         title: "The Best Science Fiction Of The Year", imageUrl: "assets/images/science2.jpg", tag: "Rs 1,200",  author: "Neil Clarke"),
//     Movie(
//         rating: 4,
//         title: "The Great Book Of Clarke", imageUrl: "assets/images/science3.jpeg", tag: "Rs 999",  author: "Yasmin Elahi"),
//     Movie(
//         rating: 5,
//         title: "Dread Space", imageUrl: "assets/images/science4.jpg", tag: "Rs 1,899",  author: "Eric Fomley"),
//
//
//
//
//     ];
//   List<Movie> romance = [
//     Movie(
//         rating: 5,
//         title: "Caged Butterfly", imageUrl: "assets/images/emotional1.jpg", tag: "Rs 1,800",   author: "Dua Baber"),
//     Movie(
//         rating: 3,
//         title: "Sweet Depression", imageUrl: "assets/images/emotional2.jpg", tag: "Rs 1,200",  author: "Eman Fatima Nabil"),
//     Movie(
//         rating: 4,
//         title: "Confessions of a Grandmother", imageUrl: "assets/images/emotional3.jpg", tag: "Rs 999",  author: "Yasmin Elahi"),
//     Movie(
//         rating: 5,
//         title: "Chase of Beauty", imageUrl: "assets/images/emotional4.jpg", tag: "Rs 899",  author: "Konab Ghumman"),
//     Movie(
//         rating: 5,
//         title: "Unthankful Society", imageUrl: "assets/images/emotional5.jpg", tag: "Rs 1,050",  author: "Safia Alam"),
//     Movie(
//         rating: 4,
//         title: "Emotional Legacy", imageUrl: "assets/images/emotional6.jpg", tag: "Rs 1,099",  author: "Laila Sandlaeen"),
//     Movie(
//         description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
//         rating: 3,
//         title: "Gul – The Flower", imageUrl: "assets/images/romance6.jpg", tag: "Rs 799",  author: "Cydrah Asad"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 4,
//         title: "I Have Sky in Place of Soul", imageUrl: "assets/images/romance7.jpg", tag: "Rs 800",  author: "Sara Nazir"),
//    ];
//   List<Movie> horror = [
//
//     Movie(
//         rating: 5,
//         title: "Mai Aik Jasoos Tha", imageUrl: "assets/images/horror2.jpg", tag: "Rs 1,800",   author: "Tariq Ismail Sagar"),
//     Movie(
//         rating: 3,
//         title: "Bnd Haweli", imageUrl: "assets/images/horror3.jpeg", tag: "Rs 1,200",  author: "M.A Rahat"),
//     Movie(
//         rating: 4,
//         title: "Mrg Anboh", imageUrl: "assets/images/horror4.jpg", tag: "Rs 2,299",  author: "Mushraf Alam Zoqi"),
//     Movie(
//         rating: 5,
//         title: "Makan Ka Shikar", imageUrl: "assets/images/horror5.jpg", tag: "Rs 1,899",  author: "Ishtiaq Ahmed"),
//
//      ];
//   List<Movie> mysteryThriller = [
//     Movie(
//         rating: 5,
//         title: "Qalandar: Earth Needed A Superhero", imageUrl: "assets/images/suspense1.jpg", tag: "Rs 1,000",   author: "Faraz Ahmed"),
//     Movie(
//         rating: 4,
//         title: "Divided Species", imageUrl: "assets/images/suspense2.jpg", tag: "Rs 695",   author: "Muhammad Omar Iftikhar"),
//     Movie(
//         rating: 3,
//         title: "The Hawthorne Asylum", imageUrl: "assets/images/suspense3.jpg", tag: "Rs 1,499",   author: "Natasha Mubashar"),
//     Movie(
//         rating: 4,
//         title: "The Biggest Sin", imageUrl: "assets/images/suspense4.jpg", tag: "Rs 999",  author: "Aasma Batool"),
//     Movie(
//         rating: 3,
//         title: "Spectacle of a Deceit – True Story", imageUrl: "assets/images/suspense5.jpg", tag: "Rs 800",  author: "Haroon Qureshi"),
//     Movie(
//         rating: 4,
//         title: "The Grim Hours", imageUrl: "assets/images/suspense6.jpg", tag: "Rs 1,399",   author: "Rafay Baloch"),
//     Movie(
//         rating: 5,
//         title: "When the Heavens Split Asunder", imageUrl: "assets/images/suspense7.jpg", tag: "Rs 999",   author: "Seemeen Khan Yousufzai"),
//     Movie(
//         description: "Murder mystery 1 is about a murder of a magician who was killed while the performance of his trick.",
//         rating: 4,
//         title: "Murder Mystery 1", imageUrl: "assets/images/fantasy7.jpg", tag: "Rs 800",   author: "Shams uz Zoha"),
//     ];
//   List<Movie> historicalFiction = [
//     Movie(
//         rating: 4,
//         title: "History Of Islam", imageUrl: "assets/images/history1.jpg", tag: "Rs 1,099",  author: "Prof. Masudul Hassan"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 4,
//         title: "Bernard Cornwell", imageUrl: "assets/images/history2.jpg", tag: "Rs 1,800",  author: "Junaid Siddiqui"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 5,
//         title: "Only The Beautiful", imageUrl: "assets/images/history3.jpg", tag: "Rs 2,800",  author: "Susan Meissner"),
//     Movie(
//         description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
//         rating: 3,
//         title: "Philippa Gregory", imageUrl: "assets/images/history4.jpg", tag: "Rs 1,799",  author: "Ishtiaq Zafar"),
//     Movie(
//         rating: 2,
//         title: "Bernard Cornwell-The Last Kingdom", imageUrl: "assets/images/history5.jpg", tag: "Rs 1,050",  author: "George R.R Martin"),
//    ];
//   List<Movie> comedy = [
//     Movie(
//         rating: 3,
//         title: "Comedy", imageUrl: "assets/images/c1.jpg", tag: "Rs 1,099",  author: "Patrick Mcgee"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 4,
//         title: "Late Night With Trum", imageUrl: "assets/images/c2.jpg", tag: "Rs 1,800",  author: "Stephen J. Fransworth and S. Robert Lichter"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 5,
//         title: "Bruce Campbel", imageUrl: "assets/images/c5.jpg", tag: "Rs 2,800",  author: "Susan Meissner"),
//     Movie(
//         description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
//         rating: 3,
//         title: "Dead Funny", imageUrl: "assets/images/c6.jpg", tag: "Rs 1,799",  author: "David Gillota"),
//     Movie(
//         rating: 2,
//         title: "Molla Nasreddin", imageUrl: "assets/images/c3.jpg", tag: "Rs 1,050",  author: "Slavs and Tatars"),
//     Movie(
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
//
//
//
//         rating: 2,
//         title: "The Importance Of Being Earnest", imageUrl: "assets/images/c4.jpg", tag: "Rs 1,050",  author: "Oscar Wilde"),
//     ];
//   List<Movie> selfImprovement = [
//     Movie(
//         rating: 3,
//         title: "You Can Become The Person You Want To Be", imageUrl: "assets/images/si1.png", tag: "Rs 1,099",  author: "Prof. Ajaz Ahmed"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 4,
//         title: "Kamyabi Ky Liy Sirf Number Nhi Kafi", imageUrl: "assets/images/s2.jpg", tag: "Rs 1,800",  author: "Junaid Siddiqui"),
//     Movie(
//         description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
//         rating: 5,
//         title: "Leadership And Management", imageUrl: "assets/images/s3.jpg", tag: "Rs 2,800",  author: "Susan Meissner"),
//     Movie(
//         description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
//         rating: 3,
//         title: "Apni Tlash", imageUrl: "assets/images/s4.jpg", tag: "Rs 1,799",  author: "Qasim Ali Shah"),
//     Movie(
//         rating: 2,
//         title: "Kushhali Kuch Mushkil Nhi", imageUrl: "assets/images/s5.jpg", tag: "Rs 1,050",  author: "Prof. Arshad Javaid"),
//     Movie(
//         rating: 2,
//         title: "How To Put More Time In Your Life", imageUrl: "assets/images/s6.jpg", tag: "Rs 1,050",  author: "Droscott(Phd)"),
//     ];
//   List<Movie> technologyBooks = [
//     Movie(
//         rating: 4,
//         title: "Top Book For AI", imageUrl: "assets/images/ai1.jpg", tag: "Rs 1,899",  author: "Tmanna"),
//     Movie(
//         rating: 3,
//         title: "Artificial Intelligence Business Applications", imageUrl: "assets/images/ai2.jpg", tag: "Rs 1,200",   author: "Bob Mather"),
//     Movie(
//         rating: 3,
//         title: "AI For Beginners ", imageUrl: "assets/images/ai4.jpg", tag: "Rs 2,099",   author: "Alex Bennett"),
//     Movie(
//         rating: 4,
//         title: "Chat GPT AI Book Writing Formula", imageUrl: "assets/images/a13.jpg", tag: "Rs 1,299",  author: "Caryl Westmore"),
//   ];
//
//   Map<String, List<Movie>> getInterestMovieMap() {
//     return {
//
//       "Classic Literature 📜" : classicLiterature,
//       "Novels 📖" : novels,
//       "Dramas & Plays 🎭" : dramas,
//       "Fantasy 🔮" : fantasyBooks,
//       "Science Fiction 🚀" : scienceFiction,
//       "Romance 💕" : romance,
//       "Horror 😱" : horror,
//       "Mystery & Thriller 🕵️" : mysteryThriller,
//       "Historical Fiction 🎭" : historicalFiction,
//       "Comedy / Satire 🤣" : comedy,
//       "Self-Improvement 🏆" : selfImprovement,
//       "Technology & AI 🚀" : technologyBooks
//
//     };
//   }
//   void fetchUserData() {
//     setState(() {
//       userFuture = FirebaseFirestore.instance.collection("users").doc(widget.uid).get().then(
//             (doc) => doc.exists ? UserModelChat.fromMap(doc.data() as Map<String, dynamic>) : null,
//       );
//     });
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:  Colors.teal.shade50,
//       appBar: AppBar(
//         backgroundColor:  Colors.teal,
//         automaticallyImplyLeading: false,
//         title: Text("Profile", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
//
//         elevation: 0,
//         centerTitle: true,
//       ),
//       body: FutureBuilder<UserModelChat?>(
//         future: userFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError || !snapshot.hasData) {
//             return Center(child: Text("Error loading profile", style: TextStyle(fontSize: 18)));
//           }
//
//           UserModelChat user = snapshot.data!;
//
//           return SingleChildScrollView(
//             child: Stack(
//               children: [
//                 Column(
//                   children: [
//                     Container(
//                       height: 180,
//                       decoration: BoxDecoration(
//                         color:  Colors.teal,
//                         borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
//                       ),
//                     ),
//                     SizedBox(height: 80),
//                     Container(
//
//                       padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 20),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Text(user.fullname ?? "No Name", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
//                           SizedBox(height: 8),
//                           Text(user.email ?? "No Email", style: TextStyle(fontSize: 16, color: Colors.grey)),
//                           SizedBox(height: 16),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text("📜 About Me", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
//                            SizedBox(),
//
//                             ],
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Text(user.aboutMe ?? "No bio available", textAlign: TextAlign.justify),
//                           ),
//                           SizedBox(height: 10),
//                           _buildProfileItem("📅 Date of Birth", user.dateOfBirth),
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text("🌍 Country",
//                                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black)),
//                               Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Text(user.country ?? "Not available",
//                                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey)),
//                                   Image.network(
//                                     "https://flagcdn.com/w40/${_getCountryCode(user.country)}.png",
//                                     width: 25,
//                                     height: 15,
//                                     errorBuilder: (context, error, stackTrace) {
//                                       return Image.network(
//                                         "https://flagcdn.com/w40/pk.png",
//                                         width: 27,
//                                         height: 20,
//                                       );
//                                     },
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                           Divider(),
//                           _buildProfileItem("📞 Phone No", user.phoneNumber),
//                           _buildProfileItem("🚻 Gender", user.gender),
//                           _buildProfileItem("📝 User Type", user.userType),
//                           SizedBox(height: 10),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text("🎯 Interests", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
//                           SizedBox(),
//                             ],
//                           ),
//                           SizedBox(
//                             width: double.infinity,
//                             child: Wrap(
//                               alignment: WrapAlignment.center,
//                               spacing: 8.0,
//                               runSpacing: 8.0,
//                               children: user.interests?.map((interest) {
//                                 return Chip(
//                                   label: Text(interest),
//                                   backgroundColor: Colors.teal.shade50,
//                                 );
//                               }).toList() ??
//                                   [Text("No interests selected")],
//                             ),
//                           ),
//                            SizedBox(height: 19,),
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Container(
//                                 height: 52,
//                                 width: MediaQuery.of(context).size.width * 0.42,
//
//                                 child: ElevatedButton(
//                                   onPressed: ()  async {
//                                     final updatedUser = await Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                         builder: (context) => EditProfileScreen(user: user, uid: widget.uid),
//                                       ),
//                                     );
//
//                                     if (updatedUser != null) {
//                                       setState(() {
//                                         userFuture = Future.value(updatedUser);
//                                       });
//                                     }
//                                   },
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(
//                                         Icons.edit,
//                                         size: 20,
//                                         color: Colors.white,
//                                       ),
//                                       SizedBox(
//                                         width: 5,
//                                       ),
//                                       Text(
//                                         'Edit',
//                                         style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 14,
//                                             fontWeight: FontWeight.w600),
//                                       ),
//                                     ],
//                                   ),
//                                   style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.teal,
//                                       elevation: 0,
//                                       shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                           BorderRadius.circular(12),
//                                          )),
//                                 ),
//                               ),
//                                 Container(
//                                   height: 52,
//                                   width: MediaQuery.of(context).size.width * 0.42,
//
//                                   child: ElevatedButton(
//                                   onPressed: () async {
//                                     await FirebaseAuth.instance.signOut();
//                                     Navigator.popUntil(context, (route) => route.isFirst);
//                                     Navigator.pushReplacement(
//                                       context,
//                                       MaterialPageRoute(builder: (context) => OnboardingScreen()),
//                                     );
//                                   },
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(
//                                         Icons.exit_to_app,
//                                         size: 20,
//                                         color: Colors.white,
//                                       ),
//                                       SizedBox(
//                                         width: 5,
//                                       ),
//                                       Text(
//                                         'LogOut',
//                                         style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 14,
//                                             fontWeight: FontWeight.w600),
//                                       ),
//                                     ],
//                                   ),
//                                   style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.teal,
//                                       elevation: 0,
//                                       shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                           BorderRadius.circular(12),
//                                          )),
//                                                                 ),
//                                 ),
//                             ],
//                           ),
//                           SizedBox(height: 9,),
//                         ],
//                       ),
//                     ),
//
//                     Container(
//
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildMoviesSection(user),
//                           SizedBox(height: 20),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//                 Positioned(
//                   top: 90,
//                   left: MediaQuery.of(context).size.width / 2 - 60,
//                   child: CircleAvatar(
//                     radius: 70,
//                     backgroundImage: user.profilepic != null
//                         ? NetworkImage(user.profilepic!)
//                         : AssetImage('assets/images/profile_placeholder.png') as ImageProvider,
//                     backgroundColor: Colors.white,
//                   ),
//                 ),
//                 Positioned(
//                   top: 40,
//                   right: 20,
//                   child: IconButton(
//                     icon: Icon(Icons.edit, size: 30, color: Colors.white),
//                     onPressed: () async {
//                       final updatedUser = await Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => EditProfileScreen(user: user, uid: widget.uid),
//                         ),
//                       );
//
//                       if (updatedUser != null) {
//                         setState(() {
//                           userFuture = Future.value(updatedUser);
//                         });
//                       }
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildMoviesSection(UserModelChat user) {
//     if (user.interests == null || user.interests!.isEmpty) return Container();
//
//     final interestMovieMap = getInterestMovieMap(); // Get movies for each interest
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Text(
//             "📚 Recommended Books for You",
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Column(
//           children: List.generate(user.interests!.length, (index) {
//             String interest = user.interests![index];
//             if (interestMovieMap.containsKey(interest)) {
//               List<Movie> movies = interestMovieMap[interest]!;
//               return Column(
//                 children: [
//                   index.isEven
//                       ? _buildTrendingList(interest, movies) // 1st, 3rd, 5th... (Trending Layout)
//                       : _buildRecommendedList(interest, movies), // 2nd, 4th, 6th... (Recommended Layout)
//                   const SizedBox(height: 10), // Add spacing between rows
//                 ],
//               );
//             }
//             return Container();
//           }),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildTrendingList(String title, List<Movie> movies) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Text(
//             title,
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
//           ),
//         ),
//         const SizedBox(height: 10),
//         SizedBox(
//           height: 220,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: movies.length,
//             itemBuilder: (context, index) {
//               return TrendingCard(movie: movies[index],
//               userModel: widget.userModel,
//               firebaseUser: widget.firebaseUser,);
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildRecommendedList(String title, List<Movie> movies) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Text(
//             title,
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
//           ),
//         ),
//         const SizedBox(height: 10),
//         SizedBox(
//           height: 204,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: movies.length,
//             itemBuilder: (context, index) {
//               return RecommendedCard(movie: movies[index],
//               userModel: widget.userModel,
//               firebaseUser: widget.firebaseUser,);
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildProfileItem(String title, String? value) {
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Expanded(
//               flex: 2,
//               child: Text(
//                 title,
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//               ),
//             ),
//             Expanded(
//               flex: 3,
//               child: Text(
//                 value ?? "Not available",
//                 style: TextStyle(fontSize: 16, color: Colors.grey),
//                 textAlign: TextAlign.end,
//                 overflow: TextOverflow.ellipsis,
//                 maxLines: 1,
//                 softWrap: false,
//               ),
//             ),
//           ],
//         ),
//         Divider(),
//       ],
//     );
//   }
//   String _getCountryCode(String? countryName) {
//     Map<String, String> countryCodes = {
//       "United States": "us",
//       "Canada": "ca",
//       "United Kingdom": "gb",
//       "Germany": "de",
//       "France": "fr",
//       "India": "in",
//       "Pakistan": "pk",
//       "Australia": "au",
//       "China": "cn",
//       "Japan": "jp",
//     };
//
//     return countryCodes[countryName ?? ""] ?? "pk";
//   }
// }
class UserProfileScreenForRecommendation extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final String uid;

  const UserProfileScreenForRecommendation({super.key, required this.uid, required this.firebaseUser,
    required this.userModel});

  @override
  State<UserProfileScreenForRecommendation> createState() =>
      _UserProfileScreenForRecommendationState();
}

class _UserProfileScreenForRecommendationState extends State<UserProfileScreenForRecommendation> {
  late Future<UserModelChat?> userFuture;

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  List<Movie> classicLiterature = [
    Movie(
        description: "داستان محبت مقابلے کا انعام یافتہ ناول ۔",
        rating: 5,
        title: "Salaad se Steak Tak", imageUrl: "assets/images/literature3.jpg", tag: "Rs 1,000",   author: "Fatima Rehamn"),
    Movie(
        rating: 4,
        title: "Ijtemai Khud Kashi", imageUrl: "assets/images/poetry12.jpg", tag: "Rs 1,500",   author: "Saba Muazzam Ali"),
    Movie(
        description: "یہ کتاب ہر اس انسان کے لیے ہے جو زندگی کو سمجھنے کی کوشش میں ہلکان ہوتا رہتا ہے اورزندگی کی کشمکش میں الجھ کے خدا کے ساتھ اپنا تعلق توڑتا اور جوڑتا رہتا ہے۔",
        rating: 4,
        title: "Daastan e Zeest", imageUrl: "assets/images/literature4.jpg", tag: "Rs 1,050",   author: "Advocate Iqra Tariq"),
    Movie(
        rating: 5,
        title: "Aks e Rawanee", imageUrl: "assets/images/literature1.jpg", tag: "Rs 1,200",   author: "A Selection Of Urdu Poetry"),
    Movie(
        rating: 3,
        title: "Kauma", imageUrl: "assets/images/literature2.jpg", tag: "Rs 1,199",   author: "Iftikhar Ahmed"),

    Movie(
        description: "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
        rating: 5,
        title: "Ghaddari ka Dagh", imageUrl: "assets/images/story7.jpg", tag: "Rs 999",   author: "Zamra Irfan"),

    Movie(
        description: "اس کتاب میں ی اُن لطیف سے جذبوں کی عکاسی کی گئی ہے جن کو ہر لمحہ محسوس کرنے کی ضرورت ہوتی ہے اور اُن احساسات و جذبات کے رنگوں کی بات کی گئی ہے جن کو اگر انسان اپنے دل میں نہ صرف محسوس کرے بلکہ ان کو اگر وہ اپنے دل میں بسا لے تو اس کی زندگی گل و گلزار ہو سکتی ہے",
        rating: 4,
        title: "Muhabbat kay Rang", imageUrl: "assets/images/literature5.jpg", tag: "Rs 1,099",   author: "Afzal Ansari"),
    Movie(
        description: "اگر آپ “میں ہی کیوں؟ ” جیسے سوال کا جواب ڈھونڈ رہے ہیں تو اس کتاب کو پڑھنے میں دیر نہ کریں۔",
        rating: 5,
        title: "Qafas", imageUrl: "assets/images/afsany7.jpg", tag: "Rs 1,000",   author: "Mahwish Talib"),
    Movie(
        description: "سماج کےعناصر (اسلامی اورمغربی افکار) مصنف نےمعاشرےکےبیشترعناصراورخصوصیات کاتفصیلی تذکرہ کیاہے۔",
        rating: 3,
        title: "Samaj kay Anasir", imageUrl: "assets/images/literature6.jpg", tag: "Rs 799",   author: "Dr Azizullah Jan"),
    Movie(
        description: "سماج کےعناصر (اسلامی اورمغربی افکار) مصنف نےمعاشرےکےبیشترعناصراورخصوصیات کاتفصیلی تذکرہ کیاہے۔",
        rating: 4,
        title: "Fan e Tehqeeq", imageUrl: "assets/images/literature7.jpg", tag: "Rs 800",   author: "Ghosia Irfan"),
    Movie(
        description: "کتاب گونج، نثر، نظم اور غزل پر مشتمل دل پذیر نقش کی صورت یہ کتاب مرتب کی گئی ہے۔",
        rating: 3,
        title: "Goonj", imageUrl: "assets/images/literature8.jpg", tag: "Rs 1,199",   author: "Mariam Shoaib Admani"),
    Movie(
        rating: 3,
        title: "Adabpary", imageUrl: "assets/images/adab.jpg", tag: "Rs 900",  author: "M Naseem u Din"),
  ];
  List<Movie> novels = [
    Movie(
        rating: 5,
        title: "Dast e Imtehan", imageUrl: "assets/images/novels1.jpg", tag: "Rs 1,250",   author: "Zaffar Manzoor Meeraki"),
    Movie(
        rating: 4,
        title: "Andaz e Rabt", imageUrl: "assets/images/novel2.jpg", tag: "Rs 1,199",   author: "Javeria Siddique"),

    Movie(
        rating: 3,
        title: "Tum bin Jiya Jae Kese", imageUrl: "assets/images/novel3.jpg", tag: "Rs 1,200",   author: "Sumaira Kulsoom"),
    Movie(
        rating: 3,
        title: "Ghaibana si Muhabbat", imageUrl: "assets/images/novel4.jpg", tag: "Rs 1,250",   author: "Safia Alam"),


    Movie(
        rating: 5,
        title: "Mohabbat Parast", imageUrl: "assets/images/novel5.jpg", tag: "Rs 800",   author: "Dr Atteeq"),

    Movie(
        rating: 3,
        title: "Thokren", imageUrl: "assets/images/novel6.jpg", tag: "Rs 1,050",  author: "Waqar Ahmed Pari"),

    Movie(
        rating: 5,
        title: "Siraat e Mustiqeem", imageUrl: "assets/images/story1.jpg", tag: "Rs 1,050",  author: "Shazia Rana"),

  ];
  List<Movie> dramas = [
    Movie(
        rating: 5,
        title: "Khaak", imageUrl: "assets/images/afsany1.jpg", tag: "Rs 1,200",  author: "Hafsa Saeed"),
    Movie(
        rating: 3,
        title: "Ishq Jazeera", imageUrl: "assets/images/afsany2.jpg", tag: "Rs 1,200",  author: "Kiran Dildar"),
    Movie(
        rating: 4,
        title: "Pehla Aasman", imageUrl: "assets/images/afsany3.jpg", tag: "Rs 899",  author: "Saleha Nauman"),
    Movie(
        rating: 2,
        title: "Illa Hu", imageUrl: "assets/images/afsany4.jpg", tag: "Rs 699",  author: "Sunehr Ishaq"),
    Movie(
        rating: 2,
        title: "Tere Rubroo", imageUrl: "assets/images/afsnay5.jpg", tag: "Rs 850",  author: "Shaikh Farooq Ahmed"),
    Movie(
        rating: 3,
        title: "Jaam e Bay Talab", imageUrl: "assets/images/afsany5.jpg", tag: "Rs 1,599",  author: "Shifa Huma"),
    Movie(
        rating: 2,
        title: "Zandagi Rehmat ya Zehmat", imageUrl: "assets/images/afsany6.jpg", tag: "Rs 1,000",  author: "Suriya Rasool Buksh, Nafeeza Abdul Jalil"),
    Movie(
        description: "وطن کے تحفظ کے لیے اپنی جان پہ کھیل جانے والوں کیلئے ایک چھوٹی سی کہانی قلم بند کی گئی ہے۔",
        rating: 5,
        title: "Ghaddari ka Dagh", imageUrl: "assets/images/story7.jpg", tag: "Rs 999",   author: "Zamra Irfan"),
  ];
  List<Movie> fantasyBooks = [
    Movie(
        rating: 4,
        title: "Mudslinging", imageUrl: "assets/images/fantasy2.jpeg", tag: "Rs 899",  author: "Nauman Afzal"),
    Movie(
        rating: 3,
        title: "Life Lessons", imageUrl: "assets/images/fantasy4.jpg", tag: "Rs 1,200",   author: "Fatima Niaz Malook"),
    Movie(
        rating: 3,
        title: "The Human Infection And Selected Essays", imageUrl: "assets/images/fantasy1.jpg", tag: "Rs 999",   author: "Dr Muhammad Ahmed Abdullah"),
    Movie(
        rating: 4,
        title: "The Song She never Got to Sing", imageUrl: "assets/images/fantasy3.jpeg", tag: "Rs 999",  author: "F.K. Jadoon"),
    Movie(
        rating: 4,
        title: "Pakistan Traveller", imageUrl: "assets/images/fantasy5.jpg", tag: "Rs 1,600",  author: "Tim Blight"),
    Movie(
        description: "An aesthetic aroma of life and thoughts” is a collection of thought provoking prose poetry.",
        rating: 3,
        title: "An Aesthetic Aroma of Life And Thoughts", imageUrl: "assets/images/fantasy6.jpg", tag: "Rs 1,000",  author: "Afshan Kanwal"),
  ];
  List<Movie> scienceFiction = [
    Movie(
        rating: 4,
        title: "Inqilabi Ejadat Or Dryaftain", imageUrl: "assets/images/science6.jpg", tag: "Rs 1,099",  author: "Jameel Ahmed"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 4,
        title: "Aik Tha Algorithm", imageUrl: "assets/images/science8.jpg", tag: "Rs 800",  author: "Zeeshan ul Hassan Usmani, Aleem Ahmed"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 5,
        title: "Bible Quran Or Jadeed Science", imageUrl: "assets/images/science9.jpg", tag: "Rs 2,800",  author: "Dr Zakir Naik"),
    Movie(
        description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
        rating: 3,
        title: "Ghareeb Heray", imageUrl: "assets/images/science7.jpg", tag: "Rs 799",  author: "Ishtiaq Ahmed"),
    Movie(
        rating: 2,
        title: "Muslims Scholars And Scientist", imageUrl: "assets/images/science5.jpg", tag: "Rs 1,050",  author: "Junaid Siddiqui"),
    Movie(
        rating: 5,
        title: "Hide And Seek", imageUrl: "assets/images/science1.webp", tag: "Rs 1,800",   author: "Olivia Wilsion"),
    Movie(
        rating: 3,
        title: "The Best Science Fiction Of The Year", imageUrl: "assets/images/science2.jpg", tag: "Rs 1,200",  author: "Neil Clarke"),
    Movie(
        rating: 4,
        title: "The Great Book Of Clarke", imageUrl: "assets/images/science3.jpeg", tag: "Rs 999",  author: "Yasmin Elahi"),
    Movie(
        rating: 5,
        title: "Dread Space", imageUrl: "assets/images/science4.jpg", tag: "Rs 1,899",  author: "Eric Fomley"),




  ];
  List<Movie> romance = [
    Movie(
        rating: 5,
        title: "Caged Butterfly", imageUrl: "assets/images/emotional1.jpg", tag: "Rs 1,800",   author: "Dua Baber"),
    Movie(
        rating: 3,
        title: "Sweet Depression", imageUrl: "assets/images/emotional2.jpg", tag: "Rs 1,200",  author: "Eman Fatima Nabil"),
    Movie(
        rating: 4,
        title: "Confessions of a Grandmother", imageUrl: "assets/images/emotional3.jpg", tag: "Rs 999",  author: "Yasmin Elahi"),
    Movie(
        rating: 5,
        title: "Chase of Beauty", imageUrl: "assets/images/emotional4.jpg", tag: "Rs 899",  author: "Konab Ghumman"),
    Movie(
        rating: 5,
        title: "Unthankful Society", imageUrl: "assets/images/emotional5.jpg", tag: "Rs 1,050",  author: "Safia Alam"),
    Movie(
        rating: 4,
        title: "Emotional Legacy", imageUrl: "assets/images/emotional6.jpg", tag: "Rs 1,099",  author: "Laila Sandlaeen"),
    Movie(
        description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
        rating: 3,
        title: "Gul – The Flower", imageUrl: "assets/images/romance6.jpg", tag: "Rs 799",  author: "Cydrah Asad"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 4,
        title: "I Have Sky in Place of Soul", imageUrl: "assets/images/romance7.jpg", tag: "Rs 800",  author: "Sara Nazir"),
  ];
  List<Movie> horror = [

    Movie(
        rating: 5,
        title: "Mai Aik Jasoos Tha", imageUrl: "assets/images/horror2.jpg", tag: "Rs 1,800",   author: "Tariq Ismail Sagar"),
    Movie(
        rating: 3,
        title: "Bnd Haweli", imageUrl: "assets/images/horror3.jpeg", tag: "Rs 1,200",  author: "M.A Rahat"),
    Movie(
        rating: 4,
        title: "Mrg Anboh", imageUrl: "assets/images/horror4.jpg", tag: "Rs 2,299",  author: "Mushraf Alam Zoqi"),
    Movie(
        rating: 5,
        title: "Makan Ka Shikar", imageUrl: "assets/images/horror5.jpg", tag: "Rs 1,899",  author: "Ishtiaq Ahmed"),

  ];
  List<Movie> mysteryThriller = [
    Movie(
        rating: 5,
        title: "Qalandar: Earth Needed A Superhero", imageUrl: "assets/images/suspense1.jpg", tag: "Rs 1,000",   author: "Faraz Ahmed"),
    Movie(
        rating: 4,
        title: "Divided Species", imageUrl: "assets/images/suspense2.jpg", tag: "Rs 695",   author: "Muhammad Omar Iftikhar"),
    Movie(
        rating: 3,
        title: "The Hawthorne Asylum", imageUrl: "assets/images/suspense3.jpg", tag: "Rs 1,499",   author: "Natasha Mubashar"),
    Movie(
        rating: 4,
        title: "The Biggest Sin", imageUrl: "assets/images/suspense4.jpg", tag: "Rs 999",  author: "Aasma Batool"),
    Movie(
        rating: 3,
        title: "Spectacle of a Deceit – True Story", imageUrl: "assets/images/suspense5.jpg", tag: "Rs 800",  author: "Haroon Qureshi"),
    Movie(
        rating: 4,
        title: "The Grim Hours", imageUrl: "assets/images/suspense6.jpg", tag: "Rs 1,399",   author: "Rafay Baloch"),
    Movie(
        rating: 5,
        title: "When the Heavens Split Asunder", imageUrl: "assets/images/suspense7.jpg", tag: "Rs 999",   author: "Seemeen Khan Yousufzai"),
    Movie(
        description: "Murder mystery 1 is about a murder of a magician who was killed while the performance of his trick.",
        rating: 4,
        title: "Murder Mystery 1", imageUrl: "assets/images/fantasy7.jpg", tag: "Rs 800",   author: "Shams uz Zoha"),
  ];
  List<Movie> historicalFiction = [
    Movie(
        rating: 4,
        title: "History Of Islam", imageUrl: "assets/images/history1.jpg", tag: "Rs 1,099",  author: "Prof. Masudul Hassan"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 4,
        title: "Bernard Cornwell", imageUrl: "assets/images/history2.jpg", tag: "Rs 1,800",  author: "Junaid Siddiqui"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 5,
        title: "Only The Beautiful", imageUrl: "assets/images/history3.jpg", tag: "Rs 2,800",  author: "Susan Meissner"),
    Movie(
        description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
        rating: 3,
        title: "Philippa Gregory", imageUrl: "assets/images/history4.jpg", tag: "Rs 1,799",  author: "Ishtiaq Zafar"),
    Movie(
        rating: 2,
        title: "Bernard Cornwell-The Last Kingdom", imageUrl: "assets/images/history5.jpg", tag: "Rs 1,050",  author: "George R.R Martin"),
  ];
  List<Movie> comedy = [
    Movie(
        rating: 3,
        title: "Comedy", imageUrl: "assets/images/c1.jpg", tag: "Rs 1,099",  author: "Patrick Mcgee"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 4,
        title: "Late Night With Trum", imageUrl: "assets/images/c2.jpg", tag: "Rs 1,800",  author: "Stephen J. Fransworth and S. Robert Lichter"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 5,
        title: "Bruce Campbel", imageUrl: "assets/images/c5.jpg", tag: "Rs 2,800",  author: "Susan Meissner"),
    Movie(
        description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
        rating: 3,
        title: "Dead Funny", imageUrl: "assets/images/c6.jpg", tag: "Rs 1,799",  author: "David Gillota"),
    Movie(
        rating: 2,
        title: "Molla Nasreddin", imageUrl: "assets/images/c3.jpg", tag: "Rs 1,050",  author: "Slavs and Tatars"),
    Movie(























        rating: 2,
        title: "The Importance Of Being Earnest", imageUrl: "assets/images/c4.jpg", tag: "Rs 1,050",  author: "Oscar Wilde"),
  ];
  List<Movie> selfImprovement = [
    Movie(
        rating: 3,
        title: "You Can Become The Person You Want To Be", imageUrl: "assets/images/si1.png", tag: "Rs 1,099",  author: "Prof. Ajaz Ahmed"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 4,
        title: "Kamyabi Ky Liy Sirf Number Nhi Kafi", imageUrl: "assets/images/s2.jpg", tag: "Rs 1,800",  author: "Junaid Siddiqui"),
    Movie(
        description: "I’ve Sky In Place Of Soul ‘ is a small collection of poems, beaded one by one by young poet Sara Nazir.",
        rating: 5,
        title: "Leadership And Management", imageUrl: "assets/images/s3.jpg", tag: "Rs 2,800",  author: "Susan Meissner"),
    Movie(
        description: "This is the story of GUL, not only one or two but of all the Gul around the Globe.",
        rating: 3,
        title: "Apni Tlash", imageUrl: "assets/images/s4.jpg", tag: "Rs 1,799",  author: "Qasim Ali Shah"),
    Movie(
        rating: 2,
        title: "Kushhali Kuch Mushkil Nhi", imageUrl: "assets/images/s5.jpg", tag: "Rs 1,050",  author: "Prof. Arshad Javaid"),
    Movie(
        rating: 2,
        title: "How To Put More Time In Your Life", imageUrl: "assets/images/s6.jpg", tag: "Rs 1,050",  author: "Droscott(Phd)"),
  ];
  List<Movie> technologyBooks = [
    Movie(
        rating: 4,
        title: "Top Book For AI", imageUrl: "assets/images/ai1.jpg", tag: "Rs 1,899",  author: "Tmanna"),
    Movie(
        rating: 3,
        title: "Artificial Intelligence Business Applications", imageUrl: "assets/images/ai2.jpg", tag: "Rs 1,200",   author: "Bob Mather"),
    Movie(
        rating: 3,
        title: "AI For Beginners ", imageUrl: "assets/images/ai4.jpg", tag: "Rs 2,099",   author: "Alex Bennett"),
    Movie(
        rating: 4,
        title: "Chat GPT AI Book Writing Formula", imageUrl: "assets/images/a13.jpg", tag: "Rs 1,299",  author: "Caryl Westmore"),
  ];

  Map<String, List<Movie>> getInterestMovieMap() {
    return {

      "Classic Literature 📜" : classicLiterature,
      "Novels 📖" : novels,
      "Dramas & Plays 🎭" : dramas,
      "Fantasy 🔮" : fantasyBooks,
      "Science Fiction 🚀" : scienceFiction,
      "Romance 💕" : romance,
      "Horror 😱" : horror,
      "Mystery & Thriller 🕵️" : mysteryThriller,
      "Historical Fiction 🎭" : historicalFiction,
      "Comedy / Satire 🤣" : comedy,
      "Self-Improvement 🏆" : selfImprovement,
      "Technology & AI 🚀" : technologyBooks

    };
  }
  void fetchUserData() {
    setState(() {
      userFuture = FirebaseFirestore.instance.collection("users").doc(widget.uid).get().then(
            (doc) => doc.exists ? UserModelChat.fromMap(doc.data() as Map<String, dynamic>) : null,
      );
    });
  }

  String calculateAge(String? dobString) {
    if (dobString == null || dobString.isEmpty) return "Not available";
    try {
      final format = DateFormat("dd MMMM yyyy");
      final dob = format.parse(dobString);
      final today = DateTime.now();
      int age = today.year - dob.year;
      if (today.month < dob.month || (today.month == dob.month && today.day < dob.day)) {
        age--;
      }
      return "$age";
    } catch (e) {
      return "Invalid DOB";
    }
  }

  @override
  Widget build(BuildContext context) {

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(widget.firebaseUser.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error loading profile'));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || !snapshot.data!.exists) {
          return Center(child: Text('No profile data found'));
        }

        final userData = snapshot.data!.data() as Map<String, dynamic>;
        final user = UserModelChat.fromMap(userData);
        return Scaffold(
            backgroundColor:  Colors.teal.shade50,
            appBar: AppBar(
              backgroundColor:  Colors.teal,
              automaticallyImplyLeading: false,
              title: Text("Profile", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              elevation: 0,
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              child: Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        height: 180,
                        decoration: BoxDecoration(
                          color:  Colors.teal,
                          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                        ),
                      ),
                      SizedBox(height: 80),
                      Container(

                        padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(user.fullname ?? "No Name", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Text(user.email ?? "No Email", style: TextStyle(fontSize: 16, color: Colors.grey)),
                            SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("📜 About Me", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                                SizedBox(),

                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(user.aboutMe ?? "No bio available", textAlign: TextAlign.justify),
                            ),
                            SizedBox(height: 10),
                            _buildProfileItem("📅 Date of Birth", user.dateOfBirth),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("🌍 Country",
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black)),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(user.country ?? "Not available",
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey)),
                                    Image.network(
                                      "https://flagcdn.com/w40/${_getCountryCode(user.country)}.png",
                                      width: 25,
                                      height: 15,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Image.network(
                                          "https://flagcdn.com/w40/pk.png",
                                          width: 27,
                                          height: 20,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Divider(),
                            _buildProfileItem("📞 Phone No", user.phoneNumber),
                            _buildProfileItem("🚻 Gender", user.gender),
                            _buildProfileItem("🎂 Age", calculateAge(user.dateOfBirth)),
                            _buildProfileItem("📝 User Type", user.userType),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("🎯 Interests", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                                SizedBox(),
                              ],
                            ),
                            SizedBox(
                              width: double.infinity,
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 8.0,
                                runSpacing: 8.0,
                                children: user.interests?.map((interest) {
                                  return Chip(
                                    label: Text(interest),
                                    backgroundColor: Colors.teal.shade50,
                                  );
                                }).toList() ??
                                    [Text("No interests selected")],
                              ),
                            ),
                            SizedBox(height: 19,),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 52,
                                  width: MediaQuery.of(context).size.width * 0.42,

                                  child: ElevatedButton(
                                    onPressed: ()  async {
                                      final updatedUser = await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => EditProfileScreen(user: user, uid: widget.uid),
                                        ),
                                      );

                                      if (updatedUser != null) {
                                        setState(() {
                                          userFuture = Future.value(updatedUser);
                                        });
                                      }
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.edit,
                                          size: 20,
                                          color: Colors.white,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'Edit',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.teal,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(12),
                                        )),
                                  ),
                                ),
                                Container(
                                  height: 52,
                                  width: MediaQuery.of(context).size.width * 0.42,

                                  child: ElevatedButton(
                                    onPressed: () async {
                                      await FirebaseAuth.instance.signOut();
                                      Navigator.popUntil(context, (route) => route.isFirst);
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(builder: (context) => OnboardingScreen()),
                                      );
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.exit_to_app,
                                          size: 20,
                                          color: Colors.white,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'LogOut',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.teal,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(12),
                                        )),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 9,),
                          ],
                        ),
                      ),

                      Container(

                        decoration: BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildMoviesSection(user),
                            SizedBox(height: 20),
                          ],
                        ),
                      )
                    ],
                  ),
                  Positioned(
                    top: 90,
                    left: MediaQuery.of(context).size.width / 2 - 60,
                    child: CircleAvatar(
                      radius: 70,
                      backgroundImage: user.profilepic != null
                          ? NetworkImage(user.profilepic!)
                          : AssetImage('assets/images/profile_placeholder.png') as ImageProvider,
                      backgroundColor: Colors.white,
                    ),
                  ),
                  Positioned(
                    top: 40,
                    right: 20,
                    child: IconButton(
                      icon: Icon(Icons.edit, size: 30, color: Colors.white),
                      onPressed: () async {
                        final updatedUser = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfileScreen(user: user, uid: widget.uid),
                          ),
                        );

                      },
                    ),
                  ),
                ],
              ),
            )

        );
      },
    );

  }































  Widget _buildMoviesSection(UserModelChat user) {
    if (user.interests == null || user.interests!.isEmpty) return Container();

    final interestMovieMap = getInterestMovieMap(); // Get movies for each interest

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "📚 Recommended Books for You",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 10),
        Column(
          children: List.generate(user.interests!.length, (index) {
            String interest = user.interests![index];
            if (interestMovieMap.containsKey(interest)) {
              List<Movie> movies = interestMovieMap[interest]!;
              return Column(
                children: [
                  index.isEven
                      ? _buildTrendingList(interest, movies) // 1st, 3rd, 5th... (Trending Layout)
                      : _buildRecommendedList(interest, movies), // 2nd, 4th, 6th... (Recommended Layout)
                  const SizedBox(height: 10), // Add spacing between rows
                ],
              );
            }
            return Container();
          }),
        ),
      ],
    );
  }

  Widget _buildTrendingList(String title, List<Movie> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return TrendingCard(movie: movies[index],
                userModel: widget.userModel,
                firebaseUser: widget.firebaseUser,);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendedList(String title, List<Movie> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 204,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return RecommendedCard(movie: movies[index],
                userModel: widget.userModel,
                firebaseUser: widget.firebaseUser,);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProfileItem(String title, String? value) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 2,
              child: Text(
                title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                value ?? "Not available",
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.end,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                softWrap: false,
              ),
            ),
          ],
        ),
        Divider(),
      ],
    );
  }
  String _getCountryCode(String? countryName) {
    Map<String, String> countryCodes = {
      "United States": "us",
      "Canada": "ca",
      "United Kingdom": "gb",
      "Germany": "de",
      "France": "fr",
      "India": "in",
      "Pakistan": "pk",
      "Australia": "au",
      "China": "cn",
      "Japan": "jp",
    };

    return countryCodes[countryName ?? ""] ?? "pk";
  }
}











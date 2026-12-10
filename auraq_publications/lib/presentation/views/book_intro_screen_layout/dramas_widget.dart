import 'package:flutter/material.dart';

import '../../../model/user_model_chat.dart';
import 'books_intro_screen_layout.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'detail_screen.dart';
// class DramasWidget extends StatelessWidget {
//   final Movie moviesClass;
//
//   const DramasWidget({super.key, required this.moviesClass});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: moviesClass.imageUrl, name: moviesClass.title)));
//         //
//       },
//       child: Container(
//         width: MediaQuery.of(context).size.width * 0.46,
//         margin: const EdgeInsets.only(left: 8, right: 8),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: Colors.white10,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Stack(
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.asset(moviesClass.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 150),
//                 ),
//                 if (moviesClass.isNew)
//                   Positioned(
//
//                     top: 5,
//                     left: 5,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                       decoration: BoxDecoration(
//                         color: Colors.red,
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                       child: Text(
//                         maxLines: 1,
//                         overflow:
//                         TextOverflow.ellipsis,
//                         moviesClass.tag,
//                         style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//             const SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 5),
//               child: Text(
//                 moviesClass.title,
//                 style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
//               child: Row(
//                 children: const [
//                   Icon(Icons.lock, color: Colors.yellow, size: 14),
//                   SizedBox(width: 4),
//                   Text(
//                       maxLines: 1,
//                       overflow:
//                       TextOverflow.ellipsis,
//                       "Free trial", style: TextStyle(color: Colors.white, fontSize: 12)),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class DramasWidget extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie movie;

  const DramasWidget({super.key, required this.userModel, required this.firebaseUser, required this.movie});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            rating: movie.rating!,
            firebaseUser: firebaseUser,
            userModel: userModel,
            tag: movie.tag,       author : movie.author,  name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.46,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffF5F5F5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 190),
                ),
                if (movie.isNew)
                  Positioned(
                    top: 46,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        movie.tag,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/bookpage.png',
                    width: 12,
                    height: 12,
                    color: Color(0xff323232),
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.title,
                      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),

                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:  [
                  Image.asset(
                    'assets/images/profileicon.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.author, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/pricebook.png',
                    color: Color(0xff323232),
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        movie.tag, style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';

import '../../../model/user_model_chat.dart';
import 'books_intro_screen_layout.dart';
import 'detail_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DramasWidgetExplore extends StatelessWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final Movie moviesClass;

  const DramasWidgetExplore({super.key, required this.moviesClass, required this.firebaseUser,
  required this.userModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              rating: moviesClass.rating!,
              userModel: userModel,
              firebaseUser: firebaseUser,
              tag: moviesClass.tag,
              author : moviesClass.author,
              img: moviesClass.imageUrl,
              name: moviesClass.title,
            ),
          ),
        );
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.46,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    moviesClass.imageUrl,
                    fit: BoxFit.fill,
                    width: MediaQuery.of(context).size.width * 0.46,
                    height: 150,
                  ),
                ),
                if (moviesClass.isNew)
                  Positioned(
                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        moviesClass.tag,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                moviesClass.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5), // 5px spacing below
              child: Row(
                mainAxisSize: MainAxisSize.min, // Ensures Row only takes necessary width
                children: [
                  Icon(Icons.lock, color: Colors.yellow, size: 14),
                  SizedBox(width: 4), // Space between icon and text
                  Text(
                    "Free trial",
                    style: TextStyle(color: Colors.white, fontSize: 12),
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

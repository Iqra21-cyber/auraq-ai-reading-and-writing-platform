import 'package:auraq_publications/model/user_model_chat.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
 static Future<UserModelChat?> getUserModelById(String uid) async {
    UserModelChat? userModel;
   DocumentSnapshot docSnap = await FirebaseFirestore.instance.collection("users").doc(uid).get();
   if(docSnap.data() != null) {
     userModel = UserModelChat.fromMap(docSnap.data() as Map<String, dynamic>);
   }
   return userModel;
  }
}
import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/api_model/login_model.dart';
import '../../../model/user_model_chat.dart';

Future<void> saveUserData(String fullname, String profilepic) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString('fullname', fullname);
  await prefs.setString('profilepic', profilepic);
}

Future<void> _saveAdminLoginStatus(UserModelChat userModel, User firebaseUser) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isAdminLoggedIn', true);
  await prefs.setString('adminFullName', userModel.fullname!);
  await prefs.setString('adminProfilePic', userModel.profilepic!);
  await prefs.setString('adminEmail', firebaseUser.email ?? "");
}


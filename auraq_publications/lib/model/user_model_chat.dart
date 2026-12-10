// class UserModelChat{
//   String? uid;
//   String? fullname;
//   String? email;
//   String? profilepic;
//   UserModelChat({this.uid, this.fullname, this.email, this.profilepic});
//   UserModelChat.fromMap(Map<String, dynamic> map) {
//     uid = map["uid"];
//     fullname = map["fullname"];
//     email = map["email"];
//     profilepic = map["profilepic"];
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       "uid" : uid,
//       "fullname" : fullname,
//       "email" : email,
//       "profilepic" : profilepic,
//     };
//   }
//
// }
class UserModelChat{
  String? uid;
  String? fullname;
  String? email;
  String? profilepic;
  String? dateOfBirth;
  String? phoneNumber;
  String? country;
  List<String>? interests; // Store selected interests as a list of strings
  String? aboutMe;
  String? gender; // Added gender field
  String? userType;
  UserModelChat({this.uid, this.fullname, this.email, this.profilepic, this.dateOfBirth, this.phoneNumber,
    this.country, this.interests, this.aboutMe, this.gender, this.userType});
  UserModelChat.fromMap(Map<String, dynamic> map) {
    uid = map["uid"];
    fullname = map["fullname"];
    email = map["email"];
    profilepic = map["profilepic"];
    dateOfBirth =  map["dateOfBirth"];
    phoneNumber = map["phoneNumber"];
    country =  map["country"];
    interests = List<String>.from(map["interests"] ?? []); // Ensure it's a list
    aboutMe = map["aboutMe"];
    gender = map["gender"]; // Read gender from Firestore
    userType = map["userType"];

  }

  Map<String, dynamic> toMap() {
    return {
      "uid" : uid,
      "fullname" : fullname,
      "email" : email,
      "profilepic" : profilepic,
      "dateOfBirth": dateOfBirth,
      "phoneNumber": phoneNumber,
      "country": country,
      "interests": interests ?? [],
      "aboutMe": aboutMe ?? "",
      "gender": gender ?? "", // Store gender in Firestore
      "userType": userType ?? "",
    };
  }

}
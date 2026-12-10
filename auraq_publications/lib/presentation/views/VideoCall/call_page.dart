import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:firebase_auth/firebase_auth.dart';



class CallPage extends StatelessWidget {
  final String callId;
  final String callType;

  CallPage({
    super.key,
    required this.callId,
    required this.callType,
  });

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text("User not logged in"),
        ),
      );
    }

    final String userId = user.uid;
    final String userName = user.displayName ?? "User_$userId";

    ZegoUIKitPrebuiltCallConfig config;

    switch (callType) {
      case 'group_video':
        config = ZegoUIKitPrebuiltCallConfig.groupVideoCall();
        break;
      case 'group_audio':
        config = ZegoUIKitPrebuiltCallConfig.groupVoiceCall();
        break;
      case 'one_on_one_video':
      default:
        config = ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall();
        break;
    }

    return ZegoUIKitPrebuiltCall(
      appID: 1693508440,
      appSign: '3b5325966e2d3329341fc38a905d4b88e6c9794a12fc3c8a687133ebb5e1e233',
      callID: callId,
      userID: userId,
      userName: userName,
      config: config,
    );
  }
}
// class CallPage extends StatelessWidget {
//   final String callId;
//   final String callType; // 'one_on_one_video', 'group_video', 'group_audio'
//   final String userId = Random().nextInt(1000000).toString();

//   CallPage({
//     super.key,
//     required this.callId,
//     required this.callType,
//   });


//   @override
//   Widget build(BuildContext context) {
//     ZegoUIKitPrebuiltCallConfig config;

//     switch (callType) {
//       case 'group_video':
//         config = ZegoUIKitPrebuiltCallConfig.groupVideoCall();
//         break;
//       case 'group_audio':
//         config = ZegoUIKitPrebuiltCallConfig.groupVoiceCall();
//         break;
//       case 'one_on_one_video':
//       default:
//         config = ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall();
//         break;
//     }
//     return ZegoUIKitPrebuiltCall(appID: 131840993,
//         appSign: '5aee3414d9378a5c634c079c8654140907655675680a58494f47bebd2563702c',

//         callID: callId, userID: userId, userName: 'User $userId', config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall());
//   }
// }

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'call_page.dart';
class VideoCall extends StatefulWidget {
  const VideoCall({super.key});

  @override
  State<VideoCall> createState() => _VideoCallState();

}

class _VideoCallState extends State<VideoCall> {
  final TextEditingController callIDController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  String selectedCallType = 'one_on_one_video';
  void _startCall(BuildContext context) {
    final callID = callIDController.text.trim();
    if(callID.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please Enter Call Id")));
      return;

    }
    saveCallID(callID, selectedCallType);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CallPage(
          callId: callID,
          callType: selectedCallType,
        ),
      ),
    );
  }


  Future<void> saveCallID(String id, String callType) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList('savedCalls') ?? [];

    // Avoid duplicates by checking existing JSON
    final exists = existing.any((item) {
      final decoded = json.decode(item);
      return decoded['callId'] == id && decoded['callType'] == callType;
    });

    if (!exists) {
      final callData = json.encode({'callId': id, 'callType': callType});
      existing.add(callData);
      await prefs.setStringList('savedCalls', existing);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Video Call"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             Text("Start Video Call" , style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
              SizedBox(height: 20,),
              TextField(
                controller: callIDController,
                decoration: InputDecoration(
                  hintText: 'Enter Call ID',
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedCallType,
                decoration: InputDecoration(
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: [
                  DropdownMenuItem(
                      child: Text('One-on-One Video'),
                      value: 'one_on_one_video'),
                  DropdownMenuItem(
                      child: Text('Group Video'), value: 'group_video'),
                  DropdownMenuItem(
                      child: Text('Group Audio'), value: 'group_audio'),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedCallType = value!;
                  });
                },
              ),

              SizedBox(height: 16,),

              ElevatedButton.icon(onPressed: (){
                _startCall(context);
              }, label: Text('Start Call', style: TextStyle(color: Colors.white),),
              icon: Icon(Icons.video_call, color: Colors.white,),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size.fromHeight(50),
                  backgroundColor: Colors.teal,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)
                  )
                ),

              )

            ],
          ),
        ),
      ),
    );
  }
}



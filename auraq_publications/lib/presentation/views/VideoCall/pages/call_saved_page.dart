import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../call_page.dart';
// class CallSavedPage extends StatefulWidget {
//   const CallSavedPage({super.key});
//
//   @override
//   State<CallSavedPage> createState() => _CallSavedPageState();
// }
//
// class _CallSavedPageState extends State<CallSavedPage> {
//   List<String> _savedCallIDs = [];
//
//   @override
//   void initState() {
//     _loadSavedCallIDs();
//     super.initState();
//   }
//   Future<void> _loadSavedCallIDs() async{
//     final prefs = await SharedPreferences.getInstance();
//     final saved = prefs.getStringList('savedCallIDs') ?? [];
//     setState(() {
//       _savedCallIDs = saved;
//     });
//   }
//
//   void _startCall(BuildContext context , String callID) {
//     Navigator.push(context, MaterialPageRoute(builder: (context) => CallPage(callId: callID)));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Saved Calls' ),
//         centerTitle: true,
//       ),
//       body: _savedCallIDs.isEmpty ? Center(child: Text('No saved call yet'),) :
//       ListView.builder(
//           itemCount: _savedCallIDs.length,
//           itemBuilder: (_ , index) {
//             final id = _savedCallIDs[index];
//             return ListTile(
//               title: Text('Call iD : $id'),
//               leading: Icon(Icons.call),
//               trailing: Icon(Icons.arrow_forward),
//               onTap: () => _startCall(context, id),
//             );
//           }),
//     );
//   }
// }
class CallSavedPage extends StatefulWidget {
  const CallSavedPage({super.key});

  @override
  State<CallSavedPage> createState() => _CallSavedPageState();
}

class _CallSavedPageState extends State<CallSavedPage> {
  List<Map<String, String>> _savedCalls = [];

  @override
  void initState() {
    _loadSavedCalls();
    super.initState();
  }

  Future<void> _loadSavedCalls() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('savedCalls') ?? [];
    setState(() {
      _savedCalls = saved.map((e) => Map<String, String>.from(json.decode(e))).toList();
    });
  }

  void _startCall(BuildContext context, String callId, String callType) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CallPage(callId: callId, callType: callType),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Saved Calls'),
        centerTitle: true,
      ),
      body: _savedCalls.isEmpty
          ? Center(child: Text('No saved call yet'))
          : ListView.builder(
        itemCount: _savedCalls.length,
        itemBuilder: (_, index) {
          final call = _savedCalls[index];
          return ListTile(
            title: Text('Call ID: ${call['callId']}'),
            subtitle: Text('Type: ${call['callType']}'),
            leading: Icon(Icons.call),
            trailing: Icon(Icons.arrow_forward),
            onTap: () => _startCall(context, call['callId']!, call['callType']!),
          );
        },
      ),
    );
  }
}




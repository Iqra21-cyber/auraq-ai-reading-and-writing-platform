import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../model/api_model/DropDwonModel.dart';

class Dropdownexample extends StatefulWidget{
  @override
  State<Dropdownexample> createState() => _DropdownexampleState();
}

class _DropdownexampleState extends State<Dropdownexample> {
  Future<List<DropDwonModel>> getPost() async {
    try {
      final response = await http.get(
          Uri.parse("https://jsonplaceholder.typicode.com/posts"));
      final body = json.decode(response.body) as List;
      if (response.statusCode == 200) {
        return body.map((e) {
          final map = e as Map<String, dynamic>;
          return DropDwonModel(
            id: map['id'],
            title: map['title'],
            userId: map['userId'],
            body: map['body'],
          );
        }).toList();
      }
    }on SocketException{
      throw Exception("Something went wrong");
    }
    throw Exception("No Internet");
  }

  Future<List<DropDwonModel>> getList() async {
    try{
      final response = await http.get(Uri.parse(""));
      final body = json.decode(response.body) as List;
       if(response.statusCode == 200) {
         return body.map((e) {
           final map = e as Map<String, dynamic>;
           return DropDwonModel(
             id: map['id'],
           );
         }).toList();
       }
    }on SocketException{
      throw Exception("Something went wrong");
    }
    throw Exception("No Internet");
  }

  var selectedValue;

  @override
  Widget build(BuildContext context) {
     return Scaffold(
       body: Column(
         children: [
           FutureBuilder(future: getPost(), builder: (context, snapshot){
            if(snapshot.hasData){
              return DropdownButton(
                isExpanded: true,
                value: selectedValue ,
                  hint: Text("Select Value"),
                  items : snapshot.data!.map((e){
                    return DropdownMenuItem(
                        value: e.title.toString(),
                        child: Text(e.title.toString()));
             }).toList(),
                  onChanged: (value){
                selectedValue = value;
                setState(() {
                });
              });
            }else{
              return CircularProgressIndicator();
            }
           }),

         ],
       ),
     );
  }
}


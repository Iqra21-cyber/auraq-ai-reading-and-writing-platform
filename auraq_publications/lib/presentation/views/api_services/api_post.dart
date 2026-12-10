import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../model/api_model/PostModel.dart';
import 'package:http/http.dart' as http;


class ApiModel extends StatefulWidget{
  @override
  State<ApiModel> createState() => _ApiModelState();
}

class _ApiModelState extends State<ApiModel> {
  List<PostModel> postList = [];
  Future<List<PostModel>> getPostApi ()async{
    final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts"));
    var data = jsonDecode(response.body.toString());
    if(response.statusCode == 200) {
      postList.clear();
      for(Map i in data) {
        postList.add(PostModel.fromJson(i));
      }
      return postList;
    }else {
      return postList;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text('APIs', style: TextStyle(color: Colors.black,
            fontSize: 22, fontWeight: FontWeight.w600),),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
           // Navigator.push(context, MaterialPageRoute(builder: (context) =>
           // NavigationScreen()));
        }, icon: Icon(Icons.arrow_back,color: Colors.black,
          size: 26,)),

      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
                future: getPostApi(),
                builder: (context, snapshot){
                  if(!snapshot.hasData) {
                    return Text("Loading");
                  }else {
                    return ListView.builder(
                        itemCount: postList.length,
                        itemBuilder: (context, i){
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Title",style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold) ,),
                                  Text(postList[i].title.toString()),
                                  SizedBox(height: 5,),
                                  Text("Description",style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold) ,),
                                  SizedBox(height: 5,),
                                  Text(postList[i].body.toString()),
                                ],
                              ),
                            ),
                          );
                        });
                  }
                }),
          ),




        ],
      ),
    );
  }

  List<PostModel> postLists = [];
  Future<List<PostModel>> getPost() async {
    final response = await http.post(Uri.parse(""));
    var data = jsonDecode(response.body.toString());
    if(response.statusCode == 200) {
      for(Map i in data) {
        postList.add(PostModel.fromJson(i));
      }
      return postList;
    }else {
      return postList;
    }

  }




}
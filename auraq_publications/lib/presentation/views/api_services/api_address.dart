// import 'dart:convert';
//
// import 'package:auraq_bulk_calculator/model/api_model/UserModelApi.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../bottom_navigation_bar/bottom_navigation_bar.dart';
// import 'package:http/http.dart' as http;
//
// class ApiAddress extends StatelessWidget{
//   List<UserModelApi> userList = [];
//   Future<List<UserModelApi>> getUserApi () async {
//     final respopnse = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));
//     var data = jsonDecode(respopnse.body.toString());
//     if(respopnse.statusCode == 200) {
//
//       for(Map i in data) {
//        userList.add(UserModelApi.fromJson(i));
//       }
//       return userList;
//     }else{
//     return userList;
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         title: Text('APIs Complex', style: TextStyle(color: Colors.black,
//             fontSize: 22, fontWeight: FontWeight.w600),),
//         centerTitle: true,
//         leading: IconButton(onPressed: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context) =>
//               NavigationScreen()));
//         }, icon: Icon(Icons.arrow_back,color: Colors.black,
//           size: 26,)),
//
//       ),
//       body: Column(
//         children: [
//           FutureBuilder(future: getUserApi(), builder: (context, AsyncSnapshot<List<UserModelApi>> snapshot){
//             if(!snapshot.hasData) {
//               return CircularProgressIndicator();
//             }else {
//             return ListView.builder(
//                 itemCount: userList.length,
//                 itemBuilder: (context, index) {
//                return Card(
//                  child: Column(
//                    children: [
//                    ReuseableWidget(title: "Name", value: snapshot.data![index].name.toString()),
//                    ReuseableWidget(title: "username", value: snapshot.data![index].username.toString()),
//                    ReuseableWidget(title: "email", value: snapshot.data![index].email.toString()),
//                    ReuseableWidget(title: "Address", value: snapshot.data![index].address!.city.toString()),
//                    ReuseableWidget(title: "Geo", value: snapshot.data![index].address!.geo.toString()),
//                    ],
//                  ),
//                );
//             });
//             }
//           })
//         ],
//       ),
//     );
//   }
//
// }
//
// class ReuseableWidget extends StatelessWidget{
//   String title, value;
//
//    ReuseableWidget({super.key, required this.title, required this.value});
//   @override
//   Widget build(BuildContext context) {
//     return  Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Row(
//         mainAxisAlignment : MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title),
//           Text(value),
//         ],
//       ),
//     );
//   }
//
// }

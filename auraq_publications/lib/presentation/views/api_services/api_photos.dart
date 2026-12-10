// import 'dart:convert';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../bottom_navigation_bar/bottom_navigation_bar.dart';
// import 'package:http/http.dart' as http;
//
// import 'api_address.dart';
//
// class ApiPhotos extends StatelessWidget{
//   List<Photos> photosList = [];
//   Future<List<Photos>> getPhotos () async {
//     final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/photos"));
//     var data = jsonDecode(response.body.toString());
//     if(response.statusCode == 200) {
//        for(Map i in data) {
//          Photos photos = Photos(title: i["title"], url: i["url"], id: i["id"]);
//          photosList.add(photos);
//        }
//        return photosList;
//     }else {
//         return photosList;
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         title: InkWell(
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) => ApiAddress()));
//           },
//           child: Text('APIs Photos', style: TextStyle(color: Colors.black,
//               fontSize: 22, fontWeight: FontWeight.w600),),
//         ),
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
//           Expanded(
//             child: FutureBuilder(future: getPhotos(), builder: (context,AsyncSnapshot<List<Photos>> snapshot) {
//               return ListView.builder(
//                   itemCount: photosList.length,
//                   itemBuilder: (context, index) {
//                 return ListTile(
//                   leading: CircleAvatar(
//                     backgroundImage: NetworkImage(snapshot.data![index].url.toString()),
//                   ),
//                   title: Text("Network id " +snapshot.data![index].id.toString()),
//                   subtitle: Text(snapshot.data![index].title.toString()),
//                 );
//               });
//             }),
//           )
//         ],
//       ),
//     );
//   }
// }
//
//  class Photos{
//    String title,  url;
//     int id;
//   Photos({required this.title, required this.url, required this.id});
//  }
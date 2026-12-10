
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../model/model_class.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import 'accomplishment_widget.dart';

class Accomplishments extends StatefulWidget{
  @override
  State<Accomplishments> createState() => _AccomplishmentsState();
}


class _AccomplishmentsState extends State<Accomplishments> {
  List<ModelClass> accomplishmentList = [
    ModelClass(image: "4,000+", name: "Authors Registered with Auraq, increasing daily with their amazing content from around the globe."),
    ModelClass(image: "300+", name: "Books Published by Auraq Publications in different genres and categories."),
    ModelClass(image: "300+", name: "Authors Published through Auraq in a short period of time. We believe in intellectual contribution to the society."),
    ModelClass(image: "5,000+", name : "Aimed to publish Authors in 2025. We are aimed to provide quality services to the written content creators."),
  ];
  final String url = "https://auraqpublications.com/";

  void _launchURL() async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(top: 4.8),
          child: Text('Accomplishments',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.white)),
        ),
        centerTitle: true,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
              // Navigator.push(context,
              //     MaterialPageRoute(builder: (context) => NavigationScreen()));
            },
            icon: Icon(
              Icons.arrow_back,
              size: 26,
              color: Colors.white,
            )),
      ),
      body: _getBody(context),
    );
  }

  Widget _getBody(BuildContext context) {
     return SizedBox.expand(
       child: Container(
         decoration: BoxDecoration(
           gradient: LinearGradient(
             colors: [Colors.teal.shade100, Colors.teal.shade50],
             begin: Alignment.topLeft,
             end: Alignment.bottomRight,
           ),
         ),
         child: Column(
           children: [

             Expanded(
               child: ListView.builder(
                   itemCount: accomplishmentList.length,
                   itemBuilder: (context, i) {
                 return Column(
                   children: [
                     if (i == 0)
                       Column(
                         children: [
                           SizedBox(height: 10,),
                           Center(
                               child: Padding(
                                 padding: const EdgeInsets.only(bottom: 10),
                                 child: Image.asset(
                                   'assets/images/logo_two-removebg-preview.png',
                                   width: 120,
                                   height: 120,
                                 ),
                               )),
                         ],
                       ),
                     AccomplishmentWidget(modelClass: accomplishmentList[i]),
                     if(i == 3)
                       Column(
                         children: [
                           SizedBox(height: 17),
                           Padding(
                             padding: const EdgeInsets.symmetric(horizontal: 30),
                             child: SizedBox(
                               width: double.infinity,
                               child: ElevatedButton(
                                 onPressed: _launchURL,
                                 child: Ink(
                                   decoration: BoxDecoration(
                                     gradient: LinearGradient(
                                         colors: [
                                           Colors.teal.shade600,
                                           Colors.teal.shade600,
                                         ],
                                         begin: Alignment.topLeft,
                                         end: Alignment.centerRight),
                                     borderRadius: BorderRadius.circular(12),
                                     border: Border.all(color: Colors.white, width: 1),
                                   ),
                                   child: Container(
                                     alignment: Alignment.center,
                                     child: Row(
                                       mainAxisAlignment: MainAxisAlignment.center,
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: [
                                         Icon(
                                           Icons.public,
                                           color: Colors.white,
                                         ),
                                         SizedBox(
                                           width: 10,
                                         ),
                                         Text(
                                           'Visit Our Website',
                                           style: TextStyle(
                                               fontSize: 18,
                                               fontWeight: FontWeight.w600,
                                               color: Colors.white),
                                         ),
                                       ],
                                     ),
                                   ),
                                 ),
                                 style: ElevatedButton.styleFrom(
                                   padding: EdgeInsets.zero,
                                   maximumSize: Size(double.infinity, 48),
                                   shape: RoundedRectangleBorder(
                                     borderRadius: BorderRadius.circular(12),
                                   ),
                                   elevation: 0,
                                 ),
                               ),
                             ),
                           ),
                           SizedBox(height: 16,),
                         ],
                       ),
                   ],
                 );
               }),
             ),
           ],
         ),
       ),
     );
  }
}

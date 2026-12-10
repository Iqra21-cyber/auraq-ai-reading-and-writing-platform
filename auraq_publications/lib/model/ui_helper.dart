import 'package:flutter/material.dart';

class UiHelper {
  static  void showLoadingDialog(BuildContext context, String title) {
   AlertDialog loadindDialog = AlertDialog(
     content: Container(
       padding: EdgeInsets.all(20),
       child: Column(
         mainAxisSize: MainAxisSize.min,
         children: [
           CircularProgressIndicator(
             color: Colors.blue,
           ),
           SizedBox(height: 30,),
           Text(title),
         ],
       ),
     ),
   );
   showDialog(
       barrierDismissible: false,
       context: context, builder: (context) {
     return loadindDialog;
   }
   );
  }
  static void showAlertDialog(BuildContext context, String title, String content) {
    AlertDialog alertDialog = AlertDialog(
     title: Text(title),
      content: Text(content),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("OK", style: TextStyle(fontWeight: FontWeight.bold),)),
      ],
    );
    showDialog(context: context, builder: (context) {
      return alertDialog;
    });











  }
}


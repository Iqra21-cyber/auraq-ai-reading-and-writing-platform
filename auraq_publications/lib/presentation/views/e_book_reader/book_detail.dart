import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'e_books.dart';

class BookDetail extends StatefulWidget{
  final UserModelChat userModel;
  final User firebaseUser;

  const BookDetail({super.key, required this.userModel, required this.firebaseUser});
  @override
  State<BookDetail> createState() => _BookDetailState();
}

class _BookDetailState extends State<BookDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(top: 4.8),
          child: Text(
            'Nehang',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Color(0xff1E1A15)),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => EBooks(
                        userModel: widget.userModel,
                        firebaseUser: widget.firebaseUser,
                      )));
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
      ),
      body: _getBody(context),
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            child: Image.asset('assets/images/nhang.jpg',
            width: double.infinity,
            fit: BoxFit.fill,
            height: 300,),
          ),
          SizedBox(height: 9,),
          Text('Nehang', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600,
          color: Colors.black),),
          SizedBox(height: 9,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Container(
              // padding: EdgeInsets.symmetric(horizontal: 7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(0),
                border: Border.all(color: Colors.black, width: 0.5)
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 7,right: 7, bottom: 4, top: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/profileicon.png',
                          color: Color(0xff323232),
                          width: 22,
                          height: 22,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('Author :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                        fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('Rabail Rani', style: TextStyle(fontSize: 16, color: Colors.blue,
                            fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, thickness: 0.5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/publish.png',
                          color: Color(0xff323232),
                          width: 22,
                          height: 22,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('Published :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                            fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('August 2021', style: TextStyle(fontSize: 16, color: Colors.blue,
                                fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, thickness: 0.5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/price.png',
                          color: Color(0xff323232),
                          width: 22,
                          height: 22,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('Price :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                            fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('Rs 1,700 PKR ', style: TextStyle(fontSize: 16, color: Colors.blue,
                                fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, thickness: 0.5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/isbn.png',
                          color: Color(0xff323232),
                          width: 22,
                          height: 22,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('ISBN :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                            fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('978-969-749-142-1', style: TextStyle(fontSize: 16, color: Colors.blue,
                                fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, thickness: 0.5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/language.png',
                          color: Color(0xff323232),
                          width: 21,
                          height: 21,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('Language :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                            fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('Urdu', style: TextStyle(fontSize: 16, color: Colors.blue,
                                fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, thickness: 0.5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/bookpageround.png',
                          color: Color(0xff323232),
                          width: 22,
                          height: 22,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('Total Pages :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                            fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('654', style: TextStyle(fontSize: 16, color: Colors.blue,
                                fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, thickness: 0.5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/paperquality.png',
                          color: Color(0xff323232),
                          width: 22,
                          height: 22,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('Paper Quality :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                            fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('Imported Cream Book Paper', style: TextStyle(fontSize: 16, color: Colors.blue,
                                fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, thickness: 0.5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/binding.png',
                          color: Color(0xff323232),
                          width: 22,
                          height: 22,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('Binding :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                            fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('Paperback Perfect Bound', style: TextStyle(fontSize: 16, color: Colors.blue,
                                fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, thickness: 0.5,),
                  Padding(
                    padding: const EdgeInsets.only(left: 7,right: 7, top: 4, bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/genre.png',
                          color: Color(0xff323232),
                          width: 22,
                          height: 22,),
                        SizedBox(
                          width: 5,
                        ),
                        Text('Genre :  ', style: TextStyle(fontSize: 16, color: Colors.black,
                            fontWeight: FontWeight.w500),),

                        Expanded(
                            child: Text('Novel, Urdu', style: TextStyle(fontSize: 16, color: Colors.blue,
                                fontWeight: FontWeight.w500),)),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, top: 7, bottom: 7 ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Navigator.push(context, MaterialPageRoute(builder: (context) => PdfViewerScreen(
                  //   userModel: widget.userModel,
                  //   firebaseUser: widget.firebaseUser,
                  // )));
                },
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [
                          Color(0xff6a11cb),
                          Color(0xff2575fc),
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
                      children: [
                        Icon(
                          Icons.picture_as_pdf,
                          color: Colors.white,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          'Open PDF',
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
        ],
      ),
    );
  }
}
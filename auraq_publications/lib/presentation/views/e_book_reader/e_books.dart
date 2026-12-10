

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../model/user_model_chat.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import 'book_detail.dart';
import 'e_book_reader.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EBooks extends StatefulWidget{
  final UserModelChat userModel;
  final User firebaseUser;

  const EBooks({super.key, required this.userModel, required this.firebaseUser});

  @override
  State<EBooks> createState() => _EBooksState();
}

class _EBooksState extends State<EBooks> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent.shade700,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(top: 4.8),
          child: Text(
            'E-Books',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.white),
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(bottom: 2.6),
          child: IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => NavigationScreen(
                          userModel: widget.userModel,
                          firebaseUser: widget.firebaseUser,
                        )));
                // Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),
        ),
      ),
      body: _getBody(context),
    );
  }

  Widget _getBody(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blueAccent.shade700,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25)),
              ),
              child:

              Column(
                children: [
                  Center(child: Container(
                      padding: EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,


                      ),
                      child: Image.asset(
                        'assets/images/logo_two-removebg-preview.png', width: 87,
                        height: 87,))),
                  SizedBox(height: 10,),
                ],
              ),

            ),

            SizedBox(height: 8,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/nhang2.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/yaden.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/majboorbaap.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/adab.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/china.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/fly.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,

                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/zrasanum.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/yaden.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/majboorbaap.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/adab.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/china.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/fly.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/zrasanum.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/yaden.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/majboorbaap.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/adab.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              child: Row(
                children: [
                  ...List.generate(2, (index) =>
                      Expanded(child:
                      index == 0 ?
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage('assets/images/china.jpg'), fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) :
                      InkWell(

                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BookDetail(
                                userModel: widget.userModel,
                                firebaseUser: widget.firebaseUser,
                              )));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/fly.jpg'), fit: BoxFit.fill,),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 6),

                        ),
                      ) ,
                      ),

                  ),
                ],
              ),
            ),








          ],
        ),
      ),
    );
  }
}

import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../intro_screen/revision_search.dart';
import '../welcome_screen/welcome_screen.dart';


class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin{
  TextEditingController titlectonrl = TextEditingController();
  late AnimationController _controller;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();

    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>
          WelcomeScreen()));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getBody(context),
    );
  }

  Widget _getBody(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 7),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(),
          Column(
            children: [

              ScaleTransition(
                scale: _animation,
                child: FadeTransition(
                  opacity: _animation,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,

                    ),
                    child: Image.asset(
                      'assets/images/logo_two-removebg-preview.png',
                      width: 150,
                      height: 150,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 70),
                child: LinearProgressIndicator(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xff0a6335),

                ),
              ),

            ],
          ),
          Center(
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  children: [
                    TextSpan(text: "Auraq " , style: TextStyle(fontSize: 22,
                      fontWeight: FontWeight.w600, color: Color(0xff013564),
                      fontFamily: 'Roboto'
                    ),
                    ),
                    TextSpan(text: "Publications",
                     style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600,
                         fontFamily: 'Roboto',
                         color: Color(0xff0a6335)),// fontStyle: FontStyle.italic,
                     ),



                  ]
              )
              ,),
          ),

        ],
      ),
    );
  }
}

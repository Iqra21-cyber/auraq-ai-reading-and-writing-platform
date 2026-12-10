import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:loading_overlay/loading_overlay.dart';

import 'api_post.dart';
import '../../../services/auth_services.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import 'auth_services_apis.dart';


class LoginView extends StatefulWidget {
  LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}
class _LoginViewState extends State<LoginView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController pwdController = TextEditingController();
  bool isLoading = false;
  bool _isObscured = true;
  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(

          leading: IconButton(onPressed: (){
            Navigator.pop(context);
            // Navigator.push(context, MaterialPageRoute(builder: (context) => NavigationScreen()));
          }, icon: Icon(Icons.arrow_back, color: Colors.black,)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'Log In',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 25,
              color: Colors.black,
            ),
          ),
          centerTitle: true,
        ),
        body: Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/images/imgbg.png'), fit: BoxFit.cover)),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Center(child: Image.asset('assets/images/logo_two-removebg-preview.png', width: 150, height: 150,)),

                Center(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(width: 0.5, color: Colors.black),
                      shape: BoxShape.circle,
                      // border: Border.all(
                      //     color: Colors.black,
                      //     width: 0.5
                      // )
                    ),
                    child: Image.asset(
                      'assets/images/logo_two-removebg-preview.png',
                      width: 100,
                      height: 100,
                    ),
                  ),
                ),
                SizedBox(
                  height: 24,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: emailController,

                      decoration: InputDecoration(
                        contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                        hintText: 'Email Address',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        prefixIcon: Container(
                            width: 24,
                            height: 24,
                            child: Icon(
                              Icons.email,
                              color: Colors.grey,
                            )),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Colors.black, // Border color is black
                            width: 0.5, // Border width is 0.5px
                          ),
                        ),
                        // Border when the TextField is focused
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Theme.of(context)
                                .primaryColor, // Default color (theme-based)
                            width: 0.5, // Border width remains 0.5px
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 14,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: pwdController,
                      obscureText: _isObscured, // Hides the password
                      keyboardType: TextInputType.visiblePassword,

                      style: TextStyle(fontSize: 14),

                      decoration: InputDecoration(

                        contentPadding:
                        EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                        hintText: 'Password',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        prefixIcon: Container(
                            width: 24,
                            height: 24,
                            child: Icon(
                              Icons.password,
                              color: Colors.grey,
                            )),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscured ? Icons.visibility_off : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscured = !_isObscured; // Toggle password visibility
                            });
                          },
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Colors.black, // Border color is black
                            width: 0.5, // Border width is 0.5px
                          ),
                        ),
                        // Border when the TextField is focused
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Theme.of(context)
                                .primaryColor, // Default color (theme-based)
                            width: 0.5, // Border width remains 0.5px
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 24,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        try {
                          isLoading = true;
                          setState(() {});
                          await AuthServicesApis()
                              .loginUser(
                              email: emailController.text,
                              password: pwdController.text)
                              .then((val) async {
                            isLoading = false;
                            setState(() {});
                            val.fold((left) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(left.message.toString())));
                            }, (right) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(right.message.toString())));
                            });

                          });
                        } catch (e) {
                          isLoading = false;
                          setState(() {});
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text(e.toString())));
                        }
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            Color(0xff6a11cb),
                            Color(0xff2575fc),
                          ], begin: Alignment.topLeft, end: Alignment.centerRight),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white, width: 1),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.lock_open,
                                color: Colors.white,
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                'Log In',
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
          ),
        ),
      ),
    );
  }
}
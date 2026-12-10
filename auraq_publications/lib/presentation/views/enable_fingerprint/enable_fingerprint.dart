

import 'package:auraq_publications/presentation/views/onboarding_screen/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final LocalAuthentication _auth = LocalAuthentication();
  bool _isAuthenticate = false;

  @override
  void initState() {
    super.initState();
    _authenticate(); // Trigger biometric verification when screen opens
  }

  Future<void> _authenticate() async {
    final bool canAuthenticateWithBiometric = await _auth.canCheckBiometrics;
    if (canAuthenticateWithBiometric) {
      try {
        final bool didAuthenticate = await _auth.authenticate(
          localizedReason: "Please authenticate to continue",
          options: AuthenticationOptions(biometricOnly: false),
        );
        if (didAuthenticate) {
          setState(() {
            _isAuthenticate = true;
          });
          // Navigate to BottomNavigationScreen upon successful authentication
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => OnboardingScreen()),
          );
        }
      } catch (e) {
        print(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
       backgroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(child: Icon(Icons.lock_outline, color: Colors.green, size: 35,)),
              SizedBox(height: 10,),
              Center(
                child: Text(
                  "Auraq Publications Locked",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w400, color: Colors.black),
                ),
              ),
          
          
              // if (_isAuthenticate)
              //   Text(
              //     "123,434 PKR",
              //     style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              //   ),
              // if (!_isAuthenticate)
              //   Text(
              //     "*****",
              //     style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              //   ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        backgroundColor: Colors.green,
        onPressed: () {
          setState(() {
            _isAuthenticate = false;
          });
          // Manually re-authenticate
          _authenticate();
        },
        child: Icon(_isAuthenticate ? Icons.lock_outline : Icons.lock_open, color: Colors.white,),
      ),
    );
  }
}


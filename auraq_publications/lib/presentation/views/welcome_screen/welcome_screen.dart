import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../enable_fingerprint/enable_fingerprint.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 10), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final images = [
      'zrasanum.jpg',
      'bestseller1.jpg',
      'bestseller2.jpg',
      'bestseller3.jpg',
      'bestseller4.jpg',
      'politicial_analysis.jpg',
      'pakistanbook.jpg',
      'china.jpg',
      'ebook4.jpg',
    ];

    return Scaffold(
      bottomNavigationBar: Container(
        color: Colors.teal.shade50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/book_start.png",
                        width: 24,
                        height: 20,
                        color: Colors.white,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Get Started",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 7),
          ],
        ),
      ),
      backgroundColor: Colors.teal.shade50,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final totalHeight = constraints.maxHeight;
            final gridHeight = totalHeight * 0.6;
            final itemHeight = gridHeight / 3;
            final itemWidth = MediaQuery.of(context).size.width / 3;

            return Stack(
              children: [
                Container(
                  color: Colors.teal.shade50,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          height: gridHeight,
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(10),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  mainAxisSpacing: 10,
                                  crossAxisSpacing: 10,
                                  childAspectRatio: itemWidth / itemHeight,
                                ),
                            itemCount: images.length,
                            itemBuilder: (context, index) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/images/${images[index]}',
                                  fit: BoxFit.fill,
                                ),
                              );
                            },
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(color: Colors.teal.shade50),
                          padding: const EdgeInsets.only(top: 80, bottom: 16),
                          child: Column(
                            children: [
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0,
                                ),
                                child: Center(
                                  child: Text(
                                    textAlign: TextAlign.center,
                                    "Welcome to Auraq Publications",
                                    style: GoogleFonts.poppins(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF1E1E1E),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                ),
                                child: Text(
                                  "Auraq Publications is one of Pakistan’s well-functioning publishing houses. Our aim is to facilitate writers in getting their words out there. We believe that any writer can become an author as long as they have proper help and support from an established publishing organization.",
                                  textAlign: TextAlign.justify,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.grey[900],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 14),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: gridHeight - 60,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/images/logo_two-removebg-preview.png',
                        width: 110,
                        height: 110,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// class WelcomeScreen extends StatefulWidget {
//   const WelcomeScreen({super.key});
//
//   @override
//   State<WelcomeScreen> createState() => _WelcomeScreenState();
// }
//
// class _WelcomeScreenState extends State<WelcomeScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fadeInAnimation;
//   late Animation<double> _scaleAnimation;
//   late Animation<Offset> _slideAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//
//     _fadeInAnimation = Tween<double>(begin: 0, end: 1).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeIn),
//     );
//
//     _scaleAnimation = Tween<double>(begin: 0.8, end: 1).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
//     );
//
//     _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeOut),
//     );
//
//     _controller.forward();
//
//     Timer(const Duration(seconds: 10), () {
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => HomePage()),
//       );
//     });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final images = [
//       'zrasanum.jpg',
//       'bestseller1.jpg',
//       'bestseller2.jpg',
//       'bestseller3.jpg',
//       'bestseller4.jpg',
//       'politicial_analysis.jpg',
//       'pakistanbook.jpg',
//       'china.jpg',
//       'ebook4.jpg',
//     ];
//
//     return Scaffold(
//       bottomNavigationBar: Container(
//         color: Colors.teal.shade50,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 18.0),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 48,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => HomePage(),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     elevation: 0,
//                     backgroundColor: Colors.teal,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                   child: Text(
//                     "Get Started",
//                     style: GoogleFonts.poppins(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 7),
//           ],
//         ),
//       ),
//       backgroundColor: Colors.teal.shade50,
//       body: SafeArea(
//         child: LayoutBuilder(
//           builder: (context, constraints) {
//             final totalHeight = constraints.maxHeight;
//             final gridHeight = totalHeight * 0.6;
//             final itemHeight = gridHeight / 3;
//             final itemWidth = MediaQuery.of(context).size.width / 3;
//
//             return FadeTransition(
//               opacity: _fadeInAnimation,
//               child: ScaleTransition(
//                 scale: _scaleAnimation,
//                 child: SlideTransition(
//                   position: _slideAnimation,
//                   child: Stack(
//                     children: [
//                       Container(
//                         color: Colors.teal.shade50,
//                         child: SingleChildScrollView(
//                           child: Column(
//                             children: [
//                               SizedBox(
//                                 height: gridHeight,
//                                 child: GridView.builder(
//                                   physics: const NeverScrollableScrollPhysics(),
//                                   padding: const EdgeInsets.all(10),
//                                   gridDelegate:
//                                   SliverGridDelegateWithFixedCrossAxisCount(
//                                     crossAxisCount: 3,
//                                     mainAxisSpacing: 10,
//                                     crossAxisSpacing: 10,
//                                     childAspectRatio: itemWidth / itemHeight,
//                                   ),
//                                   itemCount: images.length,
//                                   itemBuilder: (context, index) {
//                                     return ClipRRect(
//                                       borderRadius: BorderRadius.circular(12),
//                                       child: Image.asset(
//                                         'assets/images/${images[index]}',
//                                         fit: BoxFit.fill,
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                               Container(
//                                 width: double.infinity,
//                                 decoration: BoxDecoration(
//                                   color: Colors.teal.shade50,
//                                 ),
//                                 padding: const EdgeInsets.only(top: 80, bottom: 16),
//                                 child: Column(
//                                   children: [
//                                     const SizedBox(height: 12),
//                                     Text(
//                                       "Welcome to Auraq Publications",
//                                       style: GoogleFonts.poppins(
//                                         fontSize: 22,
//                                         fontWeight: FontWeight.bold,
//                                         color: const Color(0xFF1E1E1E),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 8),
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12.0),
//                                       child: Text(
//                                         "Auraq Publications is one of Pakistan’s well-functioning publishing houses. Our aim is to facilitate writers in getting their words out there. We believe that any writer can become an author as long as they have proper help and support from an established publishing organization.",
//                                         textAlign: TextAlign.justify,
//                                         style: GoogleFonts.poppins(
//                                           fontSize: 14,
//                                           color: Colors.grey[900],
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 14),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       Positioned(
//                         top: gridHeight - 60,
//                         left: 0,
//                         right: 0,
//                         child: Center(
//                           child: Container(
//                             padding: const EdgeInsets.all(10),
//                             decoration: const BoxDecoration(
//                               color: Colors.white,
//                               shape: BoxShape.circle,
//                             ),
//                             child: Image.asset(
//                               'assets/images/logo_two-removebg-preview.png',
//                               width: 110,
//                               height: 110,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../model/model_class.dart';
import '../log_in/log_in.dart';
import '../onboarding_screen/onboarding_elements.dart';
import '../signUp_with_complete_profile/signUp_with_complete_profile_google.dart';


// class OnboardingScreen extends StatefulWidget {
//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }
//
// class _OnboardingScreenState extends State<OnboardingScreen> {
//   PageController pageController = PageController();
//   int _currentIndex = 0;
//   Timer? _autoScrollTimer;
//   bool _isScrollingPaused = false;
//   bool _isScrollingForward = true;
//   List<ModelClass> onBoardingData = [
//     ModelClass(
//         image: 'assets/images/onboardingtwo.png',
//         name:
//             'Writing is Hard So Publishing Should be Easy, here we believe at Auraq.'),
//     ModelClass(
//         image: 'assets/images/imgonboarding.png',
//         name:
//             'Publishing Platform trusted by Local and International Authors.'),
//     ModelClass(
//         image: 'assets/images/bookimg.png',
//         //img3
//         name:
//             // 'The Only real Legacy that one can Leave Behind, is a Book - Do You want to Leave Yours?'
//         'Leading Self Publishing House Based in Pakistan.'
//     ),
//     ModelClass(
//         image: 'assets/images/bookstore.png',
//         name: 'Reviving the Authorhood Culture in Pakistan.'),
//     ModelClass(
//         image: 'assets/images/onimg-removebg-preview.png',
//         name: 'Self Publishing and Print On Demand (POD) made Easy.'),
//     ModelClass(
//         image: 'assets/images/bookwriting.png',
//         name:
//             // 'To publish a book is to plant a seed that can grow in the minds of countless readers.'
//                "Publishing dreams, creating legacies, inspiring minds."
//
//     ),
//     ModelClass(
//         image: 'assets/images/lightingbooks.png',
//         name:
//             'A publishing house is where stories are born and given wings to fly.'),
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     pageController.addListener(() {
//       setState(() {
//         _currentIndex = pageController.page?.round() ?? 0;
//       });
//     });
//     _startAutoScroll();
//   }
//
//   void _startAutoScroll() {
//     _autoScrollTimer = Timer.periodic(Duration(seconds: 3), (timer) {
//       if (!_isScrollingPaused) {
//         int nextPage;
//         if (_isScrollingForward) {
//           nextPage = _currentIndex + 1;
//           if (nextPage >= onBoardingData.length) {
//             // Reverse direction and move to the last page
//             nextPage = onBoardingData.length - 1;
//             _isScrollingForward = false;
//           }
//         } else {
//           nextPage = _currentIndex - 1;
//           if (nextPage < 0) {
//             // Reverse direction and move to the first page
//             nextPage = 0;
//             _isScrollingForward = true;
//           }
//         }
//         pageController.animateToPage(
//           nextPage,
//           duration: Duration(milliseconds: 300),
//           curve: Curves.easeIn,
//         );
//       }
//     });
//   }
//
//   void _pauseAutoScroll() {
//     setState(() {
//       _isScrollingPaused = true;
//     });
//     _autoScrollTimer?.cancel();
//   }
//
//   void _resumeAutoScroll() {
//     setState(() {
//       _isScrollingPaused = false;
//     });
//     _startAutoScroll();
//   }
//
//   @override
//   void dispose() {
//     _autoScrollTimer?.cancel();
//     pageController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: _currentIndex == 0
//           ? AppBar(
//               elevation: 0,
//               actions: [
//                 TextButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => Login()),
//                       );
//                     },
//                     child: Text(
//                       'Skip',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xff27272E),
//                       ),
//                       textAlign: TextAlign.right,
//                     ))
//               ],
//             )
//           : AppBar(
//               actions: [
//                 TextButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => Login()),
//                       );
//                     },
//                     child: Text(
//                       'Skip',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xff27272E),
//                       ),
//                       textAlign: TextAlign.right,
//                     ))
//               ],
//               leading: Padding(
//                 padding: EdgeInsets.only(left: 20),
//                 child: IconButton(
//                   onPressed: () {
//                     pageController.previousPage(
//                         duration: Duration(milliseconds: 300),
//                         curve: Curves.easeIn);
//                   },
//                   icon: Icon(
//                     Icons.arrow_back,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//             ),
//       body: GestureDetector(
//         onTap: () {
//           if (_isScrollingPaused) {
//             _resumeAutoScroll();
//           } else {
//             _pauseAutoScroll();
//           }
//         },
//         child: _getBody(context),
//       ),
//     );
//   }
//
//   Widget _getBody(BuildContext context) {
//     return Column(
//       children: [
//         Expanded(
//           child: PageView.builder(
//
//               itemCount: onBoardingData.length,
//               controller: pageController,
//               itemBuilder: (context, index) {
//                 return ModelElements(modelClass: onBoardingData[index]);
//               }),
//         ),
//         SmoothPageIndicator(
//           controller: pageController,
//           count: onBoardingData.length,
//           effect: ExpandingDotsEffect(
//               dotHeight: 6, dotWidth: 6, dotColor: Color(0xff209CEE)),
//           onDotClicked: (index) {},
//         ),
//         _buildBottomButtons(),
//       ],
//     );
//   }
//
//   Widget _buildBottomButtons() {
//     return Column(
//       children: [
//         Column(
//           children: [
//             SizedBox(
//               height: 20,
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 25),
//               child: Container(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     if (_currentIndex == 6) {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => Login()),
//                       );
//                     } else {
//                       pageController.nextPage(
//                           duration: Duration(milliseconds: 300),
//                           curve: Curves.easeIn);
//                     }
//                   },
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         _currentIndex == onBoardingData.length - 1
//                             ? 'FINISH'
//                             : 'NEXT',
//                         style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xffFFFFFF)),
//                       ),
//                       SizedBox(
//                         width: 15,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(bottom: 3.0),
//                         child: Icon(
//                           _currentIndex == onBoardingData.length - 1
//                               ? Icons.arrow_forward
//                               : Icons.arrow_forward,
//                           size: 24,
//                           color: Color(0xffFFFFFF),
//                         ),
//                       ),
//                     ],
//                   ),
//                   style: ElevatedButton.styleFrom(
//                       elevation: 0, backgroundColor: Color(0xff27272E)),
//                 ),
//               ),
//             ),
//             SizedBox(
//               height: 14,
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 25),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     width: 80,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => HomePageDashboard()));
//                       },
//                       child: Center(
//                         child: Image.asset(
//                           'assets/images/gi.png',
//                           width: 30,
//                           height: 30,
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                           elevation: 0,
//                           backgroundColor: Colors.white,
//                           side: BorderSide(color: Colors.black, width: 0.5),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(60))),
//                     ),
//                   ),
//                   Container(
//                     width: 80,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 // builder: (context) => PaperDropDown()));
//                                 builder: (context) => Login()));
//                       },
//                       child: Center(
//                         child: Image.asset(
//                           'assets/images/fi.png',
//                           width: 42,
//                           height: 42,
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                           elevation: 0,
//                           backgroundColor: Colors.white,
//                           side: BorderSide(color: Colors.black, width: 0.5),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(60))),
//                     ),
//                   ),
//                   Container(
//                     width: 80,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => Login()));
//                       },
//                       child: Center(
//                         child: Image.asset(
//                           'assets/images/emailimg.png',
//                           width: 39,
//                           height: 39,
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                           elevation: 0,
//                           backgroundColor: Colors.white,
//                           side: BorderSide(color: Colors.black, width: 0.5),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(60))),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(
//               height: 10,
//             ),
//           ],
//         )
//         // Your other buttons here
//       ],
//     );
//   }
// }
class OnboardingScreen extends StatefulWidget {
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController pageController = PageController();
  int _currentIndex = 0;
  Timer? _autoScrollTimer;
  bool _isScrollingPaused = false;
  bool _isScrollingForward = true;
  List<ModelClass> onBoardingData = [
    ModelClass(
        image: 'assets/images/onboardingtwo.png',
        name: 'Easy Publishing',
        description:
        'Writing is hard, so publishing should be easy. At Auraq, we empower authors with tools to publish seamlessly. Start your journey with us today and let your voice be heard.'
    ),
    ModelClass(
        image: 'assets/images/onb2removebg.png',
        name: 'Self Publishing',
        description:
        'Auraq is the leading self-publishing house based in Pakistan. We provide complete publishing services under one roof. Your dream to become an author starts here.'
    ),
    ModelClass(
        image: 'assets/images/bookstore.png',
        name: 'Authorhood Revival',
        description:
        'Reviving the authorhood culture in Pakistan by nurturing creative expression. We help authors connect with readers globally. Become a part of the literary renaissance.'
    ),
    ModelClass(
        image: 'assets/images/onimg-removebg-preview.png',
        name: 'POD Simplified',
        description:
        'Print on Demand (POD) made easy for self-publishing authors. No inventory, no stress, just publish. We handle the logistics so you can focus on writing.'
    ),
    ModelClass(
        image: 'assets/images/bookwriting.png',
        name: 'Inspiring Minds',
        description:
        'Publishing dreams, creating legacies, and inspiring the minds of future generations. Every book you write can change a life. Let us help you tell your story.'
    ),
    ModelClass(
        image: 'assets/images/lightingbooks.png',
        name: 'Stories Unleashed',
        description:
        'A publishing house where stories are born and given wings to fly. We believe every voice matters. Share your story with the world through Auraq.'
    ),
    ModelClass(
        image: 'assets/images/imgonboarding.png',
        name: 'Trusted Platform',
        description:
        'A platform trusted by both local and international authors. We ensure quality, reach, and support. Publish with confidence and join our growing community.'
    ),
    // ModelClass(
    //     image: 'assets/images/onb3remove.png',
    //     name: 'Trusted Platform',
    //     description:
    //     'Your reliable partner in publishing. Auraq is trusted by thousands of authors worldwide. Start your publishing journey with experts who care.'
    // ),
  ];
  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      setState(() {
        _currentIndex = pageController.page?.round() ?? 0;
      });
    });
    _startAutoScroll();
  }
  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (!_isScrollingPaused) {
        int nextPage;
        if (_isScrollingForward) {
          nextPage = _currentIndex + 1;
          if (nextPage >= onBoardingData.length) {
            // Reverse direction and move to the last page
            nextPage = onBoardingData.length - 1;
            _isScrollingForward = false;
          }
        } else {
          nextPage = _currentIndex - 1;
          if (nextPage < 0) {
            // Reverse direction and move to the first page
            nextPage = 0;
            _isScrollingForward = true;
          }
        }
        pageController.animateToPage(
          nextPage,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
    });
  }
  void _pauseAutoScroll() {
    setState(() {
      _isScrollingPaused = true;
    });
    _autoScrollTimer?.cancel();
  }
  void _resumeAutoScroll() {
    setState(() {
      _isScrollingPaused = false;
    });
    _startAutoScroll();
  }
  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _currentIndex == 0
          ? AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                );
              },
              child: Text(
                'Skip',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff27272E),
                ),
                textAlign: TextAlign.right,
              ))
        ],
      )
          : AppBar(
        backgroundColor: Colors.white,
        actions: [
          TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                );
              },
              child: Text(
                'Skip',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff27272E),
                ),
                textAlign: TextAlign.right,
              ))
        ],
        leading: Padding(
          padding: EdgeInsets.only(left: 20),
          child: IconButton(
            onPressed: () {
              pageController.previousPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeIn);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            ),
          ),
        ),
      ),
      body: GestureDetector(
        onTap: () {
          if (_isScrollingPaused) {
            _resumeAutoScroll();
          } else {
            _pauseAutoScroll();
          }
        },
        child: _getBody(context),
      ),
    );
  }
  Widget _getBody(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(

              itemCount: onBoardingData.length,
              controller: pageController,
              itemBuilder: (context, index) {
                return ModelElements(modelClass: onBoardingData[index]);
              }),
        ),
        SmoothPageIndicator(
          controller: pageController,
          count: onBoardingData.length,
          effect: ExpandingDotsEffect(
              dotHeight: 6, dotWidth: 6, dotColor: Color(0xff209CEE)),
          onDotClicked: (index) {},
        ),
        _buildBottomButtons(),
      ],
    );
  }
  Widget _buildBottomButtons() {
    return Column(
      children: [
        Column(
          children: [
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Container(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentIndex == 6) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    } else {
                      pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeIn);
                    }
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _currentIndex == onBoardingData.length - 1
                            ? 'FINISH'
                            : 'NEXT',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xffFFFFFF)),
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 3.0),
                        child: Icon(
                          _currentIndex == onBoardingData.length - 1
                              ? Icons.arrow_forward
                              : Icons.arrow_forward,
                          size: 24,
                          color: Color(0xffFFFFFF),
                        ),
                      ),
                    ],
                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(15),),
                      elevation: 0, backgroundColor: Color(0xff27272E)),
                ),
              ),
            ),
            SizedBox(
              height: 14,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 80,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePageDashboard()));
                      },
                      child: Center(
                        child: Image.asset(
                          'assets/images/gi.png',
                          width: 30,
                          height: 30,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Color(0xffF7F8FA),
                          // side: BorderSide(color: Colors.black, width: 0.5),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15))

                      ),
                    ),
                  ),
                  Container(
                    width: 80,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              // builder: (context) => PaperDropDown()));
                                builder: (context) => Login()));
                      },
                      child: Center(
                        child: Image.asset(
                          'assets/images/fi.png',
                          width: 42,
                          height: 42,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                          elevation: 0,
                          // backgroundColor: Colors.white,
                          // side: BorderSide(color: Colors.black, width: 0.5),
                          // shape: RoundedRectangleBorder(
                          //     borderRadius: BorderRadius.circular(60))
                          backgroundColor: Color(0xffF7F8FA),
                          // side: BorderSide(color: Colors.black, width: 0.5),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15))
                      ),
                    ),
                  ),
                  Container(
                    width: 80,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => Login()));
                      },
                      child: Center(
                        child: Image.asset(
                          'assets/images/emailimg.png',
                          width: 39,
                          height: 39,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                          elevation: 0,
                          // backgroundColor: Colors.white,
                          // side: BorderSide(color: Colors.black, width: 0.5),
                          // shape: RoundedRectangleBorder(
                          //     borderRadius: BorderRadius.circular(60))
                          backgroundColor: Color(0xffF7F8FA),
                          // side: BorderSide(color: Colors.black, width: 0.5),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15))
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        )
        // Your other buttons here
      ],
    );
  }
}

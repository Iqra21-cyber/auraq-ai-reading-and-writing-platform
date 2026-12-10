import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../../../model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'e_books.dart';
class CardSwipper extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const CardSwipper({super.key, required this.userModel, required this.firebaseUser});


  @override
  State<CardSwipper> createState() => _CardSwipperState();
}

class _CardSwipperState extends State<CardSwipper> {
  int _selectedIndex = 0;
  final CardSwiperController _cardController = CardSwiperController();
  List cards = [
    {
      'name': 'Jesica Parker',
      'distance': '1',
      'match': '97',
      'city': 'New York, USA',
      'image': 'assets/images/nhang2.jpg'
    },
    {
      'name': 'Jesica Parker',
      'distance': '1',
      'match': '97',
      'city': 'New York, USA',
      'image': 'assets/images/Tim-Blight-2.jpg'
    },
    {
      'name': 'Jesica Parker',
      'distance': '1',
      'match': '97',
      'city': 'New York, USA',
      'image': 'assets/images/Namra-Nasir.jpg'
    },
    {
      'name': 'Jesica Parker',
      'distance': '1',
      'match': '97',
      'city': 'New York, USA',
      'image': 'assets/images/Dr-Ibrahim-Yumusak.jpg'
    },
    {
      'name': 'Jesica Parker',
      'distance': '1',
      'match': '97',
      'city': 'New York, USA',
      'image': 'assets/images/Aisha-Idris.jpg'
    },
    {
      'name': 'Jesica Parker',
      'distance': '1',
      'match': '97',
      'city': 'New York, USA',
      'image': 'assets/images/Qazai-Akash.jpg'
    },
    {
      'name': 'Jessica',
      'distance': '1.6',
      'match': '93',
      'city': 'Silicon, USA',
      'image': 'assets/images/yaden.jpg'
    },
    {
      'name': 'Dany Hilton',
      'distance': '1.1',
      'match': '94',
      'city': 'New York, USA',
      'image': 'assets/images/majboorbaap.jpg'
    },
    {
      'name': 'Maya Naz',
      'distance': '1.4',
      'match': '90',
      'city': 'Silicon, California',
      'image': 'assets/images/adab.jpg'
    },
    {
      'name': 'Vanessa Helena',
      'distance': '1.8',
      'match': '90',
      'city': 'England, UK',
      'image': 'assets/images/china.jpg'
    },
    {
      'name': 'Vanessa',
      'distance': '1.5',
      'match': '60',
      'city': 'California, USA',
      'image': 'assets/images/fly.jpg'
    },
    {
      'name': 'Helena',
      'distance': '1.7',
      'match': '94',
      'city': 'Los Angles, USA',
      'image': 'assets/images/zrasanum.jpg'
    },
    {
      'name': 'Helena',
      'distance': '1.7',
      'match': '94',
      'city': 'Los Angles, USA',
      'image': 'assets/images/jessica.png'
    },

    {
      'name': 'Helena',
      'distance': '1.7',
      'match': '94',
      'city': 'Los Angles, USA',
      'image': 'assets/images/majboorbaap.jpg'
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Container(
            // width: 48,
            // height: 48,
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
           border: Border.all(color: Colors.black, width: 0.5),
           // image: DecorationImage(image: AssetImage("assets/images/logo_two-removebg-preview.png",
           // ),fit: BoxFit.fill),
          ),

          child: Image.asset("assets/images/logo_two-removebg-preview.png", fit: BoxFit.fill,
          width: 40,
          height: 40,),



        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child:  ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: CachedNetworkImage(

                width: 50,
                height: 50,
                imageUrl: widget.userModel.profilepic.toString(),
                fit: BoxFit.fill,
                placeholder: (context, url) => Image.asset(
                  'assets/images/logo_two-removebg-preview.png',
                  fit: BoxFit.fill,
                  width: 50,
                ),
                errorWidget: (context, url, error) => Image.asset(
                  'assets/images/logo_two-removebg-preview.png',
                  fit: BoxFit.fill,
                  width: 50,
                ),
              ),
            ),
          )
        ],

      ),
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 8.0),
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    double screenWidth = constraints.maxWidth;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(height: 20, width: 5),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIndex = 0;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.08,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: _selectedIndex == 0
                                  ? Colors.green
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                "Search Books",
                                style: TextStyle(
                                  color: _selectedIndex == 0
                                      ? Colors.white
                                      : Colors.black54,
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenWidth *
                                      0.035, // Adjust font size dynamically
                                ),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIndex = 1;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.08,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: _selectedIndex == 1
                                  ? Colors.green
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                "E Books",
                                style: TextStyle(
                                  color: _selectedIndex == 1
                                      ? Colors.white
                                      : Colors.black54,
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenWidth * 0.035,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20, width: 5),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),

          Expanded(
             child: _selectedIndex == 0 ?
            Center(
              child: SizedBox(
                width: double.infinity,
                child: CardSwiper(
                    controller: _cardController,
                    cardsCount: cards.length,
                    onSwipe: (
                      int previousIndex,
                      int? currentIndex,
                      CardSwiperDirection direction,
                    ) {
                      debugPrint(
                        'The card $previousIndex was swiped to the ${direction.name}. Now the card $currentIndex is on top',
                      );
                      return true;
                    },
                    cardBuilder: (context, index, percentThresholdX,
                        percentThresholdY) {
                      return GestureDetector(
                        onTap: () {
                          // Navigator.push(context, MaterialPageRoute(builder:
                          //
                          //     (context) => MatchDating(
                          //   location: cards[index]['city'],
                          //   img: cards[index]['image'],
                          //   name: cards[index]['name'],
                          // ),
                          // ));
                        },
                        child: Container(
                          width: 300,
                          height: 450,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                spreadRadius: 1,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Stack(
                                        children: [
                                          Image.asset(
                                            cards[index]['image'],
                                            width: double.infinity,
                                            fit: BoxFit.fill,
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(



                                                colors: [
                                                  Colors.transparent,
                                                  // Colors.transparent,

                                                  Colors.black
                                                      .withOpacity(0.7),

                                                ],
                                                begin:
                                                    Alignment.topCenter,
                                                end: Alignment
                                                    .bottomCenter,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 16,
                                left: 16,
                                child: Row(
                                  children: [
                                    Icon(Icons.location_on,
                                        color: Colors.transparent, size: 18),
                                    SizedBox(width: 5),
                                    Text(
                                      cards[index]['distance'] +
                                          ' km away',
                                      style: TextStyle(
                                        color: Colors.transparent,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 16,
                                right: 16,
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    // color: Colors.transparent.withOpacity(0.9),
                                    color: Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    cards[index]['match'] + '%',
                                    style: TextStyle(
                                      color: Colors.transparent,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 70,
                                left: 16,
                                right: 16,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cards[index]['name'],
                                      style: TextStyle(
                                        color: Colors.transparent,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 22,
                                      ),
                                    ),
                                    Text(
                                      cards[index]['city'],
                                      style: TextStyle(
                                        color: Colors.transparent,
                                        fontSize: 16,
                                      ),
                                    ),
                                    SizedBox(height: 11),
                                  ],
                                ),
                              ),
                              Positioned(
                                bottom: 20,
                                left: 0,
                                right: 0,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    CircleButton(
                                      icon: Icons.close,
                                      color: Colors.black,
                                      onPressed: () {
                                        _cardController.swipe(CardSwiperDirection.left);
                                      },
                                    ),
                                    CircleButton(
                                      icon: Icons.favorite,
                                      color: Colors.red,
                                      onPressed: () {
                                        // Navigator.push(context, MaterialPageRoute(builder:
                                        // (context) => MatchDating(
                                        //   location: cards[index]['city'],
                                        //   img: cards[index]['image'],
                                        //   name: cards[index]['name'],
                                        // ),
                                        // ));
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
              ),
            ) : EBooks(userModel: widget.userModel, firebaseUser: widget.firebaseUser),
          ),
        ],
      ),
    );
  }
}

class CircleButton extends StatefulWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const CircleButton({
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  _CircleButtonState createState() => _CircleButtonState();
}

// class _CircleButtonState extends State<CircleButton> {
//   double _scale = 1.0;
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (details) {
//         setState(() {
//           _scale = 1.4;
//         });
//       },
//       onTapUp: (details) {
//         setState(() {
//           _scale = 1.0;
//         });
//         widget.onPressed();
//       },
//       onTapCancel: () {
//         setState(() {
//           _scale = 1.0;
//         });
//       },
//       child: AnimatedScale(
//         scale: _scale,
//         duration: Duration(milliseconds: 200),
//         child: Container(
//           width: 60,
//           height: 60,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: Colors.white,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black26,
//                 blurRadius: 8,
//                 offset: Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Icon(
//             widget.icon,
//             color: widget.color,
//             size: 30,
//           ),
//         ),
//       ),
//     );
//   }
// }
class _CircleButtonState extends State<CircleButton> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        setState(() {
          _scale = 1.4;
        });
      },
      onTapUp: (details) {
        setState(() {
          _scale = 1.0;
        });
        widget.onPressed();
      },
      onTapCancel: () {
        setState(() {
          _scale = 1.0;
        });
      },
      child: AnimatedScale(
        scale: _scale,
        duration: Duration(milliseconds: 200),
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            // boxShadow: [
            //   BoxShadow(
            //     color: Colors.black26,
            //     blurRadius: 8,
            //     offset: Offset(0, 4),
            //   ),
            // ],
          ),
          child: Icon(
            widget.icon,
            color: widget.color,
            size: 30,
          ),
        ),
      ),
    );
  }
}

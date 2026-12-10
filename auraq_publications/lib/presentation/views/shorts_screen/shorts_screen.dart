import 'package:auraq_publications/presentation/views/shorts_screen/short_player.dart';
import 'package:flutter/material.dart';
import '../../../model/short_model.dart';
import '../../../model/user_model_chat.dart';
import '../../../widgets/action_button.dart';
import '../home_screen(videos)/home_screen(videos).dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';

import '../../../model/short_model.dart';
import '../../../model/user_model_chat.dart';
import '../../../widgets/action_button.dart';
import '../home_screen(videos)/home_screen(videos).dart';
import 'package:firebase_auth/firebase_auth.dart';

class ShortsScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;
  final List<ShortModel> shorts;

  const ShortsScreen({
    super.key,
    required this.userModel,
    required this.firebaseUser,
    required this.shorts,
  });

  @override
  _ShortsScreenState createState() => _ShortsScreenState();
}

class _ShortsScreenState extends State<ShortsScreen> {
  PageController _pageController = PageController();

  int _currentPage = 0;
  bool _shouldStopAll = false;


  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      final newPage = _pageController.page?.round() ?? 0;
      if (newPage != _currentPage) {
        setState(() {
          _currentPage = newPage;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return
      WillPopScope(
          onWillPop: () async {
            // stop playing before leaving
            setState(() {
              _currentPage = -1; // ensures no item is playing
            });
            return true; // allow pop
          },
     child : Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: widget.shorts.length,
        itemBuilder: (context, index) {
          final s = widget.shorts[index];
          return Stack(
            fit: StackFit.expand,
            children: [
              // ShortPlayer(videoUrl: s.url),
              ShortPlayer(
                videoUrl: s.url,
                isPlaying: !_shouldStopAll && index == _currentPage,
              ),

        
              Positioned(
                top: 24,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _shouldStopAll = true;
                        });
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VideoScreen(
                              userModel: widget.userModel,
                              firebaseUser: widget.firebaseUser,
                            ),
                          ),
                        );
                      },
                      child: Center(
                        child: Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                bottom: 24,
                left: 16,
                right: 100,
                child: Text(
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  s.description,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              Positioned(
                bottom: 71,
                left: 16,
                right: 16,
                child: SizedBox(
                  width: double.infinity,
                  child: Divider(color: Colors.white, height: 2),
                ),
              ),
              Positioned(
                bottom: 81,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/images/logo_two-removebg-preview.png',
                            width: 33,
                            height: 33,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Auraq Publications',
                              style: TextStyle(color: Colors.white),
                            ),
                            const SizedBox(height: 3),
                            const Text(
                              '965K',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        CustomActionButton(
                          text: 'Subscribe',
                          onPressed: () {},
                          width: MediaQuery.of(context).size.width * 0.31,
                          backgroundColor: Colors.teal,
                          height: 41,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 156,
                right: 16,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _IconButtonWithCount("assets/images/like.png", s.likes),
                    SizedBox(height: 16),
                    _IconButtonWithCount(
                      "assets/images/dislike.png",
                      s.dislikes,
                    ),
                    SizedBox(height: 16),
                    _IconButtonWithCount(
                      "assets/images/Frame_share.png",
                      s.shares,
                    ),
                    SizedBox(height: 16),
                    _IconButtonWithCount(
                      "assets/images/donate_frame.png",
                      s.donate,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    ) );
  }

  Widget _IconButtonWithCount(String icon, int count) {
    return Column(
      children: [
        Image.asset(icon, color: Colors.white, width: 24, height: 24),
        SizedBox(height: 4),
        Text('$count', style: TextStyle(color: Colors.white)),
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

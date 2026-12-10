import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/movies_model_class.dart';
import '../../../model/user_model_chat.dart';
import '../../../widgets/action_button.dart';
import '../../../widgets/watch_list.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../detail_movie_screen/custom_toggle_bar.dart';

import 'package:url_launcher/url_launcher.dart';


// class MovieDetailScreen extends StatefulWidget {
//   final UserModelChat userModel;
//   final User firebaseUser;
//
//   final Movie movie;
//
//   const MovieDetailScreen(
//       {super.key,
//         required this.userModel,
//         required this.firebaseUser,
//         required this.movie});
//
//   @override
//   _MovieDetailScreenState createState() => _MovieDetailScreenState();
// }
//
// class _MovieDetailScreenState extends State<MovieDetailScreen> {
//   late YoutubePlayerController _controller;
//   String currentVideoId = '';
//   String extractYoutubeId(String url) {
//     try {
//       final uri = Uri.parse(url);
//
//       // Handle youtu.be format
//       if (uri.host.contains('youtu.be')) {
//         return uri.pathSegments.first;
//       }
//
//       // Handle standard watch URLs
//       if (uri.queryParameters.containsKey('v')) {
//         return uri.queryParameters['v']!;
//       }
//
//       // Handle mobile URLs and other formats
//       final regExp = RegExp(
//         r'(?:youtube\.com\/(?:[^\/]+\/.+\/|(?:v|e(?:mbed)?)\/|.*[?&]v=)|youtu\.be\/)([^"&?\/\s]{11})',
//         caseSensitive: false,
//       );
//
//       final match = regExp.firstMatch(url);
//       return match?.group(1) ?? '';
//     } catch (e) {
//       return '';
//     }
//   }
//
//   void _loadVideoToPlayer(String videoUrl) {
//     final videoId = extractYoutubeId(videoUrl);
//     print("Loading to player: $videoId");
//
//     if (videoId.isEmpty) {
//       _launchYoutubeUrl(videoUrl);
//       return;
//     }
//
//     if (_isControllerReady) {
//       _controller.load(videoId);
//       setState(() {
//         isPlaying = false;
//       });
//     } else {
//       _initializeController(videoId);
//     }
//   }
//
//
//
//   Future<void> _launchYoutubeUrl(String url) async {
//     if (await canLaunchUrl(Uri.parse(url))) {
//       await launchUrl(Uri.parse(url));
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Could not launch YouTube')),
//       );
//     }
//   }
//
//   bool _isControllerReady = false;
//   void _initializeController(String videoId) {
//     _controller = YoutubePlayerController(
//       initialVideoId: videoId,
//       flags: const YoutubePlayerFlags(
//         autoPlay: false,
//         mute: false,
//         enableCaption: true,
//         disableDragSeek: false,
//       ),
//     )..addListener(() {
//       if (_controller.value.isReady) {
//         setState(() => _isControllerReady = true);
//       }
//
//       // Check if video has error (e.g., unplayable video)
//       if (_controller.value.hasError) {
//         _launchYoutubeUrl('https://www.youtube.com/watch?v=$videoId');
//       }
//     });
//   }
//
//   void _togglePlayPause() {
//     if (_controller.value.hasError) {
//       _launchYoutubeUrl('https://www.youtube.com/watch?v=${_controller.metadata.videoId}');
//       return;
//     }
//
//     setState(() {
//       if (isPlaying) {
//         _controller.pause();
//       } else {
//         _controller.play();
//       }
//       isPlaying = !isPlaying;
//     });
//
//     Future.delayed(Duration(seconds: 2), () {
//       final state = _controller.value.playerState;
//       if (state != PlayerState.playing && state != PlayerState.buffering) {
//         _launchYoutubeUrl('https://www.youtube.com/watch?v=${_controller.metadata.videoId}');
//       }
//     });
//   }
//
//
//
//
//
//   @override
//   void initState() {
//     super.initState();
//     final videoId = extractYoutubeId(widget.movie.youtubeVideoId);
//     print("Initial video ID: $videoId");
//     _initializeController(videoId);
//
//     _loadSubscriptionStatus();
//   }
//
//
//   bool isSubscribed = false;
//   bool isPlaying = false;
//   int selectedTabIndex = 0; // 0: Info, 1: Trailer, 2: Seasons, 3: Episodes
//   Future<void> _loadSubscriptionStatus() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       isSubscribed = prefs.getBool(widget.movie.title) ?? false;
//     });
//   }
//
//   Future<void> _toggleSubscription() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       isSubscribed = !isSubscribed;
//       prefs.setBool(widget.movie.title, isSubscribed);
//     });
//   }
//
//   Widget _buildTabContent() {
//     switch (selectedTabIndex) {
//       case 0:
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Container(
//                 padding: EdgeInsets.symmetric(vertical: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.teal.shade50,
//                   borderRadius: BorderRadius.circular(8),
//
//                 ),
//                 child: ListTile(
//                   title: Text("Title"),
//                   subtitle: Text(widget.movie.title),
//                 ),
//               ),
//               SizedBox(height: 10,),
//               Container(
//                 padding: EdgeInsets.symmetric(vertical: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.teal.shade50,
//                   borderRadius: BorderRadius.circular(8),
//
//                 ),
//                 child: ListTile(
//                   title: Text("Description"),
//                   subtitle: Text(widget.movie.introduction),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Container(
//                 padding: EdgeInsets.symmetric(vertical: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.teal.shade50,
//                   borderRadius: BorderRadius.circular(8),
//
//                 ),
//                 child: ListTile(
//                   title: const Text('Cast'),
//                   subtitle: Text(widget.movie.cast.join(', ')),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Container(
//                 padding: EdgeInsets.symmetric(vertical: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.teal.shade50,
//                   borderRadius: BorderRadius.circular(8),
//
//                 ),
//                 child: ListTile(
//                   title: const Text('Director'),
//                   subtitle: Text(widget.movie.director),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Container(
//                 padding: EdgeInsets.symmetric(vertical: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.teal.shade50,
//                   borderRadius: BorderRadius.circular(8),
//
//                 ),
//                 child: ListTile(
//                   title: const Text('Writer'),
//                   subtitle: Text(widget.movie.writer),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: SizedBox(
//                   width: double.infinity,
//                   child: Wrap(
//                     alignment:  WrapAlignment.start,
//                     spacing: 10,
//                     children: [
//                       Chip(label: Text('IMDb: ${widget.movie.imdbRating}'),
//                         backgroundColor: Colors.teal.shade50,
//                       ),
//                       Chip(label: Text('Duration: ${widget.movie.duration}'),
//                         backgroundColor: Colors.teal.shade50,
//                       ),
//                       Chip(label: Text('Release: ${widget.movie.releaseDate}'),
//
//
//                         backgroundColor: Colors.teal.shade50,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text('Genres')),
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: _buildChoiceChips(widget.movie.genres),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text('Languages')),
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: _buildChoiceChips(widget.movie.languages),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text('Subtitles')),
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: _buildChoiceChips(widget.movie.subtitles),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text('Tags')),
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: _buildChoiceChips(widget.movie.tags),
//               ),
//             ],
//           ),
//         );
//
//       case 1:
//         return Column(
//           children: widget.movie.trailers
//               .map((url) => Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8.0),
//             child: YoutubePlayer(
//               controller: YoutubePlayerController(
//                 initialVideoId: extractYoutubeId(url),
//                 flags: const YoutubePlayerFlags(autoPlay: false),
//               ),
//               showVideoProgressIndicator: true,
//             ),
//           ))
//               .toList(),
//         );
//       case 2:
//         return SizedBox(
//           height: 160,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: widget.movie.seasons.length,
//             itemBuilder: (context, index) {
//               final videoUrl = widget.movie.seasons[index];
//               final videoId = extractYoutubeId(videoUrl);
//               return SeasonCard(
//                 seasonNumber: index + 1,
//                 videoId: videoId,
//                 onTap: () => _loadVideoToPlayer(videoUrl),
//
//               );
//             },
//           ),
//         );
//
//       case 3:
//         return GridView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 3,
//             childAspectRatio: 0.7,
//           ),
//           itemCount: widget.movie.episodes.length,
//           itemBuilder: (context, index) {
//             final videoUrl = widget.movie.episodes[index];
//             final videoId = extractYoutubeId(videoUrl);
//             return EpisodeCard(
//               episodeNumber: index + 1,
//               videoId: videoId,
//               onTap: () => _loadVideoToPlayer(videoUrl),
//
//             );
//           },
//         );
//
//       default:
//         return Container();
//     }
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   Widget _buildChoiceChips(List<String> options) {
//     return SizedBox(
//       width: double.infinity,
//       child: Wrap(
//         alignment: WrapAlignment.start,
//         spacing: 8.0,
//         children: options
//             .map((option) => ChoiceChip(
//           backgroundColor: Colors.teal.shade50,
//           label: Text(option),
//           selected: false,
//           onSelected: (_) {},
//         ))
//             .toList(),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//
//         backgroundColor: Colors.white,
//         title: Text(widget.movie.title),
//         leading: IconButton(
//           onPressed: (){
//             Navigator.pop(context);
//           },
//             icon: Icon(
//               Icons.arrow_back,
//               color: Colors.black,
//             )),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Container(
//               width: double.infinity,
//               height: 250,
//               child: YoutubePlayer(
//
//                 controller: _controller,
//                 showVideoProgressIndicator: true,
//               ),
//             ),
//
//             SizedBox(height: 20),
//             Center(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: CustomActionButton(
//                   backgroundColor: Colors.teal,
//                   text: isPlaying ? "Pause" : "Play Now",
//                   width: double.infinity,
//                   iconAssetPath: isPlaying
//                       ? 'assets/images/pause.png'
//                       : 'assets/images/play.png',
//                   onPressed: _togglePlayPause,
//                 ),
//               ),
//             ),
//             SizedBox(
//               height: 20,
//             ),
//
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8.0),
//               child: CustomToggleTabBar(
//                 selectedIndex: selectedTabIndex,
//                 labels: ['Info', 'Trailer', 'Seasons', 'Episodes'],
//                 icons: [
//                   'assets/images/info-circle.png',
//                   'assets/images/video-circle.png',
//                   'assets/images/season.png',
//                   'assets/images/episodes.png'
//                 ],
//                 onTap: (index) {
//                   setState(() {
//                     selectedTabIndex = index;
//                   });
//                 },
//               ),
//             ),
//             SizedBox(
//               height: 20,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 7, vertical: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.teal.shade50,
//                   borderRadius: BorderRadius.circular(8),
//
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Image.asset(
//                           'assets/images/logo_video.png',
//                           height: 45,
//                           width: 45,
//                         ),
//                         const SizedBox(width: 10),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text('Auraq Publications'),
//                             const SizedBox(height: 4),
//                             const Text('965K'),
//                           ],
//                         ),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         CustomActionButton(
//                           text: isSubscribed ? 'Subscribe' : 'Subscribed',
//                           onPressed: _toggleSubscription,
//                           width: MediaQuery.of(context).size.width * 0.33,
//                           backgroundColor:
//                           isSubscribed ? Color(0xff76CAC6) : Colors.teal,
//                           height: 50,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//
//             Center(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                   child: WatchlistActions(),
//                 )),
//             const SizedBox(height: 10),
//
//             const SizedBox(height: 10),
//             _buildTabContent(),
//
//
//           ],
//         ),
//       ),
//     );
//
//   }
// }

class MovieDetailScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  final Movie movie;

  const MovieDetailScreen({
    super.key,
    required this.userModel,
    required this.firebaseUser,
    required this.movie,
  });

  @override
  _MovieDetailScreenState createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  late YoutubePlayerController _controller;
  String currentVideoId = '';
  bool isSubscribed = false;
  bool isPlaying = false;
  int selectedTabIndex = 0;
  

  bool _isControllerInitialized = false;
  String extractYoutubeId(String url) {
    try {
      final uri = Uri.parse(url);

      // Handle youtu.be format
      if (uri.host.contains('youtu.be')) {
        return uri.pathSegments.first;
      }

      // Handle standard watch URLs
      if (uri.queryParameters.containsKey('v')) {
        return uri.queryParameters['v']!;
      }

      // Handle mobile URLs and other formats
      final regExp = RegExp(
        r'(?:youtube\.com\/(?:[^\/]+\/.+\/|(?:v|e(?:mbed)?)\/|.*[?&]v=)|youtu\.be\/)([^"&?\/\s]{11})',
        caseSensitive: false,
      );

      final match = regExp.firstMatch(url);
      return match?.group(1) ?? '';
    } catch (e) {
      return '';
    }
  }

  void _playVideo(String videoUrl) {
    final videoId = extractYoutubeId(videoUrl);
    print("Attempting to play: $videoId");

    if (videoId.isEmpty) {
      _launchYoutubeUrl(videoUrl);
      return;
    }

    // Always use embedded player if possible
    _controller.load(videoId);
    _controller.play();
    setState(() => isPlaying = true);

    // Fallback to YouTube app if video doesn't start playing
    Future.delayed(Duration(seconds: 2), () {
      if (_controller.value.playerState != PlayerState.playing &&
          _controller.value.playerState != PlayerState.buffering) {
        _launchYoutubeUrl(videoUrl);
      }
    });
  }

  Future<void> _launchYoutubeUrl(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not launch YouTube')));
    }
  }

  void _initializeController(String videoId) {
    _controller =
        YoutubePlayerController(
          initialVideoId: videoId,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
            enableCaption: true,
            disableDragSeek: false,
          ),
        )..addListener(() {
          // Update play/pause state based on player events
          if (_controller.value.isReady) {
            setState(() {
              _isControllerInitialized = true;
              isPlaying = _controller.value.playerState == PlayerState.playing;
            });
          }

          // Handle video errors
          if (_controller.value.hasError) {
            _launchYoutubeUrl('https://www.youtube.com/watch?v=$videoId');
          }
        });
  }

  void _togglePlayPause() {
    if (_controller.value.hasError) {
      _launchYoutubeUrl(widget.movie.youtubeVideoId);
      return;
    }

    setState(() {
      if (isPlaying) {
        _controller.pause();
      } else {
        _controller.play();
      }
      isPlaying = !isPlaying;
    });

    // Only launch YouTube if playback fails
    if (!isPlaying) return;

    Future.delayed(Duration(seconds: 2), () {
      if (_controller.value.playerState != PlayerState.playing &&
          _controller.value.playerState != PlayerState.buffering) {
        _launchYoutubeUrl(widget.movie.youtubeVideoId);
      }
    });
  }

  bool _isControllerReady = false;

  @override
  void initState() {
    super.initState();
        _loadSaveStatus();
    final videoId = extractYoutubeId(widget.movie.youtubeVideoId);
    _initializeController(videoId);
    _loadSubscriptionStatus();
  }

  Future<void> _loadSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isSubscribed = prefs.getBool(widget.movie.title) ?? false;
    });
  }

  Future<void> _toggleSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isSubscribed = !isSubscribed;
      prefs.setBool(widget.movie.title, isSubscribed);
    });
  }

  Widget _buildTabContent() {
    switch (selectedTabIndex) {
      case 0:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  title: Text(
                    "Title",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(widget.movie.title),
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  title: Text(
                    "Description",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    widget.movie.introduction,
                    textAlign: TextAlign.justify,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  title: const Text(
                    'Cast',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(widget.movie.cast.join(', ')),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  title: const Text(
                    'Director',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(widget.movie.director),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  title: const Text(
                    'Writer',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(widget.movie.writer),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment: WrapAlignment.start,
                    spacing: 10,
                    children: [
                      Chip(
                        label: Text('IMDb: ${widget.movie.imdbRating}'),
                        backgroundColor: Colors.teal.shade50,
                      ),
                      Chip(
                        label: Text('Duration: ${widget.movie.duration}'),
                        backgroundColor: Colors.teal.shade50,
                      ),
                      Chip(
                        label: Text('Release: ${widget.movie.releaseDate}'),

                        backgroundColor: Colors.teal.shade50,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Genres',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.genres),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Languages',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.languages),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Subtitles',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.subtitles),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tags',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.tags),
              ),
            ],
          ),
        );

      case 1: // Trailers
        return Column(
          children: widget.movie.trailers
              .map(
                (url) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: YoutubePlayer(
                    controller: YoutubePlayerController(
                      initialVideoId: extractYoutubeId(url),
                      flags: const YoutubePlayerFlags(autoPlay: false),
                    ),
                    showVideoProgressIndicator: true,
                  ),
                ),
              )
              .toList(),
        );
      case 2: // Seasons
        return SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.movie.seasons.length,
            itemBuilder: (context, index) {
              final videoUrl = widget.movie.seasons[index];
              return SeasonCard(
                seasonNumber: index + 1,
                videoId: extractYoutubeId(videoUrl),
                onTap: () => _playVideo(videoUrl), // Use embedded player
              );
            },
          ),
        );

      case 3: // Episodes
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.7,
          ),
          itemCount: widget.movie.episodes.length,
          itemBuilder: (context, index) {
            final videoUrl = widget.movie.episodes[index];
            return EpisodeCard(
              episodeNumber: index + 1,
              videoId: extractYoutubeId(videoUrl),
              onTap: () => _playVideo(videoUrl), // Use embedded player
            );
          },
        );

      default:
        return Container();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildChoiceChips(List<String> options) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: 8.0,
        children: options
            .map(
              (option) => ChoiceChip(
                backgroundColor: Colors.teal.shade50,
                label: Text(option),
                selected: false,
                onSelected: (_) {},
              ),
            )
            .toList(),
      ),
    );
  }

 
  bool _isSaved = false;

  Future<void> _loadSaveStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final savedJson = prefs.getString('savedMovie');

    if (savedJson != null) {
      try {
        final savedItems = (json.decode(savedJson) as List)
            .map((item) => Movie.fromJson(item))
            .toList();

        setState(() {
          _isSaved = savedItems.any((b) => b.title == widget.movie.title);
        });
      } catch (e) {
        print("Error loading saved status: $e");
      }
    }
  }

  Future<void> _toggleSave() async {
    final prefs = await SharedPreferences.getInstance();
    final movie = Movie(
    title: widget.movie.title,
      youtubeVideoId: widget.movie.youtubeVideoId,
    writer: widget.movie.writer,
      director: widget.movie.director,
      cast: widget.movie.cast,
      duration: widget.movie.duration,
      seasons: widget.movie.seasons,
      episodes: widget.movie.episodes,
      genres: widget.movie.genres,
      languages: widget.movie.languages,
      imdbRating: widget.movie.imdbRating,
      introduction: widget.movie.introduction,
      releaseDate: widget.movie.releaseDate,
      subtitles: widget.movie.subtitles,
      tags: widget.movie.tags,
      trailers: widget.movie.trailers

    );

    try {
      final currentSaved = await prefs.getString('savedMovie');
      List<Movie> savedItems = currentSaved != null
          ? (json.decode(currentSaved) as List).map((e) => Movie.fromJson(e)).toList()
          : [];

      final exists = savedItems.any((b) => b.title == movie.title);

      if (exists) {
        savedItems.removeWhere((b) => b.title == movie.title);
      } else {
        savedItems.add(movie);
      }

      await prefs.setString('savedMovie', json.encode(savedItems));
      print("Follow updated successfully");

      setState(() {
        _isSaved = !exists;
      });
    } catch (e) {
      print("Error updating follow: $e");
    }
  }
  void _showSaveDialog() {
    bool isChecked = _isSaved;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          titlePadding: EdgeInsets.all(16),
          title: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child:  Image.network(
                  "https://img.youtube.com/vi/${widget.movie.youtubeVideoId}/0.jpg",
                  width: 80,
                  height: 80,
                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[300],
                    width: 55,
                    height: 88,
                    child: Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                _isSaved
                    ? "Remove from ReadLater?"
                    : "Save to ReadLater?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      _isSaved
                          ? "Are you sure you want to remove ${widget.movie.title} from ReadLater?"
                          : "Are you sure you want to add ${widget.movie.title} to ReadLater?",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: TextStyle(color: Colors.red)),
            ),
            TextButton(
              onPressed: () async {
                if (isChecked) {
                  await _toggleSave();
                  if (mounted) setState(() {});
                }
                Navigator.pop(context);
              },
              child: Text(
                _isSaved ? "Remove" : "Save",

                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(widget.movie.title),
        leading: IconButton(
          onPressed: () {
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //         builder: (context) => VideoScreen(
            //           userModel: widget.userModel,
            //           firebaseUser: widget.firebaseUser,
            //         )));
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
            ),

            SizedBox(height: 20),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: CustomActionButton(
                  backgroundColor: Colors.teal,
                  text: isPlaying ? "Pause" : "Play Now",
                  width: double.infinity,
                  iconAssetPath: isPlaying
                      ? 'assets/images/pause.png'
                      : 'assets/images/play.png',
                  onPressed: _togglePlayPause,
                ),
              ),
            ),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: CustomToggleTabBar(
                selectedIndex: selectedTabIndex,
                labels: ['Info', 'Trailer', 'Seasons', 'Episodes'],
                icons: [
                  'assets/images/info-circle.png',
                  'assets/images/video-circle.png',
                  'assets/images/season.png',
                  'assets/images/episodes.png',
                ],
                onTap: (index) {
                  setState(() {
                    selectedTabIndex = index;
                  });
                },
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 7, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // Image.asset(
                        //   'assets/images/logo_video.png',
                        //   height: 45,
                        //   width: 45,
                        // ),
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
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
                            Text('Auraq Publications'),
                            const SizedBox(height: 4),
                            const Text('965K'),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        CustomActionButton(
                          text: isSubscribed ? 'Subscribe' : 'Subscribed',
                          onPressed: _toggleSubscription,
                          width: MediaQuery.of(context).size.width * 0.33,
                          backgroundColor: isSubscribed
                              ? Color(0xff76CAC6)
                              : Colors.teal,
                          height: 50,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: GestureDetector(onTap: () async {
                  _showSaveDialog();
          if (mounted) setState(() {});
                }, child: WatchlistActions()),
              ),
            ),
            const SizedBox(height: 10),

            const SizedBox(height: 10),

            _buildTabContent(),
          ],
        ),
      ),
    );
  }
}



class EpisodeCard extends StatelessWidget {
  final int episodeNumber;
  final String videoId;
  final VoidCallback onTap;

  const EpisodeCard({
    required this.episodeNumber,
    required this.videoId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(4),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://img.youtube.com/vi/$videoId/0.jpg',
                  height: 100,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Text('Episode $episodeNumber'),
          ],
        ),
      ),
    );
  }
}

class SeasonCard extends StatelessWidget {
  final int seasonNumber;
  final String videoId;
  final VoidCallback onTap;

  const SeasonCard({
    required this.seasonNumber,
    required this.videoId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://img.youtube.com/vi/$videoId/0.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Text('Season $seasonNumber'),
          ],
        ),
      ),
    );
  }
}

// const SizedBox(height: 10),
// Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 8.0 , ),
//   child: Container(
//     padding: EdgeInsets.symmetric(vertical: 12),
//     decoration: BoxDecoration(
//       color: Colors.teal.shade50,
//       borderRadius: BorderRadius.circular(8),
//
//     ),
//     child: ListTile(
//       title: const Text('Cast'),
//       subtitle: Text(widget.movie.cast.join(', ')),
//     ),
//   ),
// ),
// const SizedBox(height: 10),
// Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//   child: Container(
//     padding: EdgeInsets.symmetric(vertical: 12),
//     decoration: BoxDecoration(
//       color: Colors.teal.shade50,
//       borderRadius: BorderRadius.circular(8),
//
//     ),
//     child: ListTile(
//       title: const Text('Director'),
//       subtitle: Text(widget.movie.director),
//     ),
//   ),
// ),
// const SizedBox(height: 10),
// Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//   child: Container(
//     padding: EdgeInsets.symmetric(vertical: 12),
//     decoration: BoxDecoration(
//       color: Colors.teal.shade50,
//       borderRadius: BorderRadius.circular(8),
//
//     ),
//     child: ListTile(
//       title: const Text('Writer'),
//       subtitle: Text(widget.movie.writer),
//     ),
//   ),
// ),
// Padding(
//   padding: const EdgeInsets.all(8.0),
//   child: Wrap(
//     spacing: 10,
//     children: [
//       Chip(label: Text('IMDb: ${widget.movie.imdbRating}'),
//       backgroundColor: Colors.teal.shade50,
//       ),
//       Chip(label: Text('Duration: ${widget.movie.duration}'),
//         backgroundColor: Colors.teal.shade50,
//       ),
//       Chip(label: Text('Release: ${widget.movie.releaseDate}'),
//
//
//         backgroundColor: Colors.teal.shade50,
//       ),
//     ],
//   ),
// ),
// Padding(
//   padding: const EdgeInsets.all(8.0),
//   child: Text('Genres'),
// ),
// Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//   child: _buildChoiceChips(widget.movie.genres),
// ),
// Padding(
//   padding: const EdgeInsets.all(8.0),
//   child: Text('Languages'),
// ),
// Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//   child: _buildChoiceChips(widget.movie.languages),
// ),
// Padding(
//   padding: const EdgeInsets.all(8.0),
//   child: Text('Subtitles'),
// ),
// Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//   child: _buildChoiceChips(widget.movie.subtitles),
// ),
// Padding(
//   padding: const EdgeInsets.all(8.0),
//   child: Text('Tags'),
// ),
// Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//   child: _buildChoiceChips(widget.movie.tags),
// ),

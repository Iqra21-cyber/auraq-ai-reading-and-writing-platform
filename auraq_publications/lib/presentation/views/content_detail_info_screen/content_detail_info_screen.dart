import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../model/movies_model_class.dart';
import '../../../model/user_model_chat.dart';
import '../../../widgets/action_button.dart';
import '../../../widgets/watch_list.dart';
import '../detail_movie_screen/custom_toggle_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';





class ContentDetailInfoScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  final Movie movie;

  const ContentDetailInfoScreen(
      {super.key,
        required this.userModel,
        required this.firebaseUser,
        required this.movie});

  @override
  _ContentDetailInfoScreenState createState() => _ContentDetailInfoScreenState();
}

class _ContentDetailInfoScreenState extends State<ContentDetailInfoScreen> {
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch YouTube')),
      );
    }
  }

  void _initializeController(String videoId) {
    _controller = YoutubePlayerController(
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
                  title: Text("Title" , style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(widget.movie.title),
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),

                ),
                child: ListTile(
                  title: Text("Description" , style: TextStyle(fontWeight: FontWeight.w600),),
                  subtitle: Text(widget.movie.introduction, textAlign: TextAlign.justify,),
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
                  title: const Text('Cast' ,  style: TextStyle(fontWeight: FontWeight.w600)),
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
                  title: const Text('Director' ,  style: TextStyle(fontWeight: FontWeight.w600)),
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
                  title: const Text('Writer',  style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(widget.movie.writer),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment:  WrapAlignment.start,
                    spacing: 10,
                    children: [
                      Chip(label: Text('IMDb: ${widget.movie.imdbRating}'),
                        backgroundColor: Colors.teal.shade50,
                      ),
                      Chip(label: Text('Duration: ${widget.movie.duration}'),
                        backgroundColor: Colors.teal.shade50,
                      ),
                      Chip(label: Text('Release: ${widget.movie.releaseDate}'),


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
                    child: Text('Genres',  style: TextStyle(fontWeight: FontWeight.w600))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.genres),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Languages' ,  style: TextStyle(fontWeight: FontWeight.w600))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.languages),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Subtitles',  style: TextStyle(fontWeight: FontWeight.w600))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.subtitles),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Tags' ,  style: TextStyle(fontWeight: FontWeight.w600))),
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
              .map((url) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: YoutubePlayer(
              controller: YoutubePlayerController(
                initialVideoId: extractYoutubeId(url),
                flags: const YoutubePlayerFlags(autoPlay: false),
              ),
              showVideoProgressIndicator: true,
            ),
          ))
              .toList(),
        );
      case 2:
        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(), // prevent nested scroll conflicts
          shrinkWrap: true, // make ListView fit the content
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: widget.movie.seasons.length,
          itemBuilder: (context, index) {
            final videoUrl = widget.movie.seasons[index];
            final videoId = extractYoutubeId(videoUrl);

            final episodeTitles = [
              'S1.E1 • Season 1 Episode 1.',
              'S1.E2 • Season 2 Episode 1',
              'S1.E3 • Season 3 Episode 1',
              'S1.E4 • Season 4 Episode 1',
              'S1.E5 • Season 5 Episode 1',
            ];

            return MovieCard(
              title: episodeTitles.length > index ? episodeTitles[index] : 'Episode ${index + 1}',
              duration: '46 mins',
              videoId: videoId,
              thumbnailUrl: 'https://img.youtube.com/vi/$videoId/0.jpg',
              onTap: () => _playVideo(videoUrl),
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
            .map((option) => ChoiceChip(
          backgroundColor: Colors.teal.shade50,
          label: Text(option),
          selected: false,
          onSelected: (_) {},
        ))
            .toList(),
      ),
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
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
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
            SizedBox(
              height: 20,
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: CustomToggleTabBar(
                selectedIndex: selectedTabIndex,
                labels: ['Info', 'Trailer', 'Movies', ],
                icons: [
                  'assets/images/info-circle.png',
                  'assets/images/video-circle.png',
                  'assets/images/season.png',

                ],
                onTap: (index) {
                  setState(() {
                    selectedTabIndex = index;
                  });
                },
              ),
            ),
            SizedBox(
              height: 20,
            ),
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
                          backgroundColor:
                          isSubscribed ? Color(0xff76CAC6) : Colors.teal,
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
                  child: WatchlistActions(),
                )),
            const SizedBox(height: 10),

            const SizedBox(height: 10),
            _buildTabContent(),


          ],
        ),
      ),
    );

  }
}


class MovieCard extends StatelessWidget {
  final String title;
  final String duration;
  final String videoId;
  final VoidCallback onTap;
  final String thumbnailUrl;

  const MovieCard({
    required this.title,
    required this.duration,
    required this.videoId,
    required this.onTap,
    required this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.teal.shade50,
          // borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Image.network(
                  thumbnailUrl,
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 120,
                  fit: BoxFit.fill,
                ),
                Positioned.fill(
                  child: Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white.withOpacity(0.9),
                      size: 36,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      duration,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

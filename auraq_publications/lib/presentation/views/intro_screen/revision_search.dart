import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
class RevisionSearch extends StatefulWidget {
  final String videoUrl;
  final bool isCurrentUser;

  const RevisionSearch({super.key, required this.videoUrl, required this.isCurrentUser});


  @override
  State<RevisionSearch> createState() => _RevisionSearchState();
}

class _RevisionSearchState extends State<RevisionSearch> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? chewieController;
  Future<void> _initializePlayer () async {
    _videoPlayerController = VideoPlayerController.network(widget.videoUrl);
    await _videoPlayerController.initialize();
    chewieController = ChewieController(videoPlayerController: _videoPlayerController,
    autoPlay: false,
      looping: false,
      showControls: true,
      placeholder: Container(
        child: Icon(Icons.videocam),
      ),
      errorBuilder: (context, errorMessage) {
      return Text("Error Playing Video");
      }
    );
    if (mounted) setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          if (chewieController!.isPlaying ?? false) {
            chewieController!.pause();
          }else {
            chewieController!.play();
          }
        },
        child: Container(
          width: 250,
          height: 250,
          child: chewieController != null && chewieController!.videoPlayerController.value.isInitialized ?
          Chewie(controller: chewieController!) : CircularProgressIndicator(),
        ),
      ),
    );
  }
}

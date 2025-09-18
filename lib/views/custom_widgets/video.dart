import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YouTubeVideoPage extends StatefulWidget {
  const YouTubeVideoPage({super.key});

  @override
  _YouTubeVideoPageState createState() => _YouTubeVideoPageState();
}

class _YouTubeVideoPageState extends State<YouTubeVideoPage> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    print('Youtube');
    _controller = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId('https://www.youtube.com/watch?v=K44TJK9iNf8')!,
      flags: const YoutubePlayerFlags(
        autoPlay: true, // Video auto starts
        mute: false,    // Unmute
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return 
      Center(
        child: YoutubePlayer(
          controller: _controller,
          showVideoProgressIndicator: true, // Show the progress bar
        ),
      );
    
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

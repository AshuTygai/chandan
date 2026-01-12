import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class VideoContoll extends StatefulWidget {
  const VideoContoll({super.key});

  @override
  State<VideoContoll> createState() => _VideoContollState();
}

class _VideoContollState extends State<VideoContoll> {
  VideoPlayerController? mVideoPlayerController;
  Future<void>? initalized;
  static const platform = MethodChannel('screen_security');

  @override
  void initState() {
    super.initState();

    // Screen security enable karein
    _enableScreenSecurity();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    mVideoPlayerController = VideoPlayerController.asset(
      "aesstes/video/english_with_chandan_video.mp4",
    );
    initalized = mVideoPlayerController!.initialize();

    mVideoPlayerController!.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    // Screen security disable karein
    _disableScreenSecurity();
    mVideoPlayerController?.dispose();
    super.dispose();
  }

  // Screen security enable karne ka function
  Future<void> _enableScreenSecurity() async {
    try {
      await platform.invokeMethod('enableScreenSecurity');
    } on PlatformException catch (e) {
      print("Failed to enable security: '${e.message}'");
    }
  }

  // Screen security disable karne ka function
  Future<void> _disableScreenSecurity() async {
    try {
      await platform.invokeMethod('disableScreenSecurity');
    } on PlatformException catch (e) {
      print("Failed to disable security: '${e.message}'");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder(
          future: initalized,
          builder: (_, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.connectionState == ConnectionState.done) {
              return Center(
                child: Column(
                  children: [
                    Container(
                      color: Colors.black,
                      height: MediaQuery.of(context).size.height * 0.50,
                      child: Center(
                        child: AspectRatio(
                          aspectRatio: mVideoPlayerController!.value.aspectRatio,
                          child: VideoPlayer(mVideoPlayerController!),
                        ),
                      ),
                    ),
                    Slider(
                      value: mVideoPlayerController!.value.position.inSeconds.toDouble(),
                      onChanged: (value) {
                        mVideoPlayerController!.seekTo(
                          Duration(seconds: value.toInt()),
                        );
                        setState(() {});
                      },
                      min: 0,
                      max: mVideoPlayerController!.value.duration.inSeconds.toDouble(),
                    ),
                  ],
                ),
              );
            }
            return Container(color: Colors.blue);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (mVideoPlayerController!.value.isPlaying) {
            mVideoPlayerController!.pause();
          } else {
            mVideoPlayerController!.play();
          }
          setState(() {});
        },
        child: mVideoPlayerController!.value.isPlaying
            ? Icon(Icons.pause)
            : Icon(Icons.play_circle),
      ),
    );
  }
}


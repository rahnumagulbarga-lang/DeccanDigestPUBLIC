import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class ExitScreen extends StatefulWidget {
  const ExitScreen({super.key});

  @override
  State<ExitScreen> createState() => _ExitScreenState();
}

class _ExitScreenState extends State<ExitScreen>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  late AnimationController _fadeAnim;
  late Animation<double> _fade;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _fadeAnim = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _fade = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _fadeAnim, curve: Curves.easeIn),
    );

    _controller = VideoPlayerController.asset('assets/intro/intro.mp4')
      ..initialize().then((_) {
        setState(() => _ready = true);
        _controller.play();
        _controller.setLooping(false);
        _fadeAnim.forward();
        // Close app after video + fade
        Future.delayed(const Duration(seconds: 4), () {
          SystemNavigator.pop();
        });
      }).catchError((_) {
        _fadeAnim.forward();
        Future.delayed(const Duration(seconds: 3), () {
          SystemNavigator.pop();
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    _fadeAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: FadeTransition(
        opacity: _fade,
        child: Center(
          child: _ready
              ? AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                )
              : Image.asset('assets/logo/dd_logo.png', height: 120),
        ),
      ),
    );
  }
}

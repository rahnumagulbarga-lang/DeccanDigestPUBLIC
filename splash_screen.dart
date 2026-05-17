import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _videoController;
  late AnimationController _logoAnim;
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  bool _videoReady = false;
  bool _showSponsors = false;

  @override
  void initState() {
    super.initState();

    _logoAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _logoAnim, curve: Curves.elasticOut),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoAnim, curve: Curves.easeIn),
    );

    _videoController = VideoPlayerController.asset('assets/intro/intro.mp4')
      ..initialize().then((_) {
        setState(() => _videoReady = true);
        _videoController.play();
        _videoController.setLooping(false);
        _logoAnim.forward();
        Future.delayed(const Duration(milliseconds: 800), () {
          setState(() => _showSponsors = true);
        });
      }).catchError((_) {
        // video failed — show logo anyway
        _logoAnim.forward();
        setState(() => _showSponsors = true);
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _logoAnim.dispose();
    super.dispose();
  }

  void _enter() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const HomeScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Video section (top half)
            if (_videoReady)
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.38,
                width: double.infinity,
                child: VideoPlayer(_videoController),
              )
            else
              SizedBox(height: MediaQuery.of(context).size.height * 0.38),

            // Logo + tagline
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _logoScale,
                    child: FadeTransition(
                      opacity: _logoFade,
                      child: Image.asset(
                        'assets/logo/dd_logo.png',
                        height: 110,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FadeTransition(
                    opacity: _logoFade,
                    child: const Text(
                      'DECCAN DIGEST',
                      style: TextStyle(
                        color: AppTheme.accent,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 3,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  FadeTransition(
                    opacity: _logoFade,
                    child: const Text(
                      'The Largest News Network of Deccan Region',
                      style: TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 11,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Sponsors
            AnimatedOpacity(
              opacity: _showSponsors ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              child: Column(
                children: [
                  const Text(
                    'POWERED BY',
                    style: TextStyle(
                      color: Color(0xFF444444),
                      fontSize: 10,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _sponsorLogo('assets/sponsors/gmr.png'),
                      const SizedBox(width: 20),
                      _sponsorLogo('assets/sponsors/corefit.png'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _enter,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'ENTER',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  Widget _sponsorLogo(String asset) {
    return Container(
      height: 52,
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1E1E1E), width: 0.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(asset, fit: BoxFit.cover),
    );
  }
}

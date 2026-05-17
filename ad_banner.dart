import 'dart:async';
import 'package:flutter/material.dart';
import '../services/launcher_service.dart';

class AdBannerWidget extends StatefulWidget {
  const AdBannerWidget({super.key});

  @override
  State<AdBannerWidget> createState() => _AdBannerWidgetState();
}

class _AdBannerWidgetState extends State<AdBannerWidget> {
  final List<Map<String, String>> _ads = [
    {'image': 'assets/banners/banner_gmr.png', 'url': 'tel:9964888822'},
    {'image': 'assets/banners/banner_kashmir.png', 'url': 'tel:8660584513'},
    {'image': 'assets/banners/banner_muchaley.png', 'url': 'tel:9353737091'},
  ];

  int _current = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      setState(() => _current = (_current + 1) % _ads.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => LauncherService.openUrl(_ads[_current]['url']!),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: SizedBox(
          key: ValueKey(_current),
          height: 56,
          width: double.infinity,
          child: Image.asset(
            _ads[_current]['image']!,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

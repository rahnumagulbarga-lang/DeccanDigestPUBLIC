import 'package:url_launcher/url_launcher.dart';

class LauncherService {
  static Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // fallback to in-app browser
      await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../data/social_links.dart';
import '../services/launcher_service.dart';
import '../widgets/dash_button.dart';
import '../widgets/ad_banner.dart';
import '../widgets/social_list_sheet.dart';
import 'contact_screen.dart';
import 'exit_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Column(
          children: [
            // TOP AD BANNER
            const AdBannerWidget(),

            // HEADER
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xFF1A1A1A), width: 0.5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/logo/dd_logo.png', height: 36),
                ],
              ),
            ),

            // GRID
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CONNECT WITH US',
                      style: TextStyle(
                        color: Color(0xFF333333),
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.15,
                      children: [
                        // 1 — Website
                        DashButton(
                          icon: const Icon(Icons.language,
                              color: AppTheme.accent, size: 30),
                          label: 'Website',
                          onTap: () =>
                              LauncherService.openUrl(SocialLinks.website),
                        ),

                        // 2 — YouTube
                        DashButton(
                          icon: const Icon(Icons.play_circle_fill,
                              color: Color(0xFFFF0000), size: 30),
                          label: 'YouTube',
                          onTap: () =>
                              LauncherService.openUrl(SocialLinks.youtube),
                        ),

                        // 3 — Facebook
                        DashButton(
                          icon: const Text(
                            'f',
                            style: TextStyle(
                              color: Color(0xFF1877F2),
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          label: 'Facebook',
                          onTap: () => SocialListSheet.show(
                            context,
                            title: 'Facebook Pages',
                            items: SocialLinks.facebookPages,
                          ),
                        ),

                        // 4 — Instagram
                        DashButton(
                          icon: const Icon(Icons.camera_alt,
                              color: Color(0xFFE1306C), size: 28),
                          label: 'Instagram',
                          onTap: () => SocialListSheet.show(
                            context,
                            title: 'Instagram Profiles',
                            items: SocialLinks.instagramProfiles,
                          ),
                        ),

                        // 5 — WhatsApp
                        DashButton(
                          icon: const Icon(Icons.chat,
                              color: Color(0xFF25D366), size: 28),
                          label: 'WhatsApp',
                          onTap: () => LauncherService.openUrl(
                              SocialLinks.whatsappChannel),
                        ),

                        // 6 — X / Twitter
                        DashButton(
                          icon: const Text(
                            '𝕏',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          label: 'X / Twitter',
                          onTap: () =>
                              LauncherService.openUrl(SocialLinks.twitter),
                        ),

                        // 7 — Telegram
                        DashButton(
                          icon: const Icon(Icons.send,
                              color: Color(0xFF0088CC), size: 28),
                          label: 'Telegram',
                          onTap: () =>
                              LauncherService.openUrl(SocialLinks.telegram),
                        ),

                        // 8 — Contact
                        DashButton(
                          icon: const Icon(Icons.contact_phone,
                              color: AppTheme.accent, size: 28),
                          label: 'Contact Us',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const ContactScreen()),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                  ],
                ),
              ),
            ),

            // BOTTOM AD BANNER
            const AdBannerWidget(),

            // EXIT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                          builder: (_) => const ExitScreen()),
                    );
                  },
                  icon: const Icon(Icons.power_settings_new,
                      size: 16, color: Color(0xFF444444)),
                  label: const Text(
                    'EXIT',
                    style: TextStyle(
                      color: Color(0xFF444444),
                      fontSize: 12,
                      letterSpacing: 2,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side:
                        const BorderSide(color: Color(0xFF222222), width: 0.5),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

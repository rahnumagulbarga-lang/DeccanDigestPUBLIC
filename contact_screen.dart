import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/social_links.dart';
import '../services/launcher_service.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppTheme.accent),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Contact Us',
          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: const Color(0xFF1A1A1A)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Image.asset('assets/logo/dd_logo.png', height: 80),
            const SizedBox(height: 24),
            _ContactCard(
              icon: Icons.email_outlined,
              iconColor: const Color(0xFF4A90D9),
              label: 'Email',
              value: 'DeccanDigest@gmail.com',
              onTap: () => LauncherService.openUrl(SocialLinks.contactEmail),
            ),
            const SizedBox(height: 10),
            _ContactCard(
              icon: Icons.chat_outlined,
              iconColor: const Color(0xFF25D366),
              label: 'WhatsApp',
              value: '+91 97427 86001',
              onTap: () =>
                  LauncherService.openUrl(SocialLinks.contactWhatsapp),
            ),
            const SizedBox(height: 10),
            _ContactCard(
              icon: Icons.language,
              iconColor: AppTheme.accent,
              label: 'Website',
              value: 'www.deccandigest.com',
              onTap: () => LauncherService.openUrl(SocialLinks.website),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.cardBorder, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF555555),
                    fontSize: 11,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, color: Color(0xFF333333), size: 18),
          ],
        ),
      ),
    );
  }
}

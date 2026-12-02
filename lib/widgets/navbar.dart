import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../app/theme/app_colors.dart';
import '../data/portfolio_data.dart';

class Navbar extends StatelessWidget {
  final Function(int) onNavTap;

  const Navbar({
    super.key,
    required this.onNavTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 1024;

    return Semantics(
      label: 'Navigation Bar',
      child: Container(
        height: 76,
        decoration: BoxDecoration(
          color: AppColors.primaryBackground.withValues(alpha: 0.85),
          border: const Border(
            bottom: BorderSide(
              color: AppColors.border,
              width: 1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1300),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width >= 768 ? 40 : 20),
                  child: Row(
                    children: [
                      // Logo/Name with Flutter Indicator
                      InkWell(
                        onTap: () => onNavTap(0),
                        borderRadius: BorderRadius.circular(8),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: AppColors.accent.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const FaIcon(FontAwesomeIcons.flutter, size: 16, color: AppColors.accent),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              PortfolioData.name.toUpperCase(),
                              style: AppTextStyles.heading(
                                context,
                                fontSize: 16,
                                color: AppColors.textPrimary,
                              ).copyWith(letterSpacing: 1.5, fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Desktop Nav
                      if (isDesktop)
                        Row(
                          children: [
                            _navLink(context, "Home", 0),
                            _navLink(context, "Highlights", 1),
                            _navLink(context, "Skills", 2),
                            _navLink(context, "Projects", 3),
                            _navLink(context, "Experience", 4),
                            _navLink(context, "Contact", 5),
                          ],
                        ),
                      if (isDesktop) ...[
                        const SizedBox(width: 20),
                        ElevatedButton(
                          onPressed: () => onNavTap(5),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accent,
                            foregroundColor: AppColors.primaryBackground,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text("LET'S TALK", style: AppTextStyles.button(color: AppColors.primaryBackground)),
                        ),
                      ],
                      if (!isDesktop)
                        IconButton(
                          tooltip: 'Open Menu',
                          onPressed: () => Scaffold.of(context).openDrawer(),
                          icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary, size: 28),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _navLink(BuildContext context, String text, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      child: InkWell(
        onTap: () => onNavTap(index),
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Text(
            text.toUpperCase(),
            style: AppTextStyles.body(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
            ).copyWith(letterSpacing: 1.2),
          ),
        ),
      ),
    );
  }
}

class MobileDrawer extends StatelessWidget {
  final Function(int) onNavTap;

  const MobileDrawer({super.key, required this.onNavTap});

  Future<void> _launchURL(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surfaceDark,
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const FaIcon(FontAwesomeIcons.flutter, color: AppColors.accent, size: 20),
                      const SizedBox(width: 10),
                      Text(
                        PortfolioData.name,
                        style: AppTextStyles.heading(context, fontSize: 18, color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    PortfolioData.title,
                    style: AppTextStyles.body(fontSize: 11, color: AppColors.accent),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _drawerItem(context, "Home", 0, Icons.home_outlined),
                _drawerItem(context, "Highlights", 1, Icons.stars_outlined),
                _drawerItem(context, "Skills", 2, Icons.code_outlined),
                _drawerItem(context, "Projects", 3, Icons.rocket_launch_outlined),
                _drawerItem(context, "Experience", 4, Icons.work_outline),
                _drawerItem(context, "Contact", 5, Icons.mail_outline),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const FaIcon(FontAwesomeIcons.linkedinIn, size: 18, color: AppColors.accent),
                      onPressed: () => _launchURL(PortfolioData.linkedinUrl),
                    ),
                    IconButton(
                      icon: const FaIcon(FontAwesomeIcons.github, size: 18, color: AppColors.textPrimary),
                      onPressed: () => _launchURL(PortfolioData.githubUrl),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  "© ${DateTime.now().year} NAGENDRA THAKUR",
                  style: AppTextStyles.body(fontSize: 11, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, String text, int index, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: AppColors.accent, size: 22),
      title: Text(
        text.toUpperCase(), 
        style: AppTextStyles.body(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)
            .copyWith(letterSpacing: 1.0),
      ),
      onTap: () {
        Navigator.pop(context);
        onNavTap(index);
      },
    );
  }
}

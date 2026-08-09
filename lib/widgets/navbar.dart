import 'dart:ui';
import 'package:flutter/material.dart';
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
        height: 80,
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.85),
          border: Border(
            bottom: BorderSide(
              color: AppColors.border.withValues(alpha: 0.5), 
              width: 1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryDark.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1300),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width >= 768 ? 40 : 20),
                  child: Row(
                    children: [
                      // Logo/Name
                      Text(
                        PortfolioData.name,
                        style: AppTextStyles.heading(
                          context, 
                          fontSize: 16, 
                          color: AppColors.primaryDark,
                        ).copyWith(letterSpacing: 2.0),
                      ),
                      const Spacer(),
                      // Desktop Nav
                      if (isDesktop)
                        Row(
                          children: [
                            _navLink(context, "Home", 0),
                            _navLink(context, "About", 1),
                            _navLink(context, "Skills", 2),
                            _navLink(context, "Projects", 3),
                            _navLink(context, "Experience", 4),
                            _navLink(context, "Contact", 5),
                          ],
                        ),
                      const SizedBox(width: 16),
                      if (!isDesktop)
                        IconButton(
                          tooltip: 'Open Menu',
                          onPressed: () => Scaffold.of(context).openDrawer(),
                          icon: const Icon(Icons.menu, color: AppColors.primaryDark),
                        ),
                      if (isDesktop) ...[
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () => onNavTap(5),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryDark,
                            foregroundColor: AppColors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          child: Text("LET'S TALK", style: AppTextStyles.button()),
                        ),
                      ],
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
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: InkWell(
        onTap: () => onNavTap(index),
        child: Text(
          text.toUpperCase(),
          style: AppTextStyles.body(
            fontSize: 11, 
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ).copyWith(letterSpacing: 1.5),
        ),
      ),
    );
  }
}

class MobileDrawer extends StatelessWidget {
  final Function(int) onNavTap;

  const MobileDrawer({super.key, required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.primaryBackground,
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Center(
              child: Text(
                PortfolioData.name,
                style: AppTextStyles.heading(context, fontSize: 20, color: AppColors.primaryDark),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _drawerItem(context, "Home", 0, Icons.home_outlined),
                _drawerItem(context, "About", 1, Icons.person_outline),
                _drawerItem(context, "Skills", 2, Icons.code_outlined),
                _drawerItem(context, "Projects", 3, Icons.rocket_launch_outlined),
                _drawerItem(context, "Experience", 4, Icons.work_outline),
                _drawerItem(context, "Contact", 5, Icons.mail_outline),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              "© ${DateTime.now().year} NAGENDRA THAKUR",
              style: AppTextStyles.body(fontSize: 12),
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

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
        padding: EdgeInsets.symmetric(horizontal: width >= 768 ? 40 : 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: AppColors.border, width: 1),
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1300),
            child: Row(
              children: [
                // Logo/Name
                Text(
                  PortfolioData.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontSize: width >= 768 ? 20 : 18,
                    letterSpacing: -0.5,
                  ),
                ),
                const Spacer(),
                // Desktop Nav
                if (isDesktop)
                  Row(
                    children: [
                      _navLink(context, "Home", 0),
                      _navLink(context, "About", 1),
                      _navLink(context, "Skills", 2),
                      _navLink(context, "Experience", 3),
                      _navLink(context, "Projects", 4),
                      _navLink(context, "Contact", 5),
                    ],
                  ),
                const SizedBox(width: 16),
                if (!isDesktop)
                  IconButton(
                    tooltip: 'Open Menu',
                    onPressed: () => Scaffold.of(context).openDrawer(),
                    icon: const Icon(Icons.menu, color: AppColors.textPrimary),
                  ),
                if (isDesktop) ...[
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () => onNavTap(5),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryNavy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text("Let's Talk", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navLink(BuildContext context, String text, int index) {
    return TextButton(
      onPressed: () => onNavTap(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Text(
          text,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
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
      backgroundColor: Colors.white,
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Center(
              child: Text(
                PortfolioData.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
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
                _drawerItem(context, "Experience", 3, Icons.work_outline),
                _drawerItem(context, "Projects", 4, Icons.rocket_launch_outlined),
                _drawerItem(context, "Contact", 5, Icons.mail_outline),
                const Divider(indent: 20, endIndent: 20),
                _drawerItem(context, "Let's Talk", 5, Icons.chat_bubble_outline),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              "© ${DateTime.now().year} Nagendra Thakur",
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, String text, int index, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryNavy, size: 22),
      title: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
      onTap: () => onNavTap(index),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../app/theme/app_colors.dart';
import '../data/portfolio_data.dart';

class Footer extends StatelessWidget {
  final Function(int)? onNavTap;

  const Footer({super.key, this.onNavTap});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    return Container(
      width: double.infinity,
      color: AppColors.footerBg,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 60 : 80, 
        horizontal: 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1300),
          child: Column(
            children: [
              Text(
                PortfolioData.name,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isMobile ? 22 : 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Flutter Developer building scalable mobile applications.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textFooterSecondary, 
                  fontSize: isMobile ? 14 : 15,
                ),
              ),
              const SizedBox(height: 40),
              const Divider(color: Colors.white10),
              const SizedBox(height: 40),
              Wrap(
                spacing: isMobile ? 20 : 32,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  _footerLink("Home", 0),
                  _footerLink("About", 1),
                  _footerLink("Skills", 2),
                  _footerLink("Experience", 3),
                  _footerLink("Projects", 4),
                  _footerLink("Contact", 5),
                ],
              ),
              const SizedBox(height: 32),
              InkWell(
                onTap: () async {
                  final uri = Uri.parse("mailto:${PortfolioData.email}");
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri);
                  }
                },
                child: Text(
                  PortfolioData.email,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7), 
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 48),
              Text(
                "© ${DateTime.now().year} ${PortfolioData.name}. All rights reserved.",
                style: const TextStyle(
                  color: Colors.white30,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _footerLink(String text, int index) {
    return InkWell(
      onTap: () => onNavTap?.call(index),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70, 
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
    );
  }
}

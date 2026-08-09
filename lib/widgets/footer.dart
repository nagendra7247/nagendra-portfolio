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
      color: AppColors.primaryDark,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 60 : 80, 
        horizontal: 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          PortfolioData.name,
                          style: AppTextStyles.heading(
                            context, 
                            fontSize: 18, 
                            color: AppColors.white,
                          ).copyWith(letterSpacing: 2.0),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          PortfolioData.title,
                          style: AppTextStyles.body(
                            fontSize: 14, 
                            color: AppColors.white.withValues(alpha: 0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isMobile)
                    _buildSocialLinks(),
                ],
              ),
              const SizedBox(height: 40),
              const Divider(color: Colors.white10),
              const SizedBox(height: 40),
              if (isMobile) ...[
                _buildSocialLinks(),
                const SizedBox(height: 40),
              ],
              Row(
                mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "© ${DateTime.now().year} NAGENDRA THAKUR. ALL RIGHTS RESERVED.",
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: 0.3),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                  if (!isMobile)
                    Text(
                      "BUILT WITH FLUTTER",
                      style: TextStyle(
                        color: AppColors.white.withValues(alpha: 0.3),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLinks() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _footerLink("GITHUB", () => _launchURL(PortfolioData.githubUrl)),
        const SizedBox(width: 32),
        _footerLink("LINKEDIN", () => _launchURL(PortfolioData.linkedinUrl)),
        const SizedBox(width: 32),
        _footerLink("EMAIL", () => _launchURL("mailto:${PortfolioData.email}")),
      ],
    );
  }

  Future<void> _launchURL(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _footerLink(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70, 
          fontWeight: FontWeight.bold,
          fontSize: 11,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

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
        vertical: isMobile ? 48 : 64, 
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
                            fontSize: 16, 
                            color: AppColors.white,
                          ).copyWith(letterSpacing: 2.0),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          PortfolioData.title,
                          style: AppTextStyles.body(
                            fontSize: 13, 
                            color: AppColors.white.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isMobile)
                    _buildSocialLinks(),
                ],
              ),
              const SizedBox(height: 32),
              const Divider(color: Colors.white10),
              const SizedBox(height: 32),
              if (isMobile) ...[
                _buildSocialLinks(),
                const SizedBox(height: 32),
              ],
              Row(
                mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "© ${DateTime.now().year} NAGENDRA THAKUR. ALL RIGHTS RESERVED.",
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: 0.25),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),
                  if (!isMobile)
                    Text(
                      "BUILT WITH FLUTTER",
                      style: TextStyle(
                        color: AppColors.white.withValues(alpha: 0.25),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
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
        const SizedBox(width: 24),
        _footerLink("LINKEDIN", () => _launchURL(PortfolioData.linkedinUrl)),
        const SizedBox(width: 24),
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
          color: Colors.white60, 
          fontWeight: FontWeight.bold,
          fontSize: 10,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

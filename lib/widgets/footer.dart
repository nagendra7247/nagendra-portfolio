import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../app/theme/app_colors.dart';
import '../data/portfolio_data.dart';

class Footer extends StatelessWidget {
  final Function(int)? onNavTap;

  const Footer({super.key, this.onNavTap});

  Future<void> _launchURL(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    return Container(
      width: double.infinity,
      color: AppColors.primaryBackground,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const FaIcon(FontAwesomeIcons.flutter, color: AppColors.accent, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              PortfolioData.name,
                              style: AppTextStyles.heading(
                                context,
                                fontSize: 18,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          PortfolioData.title,
                          style: AppTextStyles.body(
                            fontSize: 13, 
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Indore, Madhya Pradesh, India",
                          style: AppTextStyles.body(
                            fontSize: 12,
                            color: AppColors.textMuted,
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
              const Divider(color: AppColors.border),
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
                    style: AppTextStyles.body(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted,
                    ),
                  ),
                  if (!isMobile)
                    Row(
                      children: [
                        const FaIcon(FontAwesomeIcons.flutter, size: 12, color: AppColors.accent),
                        const SizedBox(width: 6),
                        Text(
                          "ENGINEERED WITH FLUTTER WEB",
                          style: AppTextStyles.body(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accent,
                          ),
                        ),
                      ],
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
        _footerLink("LINKEDIN", () => _launchURL(PortfolioData.linkedinUrl)),
        const SizedBox(width: 20),
        _footerLink("GITHUB", () => _launchURL(PortfolioData.githubUrl)),
        const SizedBox(width: 20),
        _footerLink("EMAIL", () => _launchURL(PortfolioData.emailUrl)),
        const SizedBox(width: 20),
        _footerLink("CALL", () => _launchURL(PortfolioData.phoneUrl)),
      ],
    );
  }

  Widget _footerLink(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.bold,
          fontSize: 11,
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}

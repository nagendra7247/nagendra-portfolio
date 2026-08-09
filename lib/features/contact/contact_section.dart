import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      color: AppColors.primaryDark,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 768 ? 80.0 : 24.0,
        vertical: width >= 1024 ? 100 : (width >= 768 ? 80 : 64),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            children: [
              const SectionTitle(
                title: "LET'S BUILD SOMETHING GREAT.",
                subtitle: "Have an idea, product, or application in mind? Let's turn it into a polished digital experience.",
                crossAxisAlignment: CrossAxisAlignment.center,
              ),
              const SizedBox(height: 56),
              Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: [
                  _primaryButton("START A CONVERSATION", () => _launchURL("tel:${PortfolioData.phone}")),
                  _secondaryButton("EMAIL ME", () => _launchURL("mailto:${PortfolioData.email}")),
                ],
              ),
              const SizedBox(height: 72),
              // Social Links
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialIcon(FontAwesomeIcons.github, PortfolioData.githubUrl),
                  const SizedBox(width: 32),
                  _socialIcon(FontAwesomeIcons.linkedin, PortfolioData.linkedinUrl),
                ],
              ),
              const SizedBox(height: 48),
              Text(
                PortfolioData.email,
                style: AppTextStyles.heading(context, fontSize: width > 768 ? 22 : 16, color: AppColors.white.withValues(alpha: 0.8)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _socialIcon(dynamic icon, String url) {
    return InkWell(
      onTap: () => _launchURL(url),
      child: FaIcon(icon, size: 28, color: AppColors.white.withValues(alpha: 0.5)),
    );
  }

  Widget _primaryButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 28),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text(text, style: AppTextStyles.button(color: AppColors.primaryDark)),
    );
  }

  Widget _secondaryButton(String text, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.white,
        side: BorderSide(color: AppColors.white.withValues(alpha: 0.4), width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 28),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text(text, style: AppTextStyles.button(color: AppColors.white)),
    );
  }
}

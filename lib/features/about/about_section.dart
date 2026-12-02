import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  Future<void> _downloadResume() async {
    final uri = Uri.parse(PortfolioData.resumePath);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 1024;

    return Container(
      width: double.infinity,
      color: AppColors.primaryBackground,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 768 ? 80.0 : 24.0,
        vertical: width >= 1024 ? 80 : (width >= 768 ? 64 : 56),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionTitle(
                title: "ABOUT ME",
                subtitle: "Dedicated Flutter Developer delivering production-grade mobile applications.",
              ),
              const SizedBox(height: 56),
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _buildContent(context, isMobile: false)),
                        const SizedBox(width: 50),
                        Expanded(flex: 2, child: _buildCapabilities(context)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildContent(context, isMobile: true),
                        const SizedBox(height: 48),
                        _buildCapabilities(context),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, {required bool isMobile}) {
    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          PortfolioData.heroDescription,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppTextStyles.body(fontSize: 17, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 20),
        Text(
          "I specialize in architecting responsive cross-platform Flutter applications with clean state management, seamless RESTful backend API integrations, live GPS tracking, and Firebase authentication. My approach focuses on writing maintainable code and optimizing mobile performance.",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppTextStyles.body(fontSize: 16, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 36),
        ElevatedButton.icon(
          onPressed: _downloadResume,
          icon: const Icon(Icons.download_rounded, size: 18),
          label: Text("DOWNLOAD RESUME", style: AppTextStyles.button(color: AppColors.primaryBackground)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildCapabilities(BuildContext context) {
    return Column(
      children: [
        _capabilityCard("Flutter & Dart Architecture", FontAwesomeIcons.flutter),
        const SizedBox(height: 16),
        _capabilityCard("Mobile & Web Deployments", FontAwesomeIcons.layerGroup),
        const SizedBox(height: 16),
        _capabilityCard("REST APIs & Firebase", FontAwesomeIcons.cloud),
        const SizedBox(height: 16),
        _capabilityCard("Google Maps & GPS Tracking", FontAwesomeIcons.locationDot),
      ],
    );
  }

  Widget _capabilityCard(String title, dynamic icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          FaIcon(icon, color: AppColors.accent, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.body(
                fontSize: 14,
                fontWeight: FontWeight.bold, 
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

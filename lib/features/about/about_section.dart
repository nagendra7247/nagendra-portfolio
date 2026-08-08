import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 1024;

    return Container(
      width: double.infinity,
      color: AppColors.background,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 768 ? 80.0 : 24.0,
        vertical: width >= 768 ? 100 : 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionTitle(
                title: "About Me",
                subtitle: "Turning ideas into reliable Flutter applications.",
              ),
              const SizedBox(height: 80),
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _buildImage(context)),
                        const SizedBox(width: 80),
                        Expanded(flex: 3, child: _buildContent(context, isMobile: false)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildImage(context),
                        const SizedBox(height: 60),
                        _buildContent(context, isMobile: true),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return Container(
      height: 450,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: Image.asset(
          PortfolioData.profileImage,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_outline, color: AppColors.textMuted, size: 100),
                  SizedBox(height: 10),
                  Text("Image not found", style: TextStyle(color: AppColors.textMuted)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, {required bool isMobile}) {
    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          "I’m a Flutter Developer with hands-on experience building mobile applications using Flutter and Dart. My work includes responsive UI development, REST API integration, Firebase services, GPS tracking, push notifications, and AI-powered application features.",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppTextStyles.body.copyWith(
            fontSize: isMobile ? 15 : 16,
          ),
        ),
        const SizedBox(height: 48),
        _buildCapabilities(context, isMobile),
        const SizedBox(height: 48),
        ElevatedButton(
          onPressed: () async {
            final uri = Uri.parse(PortfolioData.resumePath);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryNavy,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            elevation: 0,
            minimumSize: const Size(0, 48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text("Download Resume", style: AppTextStyles.button),
        ),
      ],
    );
  }

  Widget _buildCapabilities(BuildContext context, bool isMobile) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
      children: [
        _capabilityCard(context, "Flutter Development", Icons.phone_android, isMobile),
        _capabilityCard(context, "API Integration", Icons.api, isMobile),
        _capabilityCard(context, "Firebase", Icons.local_fire_department, isMobile),
        _capabilityCard(context, "Real-time Features", Icons.timer, isMobile),
      ],
    );
  }

  Widget _capabilityCard(BuildContext context, String title, IconData icon, bool isMobile) {
    final width = isMobile ? (MediaQuery.of(context).size.width - 68) / 2 : 220.0;
    // If width is too small for 2 columns, use single column
    final actualWidth = width < 150 ? double.infinity : width;

    return Container(
      width: actualWidth,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primaryNavy, size: 24),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

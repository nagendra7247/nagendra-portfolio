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
      color: AppColors.white,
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
                subtitle: "I turn ideas into reliable digital products.",
              ),
              const SizedBox(height: 56),
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _buildContent(context, isMobile: false)),
                        const SizedBox(width: 64),
                        Expanded(flex: 2, child: _buildStats(context)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildContent(context, isMobile: true),
                        const SizedBox(height: 48),
                        _buildStats(context),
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
          "I am a passionate Flutter Developer & Software Engineer dedicated to building thoughtful digital experiences. My approach combines clean architecture with modern technology to deliver high-performance applications that solve real-world problems.",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppTextStyles.body(fontSize: 17),
        ),
        const SizedBox(height: 24),
        Text(
          "With expertise in Flutter development across mobile and web platforms, I focus on creating responsive user interfaces, seamless API integrations, and robust Firebase implementations. I believe in writing scalable code that is easy to maintain and evolve.",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppTextStyles.body(fontSize: 17),
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: () async {
            final uri = Uri.parse(PortfolioData.resumePath);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryDark,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
          child: Text("DOWNLOAD RESUME", style: AppTextStyles.button()),
        ),
      ],
    );
  }

  Widget _buildStats(BuildContext context) {
    return Column(
      children: [
        _capabilityCard("Flutter Development", Icons.flutter_dash_outlined),
        const SizedBox(height: 16),
        _capabilityCard("Mobile & Web Apps", Icons.devices_outlined),
        const SizedBox(height: 16),
        _capabilityCard("Clean Architecture", Icons.architecture_outlined),
        const SizedBox(height: 16),
        _capabilityCard("Production Deployment", Icons.rocket_launch_outlined),
      ],
    );
  }

  Widget _capabilityCard(String title, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accent, size: 24),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: AppTextStyles.body(
                fontSize: 13, 
                fontWeight: FontWeight.bold, 
                color: AppColors.textPrimary,
              ).copyWith(letterSpacing: 1.2),
            ),
          ),
        ],
      ),
    );
  }
}

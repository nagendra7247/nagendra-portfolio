import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../data/portfolio_data.dart';
import 'package:url_launcher/url_launcher.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onViewWorkTap;
  final VoidCallback? onContactTap;

  const HeroSection({
    super.key,
    this.onViewWorkTap,
    this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final horizontalPadding = width >= 768 ? 80.0 : 20.0;

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: width >= 768 ? 100 : 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1300),
          child: ResponsiveLayout(
            mobile: _buildMobileHero(context),
            tablet: _buildMobileHero(context), // Tablet also stacked if content is large
            desktop: _buildDesktopHero(context),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopHero(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 55,
          child: _buildContent(context, isCentered: false),
        ),
        const SizedBox(width: 40),
        Expanded(
          flex: 45,
          child: _buildVisual(context, isMobile: false),
        ),
      ],
    );
  }

  Widget _buildMobileHero(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildContent(context, isCentered: true),
        const SizedBox(height: 60),
        _buildVisual(context, isMobile: true),
      ],
    );
  }

  Widget _buildContent(BuildContext context, {required bool isCentered}) {
    final alignment = isCentered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = isCentered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        // Status Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.lightNavyBg,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.primaryNavy.withValues(alpha: 0.1)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.primaryNavy,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                "Available for Flutter Projects",
                style: TextStyle(
                  color: AppColors.primaryNavy,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        // Heading
        RichText(
          textAlign: textAlign,
          text: TextSpan(
            style: AppTextStyles.heroHeading(context),
            children: [
              const TextSpan(text: "Building Digital Products\nwith "),
              const TextSpan(
                text: "Flutter.",
                style: TextStyle(color: AppColors.primaryNavy),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Summary
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Text(
            PortfolioData.summary,
            textAlign: textAlign,
            style: AppTextStyles.body.copyWith(
              fontSize: MediaQuery.of(context).size.width < 768 ? 16 : 18,
            ),
          ),
        ),
        const SizedBox(height: 48),
        // CTA Buttons
        LayoutBuilder(builder: (context, constraints) {
          final showSideBySide = constraints.maxWidth > 400 || !isCentered;
          if (showSideBySide) {
             return Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: isCentered ? WrapAlignment.center : WrapAlignment.start,
              children: [
                _primaryButton("View My Work", onViewWorkTap ?? () {}),
                _secondaryButton("Let's Talk", onContactTap ?? () {}),
              ],
            );
          } else {
            return Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: _primaryButton("View My Work", onViewWorkTap ?? () {}),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: _secondaryButton("Let's Talk", onContactTap ?? () {}),
                ),
              ],
            );
          }
        }),
        const SizedBox(height: 24),
        TextButton.icon(
          onPressed: () async {
            final uri = Uri.parse(PortfolioData.resumePath);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri);
            }
          },
          icon: const Icon(Icons.file_download_outlined, size: 20),
          label: const Text("Download Resume"),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primaryNavy,
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
            minimumSize: const Size(0, 48),
          ),
        ),
      ],
    );
  }

  Widget _buildVisual(BuildContext context, {required bool isMobile}) {
    final width = MediaQuery.of(context).size.width;
    final size = isMobile 
        ? (width < 400 ? width - 40 : 320.0) 
        : (width > 1200 ? 500.0 : 400.0);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.rocket_launch, size: isMobile ? 60 : 80, color: AppColors.primaryNavy),
                const SizedBox(height: 20),
                Text(
                  "Flutter Developer",
                  style: TextStyle(
                    fontSize: size * 0.06,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          // Optimized for Mobile - cards closer or smaller
          _infoCard(size * 0.05, isMobile ? -5 : -20, "REST API", Icons.api, isMobile),
          _infoCard(size * 0.1, size * 0.7, "Firebase", Icons.local_fire_department, isMobile),
          _infoCard(size * 0.7, isMobile ? 0 : -10, "Google Maps", Icons.map_outlined, isMobile),
          _infoCard(size * 0.8, size * 0.65, "AI Integration", Icons.psychology_outlined, isMobile),
        ],
      ),
    );
  }

  Widget _infoCard(double top, double left, String title, IconData icon, bool isMobile) {
    return Positioned(
      top: top,
      left: left,
      child: Container(
        padding: EdgeInsets.all(isMobile ? 12 : 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.primaryNavy, size: isMobile ? 16 : 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold, 
                fontSize: isMobile ? 11 : 13, 
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _primaryButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryNavy,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        elevation: 0,
        minimumSize: const Size(0, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(text, style: AppTextStyles.button),
    );
  }

  Widget _secondaryButton(String text, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryNavy,
        side: const BorderSide(color: AppColors.primaryNavy, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        minimumSize: const Size(0, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(text, style: AppTextStyles.button),
    );
  }
}

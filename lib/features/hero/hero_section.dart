import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onViewWorkTap;
  final VoidCallback? onContactTap;

  const HeroSection({
    super.key,
    this.onViewWorkTap,
    this.onContactTap,
  });

  Future<void> _launchURL(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _downloadResume() async {
    final uri = Uri.parse(PortfolioData.resumePath);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      // Fallback for web asset paths
      final fallbackUri = Uri.parse("assets/${PortfolioData.resumePath}");
      if (await canLaunchUrl(fallbackUri)) {
        await launchUrl(fallbackUri);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isLargeDesktop = width >= 1100;
    final horizontalPadding = width > 768 ? 80.0 : 24.0;

    return Container(
      width: double.infinity,
      color: AppColors.primaryBackground,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: horizontalPadding,
              right: horizontalPadding,
              top: width > 768 ? 140 : 100,
              bottom: width > 768 ? 80 : 50,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: isLargeDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 60,
                            child: _buildContent(context, isCentered: false),
                          ),
                          const SizedBox(width: 60),
                          Expanded(
                            flex: 40,
                            child: _buildVisual(context),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _buildVisual(context),
                          const SizedBox(height: 48),
                          _buildContent(context, isCentered: true),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, {required bool isCentered}) {
    final alignment = isCentered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = isCentered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        // Availability Status Pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surfaceDark,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.accentEmerald.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.accentEmerald,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  "AVAILABLE FOR FLUTTER OPPORTUNITIES (REMOTE & VISA)",
                  style: AppTextStyles.body(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accentEmerald,
                  ).copyWith(letterSpacing: 1.0),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Name
        Text(
          PortfolioData.name,
          style: AppTextStyles.heroHeading(context),
          textAlign: textAlign,
        ),
        const SizedBox(height: 12),
        // Professional Title
        Text(
          PortfolioData.title.toUpperCase(),
          style: AppTextStyles.subHeading(context, color: AppColors.accent).copyWith(
            letterSpacing: 2.5,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          textAlign: textAlign,
        ),
        const SizedBox(height: 24),
        // Compelling Bio
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            PortfolioData.heroDescription,
            style: AppTextStyles.body(fontSize: 17, color: AppColors.textSecondary),
            textAlign: textAlign,
          ),
        ),
        const SizedBox(height: 36),
        // Social Media Icons
        Row(
          mainAxisAlignment: isCentered ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            _socialButton(
              icon: FontAwesomeIcons.linkedinIn,
              label: "LinkedIn",
              url: PortfolioData.linkedinUrl,
            ),
            const SizedBox(width: 16),
            _socialButton(
              icon: FontAwesomeIcons.github,
              label: "GitHub",
              url: PortfolioData.githubUrl,
            ),
            const SizedBox(width: 16),
            _socialButton(
              icon: FontAwesomeIcons.envelope,
              label: "Email",
              url: PortfolioData.emailUrl,
            ),
          ],
        ),
        const SizedBox(height: 40),
        // CTA Buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: isCentered ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _primaryButton("VIEW MY PROJECTS", onViewWorkTap ?? () {}),
            _secondaryButton("DOWNLOAD RESUME", _downloadResume, isIcon: true),
            _outlinedButton("CONTACT ME", onContactTap ?? () {}),
          ],
        ),
      ],
    );
  }

  Widget _socialButton({required dynamic icon, required String label, required String url}) {
    return InkWell(
      onTap: () => _launchURL(url),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(icon, size: 16, color: AppColors.accent),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.body(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVisual(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final size = width > 1200 ? 380.0 : (width > 768 ? 340.0 : 280.0);

    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Glow Circle
          Container(
            width: size * 1.05,
            height: size * 1.05,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.accent.withValues(alpha: 0.1),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.2),
                  blurRadius: 50,
                  spreadRadius: 10,
                ),
              ],
            ),
          ),
          // Profile Container
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accent.withValues(alpha: 0.6), width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                PortfolioData.profileImage,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.surfaceDark,
                    child: const Icon(Icons.person, size: 80, color: AppColors.accent),
                  );
                },
              ),
            ),
          ),
          // Deployed Badge floating pill
          Positioned(
            bottom: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.surfaceDark,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.accentGold),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.verified, size: 16, color: AppColors.accentGold),
                  const SizedBox(width: 6),
                  Text(
                    "4 Published Apps (5 Store Listings)",
                    style: AppTextStyles.body(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _primaryButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.primaryBackground,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(text, style: AppTextStyles.button(color: AppColors.primaryBackground)),
    );
  }

  Widget _secondaryButton(String text, VoidCallback onPressed, {bool isIcon = false}) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.download_rounded, size: 18),
      label: Text(text, style: AppTextStyles.button(color: AppColors.textPrimary)),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
    );
  }

  Widget _outlinedButton(String text, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        side: const BorderSide(color: AppColors.borderHighlight, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(text, style: AppTextStyles.button(color: AppColors.textPrimary)),
    );
  }
}

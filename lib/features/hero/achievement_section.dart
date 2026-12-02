import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';

class AchievementSection extends StatelessWidget {
  const AchievementSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    return Container(
      width: double.infinity,
      color: AppColors.secondaryBackground,
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withValues(alpha: 0.04),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width >= 768 ? 80.0 : 24.0,
              vertical: width >= 1024 ? 80 : (width >= 768 ? 64 : 48),
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Column(
                  children: [
                    // Highlight Banner Header
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.accentGold.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, color: AppColors.accentGold, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            "PRODUCTION APP DEPLOYMENTS",
                            style: AppTextStyles.body(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.accentGold,
                            ).copyWith(letterSpacing: 1.5),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      PortfolioData.deploymentHighlightTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading(
                        context,
                        fontSize: isMobile ? 26 : 38,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 780),
                      child: Text(
                        PortfolioData.deploymentHighlightSubtitle,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.body(
                          fontSize: isMobile ? 15 : 17,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),
                    // 4 Achievement Cards Grid (All Same Uniform Height & Shape)
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final crossAxisCount = constraints.maxWidth > 1000
                            ? 4
                            : (constraints.maxWidth > 600 ? 2 : 1);
                        final cardWidth = (constraints.maxWidth - ((crossAxisCount - 1) * 20)) / crossAxisCount;

                        return Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          children: [
                            _buildCard(
                              context,
                              width: cardWidth,
                              metric: "4 Published Apps",
                              title: "Live Applications",
                              subtitle: "ACSD, CaziPro, Perivis, and Africa Cargo Shipping published on official stores.",
                              icon: FontAwesomeIcons.mobileScreenButton,
                              badgeColor: AppColors.accent,
                            ),
                            _buildCard(
                              context,
                              width: cardWidth,
                              metric: "5 Store Listings",
                              title: "Official Deployments",
                              subtitle: "Live app listings across Apple App Store & Google Play Store.",
                              icon: FontAwesomeIcons.rocket,
                              badgeColor: AppColors.accentGold,
                            ),
                            _buildCard(
                              context,
                              width: cardWidth,
                              metric: "Android & iOS",
                              title: "Cross-Platform Experience",
                              subtitle: "Flutter mobile architecture complying with Google & Apple store policies.",
                              icon: FontAwesomeIcons.layerGroup,
                              badgeColor: AppColors.accentSecondary,
                            ),
                            _buildCard(
                              context,
                              width: cardWidth,
                              metric: "End-to-End",
                              title: "Production Deployment",
                              subtitle: "App Store Connect & Google Play Console release management.",
                              icon: FontAwesomeIcons.shieldHalved,
                              badgeColor: AppColors.accentEmerald,
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required double width,
    required String metric,
    required String title,
    required String subtitle,
    required dynamic icon,
    required Color badgeColor,
  }) {
    return Container(
      width: width,
      height: 225,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: FaIcon(icon, size: 22, color: badgeColor),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  metric,
                  style: AppTextStyles.body(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: badgeColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.heading(context, fontSize: 17, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Text(
              subtitle,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.body(fontSize: 13, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isLargeDesktop = width >= 1200;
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
              bottom: width > 768 ? 80 : 60,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: isLargeDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 55,
                            child: _buildContent(context, isCentered: false),
                          ),
                          const SizedBox(width: 64),
                          Expanded(
                            flex: 45,
                            child: _buildVisual(context),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _buildContent(context, isCentered: true),
                          const SizedBox(height: 56),
                          _buildVisual(context),
                        ],
                      ),
              ),
            ),
          ),
          // Scroll Indicator
          if (width > 768)
            Padding(
              padding: const EdgeInsets.only(bottom: 48),
              child: _buildScrollIndicator(),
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
        // Status Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: AppColors.accent.withValues(alpha: 0.15)),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDark.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                "AVAILABLE FOR FREELANCE / COLLABORATION",
                style: AppTextStyles.body(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ).copyWith(letterSpacing: 1.2),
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
        const SizedBox(height: 8),
        // Title
        Text(
          PortfolioData.title.toUpperCase(),
          style: AppTextStyles.subHeading(context, color: AppColors.accent).copyWith(
            letterSpacing: 3.0,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
          textAlign: textAlign,
        ),
        const SizedBox(height: 24),
        // Description
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: Text(
            PortfolioData.heroDescription,
            style: AppTextStyles.body(fontSize: 18, color: AppColors.textSecondary),
            textAlign: textAlign,
          ),
        ),
        const SizedBox(height: 40),
        // CTA Buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: isCentered ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _primaryButton("VIEW MY WORK", onViewWorkTap ?? () {}),
            _secondaryButton("LET'S WORK TOGETHER", onContactTap ?? () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildVisual(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final size = width > 1200 ? 420.0 : (width > 768 ? 380.0 : 300.0);

    return Stack(
      alignment: Alignment.center,
      children: [
        // Decorative background shape
        Container(
          width: size * 0.95,
          height: size * 1.15,
          decoration: BoxDecoration(
            color: AppColors.secondaryBackground,
            borderRadius: BorderRadius.circular(size * 0.1),
          ),
        ),
        // Profile Image
        Container(
          width: size * 0.9,
          height: size * 1.1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.05),
            border: Border.all(color: AppColors.white, width: 6),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDark.withValues(alpha: 0.1),
                blurRadius: 32,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(size * 0.05 - 6),
            child: Image.asset(
              PortfolioData.profileImage,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppColors.secondaryBackground,
                  child: const Icon(Icons.person_outline, size: 64, color: AppColors.accent),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildScrollIndicator() {
    return Column(
      children: [
        Text(
          "SCROLL",
          style: AppTextStyles.body(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary)
              .copyWith(letterSpacing: 1.5),
        ),
        const SizedBox(height: 12),
        Container(
          width: 1,
          height: 48,
          color: AppColors.primaryDark.withValues(alpha: 0.15),
        ),
      ],
    );
  }

  Widget _primaryButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text(text, style: AppTextStyles.button()),
    );
  }

  Widget _secondaryButton(String text, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryDark,
        side: const BorderSide(color: AppColors.primaryDark, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text(text, style: AppTextStyles.button(color: AppColors.primaryDark)),
    );
  }
}

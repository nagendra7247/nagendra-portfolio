import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';
import '../../models/education_model.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 1024;
    final isMobile = width < 768;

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
                title: "EDUCATION & COMPETENCIES",
                subtitle: "Academic foundation and core professional strengths.",
              ),
              const SizedBox(height: 56),
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _buildEducationList(context, isMobile)),
                        const SizedBox(width: 50),
                        Expanded(flex: 2, child: _buildSoftSkills(context, isMobile)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildEducationList(context, isMobile),
                        const SizedBox(height: 48),
                        _buildSoftSkills(context, isMobile),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEducationList(BuildContext context, bool isMobile) {
    return Column(
      children: PortfolioData.education
          .map((edu) => _educationCard(context, edu, isMobile))
          .toList(),
    );
  }

  Widget _educationCard(BuildContext context, Education edu, bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.cardDark,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.school_outlined, 
              color: AppColors.accent, 
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  edu.period.toUpperCase(),
                  style: AppTextStyles.body(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ).copyWith(letterSpacing: 1.0),
                ),
                const SizedBox(height: 6),
                Text(
                  edu.degree,
                  style: AppTextStyles.heading(context, fontSize: isMobile ? 18 : 20),
                ),
                const SizedBox(height: 4),
                Text(
                  edu.institution,
                  style: AppTextStyles.body(fontSize: 14, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSoftSkills(BuildContext context, bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "ENGINEERING COMPETENCIES",
            style: AppTextStyles.body(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: AppColors.accent,
            ).copyWith(letterSpacing: 1.2),
          ),
          const SizedBox(height: 20),
          ...PortfolioData.softSkills.map((skill) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_rounded, size: 16, color: AppColors.accentEmerald),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      skill,
                      style: AppTextStyles.body(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

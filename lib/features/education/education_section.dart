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
        vertical: width >= 768 ? 100 : 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionTitle(
                title: "EDUCATION & SKILLS",
                subtitle: "My academic background and core professional competencies.",
              ),
              const SizedBox(height: 80),
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _buildEducationList(context, isMobile)),
                        const SizedBox(width: 80),
                        Expanded(flex: 2, child: _buildSoftSkills(context, isMobile)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildEducationList(context, isMobile),
                        const SizedBox(height: 80),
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
      margin: const EdgeInsets.only(bottom: 24),
      padding: EdgeInsets.all(isMobile ? 24 : 32),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 12 : 16),
            decoration: const BoxDecoration(
              color: AppColors.secondaryBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.school_outlined, 
              color: AppColors.accent, 
              size: isMobile ? 20 : 24,
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  edu.period.toUpperCase(),
                  style: AppTextStyles.body(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ).copyWith(letterSpacing: 1.5),
                ),
                const SizedBox(height: 12),
                Text(
                  edu.degree,
                  style: AppTextStyles.heading(context, fontSize: isMobile ? 18 : 22),
                ),
                const SizedBox(height: 4),
                Text(
                  edu.institution,
                  style: AppTextStyles.body(fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSoftSkills(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          "CORE COMPETENCIES",
          style: AppTextStyles.body(
            fontSize: 12, 
            fontWeight: FontWeight.bold, 
            color: AppColors.accent,
          ).copyWith(letterSpacing: 1.5),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: PortfolioData.softSkills.map((skill) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle_outline, size: 16, color: AppColors.accent),
                  const SizedBox(width: 12),
                  Text(
                    skill, 
                    style: AppTextStyles.body(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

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
                title: "EDUCATION & SKILLS",
                subtitle: "My academic background and core professional competencies.",
              ),
              const SizedBox(height: 56),
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _buildEducationList(context, isMobile)),
                        const SizedBox(width: 64),
                        Expanded(flex: 2, child: _buildSoftSkills(context, isMobile)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildEducationList(context, isMobile),
                        const SizedBox(height: 56),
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
      padding: EdgeInsets.all(isMobile ? 24 : 28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 12 : 14),
            decoration: const BoxDecoration(
              color: AppColors.secondaryBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.school_outlined, 
              color: AppColors.accent, 
              size: isMobile ? 20 : 22,
            ),
          ),
          const SizedBox(width: 20),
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
                  ).copyWith(letterSpacing: 1.2),
                ),
                const SizedBox(height: 10),
                Text(
                  edu.degree,
                  style: AppTextStyles.heading(context, fontSize: isMobile ? 18 : 20),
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
            fontSize: 11, 
            fontWeight: FontWeight.bold, 
            color: AppColors.accent,
          ).copyWith(letterSpacing: 1.2),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: PortfolioData.softSkills.map((skill) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle_outline, size: 14, color: AppColors.accent),
                  const SizedBox(width: 10),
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

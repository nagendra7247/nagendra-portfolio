import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';
import '../../models/experience_model.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      color: AppColors.secondaryBackground,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 768 ? 80.0 : 24.0,
        vertical: 120,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionTitle(
                title: "PROFESSIONAL EXPERIENCE",
                subtitle: "My technical journey building production-grade Flutter applications.",
              ),
              const SizedBox(height: 100),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  children: PortfolioData.experiences
                      .asMap()
                      .entries
                      .map((entry) => _buildExperienceItem(context, entry.value, entry.key == 0))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExperienceItem(BuildContext context, Experience exp, bool isCurrent) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isCurrent ? AppColors.accent : AppColors.secondaryBackground,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.accent, width: 2),
                ),
              ),
              Expanded(
                child: Container(
                  width: 1,
                  color: AppColors.accent.withValues(alpha: 0.3),
                ),
              ),
            ],
          ),
          const SizedBox(width: 40),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exp.period.toUpperCase(),
                    style: AppTextStyles.body(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent,
                    ).copyWith(letterSpacing: 1.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    exp.title,
                    style: AppTextStyles.heading(context, fontSize: 22),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    exp.company,
                    style: AppTextStyles.body(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    exp.description,
                    style: AppTextStyles.body(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

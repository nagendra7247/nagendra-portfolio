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
      color: AppColors.background,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 768 ? 80.0 : 20.0,
        vertical: width >= 768 ? 100 : 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionTitle(
                title: "Professional Experience",
                subtitle: "My technical journey building production-grade Flutter applications.",
              ),
              const SizedBox(height: 80),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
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
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline logic
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: isCurrent ? AppColors.primaryNavy : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primaryNavy, width: 3),
                ),
              ),
              Expanded(
                child: Container(
                  width: 2,
                  color: AppColors.timeline,
                ),
              ),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exp.period,
                    style: TextStyle(
                      color: isCurrent ? AppColors.primaryNavy : AppColors.textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      Text(
                        exp.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.5,
                        ),
                      ),
                      if (isCurrent)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.lightNavyBg,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            "PRESENT",
                            style: TextStyle(
                              color: AppColors.primaryNavy,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    exp.company,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.primaryNavy,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    exp.description,
                    style: AppTextStyles.body.copyWith(
                      fontSize: isMobile ? 15 : 16,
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
}

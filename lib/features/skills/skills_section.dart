import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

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
                title: "TECHNICAL SKILLS",
                subtitle: "Core technical expertise and framework capabilities.",
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 1000
                      ? 4
                      : (constraints.maxWidth > 650 ? 2 : 1);
                  final cardWidth = (constraints.maxWidth - ((crossAxisCount - 1) * 20)) / crossAxisCount;

                  final categories = PortfolioData.categorizedSkills.entries.toList();

                  return Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: categories.map((entry) {
                      return SizedBox(
                        width: cardWidth,
                        child: _buildCategoryCard(
                          context,
                          category: entry.key,
                          skills: entry.value,
                          icon: _getCategoryIcon(entry.key),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  dynamic _getCategoryIcon(String category) {
    switch (category) {
      case "Programming":
        return FontAwesomeIcons.code;
      case "Framework":
        return FontAwesomeIcons.flutter;
      case "State Management":
        return FontAwesomeIcons.diagramProject;
      case "Backend & APIs":
        return FontAwesomeIcons.networkWired;
      case "Firebase":
        return FontAwesomeIcons.fire;
      case "Maps & Location":
        return FontAwesomeIcons.locationDot;
      case "Integrations":
        return FontAwesomeIcons.link;
      case "Tools":
        return FontAwesomeIcons.wrench;
      default:
        return FontAwesomeIcons.cubes;
    }
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required String category,
    required List<String> skills,
    required dynamic icon,
  }) {
    return Container(
      height: 210,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FaIcon(icon, size: 18, color: AppColors.accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  category.toUpperCase(),
                  style: AppTextStyles.body(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ).copyWith(letterSpacing: 0.8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Expanded(
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: skills.map((skill) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.cardDark,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      skill,
                      style: AppTextStyles.body(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

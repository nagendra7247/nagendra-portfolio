import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';
import '../../models/skill_model.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    // Group skills by category
    final Map<String, List<Skill>> groupedSkills = {};
    for (var skill in PortfolioData.skills) {
      if (!groupedSkills.containsKey(skill.category)) {
        groupedSkills[skill.category] = [];
      }
      groupedSkills[skill.category]!.add(skill);
    }

    return Container(
      width: double.infinity,
      color: Colors.white,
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
                title: "Technical Skills",
                subtitle: "My technical toolkit for building high-quality mobile applications.",
              ),
              const SizedBox(height: 60),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Wrap(
                    spacing: 30,
                    runSpacing: 30,
                    alignment: WrapAlignment.center,
                    children: groupedSkills.entries.map((entry) {
                      return _buildSkillCategory(context, entry.key, entry.value);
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

  Widget _buildSkillCategory(BuildContext context, String category, List<Skill> skills) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;
    final cardWidth = isMobile ? double.infinity : 350.0;
    
    return Container(
      width: cardWidth,
      padding: EdgeInsets.all(isMobile ? 24 : 32),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryNavy,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: skills.map((skill) {
              final isCore = skill.name == "Flutter" || skill.name == "Dart";
              return _skillChip(context, skill.name, isCore, isMobile);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _skillChip(BuildContext context, String name, bool isCore, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 16, 
        vertical: isMobile ? 8 : 10,
      ),
      decoration: BoxDecoration(
        color: isCore ? AppColors.primaryNavy : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: isCore ? AppColors.primaryNavy : AppColors.border),
      ),
      child: Text(
        name,
        style: TextStyle(
          fontWeight: FontWeight.w600, 
          fontSize: isMobile ? 13 : 14, 
          color: isCore ? Colors.white : AppColors.textPrimary,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../widgets/section_title.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      color: AppColors.secondaryBackground,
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
                subtitle: "The tools and technologies I use to bring ideas to life.",
              ),
              const SizedBox(height: 56),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 1000 ? 4 : (constraints.maxWidth > 600 ? 2 : 1);
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.9,
                    ),
                    itemBuilder: (context, index) {
                      switch (index) {
                        case 0:
                          return _buildSkillCard(
                            "Mobile Development",
                            ["Flutter", "Dart", "Android", "iOS"],
                            Icons.phone_android_outlined,
                          );
                        case 1:
                          return _buildSkillCard(
                            "Backend & Services",
                            ["Firebase", "REST APIs", "Authentication", "Cloud Services"],
                            Icons.cloud_outlined,
                          );
                        case 2:
                          return _buildSkillCard(
                            "Development Tools",
                            ["Git", "GitHub", "Android Studio", "VS Code"],
                            Icons.build_outlined,
                          );
                        case 3:
                          return _buildSkillCard(
                            "Architecture",
                            ["Clean Architecture", "State Management", "API Integration", "Responsive UI"],
                            Icons.architecture_outlined,
                          );
                        default:
                          return const SizedBox();
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkillCard(String title, List<String> skills, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.02),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryBackground,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(icon, color: AppColors.accent, size: 22),
          ),
          const SizedBox(height: 16),
          Text(
            title.toUpperCase(),
            style: AppTextStyles.body(
              fontSize: 13, 
              fontWeight: FontWeight.bold, 
              color: AppColors.textPrimary,
            ).copyWith(letterSpacing: 0.5),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: skills.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 4,
                        height: 4,
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          skills[index],
                          style: AppTextStyles.body(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../widgets/section_title.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      color: AppColors.white,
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
                title: "WHAT I CAN BUILD",
                subtitle: "Comprehensive solutions tailored to modern digital needs.",
              ),
              const SizedBox(height: 56),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 1000 ? 3 : (constraints.maxWidth > 600 ? 2 : 1);
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 6,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: constraints.maxWidth > 1000 ? 1.5 : 1.3,
                    ),
                    itemBuilder: (context, index) {
                      final services = [
                        {"title": "Flutter Mobile Apps", "id": "01"},
                        {"title": "Flutter Web Applications", "id": "02"},
                        {"title": "API & Firebase Integration", "id": "03"},
                        {"title": "UI Implementation", "id": "04"},
                        {"title": "App Deployment", "id": "05"},
                        {"title": "Existing App Improvements", "id": "06"},
                      ];
                      return _buildServiceCard(context, services[index]["title"]!, services[index]["id"]!);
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

  Widget _buildServiceCard(BuildContext context, String title, String id) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            id,
            style: AppTextStyles.heading(context, fontSize: 16, color: AppColors.accent).copyWith(
              letterSpacing: 2.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title.toUpperCase(),
            style: AppTextStyles.heading(context, fontSize: 18, color: AppColors.textPrimary).copyWith(
              letterSpacing: 1.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

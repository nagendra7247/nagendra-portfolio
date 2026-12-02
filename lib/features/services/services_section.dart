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
                title: "SOLUTIONS & SERVICES",
                subtitle: "Production engineering capabilities for cross-platform products.",
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 1000
                      ? 3
                      : (constraints.maxWidth > 600 ? 2 : 1);
                  final cardWidth = (constraints.maxWidth - ((crossAxisCount - 1) * 20)) / crossAxisCount;

                  final services = [
                    {
                      "title": "Flutter Mobile Apps",
                      "desc": "Cross-platform mobile applications for Android & iOS built with clean Dart architecture.",
                      "id": "01",
                      "icon": Icons.phone_android_rounded
                    },
                    {
                      "title": "Flutter Web Development",
                      "desc": "Responsive multi-device web applications with optimized rendering & deep linking.",
                      "id": "02",
                      "icon": Icons.language_rounded
                    },
                    {
                      "title": "REST API & Firebase Architecture",
                      "desc": "Robust backend service integration, OAuth authentication, and real-time Firestore sync.",
                      "id": "03",
                      "icon": Icons.cloud_sync_rounded
                    },
                    {
                      "title": "Maps & GPS Tracking",
                      "desc": "Turn-by-turn navigation, location tracking, and real-time logistics workflow integration.",
                      "id": "04",
                      "icon": Icons.map_rounded
                    },
                    {
                      "title": "Store Deployment & CI/CD",
                      "desc": "End-to-end Google Play Store & Apple App Store publishing, signing & release builds.",
                      "id": "05",
                      "icon": Icons.rocket_launch_rounded
                    },
                    {
                      "title": "App Optimization & Refactoring",
                      "desc": "Performance profiling, bug fixing, state management migration, and legacy code upgrades.",
                      "id": "06",
                      "icon": Icons.speed_rounded
                    },
                  ];

                  return Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: services.map((service) {
                      return SizedBox(
                        width: cardWidth,
                        child: _buildServiceCard(
                          context,
                          service["title"] as String,
                          service["desc"] as String,
                          service["id"] as String,
                          service["icon"] as IconData,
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

  Widget _buildServiceCard(BuildContext context, String title, String desc, String id, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: AppColors.accent, size: 22),
              ),
              Text(
                id,
                style: AppTextStyles.heading(context, fontSize: 16, color: AppColors.textMuted).copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: AppTextStyles.heading(context, fontSize: 18),
          ),
          const SizedBox(height: 10),
          Text(
            desc,
            style: AppTextStyles.body(fontSize: 14, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

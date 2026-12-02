import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/project_model.dart';
import '../../app/theme/app_colors.dart';

class ProjectDetailsModal extends StatelessWidget {
  final Project project;

  const ProjectDetailsModal({
    super.key,
    required this.project,
  });

  Future<void> _launchURL(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    return Dialog(
      backgroundColor: AppColors.surfaceDark,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: isMobile ? 24 : 40,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 900,
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        child: Column(
          children: [
            // Modal Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.category.toUpperCase(),
                          style: AppTextStyles.body(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accent,
                          ).copyWith(letterSpacing: 1.5),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          project.title,
                          style: AppTextStyles.heading(context, fontSize: isMobile ? 22 : 28),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),
            const Divider(color: AppColors.border, height: 1),
            // Modal Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Metadata Badges Row
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        _buildBadge("Role: ${project.role}", AppColors.accent),
                        if (project.appStoreUrl != null && project.playStoreUrl != null)
                          _buildBadge("Google Play & App Store Deployed", AppColors.accentEmerald)
                        else if (project.appStoreUrl != null)
                          _buildBadge("App Store Deployed", AppColors.accentEmerald)
                        else if (project.playStoreUrl != null)
                          _buildBadge("Google Play Deployed", AppColors.accentEmerald),
                        if (project.isFeatured)
                          _buildBadge("Featured Project", AppColors.accentGold),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Overview
                    Text(
                      "PROJECT OVERVIEW",
                      style: AppTextStyles.body(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textMuted,
                      ).copyWith(letterSpacing: 1.5),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      project.description,
                      style: AppTextStyles.body(fontSize: 16, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 32),
                    // Key Features & Workflows
                    Text(
                      "KEY FEATURES & WORKFLOWS",
                      style: AppTextStyles.body(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textMuted,
                      ).copyWith(letterSpacing: 1.5),
                    ),
                    const SizedBox(height: 12),
                    ...project.features.map((feature) => _buildBulletPoint(feature)),
                    const SizedBox(height: 32),
                    // Developer Responsibilities
                    Text(
                      "DEVELOPMENT CONTRIBUTION & RESPONSIBILITIES",
                      style: AppTextStyles.body(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textMuted,
                      ).copyWith(letterSpacing: 1.5),
                    ),
                    const SizedBox(height: 12),
                    ...project.responsibilities.map((resp) => _buildBulletPoint(resp)),
                    const SizedBox(height: 32),
                    // Technologies Used
                    Text(
                      "TECHNOLOGY STACK",
                      style: AppTextStyles.body(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textMuted,
                      ).copyWith(letterSpacing: 1.5),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: project.technologies.map((tech) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.cardDark,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            tech,
                            style: AppTextStyles.body(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    if (project.playStoreUrl != null || project.appStoreUrl != null || project.githubUrl != null || project.liveUrl != null) ...[
                      const SizedBox(height: 36),
                      Text(
                        "OFFICIAL APP STORE LINKS",
                        style: AppTextStyles.body(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textMuted,
                        ).copyWith(letterSpacing: 1.5),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        children: [
                          if (project.playStoreUrl != null)
                            ElevatedButton.icon(
                              onPressed: () => _launchURL(project.playStoreUrl!),
                              icon: const FaIcon(FontAwesomeIcons.googlePlay, size: 16),
                              label: const Text("Get it on Google Play"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.accentEmerald,
                                foregroundColor: AppColors.primaryBackground,
                                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                            ),
                          if (project.appStoreUrl != null)
                            ElevatedButton.icon(
                              onPressed: () => _launchURL(project.appStoreUrl!),
                              icon: const FaIcon(FontAwesomeIcons.apple, size: 18),
                              label: const Text("Download on the App Store"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.textPrimary,
                                foregroundColor: AppColors.primaryBackground,
                                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                            ),
                          if (project.githubUrl != null)
                            OutlinedButton.icon(
                              onPressed: () => _launchURL(project.githubUrl!),
                              icon: const FaIcon(FontAwesomeIcons.github, size: 16),
                              label: const Text("View GitHub Repository"),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.textPrimary,
                                side: const BorderSide(color: AppColors.border),
                                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        text,
        style: AppTextStyles.body(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.body(fontSize: 14, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

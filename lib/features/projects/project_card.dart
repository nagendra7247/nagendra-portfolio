import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/project_model.dart';
import '../../app/theme/app_colors.dart';
import 'project_details_modal.dart';

class ProjectCard extends StatefulWidget {
  final Project project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  Future<void> _launchURL(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.project;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => _showProjectDetails(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutQuart,
          decoration: BoxDecoration(
            color: AppColors.surfaceDark,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered ? AppColors.accent : AppColors.border,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: _isHovered ? 0.35 : 0.15),
                blurRadius: _isHovered ? 24 : 12,
                offset: Offset(0, _isHovered ? 12 : 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Visual Header Container
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(11)),
                  gradient: LinearGradient(
                    colors: _isHovered
                        ? [AppColors.cardDark, AppColors.surfaceDark]
                        : [AppColors.surfaceDark, AppColors.cardDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: FaIcon(
                        _getProjectIcon(p.category),
                        size: 52,
                        color: AppColors.accent.withValues(alpha: _isHovered ? 0.6 : 0.3),
                      ),
                    ),
                    // Featured Badge
                    if (p.isFeatured)
                      Positioned(
                        top: 16,
                        left: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.accentGold,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "FEATURED APP",
                            style: AppTextStyles.body(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryBackground,
                            ).copyWith(letterSpacing: 1.0),
                          ),
                        ),
                      ),
                    // Store Deployed Badge
                    if (p.isDeployed)
                      Positioned(
                        top: 16,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.accentEmerald.withValues(alpha: 0.2),
                            border: Border.all(color: AppColors.accentEmerald),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.verified, size: 12, color: AppColors.accentEmerald),
                              const SizedBox(width: 4),
                              Text(
                                p.appStoreUrl != null && p.playStoreUrl != null
                                    ? "PLAY STORE & APP STORE"
                                    : (p.appStoreUrl != null ? "APP STORE" : "PLAY STORE"),
                                style: AppTextStyles.body(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.accentEmerald,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Card Content
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.category.toUpperCase(),
                      style: AppTextStyles.body(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent,
                      ).copyWith(letterSpacing: 1.2),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      p.title,
                      style: AppTextStyles.heading(context, fontSize: 20),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Role: ${p.role}",
                      style: AppTextStyles.body(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      p.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body(fontSize: 14, color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 20),
                    // Tech Tags
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: p.technologies.take(4).map((tech) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.cardDark,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            tech,
                            style: AppTextStyles.body(fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    // Official Store Action Buttons (if deployed)
                    if (p.playStoreUrl != null || p.appStoreUrl != null) ...[
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (p.playStoreUrl != null)
                            _storeButton(
                              icon: FontAwesomeIcons.googlePlay,
                              label: "Google Play",
                              url: p.playStoreUrl!,
                              badgeColor: AppColors.accentEmerald,
                            ),
                          if (p.appStoreUrl != null)
                            _storeButton(
                              icon: FontAwesomeIcons.apple,
                              label: "App Store",
                              url: p.appStoreUrl!,
                              badgeColor: AppColors.textPrimary,
                            ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                    // Action Trigger
                    Row(
                      children: [
                        Text(
                          "VIEW DETAILS & WORKFLOWS",
                          style: AppTextStyles.body(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: _isHovered ? AppColors.accent : AppColors.textPrimary,
                          ).copyWith(letterSpacing: 1.0),
                        ),
                        const SizedBox(width: 8),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          transform: Matrix4.translationValues(_isHovered ? 4 : 0, 0, 0),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                            color: _isHovered ? AppColors.accent : AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _storeButton({
    required dynamic icon,
    required String label,
    required String url,
    required Color badgeColor,
  }) {
    return InkWell(
      onTap: () => _launchURL(url),
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(icon, size: 14, color: badgeColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.body(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  dynamic _getProjectIcon(String category) {
    if (category.contains("Logistics")) return FontAwesomeIcons.truckFast;
    if (category.contains("Capital Markets") || category.contains("Web")) return FontAwesomeIcons.globe;
    if (category.contains("Community")) return FontAwesomeIcons.peopleGroup;
    if (category.contains("AI")) return FontAwesomeIcons.robot;
    if (category.contains("Health")) return FontAwesomeIcons.cloudSun;
    return FontAwesomeIcons.mobileScreenButton;
  }

  void _showProjectDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ProjectDetailsModal(project: widget.project),
    );
  }
}

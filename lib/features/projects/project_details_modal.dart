import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/project_model.dart';
import '../../app/theme/app_colors.dart';

class ProjectDetailsModal extends StatelessWidget {
  final Project project;
  final ScrollController? scrollController;

  const ProjectDetailsModal({
    super.key,
    required this.project,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    Widget content = Column(
      children: [
        // Header
        Padding(
          padding: EdgeInsets.all(isMobile ? 24 : 40),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.category.toUpperCase(),
                      style: AppTextStyles.body(
                        fontSize: 10, 
                        fontWeight: FontWeight.bold, 
                        color: AppColors.accent,
                      ).copyWith(letterSpacing: 2.0),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      project.title,
                      style: AppTextStyles.heading(context, fontSize: isMobile ? 28 : 36),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: AppColors.primaryDark),
              ),
            ],
          ),
        ),
        const Divider(height: 1, indent: 40, endIndent: 40),
        // Body
        Expanded(
          child: SingleChildScrollView(
            controller: scrollController,
            padding: EdgeInsets.all(isMobile ? 24 : 40),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildMainContent(context),
                      const SizedBox(height: 60),
                      _buildSidebar(context),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: _buildMainContent(context)),
                      const SizedBox(width: 60),
                      Expanded(flex: 2, child: _buildSidebar(context)),
                    ],
                  ),
          ),
        ),
      ],
    );

    if (isMobile) {
      return Material(
        color: AppColors.white,
        child: SafeArea(child: content),
      );
    }

    return Dialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: content,
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image Placeholder
        Container(
          height: 400,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.secondaryBackground,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Center(
            child: Icon(
              Icons.rocket_launch_outlined, 
              size: 80, 
              color: AppColors.accent.withValues(alpha: 0.2),
            ),
          ),
        ),
        const SizedBox(height: 60),
        Text(
          "PROJECT OVERVIEW",
          style: AppTextStyles.body(
            fontSize: 12, 
            fontWeight: FontWeight.bold, 
            color: AppColors.accent,
          ).copyWith(letterSpacing: 2.0),
        ),
        const SizedBox(height: 24),
        Text(project.description, style: AppTextStyles.body(fontSize: 17)),
        const SizedBox(height: 60),
        Text(
          "KEY FEATURES",
          style: AppTextStyles.body(
            fontSize: 12, 
            fontWeight: FontWeight.bold, 
            color: AppColors.accent,
          ).copyWith(letterSpacing: 2.0),
        ),
        const SizedBox(height: 32),
        ...project.features.map((feature) => _buildListItem(feature)),
        const SizedBox(height: 60),
        Text(
          "RESPONSIBILITIES",
          style: AppTextStyles.body(
            fontSize: 12, 
            fontWeight: FontWeight.bold, 
            color: AppColors.accent,
          ).copyWith(letterSpacing: 2.0),
        ),
        const SizedBox(height: 32),
        ...project.responsibilities.map((resp) => _buildListItem(resp)),
      ],
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "TECHNOLOGIES",
          style: AppTextStyles.body(
            fontSize: 12, 
            fontWeight: FontWeight.bold, 
            color: AppColors.accent,
          ).copyWith(letterSpacing: 2.0),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: project.technologies.map((tech) => _buildTechTag(tech)).toList(),
        ),
        const SizedBox(height: 60),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () async {
              if (project.liveUrl != null) {
                final uri = Uri.parse(project.liveUrl!);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
              foregroundColor: AppColors.white,
              padding: const EdgeInsets.symmetric(vertical: 28),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
            child: Text("VIEW LIVE PROJECT", style: AppTextStyles.button()),
          ),
        ),
        if (project.githubUrl != null) ...[
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () async {
                final uri = Uri.parse(project.githubUrl!);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                }
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryDark,
                side: const BorderSide(color: AppColors.primaryDark, width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 28),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
              child: Text("VIEW SOURCE CODE", style: AppTextStyles.button(color: AppColors.primaryDark)),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildListItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 10),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(text, style: AppTextStyles.body(fontSize: 15)),
          ),
        ],
      ),
    );
  }

  Widget _buildTechTag(String tech) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        tech.toUpperCase(),
        style: AppTextStyles.body(fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}

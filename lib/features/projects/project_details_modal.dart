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

    Widget body = Column(
      children: [
        // Header
        Padding(
          padding: EdgeInsets.all(isMobile ? 20 : 24),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.category.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.primaryNavy, 
                        fontWeight: FontWeight.w800,
                        fontSize: 10,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      project.title,
                      style: TextStyle(
                        fontSize: isMobile ? 20 : 24, 
                        fontWeight: FontWeight.bold, 
                        color: AppColors.textPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        // Scrollable Content
        Expanded(
          child: SingleChildScrollView(
            controller: scrollController,
            padding: EdgeInsets.all(isMobile ? 24 : 32),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildContent(context, true),
                      const SizedBox(height: 48),
                      _buildSidebar(context, true),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: _buildContent(context, false)),
                      const SizedBox(width: 60),
                      Expanded(flex: 2, child: _buildSidebar(context, false)),
                    ],
                  ),
          ),
        ),
      ],
    );

    if (isMobile) {
      return Material(
        color: Colors.white,
        child: SafeArea(child: body),
      );
    }

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: body,
      ),
    );
  }

  Widget _buildContent(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Visual Area
        Container(
          height: isMobile ? 200 : 300,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Center(
            child: Icon(
              Icons.rocket_launch_outlined, 
              size: isMobile ? 48 : 60, 
              color: AppColors.primaryNavy,
            ),
          ),
        ),
        const SizedBox(height: 40),
        const Text("Project Overview", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 16),
        Text(
          project.description, 
          style: AppTextStyles.body.copyWith(fontSize: isMobile ? 15 : 16),
        ),
        const SizedBox(height: 40),
        const Text("Key Features", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 24),
        ...project.features.map((feature) => _bulletItem(feature, isMobile)),
        const SizedBox(height: 40),
        const Text("Responsibilities", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 24),
        ...project.responsibilities.map((resp) => _bulletItem(resp, isMobile)),
      ],
    );
  }

  Widget _buildSidebar(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        const Text("Technologies Used", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: project.technologies.map((tech) => _techChip(tech)).toList(),
        ),
        const SizedBox(height: 40),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: project.liveUrl != null 
                ? () async {
                    final uri = Uri.parse(project.liveUrl!);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri);
                    }
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryNavy,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 20),
              elevation: 0,
              minimumSize: const Size(0, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text("View Project Live", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Widget _bulletItem(String text, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(color: AppColors.primaryNavy, shape: BoxShape.circle),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text, 
              style: AppTextStyles.body.copyWith(fontSize: isMobile ? 14 : 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _techChip(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.lightNavyBg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.primaryNavy.withValues(alpha: 0.1)),
      ),
      child: Text(
        name, 
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryNavy),
      ),
    );
  }
}

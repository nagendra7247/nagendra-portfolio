import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    final isFeatured = widget.project.title.contains("Delivery");

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => _showProjectDetails(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutQuart,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: _isHovered ? AppColors.accent : AppColors.border,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDark.withValues(alpha: _isHovered ? 0.08 : 0.02),
                blurRadius: _isHovered ? 40 : 20,
                offset: Offset(0, _isHovered ? 20 : 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Image with zoom effect
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                child: Stack(
                  children: [
                    AnimatedScale(
                      scale: _isHovered ? 1.05 : 1.0,
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutQuart,
                      child: Container(
                        height: 280,
                        width: double.infinity,
                        color: AppColors.secondaryBackground,
                        child: Center(
                          child: Icon(
                            isFeatured ? Icons.stars : Icons.rocket_launch_outlined,
                            size: 60,
                            color: AppColors.accent.withValues(alpha: 0.3),
                          ),
                        ),
                      ),
                    ),
                    // Overlay
                    if (isFeatured)
                      Positioned(
                        top: 20,
                        right: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: const BoxDecoration(
                            color: AppColors.primaryDark,
                          ),
                          child: Text(
                            "FEATURED WORK",
                            style: AppTextStyles.body(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ).copyWith(letterSpacing: 1.5),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.project.category.toUpperCase(),
                      style: AppTextStyles.body(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent,
                      ).copyWith(letterSpacing: 2.0),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.project.title,
                      style: AppTextStyles.heading(context, fontSize: 24),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.project.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body(fontSize: 15),
                    ),
                    const SizedBox(height: 32),
                    // Tags
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: widget.project.technologies.take(3).map((tech) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBackground,
                            borderRadius: BorderRadius.circular(2),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            tech,
                            style: AppTextStyles.body(fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 40),
                    // View Button with accent line
                    Row(
                      children: [
                        Text(
                          "VIEW PROJECT",
                          style: AppTextStyles.body(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ).copyWith(letterSpacing: 1.5),
                        ),
                        const SizedBox(width: 12),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: _isHovered ? 40 : 20,
                          height: 1.5,
                          color: AppColors.primaryDark,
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

  void _showProjectDetails(BuildContext context) {
    if (MediaQuery.of(context).size.width < 768) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: AppColors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => DraggableScrollableSheet(
          initialChildSize: 0.9,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) => ProjectDetailsModal(
            project: widget.project,
            scrollController: scrollController,
          ),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => ProjectDetailsModal(project: widget.project),
      );
    }
  }
}

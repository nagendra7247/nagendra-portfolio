import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';
import '../../models/project_model.dart';
import 'project_card.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  String _selectedFilter = "All";
  final List<String> _filters = [
    "All",
    "Logistics",
    "Web Integration",
    "Community",
    "AI",
    "Health"
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    List<Project> filteredProjects = PortfolioData.projects.where((project) {
      if (_selectedFilter == "All") return true;
      return project.category.toLowerCase().contains(_selectedFilter.toLowerCase()) ||
          project.technologies.any((tech) => tech.toLowerCase().contains(_selectedFilter.toLowerCase()));
    }).toList();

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
                title: "FEATURED PROJECTS",
                subtitle: "Real-world mobile & web applications delivered for production.",
              ),
              const SizedBox(height: 40),
              _buildFilters(),
              const SizedBox(height: 48),
              _buildProjectGrid(filteredProjects),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: _filters.map((filter) {
        final isSelected = _selectedFilter == filter;
        return InkWell(
          onTap: () => setState(() => _selectedFilter = filter),
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.accent : AppColors.surfaceDark,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? AppColors.accent : AppColors.border,
                width: 1,
              ),
            ),
            child: Text(
              filter.toUpperCase(),
              style: AppTextStyles.body(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.primaryBackground : AppColors.textSecondary,
              ).copyWith(letterSpacing: 1.0),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildProjectGrid(List<Project> projects) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final crossAxisCount = width > 900 ? 2 : 1;
        final spacing = width > 768 ? 24.0 : 16.0;
        final cardWidth = (width - (spacing * (crossAxisCount - 1))) / crossAxisCount;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          alignment: WrapAlignment.start,
          children: projects.map((project) {
            return SizedBox(
              width: cardWidth,
              child: ProjectCard(project: project),
            );
          }).toList(),
        );
      },
    );
  }
}

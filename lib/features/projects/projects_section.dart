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
  final List<String> _filters = ["All", "Flutter", "Logistics", "AI", "Firebase", "API"];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    List<Project> filteredProjects = PortfolioData.projects.where((project) {
      if (_selectedFilter == "All") return true;
      return project.category.contains(_selectedFilter) || 
             project.technologies.any((tech) => tech.contains(_selectedFilter));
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
          constraints: const BoxConstraints(maxWidth: 1300),
          child: Column(
            children: [
              const SectionTitle(
                title: "SELECTED WORK",
                subtitle: "A collection of digital products built with thoughtful precision.",
              ),
              const SizedBox(height: 48),
              _buildFilters(),
              const SizedBox(height: 56),
              _buildProjectGrid(filteredProjects),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: _filters.map((filter) {
        final isSelected = _selectedFilter == filter;
        return InkWell(
          onTap: () => setState(() => _selectedFilter = filter),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primaryDark : AppColors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: isSelected ? AppColors.primaryDark : AppColors.border,
                width: 1,
              ),
            ),
            child: Text(
              filter.toUpperCase(),
              style: AppTextStyles.body(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.white : AppColors.textSecondary,
              ).copyWith(letterSpacing: 1.2),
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
        final spacing = width > 768 ? 32.0 : 24.0;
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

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
    final isMobile = width < 768;

    List<Project> filteredProjects = PortfolioData.projects.where((project) {
      if (_selectedFilter == "All") return true;
      return project.category.contains(_selectedFilter) || 
             project.technologies.any((tech) => tech.contains(_selectedFilter));
    }).toList();

    // Sort to keep featured first if filter is All
    if (_selectedFilter == "All") {
      filteredProjects.sort((a, b) => a.title.contains("Delivery") ? -1 : 1);
    }

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 768 ? 80.0 : 20.0,
        vertical: width >= 768 ? 100 : 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1300),
          child: Column(
            children: [
              const SectionTitle(
                title: "Selected Projects",
                subtitle: "Real applications built with Flutter, APIs and modern development tools.",
              ),
              const SizedBox(height: 48),
              _buildFilters(isMobile),
              const SizedBox(height: 60),
              _buildProjectGrid(filteredProjects, isMobile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilters(bool isMobile) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: _filters.map((filter) {
        final isSelected = _selectedFilter == filter;
        return InkWell(
          onTap: () => setState(() => _selectedFilter = filter),
          borderRadius: BorderRadius.circular(8),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24, 
              vertical: isMobile ? 10 : 14,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primaryNavy : Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? AppColors.primaryNavy : AppColors.border,
                width: 1.5,
              ),
            ),
            child: Text(
              filter,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textSecondary,
                fontWeight: FontWeight.bold,
                fontSize: isMobile ? 13 : 14,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildProjectGrid(List<Project> projects, bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final crossAxisCount = width > 1100 ? 3 : (width > 700 ? 2 : 1);
        final spacing = isMobile ? 24.0 : 32.0;
        final cardWidth = (width - (spacing * (crossAxisCount - 1))) / crossAxisCount;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          alignment: WrapAlignment.center,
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

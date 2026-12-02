import 'package:flutter/material.dart';
import '../../widgets/navbar.dart';
import '../../widgets/footer.dart';
import '../../core/responsive/responsive_layout.dart';
import '../hero/hero_section.dart';
import '../hero/achievement_section.dart';
import '../skills/skills_section.dart';
import '../experience/experience_section.dart';
import '../projects/projects_section.dart';
import '../education/education_section.dart';
import '../contact/contact_section.dart';
import '../services/services_section.dart';
import '../../app/theme/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _achievementKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  final ValueNotifier<bool> _showBackToTop = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 500 && !_showBackToTop.value) {
        _showBackToTop.value = true;
      } else if (_scrollController.offset <= 500 && _showBackToTop.value) {
        _showBackToTop.value = false;
      }
    });
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      final box = context.findRenderObject() as RenderBox;
      final position = box.localToGlobal(Offset.zero).dy;
      final offset = _scrollController.offset + position - 76;

      _scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutQuart,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _showBackToTop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(76),
        child: Navbar(
          onNavTap: (index) {
            switch (index) {
              case 0: _scrollToSection(_heroKey); break;
              case 1: _scrollToSection(_achievementKey); break;
              case 2: _scrollToSection(_skillsKey); break;
              case 3: _scrollToSection(_projectsKey); break;
              case 4: _scrollToSection(_experienceKey); break;
              case 5: _scrollToSection(_contactKey); break;
            }
          },
        ),
      ),
      drawer: ResponsiveLayout.isMobile(context) || ResponsiveLayout.isTablet(context)
          ? MobileDrawer(
              onNavTap: (index) {
                switch (index) {
                  case 0: _scrollToSection(_heroKey); break;
                  case 1: _scrollToSection(_achievementKey); break;
                  case 2: _scrollToSection(_skillsKey); break;
                  case 3: _scrollToSection(_projectsKey); break;
                  case 4: _scrollToSection(_experienceKey); break;
                  case 5: _scrollToSection(_contactKey); break;
                }
              },
            )
          : null,
      floatingActionButton: ValueListenableBuilder<bool>(
        valueListenable: _showBackToTop,
        builder: (context, show, child) {
          return show
              ? FloatingActionButton(
                  onPressed: () => _scrollController.animateTo(0,
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutQuart),
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.primaryBackground,
                  child: const Icon(Icons.arrow_upward_rounded),
                )
              : const SizedBox.shrink();
        },
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            HeroSection(
              key: _heroKey,
              onViewWorkTap: () => _scrollToSection(_projectsKey),
              onContactTap: () => _scrollToSection(_contactKey),
            ),
            AchievementSection(key: _achievementKey),
            SkillsSection(key: _skillsKey),
            const ServicesSection(),
            ProjectsSection(key: _projectsKey),
            ExperienceSection(key: _experienceKey),
            const EducationSection(),
            ContactSection(key: _contactKey),
            Footer(
              onNavTap: (index) {
                switch (index) {
                  case 0: _scrollToSection(_heroKey); break;
                  case 1: _scrollToSection(_achievementKey); break;
                  case 2: _scrollToSection(_skillsKey); break;
                  case 3: _scrollToSection(_projectsKey); break;
                  case 4: _scrollToSection(_experienceKey); break;
                  case 5: _scrollToSection(_contactKey); break;
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

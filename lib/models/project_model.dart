class Project {
  final String title;
  final String category;
  final String description;
  final String role;
  final List<String> features;
  final List<String> responsibilities;
  final List<String> technologies;
  final String image;
  final String? githubUrl;
  final String? liveUrl;
  final String? playStoreUrl;
  final String? appStoreUrl;
  final bool isFeatured;
  final bool isDeployed;

  const Project({
    required this.title,
    required this.category,
    required this.description,
    required this.role,
    required this.features,
    required this.responsibilities,
    required this.technologies,
    required this.image,
    this.githubUrl,
    this.liveUrl,
    this.playStoreUrl,
    this.appStoreUrl,
    this.isFeatured = false,
    this.isDeployed = false,
  });
}


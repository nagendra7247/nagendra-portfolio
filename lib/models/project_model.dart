class Project {
  final String title;
  final String category;
  final String description;
  final List<String> features;
  final List<String> responsibilities;
  final List<String> technologies;
  final String image;
  final String? githubUrl;
  final String? liveUrl;

  const Project({
    required this.title,
    required this.category,
    required this.description,
    required this.features,
    required this.responsibilities,
    required this.technologies,
    required this.image,
    this.githubUrl,
    this.liveUrl,
  });
}

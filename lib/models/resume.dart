class Project {
  final String title;
  final String description;

  Project({required this.title, required this.description});

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      title: json['title'],
      description: json['description'],
    );
  }
}

class Resume {
  final String name;
  final String summary;
  final List<String> skills;
  final List<Project> projects;

  Resume({
    required this.name,
    required this.summary,
    required this.skills,
    required this.projects,
  });

  factory Resume.fromJson(Map<String, dynamic> json) {
    return Resume(
      name: json['name'],
      summary: json['summary'],
      skills: List<String>.from(json['skills']),
      projects:
          (json['projects'] as List).map((p) => Project.fromJson(p)).toList(),
    );
  }
}

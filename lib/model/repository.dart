class Repository {
  final String name;
  final String? description;
  final String? language;
  final int stars;
  final int forks;
  final String visibility;
  final String updatedAt;
  final String htmlUrl;

  Repository({
    required this.name,
    this.description,
    this.language,
    required this.stars,
    required this.forks,
    required this.visibility,
    required this.updatedAt,
    required this.htmlUrl,
  });

  factory Repository.fromJson(Map<String, dynamic> json) {
    return Repository(
      name: json['name'] ?? '',
      description: json['description'],
      language: json['language'],
      stars: json['stargazers_count'] ?? 0,
      forks: json['forks_count'] ?? 0,
      visibility: json['visibility'] ?? 'public',
      updatedAt: json['updated_at'] ?? '',
      htmlUrl: json['html_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'language': language,
      'stargazers_count': stars,
      'forks_count': forks,
      'visibility': visibility,
      'updated_at': updatedAt,
      'html_url': htmlUrl,
    };
  }
}

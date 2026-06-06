class GithubUser {
  final String login;
  final String avatarUrl;
  final String? name;
  final String? bio;
  final String? location;
  final int followers;
  final int following;
  final int publicRepos;
  final String createdAt;
  final String htmlUrl;

  GithubUser({
    required this.login,
    required this.avatarUrl,
    this.name,
    this.bio,
    this.location,
    required this.followers,
    required this.following,
    required this.publicRepos,
    required this.createdAt,
    required this.htmlUrl,
  });

  factory GithubUser.fromJson(Map<String, dynamic> json) {
    return GithubUser(
      login: json['login'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      name: json['name'],
      bio: json['bio'],
      location: json['location'],
      followers: json['followers'] ?? 0,
      following: json['following'] ?? 0,
      publicRepos: json['public_repos'] ?? 0,
      createdAt: json['created_at'] ?? '',
      htmlUrl: json['html_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'login': login,
      'avatar_url': avatarUrl,
      'name': name,
      'bio': bio,
      'location': location,
      'followers': followers,
      'following': following,
      'public_repos': publicRepos,
      'created_at': createdAt,
      'html_url': htmlUrl,
    };
  }
}

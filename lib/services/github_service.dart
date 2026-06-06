import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/github_user.dart';
import '../model/repository.dart';

class GithubService {
  static const String _baseUrl = 'https://api.github.com';

  /// Get User Detail
  Future<GithubUser> getUser(String username) async {
    final response = await http.get(Uri.parse('$_baseUrl/users/$username'));

    if (response.statusCode == 200) {
      return GithubUser.fromJson(jsonDecode(response.body));
    }

    throw Exception('User not found');
  }

  /// Get User Repositories
  Future<List<Repository>> getRepositories(String username) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/users/$username/repos?sort=updated'),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((repo) => Repository.fromJson(repo)).toList();
    }

    throw Exception('Failed to load repositories');
  }

  /// Get Followers
  Future<List<GithubUser>> getFollowers(String username) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/users/$username/followers'),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((user) => GithubUser.fromJson(user)).toList();
    }

    throw Exception('Failed to load followers');
  }

  /// Get Following
  Future<List<GithubUser>> getFollowing(String username) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/users/$username/following'),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((user) => GithubUser.fromJson(user)).toList();
    }

    throw Exception('Failed to load following');
  }
}

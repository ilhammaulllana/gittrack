import 'package:flutter/material.dart';

import '../model/github_user.dart';
import '../model/repository.dart';
import '../services/github_service.dart';

class GithubProvider extends ChangeNotifier {
  final GithubService _service = GithubService();

  GithubUser? _user;
  List<Repository> _repositories = [];
  List<GithubUser> _followers = [];
  List<GithubUser> _following = [];

  bool _isLoading = false;
  String? _errorMessage;

  GithubUser? get user => _user;

  List<Repository> get repositories => _repositories;

  List<GithubUser> get followers => _followers;

  List<GithubUser> get following => _following;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  Future<void> searchUser(String username) async {
    try {
      _setLoading(true);
      _clearError();

      _user = await _service.getUser(username);

      _repositories = await _service.getRepositories(username);

      _followers = await _service.getFollowers(username);

      _following = await _service.getFollowing(username);
    } catch (e) {
      _errorMessage = e.toString();
      _clearData();
    } finally {
      _setLoading(false);
    }
  }

  void clearSearch() {
    _clearData();
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  void _clearData() {
    _user = null;
    _repositories = [];
    _followers = [];
    _following = [];
  }
}

import 'package:flutter/material.dart';
import 'package:gittrack/provider/github_provider.dart' show GithubProvider;
import 'package:provider/provider.dart';

import 'user_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();

  Future<void> _searchUser() async {
    final username = _controller.text.trim();

    if (username.isEmpty) return;

    final provider = context.read<GithubProvider>();

    await provider.searchUser(username);

    if (!mounted) return;

    if (provider.user != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UserDetailPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GithubProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("GitScope"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _searchUser(),
              decoration: InputDecoration(
                hintText: "Search GitHub Username",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: provider.isLoading ? null : _searchUser,
              icon: const Icon(Icons.search),
              label: const Text("Search"),
            ),

            const SizedBox(height: 24),

            if (provider.isLoading) const CircularProgressIndicator(),

            if (provider.errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  provider.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

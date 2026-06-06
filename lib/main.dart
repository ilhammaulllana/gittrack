import 'package:flutter/material.dart';
import 'package:gittrack/page/home_page.dart';
import 'package:gittrack/provider/github_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => GithubProvider())],
      child: const GitScopeApp(),
    ),
  );
}

class GitScopeApp extends StatelessWidget {
  const GitScopeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GitScope',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
    );
  }
}

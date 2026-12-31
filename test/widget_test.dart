import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:resume/data/default_resume.dart';
import 'package:resume/main.dart';
import 'package:resume/services/github_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Resume App renders Vishal Bhardwaj profile and GitHub projects',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MyApp());
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('Vishal Bhardwaj'), findsOneWidget);
    expect(find.text('Flutter Developer'), findsWidgets);
    expect(find.text('Gaming Launcher'), findsOneWidget);
    expect(find.text('NexHaptic'), findsOneWidget);
    expect(defaultResumeData.projects.length, 25);
  });

  group('GitHubService', () {
    test('extractUsername parses GitHub URLs and usernames', () {
      expect(
        GitHubService.extractUsername('https://github.com/VISHALBHARDWAJ123'),
        'VISHALBHARDWAJ123',
      );
      expect(
        GitHubService.extractUsername('github.com/VISHALBHARDWAJ123/'),
        'VISHALBHARDWAJ123',
      );
      expect(
        GitHubService.extractUsername('VISHALBHARDWAJ123'),
        'VISHALBHARDWAJ123',
      );
      expect(GitHubService.extractUsername(''), isNull);
    });

    test('formatRepoName formats snake_case, kebab-case, and camelCase', () {
      expect(GitHubService.formatRepoName('gaming_launcher'), 'Gaming Launcher');
      expect(
        GitHubService.formatRepoName('how-to-keep-screen-on'),
        'How To Keep Screen On',
      );
      expect(GitHubService.formatRepoName('MI_Weather_Card'), 'MI Weather Card');
    });

    test('fetchUserProjects filters forks and profile README repo', () async {
      final mockClient = MockClient((request) async {
        return http.Response(
          json.encode([
            {
              'name': 'gaming_launcher',
              'html_url': 'https://github.com/VISHALBHARDWAJ123/gaming_launcher',
              'description': 'Flutter gaming launcher',
              'language': 'Dart',
              'fork': false,
              'topics': ['flutter', 'games'],
            },
            {
              'name': 'VISHALBHARDWAJ123',
              'html_url':
                  'https://github.com/VISHALBHARDWAJ123/VISHALBHARDWAJ123',
              'description': 'Config files for my GitHub profile.',
              'language': null,
              'fork': false,
              'topics': [],
            },
            {
              'name': 'forked_repo',
              'html_url': 'https://github.com/VISHALBHARDWAJ123/forked_repo',
              'description': 'A fork',
              'language': 'Dart',
              'fork': true,
              'topics': [],
            },
          ]),
          200,
        );
      });

      final projects = await GitHubService.fetchUserProjects(
        'https://github.com/VISHALBHARDWAJ123',
        client: mockClient,
      );

      expect(projects.length, 1);
      expect(projects.first.title, 'Gaming Launcher');
      expect(projects.first.description, 'Flutter gaming launcher');
      expect(
        projects.first.link,
        'https://github.com/VISHALBHARDWAJ123/gaming_launcher',
      );
      expect(projects.first.technologies, containsAll(['Flutter', 'Dart', 'Games']));
    });
  });
}

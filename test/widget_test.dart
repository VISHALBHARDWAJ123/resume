import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resume/data/default_resume.dart';
import 'package:resume/main.dart';
import 'package:resume/models/resume_data.dart';
import 'package:resume/services/github_service.dart';
import 'package:resume/theme/resume_theme.dart';
import 'package:resume/widgets/premium_widgets.dart';
import 'package:resume/widgets/resume_templates.dart';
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

  group('StaggeredMasonryGrid', () {
    testWidgets('distributes items across multiple columns',
        (WidgetTester tester) async {
      final items = ['Item A', 'Item B', 'Item C', 'Item D', 'Item E'];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StaggeredMasonryGrid<String>(
              items: items,
              crossAxisCount: 3,
              itemBuilder: (context, item, index) => Text(item),
            ),
          ),
        ),
      );

      final rowFinder = find.descendant(
        of: find.byType(StaggeredMasonryGrid<String>),
        matching: find.byType(Row),
      );
      expect(rowFinder, findsOneWidget);

      final expandedFinder = find.descendant(
        of: rowFinder,
        matching: find.byType(Expanded),
      );
      expect(expandedFinder, findsNWidgets(3));

      for (final item in items) {
        expect(find.text(item), findsOneWidget);
      }
    });

    testWidgets('renders a single column when crossAxisCount is 1',
        (WidgetTester tester) async {
      final items = ['Item 1', 'Item 2', 'Item 3'];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StaggeredMasonryGrid<String>(
              items: items,
              crossAxisCount: 1,
              itemBuilder: (context, item, index) => Text(item),
            ),
          ),
        ),
      );

      final rowFinder = find.descendant(
        of: find.byType(StaggeredMasonryGrid<String>),
        matching: find.byType(Row),
      );
      expect(rowFinder, findsNothing);

      final columnFinder = find.descendant(
        of: find.byType(StaggeredMasonryGrid<String>),
        matching: find.byType(Column),
      );
      expect(columnFinder, findsOneWidget);

      for (final item in items) {
        expect(find.text(item), findsOneWidget);
      }
    });
  });

  group('Resume templates staggered projects layout', () {
    final testData = defaultResumeData.copyWith(
      personalInfo: defaultResumeData.personalInfo.copyWith(imageUrl: ''),
    );
    final theme = ResumeTheme(isDark: false);

    Future<void> pumpTemplate(
      WidgetTester tester,
      Widget layout,
    ) async {
      tester.view.physicalSize = const Size(1400, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(child: layout),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(seconds: 2));
    }

    testWidgets('ModernLayout renders staggered project grid cleanly',
        (WidgetTester tester) async {
      await pumpTemplate(
        tester,
        ModernLayout(data: testData, theme: theme, isDesktop: true),
      );

      expect(find.byType(StaggeredMasonryGrid<Project>), findsOneWidget);
      final grid = tester.widget<StaggeredMasonryGrid<Project>>(
        find.byType(StaggeredMasonryGrid<Project>),
      );
      expect(grid.crossAxisCount, 3);
      expect(tester.takeException(), isNull);
    });

    testWidgets('ProfessionalLayout renders staggered project grid cleanly',
        (WidgetTester tester) async {
      await pumpTemplate(
        tester,
        ProfessionalLayout(data: testData, theme: theme, isDesktop: true),
      );

      expect(find.byType(StaggeredMasonryGrid<Project>), findsOneWidget);
      final grid = tester.widget<StaggeredMasonryGrid<Project>>(
        find.byType(StaggeredMasonryGrid<Project>),
      );
      expect(grid.crossAxisCount, 3);
      expect(tester.takeException(), isNull);
    });

    testWidgets('CreativeLayout renders staggered project grid cleanly',
        (WidgetTester tester) async {
      await pumpTemplate(
        tester,
        CreativeLayout(data: testData, theme: theme, isDesktop: true),
      );

      expect(find.byType(StaggeredMasonryGrid<Project>), findsOneWidget);
      final grid = tester.widget<StaggeredMasonryGrid<Project>>(
        find.byType(StaggeredMasonryGrid<Project>),
      );
      expect(grid.crossAxisCount, 2);
      expect(tester.takeException(), isNull);
    });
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

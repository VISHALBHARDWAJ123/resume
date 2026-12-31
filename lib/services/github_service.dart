import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/resume_data.dart';

class GitHubService {
  static String? extractUsername(String githubUrlOrUsername) {
    final trimmed = githubUrlOrUsername.trim();
    if (trimmed.isEmpty) return null;

    if (!trimmed.contains('/') && !trimmed.contains('.')) {
      return trimmed;
    }

    final normalized =
        trimmed.startsWith('http://') || trimmed.startsWith('https://')
            ? trimmed
            : 'https://$trimmed';
    final uri = Uri.tryParse(normalized);
    if (uri == null || uri.pathSegments.isEmpty) return null;

    final firstSegment = uri.pathSegments.first.trim();
    return firstSegment.isEmpty ? null : firstSegment;
  }

  static Future<List<Project>> fetchUserProjects(
    String githubUrlOrUsername, {
    List<Project> fallbackProjects = const [],
    http.Client? client,
  }) async {
    final username = extractUsername(githubUrlOrUsername);
    if (username == null) return fallbackProjects;

    final httpClient = client ?? http.Client();
    final shouldCloseClient = client == null;

    try {
      final uri = Uri.https(
        'api.github.com',
        '/users/$username/repos',
        {
          'per_page': '100',
          'sort': 'updated',
        },
      );

      final response = await httpClient.get(
        uri,
        headers: const {
          'Accept': 'application/vnd.github+json',
        },
      );

      if (response.statusCode != 200) {
        return fallbackProjects;
      }

      final decoded = json.decode(response.body);
      if (decoded is! List) return fallbackProjects;

      final existingByUrl = <String, Project>{
        for (final project in fallbackProjects)
          if (project.link.isNotEmpty) project.link.toLowerCase(): project,
      };

      final projects = <Project>[];
      for (final item in decoded) {
        if (item is! Map<String, dynamic>) continue;
        final isFork = item['fork'] == true;
        final rawName = (item['name'] as String? ?? '').trim();
        if (isFork || rawName.isEmpty) continue;
        if (rawName.toLowerCase() == username.toLowerCase()) continue;

        final htmlUrl = (item['html_url'] as String? ?? '').trim();
        final existing = existingByUrl[htmlUrl.toLowerCase()];

        final rawDescription = (item['description'] as String? ?? '').trim();
        final language = (item['language'] as String? ?? '').trim();
        final topics = (item['topics'] as List<dynamic>? ?? const [])
            .map((t) => t.toString().trim())
            .where((t) => t.isNotEmpty)
            .toList();

        final description = rawDescription.isNotEmpty
            ? rawDescription
            : (existing != null && existing.description.isNotEmpty
                ? existing.description
                : _buildFallbackDescription(rawName, language));

        final technologies = _buildTechnologies(
          rawName: rawName,
          language: language,
          topics: topics,
          existing: existing,
        );

        projects.add(
          Project(
            title: existing?.title ?? formatRepoName(rawName),
            description: description,
            technologies: technologies,
            link: htmlUrl,
          ),
        );
      }

      return projects.isEmpty ? fallbackProjects : projects;
    } catch (_) {
      return fallbackProjects;
    } finally {
      if (shouldCloseClient) {
        httpClient.close();
      }
    }
  }

  static String formatRepoName(String repoName) {
    final cleaned = repoName
        .replaceAll('_', ' ')
        .replaceAll('-', ' ')
        .replaceAllMapped(
          RegExp(r'([a-z])([A-Z])'),
          (m) => '${m.group(1)} ${m.group(2)}',
        )
        .trim();

    if (cleaned.isEmpty) return repoName;

    return cleaned.split(RegExp(r'\s+')).map((word) {
      if (word.isEmpty) return word;
      if (word.toUpperCase() == word && word.length <= 3) {
        return word;
      }
      return '${word[0].toUpperCase()}${word.substring(1)}';
    }).join(' ');
  }

  static String _buildFallbackDescription(String repoName, String language) {
    final title = formatRepoName(repoName);
    if (language.isNotEmpty) {
      return '$title — open-source $language project hosted on GitHub.';
    }
    return '$title — open-source project hosted on GitHub.';
  }

  static List<String> _buildTechnologies({
    required String rawName,
    required String language,
    required List<String> topics,
    Project? existing,
  }) {
    if (existing != null && existing.technologies.isNotEmpty && topics.isEmpty) {
      return existing.technologies;
    }

    final tags = <String>[];
    void addTag(String tag) {
      if (tag.isEmpty) return;
      final exists = tags.any((t) => t.toLowerCase() == tag.toLowerCase());
      if (!exists) tags.add(tag);
    }

    final lowerName = rawName.toLowerCase();
    if (language.toLowerCase() == 'dart' || lowerName.contains('flutter')) {
      addTag('Flutter');
    }
    if (language.isNotEmpty) {
      addTag(language);
    }
    for (final topic in topics) {
      addTag(formatRepoName(topic));
    }
    if (tags.isEmpty) {
      addTag('GitHub');
    }
    return tags;
  }
}

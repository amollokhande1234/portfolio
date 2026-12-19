// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/site_theme.dart';
import '../../data/site_data.dart';
import '../../shared/app_link.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Projects', style: type.displayMedium),
        const SizedBox(height: Space.lg),
        for (int i = 0; i < projects.length; i++) ...[
          ProjectBlock(project: projects[i]),
          if (i < projects.length - 1) ...[
            const SizedBox(height: Space.lg),
            const Divider(),
            const SizedBox(height: Space.lg),
          ],
        ],
      ],
    );
  }
}

class ProjectBlock extends StatelessWidget {
  final Project project;
  const ProjectBlock({super.key, required this.project});
  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    final outline = Theme.of(context).colorScheme.outline;
    final isPackage = project.type != ProjectType.app;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(project.title, style: type.headlineMedium),
        const SizedBox(height: Space.xs),
        Text(
          project.type.name[0].toUpperCase() + project.type.name.substring(1),
          style: type.bodyMedium,
        ),
        const SizedBox(height: Space.xs),
        Wrap(
          spacing: Space.xs,
          runSpacing: Space.xs,
          children: [
            for (final tag in project.tags)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Space.xs,
                  vertical: 2,
                ),
                decoration: BoxDecoration(border: Border.all(color: outline)),
                child: Text(tag, style: type.bodyMedium),
              ),
          ],
        ),
        const SizedBox(height: Space.sm),
        for (final line in [
          ('Solves:', project.solves),
          ('Built:', project.built),
          ('Result:', project.result),
        ])
          Text.rich(
            TextSpan(
              style: type.bodyLarge,
              children: [
                TextSpan(
                  text: '${line.$1} ',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: line.$2),
              ],
            ),
          ),
        const SizedBox(height: Space.sm),
        Wrap(
          spacing: Space.md,
          runSpacing: Space.xs,
          children: [
            if (project.liveUrl != null)
              AppLink('Live', url: project.liveUrl, style: type.labelLarge),
            // AppLink(
            //   'Architecture',
            //   route: '/projects/${project.architectureSlug}/architecture',
            //   style: type.labelLarge,
            // ),
            if (project.repoUrl != null)
              AppLink('GitHub', url: project.repoUrl, style: type.labelLarge),
            if (isPackage && project.pubUrl != null)
              AppLink('pub.dev', url: project.pubUrl, style: type.labelLarge),
          ],
        ),
      ],
    );
  }
}

class ProjectPage extends StatelessWidget {
  final String slug;
  const ProjectPage({super.key, required this.slug});
  @override
  Widget build(BuildContext context) {
    final matches = projects.where((project) => project.slug == slug);
    if (matches.isEmpty) return const Text('Project not found.');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppLink('All projects', route: '/projects'),
        const SizedBox(height: Space.lg),
        ProjectBlock(project: matches.first),
      ],
    );
  }
}

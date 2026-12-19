// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/site_theme.dart';
import '../../data/site_data.dart';
import '../../shared/app_link.dart';

class ArchitecturePage extends StatelessWidget {
  final String slug;
  const ArchitecturePage({super.key, required this.slug});

  @override
  Widget build(BuildContext context) {
    final matches = projects.where((p) => p.architectureSlug == slug);
    if (matches.isEmpty) return const Text('Project not found.');
    final project = matches.first;
    final architecture = project.architecture;
    final type = Theme.of(context).textTheme;
    final outline = Theme.of(context).colorScheme.outline;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppLink('Back to projects', route: '/projects'),
        const SizedBox(height: Space.lg),
        Text('${project.title} architecture', style: type.displayMedium),
        const SizedBox(height: Space.md),
        const Divider(),
        const SizedBox(height: Space.md),
        Text(architecture.overview, style: type.bodyLarge),
        const SizedBox(height: Space.lg),
        for (int i = 0; i < architecture.layers.length; i++) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(Space.md),
            decoration: BoxDecoration(border: Border.all(color: outline)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(architecture.layers[i].title, style: type.headlineSmall),
                const SizedBox(height: Space.xs),
                Text(
                  architecture.layers[i].components.join(' · '),
                  style: type.bodyMedium,
                ),
                const SizedBox(height: Space.xs),
                Text(
                  architecture.layers[i].responsibility,
                  style: type.bodyLarge,
                ),
              ],
            ),
          ),
          if (i < architecture.layers.length - 1)
            Center(child: Text('↓', style: type.bodyLarge)),
        ],
        const SizedBox(height: Space.lg),
        Text('Key decisions', style: type.headlineMedium),
        const SizedBox(height: Space.md),
        for (final decision in architecture.decisions) ...[
          Text.rich(
            TextSpan(
              style: type.bodyLarge,
              children: [
                TextSpan(
                  text: '${decision.lead} ',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: decision.description),
              ],
            ),
          ),
          const SizedBox(height: Space.md),
        ],
      ],
    );
  }
}

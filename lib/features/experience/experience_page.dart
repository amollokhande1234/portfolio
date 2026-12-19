// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/site_theme.dart';
import '../../data/site_data.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key});

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Experience', style: type.displayMedium),
        const SizedBox(height: Space.md),
        const Divider(),
        const SizedBox(height: Space.md),
        Text(
          'I build and ship Flutter apps, custom plugins and bridges to native code. My work spans mobile apps, Windows desktop, IoT and VR, with REST APIs, native bridges and store releases.',
          style: type.bodyLarge,
        ),
        const SizedBox(height: Space.lg),
        for (int i = 0; i < experience.length; i++) ...[
          ExperienceBlock(job: experience[i]),
          if (i < experience.length - 1) ...[
            const SizedBox(height: Space.lg),
            const Divider(),
            const SizedBox(height: Space.lg),
          ],
        ],
      ],
    );
  }
}

class ExperienceBlock extends StatelessWidget {
  final Experience job;
  const ExperienceBlock({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${job.company} · ${job.role}', style: type.labelLarge),
        Text(job.dateRange, style: type.bodyMedium),
        const SizedBox(height: Space.sm),
        Text(
          job.mainPoint,
          style: type.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: Space.sm),
        Text(job.description, style: type.bodyLarge),
        const SizedBox(height: Space.sm),
        for (final point in job.highlights)
          Text('– $point', style: type.bodyLarge),
        for (final project in job.projects) ...[
          const SizedBox(height: Space.sm),
          Text(
            project.title,
            style: type.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(project.platforms, style: type.bodyMedium),
          Text(project.description, style: type.bodyLarge),
        ],
        const SizedBox(height: Space.sm),
        Text(job.tech, style: type.bodyMedium),
      ],
    );
  }
}

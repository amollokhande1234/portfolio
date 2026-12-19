// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/site_theme.dart';
import '../../data/site_data.dart';
import '../../shared/app_link.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    Widget paragraph(String value) => Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: Text(value, style: type.bodyLarge),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About', style: type.displayMedium),
        const SizedBox(height: Space.md),
        const Divider(),
        const SizedBox(height: Space.md),
        paragraph(
          "I'm a Flutter developer with 2+ years of experience building and shipping cross-platform apps for Android, iOS and Windows to the Play Store and App Store, used by 20,000+ users. I'm strong in Flutter, Dart, Kotlin and Java, and I work with MVVM, the Repository Pattern and Clean Architecture, with reactive state through Bloc and Cubit. I care about code quality, app performance profiling and clean REST API integration, and I work closely with cross-functional teams to deliver features on schedule.",
        ),
        LinkedParagraph([
          const TextSpan(
            text: 'Contact: ',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          if (SiteLinks.email != null)
            AppLink(SiteLinks.email!, url: 'mailto:${SiteLinks.email}')
          else
            const TextSpan(text: 'lokhandeamol70289@gmail.com'),
        ]),
        const SizedBox(height: Space.lg),
        Text('About my work', style: type.headlineMedium),
        const SizedBox(height: Space.md),
        paragraph(
          "I do my best work in startups, where one person owns a feature end to end. I take ownership from the API and database to the Flutter UI, native integration and store release. I don't wait to be told what is next: I spot the gap, build the missing piece and ship it.",
        ),
        paragraph(
          'An urgent project needed an NFC reader, but Flutter had no Windows support for it. I connected the native reader to Flutter through a custom package and delivered it before the deadline.',
        ),
        paragraph(
          'On the Ultramind exe project, I took the initiative to build a Flutter plugin that launches executables attached or detached, handles programs with multiple subprocesses, and assigns a specific window to each executable. It was reused on five projects, cutting development time and helping later projects finish ahead of deadline.',
        ),
        paragraph(
          'I like building reusable tools that remove repeated work for the whole team, not just for one project.',
        ),
        const SizedBox(height: Space.sm),
        Text('About my background', style: type.headlineMedium),
        const SizedBox(height: Space.md),
        Text.rich(
          TextSpan(
            style: type.bodyLarge,
            children: const [
              TextSpan(
                text: 'Bachelor of Engineering, Computer Science & Engineering',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              TextSpan(
                text:
                    ', Savitribai Phule Pune University (SPPU). CGPA 8.33 / 10. 2022 – Jun 2025.',
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.md),
        Text.rich(
          TextSpan(
            style: type.bodyLarge,
            children: const [
              TextSpan(
                text: 'Diploma in Computer Technology',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              TextSpan(
                text:
                    ', Maharashtra State Board of Technical Education (MSBTE). 82%. 2019 - 2022.',
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.md),
        Text('Experience', style: type.headlineSmall),
        const SizedBox(height: Space.md),
        for (final job in experience) ...[
          Text(
            '${job.company} · ${job.role} · ${job.dateRange}',
            style: type.bodyMedium,
          ),
          Text(
            job.mainPoint,
            style: type.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
        const AppLink('See full experience', route: '/experience'),
        const SizedBox(height: Space.md),
        Text('Skills', style: type.headlineSmall),
        const SizedBox(height: Space.sm),
        for (final skill in skills) ...[
          Text.rich(
            TextSpan(
              style: type.bodyLarge,
              children: [
                TextSpan(
                  text: '${skill.group}: ',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: skill.items.join(', ')),
              ],
            ),
          ),
          const SizedBox(height: Space.sm),
        ],
      ],
    );
  }
}

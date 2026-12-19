// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme/site_theme.dart';
import '../core/theme/theme_cubit.dart';
import '../data/site_data.dart';
import 'app_link.dart';
import 'animated_role_label.dart';

class SiteFrame extends StatelessWidget {
  final String path;
  final Widget child;
  const SiteFrame({super.key, required this.path, required this.child});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: SelectionArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final padding = width < 600
                ? Space.md
                : width < 800
                ? Space.lg
                : 0.0;
            return SingleChildScrollView(
              key: ValueKey(path),
              padding: EdgeInsets.fromLTRB(
                padding,
                Space.lg,
                padding,
                Space.xl,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SiteHeader(path: path),
                      const SizedBox(height: Space.xl),
                      child,
                      const SizedBox(height: Space.xl),
                      const Divider(),
                      const SizedBox(height: Space.sm),
                      const SiteFooter(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
}

class SiteHeader extends StatelessWidget {
  final String path;
  const SiteHeader({super.key, required this.path});
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge!;
    final nav = Wrap(
      spacing: Space.xs,
      runSpacing: Space.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final item in const [
          ('/projects', 'Projects'),
          ('/experience', 'Experience'),
          ('/about', 'About'),
          ('/say-hi', 'Say hi'),
        ]) ...[
          if (item.$1 != '/projects') const Text('|'),
          AppLink(
            item.$2,
            route: item.$1,
            style: style,
            active: path == item.$1 || path.startsWith('${item.$1}/'),
          ),
        ],
      ],
    );
    final brand = AppLink(
      'Software Developer',
      route: '/',
      style: style.copyWith(fontWeight: FontWeight.w600),
      child: const AnimatedRoleLabel(),
    );
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: Space.md,
      runSpacing: Space.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [brand, nav],
    );
  }
}

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium!;
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) => Wrap(
        spacing: Space.sm,
        runSpacing: Space.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          AppLink('GitHub', url: SiteLinks.github, style: style),
          if (SiteLinks.linkedIn != null)
            AppLink('LinkedIn', url: SiteLinks.linkedIn, style: style),
          if (SiteLinks.email != null)
            AppLink('Email', url: 'mailto:${SiteLinks.email}', style: style),
          Wrap(
            spacing: Space.xs,
            children: [
              for (final option in const [
                ThemeMode.light,
                ThemeMode.dark,
                ThemeMode.system,
              ]) ...[
                if (option != ThemeMode.light) const Text('/'),
                AppLink(
                  option.name[0].toUpperCase() + option.name.substring(1),
                  style: style,
                  active: mode == option,
                  onTap: () => context.read<ThemeCubit>().change(option),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

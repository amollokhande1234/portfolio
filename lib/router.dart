// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/theme/site_theme.dart';
import 'features/about/about_page.dart';
import 'features/contact/contact_page.dart';
import 'features/home/home_page.dart';
import 'features/projects/projects_page.dart';
import 'features/experience/experience_page.dart';
import 'features/projects/architecture_page.dart';
import 'shared/app_link.dart';
import 'shared/site_frame.dart';

GoRouter createRouter() {
  Page<void> page(GoRouterState state, Widget child) =>
      CustomTransitionPage<void>(
        key: state.pageKey,
        child: SiteFrame(
          path: state.uri.path,
          child: PageEntrance(child: child),
        ),
        transitionDuration: const Duration(milliseconds: 220),
        reverseTransitionDuration: const Duration(milliseconds: 160),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          if (MediaQuery.disableAnimationsOf(context)) return child;
          return FadeTransition(opacity: animation, child: child);
        },
      );

  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (_, state) => page(state, const HomePage()),
      ),
      GoRoute(
        path: '/about',
        pageBuilder: (_, state) => page(state, const AboutPage()),
      ),
      GoRoute(
        path: '/projects',
        pageBuilder: (_, state) => page(state, const ProjectsPage()),
        routes: [
          GoRoute(
            path: ':slug',
            pageBuilder: (_, state) =>
                page(state, ProjectPage(slug: state.pathParameters['slug']!)),
            routes: [
              GoRoute(
                path: 'architecture',
                pageBuilder: (_, state) => page(
                  state,
                  ArchitecturePage(slug: state.pathParameters['slug']!),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/experience',
        pageBuilder: (_, state) => page(state, const ExperiencePage()),
      ),
      GoRoute(path: '/writing', redirect: (_, _) => '/experience'),
      GoRoute(path: '/writing/:slug', redirect: (_, _) => '/experience'),
      GoRoute(
        path: '/say-hi',
        pageBuilder: (_, state) => page(state, const ContactPage()),
      ),
    ],
    errorBuilder: (context, state) =>
        SiteFrame(path: state.uri.path, child: const NotFoundPage()),
  );
}

class PageEntrance extends StatelessWidget {
  final Widget child;
  const PageEntrance({super.key, required this.child});
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 260),
    curve: Curves.easeOutCubic,
    child: child,
    builder: (context, value, child) => Transform.translate(
      offset: Offset(0, (1 - value) * 6),
      child: Opacity(opacity: value, child: child),
    ),
  );
}

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Page not found', style: Theme.of(context).textTheme.displayMedium),
      const SizedBox(height: Space.md),
      const AppLink('Return home', route: '/'),
    ],
  );
}

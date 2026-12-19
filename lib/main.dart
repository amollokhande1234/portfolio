import 'package:flutter/foundation.dart';
// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme/site_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) usePathUrlStrategy();
  final preferences = await SharedPreferences.getInstance();
  runApp(PortfolioApp(preferences: preferences));
}

class PortfolioApp extends StatefulWidget {
  final SharedPreferences? preferences;
  const PortfolioApp({super.key, this.preferences});
  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late final GoRouter router = createRouter();
  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => ThemeCubit(preferences: widget.preferences),
    child: BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) => MaterialApp.router(
        title: 'Software Developer',
        debugShowCheckedModeBanner: false,
        theme: SiteTheme.light(),
        darkTheme: SiteTheme.dark(),
        themeMode: mode,
        routerConfig: router,
      ),
    ),
  );
}

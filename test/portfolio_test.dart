import 'package:developer_portfolio/main.dart';
import 'package:developer_portfolio/shared/animated_role_label.dart';
import 'package:developer_portfolio/shared/app_link.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> tapLink(WidgetTester tester, String label) async {
  final link = find
      .byWidgetPredicate((w) => w is AppLink && w.label == label)
      .first;
  await tester.ensureVisible(link);
  await tester.tap(link);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('updated content and nullable project links', (tester) async {
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();
    expect(find.textContaining('Amol'), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
    await tapLink(tester, 'Experience');
    final first = find.text(
      'Delivered production apps across mobile, Windows, IoT and VR, end to end.',
    );
    final second = find.text(
      'Built reusable Flutter UI and core modules for three apps.',
    );
    expect(first, findsOneWidget);
    expect(second, findsOneWidget);
    expect(tester.getTopLeft(first).dy, lessThan(tester.getTopLeft(second).dy));
    expect(tester.widget<Text>(first).style?.fontWeight, FontWeight.w700);
    expect(tester.widget<Text>(second).style?.fontWeight, FontWeight.w700);
    await tapLink(tester, 'About');
    for (final group in [
      'Mobile Development:',
      'Design Patterns and Architecture:',
      'Reactive Programming and State Management:',
      'Backend and APIs:',
      'Native Integration:',
      'Databases:',
      'Tools and Version Control:',
      'Languages:',
    ]) {
      expect(find.textContaining(group), findsOneWidget);
    }
    expect(find.textContaining('Bachelor of Engineering'), findsOneWidget);
    expect(
      find.textContaining('Diploma in Computer Technology'),
      findsOneWidget,
    );
    await tapLink(tester, 'Projects');
    expect(find.textContaining('Solves:'), findsNWidgets(3));
    expect(find.textContaining('Built:'), findsNWidgets(3));
    expect(find.textContaining('Result:'), findsNWidgets(3));
    final actions = find.byWidgetPredicate(
      (w) => w is AppLink && ['Live', 'GitHub', 'pub.dev'].contains(w.label),
    );
    for (final link in tester.widgetList<AppLink>(actions)) {
      expect(link.url, isNotNull);
    }
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('navigation, experience and architecture', (tester) async {
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();
    expect(find.textContaining('Amol'), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
    await tapLink(tester, 'Experience');
    expect(
      find.text('Delivered production apps across mobile, Windows, IoT and VR, end to end.'),
      findsOneWidget,
    );
    expect(find.textContaining('Amol'), findsNothing);
    await tapLink(tester, 'About');
    await tapLink(tester, 'See full experience');
    expect(find.text('Experience'), findsWidgets);
    await tapLink(tester, 'Projects');
    await tapLink(tester, 'Architecture');
    expect(find.text('Key decisions'), findsOneWidget);
    await tapLink(tester, 'Back to projects');
    await tapLink(tester, 'Say hi');
    expect(find.byType(Icon), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('role label cycles and respects reduced motion', (tester) async {
    Widget label(bool reduced) => MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: reduced),
        child: const Scaffold(body: AnimatedRoleLabel()),
      ),
    );
    await tester.pumpWidget(label(false));
    expect(find.text('Software Developer'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('Backend'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1650));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('Flutter'), findsOneWidget);
    await tester.pumpWidget(label(true));
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('Software Developer'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final width in [360.0, 768.0, 1440.0]) {
    for (final brightness in [Brightness.light, Brightness.dark]) {
      testWidgets('layout at $width in ${brightness.name}', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 900);
        tester.platformDispatcher.platformBrightnessTestValue = brightness;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
          tester.platformDispatcher.clearPlatformBrightnessTestValue();
        });
        await tester.pumpWidget(const PortfolioApp());
        await tester.pumpAndSettle();
        for (final label in [
          'Projects',
          'Architecture',
          'Back to projects',
          'Experience',
          'About',
          'Say hi',
        ]) {
          await tapLink(tester, label);
          expect(tester.takeException(), isNull);
        }
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }
}

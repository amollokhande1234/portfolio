// // Flutter's bundled Material library is used to avoid an extra dependency.
// // ignore: deprecated_member_use
// import 'package:flutter/material.dart';

// import '../../core/theme/site_theme.dart';
// import '../../shared/app_link.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final type = Theme.of(context).textTheme;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text.rich(
//           TextSpan(
//             style: type.displayLarge,
//             children: const [
//               TextSpan(text: "Hi, I'm "),
//               TextSpan(
//                 text: 'Amol',
//                 style: TextStyle(fontWeight: FontWeight.w700),
//               ),
//             ],
//           ),
//         ),

//         const SizedBox(height: Space.lg),
//         Text(
//           "I'm a Flutter developer working at the intersection of cross-platform apps and native platform code. I help startups take products from idea to store release.",
//           style: type.headlineLarge,
//         ),
//         const SizedBox(height: Space.lg),
//         const LinkedParagraph([
//           'You might know my work from ',
//           AppLink('Thermoverse', route: '/projects/thermoverse'),
//           ', a Windows launcher and download manager serving 20,000 users, the ',
//           AppLink('NFC reader package', route: '/projects/windows-nfc'),
//           ' I built for Flutter on Windows, or the ',
//           AppLink('native exe host plugin', route: '/projects/native-exe-host'),
//           ' that was reused across five projects.',
//         ]),
//         const SizedBox(height: Space.md),
//         const LinkedParagraph([
//           "I take ownership of the whole path, from REST API to Flutter UI to native integration to store release, and I fix the gaps nobody asked me to look at. You can see where I've worked and what I shipped along the way in my ",
//           AppLink('experience', route: '/experience'),
//           '.',
//         ]),
//         const SizedBox(height: Space.md),
//         const LinkedParagraph([
//           "I'm open to remote Flutter roles and contract work with startups and teams that need someone who owns the outcome. Have an app that needs to ship, or a platform gap Flutter doesn't cover? ",
//           AppLink('Get in touch', route: '/say-hi'),
//           '.',
//         ]),
//       ],
//     );
//   }
// }

// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/site_theme.dart';
import '../../shared/app_link.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            style: type.displayLarge,
            children: const [
              TextSpan(text: "Hi, I'm "),
              TextSpan(
                text: 'Amol',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),

        const SizedBox(height: Space.lg),
        Text(
          "I'm a Software developer who owns the product, from REST API to store release.",
          style: type.headlineLarge,
        ),
        const SizedBox(height: Space.lg),
        const LinkedParagraph([
          "I've shipped apps to the Play Store and App Store that are used by 20,000+ people, across Android, iOS and Windows. I work in Flutter, Node.js and native platform code, so features don't stall at the line between frontend, backend and platform. See the ",
          AppLink('projects', route: '/projects'),
          ' I built.',
        ]),
        const SizedBox(height: Space.md),
        const LinkedParagraph([
          "I take a feature from requirements to release: design the API, build the Flutter UI on a clean architecture, connect native code when Flutter runs out, and ship. I don't wait to be told what's next. I find the gap, build the missing piece and ship it. Here is ",
          AppLink('''where I've done that''', route: '/experience'),
          '.',
        ]),
        const SizedBox(height: Space.md),
        const LinkedParagraph([
          "I'm open to remote Software roles and contract work with startups and growing product teams. Have an app to ship, or a platform gap Flutter doesn't cover? ",
          AppLink('Get in touch', route: '/say-hi'),
          '.',
        ]),
      ],
    );
  }
}

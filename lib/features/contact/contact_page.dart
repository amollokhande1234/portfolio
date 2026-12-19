// // Flutter's bundled Material library is used to avoid an extra dependency.
// // ignore: deprecated_member_use
// import 'package:flutter/material.dart';
// import '../../core/theme/site_theme.dart';
// import '../../data/site_data.dart';
// import '../../shared/app_link.dart';

// class ContactPage extends StatelessWidget {
//   const ContactPage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final type = Theme.of(context).textTheme;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Say hi', style: type.displayMedium),
//         const SizedBox(height: Space.md),
//         Text(
//           "I'm open to remote Flutter roles, contract work and collaboration. If you have an app to ship or a native integration to discuss, I'd be happy to hear from you.",
//           style: type.bodyLarge,
//         ),
//         const SizedBox(height: Space.md),
//         Wrap(
//           spacing: Space.md,
//           children: [
//             if (SiteLinks.email != null)
//               AppLink(
//                 'Email',
//                 url: 'mailto:${SiteLinks.email}',
//                 style: type.labelLarge,
//               ),
//             if (SiteLinks.linkedIn != null)
//               AppLink(
//                 'LinkedIn',
//                 url: SiteLinks.linkedIn,
//                 style: type.labelLarge,
//               ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../../core/theme/site_theme.dart';
import '../../data/site_data.dart';
import '../../shared/app_link.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});
  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Say hi', style: type.displayMedium),
        const SizedBox(height: Space.md),
        Text(
          "I'm open to remote Flutter roles and contract work. If you're hiring, a short 20-minute call is enough for us to see whether I'm a fit for your team.",
          style: type.bodyLarge,
        ),
        const SizedBox(height: Space.md),
        Text(
          "Prefer email? Write to me about the role and I'll reply with my resume and availability.",
          style: type.bodyLarge,
        ),
        const SizedBox(height: Space.md),
        Wrap(
          spacing: Space.md,
          children: [
            if (SiteLinks.callBooking != null)
              AppLink(
                'Book a 20-minute call',
                url: SiteLinks.callBooking,
                style: type.labelLarge,
              ),
            // if (SiteLinks.email != null)
            //   AppLink(
            //     'Email',
            //     url: 'mailto:${SiteLinks.email}',
            //     style: type.labelLarge,
            //   ),
            // if (SiteLinks.linkedIn != null)
            //   AppLink(
            //     'LinkedIn',
            //     url: SiteLinks.linkedIn,
            //     style: type.labelLarge,
            //   ),
          ],
        ),
      ],
    );
  }
}

// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class AppLink extends StatefulWidget {
  final String label;
  final String? route;
  final String? url;
  final VoidCallback? onTap;
  final bool active;
  final TextStyle? style;
  final Widget? child;
  const AppLink(
    this.label, {
    super.key,
    this.route,
    this.url,
    this.onTap,
    this.active = false,
    this.style,
    this.child,
  });

  @override
  State<AppLink> createState() => _AppLinkState();
}

class _AppLinkState extends State<AppLink> {
  bool hovered = false;
  bool focused = false;

  Future<void> openTarget() async {
    if (widget.route != null) {
      context.go(widget.route!);
    } else if (widget.url != null) {
      final uri = Uri.parse(widget.url!);
      await launchUrl(
        uri,
        webOnlyWindowName: uri.scheme == 'mailto' ? '_self' : '_blank',
      );
    } else {
      widget.onTap?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 160);
    return Semantics(
      link: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => hovered = true),
        onExit: (_) => setState(() => hovered = false),
        child: InkWell(
          onTap: openTarget,
          onFocusChange: (value) => setState(() => focused = value),
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: AnimatedContainer(
            duration: duration,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              border: Border.all(
                color: focused ? colors.primary : Colors.transparent,
              ),
            ),
            child: AnimatedDefaultTextStyle(
              duration: duration,
              style: (widget.style ?? DefaultTextStyle.of(context).style)
                  .copyWith(
                    color: hovered ? colors.onSurface : colors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: hovered
                        ? colors.onSurface
                        : colors.primary,
                    decorationThickness: widget.active || hovered ? 2 : 1,
                  ),
              child: widget.child ?? Text(widget.label),
            ),
          ),
        ),
      ),
    );
  }
}

// Widget spans keep links keyboard focusable while allowing text to wrap.
class LinkedParagraph extends StatelessWidget {
  final List<Object> parts;
  const LinkedParagraph(this.parts, {super.key});
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyLarge!;
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          for (final part in parts)
            if (part is String)
              TextSpan(text: part)
            else if (part is TextSpan)
              part
            else if (part is AppLink)
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: DefaultTextStyle(style: style, child: part),
              ),
        ],
      ),
    );
  }
}

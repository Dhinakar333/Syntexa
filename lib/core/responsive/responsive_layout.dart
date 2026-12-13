import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Screen breakpoint constants for responsive layout calculation.
class ResponsiveBreakpoints {
  static const double mobileMax = 767.0;
  static const double tabletMax = 1023.0;
  static const double desktopMin = 1024.0;
}

/// Helper methods to query responsive state based on screen constraints and platform.
class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width <= ResponsiveBreakpoints.mobileMax;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width > ResponsiveBreakpoints.mobileMax &&
        width <= ResponsiveBreakpoints.tabletMax;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width > ResponsiveBreakpoints.tabletMax;

  static bool isWebOrDesktop(BuildContext context) =>
      kIsWeb || isDesktop(context) || isTablet(context);

  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  /// Returns responsive value based on current device breakpoint.
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }
}

/// A responsive widget builder that provides layout details to its builder callback.
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, bool isMobile, bool isDesktop)
  builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile =
            constraints.maxWidth <= ResponsiveBreakpoints.mobileMax;
        final isDesktop =
            constraints.maxWidth > ResponsiveBreakpoints.tabletMax;
        return builder(context, isMobile, isDesktop);
      },
    );
  }
}

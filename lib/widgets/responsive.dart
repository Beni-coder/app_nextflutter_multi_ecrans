import 'package:flutter/material.dart';

/// Layout breakpoints shared across the app for responsive behaviour.
class Breakpoints {
  const Breakpoints._();

  /// Phones and small devices.
  static const double compact = 600;

  /// Tablets and small desktops.
  static const double medium = 900;
}

/// Determined layout form factor based on the available width.
enum DeviceSize { compact, medium, expanded }

/// Helpers that turn the screen width into concrete layout decisions so that
/// a single code path adapts to phones, tablets and desktop.
class Responsive {
  const Responsive._();

  static DeviceSize sizeOf(double width) {
    if (width >= Breakpoints.medium) return DeviceSize.expanded;
    if (width >= Breakpoints.compact) return DeviceSize.medium;
    return DeviceSize.compact;
  }

  static DeviceSize size(BuildContext context) =>
      sizeOf(MediaQuery.sizeOf(context).width);

  /// Recommended number of grid columns for the current width.
  static int gridColumns(BuildContext context) {
    switch (size(context)) {
      case DeviceSize.compact:
        return 1;
      case DeviceSize.medium:
        return 2;
      case DeviceSize.expanded:
        return 3;
    }
  }

  static bool isTablet(BuildContext context) =>
      size(context) != DeviceSize.compact;

  /// Max content width for centered, readable layouts on large screens.
  static double maxContentWidth(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return size.width > Breakpoints.medium ? 1100 : double.infinity;
  }
}

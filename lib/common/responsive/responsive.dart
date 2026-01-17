import 'package:flutter/material.dart';

/// Responsive helper class for handling different screen sizes
class ResponsiveHelper {
  static const int _mobileMaxWidth = 600;
  static const int _tabletMaxWidth = 1200;

  /// Check if device is mobile (width < 600)
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < _mobileMaxWidth;
  }

  /// Check if device is tablet (width between 600-1200)
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= _mobileMaxWidth && width < _tabletMaxWidth;
  }

  /// Check if device is desktop (width >= 1200)
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= _tabletMaxWidth;
  }

  /// Get responsive width based on screen size
  static double getResponsiveWidth(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    final width = MediaQuery.of(context).size.width;
    if (width >= _tabletMaxWidth) {
      return desktop ?? tablet ?? mobile;
    } else if (width >= _mobileMaxWidth) {
      return tablet ?? mobile;
    }
    return mobile;
  }

  /// Get responsive font size based on screen size
  static double getResponsiveFontSize(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return getResponsiveWidth(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  /// Get responsive padding based on screen size
  static EdgeInsets getResponsivePadding(BuildContext context, {
    required double mobileHorizontal,
    required double mobileVertical,
    double? tabletHorizontal,
    double? tabletVertical,
    double? desktopHorizontal,
    double? desktopVertical,
  }) {
    final width = MediaQuery.of(context).size.width;
    
    if (width >= _tabletMaxWidth) {
      return EdgeInsets.symmetric(
        horizontal: desktopHorizontal ?? tabletHorizontal ?? mobileHorizontal,
        vertical: desktopVertical ?? tabletVertical ?? mobileVertical,
      );
    } else if (width >= _mobileMaxWidth) {
      return EdgeInsets.symmetric(
        horizontal: tabletHorizontal ?? mobileHorizontal,
        vertical: tabletVertical ?? mobileVertical,
      );
    }
    return EdgeInsets.symmetric(
      horizontal: mobileHorizontal,
      vertical: mobileVertical,
    );
  }

  /// Get responsive container width
  static double getMaxContainerWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= _tabletMaxWidth) {
      return 800; // Max content width for desktop
    } else if (width >= _mobileMaxWidth) {
      return width * 0.9;
    }
    return width - 32; // 16px margin on each side
  }

  /// Get responsive spacing (8px grid based)
  static double spacing(BuildContext context, int units) {
    const baseSpacing = 8.0;
    return baseSpacing * units;
  }

  /// Get responsive height multiplier
  static double getHeightMultiplier(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Get responsive width multiplier
  static double getWidthMultiplier(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get device orientation
  static bool isPortrait(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  /// Get safe area padding to avoid notches and system bars
  static EdgeInsets getSafeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  /// Get responsive aspect ratio for images
  static double getImageHeight(BuildContext context, {
    required double defaultHeight,
    double? tabletHeight,
    double? desktopHeight,
  }) {
    return getResponsiveWidth(
      context,
      mobile: defaultHeight,
      tablet: tabletHeight,
      desktop: desktopHeight,
    );
  }
}

/// Extension methods for easier responsive access
extension ResponsiveContext on BuildContext {
  bool get isMobile => ResponsiveHelper.isMobile(this);
  bool get isTablet => ResponsiveHelper.isTablet(this);
  bool get isDesktop => ResponsiveHelper.isDesktop(this);
  
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  
  bool get isPortrait => ResponsiveHelper.isPortrait(this);
  bool get isLandscape => !isPortrait;
  
  double get safeAreaPadding => MediaQuery.of(this).padding.top;
}

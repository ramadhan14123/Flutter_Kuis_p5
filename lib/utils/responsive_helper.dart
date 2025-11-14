import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 600 &&
        MediaQuery.of(context).size.width < 1200;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200;
  }

  static double getGridColumns(BuildContext context) {
    if (isDesktop(context)) {
      return 4;
    } else if (isTablet(context)) {
      return 3;
    }
    return 2;
  }

  static double getChildAspectRatio(BuildContext context) {
    if (isDesktop(context)) {
      return 0.8;
    } else if (isTablet(context)) {
      return 0.75;
    }
    return 0.7;
  }

  static double getSpacing(BuildContext context) {
    if (isDesktop(context)) {
      return 16;
    } else if (isTablet(context)) {
      return 14;
    }
    return 12;
  }

  static double getIconSize(BuildContext context) {
    if (isDesktop(context)) {
      return 100;
    } else if (isTablet(context)) {
      return 90;
    }
    return 70;
  }

  static double getPadding(BuildContext context) {
    if (isDesktop(context)) {
      return 16;
    } else if (isTablet(context)) {
      return 14;
    }
    return 10;
  }

  static TextStyle getProductNameStyle(BuildContext context) {
    if (isDesktop(context)) {
      return const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      );
    } else if (isTablet(context)) {
      return const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      );
    }
    return const TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: Colors.black87,
    );
  }

  static TextStyle getCategoryStyle(BuildContext context) {
    if (isDesktop(context)) {
      return TextStyle(
        fontSize: 12,
        color: Colors.grey[600],
      );
    } else if (isTablet(context)) {
      return TextStyle(
        fontSize: 11,
        color: Colors.grey[600],
      );
    }
    return TextStyle(
      fontSize: 10,
      color: Colors.grey[600],
    );
  }

  static TextStyle getPriceStyle(BuildContext context) {
    if (isDesktop(context)) {
      return const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      );
    } else if (isTablet(context)) {
      return const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      );
    }
    return const TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.bold,
      color: Colors.blue,
    );
  }

  static double getCartIconSize(BuildContext context) {
    if (isDesktop(context)) {
      return 20;
    } else if (isTablet(context)) {
      return 18;
    }
    return 16;
  }

  static double getBorderRadius(BuildContext context) {
    if (isDesktop(context)) {
      return 16;
    } else if (isTablet(context)) {
      return 14;
    }
    return 12;
  }

  static double getElevation(BuildContext context) {
    if (isDesktop(context)) {
      return 6;
    } else if (isTablet(context)) {
      return 5;
    }
    return 4;
  }

  static double getHoverElevation(BuildContext context) {
    if (isDesktop(context)) {
      return 14;
    } else if (isTablet(context)) {
      return 13;
    }
    return 12;
  }
}

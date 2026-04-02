import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class ResponsiveLayout {
  static double horizontalPadding(BuildContext context) {
    var deviceType = getDeviceType(MediaQuery.of(context).size);
    switch (deviceType) {
      case DeviceScreenType.desktop:
        return MediaQuery.of(context).size.width * 0.15; // 15% padding on desktop
      case DeviceScreenType.tablet:
        return 40.0;
      case DeviceScreenType.mobile:
      default:
        return 20.0;
    }
  }

  static double heroFontSize(BuildContext context) {
    var deviceType = getDeviceType(MediaQuery.of(context).size);
    if (deviceType == DeviceScreenType.desktop) return 64.0;
    if (deviceType == DeviceScreenType.tablet) return 48.0;
    return 36.0;
  }
  
  static double headingFontSize(BuildContext context) {
    var deviceType = getDeviceType(MediaQuery.of(context).size);
    if (deviceType == DeviceScreenType.desktop) return 40.0;
    if (deviceType == DeviceScreenType.tablet) return 32.0;
    return 28.0;
  }
}

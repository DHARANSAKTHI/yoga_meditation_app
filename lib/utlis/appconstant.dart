import 'dart:ui';

class Appconstant {
  static var app_background_color = 'F5F5F5';

  static var buttoncolorbg = 'EB784E';

  Color hexToColor(String hexCode) {
    final buffer = StringBuffer();
    if (hexCode.length == 6 || hexCode.length == 7)
      buffer.write('ff'); // Default opacity: 100%
    buffer.write(hexCode.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  static var googlesheet = '1Omtw-5xUXa1W9NVT4t2oEq45PVCSqn7tWYTmj0v86do';
}

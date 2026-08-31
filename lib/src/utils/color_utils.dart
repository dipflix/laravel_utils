import 'dart:ui';

final class ColorUtils {
  ColorUtils._();

  /// Converts a hex color string to a [Color] object.
  /// Supports formats: #RRGGBB, #AARRGGBB, RRGGBB, AARRGGBB.
  static Color? fromHex(String? hexString) {
    if (hexString == null || hexString.isEmpty) {
      return null;
    }

    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) {
      buffer.write('ff');
    }
    buffer.write(hexString.replaceFirst('#', ''));

    final int? colorValue = int.tryParse(buffer.toString(), radix: 16);
    if (colorValue == null) {
      return null;
    }

    return Color(colorValue);
  }

  /// Converts a [Color] object to a hex string.
  static String toHex(Color color, {bool includeHash = true}) {
    return '${includeHash ? '#' : ''}'
        '${color.a.toInt().toRadixString(16).padLeft(2, '0')}'
        '${color.r.toInt().toRadixString(16).padLeft(2, '0')}'
        '${color.g.toInt().toRadixString(16).padLeft(2, '0')}'
        '${color.b.toInt().toRadixString(16).padLeft(2, '0')}';
  }
}

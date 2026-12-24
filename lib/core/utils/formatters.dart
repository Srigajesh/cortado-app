/// Display formatting helpers (no intl dependency needed yet).
abstract final class Formatters {
  /// "+973" + "12345678" → "+973 1234 5678".
  static String phone(String dialCode, String digits) {
    final groups = <String>[];
    for (var i = 0; i < digits.length; i += 4) {
      groups.add(
        digits.substring(i, i + 4 > digits.length ? digits.length : i + 4),
      );
    }
    return '$dialCode ${groups.join(' ')}'.trim();
  }

  static String date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  static String mmss(int seconds) =>
      '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';

  static String hhmmss(Duration d) =>
      '${d.inHours.toString().padLeft(2, '0')}:${(d.inMinutes % 60).toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// "29 Jan, 12:30"
  static String orderDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')} ${_months[d.month - 1]}, '
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  /// "BHD 10.4" / "BHD 1.56" — up to 2 decimals, trailing zeros trimmed.
  static String bhdTrim(double v) {
    var s = v.toStringAsFixed(2);
    if (s.endsWith('0')) s = s.substring(0, s.length - 1);
    return 'BHD $s';
  }

  /// Amount only (no currency), one decimal: 5.2 / 20.2.
  static String number(double v) => v.toStringAsFixed(1);

  static String bhd(double v, {int decimals = 1}) =>
      'BHD ${v.toStringAsFixed(decimals)}';
}

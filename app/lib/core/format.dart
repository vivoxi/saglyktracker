/// Locale number formatting for tk/ru: space thousands, comma decimals
/// (e.g. `7 842`, `5,2`, `72,4`).
String fmtInt(num n) {
  final s = n.round().abs().toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
    buf.write(s[i]);
  }
  return (n < 0 ? '-' : '') + buf.toString();
}

String fmtDec(num n, {int digits = 1}) =>
    n.toStringAsFixed(digits).replaceAll('.', ',');

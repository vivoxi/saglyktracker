import 'package:flutter_test/flutter_test.dart';
import 'package:saglykly_adim/core/format.dart';

void main() {
  group('number formatters', () {
    test('fmtInt uses spaces for thousands', () {
      expect(fmtInt(0), '0');
      expect(fmtInt(12), '12');
      expect(fmtInt(1234), '1 234');
      expect(fmtInt(1234567), '1 234 567');
      expect(fmtInt(-9876543), '-9 876 543');
    });

    test('fmtDec uses comma decimals', () {
      expect(fmtDec(0), '0,0');
      expect(fmtDec(5.25), '5,3');
      expect(fmtDec(-12.34), '-12,3');
      expect(fmtDec(1234567.89, digits: 2), '1234567,89');
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:saglykly_adim/core/date_format.dart';

void main() {
  group('date formatter', () {
    test('formats Turkmen month and weekday edges', () {
      expect(monthShort(DateTime.january, false), 'ýan');
      expect(monthShort(DateTime.december, false), 'dek');
      expect(weekdayName(DateTime.monday, false), 'duşenbe');
      expect(weekdayName(DateTime.sunday, false), 'ýekşenbe');
    });

    test('formats Russian month and weekday edges', () {
      expect(monthShort(DateTime.january, true), 'янв');
      expect(monthShort(DateTime.december, true), 'дек');
      expect(weekdayName(DateTime.monday, true), 'понедельник');
      expect(weekdayName(DateTime.sunday, true), 'воскресенье');
    });

    test('formats day-month and full dates for both locales', () {
      final sunday = DateTime(2025, DateTime.june, 15);

      expect(formatDayMonth(sunday, false), '15 iýun');
      expect(formatFullDate(sunday, false), '15 iýun, ýekşenbe');
      expect(formatDayMonth(sunday, true), '15 июн');
      expect(formatFullDate(sunday, true), '15 июн, воскресенье');
    });
  });
}

const _monthsTk = [
  'ýan',
  'few',
  'mart',
  'apr',
  'maý',
  'iýun',
  'iýul',
  'awg',
  'sen',
  'okt',
  'noý',
  'dek',
];

const _monthsRu = [
  'янв',
  'фев',
  'мар',
  'апр',
  'мая',
  'июн',
  'июл',
  'авг',
  'сен',
  'окт',
  'ноя',
  'дек',
];

const _weekdaysTk = [
  'duşenbe',
  'sişenbe',
  'çarşenbe',
  'penşenbe',
  'anna',
  'şenbe',
  'ýekşenbe',
];

const _weekdaysRu = [
  'понедельник',
  'вторник',
  'среда',
  'четверг',
  'пятница',
  'суббота',
  'воскресенье',
];

String monthShort(int month, bool isRu) {
  if (month < DateTime.january || month > DateTime.december) {
    throw RangeError.range(month, DateTime.january, DateTime.december, 'month');
  }
  return (isRu ? _monthsRu : _monthsTk)[month - 1];
}

String weekdayName(int weekday, bool isRu) {
  if (weekday < DateTime.monday || weekday > DateTime.sunday) {
    throw RangeError.range(
      weekday,
      DateTime.monday,
      DateTime.sunday,
      'weekday',
    );
  }
  return (isRu ? _weekdaysRu : _weekdaysTk)[weekday - 1];
}

String formatDayMonth(DateTime date, bool isRu) =>
    '${date.day} ${monthShort(date.month, isRu)}';

String formatFullDate(DateTime date, bool isRu) =>
    '${formatDayMonth(date, isRu)}, ${weekdayName(date.weekday, isRu)}';

class DateHelper {
  DateHelper._();

  static const List<String> months = [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря',
  ];

  static String today() {
    final now = DateTime.now();
    return '${now.day} ${months[now.month - 1]}';
  }
}

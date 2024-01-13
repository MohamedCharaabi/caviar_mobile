extension DateTimeExtension on DateTime {
  DateTime addMonth(int month) {
    if (this.month + month > 12) {
      return DateTime(year + 1, this.month + month - 12, day);
    }
    return DateTime(year, this.month + month, day);
  }

  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}

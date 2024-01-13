extension DurationExtension on Duration {
  int get inWeeks {
    return inDays ~/ 7;
  }
}

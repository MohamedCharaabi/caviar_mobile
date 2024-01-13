extension StringExtension on String {
  String threeDots(int maxLength) {
    return length > maxLength ? '${substring(0, maxLength)}...' : this;
  }

  String capitalizeFirst() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }

  String capitalizeFirstOfEach() {
    return trim().split(" ").map((str) => str.capitalizeFirst()).join(" ");
  }

  String capitalizeName() {
    return capitalizeFirstOfEach()
        .split("-")
        .map((str) => str.capitalizeFirst())
        .join(" ");
  }

  String cleanExerciseName() {
    return replaceAll(" ", "_")
        .replaceAll("'", "_")
        .replaceAll('-', "_")
        .toLowerCase();
  }
}

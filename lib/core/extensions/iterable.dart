extension IterableExtensions<T> on Iterable<T> {
  T? findfirstOrNull(bool Function(T element) test) {
    for (T element in this) {
      if (test(element)) return element;
    }
    return null;
  }

  T? findLastOrNull(bool Function(T element) test) {
    for (T element in toList().reversed) {
      if (test(element)) return element;
    }
    return null;
  }
}

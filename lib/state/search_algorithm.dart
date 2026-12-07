int levenshteinRecursive(
  String firstString,
  String secondString,
  int firstStringLength,
  int secondStringLength,
) {
  if (firstStringLength == 0) {
    return secondStringLength;
  }
  if (secondStringLength == 0) {
    return firstStringLength;
  }

  int cost =
      (firstString[firstStringLength - 1] ==
          secondString[secondStringLength - 1])
      ? 0
      : 1;

  return [
    levenshteinRecursive(
          firstString,
          secondString,
          firstStringLength - 1,
          secondStringLength,
        ) +
        1,
    levenshteinRecursive(
          firstString,
          secondString,
          firstStringLength,
          secondStringLength - 1,
        ) +
        1,
    levenshteinRecursive(
          firstString,
          secondString,
          firstStringLength - 1,
          secondStringLength - 1,
        ) +
        cost,
  ].reduce((a, b) => a < b ? a : b);
}

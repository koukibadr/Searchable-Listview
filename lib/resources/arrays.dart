enum SearchMode { onEdit, onSubmit }

enum SearchTextPosition { top, bottom }

enum SearchStrategy {
  contain,
  startsWith,
  endsWith,
  exact,
  fuzzy,
  // Negated strategies
  notEqual,
  notContain,
  notStartsWith,
  notEndsWith,
  // Words
  wordStartsWith,
  wordEndsWith,
  wordExact,
}

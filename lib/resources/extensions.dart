import 'package:searchable_listview/resources/arrays.dart';
import 'package:searchable_listview/state/search_algorithm.dart';

const levenshteinDistanceThreshold = 3;

extension SearchStrategyExtension on SearchStrategy {
  bool get isNegated {
    switch (this) {
      case SearchStrategy.notContain:
      case SearchStrategy.notStartsWith:
      case SearchStrategy.notEndsWith:
      case SearchStrategy.notEqual:
        return true;
      default:
        return false;
    }
  }

  bool get wordRelated {
    switch (this) {
      case SearchStrategy.wordStartsWith:
      case SearchStrategy.wordEndsWith:
      case SearchStrategy.wordExact:
        return true;
      default:
        return false;
    }
  }
}

extension StringExtension on String {
  bool search(SearchStrategy strategy, String query) {
    if (strategy == SearchStrategy.fuzzy && query.length < 3) {
      return true;
    }

    if (strategy.isNegated && query.isEmpty) {
      return true;
    }

    if (strategy.wordRelated && query.isEmpty) {
      return true;
    }

    switch (strategy) {
      case SearchStrategy.contain:
        return toLowerCase().contains(query.toLowerCase());
      case SearchStrategy.endsWith:
        return toLowerCase().endsWith(query.toLowerCase());
      case SearchStrategy.startsWith:
        return toLowerCase().startsWith(query.toLowerCase());
      case SearchStrategy.fuzzy:
        return levenshteinRecursive(
              toLowerCase(),
              query.toLowerCase(),
              length,
              query.length,
            ) <=
            levenshteinDistanceThreshold;
      case SearchStrategy.exact:
        return toLowerCase() == query.toLowerCase();
      case SearchStrategy.notEqual:
        return toLowerCase() != query.toLowerCase();
      case SearchStrategy.notContain:
        return !toLowerCase().contains(query.toLowerCase());
      case SearchStrategy.notStartsWith:
        return !toLowerCase().startsWith(query.toLowerCase());
      case SearchStrategy.notEndsWith:
        return !toLowerCase().endsWith(query.toLowerCase());
      case SearchStrategy.wordStartsWith:
        return toLowerCase()
            .split(' ')
            .any((word) => word.startsWith(query.toLowerCase()));
      case SearchStrategy.wordEndsWith:
        return toLowerCase()
            .split(' ')
            .any((word) => word.endsWith(query.toLowerCase()));
      case SearchStrategy.wordExact:
        return toLowerCase()
            .split(' ')
            .any((word) => word == query.toLowerCase());
    }
  }
}

import 'package:searchable_listview/resources/arrays.dart';
import 'package:searchable_listview/state/search_algorithm.dart';

const levenshteinDistanceThreshold = 3;

extension StringExtension on String {
  bool search(SearchStrategy strategy, String query) {
    
    if (strategy == SearchStrategy.fuzzy && query.length < 3) {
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
    }

  }
}

import 'package:example/data/places.dart';
import 'package:example/widgets/place_item_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:searchable_listview/resources/arrays.dart';
import 'package:searchable_listview/searchable_listview.dart';

class WordSearchableListview extends StatefulWidget {
  const WordSearchableListview({Key? key}) : super(key: key);

  @override
  State<WordSearchableListview> createState() => _WordSearchableListviewState();
}

class _WordSearchableListviewState extends State<WordSearchableListview> {
  final SearchableListController<Places> _controller =
      SearchableListController<Places>();
  SearchStrategy _searchStrategy = SearchStrategy.wordEndsWith;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              height: 40,
              child: DropdownButton<SearchStrategy>(
                value: _searchStrategy,
                items: const [
                  DropdownMenuItem(
                    value: SearchStrategy.wordEndsWith,
                    child: Text('wordEndsWith'),
                  ),
                  DropdownMenuItem(
                    value: SearchStrategy.wordStartsWith,
                    child: Text('wordStartsWith'),
                  ),
                  DropdownMenuItem(
                    value: SearchStrategy.wordExact,
                    child: Text('wordExact'),
                  ),
                ],
                onChanged: (strategy) {
                  if (strategy == null) return;
                  setState(() => _searchStrategy = strategy);
                  _controller.updateSearchStrategy(strategy);
                },
              ),
            ),
          ),
          Expanded(
            child: SearchableList<Places>(
              controller: _controller,
              itemBuilder: (item) {
                return PlaceItemWidget(place: item);
              },
              initialList: places,
              searchableFields: (p0) => [p0.name],
              searchStrategy: _searchStrategy,
            ),
          ),
        ],
      ),
    );
  }
}

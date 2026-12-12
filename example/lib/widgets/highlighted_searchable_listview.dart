import 'package:example/data/actor.dart';
import 'package:example/data/actors_data.dart';
import 'package:example/feature_tweaks.dart';
import 'package:example/widgets/actor_item_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:searchable_listview/searchable_listview.dart';

class HighlightedSearchableListview extends StatefulWidget {
  const HighlightedSearchableListview({Key? key}) : super(key: key);

  @override
  State<HighlightedSearchableListview> createState() =>
      _HighlightedSearchableListviewState();
}

class _HighlightedSearchableListviewState
    extends State<HighlightedSearchableListview> {
  List<Actor> filteredActors = [];

  final TextEditingController _searchTextController = TextEditingController();
  final SearchableListController<Actor> controller =
      SearchableListController<Actor>();

  @override
  void initState() {
    super.initState();
    filteredActors = actors;
  }

  @override
  void dispose() {
    _searchTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tweaks = SearchableListTweaksScope.of(context);
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: SearchableList<Actor>(
              controller: controller,
              searchTextController: _searchTextController,
              textAlignVertical: TextAlignVertical.center,
              searchFieldHeight: 40,
              separatorBuilder: (context, index) {
                return Container(height: 40);
              },
              itemBuilder: (item) {
                return ActorItem(actor: item);
              },
              emptyWidget: Column(
                children: [
                  Container(color: Colors.red, height: 10, width: 300),
                  const Column(
                    children: [Icon(Icons.error), Text('No Data found')],
                  ),
                ],
              ),
              filter: (query) {
                filteredActors = actors
                    .where(
                      (element) =>
                          element.name.toLowerCase().contains(
                            query.toLowerCase(),
                          ) ||
                          element.lastName.toLowerCase().contains(
                            query.toLowerCase(),
                          ),
                    )
                    .toList();
                return filteredActors;
              },
              initialList: actors,
              highlightPredicate: (item) {
                return item.age > 50;
              },
              highlightBuilder: (index, item) {
                return Container(
                  color: Colors.yellow,
                  child: ActorItem(actor: item),
                );
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  controller.clear();
                },
                child: const Text('Clear Search'),
              ),
              ElevatedButton(
                onPressed: () {
                  controller.scrollToTop(animate: true);
                },
                child: const Text('Back to top'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

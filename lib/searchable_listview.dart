// ignore_for_file: must_be_immutable

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:searchable_listview/resources/arrays.dart';
import 'package:searchable_listview/state/searchable_list_controller.dart';
import 'package:searchable_listview/state/searchable_listview_state.dart';

export 'package:searchable_listview/state/searchable_list_controller.dart';

class SearchableList<T> extends StatefulWidget {
  /// Indicates whether the ssliver scroll effect will be applied
  /// on the listview and search field or not
  /// by default sliverScrollEffect == [false]
  bool sliverScrollEffect = false;

  /// Indicate if the divider will be displayed or not
  /// if true the listview will be rendered with [ListView.separated] constructor
  bool displayDivider = false;

  SearchableList({
    super.key,
    required this.initialList,
    required this.itemBuilder,
    this.filter,
    this.loadingWidget,
    this.errorWidget,
    this.searchTextController,
    this.keyboardAction = TextInputAction.done,
    this.inputDecoration,
    this.textStyle,
    this.onSubmitSearch,
    this.searchMode = SearchMode.onEdit,
    this.emptyWidget,
    this.textInputType = TextInputType.text,
    this.obscureText = false,
    this.focusNode,
    this.searchFieldEnabled = true,
    this.searchFieldWidth,
    this.searchFieldHeight,
    this.displayClearIcon = true,
    this.onRefresh,
    this.scrollDirection = Axis.vertical,
    this.searchTextPosition = SearchTextPosition.top,
    this.onPaginate,
    this.searchFieldPadding,
    this.cursorColor,
    this.maxLines,
    this.maxLength,
    this.textAlign = TextAlign.start,
    this.autoCompleteHints = const [],
    this.secondaryWidget,
    this.physics,
    this.shrinkWrap = false,
    this.itemExtent,
    this.listViewPadding,
    this.reverse = false,
    this.sortPredicate,
    this.sortWidget,
    this.separatorBuilder,
    this.scrollController,
    this.closeKeyboardWhenScrolling = false,
    this.displaySearchIcon = true,
    this.defaultSuffixIconColor = Colors.grey,
    this.defaultSuffixIconSize = 24,
    this.lazyLoadingEnabled = true,
    this.textAlignVertical = TextAlignVertical.center,
    this.labelText,
    this.showSearchField = true,
    this.fieldValidator,
    this.formFieldKey,
    this.controller,
    this.searchableFields,
    this.searchStrategy = SearchStrategy.startsWith,
    this.highlightPredicate,
    this.highlightBuilder,
  }) {
    searchTextController ??= TextEditingController();
    expansionListBuilder = null;
    asyncListCallback = null;
    asyncListFilter = null;
    if (sortWidget != null) {
      assert(sortPredicate != null);
    }
  }

  SearchableList.async({
    super.key,
    required this.asyncListCallback,
    required this.itemBuilder,
    this.asyncListFilter,
    this.asyncDebounceTime = 3000,
    this.loadingWidget,
    this.errorWidget,
    this.searchTextController,
    this.keyboardAction = TextInputAction.done,
    this.inputDecoration,
    this.textStyle,
    this.onSubmitSearch,
    this.searchMode = SearchMode.onEdit,
    this.emptyWidget = const SizedBox.shrink(),
    this.textInputType = TextInputType.text,
    this.obscureText = false,
    this.focusNode,
    this.searchFieldEnabled = true,
    this.searchFieldWidth,
    this.searchFieldHeight,
    this.displayClearIcon = true,
    this.onRefresh,
    this.scrollDirection = Axis.vertical,
    this.searchTextPosition = SearchTextPosition.top,
    this.onPaginate,
    this.searchFieldPadding,
    this.cursorColor,
    this.maxLines,
    this.maxLength,
    this.textAlign = TextAlign.start,
    this.autoCompleteHints = const [],
    this.secondaryWidget,
    this.physics,
    this.shrinkWrap = false,
    this.itemExtent,
    this.listViewPadding,
    this.reverse = false,
    this.separatorBuilder,
    this.sortPredicate,
    this.sortWidget,
    this.scrollController,
    this.closeKeyboardWhenScrolling = false,
    this.displaySearchIcon = true,
    this.defaultSuffixIconColor = Colors.grey,
    this.defaultSuffixIconSize = 24,
    this.lazyLoadingEnabled = true,
    this.textAlignVertical = TextAlignVertical.center,
    this.labelText,
    this.showSearchField = true,
    this.fieldValidator,
    this.formFieldKey,
    this.controller,
    this.searchableFields,
    this.searchStrategy = SearchStrategy.startsWith,
    this.highlightPredicate,
    this.highlightBuilder,
  }) {
    assert(asyncListCallback != null);
    searchTextController ??= TextEditingController();
    expansionListBuilder = null;
    initialList = [];
    filter = null;
    if (sortWidget != null) {
      assert(sortPredicate != null);
    }
  }

  SearchableList.expansion({
    super.key,
    required this.expansionListData,
    required this.expansionTitleBuilder,
    required this.expansionListBuilder,
    this.filterExpansionData,
    this.searchTextController,
    this.keyboardAction = TextInputAction.done,
    this.inputDecoration,
    this.textStyle,
    this.onSubmitSearch,
    this.searchMode = SearchMode.onEdit,
    this.emptyWidget = const SizedBox.shrink(),
    this.textInputType = TextInputType.text,
    this.obscureText = false,
    this.focusNode,
    this.searchFieldEnabled = true,
    this.searchFieldWidth,
    this.searchFieldHeight,
    this.displayClearIcon = true,
    this.searchFieldPadding,
    this.cursorColor,
    this.maxLines,
    this.maxLength,
    this.textAlign = TextAlign.start,
    this.autoCompleteHints = const [],
    this.secondaryWidget,
    this.physics,
    this.shrinkWrap = false,
    this.itemExtent,
    this.listViewPadding,
    this.reverse = false,
    this.scrollController,
    this.closeKeyboardWhenScrolling = false,
    this.hideEmptyExpansionItems = false,
    this.expansionTileEnabled = true,
    this.initiallyExpanded = false,
    this.sortWidget,
    this.sortPredicate,
    this.displaySearchIcon = true,
    this.defaultSuffixIconColor = Colors.grey,
    this.defaultSuffixIconSize = 24,
    this.lazyLoadingEnabled = true,
    this.searchTextPosition = SearchTextPosition.top,
    this.textAlignVertical = TextAlignVertical.center,
    this.labelText,
    this.showSearchField = true,
    this.fieldValidator,
    this.formFieldKey,
    this.controller,
    this.searchableFields,
    this.searchStrategy = SearchStrategy.startsWith,
    this.highlightPredicate,
    this.highlightBuilder,
  }) {
    searchTextController ??= TextEditingController();
    separatorBuilder = null;
    isExpansionList = true;
    //! use itemBuiler instead of expansionTitleBuilder and expansionListBuilder
    itemBuilder = null;
    initialList = [];
    if (sortWidget != null) {
      assert(sortPredicate != null);
    }
  }

  SearchableList.sliver({
    super.key,
    required this.initialList,
    required this.itemBuilder,
    this.filter,
    this.searchTextController,
    this.keyboardAction = TextInputAction.done,
    this.inputDecoration,
    this.textStyle,
    this.onSubmitSearch,
    this.searchMode = SearchMode.onEdit,
    this.emptyWidget = const SizedBox.shrink(),
    this.textInputType = TextInputType.text,
    this.obscureText = false,
    this.focusNode,
    this.searchFieldEnabled = true,
    this.searchFieldWidth,
    this.searchFieldHeight,
    this.displayClearIcon = true,
    this.scrollDirection = Axis.vertical,
    this.searchTextPosition = SearchTextPosition.top,
    this.onPaginate,
    this.searchFieldPadding,
    this.cursorColor,
    this.maxLines,
    this.maxLength,
    this.textAlign = TextAlign.start,
    this.autoCompleteHints = const [],
    this.secondaryWidget,
    this.physics,
    this.scrollController,
    this.closeKeyboardWhenScrolling = false,
    this.sortWidget,
    this.sortPredicate,
    this.displaySearchIcon = true,
    this.defaultSuffixIconColor = Colors.grey,
    this.defaultSuffixIconSize = 24,
    this.lazyLoadingEnabled = true,
    this.textAlignVertical = TextAlignVertical.center,
    this.labelText,
    this.showSearchField = true,
    this.fieldValidator,
    this.formFieldKey,
    this.controller,
    this.searchableFields,
    this.searchStrategy = SearchStrategy.startsWith,
    this.highlightPredicate,
    this.highlightBuilder,
  }) {
    asyncListCallback = null;
    asyncListFilter = null;
    searchTextController ??= TextEditingController();
    separatorBuilder = null;
    sliverScrollEffect = true;
    onRefresh = null;
    shrinkWrap = false;
    itemExtent = null;
    listViewPadding = null;
    reverse = false;
    expansionListBuilder = null;
    if (sortWidget != null) {
      assert(sortPredicate != null);
    }
  }

  /// Initial list of all elements that will be displayed.
  /// to filter the [initialList] you need provide [filter] callback
  late List<T> initialList;

  /// Callback to filter the list based on the given search value.
  /// Invoked on changing the text field search if ```searchType == SEARCH_TYPE.onEdit```
  /// or invoked when submiting the text field if ```searchType == SEARCH_TYPE.onSubmit```.
  /// You should return a list of filtered elements.
  List<T> Function(String query)? filter;

  /// Async callback that return list to be displayed with future builder
  /// to filter the [asyncListCallback] result you need provide [asyncListFilter]
  Future<List<T>?> Function()? asyncListCallback;

  /// Callback invoked when filtring the searchable list
  /// used when providing [asyncListCallback]
  /// can't be null when [asyncListCallback] isn't null
  late Future<List<T>> Function(String, List<T>)? asyncListFilter;

  /// Debouncing time when typing in search field in milliseconds
  /// Wait [asyncDebounceTime] milliseconds without any new entry before invoking [asyncListFilter]
  int asyncDebounceTime = 3000;

  /// Loading widget displayed when [asyncListCallback] is loading
  /// if nothing is provided in [loadingWidget] searchable list will display a [CircularProgressIndicator]
  Widget? loadingWidget;

  /// Error widget displayed when [asyncListCallback] result is null
  /// if nothing is provided in [errorWidget] searchable list will display a [Icon]
  Widget? errorWidget;

  /// Builder function that generates the ListView items based on the returned \<T> type item.
  late Widget Function(T item)? itemBuilder;

  /// Builder function that generates the Expansion listView items
  /// [expansionGroupIndex] : expansion group index
  /// [listItem] the current item model that will be rendered.
  /// Used only for expansion list constructor
  late Widget Function(int expansionGroupIndex, T listItem)?
  expansionListBuilder;

  /// The widget to be displayed when the filter returns an empty list.
  /// Defaults to `const SizedBox.shrink()`.
  final Widget? emptyWidget;

  /// Text editing controller applied on the search field.
  /// Defaults to null.
  late TextEditingController? searchTextController;

  /// The keyboard action key
  /// Defaults to [TextInputAction.done].
  final TextInputAction keyboardAction;

  /// The text field input decoration
  /// Defaults to null.
  final InputDecoration? inputDecoration;

  /// The style for the input text field
  /// Defaults to null.
  final TextStyle? textStyle;

  /// The keyboard text input type
  /// Defaults to [TextInputType.text]
  final TextInputType textInputType;

  /// Callback function invoked when submiting the search text field
  final Function(String? search)? onSubmitSearch;

  /// The search type on submiting text field or when changing the text field value
  /// ```dart
  /// SEARCH_TYPE.onEdit,
  /// SEARCH_TYPE.onSubmit
  /// ```
  /// Defaults to [SearchMode.onEdit].
  final SearchMode searchMode;

  /// Indicate whether the text field input should be obscured or not.
  /// Defaults to `false`.
  final bool obscureText;

  /// Indicate if the search text field is enabled or not.
  /// Defaults to `true`.
  final bool searchFieldEnabled;

  /// The focus node applied on the search text field
  final FocusNode? focusNode;

  /// Indicate whether the clear and search icons will be displayed or not
  /// by default it's true, to display the clear icon the inputDecoration should not contains suffix icon
  /// otherwise the initial suffix icon will be displayed
  final bool displayClearIcon;

  /// Indicate whether the search icon will be displayed or not
  /// by default it's true, to display the search icon the inputDecoration should not contains suffix icon
  /// otherwise the initial suffix icon will be displayed
  final bool displaySearchIcon;

  /// The color applied on the suffix icon (if `displayClearIcon = true`).
  /// Defaults to [Colors.grey].
  final Color defaultSuffixIconColor;

  /// The size of the suffix icon (if `displayClearIcon = true`).
  /// Defaults to 24.
  final double defaultSuffixIconSize;

  /// An async callback invoked when dragging down the list
  /// if onRefresh is nullable the drag to refresh is not applied
  late Future<void> Function()? onRefresh;

  /// Builder callback required  when using [seperated] constructor
  /// return the Widget that will seperate all the elements inside the list
  late Widget Function(BuildContext context, int index)? separatorBuilder;

  /// The scroll direction of the list
  /// by default [Axis.vertical]
  Axis scrollDirection = Axis.vertical;

  /// The position of the text field (bottom or top)
  /// by default the textfield is displayed on top
  SearchTextPosition searchTextPosition = SearchTextPosition.top;

  /// Callback function invoked each time the listview
  /// reached the bottom
  /// used to create pagination in listview
  Future<dynamic> Function()? onPaginate;

  // A padding applied to search field
  final EdgeInsetsGeometry? searchFieldPadding;

  /// Cusor color used in the search textfield
  final Color? cursorColor;

  /// Max lines attribute used in the search textfield
  final int? maxLines;

  /// Max length attribute used in the search field
  final int? maxLength;

  /// The text alignement of the search field
  /// by default the alignement is start
  final TextAlign textAlign;

  /// The text field vertical alignment
  final TextAlignVertical textAlignVertical;

  /// List of strings  to display in an auto complete field
  /// by default list is empty so a simple text field is displayed
  final List<String> autoCompleteHints;

  /// Secondary widget will be displayed alongside the search field
  /// by default it's null
  final Widget? secondaryWidget;

  /// Map of data used to build  searchable expansion list
  /// required when using [expansion] constructor
  late Map<dynamic, List<T>> expansionListData;

  /// Callback used when filtering the expansion list
  /// required when using [expansion] constructor
  late Map<dynamic, List<T>> Function(String query)? filterExpansionData;

  /// The expansion list title widget builder
  /// required when using [expansion] constructor
  late Widget Function(dynamic header) expansionTitleBuilder;

  /// Physics attributes used in listview widget
  late ScrollPhysics? physics;

  /// ShrinkWrap used in listview widget, not used in sliver searchable list
  /// by default `shrinkWrap = false`
  late bool shrinkWrap;

  /// Item extent of the listview
  late double? itemExtent;

  /// Listview item padding
  late EdgeInsetsGeometry? listViewPadding;

  /// List items reverse attributes
  /// by default `reverse = false`
  /// not available for sliver listview constructor
  late bool reverse;

  /// Predicate callback invoked when sorting list items
  /// required when `displaySortWidget` is True
  late int Function(T a, T b)? sortPredicate;

  /// Widget displayed when sorting list
  /// available only if `displaySortWidget` is True
  late Widget? sortWidget;

  /// Scroll controller passed to listview widget
  /// by default listview uses scrollcontroller with a listener for pagination if `onPaginate = true`
  /// or `closeKeyboardWhenScrolling = true` to close keyboard when scrolling
  ScrollController? scrollController;

  /// Indicates whether the keyboard will be closed when scrolling or not
  /// by default `closeKeyboardWhenScrolling = false`
  /// You also need to provide [focusNode] to close the keyboard
  final bool closeKeyboardWhenScrolling;

  /// Indicate whether the expansion will be shown or not when the expansion group is empty
  late bool hideEmptyExpansionItems = false;

  /// Indicate whether the expansion tile will be enabled or not
  late bool expansionTileEnabled = true;

  /// Indicate whether the expansion tiles are initially expanded.
  bool initiallyExpanded = false;

  /// max width of search text field
  final double? searchFieldWidth;

  /// height of search text field
  final double? searchFieldHeight;

  // Indicates how list view is rendered if `true` searchable listview
  // uses `Listview.Builder` otherwise it uses `Listview`
  final bool lazyLoadingEnabled;

  /// The text field label text
  /// used to display a label above the text field
  /// this text is displayed only when [inputDecoration] is null.
  final String? labelText;

  /// Indicates whether the search field will be displayed or not
  /// by default `showSearchField = true`
  final bool showSearchField;

  /// Controller used to filter the list from outside the searchable listview
  SearchableListController<T>? controller;

  /// The search strategy to apply when the `searchableFields` is provided
  final SearchStrategy searchStrategy;

  /// Searchable fields you want the widget to apply the search strategy upon them,
  /// it could be one or multiple fields from your `T` model
  final List<dynamic> Function(T)? searchableFields;

  final FormFieldValidator<String>? fieldValidator;

  final Key? formFieldKey;

  bool isExpansionList = false;

  /// Callback function that receives the item to determine
  /// if it should be highlighted.
  ///
  /// Optional, if not provided, no items will be highlighted.
  ///
  /// if [highlightBuilder] is not provided, the default itemBuilder will be used to render the item.
  final bool Function(T item)? highlightPredicate;

  /// Callback function that builds the highlighted widget for a given item.
  ///
  /// itemIndex is only correct when using expansion list,
  /// otherwise it will be the index of the item in the filtered list.
  ///
  /// item is the item to be highlighted.
  late Widget Function(int itemIndex, T item)? highlightBuilder;

  @override
  State<SearchableList> createState() => SearchableListState<T>();
}

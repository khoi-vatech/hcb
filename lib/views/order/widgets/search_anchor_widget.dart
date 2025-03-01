import 'dart:async';
import 'package:flutter/material.dart';

import '../../../entities/sub_menu_entity.dart';

class SearchAnchorWidget extends StatefulWidget {
  const SearchAnchorWidget({
    super.key,
    required this.searchController,
    required this.search,
    this.onSelectedSearchedSubMenu,
  });
  final SearchController searchController;
  final Future<Iterable<SubMenuEntity>?> Function(String) search;
  final void Function(SubMenuEntity)? onSelectedSearchedSubMenu;
  @override
  State<SearchAnchorWidget> createState() => _SearchAnchorWidgetState();
}

class _SearchAnchorWidgetState extends State<SearchAnchorWidget> {
  late final _Debounceable<Iterable<SubMenuEntity>?, String> _debouncedSearch;
  final FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _debouncedSearch = _debounce<Iterable<SubMenuEntity>?, String>(
      const Duration(milliseconds: 500),
      widget.search,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: SearchAnchor(
        isFullScreen: false,
        suggestionsBuilder: (context, searchController) async {
          final List<SubMenuEntity> searchedSubMenus =
              ((await _debouncedSearch(searchController.text)) ?? []).toList();
          if (searchedSubMenus.isEmpty) return [];
          return [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: searchedSubMenus.map((subMenu) {
                return InkWell(
                  onTap: subMenu.runOut == 1
                      ? null
                      : () async {
                          Future.delayed(
                            const Duration(),
                            () => searchController.closeView(''),
                          ).then((_) => focusNode.unfocus());
                          widget.onSelectedSearchedSubMenu?.call(subMenu);
                        },
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      subMenu.name ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        decoration: subMenu.runOut == 1
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ];
        },
        viewShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        headerHeight: 40,
        builder: (context, searchController) => SearchBar(
          autoFocus: false,
          focusNode: focusNode,
          controller: searchController,
          leading: const Icon(Icons.search_rounded),
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          elevation: const WidgetStatePropertyAll(0),
          onChanged: (value) {
            searchController.openView();
          },
          trailing: [
            if (searchController.text.isNotEmpty) ...[
              IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: searchController.clear,
              )
            ],
          ],
          onTap: () {
            if (!searchController.isOpen) {
              searchController.openView();
            }
          },
        ),
        viewConstraints: const BoxConstraints(
          maxHeight: 300,
        ),
        searchController: widget.searchController,
      ),
    );
  }
}

typedef _Debounceable<S, T> = Future<S?> Function(T parameter);

/// Returns a new function that is a debounced version of the given function.
///
/// This means that the original function will be called only after no calls
/// have been made for the given Duration.
_Debounceable<S, T> _debounce<S, T>(
  Duration duration,
  _Debounceable<S?, T> function,
) {
  _DebounceTimer? debounceTimer;

  return (T parameter) async {
    if (debounceTimer != null && !debounceTimer!.isCompleted) {
      debounceTimer!.cancel();
    }
    debounceTimer = _DebounceTimer(duration: duration);
    try {
      await debounceTimer!.future;
    } on Exception {
      return null;
    }
    return function(parameter);
  };
}

class _DebounceTimer {
  _DebounceTimer({
    Duration duration = const Duration(),
  }) {
    _timer = Timer(
      duration,
      _onComplete,
    );
  }

  late final Timer _timer;
  final Completer<void> _completer = Completer<void>();

  void _onComplete() {
    _completer.complete();
  }

  Future<void> get future => _completer.future;

  bool get isCompleted => _completer.isCompleted;

  void cancel() {
    _timer.cancel();
    _completer.completeError(Exception());
  }
}

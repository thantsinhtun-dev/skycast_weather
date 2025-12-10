import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:skycast_weather/core/core.dart';

class SearchBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const SearchBarWidget({
    super.key,
    required this.searchController,
    required this.onSearch,
    required this.onChange,
  });

  final TextEditingController searchController;
  final Function() onSearch;
  final Function(String) onChange;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              context.pop();
            },
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: TextField(
                controller: searchController,
                autofocus: true,
                onTapOutside: (_) {
                  FocusScope.of(context).unfocus();
                },
                onSubmitted: (_) {
                  onSearch();
                },
                onChanged: (str) {
                  onChange(str);
                },
                decoration: const InputDecoration(
                  hintText: 'Search city',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
                ),
              ),
            ),
          ),
          const SizedBox(width: kMargin6),
          InkWell(
            splashColor: Colors.red,
            onTap: () {
              onSearch();
            },
            child: Material(
              child: Container(
                height: kMargin48,
                padding: const EdgeInsets.symmetric(horizontal: kMargin16),
                decoration: BoxDecoration(
                  color: context.appColors.blueColor.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: const Center(child: Text("Search")),
              ),
            ),
          ),
          const SizedBox(width: kMargin6),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

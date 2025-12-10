import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../shared/widgets/error_state_widget.dart';
import 'providers/location_provider.dart';
import 'widgets/city_list_widget.dart';
import 'widgets/city_not_found_widget.dart';
import 'widgets/search_bar_widget.dart';

class SearchCityScreen extends ConsumerStatefulWidget {
  const SearchCityScreen({super.key});

  @override
  ConsumerState createState() => _SearchCityScreenState();
}

class _SearchCityScreenState extends ConsumerState<SearchCityScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchController.text = ref.read(locationProvider).query;
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onsSearchCity() {
    if (_searchController.text.isEmpty) {
      Fluttertoast.showToast(msg: "Please enter city name");
      return;
    }
    ref.read(locationProvider.notifier).fetchCityListByName(_searchController.text);
  }

  void _onQueryChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.isEmpty) return;
      ref.read(locationProvider.notifier).fetchCityListByName(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final locationState = ref.watch(locationProvider);
    return Scaffold(
      appBar: SearchBarWidget(
        searchController: _searchController,
        onSearch: () {
          _onsSearchCity();
        },
        onChange: (query) {
          _onQueryChanged(query);
        },
      ),
      body: switch (locationState.status) {
        LocationStatus.cityNotFound => const CityNotFound(),
        LocationStatus.loading => const Center(child: CircularProgressIndicator()),
        LocationStatus.initial => const SizedBox(),
        LocationStatus.loaded => CityListWidget(cities: locationState.cities),
        LocationStatus.error => ErrorStateWidget(
          locationState.errorMessage,
          onTryAgain: () {
            _onsSearchCity();
          },
        ),
      },
    );
  }
}

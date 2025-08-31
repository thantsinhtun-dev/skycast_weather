import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:skycast_weather/core/core.dart';
import 'package:skycast_weather/domain/entities/city_entity/city_entity.dart';
import 'package:skycast_weather/presentation/search_city/providers/location_provider.dart';

class SearchCityScreen extends ConsumerStatefulWidget {
  const SearchCityScreen({super.key});

  @override
  ConsumerState createState() => _SearchCityScreenState();
}

class _SearchCityScreenState extends ConsumerState<SearchCityScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final locationState = ref.watch(locationProvider);
    return Scaffold(
      appBar: SearchBarWidget(
        searchController: _searchController,
        onSearch: () {
          if (_searchController.text.isEmpty) {
            Fluttertoast.showToast(msg: "Please enter city name");
            return;
          }
          ref.read(locationProvider.notifier).fetchCityListByName(_searchController.text);
        },
      ),
      body: switch (locationState.status) {
        LocationStatus.error => const CityNotFound(),
        LocationStatus.loading => const Center(child: CircularProgressIndicator()),
        LocationStatus.initial => const SizedBox(),
        LocationStatus.loaded => CityListWidget(cities: locationState.cities),
      },
    );
  }
}

class CityListWidget extends StatelessWidget {
  const CityListWidget({super.key, required this.cities});

  final List<CityEntity> cities;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        final city = cities[index];
        return ListTile(
          leading: const Icon(Icons.location_city),
          title: Text(city.name),
          subtitle: Text("${city.state}, ${city.country}"),
          onTap: () {
            context.pop(city);
          },
        );
      },
      itemCount: cities.length,
    );
  }
}

class CityNotFound extends StatelessWidget {
  const CityNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset(AppImages.icCityNotFound),
          Text(
            "City Not Found, Please try different city name",
            style: context.appFonts.customFont(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class SearchBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const SearchBarWidget({
    super.key,
    required this.searchController,
    required this.onSearch,
  });

  final TextEditingController searchController;
  final Function() onSearch;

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
                onTapOutside: (_) {
                  FocusScope.of(context).unfocus();
                },
                onSubmitted: (_) {
                  onSearch();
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

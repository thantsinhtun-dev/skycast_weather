import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/entities/city_entity/city_entity.dart';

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

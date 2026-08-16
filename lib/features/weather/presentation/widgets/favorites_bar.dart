import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class FavoritesBar extends StatelessWidget {
  final List<String> cities;
  final String currentCity;
  final void Function(String city) onSelect;

  const FavoritesBar({
    Key? key,
    required this.cities,
    required this.currentCity,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final current = currentCity.trim().toLowerCase();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 18),
            const SizedBox(width: 6),
            Text(
              'favorites.title'.tr(),
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: cities.length,
            separatorBuilder: (_, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final city = cities[index];
              final selected = city.trim().toLowerCase() == current;
              return ActionChip(
                avatar: Icon(
                  selected ? Icons.check : Icons.location_on,
                  color: selected ? Colors.black : Colors.white70,
                  size: 16,
                ),
                label: Text(
                  city,
                  style: TextStyle(
                    color: selected ? Colors.black : Colors.white,
                    fontSize: 13,
                  ),
                ),
                backgroundColor: selected
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.10),
                side: BorderSide(
                  color: selected
                      ? Colors.transparent
                      : Colors.white.withValues(alpha: 0.25),
                ),
                onPressed: () => onSelect(city),
              );
            },
          ),
        ),
      ],
    );
  }
}

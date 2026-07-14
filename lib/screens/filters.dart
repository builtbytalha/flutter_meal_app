import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_app/providers/filters_provider.dart';
// import 'package:meal_app/screens/tabs.dart';
// import 'package:meal_app/widgets/main_drawer.dart';



class FilterScreen extends ConsumerWidget {
  const FilterScreen({super.key});


  @override
  Widget build(BuildContext context,WidgetRef ref) {

    final filterState = ref.watch(filterProviders);
    return Scaffold(
      appBar: AppBar(title: const Text('Your Filters')),
      body: Column(
          children: [
            SwitchListTile(
              value: filterState[Filters.glutenFree]!,
              onChanged: (isChecked) {
                ref.read(filterProviders.notifier).setFilter(Filters.glutenFree, isChecked);
              },
              title: Text(
                'Gluten-free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Only include gluten-free meals',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.primary,
              contentPadding: EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              value: filterState[Filters.lactoseFree]!,
              onChanged: (isChecked) {
                ref.read(filterProviders.notifier).setFilter(Filters.lactoseFree, isChecked);
              },
              title: Text(
                'Lactose-free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Only include Lactose-free meals',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.primary,
              contentPadding: EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              value: filterState[Filters.vegetarian]!,
              onChanged: (isChecked) {
                ref.read(filterProviders.notifier).setFilter(Filters.vegetarian, isChecked);
              },
              title: Text(
                'Vegatarian-free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Only include Vegatarian-free meals',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.primary,
              contentPadding: EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              value: filterState[Filters.vegan]!,
              onChanged: (isChecked) {
                ref.read(filterProviders.notifier).setFilter(Filters.vegan, isChecked);
              },
              title: Text(
                'Vegan-free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Only include vegan-free meals',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.primary,
              contentPadding: EdgeInsets.only(left: 34, right: 22),
            ),
          ],
        
    ),
    );
  }
}

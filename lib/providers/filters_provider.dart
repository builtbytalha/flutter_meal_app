import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meal_app/providers/meals_provider.dart';

enum Filters { glutenFree, lactoseFree, vegetarian, vegan }

class FiltersNotifiter extends StateNotifier<Map<Filters, bool>> {
  FiltersNotifiter()
    : super({
        Filters.glutenFree: false,
        Filters.vegan: false,
        Filters.vegetarian: false,
        Filters.lactoseFree: false,
      });

  void setFilter(Filters filter, bool isActive) {
    state = {...state, filter: isActive};
  }

  void setFilterList(Map<Filters, bool> choosenFilters) {
    state = choosenFilters;
  }
}

final filterProviders =
    StateNotifierProvider<FiltersNotifiter, Map<Filters, bool>>(
      (ref) => FiltersNotifiter(),
    );

final filteredMealsProvider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final activeFilters  = ref.watch(filterProviders);
  return meals.where((meal) {
    if (activeFilters[Filters.glutenFree]! && !meal.isGlutenFree) {
      return false;
    }
    if (activeFilters[Filters.lactoseFree]! && !meal.isLactoseFree) {
      return false;
    }
    if (activeFilters[Filters.vegetarian]! && !meal.isVegetarian) {
      return false;
    }
    if (activeFilters[Filters.vegan]! && !meal.isVegan) {
      return false;
    }
    return true;
  }).toList();
});

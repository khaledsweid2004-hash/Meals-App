import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meals/providers/meals_provider.dart';

enum Filter {
  // what does it mean? => enum is a special type that allows us to define a set of named values.
  glutenFree,
  lactoseFree,
  vegetarian,
  vegan,
}

class FiltersNotifier extends StateNotifier<Map<Filter, bool>> {
  FiltersNotifier()
    : super({
        Filter.glutenFree: false,
        Filter.lactoseFree: false,
        Filter.vegetarian: false,
        Filter.vegan: false,
      });

  void setFilters(Map<Filter, bool> chosenFilters) {
    state = chosenFilters;
  }

  void setFilter(Filter filter, bool isActive) {
    state = {
      ...state,
      filter: isActive,
    };
  }
}

final filtersProvider =
    StateNotifierProvider<FiltersNotifier, Map<Filter, bool>>(
      (ref) => FiltersNotifier(),
  );

final filteredMealsProvider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final activeFilters = ref.watch(filtersProvider);

  return meals.where((meal) {
        if(activeFilters[Filter.glutenFree]! && !meal.isGlutenFree) { // if the glutenFree filter is set and the meal is not gluten free
          return false; // meal is not available
        }
        if(activeFilters[Filter.lactoseFree]! && !meal.isLactoseFree) {
          return false;
        }
        if(activeFilters[Filter.vegetarian]! && !meal.isVegetarian) {
          return false;
        }
        if(activeFilters[Filter.vegan]! && !meal.isVegan) {
          return false;
        }
        return true; // meal is available if it passed all the filter checks.
      },).toList();
});
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meals/data/dummy_data.dart';

final mealsProvider = Provider((ref) { // define a Riverpod provider named mealProvider that provides a list of meals.
  return dummyMeals; // return the dummyMeals list when this provider is accessed.
});
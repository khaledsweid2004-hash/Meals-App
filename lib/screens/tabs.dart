import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meals/screens/categories.dart';
import 'package:meals/screens/filters.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgets/main_drawer.dart'; 
import 'package:meals/providers/favorites_provider.dart';
import 'package:meals/providers/filters_provider.dart';

const kInitialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

class TabsScreen extends ConsumerStatefulWidget { // changed to ConsumerStatefulWidget to use Riverpod in stateful widget.
  const TabsScreen({super.key}); 

  @override
  ConsumerState<TabsScreen> createState() { // changed to ConsumerState to use Riverpod in state class.
    return _TabsScreenState();
  }
}

class _TabsScreenState extends ConsumerState<TabsScreen> { // what does ConsumerState mean ? => it allows us to access Riverpod providers inside the state class.
  int _selectedPageIndex = 0;  

  void _selectedPage(int index) { // index of the tab that user tapped on.
    setState(() { 
      _selectedPageIndex = index; // update the selected page index when user taps on a tab.
    });
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
    if(identifier == 'filters') {
      await Navigator.of(context).push<Map<Filter, bool>>( // 3nd l push yalli b7etu b2alb hadol <> bkun 3m 7aded shu l type yalli ra7 yerja3li.
        MaterialPageRoute(
          builder: (ctx) => const FiltersScreen(), // pass the current filters to the FiltersScreen
          ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final availableMeals = ref.watch(filteredMealsProvider); // convert the iterable to a list.

    Widget activePage = CategoriesScreen(
      availableMeals: availableMeals,
    );
    var activePageTitle = 'Categories';

    if(_selectedPageIndex == 1) { // if the user selected the second tab so it should show the Favorites screen.
      final favoriteMeals = ref.watch(favoriteMealsProvider); // get the list of favorite meals from the provider.
      activePage = MealsScreen(meals: favoriteMeals,); // 
      activePageTitle = 'Your Favorites';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      drawer: MainDrawer(
        onSelectScreen: _setScreen,
        ),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectedPage,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.set_meal), label: 'Categories',),  // 0
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites',),       // 1
        ],
      ),
    );
  }
}
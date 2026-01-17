import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:meals_app/Providers/meals_provider.dart';
// import 'package:meals_app/data/dummy_data.dart';
// import 'package:meals_app/models/meal.dart';
import 'package:meals_app/providers/favorite_provider.dart';
import 'package:meals_app/screens/categories.dart';
import 'package:meals_app/screens/filters.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/widgets/main_drawer.dart';
import 'package:meals_app/providers/filters_provider.dart';

const kInitialFilters = {
  // Default filter values // start with k for a global variable
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegan: false,
  Filter.vegetarian: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectedPageIndex = 0;
  // final List<Meal> _favoritesMeals = [];
  // Map<Filter, bool> _selectedFilters = kInitialFilters;
  // void _toggleMealFavoriteStatus(Meal meal) {
  //   final isExisting = _favoritesMeals.contains(meal);
  //   setState(() {
  //     if (isExisting) {
  //       _favoritesMeals.remove(meal);
  //       _showInfoMessage('Meal is no longer a favorite.');
  //     } else {
  //       _favoritesMeals.add(meal);
  //       _showInfoMessage('Meal is now a favorite.');
  //     }
  //   });
  // }

  // void _showInfoMessage(String message) {
  //   ScaffoldMessenger.of(context).clearSnackBars();
  //   ScaffoldMessenger.of(
  //     context,
  //   ).showSnackBar(SnackBar(content: Text(message)));
  // }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _selectScreen(String identifier) async {
    Navigator.of(context).pop(); // Close the drawer

    if (identifier == 'filters') {
      // final result =
      await Navigator.of(context).push<Map<Filter, bool>>(
        MaterialPageRoute(
          builder: (ctx) => FiltersScreen(
            // currentFilter: _selectedFilters
          ),
        ),
      );
      // setState(() {
      //   _selectedFilters =
      //       result ?? kInitialFilters; // ?? default value if result is null
      // });
      // else {
      //   Navigator.of(context).pop();
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    // final activeFilters = ref.watch(
    //   filtersProvider,
    // ); // to rebuild when filtersProvider changes

    // final meals = ref.watch(
    //   mealsProvider,
    // );// to rebuild when mealsProvider(dummyMeals) changes

    final availableMeals = ref.watch(filteredMealsProvider);
    // meals.where((meal) {
    //where to filter meals
    //   if (_selectedFilters[Filter.glutenFree]! && !meal.isGlutenFree) {
    //     //  ! means not null if  after and if get before is false
    //     return false;
    //   }
    //   if (_selectedFilters[Filter.lactoseFree]! && !meal.isLactoseFree) {
    //     return false;
    //   }
    //   if (_selectedFilters[Filter.vegan]! && !meal.isVegan) {
    //     return false;
    //   }
    //   if (_selectedFilters[Filter.vegetarian]! && !meal.isVegetarian) {
    //     return false;
    //   }
    //   return true;
    // }).toList();
    // if (activeFilters[Filter.glutenFree]! && !meal.isGlutenFree) {
    //  ! means not null if  after and if get before is false
    // return false;
    //   }
    //   if (activeFilters[Filter.lactoseFree]! && !meal.isLactoseFree) {
    //     return false;
    //   }
    //   if (activeFilters[Filter.vegan]! && !meal.isVegan) {
    //     return false;
    //   }
    //   if (activeFilters[Filter.vegetarian]! && !meal.isVegetarian) {
    //     return false;
    //   }
    //   return true;
    // }).toList();
    Widget activePage = CategoriesScreen(
      // onToggleFavorite: _toggleMealFavoriteStatus,
      availableMeals: availableMeals,
    );
    var activePageTitle = 'Categories';
    if (_selectedPageIndex == 1) {
      final favoriteMeals = ref.watch(favoriteMealsProvider);
      activePage = MealsScreen(
        // meals: _favoritesMeals,
        meals: favoriteMeals,
        // onToggleFavorite: _toggleMealFavoriteStatus,
      );
      activePageTitle = 'your Favorites';
    }
    return Scaffold(
      drawer: MainDrawer(onSelectScreen: _selectScreen),
      appBar: AppBar(title: Text(activePageTitle)),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _selectPage,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
    );
  }
}

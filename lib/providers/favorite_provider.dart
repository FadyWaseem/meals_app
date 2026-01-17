import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/models/meal.dart';

class FavoriteMealsNotifier extends Notifier<List<Meal>> {
  @override
  List<Meal> build() {
    return [];
  }

  //this provider package is cant add or remove meal so we rebuild the state with new list every time
  bool toggleMealFavoriteStatus(Meal meal) {
    final mealIsFavorite = state.contains(meal);
    // state global variable to hold the state of favorite meals
    if (mealIsFavorite) {
      state = state.where((m) => m.id != meal.id).toList(); // remove meal
      return false;
    } else {
      state = [...state, meal]; // add meal
      //... to spread the existing list and add meal at the end
      return true;
    }
  }
}

final favoriteMealsProvider =
    NotifierProvider<FavoriteMealsNotifier, List<Meal>>(() {
      return FavoriteMealsNotifier();
    });

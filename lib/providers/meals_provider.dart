import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/data/dummy_data.dart';

final mealsProvider = Provider((ref) {
  // Provider((ref){} for a simple provider that doesn't depend
  // on other providers & just returns a value and  a static list
  return dummyMeals;
});

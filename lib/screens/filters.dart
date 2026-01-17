import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/filters_provider.dart';
// import 'package:meals_app/screens/tabs.dart';
// import 'package:meals_app/widgets/main_drawer.dart';
// enum Filter { glutenFree, lactoseFree, vegan, vegetarian }

class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({
    super.key,
    // required this.currentFilter
  });
  // final Map<Filter, bool> currentFilter; // to receive current filter settings

  //   @override
  //   ConsumerState<FiltersScreen> createState() => _FiltersScreenState();
  // }

  // class _FiltersScreenState extends ConsumerState<FiltersScreen> {
  //   var _glutenFreeFilterSet = false;
  //   var _lactoseFreeFilterSet = false;
  //   var _veganFreeFilterSet = false;
  //   var _vegetarianFreeFilterSet = false;
  // @override
  // void initState() {
  // TODO: implement initState
  // super.initState();
  // _glutenFreeFilterSet = widget.currentFilter[Filter.glutenFree]!;
  //widget to access properties of stateful widget
  // _lactoseFreeFilterSet = widget.currentFilter[Filter.lactoseFree]!;
  // _veganFreeFilterSet = widget.currentFilter[Filter.vegan]!;
  // _vegetarianFreeFilterSet = widget.currentFilter[Filter.vegetarian]!;
  // final activeFilters = ref.read(
  //   filtersProvider,
  // ); // read to it will read the value once
  //   _glutenFreeFilterSet = activeFilters[Filter.glutenFree]!;
  //   _lactoseFreeFilterSet = activeFilters[Filter.lactoseFree]!;
  //   _veganFreeFilterSet = activeFilters[Filter.vegan]!;
  //   _vegetarianFreeFilterSet = activeFilters[Filter.vegetarian]!;
  // }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(
      filtersProvider,
    ); // to rebuild when filtersProvider changes
    return Scaffold(
      // drawer: MainDrawer(
      //   onSelectScreen: (identifier) {
      //     Navigator.of(context).pop(); // Close the drawer
      //     if (identifier == 'meals') {
      //       Navigator.of(
      //         context,
      //       ).pushReplacement(MaterialPageRoute(builder: (ctx) => TabsScreen()));
      //     }
      //   },
      // ),
      appBar: AppBar(title: const Text('Your Filters')),
      body:
          // WillPopScope(
          //   onWillPop: () async {
          //     ref.read(filtersProvider.notifier).setFilters({
          // set the new filters
          //   Filter.glutenFree: _glutenFreeFilterSet,
          //   Filter.lactoseFree: _lactoseFreeFilterSet,
          //   Filter.vegan: _veganFreeFilterSet,
          //   Filter.vegetarian: _vegetarianFreeFilterSet,
          // });
          // Navigator.of(context).pop({
          //     Filter.glutenFree: _glutenFreeFilterSet,
          //     Filter.lactoseFree: _lactoseFreeFilterSet,
          //     Filter.vegan: _veganFreeFilterSet,
          //     Filter.vegetarian: _vegetarianFreeFilterSet,
          // });
          // return false; // dont Allow the pop to happen
          // return true; // allow the pop to happen
          // },
          // child:
          Column(
            children: [
              SwitchListTile(
                title: Text(
                  'Gluten-free',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // value: _glutenFreeFilterSet,
                value: activeFilters[Filter.glutenFree]!,
                onChanged: (isChecked) {
                  ref
                      .read(filtersProvider.notifier)
                      .setFilter(Filter.glutenFree, isChecked);
                  // setState(() {
                  //   _glutenFreeFilterSet = isChecked;
                  // });
                },
                subtitle: Text(
                  'Only include gluten-free meals.',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: const EdgeInsets.only(left: 34, right: 22),
              ),
              SwitchListTile(
                title: Text(
                  'Lactose-free',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                value: activeFilters[Filter.lactoseFree]!,
                onChanged: (isChecked) {
                  ref
                      .read(filtersProvider.notifier)
                      .setFilter(Filter.lactoseFree, isChecked);
                },
                subtitle: Text(
                  'Only include lactose-free meals.',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: const EdgeInsets.only(left: 34, right: 22),
              ),
              SwitchListTile(
                title: Text(
                  'Vegan',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                value: activeFilters[Filter.vegan]!,
                onChanged: (isChecked) {
                  ref
                      .read(filtersProvider.notifier)
                      .setFilter(Filter.vegan, isChecked);
                },
                subtitle: Text(
                  'Only include vegan meals.',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: const EdgeInsets.only(left: 34, right: 22),
              ),
              SwitchListTile(
                title: Text(
                  'Vegetarian',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                value: activeFilters[Filter.vegetarian]!,
                onChanged: (isChecked) {
                  ref
                      .read(filtersProvider.notifier)
                      .setFilter(Filter.vegetarian, isChecked);
                },
                subtitle: Text(
                  'Only include vegetarian meals.',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: const EdgeInsets.only(left: 34, right: 22),
              ),
            ],
          ),
      // ),
    );
  }
}

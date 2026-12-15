import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../ui/grocery/view_models/grocery_view_model.dart';
import '../ui/grocery/widgets/grocery_screen.dart';
import '../ui/inventory/view_models/inventory_view_model.dart';
import '../ui/inventory/widgets/inventory_screen.dart';
import '../ui/inventory/widgets/item_detail_screen.dart';
import '../ui/manage/view_models/manage_view_model.dart';
import '../ui/manage/widgets/manage_screen.dart';
import '../ui/meal_plan/view_models/meal_plan_view_model.dart';
import '../ui/meal_plan/widgets/meal_plan_screen.dart';
import 'routes.dart';

/// Builds the [GoRouter] with a 4-tab [StatefulShellRoute.indexedStack].
GoRouter createPantryRouter({
  required InventoryViewModel inventoryViewModel,
  required MealPlanViewModel mealPlanViewModel,
  required GroceryViewModel groceryViewModel,
  required ManageViewModel manageViewModel,
  String initialLocation = PantryRoutes.inventory,
}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      StatefulShellRoute.indexedStack(
        builder: (
          BuildContext context,
          GoRouterState state,
          StatefulNavigationShell navigationShell,
        ) {
          return _PantryShellScaffold(navigationShell: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: PantryRoutes.inventory,
                builder: (BuildContext context, GoRouterState state) {
                  return InventoryScreen(
                    viewModel: inventoryViewModel,
                    onOpenItem: (String itemId) =>
                        context.push(PantryRoutes.itemDetail(itemId)),
                  );
                },
                routes: <RouteBase>[
                  GoRoute(
                    path: ':itemId',
                    builder: (BuildContext context, GoRouterState state) {
                      final String itemId =
                          state.pathParameters['itemId'] ?? '';
                      return ItemDetailScreen(
                        itemId: itemId,
                        viewModel: inventoryViewModel,
                        onBack: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go(PantryRoutes.inventory);
                          }
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: PantryRoutes.mealPlan,
                builder: (BuildContext context, GoRouterState state) {
                  return MealPlanScreen(viewModel: mealPlanViewModel);
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: PantryRoutes.grocery,
                builder: (BuildContext context, GoRouterState state) {
                  return GroceryScreen(viewModel: groceryViewModel);
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: PantryRoutes.manage,
                builder: (BuildContext context, GoRouterState state) {
                  return ManageScreen(viewModel: manageViewModel);
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class _PantryShellScaffold extends StatelessWidget {
  const _PantryShellScaffold({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (int index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.kitchen_outlined),
            selectedIcon: Icon(Icons.kitchen),
            label: 'Inventory',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu),
            label: 'Meals',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart),
            label: 'Grocery',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_outlined),
            selectedIcon: Icon(Icons.tune),
            label: 'Manage',
          ),
        ],
      ),
    );
  }
}

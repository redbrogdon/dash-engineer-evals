import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'repositories/in_memory_pantry_repository.dart';
import 'repositories/pantry_repository.dart';
import 'routing/app_router.dart';
import 'routing/routes.dart';
import 'ui/core/themes/app_theme.dart';
import 'ui/grocery/view_models/grocery_view_model.dart';
import 'ui/inventory/view_models/inventory_view_model.dart';
import 'ui/manage/view_models/manage_view_model.dart';
import 'ui/meal_plan/view_models/meal_plan_view_model.dart';

/// Root Pantry Pal application widget owning repository, ViewModels, and router.
class PantryPalApp extends StatefulWidget {
  const PantryPalApp({
    super.key,
    this.repository,
    this.initialLocation = PantryRoutes.inventory,
  });

  final PantryRepository? repository;
  final String initialLocation;

  @override
  State<PantryPalApp> createState() => _PantryPalAppState();
}

class _PantryPalAppState extends State<PantryPalApp> {
  late final bool _ownsRepository;
  late final PantryRepository _repository;
  late final InventoryViewModel _inventoryViewModel;
  late final MealPlanViewModel _mealPlanViewModel;
  late final GroceryViewModel _groceryViewModel;
  late final ManageViewModel _manageViewModel;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _ownsRepository = widget.repository == null;
    _repository = widget.repository ?? InMemoryPantryRepository();
    _inventoryViewModel = InventoryViewModel(repository: _repository);
    _mealPlanViewModel = MealPlanViewModel(repository: _repository);
    _groceryViewModel = GroceryViewModel(repository: _repository);
    _manageViewModel = ManageViewModel(repository: _repository);
    _router = createPantryRouter(
      inventoryViewModel: _inventoryViewModel,
      mealPlanViewModel: _mealPlanViewModel,
      groceryViewModel: _groceryViewModel,
      manageViewModel: _manageViewModel,
      initialLocation: widget.initialLocation,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _inventoryViewModel.dispose();
    _mealPlanViewModel.dispose();
    _groceryViewModel.dispose();
    _manageViewModel.dispose();
    if (_ownsRepository) {
      _repository.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PantrySnapshot>(
      valueListenable: _repository.snapshot,
      builder: (BuildContext context, PantrySnapshot snapshot, Widget? _) {
        return MaterialApp.router(
          title: 'Pantry Pal',
          theme: PantryTheme.light(),
          darkTheme: PantryTheme.dark(),
          themeMode: snapshot.settings.themeMode,
          routerConfig: _router,
        );
      },
    );
  }
}

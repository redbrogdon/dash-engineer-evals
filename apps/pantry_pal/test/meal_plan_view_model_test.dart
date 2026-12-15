import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_pal/models/meal_slot.dart';
import 'package:pantry_pal/repositories/in_memory_pantry_repository.dart';
import 'package:pantry_pal/ui/meal_plan/view_models/meal_plan_view_model.dart';

void main() {
  group('MealPlanViewModel', () {
    late InMemoryPantryRepository repository;
    late MealPlanViewModel viewModel;

    setUp(() {
      repository = InMemoryPantryRepository();
      viewModel = MealPlanViewModel(repository: repository);
    });

    tearDown(() {
      viewModel.dispose();
      repository.dispose();
    });

    test('reports missing ingredients accurately and updates when restocked',
        () {
      final MealSlot soup = viewModel.meals.firstWhere(
        (MealSlot m) => m.id == 'm2',
      );
      expect(viewModel.missingIngredientsFor(soup),
          equals(<String>['Red Lentils']));

      repository.adjustQuantity('lentils', 2);
      expect(viewModel.missingIngredientsFor(soup), isEmpty);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_pal/repositories/in_memory_pantry_repository.dart';
import 'package:pantry_pal/ui/grocery/view_models/grocery_view_model.dart';

void main() {
  group('GroceryViewModel', () {
    late InMemoryPantryRepository repository;
    late GroceryViewModel viewModel;

    setUp(() {
      repository = InMemoryPantryRepository();
      viewModel = GroceryViewModel(repository: repository);
    });

    tearDown(() {
      viewModel.dispose();
      repository.dispose();
    });

    test('toggles, clears checked entries, and syncs missing low-stock items',
        () {
      expect(viewModel.entries.length, 2);
      expect(viewModel.checkedCount, 1);

      final int added = viewModel.syncLowStock();
      expect(added, 1); // Red Lentils was missing from groceries.
      expect(viewModel.entries.length, 3);

      viewModel.toggleChecked('g_milk');
      expect(viewModel.checkedCount, 2);

      viewModel.clearChecked();
      expect(viewModel.entries.length, 1);
      expect(viewModel.entries.single.linkedItemId, 'lentils');
    });
  });
}

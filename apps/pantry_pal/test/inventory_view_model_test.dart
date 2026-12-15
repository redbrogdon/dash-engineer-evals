import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_pal/models/pantry_item.dart';
import 'package:pantry_pal/repositories/in_memory_pantry_repository.dart';
import 'package:pantry_pal/ui/inventory/view_models/inventory_view_model.dart';

void main() {
  group('InventoryViewModel', () {
    late InMemoryPantryRepository repository;
    late InventoryViewModel viewModel;

    setUp(() {
      repository = InMemoryPantryRepository();
      viewModel = InventoryViewModel(repository: repository);
    });

    tearDown(() {
      viewModel.dispose();
      repository.dispose();
    });

    test('filters active items by category and counts low stock', () {
      expect(viewModel.activeItems.length, 5);
      expect(viewModel.lowStockCount, 3);

      viewModel.selectCategory(PantryCategory.dryGoods);
      expect(
        viewModel.visibleItems.map((PantryItem i) => i.id).toList(),
        equals(<String>['oats', 'lentils']),
      );

      viewModel.selectCategory(null);
      expect(viewModel.visibleItems.length, 5);
    });

    test('increments, decrements, and archives items cleanly', () {
      viewModel.incrementItem('oats');
      expect(viewModel.findById('oats')?.quantity, 2);

      viewModel.decrementItem('lentils');
      expect(viewModel.findById('lentils')?.quantity, 0);

      viewModel.archiveItem('cumin');
      expect(viewModel.activeItems.any((PantryItem i) => i.id == 'cumin'),
          isFalse);
    });
  });
}

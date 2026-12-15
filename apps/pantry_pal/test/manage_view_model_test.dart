import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pantry_pal/repositories/in_memory_pantry_repository.dart';
import 'package:pantry_pal/ui/manage/view_models/manage_view_model.dart';

void main() {
  group('ManageViewModel', () {
    late InMemoryPantryRepository repository;
    late ManageViewModel viewModel;

    setUp(() {
      repository = InMemoryPantryRepository();
      viewModel = ManageViewModel(repository: repository);
    });

    tearDown(() {
      viewModel.dispose();
      repository.dispose();
    });

    test('updates preferences and restores archived items', () {
      expect(viewModel.archivedItems.length, 1);
      expect(viewModel.settings.themeMode, ThemeMode.system);

      viewModel.setThemeMode(ThemeMode.dark);
      viewModel.setLowStockAlertsEnabled(false);
      expect(viewModel.settings.themeMode, ThemeMode.dark);
      expect(viewModel.settings.lowStockAlertsEnabled, isFalse);

      viewModel.restoreItem('saffron');
      expect(viewModel.archivedItems, isEmpty);
      expect(repository.snapshot.value.activeItems.length, 6);
    });
  });
}

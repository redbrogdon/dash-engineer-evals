import 'package:material_ui/material_ui.dart';

import '../../../models/pantry_item.dart';
import '../../core/themes/design_tokens.dart';
import '../../core/ui/app_card.dart';
import '../../core/ui/app_section_header.dart';
import '../view_models/manage_view_model.dart';

/// Manage tab for theme preferences, alert settings, and archived items.
class ManageScreen extends StatelessWidget {
  const ManageScreen({super.key, required this.viewModel});

  final ManageViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final PantryTokens tokens = PantryTokens.of(context);
    return ListenableBuilder(
      listenable: viewModel,
      builder: (BuildContext context, Widget? _) {
        final List<PantryItem> archived = viewModel.archivedItems;
        return Scaffold(
          appBar: AppBar(title: const Text('Manage')),
          body: SafeArea(
            child: ListView(
              padding: EdgeInsets.all(tokens.spaceUnit * 2),
              children: <Widget>[
                const AppSectionHeader(title: 'Preferences'),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SegmentedButton<ThemeMode>(
                        segments: const <ButtonSegment<ThemeMode>>[
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.system,
                            label: Text('System'),
                          ),
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.light,
                            label: Text('Light'),
                          ),
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.dark,
                            label: Text('Dark'),
                          ),
                        ],
                        selected: <ThemeMode>{viewModel.settings.themeMode},
                        onSelectionChanged: (Set<ThemeMode> selection) {
                          viewModel.setThemeMode(selection.first);
                        },
                      ),
                      SizedBox(height: tokens.spaceUnit),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Low-stock alerts'),
                        value: viewModel.settings.lowStockAlertsEnabled,
                        onChanged: viewModel.setLowStockAlertsEnabled,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: tokens.spaceUnit * 2),
                AppSectionHeader(
                  title: 'Archived Items',
                  trailing: Text('${archived.length}'),
                ),
                if (archived.isEmpty)
                  const AppCard(child: Text('No archived pantry items.'))
                else
                  for (final PantryItem item in archived) ...<Widget>[
                    AppCard(
                      child: Row(
                        children: <Widget>[
                          Expanded(child: Text(item.name)),
                          OutlinedButton(
                            onPressed: () => viewModel.restoreItem(item.id),
                            child: const Text('Restore'),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: tokens.spaceUnit),
                  ],
              ],
            ),
          ),
        );
      },
    );
  }
}

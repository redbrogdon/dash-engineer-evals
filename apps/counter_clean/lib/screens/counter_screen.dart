import 'package:material_ui/material_ui.dart';

import '../models/counter_controller.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({
    required this.controller,
    super.key,
  });

  final CounterController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step Counter'),
        actions: <Widget>[
          IconButton(
            key: const Key('reset_button'),
            tooltip: 'Reset counter to zero',
            icon: const Icon(Icons.refresh),
            onPressed: controller.reset,
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (BuildContext context, Widget? child) {
          final state = controller.state;
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    'Current count',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Semantics(
                    liveRegion: true,
                    label: 'Current count is ${state.value}',
                    child: Text(
                      '${state.value}',
                      key: const Key('counter_value'),
                      style: theme.textTheme.displayMedium,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _StepSelector(
                    selectedStep: state.step,
                    onStepSelected: controller.selectStep,
                  ),
                  const SizedBox(height: 24),
                  _CounterActions(
                    step: state.step,
                    onDecrement: controller.decrement,
                    onIncrement: controller.increment,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _StepSelector extends StatelessWidget {
  const _StepSelector({
    required this.selectedStep,
    required this.onStepSelected,
  });

  final int selectedStep;
  final ValueChanged<int> onStepSelected;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<int>(
      segments: CounterController.availableSteps
          .map(
            (int step) => ButtonSegment<int>(
              value: step,
              label: Text('+$step'),
            ),
          )
          .toList(growable: false),
      selected: <int>{selectedStep},
      onSelectionChanged: (Set<int> selection) {
        if (selection.isNotEmpty) {
          onStepSelected(selection.first);
        }
      },
    );
  }
}

class _CounterActions extends StatelessWidget {
  const _CounterActions({
    required this.step,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int step;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: <Widget>[
        FilledButton.tonalIcon(
          key: const Key('decrement_button'),
          onPressed: onDecrement,
          icon: const Icon(Icons.remove),
          label: Text('Subtract $step'),
        ),
        FilledButton.icon(
          key: const Key('increment_button'),
          onPressed: onIncrement,
          icon: const Icon(Icons.add),
          label: Text('Add $step'),
        ),
      ],
    );
  }
}

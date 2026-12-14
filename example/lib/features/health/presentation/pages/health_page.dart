import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sdk_base_example/app/providers/app_providers.dart';
import 'package:flutter_sdk_base_example/core/demo/demo_health_scenario.dart';
import 'package:flutter_sdk_base_example/core/error/app_failure.dart';
import 'package:flutter_sdk_base_example/features/health/presentation/controllers/health_controller.dart';
import 'package:flutter_sdk_base_example/features/health/domain/models/health_snapshot.dart';
import 'package:flutter_sdk_base_example/features/health/presentation/widgets/health_status_card.dart';
import 'package:material_ui/material_ui.dart';

/// Displays the Health feature and delegates work to its controller.
final class HealthPage extends ConsumerWidget {
  /// Creates the Health page.
  const HealthPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<HealthSnapshot?> state = ref.watch(
      healthControllerProvider,
    );
    final DemoHealthScenario scenario = ref.watch(demoHealthScenarioProvider);
    final Object? error = state.error;
    final bool canCheck = !state.isLoading && (error is! AppFailure || error.isRetryable);

    return Scaffold(
      appBar: AppBar(title: const Text('SDK health')),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const Text('Offline demo · No network requests'),
                const SizedBox(height: 12),
                const Text('Simulated response'),
                DropdownButton<DemoHealthScenario>(
                  isExpanded: true,
                  value: scenario,
                  items: const <DropdownMenuItem<DemoHealthScenario>>[
                    DropdownMenuItem(
                      value: DemoHealthScenario.healthy,
                      child: Text('Healthy (200)'),
                    ),
                    DropdownMenuItem(
                      value: DemoHealthScenario.unauthorized,
                      child: Text('Unauthorized (401)'),
                    ),
                    DropdownMenuItem(
                      value: DemoHealthScenario.timeout,
                      child: Text('Timeout'),
                    ),
                  ],
                  onChanged: state.isLoading
                      ? null
                      : (DemoHealthScenario? value) {
                          if (value == null || value == scenario) return;
                          ref.read(demoScenarioSelectionProvider.notifier).select(value);
                          ref.invalidate(healthControllerProvider);
                        },
                ),
                const SizedBox(height: 16),
                HealthStatusCard(state: state),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: canCheck
                      ? () {
                          if (!ref.read(healthControllerProvider).isLoading) {
                            ref.read(healthControllerProvider.notifier).check();
                          }
                        }
                      : null,
                  child: Text(
                    error is AppFailure && error.isRetryable ? 'Try again' : 'Check health',
                  ),
                ),
                if (error is AppFailure && !error.isRetryable)
                  const Text(
                    'Choose a different simulated response to continue.',
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

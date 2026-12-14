import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sdk_base_example/app/providers/app_providers.dart';
import 'package:flutter_sdk_base_example/core/demo/demo_health_scenario.dart';
import 'package:flutter_sdk_base_example/core/error/app_failure.dart';
import 'package:flutter_sdk_base_example/core/localization/demo_copy.dart';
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
      appBar: AppBar(
        title: Text(demoText(context, 'SDK health', 'Kiểm tra SDK')),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    demoText(
                      context,
                      'Offline demo · No network requests',
                      'Mô phỏng offline · Không gọi mạng',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    demoText(
                      context,
                      'Simulated response',
                      'Phản hồi mô phỏng',
                    ),
                  ),
                  DropdownButton<DemoHealthScenario>(
                    isExpanded: true,
                    value: scenario,
                    items: <DropdownMenuItem<DemoHealthScenario>>[
                      DropdownMenuItem(
                        value: DemoHealthScenario.healthy,
                        child: Text(
                          demoText(context, 'Healthy (200)', 'Hoạt động (200)'),
                        ),
                      ),
                      DropdownMenuItem(
                        value: DemoHealthScenario.unauthorized,
                        child: Text(
                          demoText(
                            context,
                            'Unauthorized (401)',
                            'Không được phép (401)',
                          ),
                        ),
                      ),
                      DropdownMenuItem(
                        value: DemoHealthScenario.timeout,
                        child: Text(demoText(context, 'Timeout', 'Quá hạn')),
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
                      error is AppFailure && error.isRetryable
                          ? demoText(context, 'Try again', 'Thử lại')
                          : demoText(context, 'Check health', 'Kiểm tra SDK'),
                    ),
                  ),
                  if (error is AppFailure && !error.isRetryable)
                    Text(
                      demoText(
                        context,
                        'Choose a different simulated response to continue.',
                        'Chọn phản hồi mô phỏng khác để tiếp tục.',
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

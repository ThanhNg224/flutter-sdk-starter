import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sdk_base_example/core/localization/demo_copy.dart';
import 'package:flutter_sdk_base_example/features/settings/presentation/settings_view_data.dart';
import 'package:flutter_sdk_base_example/features/settings/presentation/widgets/diagnostic_tile.dart';
import 'package:material_ui/material_ui.dart';

/// Displays read-only diagnostics for the configured demo host.
final class SettingsPage extends ConsumerWidget {
  /// Creates the Settings page.
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final SettingsViewData diagnostics = ref.watch(settingsViewDataProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(demoText(context, 'Diagnostics', 'Chẩn đoán')),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: <Widget>[
            Text(
              demoText(context, 'Host diagnostics', 'Chẩn đoán ứng dụng mẫu'),
            ),
            const SizedBox(height: 16),
            DiagnosticTile(
              label: demoText(context, 'Environment', 'Môi trường'),
              value: diagnostics.environmentName,
            ),
            DiagnosticTile(
              label: demoText(context, 'API base URL', 'URL API mô phỏng'),
              value: diagnostics.apiBaseUrl,
            ),
            DiagnosticTile(
              label: demoText(context, 'SDK version', 'Phiên bản SDK'),
              value: diagnostics.sdkVersion,
            ),
            DiagnosticTile(
              label: demoText(context, 'Transport', 'Kết nối'),
              value: demoText(
                context,
                diagnostics.transportDescription,
                'Kết nối giả, không gọi mạng',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter_sdk_base_example/core/localization/demo_copy.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Provides the host scaffold and navigation for feature branches.
final class HostShell extends StatelessWidget {
  /// Creates the host shell around [navigationShell].
  const HostShell({required this.navigationShell, super.key});

  /// The stateful shell that owns each branch's navigation stack.
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: navigationShell,
    bottomNavigationBar: NavigationBar(
      selectedIndex: navigationShell.currentIndex,
      onDestinationSelected: navigationShell.goBranch,
      destinations: <NavigationDestination>[
        NavigationDestination(
          icon: const Icon(Icons.health_and_safety_outlined),
          label: demoText(context, 'Health', 'Kiểm tra'),
        ),
        NavigationDestination(
          icon: const Icon(Icons.settings_outlined),
          label: demoText(context, 'Diagnostics', 'Chẩn đoán'),
        ),
      ],
    ),
  );
}

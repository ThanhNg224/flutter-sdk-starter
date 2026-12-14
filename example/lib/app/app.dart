import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sdk_base_example/app/router/app_router.dart';
import 'package:flutter_sdk_base_example/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;

/// The root widget for the reference host application.
final class HostApp extends ConsumerWidget {
  /// Creates the host application.
  const HostApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: 'flutter_sdk_base example',
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    supportedLocales: const <Locale>[Locale('en'), Locale('vi')],
    routerConfig: ref.watch(appRouterProvider),
  );
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sdk_base/flutter_sdk_base.dart';
import 'package:flutter_sdk_base_example/core/error/app_error_copy.dart';
import 'package:flutter_sdk_base_example/core/error/app_failure.dart';
import 'package:flutter_sdk_base_example/core/localization/demo_copy.dart';
import 'package:flutter_sdk_base_example/features/health/domain/models/health_snapshot.dart';
import 'package:material_ui/material_ui.dart';

/// Renders the current Health request state without owning feature state.
final class HealthStatusCard extends StatelessWidget {
  /// Creates a status card for [state].
  const HealthStatusCard({required this.state, super.key});

  /// The controller state to render.
  final AsyncValue<HealthSnapshot?> state;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Semantics(
        liveRegion: true,
        child: state.when(
          data: (HealthSnapshot? snapshot) {
            if (snapshot == null) {
              return Text(
                demoText(
                  context,
                  'Tap check to call the SDK.',
                  'Bấm kiểm tra để gọi SDK.',
                ),
              );
            }
            final MaterialLocalizations localizations = MaterialLocalizations.of(context);
            final DateTime checkedAt = snapshot.checkedAt.toLocal();
            final String date = localizations.formatCompactDate(checkedAt);
            final String time = localizations.formatTimeOfDay(
              TimeOfDay.fromDateTime(checkedAt),
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  snapshot.isHealthy
                      ? demoText(context, 'Healthy', 'Hoạt động')
                      : demoText(context, 'Unhealthy', 'Không hoạt động'),
                ),
                Text(
                  demoText(
                    context,
                    'Status: ${snapshot.status}',
                    'Trạng thái: ${snapshot.status}',
                  ),
                ),
                Text(
                  demoText(
                    context,
                    'Checked at: $date $time',
                    'Đã kiểm tra: $date $time',
                  ),
                ),
              ],
            );
          },
          error: (Object error, StackTrace stackTrace) => Text(switch (error) {
            AppFailure(code: SdkErrorCodes.unauthorized) => demoText(
              context,
              'Simulated error: the API key was rejected.',
              'Lỗi mô phỏng: khóa API bị từ chối.',
            ),
            AppFailure(code: SdkErrorCodes.timeout) => demoText(
              context,
              'Simulated timeout. Try again or choose a different response.',
              'Mô phỏng quá hạn. Thử lại hoặc chọn phản hồi khác.',
            ),
            _ => demoText(
              context,
              AppErrorCopy.messageFor(error),
              'Không thể kiểm tra SDK. Vui lòng thử lại.',
            ),
          }),
          loading: () => Center(
            child: CircularProgressIndicator(
              semanticsLabel: demoText(
                context,
                'Checking SDK',
                'Đang kiểm tra SDK',
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

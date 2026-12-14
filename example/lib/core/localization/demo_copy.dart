import 'package:flutter/widgets.dart';

/// Chooses copy owned by the demo host, not by the SDK.
String demoText(BuildContext context, String english, String vietnamese) =>
    Localizations.localeOf(context).languageCode == 'vi' ? vietnamese : english;

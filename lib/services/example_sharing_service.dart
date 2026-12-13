import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../data/sandbox_registry.dart';
import '../models/learning/shared_example.dart';
import '../models/widget_sandbox_config.dart';

class ExampleSharingService {
  const ExampleSharingService();

  String createPayload(
    WidgetSandboxConfig config,
    Map<String, dynamic> properties,
  ) {
    return SharedExample.encode(config, properties);
  }

  SharedExample? restorePayload(String payload) =>
      SharedExample.decode(payload, sandboxRegistry);

  String createWebUrl(String payload, String widgetName) {
    if (!kIsWeb) return payload;
    final base = Uri.base.replace(fragment: '').toString().split('?').first;
    final path = base.endsWith('/') ? '${base}widget' : '$base/widget';
    return '$path?name=${Uri.encodeQueryComponent(widgetName)}&example=$payload';
  }

  String? payloadFromCurrentUrl() {
    if (!kIsWeb) return null;
    return Uri.base.queryParameters['example'];
  }

  Future<void> copyToClipboard(String value) =>
      Clipboard.setData(ClipboardData(text: value));
}

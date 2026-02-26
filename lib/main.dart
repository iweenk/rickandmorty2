import 'dart:async';

import 'package:flutter/material.dart';
import 'core/utils/logger_utils.dart';
import 'features/init/factories/app_factory.dart';

abstract interface class AppFactory {
  Future<void> initialize();
  Widget makeApp();
}

void main() async {
  runZonedGuarded(
        () async {
      final app = appFactory();
      await app.initialize();
      runApp(app.makeApp());
    },
        (error, stack) => logger.e(
      'Zone Exceptions',
      error: error,
      stackTrace: stack,
    ),
  );
}

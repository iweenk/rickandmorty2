import 'package:flutter/material.dart';

import '../../../core/utils/provider/provider_value.dart';
import '../../../main.dart';
import '../../app/presentations/widgets/app.dart';
import '../di/di_container.dart';

AppFactory appFactory() => AppFactoryImpl();

class AppFactoryImpl implements AppFactory {
  final _diContainer = DIContainer();

  @override
  Future<void> initialize() async {
    await Future.delayed(Duration.zero);
  }

  @override
  Widget makeApp() {
    return ProviderValue(
      value: _diContainer,
      child: MyApp(
        appRoute: _diContainer.makeRoute(),
      ),
    );
  }
}
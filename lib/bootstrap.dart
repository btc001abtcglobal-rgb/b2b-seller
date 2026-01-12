import 'dart:async';
import 'package:flutter/widgets.dart';
import 'di/injector.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Injector.init();
  runApp(await builder());
}

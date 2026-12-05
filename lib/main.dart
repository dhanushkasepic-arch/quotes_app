import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/di/injection_container.dart' as di;
import 'core/network/auth_dio_client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await di.init();

  runApp(const MyApp());
}

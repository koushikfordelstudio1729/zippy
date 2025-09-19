import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'commons/app/app_initializer.dart';
import 'commons/environment/global_environment.dart';

final Logger _logger = Logger();
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: '.env');
  
  // Initialize global environment
  GlobalEnvironment.loadEnvironment();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Hive
  await Hive.initFlutter();

  // Open settings box for app configurations
  await Hive.openBox('settings');

  _logger.i('Frovo app starting...');

  // Run the app within ProviderScope for Riverpod
  runApp(
    ProviderScope(
      child: AppInitializer(navigatorKey: navigatorKey),
    ),
  );
}
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/services/local_storage_service.dart';
import 'features/auth/providers/user_role_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Firebase.initializeApp();
  print('Firebase initialized successfully');

  final localStorage = LocalStorageService();
  final role = await localStorage.getUserRole();

  LocalStorageService.setCachedRole(role);

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => ProviderScope(
        overrides: [
          userRoleProvider.overrideWithProvider(StateProvider((ref) => role)),
        ],
        child: const App(),
      ),
    ),
  );
}

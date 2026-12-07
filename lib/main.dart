import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/awaken_app.dart';
import 'core/preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = PreferencesStore(SharedPreferencesAsync());
  runApp(
    ProviderScope(
      overrides: [preferencesProvider.overrideWithValue(store)],
      child: const AwakenApp(),
    ),
  );
}

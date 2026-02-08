import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'data/keller_repository.dart';
import 'keller_store_scope.dart';
import 'state/keller_store.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cargar .env si existe (así usás SUPABASE_URL y SUPABASE_ANON_KEY del archivo)
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // Sin .env, se usan --dart-define si los pasaste
  }

  const urlFromDefine = String.fromEnvironment('SUPABASE_URL', defaultValue: '');
  const anonKeyFromDefine =
      String.fromEnvironment('SUPABASE_ANON_KEY', defaultValue: '');

  final url = (dotenv.env['SUPABASE_URL']?.trim().isNotEmpty == true)
      ? dotenv.env['SUPABASE_URL']!.trim()
      : urlFromDefine;
  final anonKey = (dotenv.env['SUPABASE_ANON_KEY']?.trim().isNotEmpty == true)
      ? dotenv.env['SUPABASE_ANON_KEY']!.trim()
      : anonKeyFromDefine;

  final hasCredentials = url.isNotEmpty && anonKey.isNotEmpty;

  if (hasCredentials) {
    await Supabase.initialize(url: url, anonKey: anonKey);
  } else {
    await Supabase.initialize(
      url: 'https://placeholder.supabase.co',
      anonKey: 'placeholder',
    );
  }
  final client = Supabase.instance.client;
  runApp(
    KellerStoreScope(
      notifier: KellerStore(KellerRepository(client)),
      child: KellerApp(hasSupabaseCredentials: hasCredentials),
    ),
  );
}

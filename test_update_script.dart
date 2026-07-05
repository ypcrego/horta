import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta/data/providers/supabase_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:horta/data/models/diary_entry.dart';
import 'package:horta/data/models/occurrence.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: const String.fromEnvironment('SUPABASE_URL'),
    anonKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),
  );
  final client = Supabase.instance.client;

  try {
    print('Testing Diary Update...');
    final entries = await client.from('diary_entries').select().limit(1);
    if (entries.isNotEmpty) {
      final id = entries.first['id'];
      print('Found entry: $id');
      await client.from('diary_entries').update({'observations': 'Test update'}).eq('id', id);
      print('Update successful');
    }
  } catch (e) {
    print('Update error: $e');
  }
}

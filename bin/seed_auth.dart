import 'dart:io';
import 'package:supabase/supabase.dart';

// Run this script using: dart run bin/seed_auth.dart
void main() async {
  print('🌱 Starting Auth Seed Process...');

  // Connect to the Supabase project
  final supabaseUrl = const String.fromEnvironment('SUPABASE_URL');
  final supabaseAnonKey = const String.fromEnvironment(
    'SUPABASE_SERVICE_ROLE_KEY',
  );

  if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
    print('❌ Error: Missing SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY.');
    print(
      'Make sure to run with: dart run --define SUPABASE_URL=... --define SUPABASE_SERVICE_ROLE_KEY=... bin/seed_auth.dart',
    );
    exit(1);
  }

  final client = SupabaseClient(supabaseUrl, supabaseAnonKey);

  try {
    print('👤 Creating Voluntario...');
    final volRes = await client.auth.signUp(
      email: 'voluntario@horta.org',
      password: '123456',
      data: {'name': 'João Silva'},
    );

    if (volRes.user != null) {
      print('✅ Voluntario created! ID: ${volRes.user!.id}');
      // Link to garden
      await client.from('garden_members').insert({
        'user_id': volRes.user!.id,
        'garden_id': '11111111-1111-1111-1111-111111111111',
        'role': 'volunteer',
        'status': 'active',
      });
      print('🌿 Voluntario linked to garden!');
    }

    print('\n👤 Creating Coordenador...');
    final coordRes = await client.auth.signUp(
      email: 'coordenador@horta.org',
      password: '123456',
      data: {'name': 'Ana Coordenadora'},
    );

    if (coordRes.user != null) {
      print('✅ Coordenador created! ID: ${coordRes.user!.id}');
      // Link to garden
      await client.from('garden_members').insert({
        'user_id': coordRes.user!.id,
        'garden_id': '11111111-1111-1111-1111-111111111111',
        'role': 'coordinator',
        'status': 'active',
      });
      print('🌿 Coordenador linked to garden!');
    }

    print('\n✨ Auth Seeding Complete! You can now log in.');
  } catch (e) {
    print('❌ Error seeding users: $e');
  }
}

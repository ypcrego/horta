import 'dart:io';
import 'package:supabase/supabase.dart';

/// Seed script for Supabase Authentication Users
/// 
/// Usage:
/// dart run --define SUPABASE_URL="<url>" --define SUPABASE_ANON_KEY="<key>" bin/seed_users.dart
///
/// Note: Ensure "Confirm email" is disabled in Supabase Dashboard -> Authentication -> Providers -> Email
/// before running this script, as it uses the client signUp method.
void main() async {
  stdout.writeln('Starting authentication seed process...');

  final supabaseUrl = const String.fromEnvironment('SUPABASE_URL');
  final supabaseAnonKey = const String.fromEnvironment('SUPABASE_ANON_KEY');

  if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
    stderr.writeln('Error: Missing SUPABASE_URL or SUPABASE_ANON_KEY environment variables.');
    stderr.writeln('Please provide them using the --define flag.');
    exit(1);
  }

  final client = SupabaseClient(supabaseUrl, supabaseAnonKey);
  const gardenId = '11111111-1111-1111-1111-111111111111';

  final usersToSeed = [
    {
      'email': 'voluntario@horta.org',
      'password': '123456',
      'name': 'João Silva',
      'role': 'volunteer'
    },
    {
      'email': 'coordenador@horta.org',
      'password': '123456',
      'name': 'Ana Coordenadora',
      'role': 'coordinator'
    }
  ];

  for (final user in usersToSeed) {
    stdout.writeln('Processing user: ${user['email']}...');
    
    try {
      final response = await client.auth.signUp(
        email: user['email']!,
        password: user['password']!,
        data: {'name': user['name']!},
      );

      if (response.user != null) {
        stdout.writeln('Successfully created user: ${response.user!.id}');

        await client.from('garden_members').insert({
          'user_id': response.user!.id,
          'garden_id': gardenId,
          'role': user['role'],
          'status': 'active'
        });
        
        stdout.writeln('Successfully linked user to garden.');
      }
    } catch (e) {
      stderr.writeln('Failed to seed user ${user['email']}: $e');
    }
  }

  stdout.writeln('Authentication seed process completed.');
  exit(0);
}

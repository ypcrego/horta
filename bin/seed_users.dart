import 'dart:io';
import 'package:supabase/supabase.dart';

/// Seed script for Supabase Authentication Users
/// 
/// Usage:
/// dart run --define SUPABASE_URL="<url>" --define SUPABASE_SERVICE_ROLE_KEY="<key>" bin/seed_users.dart
///
/// Uses the Supabase Admin API to safely insert mock users.
void main() async {
  stdout.writeln('Starting authentication seed process...');

  final supabaseUrl = const String.fromEnvironment('SUPABASE_URL');
  final serviceRoleKey = const String.fromEnvironment('SUPABASE_SERVICE_ROLE_KEY');

  if (supabaseUrl.isEmpty || serviceRoleKey.isEmpty) {
    stderr.writeln('====================================================');
    stderr.writeln('ERROR: Missing environment variables.');
    stderr.writeln('You must provide SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY.');
    stderr.writeln('Usage:');
    stderr.writeln('dart run --define SUPABASE_URL="<url>" --define SUPABASE_SERVICE_ROLE_KEY="<key>" bin/seed_users.dart');
    stderr.writeln('====================================================');
    exit(1);
  }

  final client = SupabaseClient(supabaseUrl, serviceRoleKey);
  const gardenId = '11111111-1111-1111-1111-111111111111';

  final usersToSeed = [
    {
      'id': '33333333-3333-3333-3333-333333333331',
      'email': 'ana.lima@email.com',
      'password': 'password123',
      'name': 'Ana Lima',
      'avatar_url': 'AL',
      'role': 'coordinator',
    },
    {
      'id': '33333333-3333-3333-3333-333333333332',
      'email': 'carlos.s@email.com',
      'password': 'password123',
      'name': 'Carlos Santos',
      'avatar_url': 'CS',
      'role': 'volunteer',
    },
    {
      'id': '33333333-3333-3333-3333-333333333333',
      'email': 'maria.souza@email.com',
      'password': 'password123',
      'name': 'Maria Souza',
      'avatar_url': 'MS',
      'role': 'volunteer',
    },
    {
      'id': '33333333-3333-3333-3333-333333333334',
      'email': 'pedro.costa@email.com',
      'password': 'password123',
      'name': 'Pedro Costa',
      'avatar_url': 'PC',
      'role': 'volunteer',
    },
    {
      'id': '33333333-3333-3333-3333-333333333335',
      'email': 'joao.ferreira@email.com',
      'password': 'password123',
      'name': 'João Ferreira',
      'avatar_url': 'JF',
      'role': 'volunteer',
    },
    {
      'id': '33333333-3333-3333-3333-333333333336',
      'email': 'joao.silva@email.com',
      'password': 'password123',
      'name': 'João Silva',
      'avatar_url': 'JS',
      'role': 'volunteer',
    },
    {
      'id': '33333333-3333-3333-3333-333333333337',
      'email': 'lucia.ramos@email.com',
      'password': 'password123',
      'name': 'Lúcia Ramos',
      'avatar_url': 'LR',
      'role': 'volunteer',
    },
    {
      'id': '33333333-3333-3333-3333-333333333338',
      'email': 'roberto.a@email.com',
      'password': 'password123',
      'name': 'Roberto Alves',
      'avatar_url': 'RA',
      'role': 'volunteer',
    },
  ];

  for (final user in usersToSeed) {
    stdout.writeln('Processing user: ${user['email']}...');
    
    try {
      final response = await client.auth.admin.createUser(AdminUserAttributes(
        email: user['email']!,
        password: user['password']!,
        emailConfirm: true,
        userMetadata: {
          'name': user['name'],
          'avatar_url': user['avatar_url'],
        },
      ));

      if (response.user != null) {
        stdout.writeln('Successfully created user: ${response.user!.id}');

        // Wait for trigger to insert into public.users, then assign to garden
        // A short delay might be needed if the trigger is async, but postgres triggers are synchronous within the transaction.
        
        final userRecords = await client.from('users').select('id').eq('email', user['email']!).limit(1);
        if (userRecords.isEmpty) {
          stderr.writeln('Warning: Could not find public.users record for ${user['email']}');
          continue;
        }

        final actualUserId = userRecords.first['id'];

        await client.from('garden_members').upsert({
          'user_id': actualUserId,
          'garden_id': gardenId,
          'role': user['role'],
          'status': 'active'
        });
        
        stdout.writeln('Successfully linked user to garden.');
      }
    } catch (e) {
      if (e.toString().contains('already registered') || e.toString().contains('already exists')) {
        stdout.writeln('User ${user['email']} already exists. Skipping creation.');
      } else {
        stderr.writeln('Failed to seed user ${user['email']}: $e');
      }
    }
  }

  stdout.writeln('Authentication seed process completed.');
  exit(0);
}

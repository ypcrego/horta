import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/user_record.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'users_provider.g.dart';

@riverpod
class Users extends _$Users {
  @override
  Future<List<UserRecord>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase
        .from('garden_members')
        .select('garden_id, role, status, join_date, users!inner (id, name, email, phone, avatar_url, last_access)')
        .eq('garden_id', gardenId);

    return (response as List<dynamic>).map((row) {
      final json = row as Map<String, dynamic>;
      final user = json['users'] as Map<String, dynamic>;

      return UserRecord(
        id: user['id'] as String,
        gardenId: json['garden_id'] as String,
        name: user['name'] as String,
        email: user['email'] as String,
        phone: user['phone'] as String? ?? '',
        role: UserRecordRole.values.firstWhere(
          (e) => e.name == json['role'],
          orElse: () => UserRecordRole.volunteer,
        ),
        status: UserRecordStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => UserRecordStatus.pending,
        ),
        joinDate: json['join_date'] != null ? DateTime.parse(json['join_date'] as String) : DateTime.now(),
        lastAccess: user['last_access'] != null ? DateTime.parse(user['last_access'] as String) : DateTime.now(),
        avatar: user['avatar_url'] as String? ?? '',
      );
    }).toList();
  }

  Future<void> addUser(UserRecord user) async {
    throw UnimplementedError('Cannot create users directly without Supabase Auth. Users must sign up.');
  }

  Future<void> updateUserRole(String id, UserRecordRole role) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;
    
    final supabase = ref.read(supabaseClientProvider);
    
    await supabase
        .from('garden_members')
        .update({'role': role.name})
        .match({'garden_id': gardenId, 'user_id': id});
        
    ref.invalidateSelf();
  }

  Future<void> toggleUserStatus(String id) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;
    
    final currentUsers = await future;
    final user = currentUsers.firstWhere((u) => u.id == id);
    
    final newStatus = user.status == UserRecordStatus.active
        ? UserRecordStatus.inactive
        : UserRecordStatus.active;
        
    final supabase = ref.read(supabaseClientProvider);
    await supabase
        .from('garden_members')
        .update({'status': newStatus.name})
        .match({'garden_id': gardenId, 'user_id': id});
        
    ref.invalidateSelf();
  }

  Future<void> deleteUser(String id) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;
    
    final supabase = ref.read(supabaseClientProvider);
    await supabase
        .from('garden_members')
        .delete()
        .match({'garden_id': gardenId, 'user_id': id});
        
    ref.invalidateSelf();
  }
}

enum UserRecordRole { coordinator, volunteer }

enum UserRecordStatus { active, inactive, pending }

class UserRecord {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRecordRole role;
  final UserRecordStatus status;
  final String joinDate;
  final String lastAccess;
  final String avatar;

  const UserRecord({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.status,
    required this.joinDate,
    required this.lastAccess,
    required this.avatar,
  });

  UserRecord copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    UserRecordRole? role,
    UserRecordStatus? status,
    String? joinDate,
    String? lastAccess,
    String? avatar,
  }) {
    return UserRecord(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      status: status ?? this.status,
      joinDate: joinDate ?? this.joinDate,
      lastAccess: lastAccess ?? this.lastAccess,
      avatar: avatar ?? this.avatar,
    );
  }
}

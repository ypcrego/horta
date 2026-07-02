enum UserRole { volunteer, coordinator }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String avatarUrl;
  final String avatar;
  final String? password;
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl = '',
    this.avatar = '',
    this.password,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    UserRole? role,
    String? avatarUrl,
    String? avatar,
    String? password,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      avatar: avatar ?? this.avatar,
      password: password ?? this.password,
    );
  }
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/user_record.dart';

part 'users_provider.g.dart';

const _initialUsers = [
  UserRecord(
    id: '1',
    name: 'Ana Lima',
    email: 'ana.lima@email.com',
    phone: '(11) 99234-5678',
    role: UserRecordRole.coordinator,
    status: UserRecordStatus.active,
    joinDate: '10/03/2025',
    lastAccess: 'Hoje',
    avatar: 'AL',
    gardenId: 'horta-da-vila',
  ),
  UserRecord(
    id: '2',
    name: 'Carlos Santos',
    email: 'carlos.s@email.com',
    phone: '(11) 98765-4321',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.active,
    joinDate: '15/06/2025',
    lastAccess: 'Ontem',
    avatar: 'CS',
    gardenId: 'horta-da-vila',
  ),
  UserRecord(
    id: '3',
    name: 'Maria Souza',
    email: 'maria.souza@email.com',
    phone: '(11) 97654-3210',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.active,
    joinDate: '22/08/2025',
    lastAccess: '08/06/2026',
    avatar: 'MC',
    gardenId: 'horta-da-vila',
  ),
  UserRecord(
    id: '4',
    name: 'Pedro Costa',
    email: 'pedro.costa@email.com',
    phone: '(11) 96543-2109',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.active,
    joinDate: '05/10/2025',
    lastAccess: 'Hoje',
    avatar: 'PC',
    gardenId: 'horta-da-vila',
  ),
  UserRecord(
    id: '5',
    name: 'João Ferreira',
    email: 'joao.ferreira@email.com',
    phone: '(11) 95432-1098',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.active,
    joinDate: '18/01/2026',
    lastAccess: '06/06/2026',
    avatar: 'JF',
    gardenId: 'horta-da-vila',
  ),
  UserRecord(
    id: '6',
    name: 'Lúcia Ramos',
    email: 'lucia.ramos@email.com',
    phone: '(11) 94321-0987',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.pending,
    joinDate: '01/06/2026',
    lastAccess: 'Nunca',
    avatar: 'LR',
    gardenId: 'horta-da-vila',
  ),
  UserRecord(
    id: '7',
    name: 'Roberto Alves',
    email: 'roberto.a@email.com',
    phone: '(11) 93210-9876',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.inactive,
    joinDate: '12/04/2025',
    lastAccess: '10/01/2026',
    avatar: 'RA',
    gardenId: 'horta-da-vila',
  ),
];

@riverpod
class Users extends _$Users {
  @override
  List<UserRecord> build() {
    return _initialUsers;
  }

  void addUser(UserRecord user) {
    state = [user, ...state];
  }

  void updateUserRole(String id, UserRecordRole role) {
    state = [
      for (final u in state)
        if (u.id == id) u.copyWith(role: role) else u,
    ];
  }

  void toggleUserStatus(String id) {
    state = [
      for (final u in state)
        if (u.id == id)
          u.copyWith(
            status: u.status == UserRecordStatus.active
                ? UserRecordStatus.inactive
                : UserRecordStatus.active,
          )
        else
          u,
    ];
  }

  void deleteUser(String id) {
    state = state.where((u) => u.id != id).toList();
  }
}

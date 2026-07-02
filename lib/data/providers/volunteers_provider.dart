import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'volunteers_provider.g.dart';

class VolunteerBadge {
  final String label;
  final String icon;
  final Color backgroundColor;
  final Color textColor;

  const VolunteerBadge({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.textColor,
  });
}

class VolunteerActivity {
  final String date;
  final String action;

  const VolunteerActivity({required this.date, required this.action});
}

class Volunteer {
  final String id;
  final String name;
  final String role;
  final String email;
  final String phone;
  final int totalHours;
  final int monthHours;
  final int monthTarget;
  final String lastPresence;
  final int events;
  final int tasks;
  final String joinDate;
  final List<VolunteerBadge> badges;
  final List<VolunteerActivity> recentActivity;

  const Volunteer({
    required this.id,
    required this.name,
    required this.role,
    required this.email,
    required this.phone,
    required this.totalHours,
    required this.monthHours,
    required this.monthTarget,
    required this.lastPresence,
    required this.events,
    required this.tasks,
    required this.joinDate,
    this.badges = const [],
    this.recentActivity = const [],
  });

  Volunteer copyWith({
    String? id,
    String? name,
    String? role,
    String? email,
    String? phone,
    int? totalHours,
    int? monthHours,
    int? monthTarget,
    String? lastPresence,
    int? events,
    int? tasks,
    String? joinDate,
    List<VolunteerBadge>? badges,
    List<VolunteerActivity>? recentActivity,
  }) {
    return Volunteer(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      totalHours: totalHours ?? this.totalHours,
      monthHours: monthHours ?? this.monthHours,
      monthTarget: monthTarget ?? this.monthTarget,
      lastPresence: lastPresence ?? this.lastPresence,
      events: events ?? this.events,
      tasks: tasks ?? this.tasks,
      joinDate: joinDate ?? this.joinDate,
      badges: badges ?? this.badges,
      recentActivity: recentActivity ?? this.recentActivity,
    );
  }
}

final _initialVolunteers = [
  const Volunteer(
    id: '1',
    name: 'Ana Lima',
    role: 'Plantio & Irrigação',
    email: 'ana@horta.org',
    phone: '(11) 9 8765-4321',
    totalHours: 128,
    monthHours: 22,
    monthTarget: 20,
    lastPresence: '10/06/2026',
    events: 34,
    tasks: 67,
    joinDate: 'Mar 2025',
    badges: [
      VolunteerBadge(
        label: '50 tarefas',
        icon: '✅',
        backgroundColor: Color(0xFFDCFCE7),
        textColor: Color(0xFF15803D),
      ),
      VolunteerBadge(
        label: '1 ano ativo',
        icon: '🌱',
        backgroundColor: Color(0xFFCCFBF1),
        textColor: Color(0xFF0F766E),
      ),
      VolunteerBadge(
        label: 'Plantadora Expert',
        icon: '🌿',
        backgroundColor: Color(0xFFD1FAE5),
        textColor: Color(0xFF047857),
      ),
    ],
    recentActivity: [
      VolunteerActivity(
        date: '10/06',
        action: 'Concluiu irrigação do Canteiro 3',
      ),
      VolunteerActivity(
        date: '07/06',
        action: 'Participou do Mutirão de Plantio',
      ),
      VolunteerActivity(
        date: '05/06',
        action: 'Registrou pragas no Canteiro 6',
      ),
    ],
  ),
  const Volunteer(
    id: '2',
    name: 'Carlos Santos',
    role: 'Colheita & Adubação',
    email: 'carlos@horta.org',
    phone: '(11) 9 7654-3210',
    totalHours: 95,
    monthHours: 18,
    monthTarget: 20,
    lastPresence: '09/06/2026',
    events: 28,
    tasks: 51,
    joinDate: 'Jun 2025',
    badges: [
      VolunteerBadge(
        label: '25 colheitas',
        icon: '🌾',
        backgroundColor: Color(0xFFFEF3C7),
        textColor: Color(0xFFB45309),
      ),
      VolunteerBadge(
        label: '10 mutirões',
        icon: '👥',
        backgroundColor: Color(0xFFDBEAFE),
        textColor: Color(0xFF1D4ED8),
      ),
    ],
    recentActivity: [
      VolunteerActivity(
        date: '09/06',
        action: 'Colheita de tomates cereja — Canteiro 3',
      ),
      VolunteerActivity(
        date: '07/06',
        action: 'Aplicou adubo orgânico — Canteiro 5',
      ),
    ],
  ),
  const Volunteer(
    id: '3',
    name: 'Maria Souza',
    role: 'Educação & Documentação',
    email: 'maria@horta.org',
    phone: '(11) 9 6543-2109',
    totalHours: 74,
    monthHours: 12,
    monthTarget: 20,
    lastPresence: '08/06/2026',
    events: 21,
    tasks: 38,
    joinDate: 'Ago 2025',
    badges: [
      VolunteerBadge(
        label: 'Educadora',
        icon: '📚',
        backgroundColor: Color(0xFFF3E8FF),
        textColor: Color(0xFF7E22CE),
      ),
    ],
    recentActivity: [
      VolunteerActivity(
        date: '08/06',
        action: 'Adicionou registro no Diário Agrícola',
      ),
      VolunteerActivity(
        date: '05/06',
        action: 'Limpou as ferramentas do depósito',
      ),
    ],
  ),
  const Volunteer(
    id: '4',
    name: 'Pedro Costa',
    role: 'Manutenção Geral',
    email: 'pedro@horta.org',
    phone: '(11) 9 5432-1098',
    totalHours: 61,
    monthHours: 15,
    monthTarget: 20,
    lastPresence: '10/06/2026',
    events: 18,
    tasks: 30,
    joinDate: 'Out 2025',
    badges: [
      VolunteerBadge(
        label: 'Iniciante',
        icon: '🌱',
        backgroundColor: Color(0xFFF1F5F9),
        textColor: Color(0xFF334155),
      ),
    ],
    recentActivity: [
      VolunteerActivity(
        date: '10/06',
        action: 'Confirmou presença no Mutirão de 14/06',
      ),
      VolunteerActivity(
        date: '09/06',
        action: 'Transplante de mudas de alface — Canteiro 2',
      ),
    ],
  ),
  const Volunteer(
    id: '5',
    name: 'João Ferreira',
    role: 'Plantio & Sementes',
    email: 'joao@horta.org',
    phone: '',
    totalHours: 42,
    monthHours: 8,
    monthTarget: 20,
    lastPresence: '06/06/2026',
    events: 12,
    tasks: 22,
    joinDate: 'Jan 2026',
    badges: [],
    recentActivity: [
      VolunteerActivity(
        date: '06/06',
        action: 'Preparou canteiro para novas mudas',
      ),
      VolunteerActivity(
        date: '03/06',
        action: 'Participou do Mutirão de Plantio',
      ),
    ],
  ),
];

@riverpod
class Volunteers extends _$Volunteers {
  @override
  List<Volunteer> build() {
    return _initialVolunteers;
  }

  void addVolunteer(Volunteer v) {
    state = [...state, v];
  }

  void updateVolunteer(Volunteer v) {
    state = [
      for (final curr in state)
        if (curr.id == v.id) v else curr,
    ];
  }

  void deleteVolunteer(String id) {
    state = state.where((v) => v.id != id).toList();
  }
}

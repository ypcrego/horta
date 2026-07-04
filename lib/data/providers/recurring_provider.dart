import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/recurring_activity.dart';

class RecurringNotifier extends Notifier<List<RecurringActivity>> {
  @override
  List<RecurringActivity> build() {
    return _initialActivities;
  }

  void addActivity(RecurringActivity activity) {
    state = [...state, activity];
  }

  void updateActivity(RecurringActivity updatedActivity) {
    state = [
      for (final activity in state)
        if (activity.id == updatedActivity.id) updatedActivity else activity,
    ];
  }

  void deleteActivity(String id) {
    state = state.where((activity) => activity.id != id).toList();
  }

  void toggleActive(String id) {
    state = [
      for (final activity in state)
        if (activity.id == id)
          activity.copyWith(active: !activity.active)
        else
          activity,
    ];
  }
}

final recurringProvider =
    NotifierProvider<RecurringNotifier, List<RecurringActivity>>(() {
      return RecurringNotifier();
    });

const _initialActivities = [
  RecurringActivity(
    id: '1',
    gardenId: 'mock-garden-1',
    title: 'Irrigação dos canteiros 1-4',
    category: ActivityCategory.irrigacao,
    frequency: Frequency.diaria,
    weekdays: [
      Weekday.seg,
      Weekday.ter,
      Weekday.qua,
      Weekday.qui,
      Weekday.sex,
      Weekday.sab,
    ],
    time: '07:00',
    duration: '45 min',
    volunteer: 'Ana Lima',
    location: 'Canteiros 1-4',
    active: true,
    nextOccurrence: 'Amanhã, 07:00',
    lastDone: 'Hoje, 07:00',
    notes: 'Verificar umidade do solo antes de iniciar.',
  ),
  RecurringActivity(
    id: '2',
    gardenId: 'mock-garden-1',
    title: 'Irrigação dos canteiros 5-8',
    category: ActivityCategory.irrigacao,
    frequency: Frequency.diaria,
    weekdays: [
      Weekday.seg,
      Weekday.ter,
      Weekday.qua,
      Weekday.qui,
      Weekday.sex,
      Weekday.sab,
    ],
    time: '07:45',
    duration: '45 min',
    volunteer: 'Carlos Santos',
    location: 'Canteiros 5-8',
    active: true,
    nextOccurrence: 'Amanhã, 07:45',
    lastDone: 'Hoje, 07:45',
    notes: 'Canteiro 6 precisa de mais água (solo argiloso).',
  ),
  RecurringActivity(
    id: '3',
    gardenId: 'mock-garden-1',
    title: 'Limpeza dos corredores',
    category: ActivityCategory.limpeza,
    frequency: Frequency.semanal,
    weekdays: [Weekday.sab],
    time: '09:00',
    duration: '1h 30min',
    volunteer: 'Maria Souza',
    location: 'Área geral da horta',
    active: true,
    nextOccurrence: 'Sáb 13/06, 09:00',
    lastDone: 'Sáb 06/06',
    notes: 'Incluir limpeza da área de compostagem.',
  ),
  RecurringActivity(
    id: '4',
    gardenId: 'mock-garden-1',
    title: 'Adubação orgânica',
    category: ActivityCategory.adubacao,
    frequency: Frequency.quinzenal,
    weekdays: [Weekday.qua],
    time: '08:00',
    duration: '2h',
    volunteer: 'Carlos Santos',
    location: 'Todos os canteiros',
    active: true,
    nextOccurrence: 'Qua 17/06, 08:00',
    lastDone: 'Qua 03/06',
    notes: 'Usar composto maduro do próprio sistema.',
  ),
  RecurringActivity(
    id: '5',
    gardenId: 'mock-garden-1',
    title: 'Monitoramento de pragas',
    category: ActivityCategory.monitoramento,
    frequency: Frequency.semanal,
    weekdays: [Weekday.ter, Weekday.sex],
    time: '08:30',
    duration: '30 min',
    volunteer: 'Ana Lima',
    location: 'Todos os canteiros',
    active: true,
    nextOccurrence: 'Sex 12/06, 08:30',
    lastDone: 'Ter 09/06',
    notes: 'Registrar qualquer ocorrência no diário agrícola.',
  ),
  RecurringActivity(
    id: '6',
    gardenId: 'mock-garden-1',
    title: 'Manutenção e limpeza das ferramentas',
    category: ActivityCategory.manutencao,
    frequency: Frequency.mensal,
    weekdays: [Weekday.seg],
    time: '09:00',
    duration: '2h',
    volunteer: 'Pedro Costa',
    location: 'Depósito',
    active: true,
    nextOccurrence: 'Seg 06/07, 09:00',
    lastDone: 'Seg 09/06',
    notes: 'Verificar necessidade de substituição de peças.',
  ),
  RecurringActivity(
    id: '7',
    gardenId: 'mock-garden-1',
    title: 'Colheita de ervas aromáticas',
    category: ActivityCategory.colheita,
    frequency: Frequency.semanal,
    weekdays: [Weekday.qua, Weekday.sab],
    time: '08:00',
    duration: '1h',
    volunteer: 'Ana Lima',
    location: 'Canteiro 7',
    active: false,
    nextOccurrence: '—',
    lastDone: 'Sáb 06/06',
    notes: 'Temporariamente pausada. Canteiro em período de crescimento.',
  ),
];

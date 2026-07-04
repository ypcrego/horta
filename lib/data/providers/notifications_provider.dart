import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/static_notification.dart';

part 'notifications_provider.g.dart';

const _initialStaticNotifications = [
  StaticNotification(
    id: 's1',
    gardenId: 'g1',
    level: NotificationLevel.urgent,
    title: 'Estoque crítico: Sementes de cenoura',
    description: 'Apenas 2 pacotes restantes. Mínimo recomendado: 5 pacotes.',
    time: '1h atrás',
    category: NotificationCategory.inventory,
  ),
  StaticNotification(
    id: 's2',
    gardenId: 'g1',
    level: NotificationLevel.urgent,
    title: 'Tarefa vencida: Poda das árvores frutíferas',
    description:
        'Responsável: João Ferreira. Data limite era 08/06/2026. Não iniciada.',
    time: '2h atrás',
    category: NotificationCategory.task,
  ),
  StaticNotification(
    id: 's3',
    gardenId: 'g1',
    level: NotificationLevel.warning,
    title: 'Mutirão de 14/06 — confirmações insuficientes',
    description: '5 vagas em aberto de 20. Faltam 2 dias para o evento.',
    time: '3h atrás',
    category: NotificationCategory.event,
  ),
  StaticNotification(
    id: 's4',
    gardenId: 'g1',
    level: NotificationLevel.warning,
    title: 'Estoque baixo: Sementes de tomate',
    description:
        '3 pacotes restantes (mínimo: 4). Repor antes do próximo ciclo.',
    time: '5h atrás',
    category: NotificationCategory.inventory,
  ),
  StaticNotification(
    id: 's5',
    gardenId: 'g1',
    level: NotificationLevel.info,
    title: 'João Ferreira completou 40 horas voluntárias',
    description:
        'Marco importante atingido! Considere reconhecer a contribuição.',
    time: '1 dia atrás',
    category: NotificationCategory.volunteer,
  ),
  StaticNotification(
    id: 's6',
    gardenId: 'g1',
    level: NotificationLevel.info,
    title: 'Relatório mensal disponível',
    description:
        'Dados de maio consolidados: 70kg colhidos, 35 voluntários ativos.',
    time: '2 dias atrás',
    category: NotificationCategory.botanical,
  ),
];

@riverpod
class Notifications extends _$Notifications {
  @override
  List<StaticNotification> build() {
    return _initialStaticNotifications;
  }

  void resolve(String id) {
    state = [
      for (final n in state)
        if (n.id == id) n.copyWith(resolved: true) else n,
    ];
  }

  void remove(String id) {
    state = state.where((n) => n.id != id).toList();
  }

  void resolveAll() {
    state = [for (final n in state) n.copyWith(resolved: true)];
  }
}

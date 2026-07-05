import 'dart:io';
import 'dart:convert';
import 'package:horta_app/data/seed/seed_data.dart';
import 'package:horta_app/data/models/plot_cycle.dart';
import 'package:horta_app/data/models/user_record.dart';
import 'package:horta_app/data/models/recurring_activity.dart';
import 'package:horta_app/data/models/forum_message.dart';
import 'package:horta_app/data/models/static_notification.dart';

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
    volunteerId: 'Ana Lima',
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
    volunteerId: 'Carlos Santos',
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
    volunteerId: 'Maria Souza',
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
    volunteerId: 'Carlos Santos',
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
    volunteerId: 'Ana Lima',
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
    volunteerId: 'Pedro Costa',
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
    volunteerId: 'Ana Lima',
    location: 'Canteiro 7',
    active: false,
    nextOccurrence: '—',
    lastDone: 'Sáb 06/06',
    notes: 'Temporariamente pausada. Canteiro em período de crescimento.',
  ),
];

final _initialForumMessages = [
  const ForumMessage(
    id: '1',
    gardenId: 'mock_garden_1',
    author: 'Maria Santos',
    content:
        'Pessoal, alguém tem dicas para controlar pulgões naturalmente? Estou tendo problemas no canteiro de alfaces.',
    timestamp: 'Há 2 horas',
    likes: 5,
    replies: 3,
    isLiked: false,
  ),
  const ForumMessage(
    id: '2',
    gardenId: 'mock_garden_1',
    author: 'Carlos Mendes',
    content:
        'Ótima colheita de tomates hoje! Conseguimos 8kg. Obrigado a todos que ajudaram no cuidado! 🍅',
    timestamp: 'Há 4 horas',
    likes: 12,
    replies: 7,
    isLiked: true,
  ),
  const ForumMessage(
    id: '3',
    gardenId: 'mock_garden_1',
    author: 'Ana Lima',
    content:
        'Lembrete: Amanhã tem oficina de compostagem às 14h. Não percam!',
    timestamp: 'Há 6 horas',
    likes: 8,
    replies: 2,
    isLiked: false,
  ),
  const ForumMessage(
    id: '4',
    gardenId: 'mock_garden_1',
    author: 'Pedro Costa',
    content:
        'Alguém sabe quando é a próxima entrega de adubo orgânico? Preciso programar a adubação.',
    timestamp: 'Ontem',
    likes: 3,
    replies: 5,
    isLiked: false,
  ),
  const ForumMessage(
    id: '5',
    gardenId: 'mock_garden_1',
    author: 'João Silva',
    content:
        'Terminei de instalar o novo sistema de irrigação no canteiro 3. Agora está automatizado!',
    timestamp: 'Ontem',
    likes: 15,
    replies: 4,
    isLiked: true,
  ),
].reversed.toList();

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

const _initialUsers = [
  UserRecord(
    id: '1',
    gardenId: 'default',
    name: 'Ana Lima',
    email: 'ana.lima@email.com',
    phone: '(11) 99234-5678',
    role: UserRecordRole.coordinator,
    status: UserRecordStatus.active,
    joinDate: '10/03/2025',
    lastAccess: 'Hoje',
    avatar: 'AL',
  ),
  UserRecord(
    id: '2',
    gardenId: 'default',
    name: 'Carlos Santos',
    email: 'carlos.s@email.com',
    phone: '(11) 98765-4321',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.active,
    joinDate: '15/06/2025',
    lastAccess: 'Ontem',
    avatar: 'CS',
  ),
  UserRecord(
    id: '3',
    gardenId: 'default',
    name: 'Maria Souza',
    email: 'maria.souza@email.com',
    phone: '(11) 97654-3210',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.active,
    joinDate: '22/08/2025',
    lastAccess: '08/06/2026',
    avatar: 'MS',
  ),
  UserRecord(
    id: '4',
    gardenId: 'default',
    name: 'Pedro Costa',
    email: 'pedro.costa@email.com',
    phone: '(11) 96543-2109',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.active,
    joinDate: '05/10/2025',
    lastAccess: 'Hoje',
    avatar: 'PC',
  ),
  UserRecord(
    id: '5',
    gardenId: 'default',
    name: 'João Ferreira',
    email: 'joao.ferreira@email.com',
    phone: '(11) 95432-1098',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.active,
    joinDate: '18/01/2026',
    lastAccess: '06/06/2026',
    avatar: 'JF',
  ),
  UserRecord(
    id: '6',
    gardenId: 'default',
    name: 'Lúcia Ramos',
    email: 'lucia.ramos@email.com',
    phone: '(11) 94321-0987',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.pending,
    joinDate: '01/06/2026',
    lastAccess: 'Nunca',
    avatar: 'LR',
  ),
  UserRecord(
    id: '7',
    gardenId: 'default',
    name: 'Roberto Alves',
    email: 'roberto.a@email.com',
    phone: '(11) 93210-9876',
    role: UserRecordRole.volunteer,
    status: UserRecordStatus.inactive,
    joinDate: '12/04/2025',
    lastAccess: '10/01/2026',
    avatar: 'RA',
  ),
];

final _initialPlotCycles = [
  const PlotCycle(
    id: '1',
    gardenId: 'default',
    plotId: 'Canteiro 1',
    catalogId: 'Alface crespa',
    stage: PlotStage.colheita,
    plantedDate: '15/04/2026',
    estimatedHarvest: '15/06/2026',
    progress: 90,
    volunteerId: 'Ana Lima',
    notes: 'Pronta para colheita nos próximos dias.',
  ),
  const PlotCycle(
    id: '2',
    gardenId: 'default',
    plotId: 'Canteiro 2',
    catalogId: 'Tomate cereja',
    stage: PlotStage.crescimento,
    plantedDate: '01/05/2026',
    estimatedHarvest: '01/08/2026',
    progress: 55,
    volunteerId: 'Carlos Santos',
    notes: 'Flores surgindo. Irrigar com frequência.',
  ),
  const PlotCycle(
    id: '3',
    gardenId: 'default',
    plotId: 'Canteiro 3',
    catalogId: 'Cenoura Nantes',
    stage: PlotStage.plantio,
    plantedDate: '05/06/2026',
    estimatedHarvest: '05/09/2026',
    progress: 10,
    volunteerId: 'Pedro Costa',
    notes: 'Semeado recentemente. Acompanhar germinação.',
  ),
  const PlotCycle(
    id: '4',
    gardenId: 'default',
    plotId: 'Canteiro 4',
    catalogId: 'Coentro',
    stage: PlotStage.colheita,
    plantedDate: '10/04/2026',
    estimatedHarvest: '10/06/2026',
    progress: 95,
    volunteerId: 'Ana Lima',
    notes: 'Colheita urgente antes do florescimento.',
  ),
  const PlotCycle(
    id: '5',
    gardenId: 'default',
    plotId: 'Canteiro 5',
    catalogId: 'Brócolis',
    stage: PlotStage.crescimento,
    plantedDate: '20/04/2026',
    estimatedHarvest: '20/07/2026',
    progress: 60,
    volunteerId: 'Maria Souza',
    notes: 'Desenvolvimento saudável. Monitorar pragas.',
  ),
  const PlotCycle(
    id: '6',
    gardenId: 'default',
    plotId: 'Canteiro 6',
    catalogId: 'Rúcula',
    stage: PlotStage.preparo,
    plantedDate: '—',
    estimatedHarvest: '20/07/2026',
    progress: 5,
    volunteerId: 'João Ferreira',
    notes: 'Solo em processo de calagem e adubação.',
  ),
  const PlotCycle(
    id: '7',
    gardenId: 'default',
    plotId: 'Canteiro 7',
    catalogId: 'Couve manteiga',
    stage: PlotStage.crescimento,
    plantedDate: '01/04/2026',
    estimatedHarvest: 'Contínua',
    progress: 70,
    volunteerId: 'Carlos Santos',
    notes: 'Colheita folha a folha. Planta perene.',
  ),
  const PlotCycle(
    id: '8',
    gardenId: 'default',
    plotId: 'Canteiro 8',
    catalogId: '(vazio)',
    stage: PlotStage.pousio,
    plantedDate: '—',
    estimatedHarvest: 'Jul 2026',
    progress: 0,
    volunteerId: '—',
    notes: 'Aguardando novo ciclo.',
  ),
];

void main() {
  final buffer = StringBuffer();
  buffer.writeln('-- Auto-generated seed file');
  buffer.writeln();

  String generateInsert(String table, List<Map<String, dynamic>> items) {
    if (items.isEmpty) return '';
    final sb = StringBuffer();
    sb.writeln('-- Table: $table');
    for (var item in items) {
      if (!item.containsKey('garden_id') || item['garden_id'] == null || item['garden_id'].toString().isEmpty || item['garden_id'] == 'default' || item['garden_id'].toString().startsWith('mock') || item['garden_id'].toString().startsWith('garden_1') || item['garden_id'].toString().startsWith('g1') || item['garden_id'] == 'global-garden-1') {
        item['garden_id'] = '11111111-1111-1111-1111-111111111111';
      }

      final userMap = {
        'Ana Lima': '33333333-3333-3333-3333-333333333331',
        'Carlos Santos': '33333333-3333-3333-3333-333333333332',
        'Maria Souza': '33333333-3333-3333-3333-333333333333',
        'Pedro Costa': '33333333-3333-3333-3333-333333333334',
        'João Ferreira': '33333333-3333-3333-3333-333333333335',
        'João Silva': '33333333-3333-3333-3333-333333333336',
        'Lúcia Ramos': '33333333-3333-3333-3333-333333333337',
        'Roberto Alves': '33333333-3333-3333-3333-333333333338',
      };

      final plotMap = {
        'Canteiro 1': '44444444-4444-4444-4444-444444444441',
        'Canteiro 2': '44444444-4444-4444-4444-444444444442',
        'Canteiro 3': '44444444-4444-4444-4444-444444444443',
        'Canteiro 4': '44444444-4444-4444-4444-444444444444',
        'Canteiro 5': '44444444-4444-4444-4444-444444444445',
        'Canteiro 6': '44444444-4444-4444-4444-444444444446',
        'Canteiro 7': '44444444-4444-4444-4444-444444444447',
        'Canteiro 8': '44444444-4444-4444-4444-444444444448',
        '1': '44444444-4444-4444-4444-444444444441',
        '2': '44444444-4444-4444-4444-444444444442',
        '3': '44444444-4444-4444-4444-444444444443',
        '4': '44444444-4444-4444-4444-444444444444',
        '5': '44444444-4444-4444-4444-444444444445',
        '6': '44444444-4444-4444-4444-444444444446',
        '7': '44444444-4444-4444-4444-444444444447',
        '8': '44444444-4444-4444-4444-444444444448',
      };

      final catalogMap = {
        'Alface crespa': '55555555-5555-5555-5555-555555555551',
        'Tomate cereja': '55555555-5555-5555-5555-555555555552',
        'Cenoura Nantes': '55555555-5555-5555-5555-555555555553',
        'Coentro': '55555555-5555-5555-5555-555555555554',
        'Brócolis': '55555555-5555-5555-5555-555555555555',
        'Rúcula': '55555555-5555-5555-5555-555555555556',
        'Couve manteiga': '55555555-5555-5555-5555-555555555557',
        'Composto': '55555555-5555-5555-5555-555555555558',
        'c1': '55555555-5555-5555-5555-555555555551',
        'c2': '55555555-5555-5555-5555-555555555552',
        'c3': '55555555-5555-5555-5555-555555555553',
        'c4': '55555555-5555-5555-5555-555555555554',
        'c5': '55555555-5555-5555-5555-555555555555',
        'c6': '55555555-5555-5555-5555-555555555556',
        'c7': '55555555-5555-5555-5555-555555555557',
        'c_compost': '55555555-5555-5555-5555-555555555558',
      };

      final toolMap = {
        '1': '66666666-6666-6666-6666-666666666661',
        '2': '66666666-6666-6666-6666-666666666662',
        '3': '66666666-6666-6666-6666-666666666663',
        '4': '66666666-6666-6666-6666-666666666664',
        '5': '66666666-6666-6666-6666-666666666665',
        '6': '66666666-6666-6666-6666-666666666666',
        '7': '66666666-6666-6666-6666-666666666667',
        '8': '66666666-6666-6666-6666-666666666668',
      };

      void remapKey(String oldKey, String newKey, [Map<String, String>? dict]) {
        if (item.containsKey(oldKey)) {
          final val = item.remove(oldKey);
          if (val != null && val != '—' && val.toString().trim() != '') {
            if (dict != null) {
              if (dict.containsKey(val)) {
                item[newKey] = dict[val];
              }
            } else {
              item[newKey] = val;
            }
          }
        }
      }

      // Remove IDs to let PostgreSQL generate UUIDs
      if (table != 'botanical_catalog' && table != 'plots' && table != 'tools') {
        item.remove('id');
      } else if (table == 'tools') {
        remapKey('id', 'id', toolMap);
      }

      // Remove columns that do not match the Supabase schema or remap to UUIDs
      if (table == 'diary_entries') {
        remapKey('plot_number', 'plot_id', plotMap);
        remapKey('plot_id', 'plot_id', plotMap);
        remapKey('author', 'author_id', userMap);
        remapKey('author_id', 'author_id', userMap);
      } else if (table == 'occurrences') {
        remapKey('plot', 'plot_id', plotMap);
        remapKey('plot_id', 'plot_id', plotMap);
        remapKey('author', 'author_id', userMap);
        remapKey('author_id', 'author_id', userMap);
      } else if (table == 'events') {
        item.remove('confirmed_volunteers');
        item.remove('confirmed');
        remapKey('date', 'date');
        remapKey('time', 'time');
        // Schema has start_time
        item['start_time'] = '2026-06-14T09:00:00Z'; 
      } else if (table == 'tasks') {
        remapKey('volunteer', 'volunteer_id', userMap);
        remapKey('volunteer_id', 'volunteer_id', userMap);
        remapKey('plot', 'plot_id', plotMap);
        remapKey('plot_id', 'plot_id', plotMap);
        remapKey('due_date', 'due_date');
      } else if (table == 'inventory_requests') {
        remapKey('tool_id', 'tool_id', toolMap);
        item.remove('tool_name');
        remapKey('volunteer', 'volunteer_id', userMap);
        remapKey('volunteer_id', 'volunteer_id', userMap);
        remapKey('return_date', 'return_date');
        remapKey('requested_at', 'requested_at');
      } else if (table == 'tools') {
        remapKey('used_by', 'used_by_id', userMap);
        remapKey('used_by_id', 'used_by_id', userMap);
        remapKey('last_used', 'last_used');
      } else if (table == 'plot_cycles') {
        remapKey('plot', 'plot_id', plotMap);
        remapKey('plot_id', 'plot_id', plotMap);
        remapKey('plant', 'catalog_id', catalogMap);
        remapKey('catalog_id', 'catalog_id', catalogMap);
        remapKey('volunteer', 'volunteer_id', userMap);
        remapKey('volunteer_id', 'volunteer_id', userMap);
        remapKey('planted_date', 'planted_date');
        remapKey('estimated_harvest', 'estimated_harvest');
      } else if (table == 'recurring_activities') {
        remapKey('volunteer', 'volunteer_id', userMap);
        remapKey('volunteer_id', 'volunteer_id', userMap);
        remapKey('next_occurrence', 'next_occurrence');
        remapKey('last_done', 'last_done');
      } else if (table == 'forum_messages') {
        remapKey('author', 'author_id', userMap);
        remapKey('author_id', 'author_id', userMap);
        remapKey('timestamp', 'created_at');
        item.remove('likes');
        item.remove('replies');
        item.remove('is_liked');
      } else if (table == 'notifications') {
        remapKey('time', 'created_at');
      } else if (table == 'seed_inventory') {
        item.remove('name');
        item.remove('season');
        remapKey('catalog_id', 'catalog_id', catalogMap);
      } else if (table == 'botanical_catalog') {
        item.remove('garden_id');
      } else if (table == 'users') {
        item.remove('garden_id');
        item.remove('join_date');
        item.remove('last_access');
        item.remove('role');
        item.remove('status');
        if (item.containsKey('avatar')) {
          item['avatar_url'] = item.remove('avatar');
        }
      }
      
      final keys = item.keys.join(', ');
      final values = item.values.map((v) {
        if (v == null) return 'NULL';
        if (v is String) {
          if (v == 'falta_agua') v = 'faltaAgua';
          if (v == 'in_progress') v = 'inProgress';
          if (v == 'blocked_progress') v = 'blockedProgress';
          if (v == 'missing_material') v = 'missingMaterial';
          if (v == 'needs_water') v = 'needsWater';
          if (v == 'pest_issue') v = 'pestIssue';
          if (v == 'ready_harvest') v = 'readyHarvest';
          if (v == 'in_use') v = 'inUse';
          
          if (v.startsWith('Ontem, ')) {
            final timeStr = (v as String).substring(7);
            v = '2026-06-13T$timeStr:00Z';
          } else if (v == 'Ontem') {
            v = '2026-06-13T00:00:00Z';
          } else if (v.startsWith('Hoje, ')) {
            final timeStr = (v as String).substring(6);
            v = '2026-06-14T$timeStr:00Z';
          } else if (v == 'Hoje') {
            v = '2026-06-14T00:00:00Z';
          } else if (RegExp(r'^\d{2}/\d{2}, \d{2}:\d{2}$').hasMatch(v as String)) {
            final parts = v.split(RegExp(r'[, ]+'));
            final dateParts = parts[0].split('/');
            final timeStr = parts[1];
            // Format: dd/mm, hh:mm -> 2026-mm-ddThh:mm:00Z
            v = '2026-${dateParts[1]}-${dateParts[0]}T$timeStr:00Z';
          } else if (RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(v as String)) {
            final parts = v.split('/');
            v = '${parts[2]}-${parts[1]}-${parts[0]}T00:00:00Z';
          } else if (RegExp(r'^\d{2}/\d{2}$').hasMatch(v as String)) {
            final parts = (v as String).split('/');
            v = '2026-${parts[1]}-${parts[0]}T00:00:00Z';
          }
          
          final escaped = (v as String).replaceAll("'", "''");
          return "'$escaped'";
        }
        if (v is List) {
          if (v.every((e) => e is String)) {
            final arrayContent = v.map((e) => '"$e"').join(',');
            return "'{$arrayContent}'";
          }
          final jsonStr = jsonEncode(v).replaceAll("'", "''");
          return "'$jsonStr'::jsonb";
        }
        if (v is Map) {
          final jsonStr = jsonEncode(v).replaceAll("'", "''");
          return "'$jsonStr'::jsonb";
        }
        return v.toString();
      }).join(', ');
      sb.writeln('INSERT INTO public.$table ($keys) VALUES ($values);');
    }
    sb.writeln();
    return sb.toString();
  }

  buffer.writeln("INSERT INTO public.gardens (id, name, is_public) VALUES ('11111111-1111-1111-1111-111111111111', 'Horta Comunitária Principal', true) ON CONFLICT DO NOTHING;");
  buffer.writeln();

  buffer.writeln('-- Table: auth.users');
  for (var user in _initialUsers) {
    final userMap = {
      '1': '33333333-3333-3333-3333-333333333331',
      '2': '33333333-3333-3333-3333-333333333332',
      '3': '33333333-3333-3333-3333-333333333333',
      '4': '33333333-3333-3333-3333-333333333334',
      '5': '33333333-3333-3333-3333-333333333335',
      '6': '33333333-3333-3333-3333-333333333336',
      '7': '33333333-3333-3333-3333-333333333337',
      '8': '33333333-3333-3333-3333-333333333338',
    };
    final uuid = userMap[user.id] ?? '33333333-3333-3333-3333-333333333331';
    final roleStr = user.role == UserRecordRole.coordinator ? 'coordinator' : 'volunteer';
    
    // Insert into auth.users (the trigger will copy it to public.users)
    buffer.writeln('''
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at) 
VALUES ('$uuid', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '${user.email}', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"${user.name}","avatar_url":"${user.avatar}"}', now(), now()) ON CONFLICT (id) DO NOTHING;
''');
  }

  buffer.writeln('-- Table: garden_members');
  for (var user in _initialUsers) {
    final userMap = {
      '1': '33333333-3333-3333-3333-333333333331',
      '2': '33333333-3333-3333-3333-333333333332',
      '3': '33333333-3333-3333-3333-333333333333',
      '4': '33333333-3333-3333-3333-333333333334',
      '5': '33333333-3333-3333-3333-333333333335',
      '6': '33333333-3333-3333-3333-333333333336',
      '7': '33333333-3333-3333-3333-333333333337',
      '8': '33333333-3333-3333-3333-333333333338',
    };
    final uuid = userMap[user.id] ?? '33333333-3333-3333-3333-333333333331';
    final roleStr = user.role == UserRecordRole.coordinator ? 'coordinator' : 'volunteer';
    buffer.writeln("INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '$uuid', '$roleStr', 'active') ON CONFLICT DO NOTHING;");
  }
  buffer.writeln();

  final botanicalCatalogRows = [
    {'id': '55555555-5555-5555-5555-555555555551', 'name': 'Alface crespa', 'season': 'Inverno'},
    {'id': '55555555-5555-5555-5555-555555555552', 'name': 'Tomate cereja', 'season': 'Verão'},
    {'id': '55555555-5555-5555-5555-555555555553', 'name': 'Cenoura Nantes', 'season': 'Outono'},
    {'id': '55555555-5555-5555-5555-555555555554', 'name': 'Coentro', 'season': 'Ano todo'},
    {'id': '55555555-5555-5555-5555-555555555555', 'name': 'Brócolis', 'season': 'Inverno'},
    {'id': '55555555-5555-5555-5555-555555555556', 'name': 'Rúcula', 'season': 'Inverno'},
    {'id': '55555555-5555-5555-5555-555555555557', 'name': 'Couve manteiga', 'season': 'Ano todo'},
    {'id': '55555555-5555-5555-5555-555555555558', 'name': 'Composto', 'season': 'N/A'},
  ];

  final plotRows = [
    {'id': '44444444-4444-4444-4444-444444444441', 'garden_id': '11111111-1111-1111-1111-111111111111', 'number': 1, 'status': 'healthy'},
    {'id': '44444444-4444-4444-4444-444444444442', 'garden_id': '11111111-1111-1111-1111-111111111111', 'number': 2, 'status': 'healthy'},
    {'id': '44444444-4444-4444-4444-444444444443', 'garden_id': '11111111-1111-1111-1111-111111111111', 'number': 3, 'status': 'healthy'},
    {'id': '44444444-4444-4444-4444-444444444444', 'garden_id': '11111111-1111-1111-1111-111111111111', 'number': 4, 'status': 'healthy'},
    {'id': '44444444-4444-4444-4444-444444444445', 'garden_id': '11111111-1111-1111-1111-111111111111', 'number': 5, 'status': 'healthy'},
    {'id': '44444444-4444-4444-4444-444444444446', 'garden_id': '11111111-1111-1111-1111-111111111111', 'number': 6, 'status': 'healthy'},
    {'id': '44444444-4444-4444-4444-444444444447', 'garden_id': '11111111-1111-1111-1111-111111111111', 'number': 7, 'status': 'healthy'},
    {'id': '44444444-4444-4444-4444-444444444448', 'garden_id': '11111111-1111-1111-1111-111111111111', 'number': 8, 'status': 'healthy'},
  ];

  buffer.write(generateInsert('botanical_catalog', botanicalCatalogRows));
  buffer.write(generateInsert('plots', plotRows));

  buffer.write(generateInsert('diary_entries', SeedData.initialDiaryEntries.map((e) => e.toJson()).toList()));
  buffer.write(generateInsert('occurrences', SeedData.initialOccurrences.map((e) => e.toJson()).toList()));
  buffer.write(generateInsert('events', SeedData.initialEvents.map((e) => e.toJson()).toList()));
  buffer.write(generateInsert('tasks', SeedData.initialTasks.map((e) => e.toJson()).toList()));
  buffer.write(generateInsert('tools', SeedData.initialTools.map((e) => e.toJson()).toList()));
  buffer.write(generateInsert('inventory_requests', SeedData.initialInventoryRequests.map((e) => e.toJson()).toList()));
  buffer.write(generateInsert('seed_inventory', SeedData.initialPlants.map((e) => e.toJson()).toList()));
  
  buffer.write(generateInsert('plot_cycles', _initialPlotCycles.map((e) => e.toJson()).cast<Map<String, dynamic>>().toList()));
  buffer.write(generateInsert('recurring_activities', _initialActivities.map((e) => e.toJson()).cast<Map<String, dynamic>>().toList()));
  buffer.write(generateInsert('forum_messages', _initialForumMessages.map((e) => e.toJson()).cast<Map<String, dynamic>>().toList()));
  buffer.write(generateInsert('notifications', _initialStaticNotifications.map((e) => e.toJson()).cast<Map<String, dynamic>>().toList()));
  
  // Ensure supabase directory exists
  final dir = Directory('supabase');
  if (!dir.existsSync()) {
    dir.createSync();
  }
  File('supabase/seed.sql').writeAsStringSync(buffer.toString());
  print('Seed generated successfully!');
}

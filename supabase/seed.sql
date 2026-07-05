-- Auto-generated seed file

INSERT INTO public.gardens (id, name, is_public) VALUES ('11111111-1111-1111-1111-111111111111', 'Horta Comunitária Principal', true) ON CONFLICT DO NOTHING;

-- Table: diary_entries
INSERT INTO public.diary_entries (garden_id, activity, observations, production_volume, date) VALUES ('11111111-1111-1111-1111-111111111111', 'irrigacao', 'Irrigação completa. Solo levemente seco. Uso de mangueira por 20 min.', NULL, '2026-06-14T07:45:00Z');
INSERT INTO public.diary_entries (garden_id, activity, observations, production_volume, date) VALUES ('11111111-1111-1111-1111-111111111111', 'colheita', 'Colheita de brócolis. Aprox. 2kg. Encaminhado para distribuição.', NULL, '2026-06-13T08:30:00Z');
INSERT INTO public.diary_entries (garden_id, activity, observations, production_volume, date) VALUES ('11111111-1111-1111-1111-111111111111', 'poda', 'Poda das ervas aromáticas — manjericão e hortelã. Material descartado.', NULL, '2026-06-08T09:00:00Z');

-- Table: occurrences
INSERT INTO public.occurrences (garden_id, type, severity, description, action, date, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'praga', 'high', 'Infestação de pulgões nas folhas do tomate. Colônias visíveis na parte inferior das folhas.', 'Aplicação de calda de alho diluída. Retornar em 3 dias para verificar.', '2026-06-14T08:00:00Z', false);
INSERT INTO public.occurrences (garden_id, type, severity, description, action, date, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'faltaAgua', 'medium', 'Solo muito seco. Plântulas de alface com sinais de murcha leve pela manhã.', 'Aumento da frequência de irrigação para 2x por dia por esta semana.', '2026-06-13T07:30:00Z', true);
INSERT INTO public.occurrences (garden_id, type, severity, description, action, date, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'doenca', 'medium', 'Manchas amarelas nas folhas do tomateiro. Possível requeima ou alternária.', '', '2026-06-09T09:15:00Z', false);

-- Table: events
INSERT INTO public.events (garden_id, title, location, capacity, type, description, start_time) VALUES ('11111111-1111-1111-1111-111111111111', 'Mutirão de Plantio', 'Canteiros 1-4', 20, 'plantio', 'Plantio coletivo de hortaliças da estação.', '2026-06-14T09:00:00Z');
INSERT INTO public.events (garden_id, title, location, capacity, type, description, start_time) VALUES ('11111111-1111-1111-1111-111111111111', 'Oficina de Compostagem', 'Área de Compostagem', 15, 'educacao', 'Aprendendo a fazer compostagem em casa.', '2026-06-14T09:00:00Z');
INSERT INTO public.events (garden_id, title, location, capacity, type, description, start_time) VALUES ('11111111-1111-1111-1111-111111111111', 'Colheita Coletiva', 'Canteiros 3, 5 e 7', 25, 'colheita', 'Colheita de tomates, alface e cenoura.', '2026-06-14T09:00:00Z');
INSERT INTO public.events (garden_id, title, location, capacity, type, description, start_time) VALUES ('11111111-1111-1111-1111-111111111111', 'Reunião de Planejamento', 'Sede da Horta', 10, 'reuniao', 'Planejamento das atividades de julho.', '2026-06-14T09:00:00Z');
INSERT INTO public.events (garden_id, title, location, capacity, type, description, start_time) VALUES ('11111111-1111-1111-1111-111111111111', 'Manutenção das Ferramentas', 'Depósito', 8, 'manutencao', 'Limpeza e afiação das ferramentas.', '2026-06-14T09:00:00Z');
INSERT INTO public.events (garden_id, title, location, capacity, type, description, start_time) VALUES ('11111111-1111-1111-1111-111111111111', 'Plantio de Mudas de Inverno', 'Canteiros 6 e 8', 18, 'plantio', 'Início do ciclo de inverno com brócolis e couve.', '2026-06-14T09:00:00Z');

-- Table: tasks
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Irrigação dos canteiros 1-4', 'todo', 'high', 'Verificar umidade antes de irrigar.');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Verificar pragas nas alfaces', 'inProgress', 'high', 'Inspeção semanal obrigatória.');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Colher tomates maduros', 'todo', 'medium', '');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Aplicar adubo orgânico', 'todo', 'medium', '');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Poda das ervas aromáticas', 'todo', 'low', 'Cortar no máximo 1/3 da planta.');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Transplante de mudas de alface', 'inProgress', 'high', '');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Controle de pragas — pulgões', 'inProgress', 'high', 'Usar calda de alho diluída.');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Preparar canteiro para novas mudas', 'inProgress', 'medium', '');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Colheita de tomates cereja', 'done', 'medium', '');
INSERT INTO public.tasks (garden_id, title, status, priority, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Limpeza das ferramentas', 'done', 'low', '');

-- Table: inventory_requests
INSERT INTO public.inventory_requests (garden_id, qty, reason, status) VALUES ('11111111-1111-1111-1111-111111111111', 2, 'Preparo do solo no Canteiro 8', 'pending');
INSERT INTO public.inventory_requests (garden_id, qty, reason, status) VALUES ('11111111-1111-1111-1111-111111111111', 1, 'Irrigação semanal dos canteiros 1-4', 'approved');
INSERT INTO public.inventory_requests (garden_id, qty, reason, status) VALUES ('11111111-1111-1111-1111-111111111111', 2, 'Irrigação manual das mudas', 'returned');

-- Table: tools
INSERT INTO public.tools (garden_id, name, status, location, quantity) VALUES ('11111111-1111-1111-1111-111111111111', 'Enxada grande', 'available', 'Depósito A', 8);
INSERT INTO public.tools (garden_id, name, status, location, quantity) VALUES ('11111111-1111-1111-1111-111111111111', 'Regador 10L', 'available', 'Depósito A', 4);
INSERT INTO public.tools (garden_id, name, status, location, quantity) VALUES ('11111111-1111-1111-1111-111111111111', 'Tesoura de poda', 'maintenance', 'Depósito B', 2);
INSERT INTO public.tools (garden_id, name, status, location, quantity) VALUES ('11111111-1111-1111-1111-111111111111', 'Mangueira 20m', 'inUse', 'Depósito A', 3);
INSERT INTO public.tools (garden_id, name, status, location, quantity) VALUES ('11111111-1111-1111-1111-111111111111', 'Ancinho', 'available', 'Depósito A', 5);
INSERT INTO public.tools (garden_id, name, status, location, quantity) VALUES ('11111111-1111-1111-1111-111111111111', 'Pá de jardinagem', 'available', 'Depósito B', 6);
INSERT INTO public.tools (garden_id, name, status, location, quantity) VALUES ('11111111-1111-1111-1111-111111111111', 'Luvas de proteção', 'available', 'Armário 1', 10);
INSERT INTO public.tools (garden_id, name, status, location, quantity) VALUES ('11111111-1111-1111-1111-111111111111', 'Pulverizador 5L', 'inUse', 'Depósito B', 2);

-- Table: seed_inventory
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location) VALUES ('11111111-1111-1111-1111-111111111111', 'seed', 8, 'pacotes', 'Armário 1');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location) VALUES ('11111111-1111-1111-1111-111111111111', 'seed', 2, 'pacotes', 'Armário 1');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location) VALUES ('11111111-1111-1111-1111-111111111111', 'seed', 6, 'pacotes', 'Armário 1');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location) VALUES ('11111111-1111-1111-1111-111111111111', 'seedling', 40, 'mudas', 'Estufa');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location) VALUES ('11111111-1111-1111-1111-111111111111', 'seedling', 15, 'mudas', 'Estufa');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location) VALUES ('11111111-1111-1111-1111-111111111111', 'seedling', 8, 'mudas', 'Estufa');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location) VALUES ('11111111-1111-1111-1111-111111111111', 'insumo', 150, 'kg', 'Área de Compostagem');

-- Table: plot_cycles
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'colheita', 90, 'Pronta para colheita nos próximos dias.');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'crescimento', 55, 'Flores surgindo. Irrigar com frequência.');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'plantio', 10, 'Semeado recentemente. Acompanhar germinação.');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'colheita', 95, 'Colheita urgente antes do florescimento.');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'crescimento', 60, 'Desenvolvimento saudável. Monitorar pragas.');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'preparo', 5, 'Solo em processo de calagem e adubação.');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'crescimento', 70, 'Colheita folha a folha. Planta perene.');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'pousio', 0, 'Aguardando novo ciclo.');

-- Table: recurring_activities
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'Irrigação dos canteiros 1-4', 'irrigacao', 'diaria', '{"seg","ter","qua","qui","sex","sab"}', '07:00', '45 min', 'Canteiros 1-4', true, 'Verificar umidade do solo antes de iniciar.');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'Irrigação dos canteiros 5-8', 'irrigacao', 'diaria', '{"seg","ter","qua","qui","sex","sab"}', '07:45', '45 min', 'Canteiros 5-8', true, 'Canteiro 6 precisa de mais água (solo argiloso).');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'Limpeza dos corredores', 'limpeza', 'semanal', '{"sab"}', '09:00', '1h 30min', 'Área geral da horta', true, 'Incluir limpeza da área de compostagem.');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'Adubação orgânica', 'adubacao', 'quinzenal', '{"qua"}', '08:00', '2h', 'Todos os canteiros', true, 'Usar composto maduro do próprio sistema.');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'Monitoramento de pragas', 'monitoramento', 'semanal', '{"ter","sex"}', '08:30', '30 min', 'Todos os canteiros', true, 'Registrar qualquer ocorrência no diário agrícola.');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'Manutenção e limpeza das ferramentas', 'manutencao', 'mensal', '{"seg"}', '09:00', '2h', 'Depósito', true, 'Verificar necessidade de substituição de peças.');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes) VALUES ('11111111-1111-1111-1111-111111111111', 'Colheita de ervas aromáticas', 'colheita', 'semanal', '{"qua","sab"}', '08:00', '1h', 'Canteiro 7', false, 'Temporariamente pausada. Canteiro em período de crescimento.');

-- Table: forum_messages
INSERT INTO public.forum_messages (garden_id, content) VALUES ('11111111-1111-1111-1111-111111111111', 'Terminei de instalar o novo sistema de irrigação no canteiro 3. Agora está automatizado!');
INSERT INTO public.forum_messages (garden_id, content) VALUES ('11111111-1111-1111-1111-111111111111', 'Alguém sabe quando é a próxima entrega de adubo orgânico? Preciso programar a adubação.');
INSERT INTO public.forum_messages (garden_id, content) VALUES ('11111111-1111-1111-1111-111111111111', 'Lembrete: Amanhã tem oficina de compostagem às 14h. Não percam!');
INSERT INTO public.forum_messages (garden_id, content) VALUES ('11111111-1111-1111-1111-111111111111', 'Ótima colheita de tomates hoje! Conseguimos 8kg. Obrigado a todos que ajudaram no cuidado! 🍅');
INSERT INTO public.forum_messages (garden_id, content) VALUES ('11111111-1111-1111-1111-111111111111', 'Pessoal, alguém tem dicas para controlar pulgões naturalmente? Estou tendo problemas no canteiro de alfaces.');

-- Table: notifications
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'urgent', 'Estoque crítico: Sementes de cenoura', 'Apenas 2 pacotes restantes. Mínimo recomendado: 5 pacotes.', 'inventory', false);
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'urgent', 'Tarefa vencida: Poda das árvores frutíferas', 'Responsável: João Ferreira. Data limite era 08/06/2026. Não iniciada.', 'task', false);
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'warning', 'Mutirão de 14/06 — confirmações insuficientes', '5 vagas em aberto de 20. Faltam 2 dias para o evento.', 'event', false);
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'warning', 'Estoque baixo: Sementes de tomate', '3 pacotes restantes (mínimo: 4). Repor antes do próximo ciclo.', 'inventory', false);
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'info', 'João Ferreira completou 40 horas voluntárias', 'Marco importante atingido! Considere reconhecer a contribuição.', 'volunteer', false);
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved) VALUES ('11111111-1111-1111-1111-111111111111', 'info', 'Relatório mensal disponível', 'Dados de maio consolidados: 70kg colhidos, 35 voluntários ativos.', 'botanical', false);

-- Associate Volunteer to Garden (Dynamically finding the user by email)
INSERT INTO public.garden_members (user_id, garden_id, role, status)
SELECT id, '11111111-1111-1111-1111-111111111111', 'volunteer', 'active'
FROM auth.users WHERE email = 'voluntario@horta.org';

-- Associate Coordinator to Garden (Dynamically finding the user by email)
INSERT INTO public.garden_members (user_id, garden_id, role, status)
SELECT id, '11111111-1111-1111-1111-111111111111', 'coordinator', 'active'
FROM auth.users WHERE email = 'coordenador@horta.org';
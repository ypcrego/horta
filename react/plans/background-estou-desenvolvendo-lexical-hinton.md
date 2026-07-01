# Plano: Visão Completa do Coordenador — Horta Comunitária

## Context

O protótipo atual tem um `ManagerDashboard.tsx` enxuto (255 linhas) com apenas métricas básicas e gráficos estáticos. O usuário quer uma **experiência real de app para o coordenador** — com navegação própria, múltiplas seções funcionais e dados realistas. O painel deve representar como o coordenador realmente usaria o sistema no dia a dia.

## Problema Central

A visão atual do coordenador não parece um app — é um único painel sem navegação interna. O coordenador precisa alternar entre seções (tarefas, eventos, inventário, etc.) da mesma forma que o voluntário navega entre telas.

---

## Abordagem

### 1. Shell de Navegação do Coordenador

Transformar `ManagerDashboard.tsx` num shell com **navegação lateral (desktop) + bottom nav (mobile)**, com 7 seções internas. A navegação usa `useState` local (sem react-router), mantendo o padrão já adotado no projeto.

**Seções do Menu:**
| Ícone | Label | Seção |
|---|---|---|
| LayoutDashboard | Resumo | `overview` |
| CheckSquare | Tarefas da Equipe | `tasks` |
| CalendarDays | Eventos & Mutirões | `events` |
| Package | Inventário | `inventory` |
| Users | Voluntários | `volunteers` |
| Sprout | Fluxo Botânico | `botanical` |
| Bell | Notificações | `notifications` |

### 2. Componentes a Criar

Criar em `src/app/components/coordinator/`:

- **`CoordinatorShell.tsx`** — layout com sidebar/bottom-nav + renderiza a seção ativa
- **`CoordinatorOverview.tsx`** — resumo ampliado (KPIs existentes + novos indicadores)
- **`CoordinatorTasks.tsx`** — board Kanban de tarefas da equipe com filtros por voluntário
- **`CoordinatorEvents.tsx`** — calendário de atividades + gestão de mutirões (CRUD mock)
- **`CoordinatorInventory.tsx`** — controle de equipamentos com status, alerta de reposição
- **`CoordinatorVolunteers.tsx`** — histórico de participação, ranking, badge de conquistas
- **`CoordinatorBotanical.tsx`** — fluxo botânico: canteiros → plantio → colheita (timeline visual)
- **`CoordinatorNotifications.tsx`** — centro de alertas: pendências, conflitos, avisos

### 3. Detalhe de Cada Seção

#### `CoordinatorOverview` (REQ-01, REQ-02)
- Cards KPI existentes + 4 novos: Taxa de conclusão de tarefas, Próximo evento, Itens com alerta de estoque, Dias desde última colheita
- Mini-chart de produtividade (já existe no ManagerDashboard — reutilizar)
- Feed de atividades recentes (últimas 5 ações do sistema)
- Alerta de pendências críticas

#### `CoordinatorTasks` (REQ-03, REQ-04)
- Board Kanban com 3 colunas (A Fazer / Em Andamento / Concluída)
- Cada card mostra: título, voluntário responsável, canteiro, data limite
- Filtro por voluntário e por canteiro
- Contador por coluna no header
- Botão "Criar Tarefa" abre modal simples

#### `CoordinatorEvents` (REQ-11, REQ-12)
- Calendário mensal visual (grid 7 colunas, dias do mês com eventos marcados)
- Lista de mutirões: data, horário, participantes inscritos vs. vagas
- Botão "Novo Mutirão" com form inline (nome, data, vagas, descrição)
- Chips de tipo: Plantio / Colheita / Manutenção / Educação

#### `CoordinatorInventory` (REQ-13)
- Tabela com: item, categoria, quantidade, status (OK / Baixo / Manutenção)
- Filtro por categoria (Ferramentas / Sementes / Mudas / Insumos)
- Badge de alerta em itens com estoque crítico
- Ação: ajustar quantidade (+ / -)

#### `CoordinatorVolunteers` (REQ-08)
- Lista de voluntários com: nome, avatar inicial, total de horas, última participação
- Barra de progresso de participação mensal
- Badge de conquista (ex.: "10 mutirões", "Plantador Expert")
- Ordenar por: mais ativo / menos ativo / nome

#### `CoordinatorBotanical`
- Timeline visual horizontal por canteiro: Plantio → Crescimento → Colheita
- Mini-mapa dos canteiros com indicador de fase atual (cor por estágio)
- Tabela de ciclos: planta, canteiro, data plantio, data estimada colheita, status

#### `CoordinatorNotifications`
- Lista de alertas dividida em: Urgente / Atenção / Informativo
- Cada alerta: ícone, título, descrição, timestamp, botão "Resolver"
- Mock de alertas: "Estoque de sementes crítico", "Tarefa vencida — João Silva", "Mutirão amanhã sem confirmações suficientes"

---

## Arquivos Críticos

| Arquivo | Ação |
|---|---|
| `src/app/components/ManagerDashboard.tsx` | Refatorar para delegar ao `CoordinatorShell` |
| `src/app/components/coordinator/CoordinatorShell.tsx` | **Criar** — layout principal com nav |
| `src/app/components/coordinator/CoordinatorOverview.tsx` | **Criar** — dashboard resumo |
| `src/app/components/coordinator/CoordinatorTasks.tsx` | **Criar** — board de tarefas |
| `src/app/components/coordinator/CoordinatorEvents.tsx` | **Criar** — calendário + mutirões |
| `src/app/components/coordinator/CoordinatorInventory.tsx` | **Criar** — inventário |
| `src/app/components/coordinator/CoordinatorVolunteers.tsx` | **Criar** — histórico voluntários |
| `src/app/components/coordinator/CoordinatorBotanical.tsx` | **Criar** — fluxo botânico |
| `src/app/components/coordinator/CoordinatorNotifications.tsx` | **Criar** — notificações |

## Reutilização

- Componentes UI de `src/app/components/ui/` (card, button, badge, tabs, dialog, etc.)
- Gráficos Recharts já usados no ManagerDashboard (BarChart, PieChart)
- Tokens de cor do `theme.css` (#4a7c59 verde, #8b7355 marrom)
- `motion` (Framer Motion) para animações de transição entre seções
- `lucide-react` para todos os ícones

## Verificação

1. Abrir o app e clicar no botão de Coordenador (ícone de configurações, top-right)
2. Verificar que o shell aparece com sidebar (desktop) ou bottom nav (mobile)
3. Navegar por todas as 7 seções — cada uma deve renderizar conteúdo distinto
4. Testar dark mode em cada seção
5. Redimensionar para mobile — bottom nav deve aparecer, sidebar deve sumir
6. Interagir: criar tarefa mock, ajustar inventário, ver detalhes de voluntário

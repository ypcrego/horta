import { Users, TrendingUp, Package, CalendarDays, CheckCircle2, AlertTriangle, Clock, Leaf, Bug } from 'lucide-react';
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer,
  PieChart, Pie, Cell, Legend
} from 'recharts';
import { useSharedData } from '../../store/SharedDataContext';

const productivityData = [
  { month: 'Jan', colheita: 45 }, { month: 'Fev', colheita: 52 },
  { month: 'Mar', colheita: 61 }, { month: 'Abr', colheita: 58 },
  { month: 'Mai', colheita: 70 }, { month: 'Jun', colheita: 38 },
];

const volunteerData = [
  { name: 'Ativos', value: 18, color: '#4a7c59' },
  { name: 'Ocasionais', value: 12, color: '#8b7355' },
  { name: 'Inativos', value: 5, color: '#d4cfc7' },
];

const occurrenceTypeLabels: Record<string, string> = {
  praga: 'Praga', doenca: 'Doença', dano: 'Dano físico',
  clima: 'Clima adverso', manutencao: 'Manutenção', falta_agua: 'Falta de água', outro: 'Outro',
};

const severityBg: Record<string, string> = {
  high: 'bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300',
  medium: 'bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300',
  low: 'bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300',
};

export function CoordinatorOverview() {
  const { tasks, occurrences, events } = useSharedData();

  const todoCount = tasks.filter(t => t.status === 'todo').length;
  const inProgressCount = tasks.filter(t => t.status === 'in_progress').length;
  const doneCount = tasks.filter(t => t.status === 'done').length;
  const totalTasks = tasks.length;
  const completionPct = totalTasks > 0 ? Math.round((doneCount / totalTasks) * 100) : 0;

  const activeOccurrences = occurrences.filter(o => !o.resolved);
  const highSeverityOcc = activeOccurrences.filter(o => o.severity === 'high');
  const pestOcc = activeOccurrences.filter(o => o.type === 'praga' || o.type === 'doenca');

  const today = new Date(2026, 5, 10);
  const upcomingEvents = events.filter(e => new Date(e.date) >= today).sort((a, b) => a.date.localeCompare(b.date));
  const nextEvent = upcomingEvents[0];

  const recentActivity = [
    { who: 'Ana Lima', action: 'concluiu a tarefa', target: 'Irrigação do Canteiro 3', time: '10 min atrás', type: 'done' },
    { who: 'Carlos Santos', action: 'iniciou', target: 'Plantio de alface', time: '32 min atrás', type: 'start' },
    { who: 'João Silva', action: 'registrou ocorrência em', target: `Canteiro ${activeOccurrences[0]?.plot ?? '6'}`, time: '1h atrás', type: 'alert' },
    { who: 'Maria Souza', action: 'adicionou registro no', target: 'Diário Agrícola', time: '2h atrás', type: 'log' },
    { who: 'Pedro Costa', action: 'confirmou presença no', target: 'Mutirão de 14/06', time: '3h atrás', type: 'event' },
  ];

  return (
    <div className="p-4 max-w-7xl mx-auto space-y-6">
      {/* Occurrence alerts */}
      {highSeverityOcc.length > 0 && (
        <div className="space-y-2">
          {highSeverityOcc.slice(0, 2).map(o => (
            <div key={o.id} className="flex items-center gap-3 px-4 py-2.5 rounded-xl text-sm bg-red-50 text-red-700 border border-red-200 dark:bg-red-950 dark:text-red-300 dark:border-red-800">
              <Bug className="w-4 h-4 flex-shrink-0" />
              <span><strong>{occurrenceTypeLabels[o.type]}</strong> no Canteiro {o.plot} — reportado por {o.author}: {o.description}</span>
            </div>
          ))}
        </div>
      )}
      {!highSeverityOcc.length && activeOccurrences.length > 0 && (
        <div className="flex items-center gap-3 px-4 py-2.5 rounded-xl text-sm bg-amber-50 text-amber-700 border border-amber-200 dark:bg-amber-950 dark:text-amber-300 dark:border-amber-800">
          <AlertTriangle className="w-4 h-4 flex-shrink-0" />
          <span>{activeOccurrences.length} ocorrência(s) ativa(s) registrada(s) pelos voluntários</span>
        </div>
      )}

      {/* KPI Cards */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3">
        <KpiCard icon={<Users className="w-5 h-5 text-green-700" />} bg="bg-green-100" value="35" label="Voluntários Ativos" trend="+5%" trendColor="text-green-700 bg-green-100" />
        <KpiCard icon={<TrendingUp className="w-5 h-5 text-blue-700" />} bg="bg-blue-100" value="70 kg" label="Colheita em Maio" trend="+12%" trendColor="text-blue-700 bg-blue-100" />
        <KpiCard icon={<Package className="w-5 h-5 text-amber-700" />} bg="bg-amber-100" value="85" label="Itens em Estoque" trend="2 alertas" trendColor="text-red-600 bg-red-100" />
        <KpiCard icon={<CalendarDays className="w-5 h-5 text-purple-700" />} bg="bg-purple-100" value={String(upcomingEvents.length)} label="Eventos Agendados" trend="próximos" trendColor="text-purple-700 bg-purple-100" />
      </div>

      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3">
        <KpiCard icon={<CheckCircle2 className="w-5 h-5 text-emerald-700" />} bg="bg-emerald-100" value={`${completionPct}%`} label="Taxa de Conclusão" trend="tarefas" trendColor="text-muted-foreground bg-muted" />
        <KpiCard icon={<Clock className="w-5 h-5 text-orange-700" />} bg="bg-orange-100" value={nextEvent ? nextEvent.date.split('-')[2] : '—'} label="Próximo Evento" trend={nextEvent?.title.slice(0, 12) + '...' ?? 'Nenhum'} trendColor="text-orange-700 bg-orange-100" />
        <KpiCard icon={<Bug className="w-5 h-5 text-red-700" />} bg="bg-red-100" value={String(pestOcc.length)} label="Ocorrências Ativas" trend={pestOcc.length > 0 ? 'requerem ação' : 'tudo ok'} trendColor={pestOcc.length > 0 ? 'text-red-700 bg-red-100' : 'text-green-700 bg-green-100'} />
        <KpiCard icon={<Leaf className="w-5 h-5 text-teal-700" />} bg="bg-teal-100" value="8" label="Canteiros Ativos" trend="2 em colheita" trendColor="text-teal-700 bg-teal-100" />
      </div>

      {/* Task status bar */}
      <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
        <h2 className="mb-4 text-base font-medium">Status das Tarefas da Equipe ({totalTasks} total)</h2>
        {totalTasks > 0 && (
          <div className="flex h-4 rounded-full overflow-hidden gap-0.5 mb-3">
            {todoCount > 0 && <div className="bg-slate-400 rounded-l-full" style={{ width: `${(todoCount / totalTasks) * 100}%` }} />}
            {inProgressCount > 0 && <div className="bg-amber-400" style={{ width: `${(inProgressCount / totalTasks) * 100}%` }} />}
            {doneCount > 0 && <div className="bg-green-500 rounded-r-full" style={{ width: `${(doneCount / totalTasks) * 100}%` }} />}
          </div>
        )}
        <div className="flex gap-6 flex-wrap">
          {[['bg-slate-400', 'A Fazer', todoCount], ['bg-amber-400', 'Em Andamento', inProgressCount], ['bg-green-500', 'Concluídas', doneCount]].map(([color, label, count]) => (
            <div key={String(label)} className="flex items-center gap-2 text-sm">
              <div className={`w-3 h-3 rounded-full ${color}`} />
              <span className="text-muted-foreground">{label}</span>
              <span className="font-medium">{count}</span>
            </div>
          ))}
        </div>
      </div>

      {/* Active occurrences widget */}
      {activeOccurrences.length > 0 && (
        <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
          <h2 className="text-base font-medium mb-4 flex items-center gap-2">
            <Bug className="w-5 h-5 text-red-500" />
            Ocorrências Ativas dos Voluntários ({activeOccurrences.length})
          </h2>
          <div className="space-y-2">
            {activeOccurrences.slice(0, 4).map(o => (
              <div key={o.id} className="flex items-start gap-3 p-3 bg-accent rounded-xl">
                <span className={`text-xs px-2 py-1 rounded-full font-medium flex-shrink-0 ${severityBg[o.severity]}`}>
                  {occurrenceTypeLabels[o.type]}
                </span>
                <div className="flex-1 min-w-0">
                  <p className="text-sm font-medium">Canteiro {o.plot}</p>
                  <p className="text-xs text-muted-foreground truncate">{o.description}</p>
                </div>
                <span className="text-xs text-muted-foreground flex-shrink-0">{o.author}</span>
              </div>
            ))}
            {activeOccurrences.length > 4 && (
              <p className="text-xs text-muted-foreground text-center">+{activeOccurrences.length - 4} mais — ver em Notificações</p>
            )}
          </div>
        </div>
      )}

      {/* Charts */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-5">
        <div className="lg:col-span-2 bg-card border border-border rounded-xl p-5 shadow-sm">
          <div className="flex items-center justify-between mb-4">
            <h2 className="text-base font-medium">Produtividade Mensal (kg)</h2>
          </div>
          <ResponsiveContainer width="100%" height={220}>
            <BarChart data={productivityData}>
              <CartesianGrid strokeDasharray="3 3" stroke="#e8e4df" />
              <XAxis dataKey="month" stroke="#6b7280" fontSize={12} />
              <YAxis stroke="#6b7280" fontSize={12} />
              <Tooltip contentStyle={{ backgroundColor: 'var(--card)', border: '1px solid var(--border)', borderRadius: '8px' }} />
              <Bar dataKey="colheita" fill="#4a7c59" radius={[6, 6, 0, 0]} name="Colheita (kg)" />
            </BarChart>
          </ResponsiveContainer>
        </div>
        <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
          <h2 className="text-base font-medium mb-4">Participação de Voluntários</h2>
          <ResponsiveContainer width="100%" height={220}>
            <PieChart>
              <Pie data={volunteerData} cx="50%" cy="50%" innerRadius={55} outerRadius={85} paddingAngle={4} dataKey="value">
                {volunteerData.map((entry, i) => <Cell key={i} fill={entry.color} />)}
              </Pie>
              <Tooltip />
              <Legend verticalAlign="bottom" height={36} iconType="circle" formatter={(v, e: any) => `${v}: ${e.payload.value}`} />
            </PieChart>
          </ResponsiveContainer>
        </div>
      </div>

      {/* Recent activity */}
      <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
        <h2 className="text-base font-medium mb-4">Atividades Recentes</h2>
        <div className="space-y-3">
          {recentActivity.map((a, i) => (
            <div key={i} className="flex items-start gap-3 py-2 border-b border-border last:border-0">
              <div className={`w-8 h-8 rounded-full flex items-center justify-center flex-shrink-0 text-xs font-medium ${
                a.type === 'done' ? 'bg-green-100 text-green-700' :
                a.type === 'alert' ? 'bg-red-100 text-red-600' :
                a.type === 'start' ? 'bg-amber-100 text-amber-700' : 'bg-blue-100 text-blue-700'
              }`}>
                {a.who.split(' ').map(n => n[0]).join('').slice(0, 2)}
              </div>
              <div className="flex-1">
                <p className="text-sm">
                  <span className="font-medium">{a.who}</span>{' '}
                  <span className="text-muted-foreground">{a.action}</span>{' '}
                  <span className="font-medium">{a.target}</span>
                </p>
                <p className="text-xs text-muted-foreground mt-0.5">{a.time}</p>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}

function KpiCard({ icon, bg, value, label, trend, trendColor }: {
  icon: React.ReactNode; bg: string; value: string; label: string; trend: string; trendColor: string;
}) {
  return (
    <div className="bg-card border border-border rounded-xl p-4 shadow-sm">
      <div className="flex items-start justify-between mb-3">
        <div className={`p-2 ${bg} rounded-lg`}>{icon}</div>
        <span className={`text-xs px-2 py-0.5 rounded font-medium ${trendColor}`}>{trend}</span>
      </div>
      <p className="text-2xl font-bold text-card-foreground mb-0.5">{value}</p>
      <p className="text-xs text-muted-foreground">{label}</p>
    </div>
  );
}

import { useState } from 'react';
import { AlertTriangle, Info, CheckCircle2, X, Package, CalendarDays, CheckSquare, Users, Sprout, Bug } from 'lucide-react';
import { useSharedData } from '../../store/SharedDataContext';

type Level = 'urgent' | 'warning' | 'info';

interface StaticNotification {
  id: string;
  level: Level;
  title: string;
  description: string;
  time: string;
  category: 'inventory' | 'task' | 'event' | 'volunteer' | 'botanical';
  resolved: boolean;
}

const categoryIcons = {
  inventory: <Package className="w-4 h-4" />,
  task:      <CheckSquare className="w-4 h-4" />,
  event:     <CalendarDays className="w-4 h-4" />,
  volunteer: <Users className="w-4 h-4" />,
  botanical: <Sprout className="w-4 h-4" />,
  occurrence: <Bug className="w-4 h-4" />,
};

const levelConfig = {
  urgent: {
    label: 'Urgente',
    icon: <AlertTriangle className="w-5 h-5" />,
    border: 'border-l-red-500',
    bg: 'bg-red-50 dark:bg-red-950/40',
    iconColor: 'text-red-500',
    badge: 'bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300',
  },
  warning: {
    label: 'Atenção',
    icon: <AlertTriangle className="w-5 h-5" />,
    border: 'border-l-amber-500',
    bg: 'bg-amber-50 dark:bg-amber-950/40',
    iconColor: 'text-amber-500',
    badge: 'bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300',
  },
  info: {
    label: 'Informativo',
    icon: <Info className="w-5 h-5" />,
    border: 'border-l-blue-400',
    bg: 'bg-blue-50 dark:bg-blue-950/40',
    iconColor: 'text-blue-400',
    badge: 'bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300',
  },
};

const initialStaticNotifications: StaticNotification[] = [
  { id: 's1', level: 'urgent', title: 'Estoque crítico: Sementes de cenoura', description: 'Apenas 2 pacotes restantes. Mínimo recomendado: 5 pacotes.', time: '1h atrás', category: 'inventory', resolved: false },
  { id: 's2', level: 'urgent', title: 'Tarefa vencida: Poda das árvores frutíferas', description: 'Responsável: João Ferreira. Data limite era 08/06/2026. Não iniciada.', time: '2h atrás', category: 'task', resolved: false },
  { id: 's3', level: 'warning', title: 'Mutirão de 14/06 — confirmações insuficientes', description: '5 vagas em aberto de 20. Faltam 2 dias para o evento.', time: '3h atrás', category: 'event', resolved: false },
  { id: 's4', level: 'warning', title: 'Estoque baixo: Sementes de tomate', description: '3 pacotes restantes (mínimo: 4). Repor antes do próximo ciclo.', time: '5h atrás', category: 'inventory', resolved: false },
  { id: 's5', level: 'info', title: 'João Ferreira completou 40 horas voluntárias', description: 'Marco importante atingido! Considere reconhecer a contribuição.', time: '1 dia atrás', category: 'volunteer', resolved: false },
  { id: 's6', level: 'info', title: 'Relatório mensal disponível', description: 'Dados de maio consolidados: 70kg colhidos, 35 voluntários ativos.', time: '2 dias atrás', category: 'botanical', resolved: false },
];

const occurrenceTypeLabels: Record<string, string> = {
  praga: 'Praga detectada', doenca: 'Doença identificada', dano: 'Dano físico',
  clima: 'Impacto climático', manutencao: 'Necessita manutenção', falta_agua: 'Falta de água', outro: 'Ocorrência',
};

export function CoordinatorNotifications() {
  const { occurrences, updateOccurrence } = useSharedData();
  const [staticNotifs, setStaticNotifs] = useState<StaticNotification[]>(initialStaticNotifications);
  const [filterLevel, setFilterLevel] = useState<Level | 'all'>('all');
  const [showResolved, setShowResolved] = useState(false);

  const resolveStatic = (id: string) =>
    setStaticNotifs(prev => prev.map(n => n.id === id ? { ...n, resolved: true } : n));
  const removeStatic = (id: string) =>
    setStaticNotifs(prev => prev.filter(n => n.id !== id));
  const resolveAll = () => {
    setStaticNotifs(prev => prev.map(n => ({ ...n, resolved: true })));
    occurrences.filter(o => !o.resolved).forEach(o => updateOccurrence(o.id, { resolved: true }));
  };

  // Build unified notification list from static + shared occurrences
  const occurrenceNotifs = occurrences.map(o => ({
    id: `occ-${o.id}`,
    level: (o.severity === 'high' ? 'urgent' : o.severity === 'medium' ? 'warning' : 'info') as Level,
    title: `${occurrenceTypeLabels[o.type] ?? 'Ocorrência'} — Canteiro ${o.plot}`,
    description: `${o.description}${o.action ? ` | Ação: ${o.action}` : ''}`,
    time: `Reportado por ${o.author} · ${o.date}`,
    category: 'occurrence' as const,
    resolved: o.resolved,
    isOccurrence: true,
    occurrenceId: o.id,
  }));

  type UnifiedNotif = typeof occurrenceNotifs[0] | (StaticNotification & { isOccurrence?: false; occurrenceId?: undefined; category: StaticNotification['category'] | 'occurrence' });

  const allNotifs: UnifiedNotif[] = [
    ...occurrenceNotifs,
    ...staticNotifs.map(n => ({ ...n, isOccurrence: false as const, occurrenceId: undefined, category: n.category as StaticNotification['category'] | 'occurrence' })),
  ];

  const filtered = allNotifs.filter(n =>
    (showResolved ? n.resolved : !n.resolved) &&
    (filterLevel === 'all' || n.level === filterLevel)
  );

  const urgentCount = allNotifs.filter(n => !n.resolved && n.level === 'urgent').length;
  const warningCount = allNotifs.filter(n => !n.resolved && n.level === 'warning').length;
  const infoCount = allNotifs.filter(n => !n.resolved && n.level === 'info').length;
  const unresolvedCount = urgentCount + warningCount + infoCount;

  return (
    <div className="p-4 max-w-5xl mx-auto space-y-5">
      {/* Summary */}
      <div className="grid grid-cols-3 gap-3">
        {[
          { level: 'urgent' as Level, count: urgentCount, icon: <AlertTriangle className="w-4 h-4 text-red-500" />, label: 'Urgente', cls: 'text-red-600 dark:text-red-400' },
          { level: 'warning' as Level, count: warningCount, icon: <AlertTriangle className="w-4 h-4 text-amber-500" />, label: 'Atenção', cls: 'text-amber-600 dark:text-amber-400' },
          { level: 'info' as Level, count: infoCount, icon: <Info className="w-4 h-4 text-blue-400" />, label: 'Informativo', cls: 'text-blue-600 dark:text-blue-400' },
        ].map(({ level, count, icon, label, cls }) => (
          <div key={level} onClick={() => setFilterLevel(filterLevel === level ? 'all' : level)}
            className="bg-card border border-border rounded-xl p-4 shadow-sm cursor-pointer hover:bg-accent/30 transition-colors">
            <div className="flex items-center gap-2 mb-1">{icon}<span className="text-xs text-muted-foreground">{label}</span></div>
            <p className={`text-2xl font-bold ${cls}`}>{count}</p>
          </div>
        ))}
      </div>

      {/* Occurrence banner */}
      {occurrences.filter(o => !o.resolved).length > 0 && (
        <div className="flex items-center gap-3 px-4 py-3 bg-red-50 dark:bg-red-950/40 border border-red-200 dark:border-red-800 rounded-xl text-sm text-red-700 dark:text-red-300">
          <Bug className="w-4 h-4 flex-shrink-0" />
          <span><strong>{occurrences.filter(o => !o.resolved).length} ocorrência(s)</strong> reportada(s) por voluntários aguardam sua atenção.</span>
        </div>
      )}

      {/* Controls */}
      <div className="flex items-center justify-between flex-wrap gap-3">
        <div className="flex gap-1 bg-muted p-1 rounded-xl">
          {[
            ['pending', `Pendentes (${unresolvedCount})`],
            ['resolved', 'Resolvidos'],
          ].map(([val, label]) => (
            <button key={val} onClick={() => setShowResolved(val === 'resolved')}
              className={`px-3 py-1.5 rounded-lg text-sm font-medium transition-colors ${(val === 'resolved') === showResolved ? 'bg-card shadow-sm text-foreground' : 'text-muted-foreground hover:text-foreground'}`}>
              {label}
            </button>
          ))}
        </div>
        {!showResolved && unresolvedCount > 0 && (
          <button onClick={resolveAll} className="flex items-center gap-1.5 text-sm text-muted-foreground hover:text-foreground transition-colors">
            <CheckCircle2 className="w-4 h-4" /> Resolver todos
          </button>
        )}
      </div>

      {/* List */}
      <div className="space-y-3">
        {filtered.map(n => (
          <div key={n.id}
            className={`border-l-4 rounded-xl p-4 shadow-sm ${levelConfig[n.level].border} ${levelConfig[n.level].bg}`}>
            <div className="flex items-start gap-3">
              <div className={`flex-shrink-0 mt-0.5 ${levelConfig[n.level].iconColor}`}>{levelConfig[n.level].icon}</div>
              <div className="flex-1 min-w-0">
                <div className="flex items-start justify-between gap-2 mb-1">
                  <h3 className="font-medium text-sm leading-snug">{n.title}</h3>
                  {!n.resolved && (
                    <button onClick={() => {
                      if (n.isOccurrence && n.occurrenceId) updateOccurrence(n.occurrenceId, { resolved: true });
                      else resolveStatic(n.id);
                    }}
                      className="flex-shrink-0 flex items-center gap-1 text-xs text-muted-foreground hover:text-foreground bg-white/50 dark:bg-black/20 px-2 py-1 rounded-lg">
                      <CheckCircle2 className="w-3.5 h-3.5" /> Resolver
                    </button>
                  )}
                  {n.resolved && (
                    <span className="flex items-center gap-1 text-xs text-green-600 dark:text-green-400 flex-shrink-0">
                      <CheckCircle2 className="w-3.5 h-3.5" /> Resolvido
                    </span>
                  )}
                </div>
                <p className="text-xs text-muted-foreground mb-2 leading-relaxed">{n.description}</p>
                <div className="flex items-center gap-3 text-xs text-muted-foreground">
                  <div className="flex items-center gap-1">
                    {categoryIcons[n.category as keyof typeof categoryIcons] ?? categoryIcons.occurrence}
                    <span>{n.category === 'occurrence' ? 'Ocorrência do voluntário' : n.category}</span>
                  </div>
                  <span>·</span><span>{n.time}</span>
                  <span className={`ml-auto px-1.5 py-0.5 rounded text-[10px] font-medium ${levelConfig[n.level].badge}`}>{levelConfig[n.level].label}</span>
                </div>
              </div>
              {n.resolved && !n.isOccurrence && (
                <button onClick={() => removeStatic(n.id)} className="flex-shrink-0 text-muted-foreground hover:text-foreground">
                  <X className="w-4 h-4" />
                </button>
              )}
            </div>
          </div>
        ))}
        {filtered.length === 0 && (
          <div className="text-center py-16">
            <CheckCircle2 className="w-12 h-12 text-green-500 mx-auto mb-3" />
            <p className="font-medium">Tudo em ordem!</p>
            <p className="text-sm text-muted-foreground">Nenhuma notificação pendente nesta categoria.</p>
          </div>
        )}
      </div>
    </div>
  );
}

import { useState } from 'react';
import { Trophy, Clock, Calendar, TrendingUp, ChevronDown, ChevronUp, Plus, Pencil, Trash2, X, Search } from 'lucide-react';

interface Badge { label: string; icon: string; color: string; }

interface Volunteer {
  id: string;
  name: string;
  role: string;
  email: string;
  phone: string;
  totalHours: number;
  monthHours: number;
  monthTarget: number;
  lastPresence: string;
  events: number;
  tasks: number;
  joinDate: string;
  badges: Badge[];
  recentActivity: { date: string; action: string }[];
}

const initialVolunteers: Volunteer[] = [
  {
    id: '1', name: 'Ana Lima', role: 'Plantio & Irrigação', email: 'ana@horta.org', phone: '(11) 9 8765-4321',
    totalHours: 128, monthHours: 22, monthTarget: 20, lastPresence: '10/06/2026', events: 34, tasks: 67, joinDate: 'Mar 2025',
    badges: [
      { label: '50 tarefas', icon: '✅', color: 'bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300' },
      { label: '1 ano ativo', icon: '🌱', color: 'bg-teal-100 text-teal-700 dark:bg-teal-950 dark:text-teal-300' },
      { label: 'Plantadora Expert', icon: '🌿', color: 'bg-emerald-100 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300' },
    ],
    recentActivity: [
      { date: '10/06', action: 'Concluiu irrigação do Canteiro 3' },
      { date: '07/06', action: 'Participou do Mutirão de Plantio' },
      { date: '05/06', action: 'Registrou pragas no Canteiro 6' },
    ],
  },
  {
    id: '2', name: 'Carlos Santos', role: 'Colheita & Adubação', email: 'carlos@horta.org', phone: '(11) 9 7654-3210',
    totalHours: 95, monthHours: 18, monthTarget: 20, lastPresence: '09/06/2026', events: 28, tasks: 51, joinDate: 'Jun 2025',
    badges: [
      { label: '25 colheitas', icon: '🌾', color: 'bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300' },
      { label: '10 mutirões', icon: '👥', color: 'bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300' },
    ],
    recentActivity: [
      { date: '09/06', action: 'Colheita de tomates cereja — Canteiro 3' },
      { date: '07/06', action: 'Aplicou adubo orgânico — Canteiro 5' },
    ],
  },
  {
    id: '3', name: 'Maria Souza', role: 'Educação & Documentação', email: 'maria@horta.org', phone: '(11) 9 6543-2109',
    totalHours: 74, monthHours: 12, monthTarget: 20, lastPresence: '08/06/2026', events: 21, tasks: 38, joinDate: 'Ago 2025',
    badges: [{ label: 'Educadora', icon: '📚', color: 'bg-purple-100 text-purple-700 dark:bg-purple-950 dark:text-purple-300' }],
    recentActivity: [
      { date: '08/06', action: 'Adicionou registro no Diário Agrícola' },
      { date: '05/06', action: 'Limpou as ferramentas do depósito' },
    ],
  },
  {
    id: '4', name: 'Pedro Costa', role: 'Manutenção Geral', email: 'pedro@horta.org', phone: '(11) 9 5432-1098',
    totalHours: 61, monthHours: 15, monthTarget: 20, lastPresence: '10/06/2026', events: 18, tasks: 30, joinDate: 'Out 2025',
    badges: [{ label: 'Iniciante', icon: '🌱', color: 'bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-300' }],
    recentActivity: [
      { date: '10/06', action: 'Confirmou presença no Mutirão de 14/06' },
      { date: '09/06', action: 'Transplante de mudas de alface — Canteiro 2' },
    ],
  },
  {
    id: '5', name: 'João Ferreira', role: 'Plantio & Sementes', email: 'joao@horta.org', phone: '',
    totalHours: 42, monthHours: 8, monthTarget: 20, lastPresence: '06/06/2026', events: 12, tasks: 22, joinDate: 'Jan 2026',
    badges: [],
    recentActivity: [
      { date: '06/06', action: 'Preparou canteiro para novas mudas' },
      { date: '03/06', action: 'Participou do Mutirão de Plantio' },
    ],
  },
];

type SortKey = 'totalHours' | 'monthHours' | 'events' | 'name';

const blankVolunteer = (): Omit<Volunteer, 'id' | 'badges' | 'recentActivity'> => ({
  name: '', role: '', email: '', phone: '',
  totalHours: 0, monthHours: 0, monthTarget: 20,
  lastPresence: '—', events: 0, tasks: 0, joinDate: new Date().toLocaleDateString('pt-BR', { month: 'short', year: 'numeric' }),
});

export function CoordinatorVolunteers() {
  const [volunteers, setVolunteers] = useState<Volunteer[]>(initialVolunteers);
  const [sortKey, setSortKey] = useState<SortKey>('totalHours');
  const [sortAsc, setSortAsc] = useState(false);
  const [expanded, setExpanded] = useState<string | null>(null);
  const [search, setSearch] = useState('');

  const [formOpen, setFormOpen] = useState(false);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [form, setForm] = useState(blankVolunteer());
  const [deleteId, setDeleteId] = useState<string | null>(null);

  const sorted = [...volunteers]
    .filter(v => search === '' || v.name.toLowerCase().includes(search.toLowerCase()) || v.role.toLowerCase().includes(search.toLowerCase()))
    .sort((a, b) => {
      const va = sortKey === 'name' ? a.name : a[sortKey];
      const vb = sortKey === 'name' ? b.name : b[sortKey];
      if (typeof va === 'string' && typeof vb === 'string') return sortAsc ? va.localeCompare(vb) : vb.localeCompare(va);
      return sortAsc ? (va as number) - (vb as number) : (vb as number) - (va as number);
    });

  const toggleSort = (key: SortKey) => {
    if (sortKey === key) setSortAsc(a => !a);
    else { setSortKey(key); setSortAsc(false); }
  };

  const openAdd = () => { setEditingId(null); setForm(blankVolunteer()); setFormOpen(true); };
  const openEdit = (v: Volunteer) => {
    setEditingId(v.id);
    setForm({ name: v.name, role: v.role, email: v.email, phone: v.phone, totalHours: v.totalHours, monthHours: v.monthHours, monthTarget: v.monthTarget, lastPresence: v.lastPresence, events: v.events, tasks: v.tasks, joinDate: v.joinDate });
    setFormOpen(true);
    setExpanded(null);
  };

  const saveForm = () => {
    if (!form.name.trim()) return;
    if (editingId) {
      setVolunteers(prev => prev.map(v => v.id === editingId ? { ...v, ...form } : v));
    } else {
      setVolunteers(prev => [...prev, { id: Date.now().toString(), ...form, badges: [], recentActivity: [] }]);
    }
    setFormOpen(false);
  };

  const deleteVolunteer = (id: string) => { setVolunteers(prev => prev.filter(v => v.id !== id)); setDeleteId(null); setExpanded(null); };

  const SortBtn = ({ k, label }: { k: SortKey; label: string }) => (
    <button onClick={() => toggleSort(k)} className={`flex items-center gap-1 text-xs px-3 py-1.5 rounded-lg transition-colors ${sortKey === k ? 'bg-primary text-primary-foreground' : 'bg-muted text-muted-foreground hover:bg-border'}`}>
      {label}
      {sortKey === k && (sortAsc ? <ChevronUp className="w-3 h-3" /> : <ChevronDown className="w-3 h-3" />)}
    </button>
  );

  return (
    <div className="p-4 max-w-7xl mx-auto space-y-5">
      {/* Summary row */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3">
        {[
          { label: 'Voluntários', value: volunteers.length },
          { label: 'Horas totais', value: volunteers.reduce((s, v) => s + v.totalHours, 0) },
          { label: 'Participações', value: volunteers.reduce((s, v) => s + v.events, 0) },
          { label: 'Tarefas concluídas', value: volunteers.reduce((s, v) => s + v.tasks, 0) },
        ].map(({ label, value }) => (
          <div key={label} className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
            <p className="text-2xl font-bold">{value}</p>
            <p className="text-xs text-muted-foreground">{label}</p>
          </div>
        ))}
      </div>

      {/* Controls */}
      <div className="flex flex-wrap gap-2 items-center justify-between">
        <div className="flex flex-wrap gap-2 items-center">
          <div className="relative">
            <Search className="absolute left-2.5 top-1/2 -translate-y-1/2 w-3.5 h-3.5 text-muted-foreground" />
            <input value={search} onChange={e => setSearch(e.target.value)} placeholder="Buscar voluntário..." className="pl-8 pr-3 py-1.5 bg-card border border-border rounded-lg text-sm w-44" />
          </div>
          <span className="text-xs text-muted-foreground hidden sm:inline">Ordenar:</span>
          <SortBtn k="totalHours" label="Total horas" />
          <SortBtn k="monthHours" label="Este mês" />
          <SortBtn k="events" label="Eventos" />
          <SortBtn k="name" label="Nome" />
        </div>
        <button onClick={openAdd} className="flex items-center gap-2 bg-primary text-primary-foreground px-4 py-2 rounded-lg text-sm hover:opacity-90 transition-opacity">
          <Plus className="w-4 h-4" /> Adicionar Voluntário
        </button>
      </div>

      {/* Volunteer cards */}
      <div className="space-y-3">
        {sorted.map((vol, rank) => (
          <div key={vol.id} className="bg-card border border-border rounded-xl shadow-sm overflow-hidden">
            <div className="p-4">
              <div className="flex items-start gap-4">
                <div className="relative flex-shrink-0">
                  <div className="w-12 h-12 rounded-full bg-primary flex items-center justify-center text-primary-foreground font-bold text-lg">
                    {vol.name.split(' ').map(n => n[0]).join('').slice(0, 2)}
                  </div>
                  {rank < 3 && <span className="absolute -top-1 -right-1 text-base">{['🥇', '🥈', '🥉'][rank]}</span>}
                </div>

                <div className="flex-1 min-w-0">
                  <div className="flex items-start justify-between gap-2">
                    <div>
                      <h3 className="font-medium">{vol.name}</h3>
                      <p className="text-xs text-muted-foreground">{vol.role} · desde {vol.joinDate}</p>
                      {vol.email && <p className="text-xs text-muted-foreground">{vol.email}</p>}
                    </div>
                    <div className="flex items-center gap-1 flex-shrink-0">
                      <p className="font-bold text-lg leading-none mr-2">{vol.totalHours}h</p>
                      <button onClick={() => openEdit(vol)} className="p-1.5 rounded-lg hover:bg-accent text-muted-foreground hover:text-foreground transition-colors">
                        <Pencil className="w-3.5 h-3.5" />
                      </button>
                      <button onClick={() => setDeleteId(vol.id)} className="p-1.5 rounded-lg hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600 transition-colors">
                        <Trash2 className="w-3.5 h-3.5" />
                      </button>
                      <button onClick={() => setExpanded(expanded === vol.id ? null : vol.id)} className="p-1.5 rounded-lg hover:bg-accent text-muted-foreground transition-colors">
                        {expanded === vol.id ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
                      </button>
                    </div>
                  </div>

                  <div className="mt-3">
                    <div className="flex items-center justify-between mb-1">
                      <span className="text-xs text-muted-foreground">Participação este mês</span>
                      <span className="text-xs font-medium">{vol.monthHours}h / {vol.monthTarget}h</span>
                    </div>
                    <div className="w-full bg-muted rounded-full h-2">
                      <div
                        className={`h-2 rounded-full transition-all ${vol.monthHours >= vol.monthTarget ? 'bg-green-500' : vol.monthHours >= vol.monthTarget * 0.6 ? 'bg-amber-500' : 'bg-red-400'}`}
                        style={{ width: `${Math.min(100, (vol.monthHours / vol.monthTarget) * 100)}%` }}
                      />
                    </div>
                  </div>

                  <div className="flex gap-4 mt-2 text-xs text-muted-foreground">
                    <span className="flex items-center gap-1"><Calendar className="w-3 h-3" />{vol.events} eventos</span>
                    <span className="flex items-center gap-1"><Trophy className="w-3 h-3" />{vol.tasks} tarefas</span>
                    <span className="flex items-center gap-1"><Clock className="w-3 h-3" />{vol.lastPresence}</span>
                  </div>

                  {vol.badges.length > 0 && (
                    <div className="flex flex-wrap gap-1.5 mt-2">
                      {vol.badges.map((b, i) => (
                        <span key={i} className={`text-xs px-2 py-0.5 rounded-full font-medium ${b.color}`}>{b.icon} {b.label}</span>
                      ))}
                    </div>
                  )}
                </div>
              </div>
            </div>

            {expanded === vol.id && (
              <div className="border-t border-border px-4 py-3 bg-accent/20">
                <div className="flex items-center gap-2 mb-3">
                  <TrendingUp className="w-4 h-4 text-muted-foreground" />
                  <h4 className="text-sm font-medium">Atividade Recente</h4>
                </div>
                {vol.recentActivity.length > 0 ? (
                  <div className="space-y-2">
                    {vol.recentActivity.map((a, i) => (
                      <div key={i} className="flex gap-3 text-sm">
                        <span className="text-xs text-muted-foreground w-10 flex-shrink-0 pt-0.5">{a.date}</span>
                        <span>{a.action}</span>
                      </div>
                    ))}
                  </div>
                ) : (
                  <p className="text-sm text-muted-foreground">Nenhuma atividade registrada ainda.</p>
                )}
              </div>
            )}
          </div>
        ))}
        {sorted.length === 0 && (
          <div className="text-center py-16 text-muted-foreground">
            <p className="font-medium">Nenhum voluntário encontrado</p>
          </div>
        )}
      </div>

      {/* Form modal */}
      {formOpen && (
        <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-md shadow-2xl max-h-[90vh] overflow-y-auto">
            <div className="flex items-center justify-between px-5 py-4 border-b border-border">
              <h2 className="font-medium">{editingId ? 'Editar Voluntário' : 'Adicionar Voluntário'}</h2>
              <button onClick={() => setFormOpen(false)}><X className="w-5 h-5 text-muted-foreground" /></button>
            </div>
            <div className="p-5 space-y-4">
              <div className="grid grid-cols-2 gap-3">
                <div className="col-span-2">
                  <label className="block text-sm font-medium mb-1.5">Nome completo *</label>
                  <input value={form.name} onChange={e => setForm(f => ({ ...f, name: e.target.value }))} placeholder="Nome do voluntário" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div className="col-span-2">
                  <label className="block text-sm font-medium mb-1.5">Função / Especialidade</label>
                  <input value={form.role} onChange={e => setForm(f => ({ ...f, role: e.target.value }))} placeholder="Ex: Plantio & Irrigação" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">E-mail</label>
                  <input type="email" value={form.email} onChange={e => setForm(f => ({ ...f, email: e.target.value }))} placeholder="email@exemplo.com" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Telefone</label>
                  <input value={form.phone} onChange={e => setForm(f => ({ ...f, phone: e.target.value }))} placeholder="(11) 9 0000-0000" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Meta mensal (horas)</label>
                  <input type="number" min={0} value={form.monthTarget} onChange={e => setForm(f => ({ ...f, monthTarget: parseInt(e.target.value) || 0 }))} className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Mês/Ano de entrada</label>
                  <input value={form.joinDate} onChange={e => setForm(f => ({ ...f, joinDate: e.target.value }))} placeholder="Jun 2026" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
              </div>
            </div>
            <div className="flex gap-3 px-5 py-4 border-t border-border">
              <button onClick={saveForm} disabled={!form.name.trim()} className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50">
                {editingId ? 'Salvar alterações' : 'Adicionar voluntário'}
              </button>
              <button onClick={() => setFormOpen(false)} className="px-4 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border">Cancelar</button>
            </div>
          </div>
        </div>
      )}

      {/* Delete confirm */}
      {deleteId && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-sm p-6 shadow-2xl text-center">
            <div className="w-12 h-12 bg-red-100 dark:bg-red-950 rounded-full flex items-center justify-center mx-auto mb-4">
              <Trash2 className="w-6 h-6 text-red-600 dark:text-red-400" />
            </div>
            <h3 className="font-medium mb-2">Remover voluntário?</h3>
            <p className="text-sm text-muted-foreground mb-5">O histórico de participação também será removido. Esta ação não pode ser desfeita.</p>
            <div className="flex gap-3">
              <button onClick={() => setDeleteId(null)} className="flex-1 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border">Cancelar</button>
              <button onClick={() => deleteVolunteer(deleteId)} className="flex-1 py-2.5 bg-red-600 text-white rounded-xl text-sm hover:bg-red-700">Remover</button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

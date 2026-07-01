import { useState } from 'react';
import { Plus, X, Repeat, Clock, User, MapPin, ToggleLeft, ToggleRight, CalendarDays, ChevronRight, Pencil, Trash2 } from 'lucide-react';

type Frequency = 'diaria' | 'semanal' | 'quinzenal' | 'mensal';
type Weekday = 'Dom' | 'Seg' | 'Ter' | 'Qua' | 'Qui' | 'Sex' | 'Sáb';
type ActivityCategory = 'irrigacao' | 'limpeza' | 'adubacao' | 'monitoramento' | 'manutencao' | 'colheita';

interface RecurringActivity {
  id: string;
  title: string;
  category: ActivityCategory;
  frequency: Frequency;
  weekdays: Weekday[];
  time: string;
  duration: string;
  volunteer: string;
  location: string;
  active: boolean;
  nextOccurrence: string;
  lastDone: string;
  notes: string;
}

const categoryConfig: Record<ActivityCategory, { label: string; icon: string; bg: string }> = {
  irrigacao:     { label: 'Irrigação',    icon: '💧', bg: 'bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300' },
  limpeza:       { label: 'Limpeza',      icon: '🧹', bg: 'bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-300' },
  adubacao:      { label: 'Adubação',     icon: '🌿', bg: 'bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300' },
  monitoramento: { label: 'Monitoramento',icon: '🔍', bg: 'bg-purple-100 text-purple-700 dark:bg-purple-950 dark:text-purple-300' },
  manutencao:    { label: 'Manutenção',   icon: '🔧', bg: 'bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300' },
  colheita:      { label: 'Colheita',     icon: '🌾', bg: 'bg-emerald-100 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300' },
};

const freqConfig: Record<Frequency, { label: string; color: string }> = {
  diaria:     { label: 'Diária',     color: 'text-red-600 bg-red-50 dark:bg-red-950 dark:text-red-300' },
  semanal:    { label: 'Semanal',    color: 'text-orange-600 bg-orange-50 dark:bg-orange-950 dark:text-orange-300' },
  quinzenal:  { label: 'Quinzenal',  color: 'text-amber-600 bg-amber-50 dark:bg-amber-950 dark:text-amber-300' },
  mensal:     { label: 'Mensal',     color: 'text-blue-600 bg-blue-50 dark:bg-blue-950 dark:text-blue-300' },
};

const ALL_WEEKDAYS: Weekday[] = ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb'];

const initialActivities: RecurringActivity[] = [
  { id: '1', title: 'Irrigação dos canteiros 1-4', category: 'irrigacao', frequency: 'diaria', weekdays: ['Seg','Ter','Qua','Qui','Sex','Sáb'], time: '07:00', duration: '45 min', volunteer: 'Ana Lima', location: 'Canteiros 1-4', active: true, nextOccurrence: 'Amanhã, 07:00', lastDone: 'Hoje, 07:00', notes: 'Verificar umidade do solo antes de iniciar.' },
  { id: '2', title: 'Irrigação dos canteiros 5-8', category: 'irrigacao', frequency: 'diaria', weekdays: ['Seg','Ter','Qua','Qui','Sex','Sáb'], time: '07:45', duration: '45 min', volunteer: 'Carlos Santos', location: 'Canteiros 5-8', active: true, nextOccurrence: 'Amanhã, 07:45', lastDone: 'Hoje, 07:45', notes: 'Canteiro 6 precisa de mais água (solo argiloso).' },
  { id: '3', title: 'Limpeza dos corredores', category: 'limpeza', frequency: 'semanal', weekdays: ['Sáb'], time: '09:00', duration: '1h 30min', volunteer: 'Maria Souza', location: 'Área geral da horta', active: true, nextOccurrence: 'Sáb 13/06, 09:00', lastDone: 'Sáb 06/06', notes: 'Incluir limpeza da área de compostagem.' },
  { id: '4', title: 'Adubação orgânica', category: 'adubacao', frequency: 'quinzenal', weekdays: ['Qua'], time: '08:00', duration: '2h', volunteer: 'Carlos Santos', location: 'Todos os canteiros', active: true, nextOccurrence: 'Qua 17/06, 08:00', lastDone: 'Qua 03/06', notes: 'Usar composto maduro do próprio sistema.' },
  { id: '5', title: 'Monitoramento de pragas', category: 'monitoramento', frequency: 'semanal', weekdays: ['Ter','Sex'], time: '08:30', duration: '30 min', volunteer: 'Ana Lima', location: 'Todos os canteiros', active: true, nextOccurrence: 'Sex 12/06, 08:30', lastDone: 'Ter 09/06', notes: 'Registrar qualquer ocorrência no diário agrícola.' },
  { id: '6', title: 'Manutenção e limpeza das ferramentas', category: 'manutencao', frequency: 'mensal', weekdays: ['Seg'], time: '09:00', duration: '2h', volunteer: 'Pedro Costa', location: 'Depósito', active: true, nextOccurrence: 'Seg 06/07, 09:00', lastDone: 'Seg 09/06', notes: 'Verificar necessidade de substituição de peças.' },
  { id: '7', title: 'Colheita de ervas aromáticas', category: 'colheita', frequency: 'semanal', weekdays: ['Qua','Sáb'], time: '08:00', duration: '1h', volunteer: 'Ana Lima', location: 'Canteiro 7', active: false, nextOccurrence: '—', lastDone: 'Sáb 06/06', notes: 'Temporariamente pausada. Canteiro em período de crescimento.' },
];

const emptyForm = (): Omit<RecurringActivity, 'id' | 'nextOccurrence' | 'lastDone'> => ({
  title: '', category: 'irrigacao', frequency: 'semanal', weekdays: [], time: '08:00', duration: '1h', volunteer: '', location: '', active: true, notes: '',
});

export function CoordinatorRecurring() {
  const [activities, setActivities] = useState<RecurringActivity[]>(initialActivities);
  const [filterCategory, setFilterCategory] = useState<ActivityCategory | 'todas'>('todas');
  const [selected, setSelected] = useState<RecurringActivity | null>(null);

  const [formOpen, setFormOpen] = useState(false);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [form, setForm] = useState(emptyForm());
  const [deleteId, setDeleteId] = useState<string | null>(null);

  const toggle = (id: string) => {
    setActivities(prev => prev.map(a => a.id === id ? { ...a, active: !a.active } : a));
    setSelected(prev => prev?.id === id ? { ...prev, active: !prev.active } : prev);
  };

  const toggleWeekday = (d: Weekday) =>
    setForm(f => ({ ...f, weekdays: f.weekdays.includes(d) ? f.weekdays.filter(x => x !== d) : [...f.weekdays, d] }));

  const openAdd = () => { setEditingId(null); setForm(emptyForm()); setFormOpen(true); };
  const openEdit = (a: RecurringActivity) => {
    setEditingId(a.id);
    setForm({ title: a.title, category: a.category, frequency: a.frequency, weekdays: [...a.weekdays], time: a.time, duration: a.duration, volunteer: a.volunteer, location: a.location, active: a.active, notes: a.notes });
    setFormOpen(true);
    setSelected(null);
  };

  const saveForm = () => {
    if (!form.title.trim()) return;
    if (editingId) {
      setActivities(prev => prev.map(a => a.id === editingId ? { ...a, ...form } : a));
      setSelected(prev => prev?.id === editingId ? { ...prev, ...form } : prev);
    } else {
      setActivities(prev => [{ id: Date.now().toString(), ...form, nextOccurrence: 'Calculando...', lastDone: '—' }, ...prev]);
    }
    setFormOpen(false);
  };

  const deleteActivity = (id: string) => {
    setActivities(prev => prev.filter(a => a.id !== id));
    if (selected?.id === id) setSelected(null);
    setDeleteId(null);
  };

  const filtered = activities.filter(a => filterCategory === 'todas' || a.category === filterCategory);
  const resolvedSelected = selected ? activities.find(a => a.id === selected.id) ?? null : null;

  const activeCount = activities.filter(a => a.active).length;
  const pausedCount = activities.filter(a => !a.active).length;

  return (
    <div className="p-4 max-w-7xl mx-auto space-y-5">
      {/* Summary */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3">
        <div className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
          <p className="text-2xl font-bold text-green-600 dark:text-green-400">{activeCount}</p>
          <p className="text-xs text-muted-foreground">Atividades ativas</p>
        </div>
        <div className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
          <p className="text-2xl font-bold text-slate-500">{pausedCount}</p>
          <p className="text-xs text-muted-foreground">Pausadas</p>
        </div>
        <div className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
          <p className="text-2xl font-bold">{activities.filter(a => a.active && a.frequency === 'diaria').length}</p>
          <p className="text-xs text-muted-foreground">Ocorrem todo dia</p>
        </div>
        <div className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
          <p className="text-2xl font-bold">{activities.filter(a => a.active && a.nextOccurrence.includes('Amanhã')).length}</p>
          <p className="text-xs text-muted-foreground">Amanhã</p>
        </div>
      </div>

      {/* Controls */}
      <div className="flex flex-wrap gap-2 items-center justify-between">
        <div className="flex flex-wrap gap-1.5">
          <button onClick={() => setFilterCategory('todas')} className={`text-xs px-3 py-1.5 rounded-lg transition-colors ${filterCategory === 'todas' ? 'bg-primary text-primary-foreground' : 'bg-muted text-muted-foreground hover:bg-border'}`}>
            Todas
          </button>
          {(Object.keys(categoryConfig) as ActivityCategory[]).map(cat => (
            <button key={cat} onClick={() => setFilterCategory(filterCategory === cat ? 'todas' : cat)}
              className={`text-xs px-3 py-1.5 rounded-lg transition-colors flex items-center gap-1 ${filterCategory === cat ? 'bg-primary text-primary-foreground' : 'bg-muted text-muted-foreground hover:bg-border'}`}>
              {categoryConfig[cat].icon} {categoryConfig[cat].label}
            </button>
          ))}
        </div>
        <button onClick={openAdd} className="flex items-center gap-2 bg-primary text-primary-foreground px-4 py-2 rounded-lg text-sm hover:opacity-90 transition-opacity">
          <Plus className="w-4 h-4" /> Nova Atividade
        </button>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-5 gap-5">
        {/* List */}
        <div className="lg:col-span-3 space-y-3">
          {filtered.map(a => (
            <div key={a.id} className={`bg-card border rounded-xl p-4 shadow-sm transition-all ${resolvedSelected?.id === a.id ? 'border-primary ring-1 ring-primary' : 'border-border'} ${!a.active ? 'opacity-60' : ''}`}>
              <div className="flex items-start gap-3">
                <div className={`flex-shrink-0 w-10 h-10 rounded-xl flex items-center justify-center text-xl ${categoryConfig[a.category].bg}`}>
                  {categoryConfig[a.category].icon}
                </div>
                <div className="flex-1 min-w-0">
                  <div className="flex items-start justify-between gap-2">
                    <div>
                      <h3 className="font-medium text-sm">{a.title}</h3>
                      <div className="flex items-center gap-2 mt-0.5 flex-wrap">
                        <span className={`text-[10px] px-1.5 py-0.5 rounded font-medium ${freqConfig[a.frequency].color}`}>{freqConfig[a.frequency].label}</span>
                        <span className={`text-[10px] px-1.5 py-0.5 rounded font-medium ${categoryConfig[a.category].bg}`}>{categoryConfig[a.category].label}</span>
                      </div>
                    </div>
                    <div className="flex items-center gap-1 flex-shrink-0">
                      <button onClick={() => openEdit(a)} className="p-1 rounded hover:bg-accent text-muted-foreground hover:text-foreground transition-colors">
                        <Pencil className="w-3.5 h-3.5" />
                      </button>
                      <button onClick={() => setDeleteId(a.id)} className="p-1 rounded hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600 transition-colors">
                        <Trash2 className="w-3.5 h-3.5" />
                      </button>
                      <button onClick={() => toggle(a.id)}>
                        {a.active ? <ToggleRight className="w-6 h-6 text-primary" /> : <ToggleLeft className="w-6 h-6 text-muted-foreground" />}
                      </button>
                      <button onClick={() => setSelected(resolvedSelected?.id === a.id ? null : a)} className="text-muted-foreground hover:text-foreground">
                        <ChevronRight className="w-4 h-4" />
                      </button>
                    </div>
                  </div>

                  <div className="flex flex-wrap gap-3 mt-2 text-xs text-muted-foreground">
                    <span className="flex items-center gap-1"><Clock className="w-3 h-3" />{a.time} · {a.duration}</span>
                    {a.volunteer && <span className="flex items-center gap-1"><User className="w-3 h-3" />{a.volunteer}</span>}
                    {a.location && <span className="flex items-center gap-1"><MapPin className="w-3 h-3" />{a.location}</span>}
                  </div>

                  <div className="flex gap-1 mt-2 flex-wrap">
                    {ALL_WEEKDAYS.map(d => (
                      <span key={d} className={`text-[10px] px-1.5 py-0.5 rounded font-medium ${a.weekdays.includes(d) ? 'bg-primary/15 text-primary' : 'bg-muted text-muted-foreground/40'}`}>{d}</span>
                    ))}
                  </div>
                </div>
              </div>
            </div>
          ))}
          {filtered.length === 0 && <p className="text-center text-muted-foreground py-10 text-sm">Nenhuma atividade nesta categoria.</p>}
        </div>

        {/* Detail panel */}
        <div className="lg:col-span-2">
          {resolvedSelected ? (
            <div className="bg-card border border-border rounded-xl p-5 shadow-sm sticky top-4">
              <div className="flex items-center justify-between mb-4">
                <h2 className="text-base font-medium">Detalhes</h2>
                <div className="flex gap-1">
                  <button onClick={() => openEdit(resolvedSelected)} className="p-1.5 rounded hover:bg-accent text-muted-foreground hover:text-foreground"><Pencil className="w-4 h-4" /></button>
                  <button onClick={() => setSelected(null)}><X className="w-4 h-4 text-muted-foreground" /></button>
                </div>
              </div>
              <div className="flex items-center gap-3 mb-4">
                <div className={`w-12 h-12 rounded-xl flex items-center justify-center text-2xl ${categoryConfig[resolvedSelected.category].bg}`}>
                  {categoryConfig[resolvedSelected.category].icon}
                </div>
                <div>
                  <h3 className="font-medium">{resolvedSelected.title}</h3>
                  <span className={`text-xs px-2 py-0.5 rounded-full font-medium ${freqConfig[resolvedSelected.frequency].color}`}>{freqConfig[resolvedSelected.frequency].label}</span>
                </div>
              </div>
              <div className="space-y-2.5 text-sm">
                {[
                  ['Horário', `${resolvedSelected.time} (${resolvedSelected.duration})`],
                  ['Responsável', resolvedSelected.volunteer || '—'],
                  ['Local', resolvedSelected.location || '—'],
                  ['Status', resolvedSelected.active ? '✅ Ativa' : '⏸ Pausada'],
                  ['Próxima vez', resolvedSelected.nextOccurrence],
                  ['Última vez', resolvedSelected.lastDone],
                ].map(([l, v]) => (
                  <div key={l} className="flex justify-between">
                    <span className="text-muted-foreground">{l}</span>
                    <span className="font-medium text-right">{v}</span>
                  </div>
                ))}
              </div>
              <div className="mt-4">
                <p className="text-xs text-muted-foreground mb-2">Dias da semana</p>
                <div className="flex gap-1.5">
                  {ALL_WEEKDAYS.map(d => (
                    <span key={d} className={`w-9 h-9 flex items-center justify-center rounded-lg text-xs font-medium ${resolvedSelected.weekdays.includes(d) ? 'bg-primary text-primary-foreground' : 'bg-muted text-muted-foreground'}`}>{d}</span>
                  ))}
                </div>
              </div>
              {resolvedSelected.notes && <p className="mt-4 text-xs text-muted-foreground bg-accent rounded-lg p-3 leading-relaxed">{resolvedSelected.notes}</p>}
              <button onClick={() => toggle(resolvedSelected.id)} className={`mt-4 w-full py-2 rounded-lg text-sm font-medium transition-colors ${resolvedSelected.active ? 'bg-muted text-muted-foreground hover:bg-border' : 'bg-primary text-primary-foreground hover:opacity-90'}`}>
                {resolvedSelected.active ? 'Pausar atividade' : 'Reativar'}
              </button>
            </div>
          ) : (
            <div className="bg-card border border-border rounded-xl p-5 shadow-sm text-center">
              <CalendarDays className="w-10 h-10 text-muted-foreground mx-auto mb-3" />
              <p className="text-sm font-medium">Selecione uma atividade</p>
              <p className="text-xs text-muted-foreground mt-1">Clique na seta de uma atividade para ver os detalhes.</p>
            </div>
          )}
        </div>
      </div>

      {/* Form modal */}
      {formOpen && (
        <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-lg shadow-2xl max-h-[90vh] overflow-y-auto">
            <div className="flex items-center justify-between px-5 py-4 border-b border-border">
              <h2 className="font-medium flex items-center gap-2"><Repeat className="w-4 h-4 text-primary" />{editingId ? 'Editar Atividade' : 'Nova Atividade Recorrente'}</h2>
              <button onClick={() => setFormOpen(false)}><X className="w-5 h-5 text-muted-foreground" /></button>
            </div>
            <div className="p-5 space-y-4">
              <div>
                <label className="block text-sm font-medium mb-1.5">Nome da atividade *</label>
                <input value={form.title} onChange={e => setForm(f => ({ ...f, title: e.target.value }))} placeholder="Ex: Irrigação dos canteiros..." className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-sm font-medium mb-1.5">Categoria</label>
                  <select value={form.category} onChange={e => setForm(f => ({ ...f, category: e.target.value as ActivityCategory }))} className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary">
                    {(Object.keys(categoryConfig) as ActivityCategory[]).map(c => <option key={c} value={c}>{categoryConfig[c].icon} {categoryConfig[c].label}</option>)}
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Frequência</label>
                  <select value={form.frequency} onChange={e => setForm(f => ({ ...f, frequency: e.target.value as Frequency }))} className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary">
                    {(Object.keys(freqConfig) as Frequency[]).map(fr => <option key={fr} value={fr}>{freqConfig[fr].label}</option>)}
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Horário</label>
                  <input type="time" value={form.time} onChange={e => setForm(f => ({ ...f, time: e.target.value }))} className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Duração</label>
                  <input value={form.duration} onChange={e => setForm(f => ({ ...f, duration: e.target.value }))} placeholder="Ex: 45 min" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Responsável</label>
                  <input value={form.volunteer} onChange={e => setForm(f => ({ ...f, volunteer: e.target.value }))} placeholder="Nome do voluntário" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Local</label>
                  <input value={form.location} onChange={e => setForm(f => ({ ...f, location: e.target.value }))} placeholder="Ex: Canteiros 1-4" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
              </div>
              <div>
                <p className="text-sm font-medium mb-2">Dias da semana</p>
                <div className="flex gap-1.5 flex-wrap">
                  {ALL_WEEKDAYS.map(d => (
                    <button key={d} type="button" onClick={() => toggleWeekday(d)}
                      className={`w-10 h-10 rounded-lg text-xs font-medium transition-colors ${form.weekdays.includes(d) ? 'bg-primary text-primary-foreground' : 'bg-muted text-muted-foreground hover:bg-border'}`}>
                      {d}
                    </button>
                  ))}
                </div>
              </div>
              <div>
                <label className="block text-sm font-medium mb-1.5">Observações</label>
                <textarea value={form.notes} onChange={e => setForm(f => ({ ...f, notes: e.target.value }))} rows={3} placeholder="Instruções ou cuidados especiais..." className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary" />
              </div>
            </div>
            <div className="flex gap-3 px-5 py-4 border-t border-border">
              <button onClick={saveForm} disabled={!form.title.trim()} className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50">
                {editingId ? 'Salvar alterações' : 'Criar atividade'}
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
            <h3 className="font-medium mb-2">Excluir atividade recorrente?</h3>
            <p className="text-sm text-muted-foreground mb-5">Ela não aparecerá mais no calendário. Esta ação não pode ser desfeita.</p>
            <div className="flex gap-3">
              <button onClick={() => setDeleteId(null)} className="flex-1 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border">Cancelar</button>
              <button onClick={() => deleteActivity(deleteId)} className="flex-1 py-2.5 bg-red-600 text-white rounded-xl text-sm hover:bg-red-700">Excluir</button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

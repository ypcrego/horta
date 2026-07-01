import { useState } from 'react';
import { Plus, X, Pencil, Trash2 } from 'lucide-react';

type Stage = 'preparo' | 'plantio' | 'crescimento' | 'colheita' | 'pousio';

interface PlotCycle {
  id: string;
  plot: string;
  plant: string;
  stage: Stage;
  plantedDate: string;
  estimatedHarvest: string;
  progress: number;
  volunteer: string;
  notes: string;
}

const stageConfig: Record<Stage, { label: string; bg: string; badge: string; icon: string }> = {
  preparo:     { label: 'Preparo',     icon: '🪱', bg: 'bg-stone-200 dark:bg-stone-700',   badge: 'bg-stone-100 text-stone-600 dark:bg-stone-800 dark:text-stone-300' },
  plantio:     { label: 'Plantio',     icon: '🌱', bg: 'bg-amber-200 dark:bg-amber-800',   badge: 'bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300' },
  crescimento: { label: 'Crescimento', icon: '🌿', bg: 'bg-green-300 dark:bg-green-800',   badge: 'bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300' },
  colheita:    { label: 'Colheita',    icon: '🌾', bg: 'bg-emerald-400 dark:bg-emerald-700', badge: 'bg-emerald-100 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300' },
  pousio:      { label: 'Pousio',      icon: '💤', bg: 'bg-slate-200 dark:bg-slate-700',   badge: 'bg-slate-100 text-slate-500 dark:bg-slate-800 dark:text-slate-400' },
};

const stages: Stage[] = ['preparo', 'plantio', 'crescimento', 'colheita', 'pousio'];

const volunteers = ['Ana Lima', 'Carlos Santos', 'Maria Souza', 'Pedro Costa', 'João Ferreira', '—'];

const initialCycles: PlotCycle[] = [
  { id: '1', plot: 'Canteiro 1', plant: 'Alface crespa',   stage: 'colheita',    plantedDate: '15/04/2026', estimatedHarvest: '15/06/2026', progress: 90, volunteer: 'Ana Lima',      notes: 'Pronta para colheita nos próximos dias.' },
  { id: '2', plot: 'Canteiro 2', plant: 'Tomate cereja',   stage: 'crescimento', plantedDate: '01/05/2026', estimatedHarvest: '01/08/2026', progress: 55, volunteer: 'Carlos Santos', notes: 'Flores surgindo. Irrigar com frequência.' },
  { id: '3', plot: 'Canteiro 3', plant: 'Cenoura Nantes',  stage: 'plantio',     plantedDate: '05/06/2026', estimatedHarvest: '05/09/2026', progress: 10, volunteer: 'Pedro Costa',   notes: 'Semeado recentemente. Acompanhar germinação.' },
  { id: '4', plot: 'Canteiro 4', plant: 'Coentro',         stage: 'colheita',    plantedDate: '10/04/2026', estimatedHarvest: '10/06/2026', progress: 95, volunteer: 'Ana Lima',      notes: 'Colheita urgente antes do florescimento.' },
  { id: '5', plot: 'Canteiro 5', plant: 'Brócolis',        stage: 'crescimento', plantedDate: '20/04/2026', estimatedHarvest: '20/07/2026', progress: 60, volunteer: 'Maria Souza',   notes: 'Desenvolvimento saudável. Monitorar pragas.' },
  { id: '6', plot: 'Canteiro 6', plant: 'Rúcula',          stage: 'preparo',     plantedDate: '—',          estimatedHarvest: '20/07/2026', progress: 5,  volunteer: 'João Ferreira', notes: 'Solo em processo de calagem e adubação.' },
  { id: '7', plot: 'Canteiro 7', plant: 'Couve manteiga',  stage: 'crescimento', plantedDate: '01/04/2026', estimatedHarvest: 'Contínua',   progress: 70, volunteer: 'Carlos Santos', notes: 'Colheita folha a folha. Planta perene.' },
  { id: '8', plot: 'Canteiro 8', plant: '(vazio)',          stage: 'pousio',      plantedDate: '—',          estimatedHarvest: 'Jul 2026',   progress: 0,  volunteer: '—',             notes: 'Aguardando novo ciclo.' },
];

const blank = (): Omit<PlotCycle, 'id'> => ({
  plot: '', plant: '', stage: 'preparo', plantedDate: '', estimatedHarvest: '', progress: 0, volunteer: volunteers[0], notes: '',
});

export function CoordinatorBotanical() {
  const [cycles, setCycles] = useState<PlotCycle[]>(initialCycles);
  const [selected, setSelected] = useState<PlotCycle | null>(initialCycles[0]);
  const [filterStage, setFilterStage] = useState<Stage | 'todos'>('todos');

  const [formOpen, setFormOpen] = useState(false);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [form, setForm] = useState(blank());
  const [deleteId, setDeleteId] = useState<string | null>(null);

  const stageByPlot: Record<string, Stage> = {};
  cycles.forEach(c => { stageByPlot[c.id] = c.stage; });

  const filtered = cycles.filter(c => filterStage === 'todos' || c.stage === filterStage);

  const stageCounts = stages.map(s => ({ stage: s, count: cycles.filter(c => c.stage === s).length }));

  const openAdd = () => { setEditingId(null); setForm(blank()); setFormOpen(true); };
  const openEdit = (c: PlotCycle) => {
    setEditingId(c.id);
    setForm({ plot: c.plot, plant: c.plant, stage: c.stage, plantedDate: c.plantedDate, estimatedHarvest: c.estimatedHarvest, progress: c.progress, volunteer: c.volunteer, notes: c.notes });
    setFormOpen(true);
  };

  const saveForm = () => {
    if (!form.plot.trim() || !form.plant.trim()) return;
    if (editingId) {
      setCycles(prev => prev.map(c => c.id === editingId ? { ...c, ...form } : c));
      setSelected(prev => prev?.id === editingId ? { ...prev, ...form } : prev);
    } else {
      const next: PlotCycle = { id: Date.now().toString(), ...form };
      setCycles(prev => [...prev, next]);
    }
    setFormOpen(false);
  };

  const deleteCycle = (id: string) => {
    setCycles(prev => prev.filter(c => c.id !== id));
    if (selected?.id === id) setSelected(null);
    setDeleteId(null);
  };

  // sync selected when cycles update
  const resolvedSelected = selected ? cycles.find(c => c.id === selected.id) ?? null : null;

  return (
    <div className="p-4 max-w-7xl mx-auto space-y-5">
      {/* Stage filter pills */}
      <div className="flex flex-wrap gap-2 items-center justify-between">
        <div className="flex flex-wrap gap-1.5">
          {stageCounts.map(({ stage, count }) => (
            <button key={stage} onClick={() => setFilterStage(filterStage === stage ? 'todos' : stage)}
              className={`flex items-center gap-2 px-3 py-1.5 rounded-full text-sm transition-all ${filterStage === stage ? 'ring-2 ring-primary' : ''} ${stageConfig[stage].badge}`}>
              {stageConfig[stage].icon} {stageConfig[stage].label} <span className="opacity-70">{count}</span>
            </button>
          ))}
          {filterStage !== 'todos' && (
            <button onClick={() => setFilterStage('todos')} className="px-3 py-1.5 rounded-full text-sm bg-muted text-muted-foreground hover:bg-border">Limpar</button>
          )}
        </div>
        <button onClick={openAdd} className="flex items-center gap-2 bg-primary text-primary-foreground px-4 py-2 rounded-lg text-sm hover:opacity-90 transition-opacity">
          <Plus className="w-4 h-4" /> Novo Canteiro
        </button>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-5">
        {/* Mini map */}
        <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
          <h2 className="text-base font-medium mb-4">Mapa dos Canteiros</h2>
          <div className="grid grid-cols-4 gap-2 mb-4">
            {cycles.map(c => (
              <button key={c.id} onClick={() => setSelected(c)}
                className={`aspect-square rounded-xl flex flex-col items-center justify-center gap-1 transition-all hover:scale-105 ${stageConfig[c.stage].bg} ${resolvedSelected?.id === c.id ? 'ring-2 ring-primary' : ''}`}>
                <span className="text-lg">{stageConfig[c.stage].icon}</span>
                <span className="text-[10px] font-medium text-foreground leading-tight">{c.plot.replace('Canteiro ', 'C')}</span>
              </button>
            ))}
          </div>
          <div className="space-y-1.5">
            {stages.map(s => (
              <div key={s} className="flex items-center gap-2 text-xs">
                <div className={`w-3 h-3 rounded ${stageConfig[s].bg}`} />
                <span className="text-muted-foreground">{stageConfig[s].icon} {stageConfig[s].label}</span>
              </div>
            ))}
          </div>
        </div>

        {/* Detail */}
        <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
          <h2 className="text-base font-medium mb-4">Detalhes do Canteiro</h2>
          {resolvedSelected ? (
            <div>
              <div className="flex items-center justify-between gap-3 mb-4">
                <div className="flex items-center gap-3">
                  <div className={`w-12 h-12 rounded-xl flex items-center justify-center text-2xl ${stageConfig[resolvedSelected.stage].bg}`}>
                    {stageConfig[resolvedSelected.stage].icon}
                  </div>
                  <div>
                    <h3 className="font-medium">{resolvedSelected.plot}</h3>
                    <p className="text-sm text-muted-foreground">{resolvedSelected.plant}</p>
                  </div>
                </div>
                <div className="flex gap-1">
                  <button onClick={() => openEdit(resolvedSelected)} className="p-1.5 rounded-lg hover:bg-accent text-muted-foreground hover:text-foreground transition-colors">
                    <Pencil className="w-4 h-4" />
                  </button>
                  <button onClick={() => setDeleteId(resolvedSelected.id)} className="p-1.5 rounded-lg hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600 transition-colors">
                    <Trash2 className="w-4 h-4" />
                  </button>
                </div>
              </div>

              {/* Stage pipeline */}
              <div className="flex items-center gap-1 mb-4 overflow-x-auto pb-1">
                {stages.map((s, i) => (
                  <div key={s} className="flex items-center gap-1">
                    <div className={`px-2 py-1 rounded text-xs whitespace-nowrap ${s === resolvedSelected.stage ? stageConfig[s].badge + ' font-medium ring-1 ring-current' : 'bg-muted text-muted-foreground'}`}>
                      {stageConfig[s].icon} {stageConfig[s].label}
                    </div>
                    {i < stages.length - 1 && <span className="text-muted-foreground text-xs">›</span>}
                  </div>
                ))}
              </div>

              <div className="mb-4">
                <div className="flex justify-between text-xs text-muted-foreground mb-1">
                  <span>Progresso do ciclo</span>
                  <span>{resolvedSelected.progress}%</span>
                </div>
                <div className="w-full bg-muted rounded-full h-3">
                  <div className="h-3 rounded-full bg-primary transition-all" style={{ width: `${resolvedSelected.progress}%` }} />
                </div>
              </div>

              <div className="space-y-2 text-sm">
                {[
                  ['Plantado em', resolvedSelected.plantedDate || '—'],
                  ['Colheita prevista', resolvedSelected.estimatedHarvest || '—'],
                  ['Responsável', resolvedSelected.volunteer],
                ].map(([l, v]) => (
                  <div key={l} className="flex justify-between">
                    <span className="text-muted-foreground">{l}</span>
                    <span className="font-medium">{v}</span>
                  </div>
                ))}
              </div>
              {resolvedSelected.notes && (
                <p className="mt-3 text-xs text-muted-foreground bg-accent rounded-lg p-3 leading-relaxed">{resolvedSelected.notes}</p>
              )}
            </div>
          ) : (
            <p className="text-sm text-muted-foreground">Selecione um canteiro no mapa ou na lista.</p>
          )}
        </div>

        {/* List */}
        <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
          <h2 className="text-base font-medium mb-4">Ciclos ({filtered.length})</h2>
          <div className="space-y-2 overflow-y-auto max-h-96">
            {filtered.map(c => (
              <div key={c.id} className={`flex items-center gap-3 p-3 rounded-lg cursor-pointer hover:bg-accent transition-colors ${resolvedSelected?.id === c.id ? 'bg-accent ring-1 ring-primary' : ''}`}
                onClick={() => setSelected(c)}>
                <span className="text-xl">{stageConfig[c.stage].icon}</span>
                <div className="flex-1 min-w-0">
                  <p className="text-sm font-medium truncate">{c.plant}</p>
                  <p className="text-xs text-muted-foreground">{c.plot}</p>
                  <div className="w-full bg-muted rounded-full h-1.5 mt-1.5">
                    <div className="h-1.5 rounded-full bg-primary" style={{ width: `${c.progress}%` }} />
                  </div>
                </div>
                <div className="flex items-center gap-1">
                  <span className={`text-xs px-1.5 py-0.5 rounded ${stageConfig[c.stage].badge}`}>{c.progress}%</span>
                  <button onClick={e => { e.stopPropagation(); openEdit(c); }} className="p-1 rounded hover:bg-card text-muted-foreground hover:text-foreground">
                    <Pencil className="w-3 h-3" />
                  </button>
                  <button onClick={e => { e.stopPropagation(); setDeleteId(c.id); }} className="p-1 rounded hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600">
                    <Trash2 className="w-3 h-3" />
                  </button>
                </div>
              </div>
            ))}
            {filtered.length === 0 && <p className="text-sm text-muted-foreground text-center py-8">Nenhum canteiro nesta fase.</p>}
          </div>
        </div>
      </div>

      {/* Form modal */}
      {formOpen && (
        <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-md shadow-2xl max-h-[90vh] overflow-y-auto">
            <div className="flex items-center justify-between px-5 py-4 border-b border-border">
              <h2 className="font-medium">{editingId ? 'Editar Canteiro' : 'Novo Canteiro / Ciclo'}</h2>
              <button onClick={() => setFormOpen(false)}><X className="w-5 h-5 text-muted-foreground" /></button>
            </div>
            <div className="p-5 space-y-4">
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-sm font-medium mb-1.5">Canteiro *</label>
                  <input value={form.plot} onChange={e => setForm(f => ({ ...f, plot: e.target.value }))} placeholder="Ex: Canteiro 9" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Planta / Cultura *</label>
                  <input value={form.plant} onChange={e => setForm(f => ({ ...f, plant: e.target.value }))} placeholder="Ex: Alface" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Estágio atual</label>
                  <select value={form.stage} onChange={e => setForm(f => ({ ...f, stage: e.target.value as Stage }))} className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary">
                    {stages.map(s => <option key={s} value={s}>{stageConfig[s].icon} {stageConfig[s].label}</option>)}
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Responsável</label>
                  <select value={form.volunteer} onChange={e => setForm(f => ({ ...f, volunteer: e.target.value }))} className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary">
                    {volunteers.map(v => <option key={v}>{v}</option>)}
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Data de plantio</label>
                  <input value={form.plantedDate} onChange={e => setForm(f => ({ ...f, plantedDate: e.target.value }))} placeholder="DD/MM/AAAA" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Colheita prevista</label>
                  <input value={form.estimatedHarvest} onChange={e => setForm(f => ({ ...f, estimatedHarvest: e.target.value }))} placeholder="DD/MM/AAAA ou Contínua" className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div className="col-span-2">
                  <label className="block text-sm font-medium mb-1.5">Progresso do ciclo: {form.progress}%</label>
                  <input type="range" min={0} max={100} value={form.progress} onChange={e => setForm(f => ({ ...f, progress: parseInt(e.target.value) }))} className="w-full accent-primary" />
                </div>
                <div className="col-span-2">
                  <label className="block text-sm font-medium mb-1.5">Observações</label>
                  <textarea value={form.notes} onChange={e => setForm(f => ({ ...f, notes: e.target.value }))} rows={3} placeholder="Estado do solo, pragas, cuidados especiais..." className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
              </div>
            </div>
            <div className="flex gap-3 px-5 py-4 border-t border-border">
              <button onClick={saveForm} disabled={!form.plot.trim() || !form.plant.trim()} className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50">
                {editingId ? 'Salvar alterações' : 'Criar canteiro'}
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
            <h3 className="font-medium mb-2">Remover canteiro?</h3>
            <p className="text-sm text-muted-foreground mb-5">O ciclo botânico deste canteiro será excluído permanentemente.</p>
            <div className="flex gap-3">
              <button onClick={() => setDeleteId(null)} className="flex-1 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border">Cancelar</button>
              <button onClick={() => deleteCycle(deleteId)} className="flex-1 py-2.5 bg-red-600 text-white rounded-xl text-sm hover:bg-red-700">Remover</button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

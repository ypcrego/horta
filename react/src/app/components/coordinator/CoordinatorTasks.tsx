import { useState } from 'react';
import { Plus, X, Filter, User, MapPin, Calendar, Pencil, Trash2, Search } from 'lucide-react';
import { useSharedData, TaskStatus, TaskPriority } from '../../store/SharedDataContext';

const volunteers = ['Ana Lima', 'Carlos Santos', 'Maria Souza', 'Pedro Costa', 'João Ferreira', 'João Silva'];

const columns: { status: TaskStatus; label: string; borderColor: string; headerCls: string }[] = [
  { status: 'todo',        label: 'A Fazer',     borderColor: 'border-slate-300 dark:border-slate-600', headerCls: 'bg-slate-100 dark:bg-slate-800' },
  { status: 'in_progress', label: 'Em Andamento', borderColor: 'border-amber-300 dark:border-amber-700', headerCls: 'bg-amber-50 dark:bg-amber-950' },
  { status: 'done',        label: 'Concluída',   borderColor: 'border-green-300 dark:border-green-700',  headerCls: 'bg-green-50 dark:bg-green-950' },
];

const priorityStyles: Record<TaskPriority, string> = {
  high:   'bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300',
  medium: 'bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300',
  low:    'bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-400',
};
const priorityLabels: Record<TaskPriority, string> = { high: 'Alta', medium: 'Média', low: 'Baixa' };

type BlankTask = Omit<Parameters<ReturnType<typeof useSharedData>['addTask']>[0], never>;
const blank = (): BlankTask => ({ title: '', volunteer: volunteers[0], plot: '', dueDate: '', status: 'todo', priority: 'medium', description: '' });

export function CoordinatorTasks() {
  const { tasks, addTask, updateTask, deleteTask } = useSharedData();
  const [filterVolunteer, setFilterVolunteer] = useState('Todos');
  const [search, setSearch] = useState('');
  const [formOpen, setFormOpen] = useState(false);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [form, setForm] = useState(blank());
  const [deleteId, setDeleteId] = useState<string | null>(null);

  const filtered = tasks.filter(t =>
    (filterVolunteer === 'Todos' || t.volunteer === filterVolunteer) &&
    (search === '' || t.title.toLowerCase().includes(search.toLowerCase()))
  );

  const openAdd = () => { setEditingId(null); setForm(blank()); setFormOpen(true); };
  const openEdit = (id: string) => {
    const t = tasks.find(x => x.id === id);
    if (!t) return;
    setEditingId(id);
    setForm({ title: t.title, volunteer: t.volunteer, plot: t.plot, dueDate: t.dueDate, status: t.status, priority: t.priority, description: t.description });
    setFormOpen(true);
  };

  const saveForm = () => {
    if (!form.title.trim()) return;
    if (editingId) updateTask(editingId, form);
    else addTask(form);
    setFormOpen(false);
  };

  return (
    <div className="p-4 max-w-7xl mx-auto">
      {/* Toolbar */}
      <div className="flex flex-wrap gap-2 mb-5 items-center justify-between">
        <div className="flex flex-wrap gap-2 items-center">
          <div className="relative">
            <Search className="absolute left-2.5 top-1/2 -translate-y-1/2 w-3.5 h-3.5 text-muted-foreground" />
            <input value={search} onChange={e => setSearch(e.target.value)} placeholder="Buscar tarefa..."
              className="pl-8 pr-3 py-1.5 bg-card border border-border rounded-lg text-sm w-40" />
          </div>
          <Filter className="w-4 h-4 text-muted-foreground" />
          <select value={filterVolunteer} onChange={e => setFilterVolunteer(e.target.value)}
            className="text-sm bg-card border border-border rounded-lg px-3 py-1.5 text-foreground">
            <option value="Todos">Todos os voluntários</option>
            {volunteers.map(v => <option key={v}>{v}</option>)}
          </select>
        </div>
        <button onClick={openAdd}
          className="flex items-center gap-2 bg-primary text-primary-foreground px-4 py-2 rounded-lg text-sm hover:opacity-90">
          <Plus className="w-4 h-4" /> Nova Tarefa
        </button>
      </div>

      {/* Kanban */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        {columns.map(col => {
          const colTasks = filtered.filter(t => t.status === col.status);
          return (
            <div key={col.status} className={`rounded-xl border-2 ${col.borderColor} overflow-hidden`}>
              <div className={`px-4 py-3 flex items-center justify-between ${col.headerCls}`}>
                <h3 className="font-medium text-sm">{col.label}</h3>
                <span className="text-xs bg-white/60 dark:bg-black/20 px-2 py-0.5 rounded-full font-medium">{colTasks.length}</span>
              </div>
              <div className="p-3 space-y-3 min-h-[200px]">
                {colTasks.map(task => (
                  <div key={task.id} className="bg-card border border-border rounded-lg p-3 shadow-sm hover:shadow-md transition-shadow">
                    <div className="flex items-start justify-between gap-2 mb-2">
                      <p className="text-sm font-medium leading-snug flex-1">{task.title}</p>
                      <div className="flex gap-1 flex-shrink-0">
                        <button onClick={() => openEdit(task.id)} className="p-1 rounded hover:bg-accent text-muted-foreground hover:text-foreground">
                          <Pencil className="w-3 h-3" />
                        </button>
                        <button onClick={() => setDeleteId(task.id)} className="p-1 rounded hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600">
                          <Trash2 className="w-3 h-3" />
                        </button>
                      </div>
                    </div>
                    <span className={`inline-block text-xs px-1.5 py-0.5 rounded mb-2 ${priorityStyles[task.priority]}`}>{priorityLabels[task.priority]}</span>
                    {task.description && <p className="text-xs text-muted-foreground mb-2 leading-relaxed">{task.description}</p>}
                    <div className="space-y-1 text-xs text-muted-foreground">
                      <div className="flex items-center gap-1.5"><User className="w-3 h-3" />{task.volunteer}</div>
                      {task.plot && <div className="flex items-center gap-1.5"><MapPin className="w-3 h-3" />{task.plot}</div>}
                      {task.dueDate && <div className="flex items-center gap-1.5"><Calendar className="w-3 h-3" />{task.dueDate}</div>}
                    </div>
                    <div className="flex gap-1 mt-3">
                      {col.status !== 'todo' && (
                        <button onClick={() => updateTask(task.id, { status: col.status === 'in_progress' ? 'todo' : 'in_progress' })}
                          className="flex-1 text-xs py-1 rounded bg-muted text-muted-foreground hover:bg-border transition-colors">
                          ← {col.status === 'in_progress' ? 'A Fazer' : 'Andamento'}
                        </button>
                      )}
                      {col.status !== 'done' && (
                        <button onClick={() => updateTask(task.id, { status: col.status === 'todo' ? 'in_progress' : 'done' })}
                          className="flex-1 text-xs py-1 rounded bg-primary/10 text-primary hover:bg-primary/20 transition-colors">
                          {col.status === 'todo' ? 'Iniciar' : 'Concluir'} →
                        </button>
                      )}
                    </div>
                  </div>
                ))}
                {colTasks.length === 0 && <p className="text-xs text-muted-foreground text-center pt-8">Nenhuma tarefa</p>}
              </div>
            </div>
          );
        })}
      </div>

      {/* Form modal */}
      {formOpen && (
        <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-md shadow-2xl max-h-[90vh] overflow-y-auto">
            <div className="flex items-center justify-between px-5 py-4 border-b border-border">
              <h2 className="font-medium">{editingId ? 'Editar Tarefa' : 'Nova Tarefa'}</h2>
              <button onClick={() => setFormOpen(false)}><X className="w-5 h-5 text-muted-foreground" /></button>
            </div>
            <div className="p-5 space-y-4">
              <div>
                <label className="block text-sm font-medium mb-1.5">Título *</label>
                <input value={form.title} onChange={e => setForm(f => ({ ...f, title: e.target.value }))} placeholder="Descreva a tarefa..."
                  className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-sm font-medium mb-1.5">Voluntário</label>
                  <select value={form.volunteer} onChange={e => setForm(f => ({ ...f, volunteer: e.target.value }))}
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary">
                    {volunteers.map(v => <option key={v}>{v}</option>)}
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Prioridade</label>
                  <select value={form.priority} onChange={e => setForm(f => ({ ...f, priority: e.target.value as TaskPriority }))}
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary">
                    <option value="high">Alta</option>
                    <option value="medium">Média</option>
                    <option value="low">Baixa</option>
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Local / Canteiro</label>
                  <input value={form.plot} onChange={e => setForm(f => ({ ...f, plot: e.target.value }))} placeholder="Ex: Canteiro 3"
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">Data limite</label>
                  <input type="date" value={form.dueDate} onChange={e => setForm(f => ({ ...f, dueDate: e.target.value }))}
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary" />
                </div>
              </div>
              {editingId && (
                <div>
                  <label className="block text-sm font-medium mb-1.5">Status</label>
                  <select value={form.status} onChange={e => setForm(f => ({ ...f, status: e.target.value as TaskStatus }))}
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary">
                    <option value="todo">A Fazer</option>
                    <option value="in_progress">Em Andamento</option>
                    <option value="done">Concluída</option>
                  </select>
                </div>
              )}
              <div>
                <label className="block text-sm font-medium mb-1.5">Observações</label>
                <textarea value={form.description} onChange={e => setForm(f => ({ ...f, description: e.target.value }))} rows={3}
                  placeholder="Detalhes adicionais..."
                  className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary" />
              </div>
            </div>
            <div className="flex gap-3 px-5 py-4 border-t border-border">
              <button onClick={saveForm} disabled={!form.title.trim()}
                className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50">
                {editingId ? 'Salvar' : 'Criar Tarefa'}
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
            <h3 className="font-medium mb-2">Excluir tarefa?</h3>
            <p className="text-sm text-muted-foreground mb-5">Esta ação não pode ser desfeita.</p>
            <div className="flex gap-3">
              <button onClick={() => setDeleteId(null)} className="flex-1 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border">Cancelar</button>
              <button onClick={() => { deleteTask(deleteId); setDeleteId(null); }}
                className="flex-1 py-2.5 bg-red-600 text-white rounded-xl text-sm hover:bg-red-700">Excluir</button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

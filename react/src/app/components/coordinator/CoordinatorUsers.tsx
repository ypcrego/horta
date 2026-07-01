import { useState } from 'react';
import { Plus, X, Search, MoreVertical, Mail, Phone, Shield, User, ChevronDown, Trash2, Edit2, Check } from 'lucide-react';

type Role = 'coordinator' | 'volunteer' | 'observer';
type Status = 'active' | 'inactive' | 'pending';

interface UserRecord {
  id: string;
  name: string;
  email: string;
  phone: string;
  role: Role;
  status: Status;
  joinDate: string;
  lastAccess: string;
  avatar: string;
}

const roleConfig: Record<Role, { label: string; description: string; color: string; bg: string; icon: React.ReactNode }> = {
  coordinator: {
    label: 'Coordenador',
    description: 'Acesso total: gerencia usuários, tarefas, eventos e relatórios.',
    color: 'text-amber-700 dark:text-amber-300',
    bg: 'bg-amber-100 dark:bg-amber-950',
    icon: <Shield className="w-3.5 h-3.5" />,
  },
  volunteer: {
    label: 'Voluntário',
    description: 'Acesso operacional: tarefas, mapa, inventário e diário.',
    color: 'text-green-700 dark:text-green-300',
    bg: 'bg-green-100 dark:bg-green-950',
    icon: <User className="w-3.5 h-3.5" />,
  },
  observer: {
    label: 'Observador',
    description: 'Acesso somente leitura: visualiza relatórios e métricas.',
    color: 'text-slate-600 dark:text-slate-300',
    bg: 'bg-slate-100 dark:bg-slate-800',
    icon: <User className="w-3.5 h-3.5" />,
  },
};

const statusConfig: Record<Status, { label: string; color: string; dot: string }> = {
  active:   { label: 'Ativo',    color: 'text-green-700 dark:text-green-300',  dot: 'bg-green-500' },
  inactive: { label: 'Inativo',  color: 'text-slate-500',                      dot: 'bg-slate-400' },
  pending:  { label: 'Pendente', color: 'text-amber-700 dark:text-amber-300',  dot: 'bg-amber-400' },
};

const initialUsers: UserRecord[] = [
  { id: '1', name: 'Ana Lima',       email: 'ana.lima@email.com',       phone: '(11) 99234-5678', role: 'coordinator', status: 'active',   joinDate: '10/03/2025', lastAccess: 'Hoje',         avatar: 'AL' },
  { id: '2', name: 'Carlos Santos',  email: 'carlos.s@email.com',       phone: '(11) 98765-4321', role: 'volunteer',   status: 'active',   joinDate: '15/06/2025', lastAccess: 'Ontem',        avatar: 'CS' },
  { id: '3', name: 'Maria Souza',    email: 'maria.souza@email.com',     phone: '(11) 97654-3210', role: 'volunteer',   status: 'active',   joinDate: '22/08/2025', lastAccess: '08/06/2026',   avatar: 'MS' },
  { id: '4', name: 'Pedro Costa',    email: 'pedro.costa@email.com',     phone: '(11) 96543-2109', role: 'volunteer',   status: 'active',   joinDate: '05/10/2025', lastAccess: 'Hoje',         avatar: 'PC' },
  { id: '5', name: 'João Ferreira',  email: 'joao.ferreira@email.com',   phone: '(11) 95432-1098', role: 'volunteer',   status: 'active',   joinDate: '18/01/2026', lastAccess: '06/06/2026',   avatar: 'JF' },
  { id: '6', name: 'Lúcia Ramos',    email: 'lucia.ramos@email.com',     phone: '(11) 94321-0987', role: 'observer',    status: 'pending',  joinDate: '01/06/2026', lastAccess: 'Nunca',        avatar: 'LR' },
  { id: '7', name: 'Roberto Alves',  email: 'roberto.a@email.com',       phone: '(11) 93210-9876', role: 'volunteer',   status: 'inactive', joinDate: '12/04/2025', lastAccess: '10/01/2026',   avatar: 'RA' },
];

const emptyForm = { name: '', email: '', phone: '', role: 'volunteer' as Role };

export function CoordinatorUsers() {
  const [users, setUsers] = useState<UserRecord[]>(initialUsers);
  const [search, setSearch] = useState('');
  const [filterRole, setFilterRole] = useState<Role | 'all'>('all');
  const [filterStatus, setFilterStatus] = useState<Status | 'all'>('all');
  const [showForm, setShowForm] = useState(false);
  const [form, setForm] = useState(emptyForm);
  const [formErrors, setFormErrors] = useState<Partial<typeof emptyForm>>({});
  const [editingRole, setEditingRole] = useState<string | null>(null);
  const [menuOpen, setMenuOpen] = useState<string | null>(null);
  const [confirmDelete, setConfirmDelete] = useState<string | null>(null);
  const [successMsg, setSuccessMsg] = useState('');

  const filtered = users.filter(u =>
    (filterRole === 'all' || u.role === filterRole) &&
    (filterStatus === 'all' || u.status === filterStatus) &&
    (u.name.toLowerCase().includes(search.toLowerCase()) ||
     u.email.toLowerCase().includes(search.toLowerCase()))
  );

  const validate = () => {
    const errors: Partial<typeof emptyForm> = {};
    if (!form.name.trim()) errors.name = 'Nome obrigatório';
    if (!form.email.trim() || !/\S+@\S+\.\S+/.test(form.email)) errors.email = 'E-mail inválido';
    setFormErrors(errors);
    return Object.keys(errors).length === 0;
  };

  const createUser = () => {
    if (!validate()) return;
    const newUser: UserRecord = {
      id: Date.now().toString(),
      name: form.name.trim(),
      email: form.email.trim(),
      phone: form.phone.trim() || '—',
      role: form.role,
      status: 'pending',
      joinDate: new Date().toLocaleDateString('pt-BR'),
      lastAccess: 'Nunca',
      avatar: form.name.trim().split(' ').map(n => n[0]).join('').slice(0, 2).toUpperCase(),
    };
    setUsers(prev => [newUser, ...prev]);
    setForm(emptyForm);
    setFormErrors({});
    setShowForm(false);
    flash('Usuário criado com sucesso!');
  };

  const changeRole = (id: string, role: Role) => {
    setUsers(prev => prev.map(u => u.id === id ? { ...u, role } : u));
    setEditingRole(null);
    flash('Papel atualizado!');
  };

  const toggleStatus = (id: string) => {
    setUsers(prev => prev.map(u => {
      if (u.id !== id) return u;
      const next: Status = u.status === 'active' ? 'inactive' : 'active';
      return { ...u, status: next };
    }));
    setMenuOpen(null);
  };

  const deleteUser = (id: string) => {
    setUsers(prev => prev.filter(u => u.id !== id));
    setConfirmDelete(null);
    setMenuOpen(null);
    flash('Usuário removido.');
  };

  const flash = (msg: string) => {
    setSuccessMsg(msg);
    setTimeout(() => setSuccessMsg(''), 2500);
  };

  const counts = {
    all: users.length,
    coordinator: users.filter(u => u.role === 'coordinator').length,
    volunteer: users.filter(u => u.role === 'volunteer').length,
    observer: users.filter(u => u.role === 'observer').length,
  };

  return (
    <div className="p-4 max-w-5xl mx-auto space-y-5">
      {/* Success toast */}
      {successMsg && (
        <div className="fixed top-4 left-1/2 -translate-x-1/2 z-50 flex items-center gap-2 bg-green-600 text-white px-4 py-2.5 rounded-xl shadow-lg text-sm">
          <Check className="w-4 h-4" /> {successMsg}
        </div>
      )}

      {/* Summary cards */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3">
        {(['all', 'coordinator', 'volunteer', 'observer'] as const).map(r => (
          <button
            key={r}
            onClick={() => setFilterRole(r === 'all' ? 'all' : r)}
            className={`bg-card border rounded-xl p-4 shadow-sm text-left transition-all hover:shadow-md ${filterRole === r ? 'border-primary ring-1 ring-primary' : 'border-border'}`}
          >
            <p className="text-2xl font-bold">{counts[r as keyof typeof counts]}</p>
            <p className="text-xs text-muted-foreground mt-0.5">
              {r === 'all' ? 'Total de usuários' : roleConfig[r as Role].label + 'es'}
            </p>
          </button>
        ))}
      </div>

      {/* Toolbar */}
      <div className="flex flex-wrap gap-3 items-center justify-between">
        <div className="flex flex-wrap gap-2 items-center flex-1 min-w-0">
          <div className="relative flex-1 min-w-[180px] max-w-xs">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-muted-foreground" />
            <input
              value={search}
              onChange={e => setSearch(e.target.value)}
              placeholder="Buscar por nome ou e-mail..."
              className="w-full bg-card border border-border rounded-lg pl-9 pr-3 py-2 text-sm"
            />
          </div>
          <select
            value={filterStatus}
            onChange={e => setFilterStatus(e.target.value as Status | 'all')}
            className="text-sm bg-card border border-border rounded-lg px-3 py-2 text-foreground"
          >
            <option value="all">Todos os status</option>
            <option value="active">Ativo</option>
            <option value="pending">Pendente</option>
            <option value="inactive">Inativo</option>
          </select>
        </div>
        <button
          onClick={() => { setShowForm(true); setFormErrors({}); }}
          className="flex items-center gap-2 bg-primary text-primary-foreground px-4 py-2 rounded-lg text-sm hover:opacity-90 transition-opacity whitespace-nowrap"
        >
          <Plus className="w-4 h-4" /> Novo Usuário
        </button>
      </div>

      {/* Create user form */}
      {showForm && (
        <div className="bg-card border border-primary rounded-xl p-5 shadow-sm">
          <div className="flex items-center justify-between mb-4">
            <h3 className="font-medium">Criar Novo Usuário</h3>
            <button onClick={() => setShowForm(false)}><X className="w-4 h-4 text-muted-foreground" /></button>
          </div>

          {/* Role picker */}
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-2 mb-4">
            {(Object.keys(roleConfig) as Role[]).map(r => (
              <button
                key={r}
                type="button"
                onClick={() => setForm(f => ({ ...f, role: r }))}
                className={`flex items-start gap-3 p-3 rounded-xl border-2 text-left transition-all ${form.role === r ? 'border-primary bg-primary/5' : 'border-border hover:border-primary/40'}`}
              >
                <div className={`mt-0.5 p-1.5 rounded-lg ${roleConfig[r].bg}`}>
                  <span className={roleConfig[r].color}>{roleConfig[r].icon}</span>
                </div>
                <div>
                  <p className="text-sm font-medium">{roleConfig[r].label}</p>
                  <p className="text-xs text-muted-foreground leading-snug mt-0.5">{roleConfig[r].description}</p>
                </div>
              </button>
            ))}
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
            <div>
              <input
                value={form.name}
                onChange={e => setForm(f => ({ ...f, name: e.target.value }))}
                placeholder="Nome completo*"
                className={`w-full bg-background border rounded-lg px-3 py-2 text-sm ${formErrors.name ? 'border-red-400' : 'border-border'}`}
              />
              {formErrors.name && <p className="text-xs text-red-500 mt-1">{formErrors.name}</p>}
            </div>
            <div>
              <input
                value={form.email}
                onChange={e => setForm(f => ({ ...f, email: e.target.value }))}
                placeholder="E-mail*"
                type="email"
                className={`w-full bg-background border rounded-lg px-3 py-2 text-sm ${formErrors.email ? 'border-red-400' : 'border-border'}`}
              />
              {formErrors.email && <p className="text-xs text-red-500 mt-1">{formErrors.email}</p>}
            </div>
            <input
              value={form.phone}
              onChange={e => setForm(f => ({ ...f, phone: e.target.value }))}
              placeholder="Telefone (opcional)"
              className="w-full bg-background border border-border rounded-lg px-3 py-2 text-sm"
            />
          </div>

          <div className="flex gap-2 mt-4">
            <button onClick={createUser} className="bg-primary text-primary-foreground px-5 py-2 rounded-lg text-sm hover:opacity-90">
              Criar Usuário
            </button>
            <button onClick={() => setShowForm(false)} className="bg-muted text-muted-foreground px-4 py-2 rounded-lg text-sm hover:bg-border">
              Cancelar
            </button>
          </div>
        </div>
      )}

      {/* User list */}
      <div className="bg-card border border-border rounded-xl shadow-sm overflow-hidden">
        {/* Desktop table header */}
        <div className="hidden md:grid grid-cols-[1fr_1fr_140px_110px_80px] gap-4 px-5 py-3 bg-muted/50 border-b border-border text-xs text-muted-foreground font-medium">
          <span>Usuário</span>
          <span>Contato</span>
          <span>Papel</span>
          <span>Status</span>
          <span />
        </div>

        <div className="divide-y divide-border">
          {filtered.map(user => (
            <div key={user.id} className="px-4 md:px-5 py-4">
              {/* Mobile layout */}
              <div className="flex items-start gap-3 md:hidden">
                <Avatar initials={user.avatar} role={user.role} />
                <div className="flex-1 min-w-0">
                  <div className="flex items-start justify-between gap-2">
                    <div>
                      <p className="font-medium text-sm">{user.name}</p>
                      <p className="text-xs text-muted-foreground">{user.email}</p>
                    </div>
                    <UserMenu userId={user.id} status={user.status} menuOpen={menuOpen} setMenuOpen={setMenuOpen} confirmDelete={confirmDelete} setConfirmDelete={setConfirmDelete} onToggle={toggleStatus} onDelete={deleteUser} />
                  </div>
                  <div className="flex flex-wrap gap-2 mt-2 items-center">
                    <RoleBadge role={user.role} userId={user.id} editingRole={editingRole} setEditingRole={setEditingRole} onChangeRole={changeRole} />
                    <StatusDot status={user.status} />
                  </div>
                  <p className="text-xs text-muted-foreground mt-1">Acesso: {user.lastAccess}</p>
                </div>
              </div>

              {/* Desktop row */}
              <div className="hidden md:grid grid-cols-[1fr_1fr_140px_110px_80px] gap-4 items-center">
                <div className="flex items-center gap-3 min-w-0">
                  <Avatar initials={user.avatar} role={user.role} />
                  <div className="min-w-0">
                    <p className="font-medium text-sm truncate">{user.name}</p>
                    <p className="text-xs text-muted-foreground">desde {user.joinDate}</p>
                  </div>
                </div>
                <div className="min-w-0">
                  <p className="text-sm truncate flex items-center gap-1.5">
                    <Mail className="w-3.5 h-3.5 text-muted-foreground flex-shrink-0" />
                    {user.email}
                  </p>
                  <p className="text-xs text-muted-foreground flex items-center gap-1.5 mt-0.5">
                    <Phone className="w-3 h-3 flex-shrink-0" />
                    {user.phone}
                  </p>
                </div>
                <RoleBadge role={user.role} userId={user.id} editingRole={editingRole} setEditingRole={setEditingRole} onChangeRole={changeRole} />
                <div>
                  <StatusDot status={user.status} />
                  <p className="text-xs text-muted-foreground mt-1">{user.lastAccess}</p>
                </div>
                <div className="flex justify-end">
                  <UserMenu userId={user.id} status={user.status} menuOpen={menuOpen} setMenuOpen={setMenuOpen} confirmDelete={confirmDelete} setConfirmDelete={setConfirmDelete} onToggle={toggleStatus} onDelete={deleteUser} />
                </div>
              </div>
            </div>
          ))}
        </div>

        {filtered.length === 0 && (
          <p className="text-center text-muted-foreground py-12 text-sm">Nenhum usuário encontrado.</p>
        )}
      </div>

      {/* Role legend */}
      <div className="bg-card border border-border rounded-xl p-4 shadow-sm">
        <h3 className="text-sm font-medium mb-3">Permissões por papel</h3>
        <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
          {(Object.keys(roleConfig) as Role[]).map(r => (
            <div key={r} className="flex items-start gap-2.5">
              <div className={`p-1.5 rounded-lg flex-shrink-0 ${roleConfig[r].bg}`}>
                <span className={roleConfig[r].color}>{roleConfig[r].icon}</span>
              </div>
              <div>
                <p className={`text-sm font-medium ${roleConfig[r].color}`}>{roleConfig[r].label}</p>
                <p className="text-xs text-muted-foreground leading-snug">{roleConfig[r].description}</p>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}

/* ── Sub-components ── */

function Avatar({ initials, role }: { initials: string; role: Role }) {
  const colors: Record<Role, string> = {
    coordinator: 'bg-amber-500',
    volunteer: 'bg-primary',
    observer: 'bg-slate-400',
  };
  return (
    <div className={`w-9 h-9 rounded-full flex items-center justify-center text-white text-xs font-bold flex-shrink-0 ${colors[role]}`}>
      {initials}
    </div>
  );
}

function StatusDot({ status }: { status: Status }) {
  return (
    <span className={`inline-flex items-center gap-1.5 text-xs font-medium ${statusConfig[status].color}`}>
      <span className={`w-2 h-2 rounded-full ${statusConfig[status].dot}`} />
      {statusConfig[status].label}
    </span>
  );
}

function RoleBadge({
  role, userId, editingRole, setEditingRole, onChangeRole,
}: {
  role: Role; userId: string;
  editingRole: string | null; setEditingRole: (id: string | null) => void;
  onChangeRole: (id: string, role: Role) => void;
}) {
  const isEditing = editingRole === userId;
  return (
    <div className="relative">
      <button
        onClick={() => setEditingRole(isEditing ? null : userId)}
        className={`inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-xs font-medium transition-colors hover:opacity-80 ${roleConfig[role].bg} ${roleConfig[role].color}`}
      >
        {roleConfig[role].icon}
        {roleConfig[role].label}
        <ChevronDown className="w-3 h-3 opacity-60" />
      </button>
      {isEditing && (
        <div className="absolute top-full left-0 mt-1 bg-card border border-border rounded-xl shadow-xl z-20 min-w-[160px] overflow-hidden">
          {(Object.keys(roleConfig) as Role[]).map(r => (
            <button
              key={r}
              onClick={() => onChangeRole(userId, r)}
              className={`w-full flex items-center gap-2.5 px-3 py-2.5 text-sm hover:bg-accent transition-colors ${r === role ? 'bg-accent font-medium' : ''}`}
            >
              <span className={`${roleConfig[r].color}`}>{roleConfig[r].icon}</span>
              {roleConfig[r].label}
              {r === role && <Check className="w-3.5 h-3.5 ml-auto text-primary" />}
            </button>
          ))}
        </div>
      )}
    </div>
  );
}

function UserMenu({
  userId, status, menuOpen, setMenuOpen, confirmDelete, setConfirmDelete, onToggle, onDelete,
}: {
  userId: string; status: Status;
  menuOpen: string | null; setMenuOpen: (id: string | null) => void;
  confirmDelete: string | null; setConfirmDelete: (id: string | null) => void;
  onToggle: (id: string) => void; onDelete: (id: string) => void;
}) {
  const isOpen = menuOpen === userId;
  const isConfirming = confirmDelete === userId;
  return (
    <div className="relative">
      <button
        onClick={() => setMenuOpen(isOpen ? null : userId)}
        className="p-1.5 rounded-lg text-muted-foreground hover:bg-accent hover:text-foreground transition-colors"
      >
        <MoreVertical className="w-4 h-4" />
      </button>
      {isOpen && (
        <div className="absolute right-0 top-full mt-1 bg-card border border-border rounded-xl shadow-xl z-20 min-w-[180px] overflow-hidden">
          <button
            onClick={() => onToggle(userId)}
            className="w-full flex items-center gap-2.5 px-4 py-2.5 text-sm hover:bg-accent transition-colors"
          >
            <Edit2 className="w-4 h-4 text-muted-foreground" />
            {status === 'active' ? 'Desativar usuário' : 'Reativar usuário'}
          </button>
          {isConfirming ? (
            <div className="px-4 py-3 border-t border-border">
              <p className="text-xs text-muted-foreground mb-2">Confirmar exclusão?</p>
              <div className="flex gap-2">
                <button onClick={() => onDelete(userId)} className="flex-1 bg-red-600 text-white text-xs py-1.5 rounded-lg hover:bg-red-700">
                  Excluir
                </button>
                <button onClick={() => setConfirmDelete(null)} className="flex-1 bg-muted text-muted-foreground text-xs py-1.5 rounded-lg hover:bg-border">
                  Cancelar
                </button>
              </div>
            </div>
          ) : (
            <button
              onClick={() => setConfirmDelete(userId)}
              className="w-full flex items-center gap-2.5 px-4 py-2.5 text-sm hover:bg-red-50 dark:hover:bg-red-950/40 text-red-600 transition-colors border-t border-border"
            >
              <Trash2 className="w-4 h-4" />
              Remover usuário
            </button>
          )}
        </div>
      )}
    </div>
  );
}

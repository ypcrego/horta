import { useState } from "react";
import {
  AlertTriangle,
  Minus,
  Plus,
  Filter,
  Wrench,
  Leaf,
  Sprout,
  FlaskConical,
  X,
  Pencil,
  Trash2,
  Check,
  Clock,
  History,
  Package,
  ChevronRight,
  Search,
} from "lucide-react";

type Category =
  | "Ferramentas"
  | "Sementes"
  | "Mudas"
  | "Insumos";
type ItemStatus = "ok" | "low" | "maintenance";
type Tab = "stock" | "requests" | "history";
type ReqStatus = "pending" | "approved" | "denied" | "returned";

interface InventoryItem {
  id: string;
  name: string;
  category: Category;
  quantity: number;
  minQuantity: number;
  unit: string;
  status: ItemStatus;
  location: string;
  description: string;
}

interface UseRequest {
  id: string;
  itemId: string;
  itemName: string;
  volunteer: string;
  qty: number;
  unit: string;
  reason: string;
  requestedAt: string;
  returnDate: string;
  status: ReqStatus;
}

interface HistoryEntry {
  id: string;
  itemName: string;
  volunteer: string;
  qty: number;
  unit: string;
  action:
    | "retirada"
    | "devolução"
    | "cadastro"
    | "manutenção"
    | "baixa";
  date: string;
}

// ─── initial data ────────────────────────────────────────────────────────────

const seed: InventoryItem[] = [
  {
    id: "1",
    name: "Enxada grande",
    category: "Ferramentas",
    quantity: 8,
    minQuantity: 5,
    unit: "unid.",
    status: "ok",
    location: "Depósito A",
    description:
      "Enxadas de cabo longo para revolvimento do solo.",
  },
  {
    id: "2",
    name: "Regador 10L",
    category: "Ferramentas",
    quantity: 4,
    minQuantity: 4,
    unit: "unid.",
    status: "ok",
    location: "Depósito A",
    description: "Regadores plásticos verdes de 10 litros.",
  },
  {
    id: "3",
    name: "Tesoura de poda",
    category: "Ferramentas",
    quantity: 2,
    minQuantity: 3,
    unit: "unid.",
    status: "maintenance",
    location: "Depósito B",
    description:
      "Tesouras com mola de retorno. 1 aguardando afiação.",
  },
  {
    id: "4",
    name: "Mangueira 20m",
    category: "Ferramentas",
    quantity: 3,
    minQuantity: 2,
    unit: "unid.",
    status: "ok",
    location: "Depósito A",
    description: "",
  },
  {
    id: "5",
    name: "Semente de cenoura",
    category: "Sementes",
    quantity: 2,
    minQuantity: 5,
    unit: "pacotes",
    status: "low",
    location: "Armário 1",
    description: "Variedade Nantes. Validade até Dez 2026.",
  },
  {
    id: "6",
    name: "Semente de alface",
    category: "Sementes",
    quantity: 8,
    minQuantity: 4,
    unit: "pacotes",
    status: "ok",
    location: "Armário 1",
    description: "",
  },
  {
    id: "7",
    name: "Semente de tomate",
    category: "Sementes",
    quantity: 3,
    minQuantity: 4,
    unit: "pacotes",
    status: "low",
    location: "Armário 1",
    description: "Variedade cereja.",
  },
  {
    id: "8",
    name: "Semente de coentro",
    category: "Sementes",
    quantity: 6,
    minQuantity: 3,
    unit: "pacotes",
    status: "ok",
    location: "Armário 1",
    description: "",
  },
  {
    id: "9",
    name: "Muda de rúcula",
    category: "Mudas",
    quantity: 40,
    minQuantity: 20,
    unit: "mudas",
    status: "ok",
    location: "Estufa",
    description: "",
  },
  {
    id: "10",
    name: "Muda de brócolis",
    category: "Mudas",
    quantity: 15,
    minQuantity: 10,
    unit: "mudas",
    status: "ok",
    location: "Estufa",
    description: "",
  },
  {
    id: "11",
    name: "Muda de couve",
    category: "Mudas",
    quantity: 8,
    minQuantity: 10,
    unit: "mudas",
    status: "low",
    location: "Estufa",
    description: "",
  },
  {
    id: "12",
    name: "Adubo orgânico",
    category: "Insumos",
    quantity: 3,
    minQuantity: 2,
    unit: "sacos 20kg",
    status: "ok",
    location: "Depósito B",
    description: "",
  },
  {
    id: "13",
    name: "Calcário agrícola",
    category: "Insumos",
    quantity: 1,
    minQuantity: 2,
    unit: "sacos 20kg",
    status: "low",
    location: "Depósito B",
    description: "",
  },
  {
    id: "14",
    name: "Calda bordalesa",
    category: "Insumos",
    quantity: 4,
    minQuantity: 2,
    unit: "litros",
    status: "ok",
    location: "Armário 2",
    description: "",
  },
  {
    id: "15",
    name: "Composto Orgânico Produzido",
    category: "Insumos",
    quantity: 150,
    minQuantity: 50,
    unit: "kg",
    status: "ok",
    location: "Área de Compostagem",
    description: "Composto gerado no próprio local.",
  },
];

const seedRequests: UseRequest[] = [
  {
    id: "r1",
    itemId: "1",
    itemName: "Enxada grande",
    volunteer: "Carlos Santos",
    qty: 2,
    unit: "unid.",
    reason: "Preparo do Canteiro 8 para novo ciclo",
    requestedAt: "Hoje, 08:30",
    returnDate: "13/06/2026",
    status: "pending",
  },
  {
    id: "r2",
    itemId: "4",
    itemName: "Mangueira 20m",
    volunteer: "Ana Lima",
    qty: 1,
    unit: "unid.",
    reason: "Irrigação dos canteiros 1-4 desta semana",
    requestedAt: "Hoje, 07:15",
    returnDate: "12/06/2026",
    status: "pending",
  },
  {
    id: "r3",
    itemId: "14",
    itemName: "Calda bordalesa",
    volunteer: "Pedro Costa",
    qty: 1,
    unit: "litros",
    reason: "Tratamento de pragas no Canteiro 7",
    requestedAt: "Ontem, 16:00",
    returnDate: "—",
    status: "approved",
  },
  {
    id: "r4",
    itemId: "9",
    itemName: "Muda de rúcula",
    volunteer: "Maria Souza",
    qty: 10,
    unit: "mudas",
    reason: "Replantio após geada no Canteiro 2",
    requestedAt: "Ontem, 14:20",
    returnDate: "—",
    status: "approved",
  },
  {
    id: "r5",
    itemId: "2",
    itemName: "Regador 10L",
    volunteer: "João Ferreira",
    qty: 2,
    unit: "unid.",
    reason: "Irrigação manual do setor de mudas",
    requestedAt: "09/06, 09:00",
    returnDate: "10/06/2026",
    status: "returned",
  },
];

const seedHistory: HistoryEntry[] = [
  {
    id: "h1",
    itemName: "Muda de rúcula",
    volunteer: "Maria Souza",
    qty: 10,
    unit: "mudas",
    action: "retirada",
    date: "Ontem, 14:22",
  },
  {
    id: "h2",
    itemName: "Calda bordalesa",
    volunteer: "Pedro Costa",
    qty: 1,
    unit: "litros",
    action: "retirada",
    date: "Ontem, 16:05",
  },
  {
    id: "h3",
    itemName: "Regador 10L",
    volunteer: "João Ferreira",
    qty: 2,
    unit: "unid.",
    action: "devolução",
    date: "10/06, 17:00",
  },
  {
    id: "h4",
    itemName: "Semente de cenoura",
    volunteer: "Sistema",
    qty: 3,
    unit: "pacotes",
    action: "baixa",
    date: "08/06, 10:00",
  },
  {
    id: "h5",
    itemName: "Tesoura de poda",
    volunteer: "Ana Lima",
    qty: 1,
    unit: "unid.",
    action: "manutenção",
    date: "07/06, 08:30",
  },
  {
    id: "h6",
    itemName: "Muda de brócolis",
    volunteer: "Sistema",
    qty: 20,
    unit: "mudas",
    action: "cadastro",
    date: "05/06, 09:00",
  },
];

// ─── config ──────────────────────────────────────────────────────────────────

const categoryIcons: Record<Category, React.ReactNode> = {
  Ferramentas: <Wrench className="w-4 h-4" />,
  Sementes: <Leaf className="w-4 h-4" />,
  Mudas: <Sprout className="w-4 h-4" />,
  Insumos: <FlaskConical className="w-4 h-4" />,
};
const categories: Category[] = [
  "Ferramentas",
  "Sementes",
  "Mudas",
  "Insumos",
];

const statusConfig: Record<
  ItemStatus,
  { label: string; cls: string }
> = {
  ok: {
    label: "OK",
    cls: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
  },
  low: {
    label: "Baixo",
    cls: "bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300",
  },
  maintenance: {
    label: "Manutenção",
    cls: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
  },
};

const reqStatusConfig: Record<
  ReqStatus,
  { label: string; cls: string }
> = {
  pending: {
    label: "Pendente",
    cls: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
  },
  approved: {
    label: "Aprovado",
    cls: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
  },
  denied: {
    label: "Negado",
    cls: "bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300",
  },
  returned: {
    label: "Devolvido",
    cls: "bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-300",
  },
};

const historyActionConfig: Record<
  HistoryEntry["action"],
  { label: string; cls: string; icon: React.ReactNode }
> = {
  retirada: {
    label: "Retirada",
    cls: "bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300",
    icon: <ChevronRight className="w-3 h-3" />,
  },
  devolução: {
    label: "Devolução",
    cls: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
    icon: <Check className="w-3 h-3" />,
  },
  cadastro: {
    label: "Cadastro",
    cls: "bg-purple-100 text-purple-700 dark:bg-purple-950 dark:text-purple-300",
    icon: <Plus className="w-3 h-3" />,
  },
  manutenção: {
    label: "Manutenção",
    cls: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
    icon: <Wrench className="w-3 h-3" />,
  },
  baixa: {
    label: "Baixa",
    cls: "bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300",
    icon: <Minus className="w-3 h-3" />,
  },
};

// ─── blank form ──────────────────────────────────────────────────────────────

const blankItem = (): Omit<InventoryItem, "id" | "status"> => ({
  name: "",
  category: "Ferramentas",
  quantity: 1,
  minQuantity: 1,
  unit: "unid.",
  location: "",
  description: "",
});

// ─── component ───────────────────────────────────────────────────────────────

export function CoordinatorInventory() {
  const [tab, setTab] = useState<Tab>("stock");
  const [items, setItems] = useState<InventoryItem[]>(seed);
  const [requests, setRequests] =
    useState<UseRequest[]>(seedRequests);
  const [history] = useState<HistoryEntry[]>(seedHistory);

  // stock filters
  const [filterCategory, setFilterCategory] = useState<
    Category | "Todos"
  >("Todos");
  const [filterStatus, setFilterStatus] = useState<
    ItemStatus | "Todos"
  >("Todos");
  const [search, setSearch] = useState("");

  // form/edit state
  const [formOpen, setFormOpen] = useState(false);
  const [editingId, setEditingId] = useState<string | null>(
    null,
  );
  const [form, setForm] = useState(blankItem());

  // detail panel
  const [detailId, setDetailId] = useState<string | null>(null);

  // delete confirm
  const [deleteId, setDeleteId] = useState<string | null>(null);

  // ── derived ──
  const filtered = items.filter(
    (i) =>
      (filterCategory === "Todos" ||
        i.category === filterCategory) &&
      (filterStatus === "Todos" || i.status === filterStatus) &&
      (search === "" ||
        i.name.toLowerCase().includes(search.toLowerCase())),
  );
  const alertCount = items.filter(
    (i) => i.status !== "ok",
  ).length;
  const pendingCount = requests.filter(
    (r) => r.status === "pending",
  ).length;

  const summaryByCategory = categories.map((cat) => ({
    cat,
    count: items.filter((i) => i.category === cat).length,
    alerts: items.filter(
      (i) => i.category === cat && i.status !== "ok",
    ).length,
  }));

  // ── stock actions ──
  const recalcStatus = (item: InventoryItem): ItemStatus => {
    if (item.status === "maintenance") return "maintenance";
    return item.quantity <= item.minQuantity ? "low" : "ok";
  };

  const adjust = (id: string, delta: number) => {
    setItems((prev) =>
      prev.map((item) => {
        if (item.id !== id) return item;
        const q = Math.max(0, item.quantity + delta);
        return {
          ...item,
          quantity: q,
          status: recalcStatus({ ...item, quantity: q }),
        };
      }),
    );
  };

  const openAdd = () => {
    setEditingId(null);
    setForm(blankItem());
    setFormOpen(true);
  };

  const openEdit = (item: InventoryItem) => {
    setEditingId(item.id);
    setForm({
      name: item.name,
      category: item.category,
      quantity: item.quantity,
      minQuantity: item.minQuantity,
      unit: item.unit,
      location: item.location,
      description: item.description,
    });
    setFormOpen(true);
    setDetailId(null);
  };

  const saveForm = () => {
    if (!form.name.trim()) return;
    if (editingId) {
      setItems((prev) =>
        prev.map((i) => {
          if (i.id !== editingId) return i;
          const updated = { ...i, ...form };
          return { ...updated, status: recalcStatus(updated) };
        }),
      );
    } else {
      const newItem: InventoryItem = {
        id: Date.now().toString(),
        ...form,
        status:
          form.quantity <= form.minQuantity ? "low" : "ok",
      };
      setItems((prev) => [newItem, ...prev]);
    }
    setFormOpen(false);
  };

  const toggleMaintenance = (id: string) => {
    setItems((prev) =>
      prev.map((i) => {
        if (i.id !== id) return i;
        const newStatus: ItemStatus =
          i.status === "maintenance"
            ? i.quantity <= i.minQuantity
              ? "low"
              : "ok"
            : "maintenance";
        return { ...i, status: newStatus };
      }),
    );
  };

  const deleteItem = (id: string) => {
    setItems((prev) => prev.filter((i) => i.id !== id));
    setDeleteId(null);
    setDetailId(null);
  };

  // ── request actions ──
  const updateRequest = (id: string, status: ReqStatus) => {
    setRequests((prev) =>
      prev.map((r) => (r.id === id ? { ...r, status } : r)),
    );
  };

  const detailItem =
    items.find((i) => i.id === detailId) ?? null;

  // ─── render ───────────────────────────────────────────────────────────────

  return (
    <div className="p-4 max-w-7xl mx-auto space-y-5">
      {/* Summary cards */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3">
        {summaryByCategory.map(({ cat, count, alerts }) => (
          <div
            key={cat}
            className="bg-card border border-border rounded-xl p-4 shadow-sm"
          >
            <div className="flex items-center gap-2 mb-2">
              <div className="p-1.5 bg-accent rounded-lg text-muted-foreground">
                {categoryIcons[cat]}
              </div>
              {alerts > 0 && (
                <span className="text-xs bg-red-100 text-red-600 dark:bg-red-950 dark:text-red-300 px-1.5 py-0.5 rounded font-medium">
                  {alerts} alerta{alerts > 1 ? "s" : ""}
                </span>
              )}
            </div>
            <p className="text-xl font-bold">{count}</p>
            <p className="text-xs text-muted-foreground">
              {cat}
            </p>
          </div>
        ))}
      </div>

      {/* Tabs */}
      <div className="flex gap-1 bg-muted p-1 rounded-xl w-fit">
        {(
          [
            ["stock", "Estoque"],
            [
              "requests",
              `Solicitações${pendingCount ? ` (${pendingCount})` : ""}`,
            ],
            ["history", "Histórico"],
          ] as [Tab, string][]
        ).map(([id, label]) => (
          <button
            key={id}
            onClick={() => setTab(id)}
            className={`px-4 py-2 rounded-lg text-sm font-medium transition-colors ${tab === id ? "bg-card shadow-sm text-foreground" : "text-muted-foreground hover:text-foreground"}`}
          >
            {label}
          </button>
        ))}
      </div>

      {/* ── TAB: STOCK ── */}
      {tab === "stock" && (
        <div className="space-y-4">
          {alertCount > 0 && (
            <div className="flex items-center gap-3 px-4 py-3 bg-amber-50 dark:bg-amber-950/40 border border-amber-200 dark:border-amber-800 rounded-xl text-sm text-amber-700 dark:text-amber-300">
              <AlertTriangle className="w-4 h-4 flex-shrink-0" />
              <span>
                {alertCount} ite
                {alertCount > 1 ? "ns precisam" : "m precisa"}{" "}
                de atenção
              </span>
            </div>
          )}

          {/* Toolbar */}
          <div className="flex flex-wrap gap-2 items-center justify-between">
            <div className="flex flex-wrap gap-2 items-center">
              <div className="relative">
                <Search className="absolute left-2.5 top-1/2 -translate-y-1/2 w-3.5 h-3.5 text-muted-foreground" />
                <input
                  value={search}
                  onChange={(e) => setSearch(e.target.value)}
                  placeholder="Buscar item..."
                  className="pl-8 pr-3 py-1.5 bg-card border border-border rounded-lg text-sm w-40"
                />
              </div>
              <Filter className="w-4 h-4 text-muted-foreground" />
              <select
                value={filterCategory}
                onChange={(e) =>
                  setFilterCategory(
                    e.target.value as Category | "Todos",
                  )
                }
                className="text-sm bg-card border border-border rounded-lg px-2 py-1.5 text-foreground"
              >
                <option value="Todos">Todas</option>
                {categories.map((c) => (
                  <option key={c}>{c}</option>
                ))}
              </select>
              <select
                value={filterStatus}
                onChange={(e) =>
                  setFilterStatus(
                    e.target.value as ItemStatus | "Todos",
                  )
                }
                className="text-sm bg-card border border-border rounded-lg px-2 py-1.5 text-foreground"
              >
                <option value="Todos">Todos os status</option>
                <option value="ok">OK</option>
                <option value="low">Estoque Baixo</option>
                <option value="maintenance">Manutenção</option>
              </select>
            </div>
            <button
              onClick={openAdd}
              className="flex items-center gap-2 bg-primary text-primary-foreground px-4 py-2 rounded-lg text-sm hover:opacity-90 transition-opacity"
            >
              <Plus className="w-4 h-4" /> Cadastrar Item
            </button>
          </div>

          <div className="grid grid-cols-1 lg:grid-cols-5 gap-4">
            {/* Table */}
            <div
              className={`${detailItem ? "lg:col-span-3" : "lg:col-span-5"} bg-card border border-border rounded-xl shadow-sm overflow-hidden`}
            >
              <div className="overflow-x-auto">
                <table className="w-full text-sm">
                  <thead>
                    <tr className="bg-muted/50 border-b border-border">
                      <th className="text-left px-4 py-3 text-muted-foreground font-medium">
                        Item
                      </th>
                      <th className="text-left px-4 py-3 text-muted-foreground font-medium hidden sm:table-cell">
                        Categoria
                      </th>
                      <th className="text-left px-4 py-3 text-muted-foreground font-medium">
                        Status
                      </th>
                      <th className="text-center px-4 py-3 text-muted-foreground font-medium">
                        Qtd.
                      </th>
                      <th className="text-center px-4 py-3 text-muted-foreground font-medium">
                        Ações
                      </th>
                    </tr>
                  </thead>
                  <tbody>
                    {filtered.map((item) => (
                      <tr
                        key={item.id}
                        className={`border-b border-border last:border-0 hover:bg-accent/40 transition-colors cursor-pointer ${detailId === item.id ? "bg-accent/60" : ""}`}
                        onClick={() =>
                          setDetailId(
                            detailId === item.id
                              ? null
                              : item.id,
                          )
                        }
                      >
                        <td className="px-4 py-3">
                          <div className="font-medium text-foreground">
                            {item.name}
                          </div>
                          <div className="text-xs text-muted-foreground">
                            {item.location}
                          </div>
                        </td>
                        <td className="px-4 py-3 hidden sm:table-cell">
                          <div className="flex items-center gap-1.5 text-muted-foreground">
                            {categoryIcons[item.category]}
                            <span>{item.category}</span>
                          </div>
                        </td>
                        <td className="px-4 py-3">
                          <span
                            className={`text-xs px-2 py-0.5 rounded-full font-medium ${statusConfig[item.status].cls}`}
                          >
                            {statusConfig[item.status].label}
                          </span>
                        </td>
                        <td
                          className="px-4 py-3"
                          onClick={(e) => e.stopPropagation()}
                        >
                          <div className="flex items-center gap-1 justify-center">
                            <button
                              onClick={() =>
                                adjust(item.id, -1)
                              }
                              className="w-6 h-6 flex items-center justify-center rounded bg-muted hover:bg-border transition-colors"
                            >
                              <Minus className="w-3 h-3" />
                            </button>
                            <span className="w-12 text-center font-medium text-xs">
                              {item.quantity}{" "}
                              <span className="text-muted-foreground">
                                {item.unit}
                              </span>
                            </span>
                            <button
                              onClick={() => adjust(item.id, 1)}
                              className="w-6 h-6 flex items-center justify-center rounded bg-muted hover:bg-border transition-colors"
                            >
                              <Plus className="w-3 h-3" />
                            </button>
                          </div>
                        </td>
                        <td
                          className="px-4 py-3"
                          onClick={(e) => e.stopPropagation()}
                        >
                          <div className="flex items-center gap-1 justify-center">
                            <button
                              onClick={() => openEdit(item)}
                              title="Editar"
                              className="p-1.5 rounded-lg hover:bg-accent text-muted-foreground hover:text-foreground transition-colors"
                            >
                              <Pencil className="w-3.5 h-3.5" />
                            </button>
                            <button
                              onClick={() =>
                                toggleMaintenance(item.id)
                              }
                              title={
                                item.status === "maintenance"
                                  ? "Reativar"
                                  : "Enviar para manutenção"
                              }
                              className={`p-1.5 rounded-lg transition-colors ${item.status === "maintenance" ? "text-amber-600 bg-amber-50 dark:bg-amber-950" : "hover:bg-accent text-muted-foreground hover:text-amber-600"}`}
                            >
                              <Wrench className="w-3.5 h-3.5" />
                            </button>
                            <button
                              onClick={() =>
                                setDeleteId(item.id)
                              }
                              title="Excluir"
                              className="p-1.5 rounded-lg hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600 transition-colors"
                            >
                              <Trash2 className="w-3.5 h-3.5" />
                            </button>
                          </div>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
                {filtered.length === 0 && (
                  <p className="text-center text-muted-foreground py-10 text-sm">
                    Nenhum item encontrado.
                  </p>
                )}
              </div>
            </div>

            {/* Detail panel */}
            {detailItem && (
              <div className="lg:col-span-2 bg-card border border-border rounded-xl shadow-sm p-5 space-y-4">
                <div className="flex items-start justify-between">
                  <h3 className="font-medium">
                    {detailItem.name}
                  </h3>
                  <button onClick={() => setDetailId(null)}>
                    <X className="w-4 h-4 text-muted-foreground" />
                  </button>
                </div>

                <div className="flex items-center gap-2">
                  {categoryIcons[detailItem.category]}
                  <span className="text-sm text-muted-foreground">
                    {detailItem.category}
                  </span>
                  <span
                    className={`ml-auto text-xs px-2 py-0.5 rounded-full font-medium ${statusConfig[detailItem.status].cls}`}
                  >
                    {statusConfig[detailItem.status].label}
                  </span>
                </div>

                {/* Progress bar */}
                <div>
                  <div className="flex justify-between text-xs text-muted-foreground mb-1">
                    <span>Estoque atual</span>
                    <span>
                      {detailItem.quantity} / mín.{" "}
                      {detailItem.minQuantity} {detailItem.unit}
                    </span>
                  </div>
                  <div className="w-full bg-muted rounded-full h-2.5">
                    <div
                      className={`h-2.5 rounded-full ${detailItem.status === "ok" ? "bg-green-500" : detailItem.status === "low" ? "bg-red-500" : "bg-amber-500"}`}
                      style={{
                        width: `${Math.min(100, (detailItem.quantity / (detailItem.minQuantity * 2)) * 100)}%`,
                      }}
                    />
                  </div>
                </div>

                <div className="grid grid-cols-2 gap-2 text-sm">
                  <div className="bg-accent rounded-lg p-3">
                    <p className="text-xs text-muted-foreground mb-0.5">
                      Localização
                    </p>
                    <p className="font-medium">
                      {detailItem.location || "—"}
                    </p>
                  </div>
                  <div className="bg-accent rounded-lg p-3">
                    <p className="text-xs text-muted-foreground mb-0.5">
                      Unidade
                    </p>
                    <p className="font-medium">
                      {detailItem.unit}
                    </p>
                  </div>
                </div>

                {detailItem.description && (
                  <p className="text-xs text-muted-foreground bg-accent rounded-lg p-3 leading-relaxed">
                    {detailItem.description}
                  </p>
                )}

                <div className="flex gap-2 pt-1">
                  <button
                    onClick={() => openEdit(detailItem)}
                    className="flex-1 flex items-center justify-center gap-1.5 py-2 rounded-lg bg-primary text-primary-foreground text-sm hover:opacity-90"
                  >
                    <Pencil className="w-3.5 h-3.5" /> Editar
                  </button>
                  <button
                    onClick={() =>
                      toggleMaintenance(detailItem.id)
                    }
                    className={`flex items-center gap-1.5 px-3 py-2 rounded-lg text-sm transition-colors ${detailItem.status === "maintenance" ? "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300" : "bg-muted text-muted-foreground hover:bg-border"}`}
                  >
                    <Wrench className="w-3.5 h-3.5" />
                  </button>
                  <button
                    onClick={() => setDeleteId(detailItem.id)}
                    className="flex items-center gap-1.5 px-3 py-2 rounded-lg bg-red-50 dark:bg-red-950 text-red-600 dark:text-red-400 text-sm hover:bg-red-100 transition-colors"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                  </button>
                </div>
              </div>
            )}
          </div>
        </div>
      )}

      {/* ── TAB: REQUESTS ── */}
      {tab === "requests" && (
        <div className="space-y-4">
          {pendingCount > 0 && (
            <div className="flex items-center gap-3 px-4 py-3 bg-amber-50 dark:bg-amber-950/40 border border-amber-200 dark:border-amber-800 rounded-xl text-sm text-amber-700 dark:text-amber-300">
              <Clock className="w-4 h-4 flex-shrink-0" />
              <span>
                {pendingCount} solicitaç
                {pendingCount > 1
                  ? "ões aguardam"
                  : "ão aguarda"}{" "}
                sua aprovação
              </span>
            </div>
          )}

          <div className="space-y-3">
            {(
              [
                "pending",
                "approved",
                "denied",
                "returned",
              ] as ReqStatus[]
            ).map((status) => {
              const group = requests.filter(
                (r) => r.status === status,
              );
              if (group.length === 0) return null;
              return (
                <div key={status}>
                  <h3 className="text-xs font-medium text-muted-foreground uppercase tracking-wider mb-2 px-1">
                    {reqStatusConfig[status].label} (
                    {group.length})
                  </h3>
                  <div className="space-y-2">
                    {group.map((req) => (
                      <div
                        key={req.id}
                        className="bg-card border border-border rounded-xl p-4 shadow-sm"
                      >
                        <div className="flex items-start gap-3">
                          <div className="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-primary-foreground text-sm font-bold flex-shrink-0">
                            {req.volunteer
                              .split(" ")
                              .map((n) => n[0])
                              .join("")
                              .slice(0, 2)}
                          </div>
                          <div className="flex-1 min-w-0">
                            <div className="flex items-start justify-between gap-2 mb-1">
                              <div>
                                <p className="font-medium text-sm">
                                  {req.volunteer}
                                </p>
                                <p className="text-xs text-muted-foreground">
                                  solicitou {req.qty} {req.unit}{" "}
                                  de{" "}
                                  <span className="font-medium text-foreground">
                                    {req.itemName}
                                  </span>
                                </p>
                              </div>
                              <span
                                className={`text-xs px-2 py-0.5 rounded-full font-medium flex-shrink-0 ${reqStatusConfig[req.status].cls}`}
                              >
                                {
                                  reqStatusConfig[req.status]
                                    .label
                                }
                              </span>
                            </div>
                            <p className="text-xs text-muted-foreground bg-accent rounded-lg px-3 py-2 mt-2 leading-relaxed">
                              {req.reason}
                            </p>
                            <div className="flex items-center gap-3 mt-2 text-xs text-muted-foreground">
                              <span className="flex items-center gap-1">
                                <Clock className="w-3 h-3" />
                                {req.requestedAt}
                              </span>
                              {req.returnDate !== "—" && (
                                <span>
                                  · Devolução: {req.returnDate}
                                </span>
                              )}
                            </div>
                          </div>
                        </div>

                        {req.status === "pending" && (
                          <div className="flex gap-2 mt-3 pt-3 border-t border-border">
                            <button
                              onClick={() =>
                                updateRequest(
                                  req.id,
                                  "approved",
                                )
                              }
                              className="flex-1 flex items-center justify-center gap-1.5 py-2 bg-primary text-primary-foreground rounded-lg text-sm hover:opacity-90"
                            >
                              <Check className="w-3.5 h-3.5" />{" "}
                              Aprovar
                            </button>
                            <button
                              onClick={() =>
                                updateRequest(req.id, "denied")
                              }
                              className="flex-1 flex items-center justify-center gap-1.5 py-2 bg-red-50 dark:bg-red-950 text-red-600 dark:text-red-400 rounded-lg text-sm hover:bg-red-100 transition-colors"
                            >
                              <X className="w-3.5 h-3.5" />{" "}
                              Negar
                            </button>
                          </div>
                        )}
                        {req.status === "approved" && (
                          <div className="mt-3 pt-3 border-t border-border">
                            <button
                              onClick={() =>
                                updateRequest(
                                  req.id,
                                  "returned",
                                )
                              }
                              className="w-full py-2 bg-muted text-muted-foreground hover:bg-border rounded-lg text-sm transition-colors flex items-center justify-center gap-1.5"
                            >
                              <Package className="w-3.5 h-3.5" />{" "}
                              Registrar devolução
                            </button>
                          </div>
                        )}
                      </div>
                    ))}
                  </div>
                </div>
              );
            })}

            {requests.length === 0 && (
              <div className="text-center py-16">
                <Package className="w-10 h-10 text-muted-foreground mx-auto mb-3" />
                <p className="font-medium">
                  Nenhuma solicitação
                </p>
                <p className="text-sm text-muted-foreground">
                  As solicitações dos voluntários aparecerão
                  aqui.
                </p>
              </div>
            )}
          </div>
        </div>
      )}

      {/* ── TAB: HISTORY ── */}
      {tab === "history" && (
        <div className="bg-card border border-border rounded-xl shadow-sm overflow-hidden">
          <div className="px-4 py-3 border-b border-border flex items-center gap-2">
            <History className="w-4 h-4 text-muted-foreground" />
            <h3 className="text-sm font-medium">
              Histórico de movimentações
            </h3>
          </div>
          <div className="divide-y divide-border">
            {history.map((h) => (
              <div
                key={h.id}
                className="flex items-center gap-4 px-4 py-3"
              >
                <div
                  className={`w-7 h-7 rounded-full flex items-center justify-center flex-shrink-0 ${historyActionConfig[h.action].cls}`}
                >
                  {historyActionConfig[h.action].icon}
                </div>
                <div className="flex-1 min-w-0">
                  <p className="text-sm">
                    <span className="font-medium">
                      {h.volunteer}
                    </span>
                    <span className="text-muted-foreground">
                      {" "}
                      · {h.action} de{" "}
                    </span>
                    <span className="font-medium">
                      {h.qty} {h.unit} {h.itemName}
                    </span>
                  </p>
                  <p className="text-xs text-muted-foreground">
                    {h.date}
                  </p>
                </div>
                <span
                  className={`text-xs px-2 py-0.5 rounded-full font-medium flex-shrink-0 ${historyActionConfig[h.action].cls}`}
                >
                  {historyActionConfig[h.action].label}
                </span>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* ── FORM MODAL ── */}
      {formOpen && (
        <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-lg shadow-2xl max-h-[90vh] overflow-y-auto">
            <div className="flex items-center justify-between px-5 py-4 border-b border-border">
              <h2 className="font-medium">
                {editingId
                  ? "Editar Item"
                  : "Cadastrar Novo Item"}
              </h2>
              <button onClick={() => setFormOpen(false)}>
                <X className="w-5 h-5 text-muted-foreground" />
              </button>
            </div>
            <div className="p-5 space-y-4">
              <div>
                <label className="block text-sm font-medium mb-1.5">
                  Nome do item *
                </label>
                <input
                  value={form.name}
                  onChange={(e) =>
                    setForm((f) => ({
                      ...f,
                      name: e.target.value,
                    }))
                  }
                  placeholder="Ex: Enxada grande"
                  className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                />
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Categoria *
                  </label>
                  <select
                    value={form.category}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        category: e.target.value as Category,
                      }))
                    }
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  >
                    {categories.map((c) => (
                      <option key={c}>{c}</option>
                    ))}
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Unidade *
                  </label>
                  <input
                    value={form.unit}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        unit: e.target.value,
                      }))
                    }
                    placeholder="unid., kg, litros..."
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Quantidade inicial *
                  </label>
                  <input
                    type="number"
                    min={0}
                    value={form.quantity}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        quantity: parseInt(e.target.value) || 0,
                      }))
                    }
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Qtd. mínima (alerta)
                  </label>
                  <input
                    type="number"
                    min={0}
                    value={form.minQuantity}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        minQuantity:
                          parseInt(e.target.value) || 0,
                      }))
                    }
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
              </div>
              <div>
                <label className="block text-sm font-medium mb-1.5">
                  Localização
                </label>
                <input
                  value={form.location}
                  onChange={(e) =>
                    setForm((f) => ({
                      ...f,
                      location: e.target.value,
                    }))
                  }
                  placeholder="Ex: Depósito A, Armário 1..."
                  className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                />
              </div>
              <div>
                <label className="block text-sm font-medium mb-1.5">
                  Observações
                </label>
                <textarea
                  value={form.description}
                  onChange={(e) =>
                    setForm((f) => ({
                      ...f,
                      description: e.target.value,
                    }))
                  }
                  rows={3}
                  placeholder="Detalhes, validade, condições especiais..."
                  className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary"
                />
              </div>
            </div>
            <div className="flex gap-3 px-5 py-4 border-t border-border">
              <button
                onClick={saveForm}
                disabled={!form.name.trim()}
                className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50"
              >
                {editingId
                  ? "Salvar alterações"
                  : "Cadastrar item"}
              </button>
              <button
                onClick={() => setFormOpen(false)}
                className="px-4 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border transition-colors"
              >
                Cancelar
              </button>
            </div>
          </div>
        </div>
      )}

      {/* ── DELETE CONFIRM ── */}
      {deleteId && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-sm p-6 shadow-2xl text-center">
            <div className="w-12 h-12 bg-red-100 dark:bg-red-950 rounded-full flex items-center justify-center mx-auto mb-4">
              <Trash2 className="w-6 h-6 text-red-600 dark:text-red-400" />
            </div>
            <h3 className="font-medium mb-2">Excluir item?</h3>
            <p className="text-sm text-muted-foreground mb-5">
              Esta ação não pode ser desfeita. O item será
              removido permanentemente do inventário.
            </p>
            <div className="flex gap-3">
              <button
                onClick={() => setDeleteId(null)}
                className="flex-1 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border transition-colors"
              >
                Cancelar
              </button>
              <button
                onClick={() => deleteItem(deleteId)}
                className="flex-1 py-2.5 bg-red-600 text-white rounded-xl text-sm hover:bg-red-700 transition-colors"
              >
                Excluir
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
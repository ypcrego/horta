import { useState } from "react";
import {
  ArrowLeft,
  Search,
  Plus,
  X,
  Clock,
  Check,
  RotateCcw,
  Wrench,
  Leaf,
  Package,
} from "lucide-react";
import { motion, AnimatePresence } from "motion/react";

interface Tool {
  id: string;
  name: string;
  status: "available" | "in_use" | "maintenance";
  location: string;
  usedBy?: string;
  lastUsed?: string;
  quantity: number;
}

interface Plant {
  id: string;
  name: string;
  type: "seed" | "seedling" | "insumo";
  quantity: number;
  unit: string;
  location: string;
  season: string;
}

type ReqStatus = "pending" | "approved" | "denied" | "returned";

interface UseRequest {
  id: string;
  toolId: string;
  toolName: string;
  qty: number;
  reason: string;
  returnDate: string;
  requestedAt: string;
  status: ReqStatus;
}

type Tab = "tools" | "plants" | "requests";

const allTools: Tool[] = [
  {
    id: "1",
    name: "Enxada grande",
    status: "available",
    location: "Depósito A",
    quantity: 8,
  },
  {
    id: "2",
    name: "Regador 10L",
    status: "available",
    location: "Depósito A",
    quantity: 4,
  },
  {
    id: "3",
    name: "Tesoura de poda",
    status: "maintenance",
    location: "Depósito B",
    quantity: 2,
  },
  {
    id: "4",
    name: "Mangueira 20m",
    status: "in_use",
    location: "Depósito A",
    usedBy: "Carlos Santos",
    lastUsed: "Hoje",
    quantity: 3,
  },
  {
    id: "5",
    name: "Ancinho",
    status: "available",
    location: "Depósito A",
    quantity: 5,
  },
  {
    id: "6",
    name: "Pá de jardinagem",
    status: "available",
    location: "Depósito B",
    quantity: 6,
  },
  {
    id: "7",
    name: "Luvas de proteção",
    status: "available",
    location: "Armário 1",
    quantity: 10,
  },
  {
    id: "8",
    name: "Pulverizador 5L",
    status: "in_use",
    location: "Depósito B",
    usedBy: "Maria Souza",
    lastUsed: "Ontem",
    quantity: 2,
  },
];

const allPlants: Plant[] = [
  {
    id: "p1",
    name: "Semente de alface",
    type: "seed",
    quantity: 8,
    unit: "pacotes",
    location: "Armário 1",
    season: "Ano todo",
  },
  {
    id: "p2",
    name: "Semente de cenoura",
    type: "seed",
    quantity: 2,
    unit: "pacotes",
    location: "Armário 1",
    season: "Abr–Ago",
  },
  {
    id: "p3",
    name: "Semente de coentro",
    type: "seed",
    quantity: 6,
    unit: "pacotes",
    location: "Armário 1",
    season: "Mar–Jun",
  },
  {
    id: "p4",
    name: "Muda de rúcula",
    type: "seedling",
    quantity: 40,
    unit: "mudas",
    location: "Estufa",
    season: "Ano todo",
  },
  {
    id: "p5",
    name: "Muda de brócolis",
    type: "seedling",
    quantity: 15,
    unit: "mudas",
    location: "Estufa",
    season: "Abr–Jul",
  },
  {
    id: "p6",
    name: "Muda de couve",
    type: "seedling",
    quantity: 8,
    unit: "mudas",
    location: "Estufa",
    season: "Ano todo",
  },
  {
    id: "p7",
    name: "Composto Orgânico Produzido",
    type: "insumo",
    quantity: 150,
    unit: "kg",
    location: "Área de Compostagem",
    season: "Ano todo",
  },
];

const seedRequests: UseRequest[] = [
  {
    id: "r1",
    toolId: "1",
    toolName: "Enxada grande",
    qty: 2,
    reason: "Preparo do solo no Canteiro 8",
    returnDate: "13/06/2026",
    requestedAt: "Hoje, 08:30",
    status: "pending",
  },
  {
    id: "r2",
    toolId: "4",
    toolName: "Mangueira 20m",
    qty: 1,
    reason: "Irrigação semanal dos canteiros 1-4",
    returnDate: "12/06/2026",
    requestedAt: "Ontem, 07:15",
    status: "approved",
  },
  {
    id: "r3",
    toolId: "2",
    toolName: "Regador 10L",
    qty: 2,
    reason: "Irrigação manual das mudas",
    returnDate: "09/06/2026",
    requestedAt: "08/06, 09:00",
    status: "returned",
  },
];

const toolStatus = {
  available: {
    label: "Disponível",
    cls: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
  },
  in_use: {
    label: "Em uso",
    cls: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
  },
  maintenance: {
    label: "Manutenção",
    cls: "bg-red-100 text-red-600 dark:bg-red-950 dark:text-red-300",
  },
};

const reqStatus: Record<
  ReqStatus,
  { label: string; cls: string }
> = {
  pending: {
    label: "Aguardando aprovação",
    cls: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
  },
  approved: {
    label: "Aprovado",
    cls: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
  },
  denied: {
    label: "Negado",
    cls: "bg-red-100 text-red-600 dark:bg-red-950 dark:text-red-300",
  },
  returned: {
    label: "Devolvido",
    cls: "bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-400",
  },
};

interface InventoryProps {
  onNavigateBack: () => void;
}

export function Inventory({ onNavigateBack }: InventoryProps) {
  const [tab, setTab] = useState<Tab>("tools");
  const [search, setSearch] = useState("");
  const [requests, setRequests] =
    useState<UseRequest[]>(seedRequests);

  // Request form state
  const [formOpen, setFormOpen] = useState(false);
  const [formItem, setFormItem] = useState<{
    id: string;
    name: string;
    location: string;
    max: number;
  } | null>(null);
  const [editReqId, setEditReqId] = useState<string | null>(
    null,
  );
  const [form, setForm] = useState({
    qty: "1",
    reason: "",
    returnDate: "",
  });

  const [cancelId, setCancelId] = useState<string | null>(null);

  const filteredTools = allTools.filter((t) =>
    t.name.toLowerCase().includes(search.toLowerCase()),
  );
  const filteredPlants = allPlants.filter((p) =>
    p.name.toLowerCase().includes(search.toLowerCase()),
  );
  const pendingCount = requests.filter(
    (r) => r.status === "pending",
  ).length;

  const openRequestFor = (
    id: string,
    name: string,
    location: string,
    max: number,
  ) => {
    setFormItem({ id, name, location, max });
    setForm({ qty: "1", reason: "", returnDate: "" });
    setEditReqId(null);
    setFormOpen(true);
  };

  const openEdit = (req: UseRequest) => {
    setFormItem({
      id: req.toolId,
      name: req.toolName,
      location: "",
      max: 99,
    });
    setForm({
      qty: String(req.qty),
      reason: req.reason,
      returnDate: req.returnDate,
    });
    setEditReqId(req.id);
    setFormOpen(true);
  };

  const submit = () => {
    if (!form.reason.trim() || !formItem) return;
    if (editReqId) {
      setRequests((prev) =>
        prev.map((r) =>
          r.id === editReqId
            ? {
                ...r,
                qty: parseInt(form.qty) || 1,
                reason: form.reason,
                returnDate: form.returnDate,
              }
            : r,
        ),
      );
    } else {
      setRequests((prev) => [
        {
          id: Date.now().toString(),
          toolId: formItem.id,
          toolName: formItem.name,
          qty: parseInt(form.qty) || 1,
          reason: form.reason,
          returnDate: form.returnDate,
          requestedAt: "Agora",
          status: "pending",
        },
        ...prev,
      ]);
    }
    setFormOpen(false);
  };

  const markReturned = (id: string) =>
    setRequests((prev) =>
      prev.map((r) =>
        r.id === id ? { ...r, status: "returned" } : r,
      ),
    );

  const cancelReq = (id: string) => {
    setRequests((prev) => prev.filter((r) => r.id !== id));
    setCancelId(null);
  };

  return (
    <div className="min-h-screen bg-background">
      {/* Header */}
      <header className="bg-card border-b border-border px-4 py-4 shadow-sm sticky top-0 z-10">
        <div className="max-w-4xl mx-auto space-y-3">
          <div className="flex items-center gap-3">
            <button
              onClick={onNavigateBack}
              className="p-2 hover:bg-accent rounded-lg transition-colors"
            >
              <ArrowLeft className="w-5 h-5 text-foreground" />
            </button>
            <h1 className="text-xl font-medium text-foreground">
              Inventário
            </h1>
          </div>

          <div className="relative">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-muted-foreground" />
            <input
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              placeholder="Buscar item..."
              className="w-full pl-10 pr-4 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
            />
          </div>

          {/* Tabs */}
          <div className="flex gap-1 bg-muted p-1 rounded-xl">
            {(
              [
                [
                  "tools",
                  <Wrench className="w-4 h-4" />,
                  "Ferramentas",
                ],
                [
                  "plants",
                  <Leaf className="w-4 h-4" />,
                  "Sementes & Mudas",
                ],
                [
                  "requests",
                  <Package className="w-4 h-4" />,
                  `Solicitações${pendingCount ? ` (${pendingCount})` : ""}`,
                ],
              ] as [Tab, React.ReactNode, string][]
            ).map(([id, icon, label]) => (
              <button
                key={id}
                onClick={() => setTab(id)}
                className={`flex-1 flex items-center justify-center gap-1.5 py-2 rounded-lg text-xs font-medium transition-colors ${tab === id ? "bg-card shadow-sm text-foreground" : "text-muted-foreground hover:text-foreground"}`}
              >
                {icon}
                <span className="hidden sm:inline">
                  {label}
                </span>
                <span className="sm:hidden">
                  {id === "tools"
                    ? "Ferramentas"
                    : id === "plants"
                      ? "Plantas"
                      : "Pedidos"}
                </span>
              </button>
            ))}
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto p-4 pb-8 space-y-3">
        {/* ── FERRAMENTAS ── */}
        {tab === "tools" &&
          filteredTools.map((tool) => (
            <div
              key={tool.id}
              className="bg-card border border-border rounded-xl p-4 shadow-sm"
            >
              <div className="flex items-start justify-between gap-3">
                <div className="flex-1 min-w-0">
                  <div className="flex items-center gap-2 flex-wrap mb-1">
                    <h3 className="font-medium">{tool.name}</h3>
                    <span
                      className={`text-xs px-2 py-0.5 rounded-full font-medium ${toolStatus[tool.status].cls}`}
                    >
                      {toolStatus[tool.status].label}
                    </span>
                  </div>
                  <p className="text-sm text-muted-foreground">
                    {tool.location} · {tool.quantity} unid.
                  </p>
                  {tool.usedBy && (
                    <p className="text-xs text-muted-foreground mt-0.5">
                      Em uso por {tool.usedBy} · {tool.lastUsed}
                    </p>
                  )}
                </div>
                {tool.status === "available" ? (
                  <button
                    onClick={() =>
                      openRequestFor(
                        tool.id,
                        tool.name,
                        tool.location,
                        tool.quantity,
                      )
                    }
                    className="flex items-center gap-1.5 bg-primary text-primary-foreground px-3 py-2 rounded-lg text-sm hover:opacity-90 flex-shrink-0"
                  >
                    <Plus className="w-3.5 h-3.5" /> Solicitar
                  </button>
                ) : (
                  <span className="text-xs text-muted-foreground px-3 py-2 bg-muted rounded-lg flex-shrink-0">
                    {tool.status === "maintenance"
                      ? "Manutenção"
                      : "Em uso"}
                  </span>
                )}
              </div>
            </div>
          ))}

        {/* ── SEMENTES & MUDAS ── */}
        {tab === "plants" &&
          filteredPlants.map((plant) => (
            <div
              key={plant.id}
              className="bg-card border border-border rounded-xl p-4 shadow-sm"
            >
              <div className="flex items-start justify-between gap-3">
                <div className="flex-1 min-w-0">
                  <div className="flex items-center gap-2 flex-wrap mb-1">
                    <h3 className="font-medium">
                      {plant.name}
                    </h3>
                    <span
                      className={`text-xs px-2 py-0.5 rounded-full font-medium ${plant.type === "seed" ? "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300" : plant.type === "seedling" ? "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300" : "bg-orange-100 text-orange-700 dark:bg-orange-950 dark:text-orange-300"}`}
                    >
                      {plant.type === "seed"
                        ? "Semente"
                        : plant.type === "seedling"
                          ? "Muda"
                          : "Insumo"}
                    </span>
                    {plant.quantity <= 3 && (
                      <span className="text-xs px-2 py-0.5 rounded-full font-medium bg-red-100 text-red-600 dark:bg-red-950 dark:text-red-300">
                        Estoque baixo
                      </span>
                    )}
                  </div>
                  <p className="text-sm text-muted-foreground">
                    {plant.quantity} {plant.unit} ·{" "}
                    {plant.location}
                  </p>
                  <p className="text-xs text-muted-foreground mt-0.5">
                    Época: {plant.season}
                  </p>
                </div>
                {plant.quantity > 0 && (
                  <button
                    onClick={() =>
                      openRequestFor(
                        plant.id,
                        plant.name,
                        plant.location,
                        plant.quantity,
                      )
                    }
                    className="flex items-center gap-1.5 bg-primary text-primary-foreground px-3 py-2 rounded-lg text-sm hover:opacity-90 flex-shrink-0"
                  >
                    <Plus className="w-3.5 h-3.5" /> Solicitar
                  </button>
                )}
              </div>
            </div>
          ))}

        {/* ── MINHAS SOLICITAÇÕES ── */}
        {tab === "requests" && (
          <>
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
              if (!group.length) return null;
              return (
                <div key={status}>
                  <h3 className="text-xs font-medium text-muted-foreground uppercase tracking-wider mb-2 px-1">
                    {reqStatus[status].label} ({group.length})
                  </h3>
                  {group.map((req) => (
                    <div
                      key={req.id}
                      className="bg-card border border-border rounded-xl p-4 shadow-sm mb-3"
                    >
                      <div className="flex items-start justify-between gap-2 mb-3">
                        <div>
                          <h3 className="font-medium">
                            {req.toolName}
                          </h3>
                          <p className="text-xs text-muted-foreground">
                            {req.qty} unid. · {req.requestedAt}
                          </p>
                        </div>
                        <span
                          className={`text-xs px-2 py-1 rounded-full font-medium flex-shrink-0 ${reqStatus[req.status].cls}`}
                        >
                          {reqStatus[req.status].label}
                        </span>
                      </div>
                      <p className="text-sm text-muted-foreground bg-accent rounded-lg px-3 py-2 mb-3 leading-relaxed">
                        {req.reason}
                      </p>
                      {req.returnDate && (
                        <p className="text-xs text-muted-foreground mb-3 flex items-center gap-1.5">
                          <Clock className="w-3 h-3" />{" "}
                          Devolução prevista: {req.returnDate}
                        </p>
                      )}
                      <div className="flex gap-2">
                        {req.status === "pending" && (
                          <>
                            <button
                              onClick={() => openEdit(req)}
                              className="px-3 py-2 bg-muted text-muted-foreground hover:bg-border rounded-lg text-sm transition-colors"
                            >
                              Editar
                            </button>
                            <button
                              onClick={() =>
                                setCancelId(req.id)
                              }
                              className="px-3 py-2 bg-red-50 dark:bg-red-950 text-red-600 dark:text-red-400 hover:bg-red-100 rounded-lg text-sm transition-colors"
                            >
                              Cancelar
                            </button>
                          </>
                        )}
                        {req.status === "approved" && (
                          <button
                            onClick={() => markReturned(req.id)}
                            className="flex-1 flex items-center justify-center gap-1.5 py-2 bg-green-50 dark:bg-green-950 text-green-700 dark:text-green-300 hover:bg-green-100 rounded-lg text-sm transition-colors"
                          >
                            <RotateCcw className="w-3.5 h-3.5" />{" "}
                            Registrar devolução
                          </button>
                        )}
                        {req.status === "returned" && (
                          <span className="flex items-center gap-1.5 text-sm text-muted-foreground">
                            <Check className="w-3.5 h-3.5 text-green-600" />{" "}
                            Devolvido com sucesso
                          </span>
                        )}
                      </div>
                    </div>
                  ))}
                </div>
              );
            })}
            {!requests.length && (
              <div className="text-center py-16">
                <Package className="w-10 h-10 text-muted-foreground mx-auto mb-3" />
                <p className="font-medium">
                  Nenhuma solicitação ainda
                </p>
                <p className="text-sm text-muted-foreground mt-1">
                  Acesse Ferramentas ou Sementes & Mudas para
                  fazer um pedido.
                </p>
              </div>
            )}
          </>
        )}

        {(tab === "tools" && !filteredTools.length) ||
        (tab === "plants" && !filteredPlants.length) ? (
          <p className="text-center text-muted-foreground py-10">
            Nenhum item encontrado.
          </p>
        ) : null}
      </main>

      {/* ── REQUEST FORM MODAL ── */}
      <AnimatePresence>
        {formOpen && formItem && (
          <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
            <motion.div
              initial={{ opacity: 0, y: 40 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: 40 }}
              className="bg-card border border-border rounded-2xl w-full max-w-md shadow-2xl"
            >
              <div className="flex items-center justify-between px-5 py-4 border-b border-border">
                <h2 className="font-medium">
                  {editReqId
                    ? "Editar Solicitação"
                    : "Solicitar Uso"}
                </h2>
                <button onClick={() => setFormOpen(false)}>
                  <X className="w-5 h-5 text-muted-foreground" />
                </button>
              </div>
              <div className="p-5 space-y-4">
                <div className="flex items-center gap-3 p-3 bg-accent rounded-xl">
                  <div className="w-10 h-10 bg-primary/10 rounded-lg flex items-center justify-center">
                    <Wrench className="w-5 h-5 text-primary" />
                  </div>
                  <div>
                    <p className="font-medium text-sm">
                      {formItem.name}
                    </p>
                    {formItem.location && (
                      <p className="text-xs text-muted-foreground">
                        {formItem.location} · máx.{" "}
                        {formItem.max} unid.
                      </p>
                    )}
                  </div>
                </div>
                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <label className="block text-sm font-medium mb-1.5">
                      Quantidade
                    </label>
                    <input
                      type="number"
                      min={1}
                      max={formItem.max}
                      value={form.qty}
                      onChange={(e) =>
                        setForm((f) => ({
                          ...f,
                          qty: e.target.value,
                        }))
                      }
                      className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                    />
                  </div>
                  <div>
                    <label className="block text-sm font-medium mb-1.5">
                      Devolução prevista
                    </label>
                    <input
                      type="date"
                      value={form.returnDate}
                      onChange={(e) =>
                        setForm((f) => ({
                          ...f,
                          returnDate: e.target.value,
                        }))
                      }
                      className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                    />
                  </div>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Motivo da solicitação *
                  </label>
                  <textarea
                    value={form.reason}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        reason: e.target.value,
                      }))
                    }
                    rows={3}
                    placeholder="Para qual atividade você vai usar este item?"
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
              </div>
              <div className="flex gap-3 px-5 py-4 border-t border-border">
                <button
                  onClick={submit}
                  disabled={!form.reason.trim()}
                  className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50"
                >
                  {editReqId
                    ? "Salvar alterações"
                    : "Enviar solicitação"}
                </button>
                <button
                  onClick={() => setFormOpen(false)}
                  className="px-4 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border"
                >
                  Cancelar
                </button>
              </div>
            </motion.div>
          </div>
        )}
      </AnimatePresence>

      {/* ── CANCEL CONFIRM ── */}
      {cancelId && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-sm p-6 shadow-2xl text-center">
            <div className="w-12 h-12 bg-red-100 dark:bg-red-950 rounded-full flex items-center justify-center mx-auto mb-4">
              <X className="w-6 h-6 text-red-600 dark:text-red-400" />
            </div>
            <h3 className="font-medium mb-2">
              Cancelar solicitação?
            </h3>
            <p className="text-sm text-muted-foreground mb-5">
              O pedido será removido. Você pode refazer a
              qualquer momento.
            </p>
            <div className="flex gap-3">
              <button
                onClick={() => setCancelId(null)}
                className="flex-1 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border"
              >
                Manter
              </button>
              <button
                onClick={() => cancelReq(cancelId)}
                className="flex-1 py-2.5 bg-red-600 text-white rounded-xl text-sm hover:bg-red-700"
              >
                Cancelar pedido
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
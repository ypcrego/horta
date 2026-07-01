import { useState } from "react";
import {
  ArrowLeft,
  Plus,
  Trash2,
  Pencil,
  X,
  AlertTriangle,
  Bug,
  Droplet,
  Leaf,
  Wind,
  Wrench,
  BookOpen,
  Search,
  Filter,
} from "lucide-react";
import { motion, AnimatePresence } from "motion/react";
import { useSharedData } from "../store/SharedDataContext";

// ─── Diary ───────────────────────────────────────────────────────────────────

type ActivityType =
  | "irrigacao"
  | "colheita"
  | "plantio"
  | "adubacao"
  | "poda"
  | "monitoramento"
  | "limpeza"
  | "outro";
type DiaryTab = "diary" | "occurrences";

interface DiaryEntry {
  id: string;
  plotNumber: string;
  activity: ActivityType;
  observations: string;
  productionVolume?: string;
  author: string;
  date: string;
}

// ─── Occurrences ─────────────────────────────────────────────────────────────

type OccurrenceType =
  | "praga"
  | "doenca"
  | "dano"
  | "clima"
  | "manutencao"
  | "falta_agua"
  | "outro";
type Severity = "low" | "medium" | "high";

interface Occurrence {
  id: string;
  type: OccurrenceType;
  plot: string;
  severity: Severity;
  description: string;
  action: string;
  author: string;
  date: string;
  resolved: boolean;
}

// ─── config ──────────────────────────────────────────────────────────────────

const activityConfig: Record<
  ActivityType,
  { label: string; icon: React.ReactNode; color: string }
> = {
  irrigacao: {
    label: "Irrigação",
    icon: <Droplet className="w-4 h-4" />,
    color: "text-blue-500",
  },
  colheita: {
    label: "Colheita",
    icon: <Leaf className="w-4 h-4" />,
    color: "text-amber-500",
  },
  plantio: {
    label: "Plantio",
    icon: <Leaf className="w-4 h-4" />,
    color: "text-green-600",
  },
  adubacao: {
    label: "Adubação",
    icon: <Leaf className="w-4 h-4" />,
    color: "text-green-500",
  },
  poda: {
    label: "Poda",
    icon: <Wrench className="w-4 h-4" />,
    color: "text-orange-500",
  },
  monitoramento: {
    label: "Monitoramento",
    icon: <Bug className="w-4 h-4" />,
    color: "text-red-500",
  },
  limpeza: {
    label: "Limpeza",
    icon: <Wind className="w-4 h-4" />,
    color: "text-slate-500",
  },
  outro: {
    label: "Outro",
    icon: <BookOpen className="w-4 h-4" />,
    color: "text-purple-500",
  },
};

const occurrenceConfig: Record<
  OccurrenceType,
  { label: string; icon: React.ReactNode; bg: string }
> = {
  praga: {
    label: "Praga",
    icon: <Bug className="w-4 h-4" />,
    bg: "bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300",
  },
  doenca: {
    label: "Doença",
    icon: <AlertTriangle className="w-4 h-4" />,
    bg: "bg-orange-100 text-orange-700 dark:bg-orange-950 dark:text-orange-300",
  },
  dano: {
    label: "Dano físico",
    icon: <Wrench className="w-4 h-4" />,
    bg: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
  },
  clima: {
    label: "Clima adverso",
    icon: <Wind className="w-4 h-4" />,
    bg: "bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300",
  },
  manutencao: {
    label: "Necessita manutenção",
    icon: <Wrench className="w-4 h-4" />,
    bg: "bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-300",
  },
  falta_agua: {
    label: "Falta de água",
    icon: <Droplet className="w-4 h-4" />,
    bg: "bg-cyan-100 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300",
  },
  outro: {
    label: "Outro",
    icon: <AlertTriangle className="w-4 h-4" />,
    bg: "bg-purple-100 text-purple-700 dark:bg-purple-950 dark:text-purple-300",
  },
};

const severityConfig: Record<
  Severity,
  { label: string; cls: string }
> = {
  low: {
    label: "Baixa",
    cls: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
  },
  medium: {
    label: "Média",
    cls: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
  },
  high: {
    label: "Alta",
    cls: "bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300",
  },
};

const plots = [
  "1",
  "2",
  "3",
  "4",
  "5",
  "6",
  "7",
  "8",
  "9",
  "10",
  "11",
  "12",
  "Geral",
  "Depósito",
];

const seedDiary: DiaryEntry[] = [
  {
    id: "d1",
    plotNumber: "3",
    activity: "irrigacao",
    observations:
      "Irrigação completa. Solo levemente seco. Uso de mangueira por 20 min.",
    author: "João Silva",
    date: "Hoje, 07:45",
  },
  {
    id: "d2",
    plotNumber: "5",
    activity: "colheita",
    observations:
      "Colheita de brócolis. Aprox. 2kg. Encaminhado para distribuição.",
    author: "João Silva",
    date: "Ontem, 08:30",
  },
  {
    id: "d3",
    plotNumber: "7",
    activity: "poda",
    observations:
      "Poda das ervas aromáticas — manjericão e hortelã. Material descartado.",
    author: "João Silva",
    date: "08/06, 09:00",
  },
];

const seedOccurrences: Occurrence[] = [
  {
    id: "o1",
    type: "praga",
    plot: "6",
    severity: "high",
    description:
      "Infestação de pulgões nas folhas do tomate. Colônias visíveis na parte inferior das folhas.",
    action:
      "Aplicação de calda de alho diluída. Retornar em 3 dias para verificar.",
    author: "João Silva",
    date: "Hoje, 08:00",
    resolved: false,
  },
  {
    id: "o2",
    type: "falta_agua",
    plot: "1",
    severity: "medium",
    description:
      "Solo muito seco. Plântulas de alface com sinais de murcha leve pela manhã.",
    action:
      "Aumento da frequência de irrigação para 2x por dia por esta semana.",
    author: "João Silva",
    date: "Ontem, 07:30",
    resolved: true,
  },
];

// ─── component ───────────────────────────────────────────────────────────────

interface DiaryFormProps {
  onNavigateBack: () => void;
}

export function DiaryForm({ onNavigateBack }: DiaryFormProps) {
  const {
    occurrences,
    addOccurrence,
    updateOccurrence,
    deleteOccurrence,
  } = useSharedData();
  const [tab, setTab] = useState<DiaryTab>("diary");

  // ── diary state (local only — personal notes) ──
  const [entries, setEntries] =
    useState<DiaryEntry[]>(seedDiary);
  const [diarySearch, setDiarySearch] = useState("");
  const [diaryFormOpen, setDiaryFormOpen] = useState(false);
  const [editDiaryId, setEditDiaryId] = useState<string | null>(
    null,
  );
  const [diaryForm, setDiaryForm] = useState({
    plotNumber: "1",
    activity: "irrigacao" as ActivityType,
    observations: "",
    productionVolume: "",
  });
  const [deleteDiaryId, setDeleteDiaryId] = useState<
    string | null
  >(null);

  // ── occurrence state (uses shared context — visible to coordinator) ──
  const [occSearch, setOccSearch] = useState("");
  const [occFilterType, setOccFilterType] = useState<
    OccurrenceType | "todas"
  >("todas");
  const [occShowResolved, setOccShowResolved] = useState(false);
  const [occFormOpen, setOccFormOpen] = useState(false);
  const [editOccId, setEditOccId] = useState<string | null>(
    null,
  );
  const [occForm, setOccForm] = useState({
    type: "praga" as OccurrenceType,
    plot: "1",
    severity: "medium" as Severity,
    description: "",
    action: "",
  });
  const [deleteOccId, setDeleteOccId] = useState<string | null>(
    null,
  );

  // ── diary actions ──
  const openAddDiary = () => {
    setEditDiaryId(null);
    setDiaryForm({
      plotNumber: "1",
      activity: "irrigacao",
      observations: "",
      productionVolume: "",
    });
    setDiaryFormOpen(true);
  };
  const openEditDiary = (e: DiaryEntry) => {
    setEditDiaryId(e.id);
    setDiaryForm({
      plotNumber: e.plotNumber,
      activity: e.activity,
      observations: e.observations,
      productionVolume: e.productionVolume || "",
    });
    setDiaryFormOpen(true);
  };

  const saveDiary = () => {
    if (!diaryForm.observations.trim()) return;
    if (editDiaryId) {
      setEntries((prev) =>
        prev.map((e) =>
          e.id === editDiaryId ? { ...e, ...diaryForm } : e,
        ),
      );
    } else {
      setEntries((prev) => [
        {
          id: Date.now().toString(),
          ...diaryForm,
          author: "João Silva",
          date: "Agora",
        },
        ...prev,
      ]);
    }
    setDiaryFormOpen(false);
  };

  const filteredDiary = entries.filter(
    (e) =>
      diarySearch === "" ||
      e.observations
        .toLowerCase()
        .includes(diarySearch.toLowerCase()) ||
      e.plotNumber.includes(diarySearch),
  );

  // ── occurrence actions (proxied to shared context) ──
  const openAddOcc = () => {
    setEditOccId(null);
    setOccForm({
      type: "praga",
      plot: "1",
      severity: "medium",
      description: "",
      action: "",
    });
    setOccFormOpen(true);
  };
  const openEditOcc = (o: Occurrence) => {
    setEditOccId(o.id);
    setOccForm({
      type: o.type as OccurrenceType,
      plot: o.plot,
      severity: o.severity as Severity,
      description: o.description,
      action: o.action,
    });
    setOccFormOpen(true);
  };

  const saveOcc = () => {
    if (!occForm.description.trim()) return;
    if (editOccId) {
      updateOccurrence(editOccId, occForm);
    } else {
      addOccurrence({
        ...occForm,
        author: "João Silva",
        date: "Agora",
        resolved: false,
      });
    }
    setOccFormOpen(false);
  };

  const toggleResolved = (id: string) => {
    const occ = occurrences.find((o) => o.id === id);
    if (occ) updateOccurrence(id, { resolved: !occ.resolved });
  };

  const filteredOcc = occurrences.filter(
    (o) =>
      (occShowResolved ? o.resolved : !o.resolved) &&
      (occFilterType === "todas" || o.type === occFilterType) &&
      (occSearch === "" ||
        o.description
          .toLowerCase()
          .includes(occSearch.toLowerCase()) ||
        o.plot.includes(occSearch)),
  );

  const unresolvedCount = occurrences.filter(
    (o) => !o.resolved,
  ).length;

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
              Diário Agrícola
            </h1>
          </div>
          <div className="flex gap-1 bg-muted p-1 rounded-xl">
            {(
              [
                [
                  "diary",
                  <BookOpen className="w-4 h-4" />,
                  "Registro de Atividades",
                ],
                [
                  "occurrences",
                  <AlertTriangle className="w-4 h-4" />,
                  `Ocorrências${unresolvedCount ? ` (${unresolvedCount})` : ""}`,
                ],
              ] as [DiaryTab, React.ReactNode, string][]
            ).map(([id, icon, label]) => (
              <button
                key={id}
                onClick={() => setTab(id)}
                className={`flex-1 flex items-center justify-center gap-1.5 py-2 rounded-lg text-sm font-medium transition-colors ${tab === id ? "bg-card shadow-sm text-foreground" : "text-muted-foreground hover:text-foreground"}`}
              >
                {icon} {label}
              </button>
            ))}
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto p-4 pb-8">
        {/* ══ TAB: DIÁRIO ══ */}
        {tab === "diary" && (
          <div className="space-y-4">
            <div className="flex items-center gap-2">
              <div className="relative flex-1">
                <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-3.5 h-3.5 text-muted-foreground" />
                <input
                  value={diarySearch}
                  onChange={(e) =>
                    setDiarySearch(e.target.value)
                  }
                  placeholder="Buscar registros..."
                  className="w-full pl-9 pr-3 py-2 bg-card border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                />
              </div>
              <button
                onClick={openAddDiary}
                className="flex items-center gap-1.5 bg-primary text-primary-foreground px-4 py-2 rounded-xl text-sm hover:opacity-90"
              >
                <Plus className="w-4 h-4" /> Registrar
              </button>
            </div>

            <AnimatePresence>
              {filteredDiary.map((entry) => (
                <motion.div
                  key={entry.id}
                  initial={{ opacity: 0, y: 10 }}
                  animate={{ opacity: 1, y: 0 }}
                  exit={{ opacity: 0, y: -10 }}
                  className="bg-card border border-border rounded-xl p-4 shadow-sm"
                >
                  <div className="flex items-start gap-3">
                    <div
                      className={`p-2 bg-muted rounded-lg flex-shrink-0 ${activityConfig[entry.activity].color}`}
                    >
                      {activityConfig[entry.activity].icon}
                    </div>
                    <div className="flex-1 min-w-0">
                      <div className="flex items-start justify-between gap-2 mb-1">
                        <div>
                          <span className="font-medium text-sm">
                            {
                              activityConfig[entry.activity]
                                .label
                            }
                          </span>
                          <span className="text-muted-foreground text-sm">
                            {" "}
                            — Canteiro {entry.plotNumber}
                          </span>
                        </div>
                        <div className="flex gap-1">
                          <button
                            onClick={() => openEditDiary(entry)}
                            className="p-1 rounded hover:bg-accent text-muted-foreground hover:text-foreground transition-colors"
                          >
                            <Pencil className="w-3.5 h-3.5" />
                          </button>
                          <button
                            onClick={() =>
                              setDeleteDiaryId(entry.id)
                            }
                            className="p-1 rounded hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600 transition-colors"
                          >
                            <Trash2 className="w-3.5 h-3.5" />
                          </button>
                        </div>
                      </div>
                      {entry.productionVolume && (
                        <p className="text-sm font-medium text-amber-600 dark:text-amber-400 mb-1">
                          Volume colhido:{" "}
                          {entry.productionVolume} kg
                        </p>
                      )}
                      <p className="text-sm text-muted-foreground leading-relaxed">
                        {entry.observations}
                      </p>
                      <p className="text-xs text-muted-foreground mt-2">
                        {entry.author} · {entry.date}
                      </p>
                    </div>
                  </div>
                </motion.div>
              ))}
            </AnimatePresence>
            {!filteredDiary.length && (
              <p className="text-center text-muted-foreground py-10">
                Nenhum registro encontrado.
              </p>
            )}
          </div>
        )}

        {/* ══ TAB: OCORRÊNCIAS ══ */}
        {tab === "occurrences" && (
          <div className="space-y-4">
            {/* Controls */}
            <div className="flex flex-wrap gap-2 items-center justify-between">
              <div className="flex flex-wrap gap-2 items-center">
                <div className="relative">
                  <Search className="absolute left-2.5 top-1/2 -translate-y-1/2 w-3.5 h-3.5 text-muted-foreground" />
                  <input
                    value={occSearch}
                    onChange={(e) =>
                      setOccSearch(e.target.value)
                    }
                    placeholder="Buscar..."
                    className="pl-8 pr-3 py-1.5 bg-card border border-border rounded-lg text-sm w-36 focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
                <Filter className="w-4 h-4 text-muted-foreground" />
                <select
                  value={occFilterType}
                  onChange={(e) =>
                    setOccFilterType(
                      e.target.value as
                        | OccurrenceType
                        | "todas",
                    )
                  }
                  className="text-sm bg-card border border-border rounded-lg px-2 py-1.5 text-foreground"
                >
                  <option value="todas">Todas</option>
                  {(
                    Object.keys(
                      occurrenceConfig,
                    ) as OccurrenceType[]
                  ).map((t) => (
                    <option key={t} value={t}>
                      {occurrenceConfig[t].label}
                    </option>
                  ))}
                </select>
                <div className="flex gap-1 bg-muted p-0.5 rounded-lg">
                  <button
                    onClick={() => setOccShowResolved(false)}
                    className={`px-2.5 py-1 rounded text-xs font-medium transition-colors ${!occShowResolved ? "bg-card shadow-sm text-foreground" : "text-muted-foreground"}`}
                  >
                    Abertas ({unresolvedCount})
                  </button>
                  <button
                    onClick={() => setOccShowResolved(true)}
                    className={`px-2.5 py-1 rounded text-xs font-medium transition-colors ${occShowResolved ? "bg-card shadow-sm text-foreground" : "text-muted-foreground"}`}
                  >
                    Resolvidas
                  </button>
                </div>
              </div>
              <button
                onClick={openAddOcc}
                className="flex items-center gap-1.5 bg-primary text-primary-foreground px-4 py-2 rounded-xl text-sm hover:opacity-90"
              >
                <Plus className="w-4 h-4" /> Registrar
                Ocorrência
              </button>
            </div>

            <AnimatePresence>
              {filteredOcc.map((occ) => (
                <motion.div
                  key={occ.id}
                  initial={{ opacity: 0, y: 10 }}
                  animate={{ opacity: 1, y: 0 }}
                  exit={{ opacity: 0, y: -10 }}
                  className={`bg-card border rounded-xl p-4 shadow-sm ${occ.severity === "high" && !occ.resolved ? "border-red-300 dark:border-red-700" : "border-border"}`}
                >
                  <div className="flex items-start justify-between gap-2 mb-3">
                    <div className="flex items-center gap-2 flex-wrap">
                      <span
                        className={`text-xs px-2 py-1 rounded-full font-medium flex items-center gap-1 ${occurrenceConfig[occ.type].bg}`}
                      >
                        {occurrenceConfig[occ.type].icon}{" "}
                        {occurrenceConfig[occ.type].label}
                      </span>
                      <span
                        className={`text-xs px-2 py-0.5 rounded-full font-medium ${severityConfig[occ.severity].cls}`}
                      >
                        Gravidade:{" "}
                        {severityConfig[occ.severity].label}
                      </span>
                      <span className="text-xs text-muted-foreground bg-muted px-2 py-0.5 rounded-full">
                        Canteiro {occ.plot}
                      </span>
                    </div>
                    <div className="flex gap-1 flex-shrink-0">
                      {!occ.resolved && (
                        <button
                          onClick={() => openEditOcc(occ)}
                          className="p-1 rounded hover:bg-accent text-muted-foreground hover:text-foreground"
                        >
                          <Pencil className="w-3.5 h-3.5" />
                        </button>
                      )}
                      <button
                        onClick={() => setDeleteOccId(occ.id)}
                        className="p-1 rounded hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                      </button>
                    </div>
                  </div>

                  <p className="text-sm text-foreground mb-2 leading-relaxed">
                    {occ.description}
                  </p>

                  {occ.action && (
                    <div className="bg-accent rounded-lg px-3 py-2 mb-3">
                      <p className="text-xs text-muted-foreground font-medium mb-0.5">
                        Ação tomada:
                      </p>
                      <p className="text-sm text-foreground leading-relaxed">
                        {occ.action}
                      </p>
                    </div>
                  )}

                  <div className="flex items-center justify-between mt-3">
                    <p className="text-xs text-muted-foreground">
                      {occ.author} · {occ.date}
                    </p>
                    <button
                      onClick={() => toggleResolved(occ.id)}
                      className={`text-xs px-3 py-1.5 rounded-lg font-medium transition-colors ${occ.resolved ? "bg-muted text-muted-foreground hover:bg-border" : "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300 hover:bg-green-200"}`}
                    >
                      {occ.resolved
                        ? "Reabrir"
                        : "✓ Marcar como resolvida"}
                    </button>
                  </div>
                </motion.div>
              ))}
            </AnimatePresence>
            {!filteredOcc.length && (
              <div className="text-center py-12">
                <AlertTriangle className="w-10 h-10 text-muted-foreground mx-auto mb-3" />
                <p className="font-medium">
                  {occShowResolved
                    ? "Nenhuma ocorrência resolvida"
                    : "Nenhuma ocorrência em aberto"}
                </p>
                <p className="text-sm text-muted-foreground mt-1">
                  {!occShowResolved &&
                    "Tudo parece bem! Registre se notar algo."}
                </p>
              </div>
            )}
          </div>
        )}
      </main>

      {/* ── DIARY FORM MODAL ── */}
      <AnimatePresence>
        {diaryFormOpen && (
          <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
            <motion.div
              initial={{ opacity: 0, y: 40 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: 40 }}
              className="bg-card border border-border rounded-2xl w-full max-w-md shadow-2xl"
            >
              <div className="flex items-center justify-between px-5 py-4 border-b border-border">
                <h2 className="font-medium">
                  {editDiaryId
                    ? "Editar Registro"
                    : "Novo Registro"}
                </h2>
                <button onClick={() => setDiaryFormOpen(false)}>
                  <X className="w-5 h-5 text-muted-foreground" />
                </button>
              </div>
              <div className="p-5 space-y-4">
                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <label className="block text-sm font-medium mb-1.5">
                      Canteiro
                    </label>
                    <select
                      value={diaryForm.plotNumber}
                      onChange={(e) =>
                        setDiaryForm((f) => ({
                          ...f,
                          plotNumber: e.target.value,
                        }))
                      }
                      className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                    >
                      {plots.map((p) => (
                        <option key={p}>{p}</option>
                      ))}
                    </select>
                  </div>
                  <div>
                    <label className="block text-sm font-medium mb-1.5">
                      Atividade
                    </label>
                    <select
                      value={diaryForm.activity}
                      onChange={(e) =>
                        setDiaryForm((f) => ({
                          ...f,
                          activity: e.target
                            .value as ActivityType,
                        }))
                      }
                      className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                    >
                      {(
                        Object.keys(
                          activityConfig,
                        ) as ActivityType[]
                      ).map((a) => (
                        <option key={a} value={a}>
                          {activityConfig[a].label}
                        </option>
                      ))}
                    </select>
                  </div>
                </div>
                {diaryForm.activity === "colheita" && (
                  <div>
                    <label className="block text-sm font-medium mb-1.5">
                      Volume colhido (kg)
                    </label>
                    <input
                      type="number"
                      step="any"
                      value={diaryForm.productionVolume}
                      onChange={(e) =>
                        setDiaryForm((f) => ({
                          ...f,
                          productionVolume: e.target.value,
                        }))
                      }
                      placeholder="Ex: 2.5"
                      className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                    />
                  </div>
                )}
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Observações *
                  </label>
                  <textarea
                    value={diaryForm.observations}
                    onChange={(e) =>
                      setDiaryForm((f) => ({
                        ...f,
                        observations: e.target.value,
                      }))
                    }
                    rows={4}
                    placeholder="Descreva o que foi feito, condições observadas, quantidade..."
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
              </div>
              <div className="flex gap-3 px-5 py-4 border-t border-border">
                <button
                  onClick={saveDiary}
                  disabled={!diaryForm.observations.trim()}
                  className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50"
                >
                  {editDiaryId ? "Salvar" : "Registrar"}
                </button>
                <button
                  onClick={() => setDiaryFormOpen(false)}
                  className="px-4 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border"
                >
                  Cancelar
                </button>
              </div>
            </motion.div>
          </div>
        )}
      </AnimatePresence>

      {/* ── OCCURRENCE FORM MODAL ── */}
      <AnimatePresence>
        {occFormOpen && (
          <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
            <motion.div
              initial={{ opacity: 0, y: 40 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: 40 }}
              className="bg-card border border-border rounded-2xl w-full max-w-md shadow-2xl max-h-[90vh] overflow-y-auto"
            >
              <div className="flex items-center justify-between px-5 py-4 border-b border-border">
                <h2 className="font-medium">
                  {editOccId
                    ? "Editar Ocorrência"
                    : "Registrar Ocorrência"}
                </h2>
                <button onClick={() => setOccFormOpen(false)}>
                  <X className="w-5 h-5 text-muted-foreground" />
                </button>
              </div>
              <div className="p-5 space-y-4">
                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <label className="block text-sm font-medium mb-1.5">
                      Tipo *
                    </label>
                    <select
                      value={occForm.type}
                      onChange={(e) =>
                        setOccForm((f) => ({
                          ...f,
                          type: e.target
                            .value as OccurrenceType,
                        }))
                      }
                      className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                    >
                      {(
                        Object.keys(
                          occurrenceConfig,
                        ) as OccurrenceType[]
                      ).map((t) => (
                        <option key={t} value={t}>
                          {occurrenceConfig[t].label}
                        </option>
                      ))}
                    </select>
                  </div>
                  <div>
                    <label className="block text-sm font-medium mb-1.5">
                      Canteiro
                    </label>
                    <select
                      value={occForm.plot}
                      onChange={(e) =>
                        setOccForm((f) => ({
                          ...f,
                          plot: e.target.value,
                        }))
                      }
                      className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                    >
                      {plots.map((p) => (
                        <option key={p}>{p}</option>
                      ))}
                    </select>
                  </div>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-2">
                    Gravidade
                  </label>
                  <div className="flex gap-2">
                    {(
                      ["low", "medium", "high"] as Severity[]
                    ).map((s) => (
                      <button
                        key={s}
                        type="button"
                        onClick={() =>
                          setOccForm((f) => ({
                            ...f,
                            severity: s,
                          }))
                        }
                        className={`flex-1 py-2 rounded-xl text-sm font-medium transition-colors border-2 ${occForm.severity === s ? "border-primary " + severityConfig[s].cls : "border-transparent " + severityConfig[s].cls + " opacity-50"}`}
                      >
                        {severityConfig[s].label}
                      </button>
                    ))}
                  </div>
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Descrição da ocorrência *
                  </label>
                  <textarea
                    value={occForm.description}
                    onChange={(e) =>
                      setOccForm((f) => ({
                        ...f,
                        description: e.target.value,
                      }))
                    }
                    rows={3}
                    placeholder="Descreva o que foi observado com o máximo de detalhes possível..."
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Ação tomada (opcional)
                  </label>
                  <textarea
                    value={occForm.action}
                    onChange={(e) =>
                      setOccForm((f) => ({
                        ...f,
                        action: e.target.value,
                      }))
                    }
                    rows={2}
                    placeholder="O que foi feito para tratar o problema?"
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
              </div>
              <div className="flex gap-3 px-5 py-4 border-t border-border">
                <button
                  onClick={saveOcc}
                  disabled={!occForm.description.trim()}
                  className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50"
                >
                  {editOccId
                    ? "Salvar"
                    : "Registrar ocorrência"}
                </button>
                <button
                  onClick={() => setOccFormOpen(false)}
                  className="px-4 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border"
                >
                  Cancelar
                </button>
              </div>
            </motion.div>
          </div>
        )}
      </AnimatePresence>

      {/* ── DELETE CONFIRMS ── */}
      {(deleteDiaryId || deleteOccId) && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-sm p-6 shadow-2xl text-center">
            <div className="w-12 h-12 bg-red-100 dark:bg-red-950 rounded-full flex items-center justify-center mx-auto mb-4">
              <Trash2 className="w-6 h-6 text-red-600 dark:text-red-400" />
            </div>
            <h3 className="font-medium mb-2">
              Excluir{" "}
              {deleteDiaryId ? "registro" : "ocorrência"}?
            </h3>
            <p className="text-sm text-muted-foreground mb-5">
              Esta ação não pode ser desfeita.
            </p>
            <div className="flex gap-3">
              <button
                onClick={() => {
                  setDeleteDiaryId(null);
                  setDeleteOccId(null);
                }}
                className="flex-1 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border"
              >
                Cancelar
              </button>
              <button
                onClick={() => {
                  if (deleteDiaryId) {
                    setEntries((prev) =>
                      prev.filter(
                        (e) => e.id !== deleteDiaryId,
                      ),
                    );
                    setDeleteDiaryId(null);
                  }
                  if (deleteOccId) {
                    deleteOccurrence(deleteOccId);
                    setDeleteOccId(null);
                  }
                }}
                className="flex-1 py-2.5 bg-red-600 text-white rounded-xl text-sm hover:bg-red-700"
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
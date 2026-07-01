import { useState } from "react";
import {
  ArrowLeft,
  Info,
  Droplet,
  Bug,
  Leaf,
  CheckCircle,
  Check,
  Camera,
  ImageIcon,
  AlertTriangle,
} from "lucide-react";
import { motion, AnimatePresence } from "motion/react";
import { useSharedData } from "../store/SharedDataContext";

interface Plot {
  id: string;
  number: number;
  plant: string;
  status:
    | "healthy"
    | "needs_water"
    | "pest_issue"
    | "ready_harvest";
  plantedDate: string;
  assignee: string;
  imageUrl?: string;
}

interface GardenMapProps {
  onNavigateBack: () => void;
}

export function GardenMap({ onNavigateBack }: GardenMapProps) {
  const { occurrences } = useSharedData();
  const [selectedPlot, setSelectedPlot] = useState<Plot | null>(
    null,
  );
  const [actionCompleted, setActionCompleted] = useState(false);

  const basePlots: Plot[] = [
    {
      id: "1",
      number: 1,
      plant: "Alface",
      status: "needs_water",
      plantedDate: "15/04/2026",
      assignee: "João Silva",
      imageUrl:
        "https://www.fazfacil.com.br/wp-content/uploads/2016/06/20160613-horta-canteiro.jpg",
    },
    {
      id: "2",
      number: 2,
      plant: "Rúcula",
      status: "healthy",
      plantedDate: "20/04/2026",
      assignee: "Maria Santos",
      imageUrl:
        "https://images.unsplash.com/photo-1611843467160-25afb8df1074?q=80&w=600&auto=format&fit=crop",
    },
    {
      id: "3",
      number: 3,
      plant: "Alface",
      status: "needs_water",
      plantedDate: "15/04/2026",
      assignee: "João Silva",
      imageUrl:
        "https://www.embrapa.br/bme_images/o/138120040o.jpg",
    },
    {
      id: "4",
      number: 4,
      plant: "Cenoura",
      status: "healthy",
      plantedDate: "10/04/2026",
      assignee: "Carlos Mendes",
      imageUrl:
        "https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?q=80&w=600&auto=format&fit=crop",
    },
    {
      id: "5",
      number: 5,
      plant: "Tomate",
      status: "ready_harvest",
      plantedDate: "01/03/2026",
      assignee: "Pedro Costa",
      imageUrl:
        "https://cdn.wikifarmer.com/images/detailed/2020/11/Tecnicas-de-cultivo-do-tomate-%E2%80%93-Guia-do-plantio-de-tomate.jpg",
    },
    {
      id: "6",
      number: 6,
      plant: "Tomate",
      status: "ready_harvest",
      plantedDate: "05/03/2026",
      assignee: "Pedro Costa",
      imageUrl:
        "https://www.tomatedelospalacios.org/wp-content/themes/tomatedelospalacios/inc/assets/img/cultivo-tomate-aire-libre.JPG",
    },
    {
      id: "7",
      number: 7,
      plant: "Tomate",
      status: "pest_issue",
      plantedDate: "01/03/2026",
      assignee: "Pedro Costa",
      imageUrl:
        "https://images.unsplash.com/photo-1607529107925-04e67ae44b09?q=80&w=600&auto=format&fit=crop",
    },
    {
      id: "8",
      number: 8,
      plant: "Couve",
      status: "healthy",
      plantedDate: "25/04/2026",
      assignee: "Ana Lima",
      imageUrl:
        "https://plus.unsplash.com/premium_photo-1675039871605-eb156cc0575d?q=80&w=600&auto=format&fit=crop",
    },
    {
      id: "9",
      number: 9,
      plant: "Espinafre",
      status: "healthy",
      plantedDate: "28/04/2026",
      assignee: "Ana Lima",
      imageUrl:
        "https://www.upf.br//_uploads/Conteudo/horta-caseira-upf%20(4).jpeg",
    },
    {
      id: "10",
      number: 10,
      plant: "Beterraba",
      status: "healthy",
      plantedDate: "18/04/2026",
      assignee: "Carlos Mendes",
      imageUrl:
        "https://www.hortasbiologicas.pt/wp-content/uploads/2026/05/cultivar-beterraba-horta-comunitaria-urbana-canteiro.jpg",
    },
    {
      id: "11",
      number: 11,
      plant: "Rabanete",
      status: "ready_harvest",
      plantedDate: "05/04/2026",
      assignee: "Maria Santos",
      imageUrl:
        "https://campoenegocios.com/wp-content/uploads/2018/07/Foto-01-Credito-Luize-Hess4.jpg",
    },
    {
      id: "12",
      number: 12,
      plant: "Composteira",
      status: "healthy",
      plantedDate: "-",
      assignee: "Todos",
      imageUrl:
        "https://pousadaluardosertao.com/wp-content/uploads/2023/03/composteira.jpg",
    },
  ];

  // Override status with active pest/disease occurrences from shared context
  const plots: Plot[] = basePlots.map((plot) => {
    const hasPestOccurrence = occurrences.some(
      (o) =>
        !o.resolved &&
        (o.type === "praga" || o.type === "doenca") &&
        o.plot === String(plot.number),
    );
    return hasPestOccurrence
      ? { ...plot, status: "pest_issue" }
      : plot;
  });

  const plotOccurrences = (plotNumber: number) =>
    occurrences.filter(
      (o) => !o.resolved && o.plot === String(plotNumber),
    );

  const statusColors: Record<
    Plot["status"],
    {
      bg: string;
      border: string;
      badge: string;
      iconText: string;
    }
  > = {
    healthy: {
      bg: "bg-green-500",
      border: "border-green-600",
      badge:
        "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
      iconText: "text-green-400",
    },
    needs_water: {
      bg: "bg-blue-400",
      border: "border-blue-600",
      badge:
        "bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300",
      iconText: "text-blue-400",
    },
    pest_issue: {
      bg: "bg-red-400",
      border: "border-red-600",
      badge:
        "bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300",
      iconText: "text-red-400",
    },
    ready_harvest: {
      bg: "bg-amber-400",
      border: "border-amber-600",
      badge:
        "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
      iconText: "text-amber-400",
    },
  };
  const statusIcons: Record<Plot["status"], React.ReactNode> = {
    healthy: <CheckCircle className="w-3.5 h-3.5" />,
    needs_water: <Droplet className="w-3.5 h-3.5" />,
    pest_issue: <Bug className="w-3.5 h-3.5" />,
    ready_harvest: <Leaf className="w-3.5 h-3.5" />,
  };
  const statusLabels: Record<Plot["status"], string> = {
    healthy: "Saudável",
    needs_water: "Precisa irrigar",
    pest_issue: "Problema com pragas",
    ready_harvest: "Pronto para colheita",
  };

  const occurrenceTypeLabels: Record<string, string> = {
    praga: "Praga",
    doenca: "Doença",
    dano: "Dano",
    clima: "Clima",
    manutencao: "Manutenção",
    falta_agua: "Falta de água",
    outro: "Ocorrência",
  };
  const severityBg: Record<string, string> = {
    high: "bg-red-100 text-red-700 dark:bg-red-950 dark:text-red-300",
    medium:
      "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
    low: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
  };

  return (
    <div className="min-h-screen bg-background">
      <header className="bg-card border-b border-border px-4 py-4 shadow-sm sticky top-0 z-10">
        <div className="max-w-4xl mx-auto">
          <div className="flex items-center gap-3 mb-4">
            <button
              onClick={onNavigateBack}
              className="p-2 hover:bg-accent rounded-xl transition-colors"
            >
              <ArrowLeft className="w-5 h-5" />
            </button>
            <h1 className="text-xl font-semibold">
              Mapa dos Canteiros
            </h1>
          </div>
          <div className="flex gap-2 overflow-x-auto pb-1 -mx-4 px-4">
            {(
              Object.entries(statusLabels) as [
                Plot["status"],
                string,
              ][]
            ).map(([status, label]) => (
              <div
                key={status}
                className="flex items-center gap-1.5 px-3 py-1.5 bg-muted rounded-lg whitespace-nowrap text-sm flex-shrink-0"
              >
                <div
                  className={`w-3 h-3 rounded-full ${statusColors[status].bg}`}
                />
                <span>{label}</span>
              </div>
            ))}
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto p-4 pb-24">
        {/* Active pest alerts banner */}
        {occurrences.filter(
          (o) =>
            !o.resolved &&
            (o.type === "praga" || o.type === "doenca"),
        ).length > 0 && (
          <div className="flex items-center gap-3 mb-4 px-4 py-3 bg-red-50 dark:bg-red-950/40 border border-red-200 dark:border-red-800 rounded-xl text-sm text-red-700 dark:text-red-300">
            <AlertTriangle className="w-4 h-4 flex-shrink-0" />
            <span>
              {
                occurrences.filter(
                  (o) =>
                    !o.resolved &&
                    (o.type === "praga" || o.type === "doenca"),
                ).length
              }{" "}
              canteiro(s) com ocorrência ativa — indicado em
              vermelho no mapa
            </span>
          </div>
        )}

        {/* Grid */}
        <div className="grid grid-cols-3 md:grid-cols-4 gap-3 mb-6">
          {plots.map((plot) => {
            const c = statusColors[plot.status];
            const isSelected = selectedPlot?.id === plot.id;
            const activeOcc = plotOccurrences(plot.number);
            return (
              <button
                key={plot.id}
                onClick={() => {
                  setSelectedPlot(plot);
                  setActionCompleted(false);
                }}
                className={`rounded-xl overflow-hidden border-2 shadow-md hover:scale-105 transition-all active:scale-95 text-left ${c.border} ${isSelected ? "ring-2 ring-offset-2 ring-primary" : ""}`}
              >
                <div
                  className={`relative w-full aspect-video flex items-center justify-center ${c.bg}`}
                >
                  {plot.imageUrl ? (
                    <img
                      src={plot.imageUrl}
                      alt={`Canteiro ${plot.number}`}
                      className="w-full h-full object-cover"
                    />
                  ) : (
                    <div className="flex flex-col items-center gap-1 text-white/70">
                      <ImageIcon className="w-5 h-5" />
                      <span className="text-[9px]">
                        Sem foto
                      </span>
                    </div>
                  )}
                  <span
                    className={`absolute top-1.5 right-1.5 p-1.5 bg-black/60 backdrop-blur-md rounded-md shadow-sm ${c.iconText}`}
                  >
                    {statusIcons[plot.status]}
                  </span>
                  {activeOcc.length > 0 && (
                    <span className="absolute top-1.5 left-1.5 w-5 h-5 bg-red-500 rounded-full flex items-center justify-center text-[10px] text-white font-bold shadow-sm">
                      {activeOcc.length}
                    </span>
                  )}
                </div>
                <div className="bg-card px-2 py-1.5">
                  <div className="text-[10px] text-muted-foreground leading-none mb-0.5">
                    Canteiro {plot.number}
                  </div>
                  <div className="text-xs font-medium text-foreground truncate">
                    {plot.plant}
                  </div>
                </div>
              </button>
            );
          })}
        </div>

        {/* Detail card */}
        <AnimatePresence>
          {selectedPlot && (
            <motion.div
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: 20 }}
              className="bg-card border border-border rounded-xl shadow-lg overflow-hidden"
            >
              {/* Photo area */}
              <div
                className={`relative w-full h-48 flex flex-col items-center justify-center gap-3 ${statusColors[selectedPlot.status].bg}`}
              >
                {selectedPlot.imageUrl ? (
                  <img
                    src={selectedPlot.imageUrl}
                    alt={`Canteiro ${selectedPlot.number}`}
                    className="w-full h-full object-cover"
                  />
                ) : (
                  <>
                    <ImageIcon className="w-10 h-10 text-white/60" />
                    <p className="text-white/70 text-sm">
                      Nenhuma foto
                    </p>
                    <label className="flex items-center gap-2 bg-white/20 hover:bg-white/30 text-white text-sm px-4 py-2 rounded-lg cursor-pointer transition-colors">
                      <Camera className="w-4 h-4" />
                      Adicionar foto
                      <input
                        type="file"
                        accept="image/*"
                        className="hidden"
                      />
                    </label>
                  </>
                )}
                <div className="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-black/50 to-transparent px-4 py-3">
                  <h2 className="text-white font-semibold text-lg">
                    Canteiro {selectedPlot.number}
                  </h2>
                  <p className="text-white/80 text-sm">
                    {selectedPlot.plant}
                  </p>
                </div>
                <button
                  onClick={() => {
                    setSelectedPlot(null);
                    setActionCompleted(false);
                  }}
                  className="absolute top-3 right-3 p-1.5 bg-black/30 hover:bg-black/50 text-white rounded-lg"
                >
                  ✕
                </button>
              </div>

              <div className="p-5 space-y-3">
                {/* Status */}
                <div className="flex items-center gap-3 p-3 bg-accent rounded-lg">
                  <div
                    className={`p-2 ${statusColors[selectedPlot.status].bg} rounded-lg text-white`}
                  >
                    {statusIcons[selectedPlot.status]}
                  </div>
                  <div className="flex-1">
                    <div className="text-sm text-muted-foreground">
                      Status
                    </div>
                    <div className="font-medium">
                      {statusLabels[selectedPlot.status]}
                    </div>
                  </div>
                  <span
                    className={`text-xs px-2 py-0.5 rounded-full font-medium ${statusColors[selectedPlot.status].badge}`}
                  >
                    {statusLabels[selectedPlot.status]}
                  </span>
                </div>

                <div className="grid grid-cols-2 gap-3">
                  <div className="p-3 bg-accent rounded-lg">
                    <div className="text-sm text-muted-foreground mb-1">
                      Plantado em
                    </div>
                    <div className="font-medium">
                      {selectedPlot.plantedDate}
                    </div>
                  </div>
                  <div className="p-3 bg-accent rounded-lg">
                    <div className="text-sm text-muted-foreground mb-1">
                      Responsável
                    </div>
                    <div className="font-medium">
                      {selectedPlot.assignee}
                    </div>
                  </div>
                </div>

                {/* Active occurrences for this plot */}
                {plotOccurrences(selectedPlot.number).length >
                  0 && (
                  <div className="space-y-2">
                    <h3 className="text-sm font-semibold text-red-600 dark:text-red-400 flex items-center gap-1.5">
                      <AlertTriangle className="w-4 h-4" />
                      Ocorrências ativas (
                      {
                        plotOccurrences(selectedPlot.number)
                          .length
                      }
                      )
                    </h3>
                    {plotOccurrences(selectedPlot.number).map(
                      (o) => (
                        <div
                          key={o.id}
                          className="bg-red-50 dark:bg-red-950/40 border border-red-200 dark:border-red-800 rounded-lg p-3"
                        >
                          <div className="flex items-center gap-2 mb-1">
                            <span
                              className={`text-xs px-2 py-0.5 rounded-full font-medium ${severityBg[o.severity]}`}
                            >
                              {occurrenceTypeLabels[o.type]}
                            </span>
                            <span
                              className={`text-xs px-1.5 py-0.5 rounded font-medium ${severityBg[o.severity]}`}
                            >
                              Gravidade{" "}
                              {o.severity === "high"
                                ? "alta"
                                : o.severity === "medium"
                                  ? "média"
                                  : "baixa"}
                            </span>
                          </div>
                          <p className="text-sm text-foreground leading-relaxed">
                            {o.description}
                          </p>
                          {o.action && (
                            <p className="text-xs text-muted-foreground mt-1">
                              Ação: {o.action}
                            </p>
                          )}
                          <p className="text-xs text-muted-foreground mt-1">
                            Registrado por {o.author} · {o.date}
                          </p>
                        </div>
                      ),
                    )}
                  </div>
                )}

                <button
                  onClick={() => setActionCompleted(true)}
                  disabled={actionCompleted}
                  className={`w-full py-3.5 rounded-xl font-medium text-base transition-all active:scale-[0.98] ${
                    actionCompleted
                      ? "bg-green-500 text-white"
                      : "bg-primary text-primary-foreground hover:opacity-90"
                  }`}
                >
                  {actionCompleted ? (
                    <span className="flex items-center justify-center gap-2">
                      <Check className="w-5 h-5" />
                      Manutenção Registrada
                    </span>
                  ) : (
                    "Registrar Manutenção"
                  )}
                </button>
              </div>
            </motion.div>
          )}
        </AnimatePresence>

        {!selectedPlot && (
          <div className="bg-blue-50 dark:bg-blue-950/40 border border-blue-200 dark:border-blue-800 rounded-xl p-4 flex gap-3">
            <Info className="w-5 h-5 text-blue-600 dark:text-blue-400 flex-shrink-0 mt-0.5" />
            <div className="text-sm text-blue-900 dark:text-blue-200">
              <p className="font-medium mb-1">
                Toque em um canteiro
              </p>
              <p className="text-blue-700 dark:text-blue-300">
                Selecione um canteiro para ver detalhes,
                ocorrências ativas e registrar atividades.
              </p>
            </div>
          </div>
        )}
      </main>
    </div>
  );
}
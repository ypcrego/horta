import {
  ArrowLeft,
  Trophy,
  Clock,
  Calendar,
  CheckCircle2,
  AlertTriangle,
  TrendingUp,
  ChevronDown,
  ChevronUp,
} from "lucide-react";
import { useState } from "react";
import { useSharedData } from "../store/SharedDataContext";

const CURRENT_VOLUNTEER = "João Silva";

const occurrenceTypeLabels: Record<string, string> = {
  praga: "Praga",
  doenca: "Doença",
  dano: "Dano físico",
  clima: "Clima adverso",
  manutencao: "Manutenção",
  falta_agua: "Falta de água",
  outro: "Ocorrência",
};

interface VolunteerProfileProps {
  onNavigateBack: () => void;
}

export function VolunteerProfile({
  onNavigateBack,
}: VolunteerProfileProps) {
  const { tasks, occurrences, events } = useSharedData();
  const [showTaskHistory, setShowTaskHistory] = useState(false);
  const [showOccHistory, setShowOccHistory] = useState(false);

  const myTasks = tasks.filter(
    (t) => t.volunteer === CURRENT_VOLUNTEER,
  );
  const doneTasks = myTasks.filter((t) => t.status === "done");
  const pendingTasks = myTasks.filter(
    (t) => t.status !== "done",
  );
  const myOccurrences = occurrences.filter(
    (o) => o.author === CURRENT_VOLUNTEER,
  );
  const activeOcc = myOccurrences.filter((o) => !o.resolved);
  const myEvents = events.filter((e) =>
    e.confirmedVolunteers.includes(CURRENT_VOLUNTEER),
  );
  const upcomingEvents = myEvents.filter(
    (e) => new Date(e.date) >= new Date(2026, 5, 10),
  );

  const xp = doneTasks.length * 10;
  const anosDeVinculo = 3;

  const getVolunteerTitle = (years: number) => {
    if (years < 1) return "Aprendiz";
    if (years < 2) return "Colaborador";
    if (years < 3) return "Multiplicador";
    if (years < 4) return "Facilitador";
    return "Mestre Comunitário";
  };

  const volunteerTitle = getVolunteerTitle(anosDeVinculo);

  const completionRate =
    myTasks.length > 0
      ? Math.round((doneTasks.length / myTasks.length) * 100)
      : 0;

  const badges = [
    doneTasks.length >= 5 && {
      label: "5 tarefas",
      color:
        "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
    },
    doneTasks.length >= 10 && {
      label: "10 tarefas",
      color:
        "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
    },
    myEvents.length >= 3 && {
      label: "3 mutirões",
      color:
        "bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300",
    },
    myOccurrences.length >= 1 && {
      label: "Vigilante",
      color:
        "bg-purple-100 text-purple-700 dark:bg-purple-950 dark:text-purple-300",
    },
  ].filter(Boolean) as { label: string; color: string }[];

  return (
    <div className="min-h-screen bg-background">
      <header className="bg-primary text-primary-foreground px-4 py-5 shadow-sm">
        <div className="max-w-4xl mx-auto flex items-center gap-3">
          <button
            onClick={onNavigateBack}
            className="p-2 hover:bg-white/10 rounded-xl transition-colors"
          >
            <ArrowLeft className="w-5 h-5" />
          </button>
          <div className="flex items-center gap-4 flex-1">
            <div className="w-14 h-14 bg-white/20 rounded-full flex items-center justify-center text-xl font-bold flex-shrink-0">
              JS
            </div>
            <div className="flex-1">
              <h1 className="text-xl font-semibold">
                {CURRENT_VOLUNTEER}
              </h1>
              <p className="text-sm opacity-90 font-medium text-amber-100">
                {volunteerTitle}
              </p>
            </div>
            <div className="text-right flex flex-col items-end bg-black/10 px-3 py-1.5 rounded-xl">
              <span className="text-2xl font-bold text-amber-300 leading-none">
                {xp}
              </span>
              <span className="text-[10px] uppercase font-bold tracking-wider opacity-80 mt-0.5">
                Pontos XP
              </span>
            </div>
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto p-4 pb-8 space-y-5">
        {/* Stats grid */}
        <div className="grid grid-cols-2 gap-3">
          <div className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
            <p className="text-3xl font-bold text-primary">
              {myTasks.length}
            </p>
            <p className="text-xs text-muted-foreground mt-1">
              Tarefas atribuídas
            </p>
          </div>
          <div className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
            <p className="text-3xl font-bold text-green-600 dark:text-green-400">
              {doneTasks.length}
            </p>
            <p className="text-xs text-muted-foreground mt-1">
              Concluídas
            </p>
          </div>
          <div className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
            <p className="text-3xl font-bold">
              {myEvents.length}
            </p>
            <p className="text-xs text-muted-foreground mt-1">
              Eventos confirmados
            </p>
          </div>
          <div className="bg-card border border-border rounded-xl p-4 shadow-sm text-center">
            <p className="text-3xl font-bold">
              {myOccurrences.length}
            </p>
            <p className="text-xs text-muted-foreground mt-1">
              Ocorrências registradas
            </p>
          </div>
        </div>

        {/* Completion rate */}
        <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
          <div className="flex items-center gap-2 mb-3">
            <TrendingUp className="w-5 h-5 text-primary" />
            <h2 className="font-semibold">
              Taxa de conclusão de tarefas
            </h2>
          </div>
          <div className="flex items-center justify-between mb-2 text-sm">
            <span className="text-muted-foreground">
              {doneTasks.length} de {myTasks.length} tarefas
            </span>
            <span className="font-bold text-primary text-lg">
              {completionRate}%
            </span>
          </div>
          <div className="w-full bg-muted rounded-full h-3">
            <div
              className={`h-3 rounded-full transition-all ${completionRate >= 70 ? "bg-green-500" : completionRate >= 40 ? "bg-amber-500" : "bg-red-400"}`}
              style={{ width: `${completionRate}%` }}
            />
          </div>
        </div>

        {/* Badges */}
        {badges.length > 0 && (
          <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
            <div className="flex items-center gap-2 mb-3">
              <Trophy className="w-5 h-5 text-amber-500" />
              <h2 className="font-semibold">Conquistas</h2>
            </div>
            <div className="flex flex-wrap gap-2">
              {badges.map((b, i) => (
                <span
                  key={i}
                  className={`text-sm px-3 py-1.5 rounded-full font-medium ${b.color}`}
                >
                  {b.label}
                </span>
              ))}
            </div>
          </div>
        )}

        {/* Upcoming events */}
        <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
          <div className="flex items-center gap-2 mb-3">
            <Calendar className="w-5 h-5 text-primary" />
            <h2 className="font-semibold">Meus Eventos</h2>
            <span className="text-xs bg-primary/10 text-primary px-2 py-0.5 rounded-full">
              {upcomingEvents.length} próximos
            </span>
          </div>
          {upcomingEvents.length === 0 ? (
            <p className="text-sm text-muted-foreground">
              Nenhum evento confirmado ainda.
            </p>
          ) : (
            <div className="space-y-2">
              {upcomingEvents.slice(0, 3).map((ev) => (
                <div
                  key={ev.id}
                  className="flex items-center gap-3 p-3 bg-accent rounded-xl"
                >
                  <div className="flex flex-col items-center bg-primary text-primary-foreground rounded-lg px-2 py-1 flex-shrink-0 min-w-[40px]">
                    <span className="text-[9px] opacity-80">
                      {ev.date.split("-")[1]}
                    </span>
                    <span className="text-base font-bold leading-none">
                      {ev.date.split("-")[2]}
                    </span>
                  </div>
                  <div className="flex-1 min-w-0">
                    <p className="text-sm font-medium truncate">
                      {ev.title}
                    </p>
                    <p className="text-xs text-muted-foreground">
                      {ev.time} · {ev.location}
                    </p>
                  </div>
                  <CheckCircle2 className="w-5 h-5 text-green-500 flex-shrink-0" />
                </div>
              ))}
            </div>
          )}
        </div>

        {/* Active occurrences */}
        {activeOcc.length > 0 && (
          <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
            <div className="flex items-center gap-2 mb-3">
              <AlertTriangle className="w-5 h-5 text-amber-500" />
              <h2 className="font-semibold">
                Ocorrências em Aberto
              </h2>
              <span className="text-xs bg-red-100 text-red-600 dark:bg-red-950 dark:text-red-300 px-2 py-0.5 rounded-full">
                {activeOcc.length}
              </span>
            </div>
            <div className="space-y-2">
              {activeOcc.map((o) => (
                <div
                  key={o.id}
                  className="flex items-start gap-3 p-3 bg-accent rounded-xl"
                >
                  <AlertTriangle
                    className={`w-4 h-4 flex-shrink-0 mt-0.5 ${o.severity === "high" ? "text-red-500" : "text-amber-500"}`}
                  />
                  <div className="flex-1 min-w-0">
                    <p className="text-sm font-medium">
                      {occurrenceTypeLabels[o.type]} — Canteiro{" "}
                      {o.plot}
                    </p>
                    <p className="text-xs text-muted-foreground truncate">
                      {o.description}
                    </p>
                    <p className="text-xs text-muted-foreground mt-0.5">
                      {o.date}
                    </p>
                  </div>
                </div>
              ))}
            </div>
          </div>
        )}

        {/* Task history (collapsible) */}
        <div className="bg-card border border-border rounded-xl shadow-sm overflow-hidden">
          <button
            onClick={() => setShowTaskHistory((v) => !v)}
            className="w-full flex items-center justify-between p-5 text-left hover:bg-accent/30 transition-colors"
          >
            <div className="flex items-center gap-2">
              <CheckCircle2 className="w-5 h-5 text-primary" />
              <h2 className="font-semibold">
                Minhas Tarefas ({myTasks.length})
              </h2>
            </div>
            {showTaskHistory ? (
              <ChevronUp className="w-5 h-5 text-muted-foreground" />
            ) : (
              <ChevronDown className="w-5 h-5 text-muted-foreground" />
            )}
          </button>
          {showTaskHistory && (
            <div className="border-t border-border divide-y divide-border">
              {myTasks.map((t) => (
                <div
                  key={t.id}
                  className="flex items-center gap-3 px-5 py-3"
                >
                  <div
                    className={`w-2.5 h-2.5 rounded-full flex-shrink-0 ${t.status === "done" ? "bg-green-500" : t.status === "in_progress" ? "bg-amber-400" : "bg-slate-300"}`}
                  />
                  <div className="flex-1 min-w-0">
                    <p
                      className={`text-sm ${t.status === "done" ? "line-through text-muted-foreground" : "font-medium"}`}
                    >
                      {t.title}
                    </p>
                    <p className="text-xs text-muted-foreground">
                      {t.plot} · vence {t.dueDate}
                    </p>
                  </div>
                  <span className="text-xs text-muted-foreground">
                    {t.status === "done"
                      ? "✓ Concluída"
                      : t.status === "in_progress"
                        ? "Em andamento"
                        : "A fazer"}
                  </span>
                </div>
              ))}
            </div>
          )}
        </div>

        {/* Occurrence history (collapsible) */}
        {myOccurrences.length > 0 && (
          <div className="bg-card border border-border rounded-xl shadow-sm overflow-hidden">
            <button
              onClick={() => setShowOccHistory((v) => !v)}
              className="w-full flex items-center justify-between p-5 text-left hover:bg-accent/30 transition-colors"
            >
              <div className="flex items-center gap-2">
                <Clock className="w-5 h-5 text-muted-foreground" />
                <h2 className="font-semibold">
                  Ocorrências Registradas (
                  {myOccurrences.length})
                </h2>
              </div>
              {showOccHistory ? (
                <ChevronUp className="w-5 h-5 text-muted-foreground" />
              ) : (
                <ChevronDown className="w-5 h-5 text-muted-foreground" />
              )}
            </button>
            {showOccHistory && (
              <div className="border-t border-border divide-y divide-border">
                {myOccurrences.map((o) => (
                  <div
                    key={o.id}
                    className="flex items-start gap-3 px-5 py-3"
                  >
                    <div
                      className={`w-2.5 h-2.5 rounded-full flex-shrink-0 mt-1.5 ${o.resolved ? "bg-green-500" : "bg-amber-400"}`}
                    />
                    <div className="flex-1 min-w-0">
                      <p className="text-sm font-medium">
                        {occurrenceTypeLabels[o.type]} —
                        Canteiro {o.plot}
                      </p>
                      <p className="text-xs text-muted-foreground truncate">
                        {o.description}
                      </p>
                      <p className="text-xs text-muted-foreground mt-0.5">
                        {o.date} ·{" "}
                        {o.resolved ? "Resolvida" : "Em aberto"}
                      </p>
                    </div>
                  </div>
                ))}
              </div>
            )}
          </div>
        )}
      </main>
    </div>
  );
}
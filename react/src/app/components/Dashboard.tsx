import { useState, ReactNode } from "react";
import { motion, AnimatePresence } from "motion/react";
import {
  Sprout,
  ListTodo,
  BookOpen,
  MapPin,
  Package,
  MessageSquare,
  Calendar,
  Bell,
  ChevronRight,
  AlertTriangle,
  CheckCircle2,
  Clock,
  User,
} from "lucide-react";
import { useSharedData } from "../store/SharedDataContext";

const CURRENT_VOLUNTEER = "João Silva";

const occurrenceLabels: Record<string, string> = {
  praga: "Praga",
  doenca: "Doença",
  dano: "Dano físico",
  clima: "Clima adverso",
  manutencao: "Manutenção",
  falta_agua: "Falta de água",
  outro: "Ocorrência",
};

const eventTypeLabels: Record<string, string> = {
  plantio: "Plantio",
  colheita: "Colheita",
  manutencao: "Manutenção",
  educacao: "Educação",
  reuniao: "Reunião",
  visita: "Visita Guiada",
};
const eventTypeBg: Record<string, string> = {
  plantio:
    "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
  colheita:
    "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
  manutencao:
    "bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300",
  educacao:
    "bg-purple-100 text-purple-700 dark:bg-purple-950 dark:text-purple-300",
  reuniao:
    "bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-300",
  visita:
    "bg-cyan-100 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300",
};

const priorityColors: Record<string, string> = {
  high: "bg-red-100 text-red-700 border-red-200 dark:bg-red-950 dark:text-red-300",
  medium:
    "bg-amber-100 text-amber-700 border-amber-200 dark:bg-amber-950 dark:text-amber-300",
  low: "bg-green-100 text-green-700 border-green-200 dark:bg-green-950 dark:text-green-300",
};
const priorityLabels: Record<string, string> = {
  high: "Urgente",
  medium: "Normal",
  low: "Baixa",
};

const statusColors: Record<string, string> = {
  todo: "bg-slate-200 dark:bg-slate-700",
  in_progress: "bg-amber-400",
  done: "bg-green-500",
  blocked_progress: "bg-red-500",
  missing_material: "bg-orange-500",
};
const statusLabels: Record<string, string> = {
  todo: "A fazer",
  in_progress: "Em andamento",
  done: "Concluída",
  blocked_progress: "Incapaz de progredir",
  missing_material: "Falta material/ferramenta",
};

interface DashboardProps {
  onNavigateToTasks: () => void;
  onNavigateToMap: () => void;
  onNavigateToInventory: () => void;
  onNavigateToDiary: () => void;
  onNavigateToForum: () => void;
  onNavigateToCalendar: () => void;
  onNavigateToProfile: () => void;
  ThemeToggleNode: ReactNode;
  SwitchProfileNode: ReactNode;
}

export function Dashboard({
  onNavigateToTasks,
  onNavigateToMap,
  onNavigateToInventory,
  onNavigateToDiary,
  onNavigateToForum,
  onNavigateToCalendar,
  onNavigateToProfile,
  ThemeToggleNode,
  SwitchProfileNode,
}: DashboardProps) {
  const { tasks, occurrences, events } = useSharedData();

  const myTasks = tasks.filter(
    (t) => t.volunteer === CURRENT_VOLUNTEER,
  );
  const myPendingTasks = myTasks.filter(
    (t) => t.status !== "done",
  );
  const myDoneTasks = myTasks.filter(
    (t) => t.status === "done",
  );

  const activeOccurrences = occurrences.filter(
    (o) => !o.resolved && o.author === CURRENT_VOLUNTEER,
  );
  const highSeverityOcc = occurrences.filter(
    (o) => !o.resolved && o.severity === "high",
  );

  const today = new Date(2026, 5, 10);
  const upcomingEvents = events
    .filter((e) => new Date(e.date) >= today)
    .sort((a, b) => a.date.localeCompare(b.date))
    .slice(0, 3);

  const myConfirmedEvents = events.filter((e) =>
    e.confirmedVolunteers.includes(CURRENT_VOLUNTEER),
  );

  const greeting = () => {
    const h = 8; // simulated hour
    if (h < 12) return "Bom dia";
    if (h < 18) return "Boa tarde";
    return "Boa noite";
  };

  return (
    <div className="min-h-screen bg-background">
      {/* Header */}
      <header className="bg-primary text-primary-foreground px-4 py-5 shadow-sm">
        <div className="max-w-4xl mx-auto flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 bg-white/20 rounded-full flex items-center justify-center">
              <Sprout className="w-6 h-6" />
            </div>
            <div>
              <p className="text-sm opacity-80">
                {greeting()},
              </p>
              <h1 className="text-xl font-semibold">
                João Silva
              </h1>
            </div>
          </div>
          <div className="flex items-center gap-2">
            {ThemeToggleNode}
            {SwitchProfileNode}
            <button
              onClick={onNavigateToProfile}
              className="p-2.5 hover:bg-white/10 rounded-xl transition-colors"
            >
              <User className="w-6 h-6" />
            </button>
            <button className="p-2.5 hover:bg-white/10 rounded-xl transition-colors relative">
              <Bell className="w-6 h-6" />
              {highSeverityOcc.length > 0 && (
                <span className="absolute top-1.5 right-1.5 w-2.5 h-2.5 bg-red-400 rounded-full border-2 border-primary" />
              )}
            </button>
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto p-4 pb-28 space-y-5">
        {/* ── Summary strip ── */}
        <div className="grid grid-cols-3 gap-3">
          <div className="bg-card border border-border rounded-xl p-3 text-center shadow-sm">
            <p className="text-2xl font-bold text-amber-600 dark:text-amber-400">
              {myPendingTasks.length}
            </p>
            <p className="text-xs text-muted-foreground mt-0.5">
              Tarefas pendentes
            </p>
          </div>
          <div className="bg-card border border-border rounded-xl p-3 text-center shadow-sm">
            <p className="text-2xl font-bold text-green-600 dark:text-green-400">
              {myDoneTasks.length}
            </p>
            <p className="text-xs text-muted-foreground mt-0.5">
              Concluídas
            </p>
          </div>
          <div className="bg-card border border-border rounded-xl p-3 text-center shadow-sm">
            <p className="text-2xl font-bold text-primary">
              {myConfirmedEvents.length}
            </p>
            <p className="text-xs text-muted-foreground mt-0.5">
              Eventos confirmados
            </p>
          </div>
        </div>

        {/* ── Active alerts ── */}
        {(highSeverityOcc.length > 0 ||
          activeOccurrences.length > 0) && (
          <section>
            <h2 className="text-base font-semibold mb-3 flex items-center gap-2">
              <AlertTriangle className="w-5 h-5 text-red-500" />
              Alertas ativos
            </h2>
            <div className="space-y-2">
              {highSeverityOcc.slice(0, 2).map((o) => (
                <button
                  key={o.id}
                  onClick={onNavigateToDiary}
                  className="w-full flex items-start gap-3 bg-red-50 dark:bg-red-950/40 border border-red-200 dark:border-red-800 rounded-xl p-3.5 text-left hover:bg-red-100 dark:hover:bg-red-950/60 transition-colors active:scale-[0.98]"
                >
                  <AlertTriangle className="w-5 h-5 text-red-500 flex-shrink-0 mt-0.5" />
                  <div className="flex-1 min-w-0">
                    <p className="font-medium text-sm text-red-700 dark:text-red-300">
                      {occurrenceLabels[o.type]} — Canteiro{" "}
                      {o.plot}
                    </p>
                    <p className="text-xs text-red-600 dark:text-red-400 truncate">
                      {o.description}
                    </p>
                  </div>
                  <ChevronRight className="w-4 h-4 text-red-400 flex-shrink-0 mt-0.5" />
                </button>
              ))}
              {activeOccurrences
                .filter((o) => o.severity !== "high")
                .slice(0, 1)
                .map((o) => (
                  <button
                    key={o.id}
                    onClick={onNavigateToDiary}
                    className="w-full flex items-start gap-3 bg-amber-50 dark:bg-amber-950/40 border border-amber-200 dark:border-amber-800 rounded-xl p-3.5 text-left hover:bg-amber-100 transition-colors active:scale-[0.98]"
                  >
                    <Clock className="w-5 h-5 text-amber-500 flex-shrink-0 mt-0.5" />
                    <div className="flex-1 min-w-0">
                      <p className="font-medium text-sm text-amber-700 dark:text-amber-300">
                        {occurrenceLabels[o.type]} — Canteiro{" "}
                        {o.plot}
                      </p>
                      <p className="text-xs text-amber-600 dark:text-amber-400 truncate">
                        {o.description}
                      </p>
                    </div>
                    <ChevronRight className="w-4 h-4 text-amber-400 flex-shrink-0 mt-0.5" />
                  </button>
                ))}
            </div>
          </section>
        )}

        {/* ── My tasks ── */}
        <section>
          <div className="flex items-center justify-between mb-3">
            <h2 className="text-base font-semibold flex items-center gap-2">
              <ListTodo className="w-5 h-5 text-primary" />
              Minhas Tarefas
            </h2>
            <button
              onClick={onNavigateToTasks}
              className="text-sm text-primary flex items-center gap-1 hover:underline"
            >
              Ver todas <ChevronRight className="w-4 h-4" />
            </button>
          </div>

          {myPendingTasks.length === 0 ? (
            <div className="bg-card border border-border rounded-xl p-5 text-center shadow-sm">
              <CheckCircle2 className="w-10 h-10 text-green-500 mx-auto mb-2" />
              <p className="font-medium">Tudo em dia!</p>
              <p className="text-sm text-muted-foreground">
                Nenhuma tarefa pendente para você.
              </p>
            </div>
          ) : (
            <div className="space-y-2">
              {myPendingTasks.slice(0, 4).map((task) => (
                <button
                  key={task.id}
                  onClick={onNavigateToTasks}
                  className="w-full flex items-center gap-3 bg-card border border-border rounded-xl p-4 shadow-sm hover:shadow-md hover:border-primary/40 transition-all active:scale-[0.98] text-left"
                >
                  <div
                    className={`w-3 h-3 rounded-full flex-shrink-0 ${statusColors[task.status]}`}
                  />
                  <div className="flex-1 min-w-0">
                    <p className="font-medium text-sm leading-snug">
                      {task.title}
                    </p>
                    <p className="text-xs text-muted-foreground mt-0.5">
                      {task.plot} · vence {task.dueDate}
                    </p>
                  </div>
                  <div className="flex items-center gap-2 flex-shrink-0">
                    <span
                      className={`text-xs px-2 py-0.5 rounded-full border font-medium ${priorityColors[task.priority]}`}
                    >
                      {priorityLabels[task.priority]}
                    </span>
                    <ChevronRight className="w-4 h-4 text-muted-foreground" />
                  </div>
                </button>
              ))}
              {myPendingTasks.length > 4 && (
                <button
                  onClick={onNavigateToTasks}
                  className="w-full py-3 text-sm text-primary text-center bg-primary/5 hover:bg-primary/10 rounded-xl transition-colors"
                >
                  +{myPendingTasks.length - 4} tarefas restantes
                </button>
              )}
            </div>
          )}
        </section>

        {/* ── Upcoming events ── */}
        <section>
          <div className="flex items-center justify-between mb-3">
            <h2 className="text-base font-semibold flex items-center gap-2">
              <Calendar className="w-5 h-5 text-primary" />
              Próximos Eventos
            </h2>
            <button
              onClick={onNavigateToCalendar}
              className="text-sm text-primary flex items-center gap-1 hover:underline"
            >
              Ver agenda <ChevronRight className="w-4 h-4" />
            </button>
          </div>
          {upcomingEvents.length === 0 ? (
            <div className="bg-card border border-border rounded-xl p-5 text-center text-muted-foreground text-sm shadow-sm">
              Nenhum evento agendado.
            </div>
          ) : (
            <div className="space-y-2">
              {upcomingEvents.map((ev) => {
                const isConfirmed =
                  ev.confirmedVolunteers.includes(
                    CURRENT_VOLUNTEER,
                  );
                const parts = ev.date.split("-");
                return (
                  <button
                    key={ev.id}
                    onClick={onNavigateToCalendar}
                    className="w-full flex items-center gap-3 bg-card border border-border rounded-xl p-4 shadow-sm hover:shadow-md hover:border-primary/40 transition-all active:scale-[0.98] text-left"
                  >
                    <div className="flex flex-col items-center bg-primary text-primary-foreground rounded-lg px-2.5 py-1.5 min-w-[44px] flex-shrink-0">
                      <span className="text-[9px] opacity-80">
                        {parts[1]}/{parts[0].slice(2)}
                      </span>
                      <span className="text-lg font-bold leading-none">
                        {parts[2]}
                      </span>
                    </div>
                    <div className="flex-1 min-w-0">
                      <p className="font-medium text-sm truncate">
                        {ev.title}
                      </p>
                      <p className="text-xs text-muted-foreground">
                        {ev.time} · {ev.location}
                      </p>
                      <div className="flex items-center gap-2 mt-1">
                        <span
                          className={`text-[10px] px-1.5 py-0.5 rounded font-medium ${eventTypeBg[ev.type]}`}
                        >
                          {eventTypeLabels[ev.type]}
                        </span>
                        <span className="text-[10px] text-muted-foreground">
                          {ev.confirmed}/{ev.capacity}{" "}
                          confirmados
                        </span>
                      </div>
                    </div>
                    {isConfirmed ? (
                      <CheckCircle2 className="w-5 h-5 text-green-500 flex-shrink-0" />
                    ) : (
                      <ChevronRight className="w-4 h-4 text-muted-foreground flex-shrink-0" />
                    )}
                  </button>
                );
              })}
            </div>
          )}
        </section>

        {/* ── Quick actions ── */}
        <section>
          <h2 className="text-base font-semibold mb-3">
            Acesso Rápido
          </h2>
          <div className="grid grid-cols-2 gap-3">
            {[
              {
                icon: <MapPin className="w-8 h-8" />,
                label: "Mapa dos Canteiros",
                sub: "Ver status e registrar",
                action: onNavigateToMap,
              },
              {
                icon: <Package className="w-8 h-8" />,
                label: "Inventário",
                sub: "Solicitar ferramentas",
                action: onNavigateToInventory,
              },
              {
                icon: <BookOpen className="w-8 h-8" />,
                label: "Diário Agrícola",
                sub: "Registrar atividades",
                action: onNavigateToDiary,
              },
              {
                icon: <MessageSquare className="w-8 h-8" />,
                label: "Fórum",
                sub: "Conversar com a equipe",
                action: onNavigateToForum,
              },
            ].map(({ icon, label, sub, action }) => (
              <button
                key={label}
                onClick={action}
                className="bg-card border border-border rounded-xl p-5 shadow-sm hover:shadow-md hover:border-primary/50 transition-all active:scale-[0.97] flex flex-col items-center gap-2 text-center"
              >
                <div className="text-primary">{icon}</div>
                <div>
                  <p className="font-medium text-sm">{label}</p>
                  <p className="text-xs text-muted-foreground mt-0.5">
                    {sub}
                  </p>
                </div>
              </button>
            ))}
          </div>
        </section>
      </main>

      {/* Bottom Navigation */}
      <nav className="fixed bottom-0 left-0 right-0 bg-card border-t border-border shadow-lg z-30">
        <div className="max-w-4xl mx-auto flex justify-around items-center py-2 px-2">
          {[
            {
              icon: <Sprout className="w-6 h-6" />,
              label: "Início",
              action: null,
              active: true,
            },
            {
              icon: <ListTodo className="w-6 h-6" />,
              label: "Tarefas",
              action: onNavigateToTasks,
              active: false,
            },
            {
              icon: <Calendar className="w-6 h-6" />,
              label: "Agenda",
              action: onNavigateToCalendar,
              active: false,
            },
            {
              icon: <MessageSquare className="w-6 h-6" />,
              label: "Chat",
              action: onNavigateToForum,
              active: false,
            },
            {
              icon: <User className="w-6 h-6" />,
              label: "Perfil",
              action: onNavigateToProfile,
              active: false,
            },
          ].map(({ icon, label, action, active }) => (
            <button
              key={label}
              onClick={action ?? undefined}
              className={`flex flex-col items-center gap-0.5 px-3 py-1.5 rounded-xl transition-colors min-w-[52px] ${active ? "text-primary" : "text-muted-foreground hover:text-primary"}`}
            >
              {icon}
              <span
                className={`text-[10px] leading-tight font-medium ${active ? "text-primary" : ""}`}
              >
                {label}
              </span>
            </button>
          ))}
        </div>
      </nav>
    </div>
  );
}
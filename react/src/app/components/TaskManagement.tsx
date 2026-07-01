import { useState } from "react";
import {
  ArrowLeft,
  Search,
  Filter,
  MapPin,
  Calendar,
  CheckCircle2,
  Clock,
  AlertCircle,
} from "lucide-react";
import {
  useSharedData,
  TaskStatus,
  TaskPriority,
} from "../store/SharedDataContext";

const CURRENT_VOLUNTEER = "João Silva";

interface TaskManagementProps {
  onNavigateBack: () => void;
}

type FilterStatus = "all" | TaskStatus;

const priorityStyles: Record<TaskPriority, string> = {
  high: "bg-red-100 text-red-700 border-red-200 dark:bg-red-950 dark:text-red-300",
  medium:
    "bg-amber-100 text-amber-700 border-amber-200 dark:bg-amber-950 dark:text-amber-300",
  low: "bg-green-100 text-green-700 border-green-200 dark:bg-green-950 dark:text-green-300",
};
const priorityLabels: Record<TaskPriority, string> = {
  high: "Urgente",
  medium: "Normal",
  low: "Baixa",
};

const statusIcons: Record<TaskStatus, React.ReactNode> = {
  todo: <AlertCircle className="w-4 h-4 text-slate-400" />,
  in_progress: <Clock className="w-4 h-4 text-amber-500" />,
  done: <CheckCircle2 className="w-4 h-4 text-green-500" />,
  blocked_progress: (
    <AlertCircle className="w-4 h-4 text-red-500" />
  ),
  missing_material: (
    <AlertCircle className="w-4 h-4 text-orange-500" />
  ),
};
const statusLabels: Record<TaskStatus, string> = {
  todo: "A Fazer",
  in_progress: "Em Andamento",
  done: "Concluída",
  blocked_progress: "Incapaz de Progredir",
  missing_material: "Falta Material/Ferramenta",
};

export function TaskManagement({
  onNavigateBack,
}: TaskManagementProps) {
  const { tasks, updateTask } = useSharedData();
  const [activeFilter, setActiveFilter] =
    useState<FilterStatus>("all");
  const [searchQuery, setSearchQuery] = useState("");

  // Volunteer sees only their own tasks
  const myTasks = tasks.filter(
    (t) => t.volunteer === CURRENT_VOLUNTEER,
  );

  const filtered = myTasks.filter(
    (t) =>
      (activeFilter === "all" || t.status === activeFilter) &&
      (searchQuery === "" ||
        t.title
          .toLowerCase()
          .includes(searchQuery.toLowerCase()) ||
        t.plot
          .toLowerCase()
          .includes(searchQuery.toLowerCase())),
  );

  const counts: Record<FilterStatus, number> = {
    all: myTasks.length,
    todo: myTasks.filter((t) => t.status === "todo").length,
    in_progress: myTasks.filter(
      (t) => t.status === "in_progress",
    ).length,
    done: myTasks.filter((t) => t.status === "done").length,
    blocked_progress: myTasks.filter(
      (t) => t.status === "blocked_progress",
    ).length,
    missing_material: myTasks.filter(
      (t) => t.status === "missing_material",
    ).length,
  };

  const changeStatus = (id: string, newStatus: TaskStatus) => {
    updateTask(id, { status: newStatus });
  };

  return (
    <div className="min-h-screen bg-background">
      <header className="bg-card border-b border-border px-4 py-4 shadow-sm sticky top-0 z-10">
        <div className="max-w-4xl mx-auto space-y-3">
          <div className="flex items-center gap-3">
            <button
              onClick={onNavigateBack}
              className="p-2 hover:bg-accent rounded-xl transition-colors"
            >
              <ArrowLeft className="w-5 h-5" />
            </button>
            <div>
              <h1 className="text-xl font-semibold">
                Minhas Tarefas
              </h1>
              <p className="text-xs text-muted-foreground">
                {counts.todo + counts.in_progress} pendentes ·{" "}
                {counts.done} concluídas
              </p>
            </div>
          </div>

          <div className="relative">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-muted-foreground" />
            <input
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder="Buscar tarefa ou canteiro..."
              className="w-full pl-10 pr-4 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
            />
          </div>

          <div className="flex gap-1.5 overflow-x-auto pb-0.5">
            {(
              [
                ["all", "Todas"],
                ["todo", "A Fazer"],
                ["in_progress", "Em Andamento"],
                ["blocked_progress", "Bloqueadas"],
                ["missing_material", "Material Faltando"],
                ["done", "Concluídas"],
              ] as [FilterStatus, string][]
            ).map(([id, label]) => (
              <button
                key={id}
                onClick={() => setActiveFilter(id)}
                className={`flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-sm whitespace-nowrap transition-colors ${activeFilter === id ? "bg-primary text-primary-foreground" : "bg-muted text-muted-foreground hover:bg-border"}`}
              >
                {label}
                <span
                  className={`text-xs px-1.5 py-0.5 rounded-full ${activeFilter === id ? "bg-white/20 text-white" : "bg-background text-foreground"}`}
                >
                  {counts[id]}
                </span>
              </button>
            ))}
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto p-4 pb-8 space-y-3">
        {filtered.length === 0 ? (
          <div className="text-center py-16">
            <CheckCircle2 className="w-12 h-12 text-green-500 mx-auto mb-3" />
            <p className="font-semibold text-lg">
              {activeFilter === "done"
                ? "Nenhuma tarefa concluída ainda"
                : "Nenhuma tarefa pendente!"}
            </p>
            <p className="text-sm text-muted-foreground mt-1">
              {activeFilter === "all"
                ? "O coordenador ainda não atribuiu tarefas a você."
                : "Tente outro filtro."}
            </p>
          </div>
        ) : (
          filtered.map((task) => (
            <div
              key={task.id}
              className={`bg-card border border-border rounded-xl p-4 shadow-sm transition-all ${task.status === "done" ? "opacity-70" : ""}`}
            >
              <div className="flex items-start gap-3">
                <div className="mt-0.5 flex-shrink-0">
                  {statusIcons[task.status]}
                </div>
                <div className="flex-1 min-w-0">
                  <div className="flex items-start justify-between gap-2 mb-2">
                    <h3
                      className={`font-medium leading-snug ${task.status === "done" ? "line-through text-muted-foreground" : ""}`}
                    >
                      {task.title}
                    </h3>
                    <span
                      className={`text-xs px-2 py-0.5 rounded-full border font-medium flex-shrink-0 ${priorityStyles[task.priority]}`}
                    >
                      {priorityLabels[task.priority]}
                    </span>
                  </div>

                  {task.description && (
                    <p className="text-sm text-muted-foreground mb-2 leading-relaxed">
                      {task.description}
                    </p>
                  )}

                  <div className="flex flex-wrap gap-3 text-xs text-muted-foreground mb-3">
                    {task.plot && (
                      <span className="flex items-center gap-1">
                        <MapPin className="w-3 h-3" />
                        {task.plot}
                      </span>
                    )}
                    {task.dueDate && (
                      <span className="flex items-center gap-1">
                        <Calendar className="w-3 h-3" />
                        Vence em {task.dueDate}
                      </span>
                    )}
                  </div>

                  {/* Status progression select */}
                  <div className="mt-2">
                    <select
                      value={task.status}
                      onChange={(e) =>
                        changeStatus(
                          task.id,
                          e.target.value as TaskStatus,
                        )
                      }
                      className={`w-full py-2 px-3 rounded-xl text-sm font-medium border appearance-none transition-all ${
                        task.status === "done"
                          ? "bg-muted border-border text-muted-foreground"
                          : "bg-background border-primary/20 hover:border-primary focus:border-primary focus:ring-1 focus:ring-primary"
                      }`}
                    >
                      <option value="todo">A Fazer</option>
                      <option value="in_progress">
                        Em Andamento
                      </option>
                      <option value="done">Concluída</option>
                      <option value="blocked_progress">
                        Bloqueada: Incapaz de progredir
                      </option>
                      <option value="missing_material">
                        Bloqueada: Falta material/ferramenta
                      </option>
                    </select>
                  </div>
                </div>
              </div>
            </div>
          ))
        )}
      </main>
    </div>
  );
}
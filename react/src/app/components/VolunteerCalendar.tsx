import { useState } from "react";
import {
  ArrowLeft,
  ChevronLeft,
  ChevronRight,
  MapPin,
  Users,
  CheckCircle2,
  Clock,
} from "lucide-react";
import { motion } from "motion/react";
import {
  useSharedData,
  SharedEvent,
} from "../store/SharedDataContext";

const CURRENT_VOLUNTEER = "João Silva";

const DAYS = ["Dom", "Seg", "Ter", "Qua", "Qui", "Sex", "Sáb"];
const MONTHS = [
  "Janeiro",
  "Fevereiro",
  "Março",
  "Abril",
  "Maio",
  "Junho",
  "Julho",
  "Agosto",
  "Setembro",
  "Outubro",
  "Novembro",
  "Dezembro",
];

const typeConfig: Record<
  string,
  { label: string; bg: string; dot: string }
> = {
  plantio: {
    label: "Plantio",
    bg: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
    dot: "bg-green-500",
  },
  colheita: {
    label: "Colheita",
    bg: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
    dot: "bg-amber-500",
  },
  manutencao: {
    label: "Manutenção",
    bg: "bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300",
    dot: "bg-blue-500",
  },
  educacao: {
    label: "Educação",
    bg: "bg-purple-100 text-purple-700 dark:bg-purple-950 dark:text-purple-300",
    dot: "bg-purple-500",
  },
  reuniao: {
    label: "Reunião",
    bg: "bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-300",
    dot: "bg-slate-500",
  },
  visita: {
    label: "Visita Guiada",
    bg: "bg-cyan-100 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300",
    dot: "bg-cyan-500",
  },
};

interface VolunteerCalendarProps {
  onNavigateBack: () => void;
}

export function VolunteerCalendar({
  onNavigateBack,
}: VolunteerCalendarProps) {
  const { events, toggleEventAttendance } = useSharedData();
  const today = new Date(2026, 5, 10);
  const [viewDate, setViewDate] = useState(today);
  const [selectedEvent, setSelectedEvent] =
    useState<SharedEvent | null>(null);

  const year = viewDate.getFullYear();
  const month = viewDate.getMonth();
  const firstDay = new Date(year, month, 1).getDay();
  const daysInMonth = new Date(year, month + 1, 0).getDate();

  const eventsByDay: Record<number, SharedEvent[]> = {};
  events.forEach((e) => {
    const d = new Date(e.date);
    if (d.getFullYear() === year && d.getMonth() === month) {
      const day = d.getDate();
      if (!eventsByDay[day]) eventsByDay[day] = [];
      eventsByDay[day].push(e);
    }
  });

  const upcoming = events
    .filter((e) => new Date(e.date) >= today)
    .sort((a, b) => a.date.localeCompare(b.date));

  const myConfirmed = events.filter((e) =>
    e.confirmedVolunteers.includes(CURRENT_VOLUNTEER),
  );

  const resolvedSelected = selectedEvent
    ? (events.find((e) => e.id === selectedEvent.id) ?? null)
    : null;

  return (
    <div className="min-h-screen bg-background">
      <header className="bg-card border-b border-border px-4 py-4 shadow-sm sticky top-0 z-10">
        <div className="max-w-4xl mx-auto flex items-center gap-3">
          <button
            onClick={onNavigateBack}
            className="p-2 hover:bg-accent rounded-xl transition-colors"
          >
            <ArrowLeft className="w-5 h-5" />
          </button>
          <div>
            <h1 className="text-xl font-semibold">Agenda</h1>
            <p className="text-xs text-muted-foreground">
              {myConfirmed.length} evento
              {myConfirmed.length !== 1 ? "s" : ""} confirmado
              {myConfirmed.length !== 1 ? "s" : ""}
            </p>
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto p-4 pb-8 space-y-5">
        {/* Calendar */}
        <div className="bg-card border border-border rounded-xl p-4 shadow-sm">
          <div className="flex items-center justify-between mb-4">
            <h2 className="font-semibold">
              {MONTHS[month]} {year}
            </h2>
            <div className="flex gap-2">
              <button
                onClick={() =>
                  setViewDate(new Date(year, month - 1, 1))
                }
                className="p-2 rounded-lg hover:bg-accent transition-colors"
              >
                <ChevronLeft className="w-4 h-4" />
              </button>
              <button
                onClick={() =>
                  setViewDate(new Date(year, month + 1, 1))
                }
                className="p-2 rounded-lg hover:bg-accent transition-colors"
              >
                <ChevronRight className="w-4 h-4" />
              </button>
            </div>
          </div>
          <div className="grid grid-cols-7 gap-1 mb-1">
            {DAYS.map((d) => (
              <div
                key={d}
                className="text-center text-xs text-muted-foreground py-1 font-medium"
              >
                {d}
              </div>
            ))}
          </div>
          <div className="grid grid-cols-7 gap-1">
            {Array.from({ length: firstDay }).map((_, i) => (
              <div key={`e-${i}`} />
            ))}
            {Array.from({ length: daysInMonth }).map((_, i) => {
              const day = i + 1;
              const isToday =
                year === today.getFullYear() &&
                month === today.getMonth() &&
                day === today.getDate();
              const dayEvents = eventsByDay[day] || [];
              return (
                <div
                  key={day}
                  className={`min-h-[48px] rounded-xl p-1 text-xs ${isToday ? "bg-primary/10 ring-1 ring-primary" : ""}`}
                >
                  <span
                    className={`block text-center mb-1 font-medium ${isToday ? "text-primary" : "text-foreground"}`}
                  >
                    {day}
                  </span>
                  {dayEvents.slice(0, 2).map((e) => (
                    <button
                      key={e.id}
                      onClick={() => setSelectedEvent(e)}
                      className={`w-full truncate rounded px-1 py-0.5 text-[10px] mb-0.5 text-left ${typeConfig[e.type]?.bg ?? ""} ${resolvedSelected?.id === e.id ? "ring-1 ring-primary" : ""}`}
                    >
                      {e.title}
                    </button>
                  ))}
                  {dayEvents.length > 2 && (
                    <div className="text-[10px] text-muted-foreground text-center">
                      +{dayEvents.length - 2}
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        </div>

        {/* Selected event detail */}
        {resolvedSelected && (
          <motion.div
            initial={{ opacity: 0, y: 8 }}
            animate={{ opacity: 1, y: 0 }}
            className="bg-card border border-border rounded-xl p-5 shadow-sm"
          >
            <div className="flex items-start justify-between mb-3">
              <span
                className={`text-xs px-2 py-1 rounded-full font-medium ${typeConfig[resolvedSelected.type]?.bg ?? ""}`}
              >
                {typeConfig[resolvedSelected.type]?.label}
              </span>
              <button
                onClick={() => setSelectedEvent(null)}
                className="text-muted-foreground hover:text-foreground"
              >
                ✕
              </button>
            </div>
            <h3 className="font-semibold text-lg mb-3">
              {resolvedSelected.title}
            </h3>
            <div className="space-y-2 text-sm text-muted-foreground mb-4">
              <div className="flex items-center gap-2">
                <Clock className="w-4 h-4" />
                {resolvedSelected.date
                  .split("-")
                  .reverse()
                  .join("/")}{" "}
                às {resolvedSelected.time}
              </div>
              <div className="flex items-center gap-2">
                <MapPin className="w-4 h-4" />
                {resolvedSelected.location}
              </div>
              <div className="flex items-center gap-2">
                <Users className="w-4 h-4" />
                {resolvedSelected.confirmed} /{" "}
                {resolvedSelected.capacity} confirmados
              </div>
            </div>
            <div className="w-full bg-muted rounded-full h-2 mb-4">
              <div
                className="bg-primary h-2 rounded-full"
                style={{
                  width: `${(resolvedSelected.confirmed / resolvedSelected.capacity) * 100}%`,
                }}
              />
            </div>
            {resolvedSelected.description && (
              <p className="text-sm text-muted-foreground mb-4">
                {resolvedSelected.description}
              </p>
            )}
            {new Date(resolvedSelected.date) >= today && (
              <button
                onClick={() =>
                  toggleEventAttendance(
                    resolvedSelected.id,
                    CURRENT_VOLUNTEER,
                  )
                }
                className={`w-full py-3 rounded-xl font-medium text-base transition-all active:scale-[0.98] ${
                  resolvedSelected.confirmedVolunteers.includes(
                    CURRENT_VOLUNTEER,
                  )
                    ? "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300 hover:bg-green-200"
                    : "bg-primary text-primary-foreground hover:opacity-90"
                }`}
              >
                {resolvedSelected.confirmedVolunteers.includes(
                  CURRENT_VOLUNTEER,
                )
                  ? "✓ Você está confirmado — Cancelar presença"
                  : "Confirmar presença"}
              </button>
            )}
          </motion.div>
        )}

        {/* Upcoming events list */}
        <div>
          <h2 className="font-semibold mb-3">
            Próximos Eventos
          </h2>
          {upcoming.length === 0 ? (
            <p className="text-center text-muted-foreground py-8">
              Nenhum evento futuro agendado.
            </p>
          ) : (
            <div className="space-y-3">
              {upcoming.map((ev) => {
                const isConfirmed =
                  ev.confirmedVolunteers.includes(
                    CURRENT_VOLUNTEER,
                  );
                const parts = ev.date.split("-");
                return (
                  <button
                    key={ev.id}
                    onClick={() => setSelectedEvent(ev)}
                    className={`w-full flex items-center gap-3 bg-card border rounded-xl p-4 shadow-sm text-left transition-all hover:shadow-md active:scale-[0.98] ${resolvedSelected?.id === ev.id ? "border-primary" : "border-border"}`}
                  >
                    <div className="flex flex-col items-center bg-primary text-primary-foreground rounded-xl px-3 py-2 flex-shrink-0 min-w-[52px]">
                      <span className="text-[10px] opacity-80">
                        {parts[1]}/{parts[0].slice(2)}
                      </span>
                      <span className="text-xl font-bold leading-none">
                        {parts[2]}
                      </span>
                    </div>
                    <div className="flex-1 min-w-0">
                      <p className="font-medium text-sm">
                        {ev.title}
                      </p>
                      <p className="text-xs text-muted-foreground mt-0.5">
                        {ev.time} · {ev.location}
                      </p>
                      <div className="flex items-center gap-2 mt-1.5">
                        <span
                          className={`text-[10px] px-1.5 py-0.5 rounded font-medium ${typeConfig[ev.type]?.bg ?? ""}`}
                        >
                          {typeConfig[ev.type]?.label}
                        </span>
                        <span className="text-[10px] text-muted-foreground">
                          {ev.confirmed}/{ev.capacity} vagas
                        </span>
                      </div>
                    </div>
                    {isConfirmed ? (
                      <div className="flex flex-col items-center gap-1 flex-shrink-0">
                        <CheckCircle2 className="w-6 h-6 text-green-500" />
                        <span className="text-[10px] text-green-600 dark:text-green-400">
                          Confirmado
                        </span>
                      </div>
                    ) : (
                      <button
                        onClick={(e) => {
                          e.stopPropagation();
                          toggleEventAttendance(
                            ev.id,
                            CURRENT_VOLUNTEER,
                          );
                        }}
                        className="flex-shrink-0 px-3 py-2 bg-primary text-primary-foreground rounded-lg text-xs font-medium hover:opacity-90 active:scale-95"
                      >
                        Confirmar
                      </button>
                    )}
                  </button>
                );
              })}
            </div>
          )}
        </div>
      </main>
    </div>
  );
}
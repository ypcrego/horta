import { useState } from "react";
import {
  Plus,
  X,
  Users,
  Clock,
  MapPin,
  ChevronLeft,
  ChevronRight,
  Pencil,
  Trash2,
} from "lucide-react";

import {
  useSharedData,
  EventType,
  SharedEvent,
} from "../../store/SharedDataContext";

const typeConfig: Record<
  EventType,
  { label: string; bg: string }
> = {
  plantio: {
    label: "Plantio",
    bg: "bg-green-100 text-green-700 dark:bg-green-950 dark:text-green-300",
  },
  colheita: {
    label: "Colheita",
    bg: "bg-amber-100 text-amber-700 dark:bg-amber-950 dark:text-amber-300",
  },
  manutencao: {
    label: "Manutenção",
    bg: "bg-blue-100 text-blue-700 dark:bg-blue-950 dark:text-blue-300",
  },
  educacao: {
    label: "Educação",
    bg: "bg-purple-100 text-purple-700 dark:bg-purple-950 dark:text-purple-300",
  },
  reuniao: {
    label: "Reunião",
    bg: "bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-300",
  },
  visita: {
    label: "Visita Guiada",
    bg: "bg-cyan-100 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300",
  },
};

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

const blankEvent = (): Omit<
  SharedEvent,
  "id" | "confirmed" | "confirmedVolunteers"
> => ({
  title: "",
  date: "",
  time: "09:00",
  location: "",
  capacity: 15,
  type: "plantio",
  description: "",
});

export function CoordinatorEvents() {
  const { events, addEvent, updateEvent, deleteEvent } =
    useSharedData();
  const today = new Date(2026, 5, 10);
  const [viewDate, setViewDate] = useState(today);
  const [selectedEvent, setSelectedEvent] =
    useState<SharedEvent | null>(null);

  const [formOpen, setFormOpen] = useState(false);
  const [editingId, setEditingId] = useState<string | null>(
    null,
  );
  const [form, setForm] = useState(blankEvent());
  const [deleteId, setDeleteId] = useState<string | null>(null);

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

  const upcomingEvents = events
    .filter((e) => new Date(e.date) >= today)
    .sort((a, b) => a.date.localeCompare(b.date));

  const openAdd = () => {
    setEditingId(null);
    setForm(blankEvent());
    setFormOpen(true);
  };
  const openEdit = (e: SharedEvent) => {
    setEditingId(e.id);
    setForm({
      title: e.title,
      date: e.date,
      time: e.time,
      location: e.location,
      capacity: e.capacity,
      type: e.type,
      description: e.description,
    });
    setFormOpen(true);
    setSelectedEvent(null);
  };

  const saveForm = () => {
    if (!form.title.trim() || !form.date) return;
    if (editingId) {
      updateEvent(editingId, form);
      setSelectedEvent((prev) =>
        prev?.id === editingId ? { ...prev, ...form } : prev,
      );
    } else {
      addEvent({ ...form });
    }
    setFormOpen(false);
  };

  const handleDelete = (id: string) => {
    deleteEvent(id);
    if (selectedEvent?.id === id) setSelectedEvent(null);
    setDeleteId(null);
  };

  // resolve selectedEvent from state (keep in sync with edits)
  const resolvedSelected = selectedEvent
    ? (events.find((e) => e.id === selectedEvent.id) ?? null)
    : null;

  return (
    <div className="p-4 max-w-7xl mx-auto space-y-5">
      <div className="grid grid-cols-1 lg:grid-cols-5 gap-5">
        {/* Calendar */}
        <div className="lg:col-span-3 bg-card border border-border rounded-xl p-5 shadow-sm">
          <div className="flex items-center justify-between mb-4">
            <h2 className="text-base font-medium">
              {MONTHS[month]} {year}
            </h2>
            <div className="flex gap-2">
              <button
                onClick={() =>
                  setViewDate(new Date(year, month - 1, 1))
                }
                className="p-1.5 rounded-lg hover:bg-accent transition-colors"
              >
                <ChevronLeft className="w-4 h-4" />
              </button>
              <button
                onClick={() =>
                  setViewDate(new Date(year, month + 1, 1))
                }
                className="p-1.5 rounded-lg hover:bg-accent transition-colors"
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
                  className={`relative min-h-[40px] rounded-lg p-1 text-xs ${isToday ? "bg-primary/10 ring-1 ring-primary" : dayEvents.length ? "hover:bg-accent cursor-pointer" : ""}`}
                >
                  <span
                    className={`block text-center mb-0.5 ${isToday ? "font-bold text-primary" : "text-foreground"}`}
                  >
                    {day}
                  </span>
                  {dayEvents.slice(0, 2).map((e) => (
                    <div
                      key={e.id}
                      onClick={() => setSelectedEvent(e)}
                      className={`truncate rounded px-1 py-0.5 text-[10px] cursor-pointer mb-0.5 ${typeConfig[e.type].bg}`}
                    >
                      {e.title}
                    </div>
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

        {/* Side panel */}
        <div className="lg:col-span-2 flex flex-col gap-4">
          {/* Event detail */}
          {resolvedSelected && (
            <div className="bg-card border border-border rounded-xl p-5 shadow-sm">
              <div className="flex items-start justify-between mb-3">
                <span
                  className={`text-xs px-2 py-1 rounded-full font-medium ${typeConfig[resolvedSelected.type].bg}`}
                >
                  {typeConfig[resolvedSelected.type].label}
                </span>
                <div className="flex gap-1">
                  <button
                    onClick={() => openEdit(resolvedSelected)}
                    className="p-1.5 rounded-lg hover:bg-accent text-muted-foreground hover:text-foreground"
                  >
                    <Pencil className="w-3.5 h-3.5" />
                  </button>
                  <button
                    onClick={() =>
                      setDeleteId(resolvedSelected.id)
                    }
                    className="p-1.5 rounded-lg hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                  </button>
                  <button
                    onClick={() => setSelectedEvent(null)}
                  >
                    <X className="w-4 h-4 text-muted-foreground" />
                  </button>
                </div>
              </div>
              <h3 className="font-medium mb-3">
                {resolvedSelected.title}
              </h3>
              <div className="space-y-2 text-sm text-muted-foreground mb-3">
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
              <div className="w-full bg-muted rounded-full h-2 mb-3">
                <div
                  className="bg-primary h-2 rounded-full"
                  style={{
                    width: `${(resolvedSelected.confirmed / resolvedSelected.capacity) * 100}%`,
                  }}
                />
              </div>
              {resolvedSelected.description && (
                <p className="text-sm text-muted-foreground">
                  {resolvedSelected.description}
                </p>
              )}
            </div>
          )}

          {/* Upcoming list */}
          <div className="bg-card border border-border rounded-xl p-5 shadow-sm flex-1">
            <div className="flex items-center justify-between mb-4">
              <h2 className="text-base font-medium">
                Próximos Eventos
              </h2>
              <button
                onClick={openAdd}
                className="flex items-center gap-1.5 bg-primary text-primary-foreground px-3 py-1.5 rounded-lg text-xs hover:opacity-90"
              >
                <Plus className="w-3.5 h-3.5" /> Novo
              </button>
            </div>
            <div className="space-y-2 overflow-y-auto max-h-80">
              {upcomingEvents.map((e) => (
                <div
                  key={e.id}
                  className={`flex gap-3 p-3 rounded-lg transition-colors cursor-pointer group ${resolvedSelected?.id === e.id ? "bg-accent ring-1 ring-primary" : "bg-accent hover:bg-border/50"}`}
                  onClick={() => setSelectedEvent(e)}
                >
                  <div className="flex flex-col items-center justify-center bg-primary text-primary-foreground rounded-lg px-2.5 py-1.5 min-w-[48px]">
                    <span className="text-[10px] opacity-80">
                      {e.date.split("-")[1]}/
                      {e.date.split("-")[0].slice(2)}
                    </span>
                    <span className="text-lg font-bold leading-none">
                      {e.date.split("-")[2]}
                    </span>
                  </div>
                  <div className="flex-1 min-w-0">
                    <p className="text-sm font-medium truncate">
                      {e.title}
                    </p>
                    <p className="text-xs text-muted-foreground">
                      {e.time} · {e.location}
                    </p>
                    <div className="flex items-center gap-2 mt-1">
                      <span
                        className={`text-[10px] px-1.5 py-0.5 rounded ${typeConfig[e.type].bg}`}
                      >
                        {typeConfig[e.type].label}
                      </span>
                      <span className="text-[10px] text-muted-foreground">
                        {e.confirmed}/{e.capacity} vagas
                      </span>
                    </div>
                  </div>
                  <div
                    className="flex gap-1 opacity-0 group-hover:opacity-100 transition-opacity"
                    onClick={(ev) => ev.stopPropagation()}
                  >
                    <button
                      onClick={() => openEdit(e)}
                      className="p-1 rounded hover:bg-card text-muted-foreground hover:text-foreground"
                    >
                      <Pencil className="w-3 h-3" />
                    </button>
                    <button
                      onClick={() => setDeleteId(e.id)}
                      className="p-1 rounded hover:bg-red-50 dark:hover:bg-red-950 text-muted-foreground hover:text-red-600"
                    >
                      <Trash2 className="w-3 h-3" />
                    </button>
                  </div>
                </div>
              ))}
              {upcomingEvents.length === 0 && (
                <p className="text-sm text-muted-foreground text-center py-8">
                  Nenhum evento futuro cadastrado.
                </p>
              )}
            </div>
          </div>
        </div>
      </div>

      {/* Form modal */}
      {formOpen && (
        <div className="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-4 bg-black/50">
          <div className="bg-card border border-border rounded-2xl w-full max-w-md shadow-2xl max-h-[90vh] overflow-y-auto">
            <div className="flex items-center justify-between px-5 py-4 border-b border-border">
              <h2 className="font-medium">
                {editingId
                  ? "Editar Evento"
                  : "Novo Evento / Mutirão"}
              </h2>
              <button onClick={() => setFormOpen(false)}>
                <X className="w-5 h-5 text-muted-foreground" />
              </button>
            </div>
            <div className="p-5 space-y-4">
              <div>
                <label className="block text-sm font-medium mb-1.5">
                  Nome do evento *
                </label>
                <input
                  value={form.title}
                  onChange={(e) =>
                    setForm((f) => ({
                      ...f,
                      title: e.target.value,
                    }))
                  }
                  placeholder="Nome do evento"
                  className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                />
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Data *
                  </label>
                  <input
                    type="date"
                    value={form.date}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        date: e.target.value,
                      }))
                    }
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Horário
                  </label>
                  <input
                    type="time"
                    value={form.time}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        time: e.target.value,
                      }))
                    }
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Local
                  </label>
                  <input
                    value={form.location}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        location: e.target.value,
                      }))
                    }
                    placeholder="Ex: Canteiros 1-4"
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
                <div>
                  <label className="block text-sm font-medium mb-1.5">
                    Vagas
                  </label>
                  <input
                    type="number"
                    min={1}
                    value={form.capacity}
                    onChange={(e) =>
                      setForm((f) => ({
                        ...f,
                        capacity: parseInt(e.target.value) || 1,
                      }))
                    }
                    className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                  />
                </div>
              </div>
              <div>
                <label className="block text-sm font-medium mb-1.5">
                  Tipo
                </label>
                <select
                  value={form.type}
                  onChange={(e) =>
                    setForm((f) => ({
                      ...f,
                      type: e.target.value as EventType,
                    }))
                  }
                  className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-primary"
                >
                  {(Object.keys(typeConfig) as EventType[]).map(
                    (t) => (
                      <option key={t} value={t}>
                        {typeConfig[t].label}
                      </option>
                    ),
                  )}
                </select>
              </div>
              <div>
                <label className="block text-sm font-medium mb-1.5">
                  Descrição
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
                  placeholder="Detalhes do evento..."
                  className="w-full px-3 py-2.5 bg-background border border-border rounded-xl text-sm resize-none focus:outline-none focus:ring-2 focus:ring-primary"
                />
              </div>
            </div>
            <div className="flex gap-3 px-5 py-4 border-t border-border">
              <button
                onClick={saveForm}
                disabled={!form.title.trim() || !form.date}
                className="flex-1 py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium hover:opacity-90 disabled:opacity-50"
              >
                {editingId
                  ? "Salvar alterações"
                  : "Criar Evento"}
              </button>
              <button
                onClick={() => setFormOpen(false)}
                className="px-4 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border"
              >
                Cancelar
              </button>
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
            <h3 className="font-medium mb-2">
              Excluir evento?
            </h3>
            <p className="text-sm text-muted-foreground mb-5">
              Esta ação não pode ser desfeita.
            </p>
            <div className="flex gap-3">
              <button
                onClick={() => setDeleteId(null)}
                className="flex-1 py-2.5 bg-muted text-muted-foreground rounded-xl text-sm hover:bg-border"
              >
                Cancelar
              </button>
              <button
                onClick={() => handleDelete(deleteId)}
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
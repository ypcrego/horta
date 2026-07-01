import {
  createContext,
  useContext,
  useState,
  ReactNode,
} from "react";

// ─── Types ────────────────────────────────────────────────────────────────────

export type OccurrenceType =
  | "praga"
  | "doenca"
  | "dano"
  | "clima"
  | "manutencao"
  | "falta_agua"
  | "outro";
export type Severity = "low" | "medium" | "high";

export interface SharedOccurrence {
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

export type EventType =
  | "plantio"
  | "colheita"
  | "manutencao"
  | "educacao"
  | "reuniao"
  | "visita";

export interface SharedEvent {
  id: string;
  title: string;
  date: string; // YYYY-MM-DD
  time: string;
  location: string;
  capacity: number;
  confirmed: number;
  confirmedVolunteers: string[];
  type: EventType;
  description: string;
}

export type TaskStatus =
  | "todo"
  | "in_progress"
  | "done"
  | "blocked_progress"
  | "missing_material";
export type TaskPriority = "low" | "medium" | "high";

export interface SharedTask {
  id: string;
  title: string;
  volunteer: string;
  plot: string;
  dueDate: string;
  status: TaskStatus;
  priority: TaskPriority;
  description: string;
}

export type ReqStatus =
  | "pending"
  | "approved"
  | "denied"
  | "returned";

export interface SharedInventoryRequest {
  id: string;
  toolId: string;
  toolName: string;
  qty: number;
  reason: string;
  returnDate: string;
  requestedAt: string;
  volunteer: string;
  status: ReqStatus;
}

// ─── Context interface ────────────────────────────────────────────────────────

interface SharedDataContextType {
  occurrences: SharedOccurrence[];
  addOccurrence: (occ: Omit<SharedOccurrence, "id">) => void;
  updateOccurrence: (
    id: string,
    updates: Partial<SharedOccurrence>,
  ) => void;
  deleteOccurrence: (id: string) => void;

  events: SharedEvent[];
  addEvent: (
    event: Omit<
      SharedEvent,
      "id" | "confirmed" | "confirmedVolunteers"
    >,
  ) => void;
  updateEvent: (
    id: string,
    updates: Partial<SharedEvent>,
  ) => void;
  deleteEvent: (id: string) => void;
  toggleEventAttendance: (
    eventId: string,
    volunteerName: string,
  ) => void;

  tasks: SharedTask[];
  addTask: (task: Omit<SharedTask, "id">) => void;
  updateTask: (
    id: string,
    updates: Partial<SharedTask>,
  ) => void;
  deleteTask: (id: string) => void;

  inventoryRequests: SharedInventoryRequest[];
  addInventoryRequest: (
    req: Omit<SharedInventoryRequest, "id">,
  ) => void;
  updateInventoryRequest: (
    id: string,
    updates: Partial<SharedInventoryRequest>,
  ) => void;
  deleteInventoryRequest: (id: string) => void;
}

// ─── Seed data ────────────────────────────────────────────────────────────────

const initialOccurrences: SharedOccurrence[] = [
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
  {
    id: "o3",
    type: "doenca",
    plot: "3",
    severity: "medium",
    description:
      "Manchas amarelas nas folhas do tomateiro. Possível requeima ou alternária.",
    action: "",
    author: "Ana Lima",
    date: "09/06, 09:15",
    resolved: false,
  },
];

const initialEvents: SharedEvent[] = [
  {
    id: "e1",
    title: "Mutirão de Plantio",
    date: "2026-06-14",
    time: "09:00",
    location: "Canteiros 1-4",
    capacity: 20,
    confirmed: 12,
    confirmedVolunteers: [
      "Ana Lima",
      "Carlos Santos",
      "Maria Souza",
    ],
    type: "plantio",
    description: "Plantio coletivo de hortaliças da estação.",
  },
  {
    id: "e2",
    title: "Oficina de Compostagem",
    date: "2026-06-17",
    time: "14:00",
    location: "Área de Compostagem",
    capacity: 15,
    confirmed: 8,
    confirmedVolunteers: ["Maria Souza", "Pedro Costa"],
    type: "educacao",
    description: "Aprendendo a fazer compostagem em casa.",
  },
  {
    id: "e3",
    title: "Colheita Coletiva",
    date: "2026-06-20",
    time: "08:00",
    location: "Canteiros 3, 5 e 7",
    capacity: 25,
    confirmed: 15,
    confirmedVolunteers: ["Ana Lima", "Carlos Santos"],
    type: "colheita",
    description: "Colheita de tomates, alface e cenoura.",
  },
  {
    id: "e4",
    title: "Reunião de Planejamento",
    date: "2026-06-25",
    time: "18:00",
    location: "Sede da Horta",
    capacity: 10,
    confirmed: 6,
    confirmedVolunteers: ["Ana Lima"],
    type: "reuniao",
    description: "Planejamento das atividades de julho.",
  },
  {
    id: "e5",
    title: "Manutenção das Ferramentas",
    date: "2026-07-02",
    time: "09:00",
    location: "Depósito",
    capacity: 8,
    confirmed: 4,
    confirmedVolunteers: [],
    type: "manutencao",
    description: "Limpeza e afiação das ferramentas.",
  },
  {
    id: "e6",
    title: "Plantio de Mudas de Inverno",
    date: "2026-07-08",
    time: "08:30",
    location: "Canteiros 6 e 8",
    capacity: 18,
    confirmed: 9,
    confirmedVolunteers: ["Ana Lima", "Maria Souza"],
    type: "plantio",
    description:
      "Início do ciclo de inverno com brócolis e couve.",
  },
];

const initialTasks: SharedTask[] = [
  {
    id: "t1",
    title: "Irrigação dos canteiros 1-4",
    volunteer: "João Silva",
    plot: "Canteiro 1-4",
    dueDate: "10/06",
    status: "todo",
    priority: "high",
    description: "Verificar umidade antes de irrigar.",
  },
  {
    id: "t2",
    title: "Verificar pragas nas alfaces",
    volunteer: "João Silva",
    plot: "Canteiro 1",
    dueDate: "10/06",
    status: "in_progress",
    priority: "high",
    description: "Inspeção semanal obrigatória.",
  },
  {
    id: "t3",
    title: "Colher tomates maduros",
    volunteer: "João Silva",
    plot: "Canteiro 3",
    dueDate: "11/06",
    status: "todo",
    priority: "medium",
    description: "",
  },
  {
    id: "t4",
    title: "Aplicar adubo orgânico",
    volunteer: "Ana Lima",
    plot: "Canteiro 5",
    dueDate: "11/06",
    status: "todo",
    priority: "medium",
    description: "",
  },
  {
    id: "t5",
    title: "Poda das ervas aromáticas",
    volunteer: "Maria Souza",
    plot: "Canteiro 7",
    dueDate: "12/06",
    status: "todo",
    priority: "low",
    description: "Cortar no máximo 1/3 da planta.",
  },
  {
    id: "t6",
    title: "Transplante de mudas de alface",
    volunteer: "Pedro Costa",
    plot: "Canteiro 2",
    dueDate: "10/06",
    status: "in_progress",
    priority: "high",
    description: "",
  },
  {
    id: "t7",
    title: "Controle de pragas — pulgões",
    volunteer: "Ana Lima",
    plot: "Canteiro 6",
    dueDate: "10/06",
    status: "in_progress",
    priority: "high",
    description: "Usar calda de alho diluída.",
  },
  {
    id: "t8",
    title: "Preparar canteiro para novas mudas",
    volunteer: "João Ferreira",
    plot: "Canteiro 8",
    dueDate: "13/06",
    status: "in_progress",
    priority: "medium",
    description: "",
  },
  {
    id: "t9",
    title: "Colheita de tomates cereja",
    volunteer: "Carlos Santos",
    plot: "Canteiro 3",
    dueDate: "09/06",
    status: "done",
    priority: "medium",
    description: "",
  },
  {
    id: "t10",
    title: "Limpeza das ferramentas",
    volunteer: "João Silva",
    plot: "Depósito",
    dueDate: "08/06",
    status: "done",
    priority: "low",
    description: "",
  },
];

const initialInventoryRequests: SharedInventoryRequest[] = [
  {
    id: "ir1",
    toolId: "1",
    toolName: "Enxada grande",
    qty: 2,
    reason: "Preparo do solo no Canteiro 8",
    returnDate: "13/06/2026",
    requestedAt: "Hoje, 08:30",
    volunteer: "João Silva",
    status: "pending",
  },
  {
    id: "ir2",
    toolId: "4",
    toolName: "Mangueira 20m",
    qty: 1,
    reason: "Irrigação semanal dos canteiros 1-4",
    returnDate: "12/06/2026",
    requestedAt: "Ontem, 07:15",
    volunteer: "João Silva",
    status: "approved",
  },
  {
    id: "ir3",
    toolId: "2",
    toolName: "Regador 10L",
    qty: 2,
    reason: "Irrigação manual das mudas",
    returnDate: "09/06/2026",
    requestedAt: "08/06, 09:00",
    volunteer: "Ana Lima",
    status: "returned",
  },
];

// ─── Context + Provider ───────────────────────────────────────────────────────

const SharedDataContext =
  createContext<SharedDataContextType | null>(null);

export function SharedDataProvider({
  children,
}: {
  children: ReactNode;
}) {
  const [occurrences, setOccurrences] = useState<
    SharedOccurrence[]
  >(initialOccurrences);
  const [events, setEvents] =
    useState<SharedEvent[]>(initialEvents);
  const [tasks, setTasks] =
    useState<SharedTask[]>(initialTasks);
  const [inventoryRequests, setInventoryRequests] = useState<
    SharedInventoryRequest[]
  >(initialInventoryRequests);

  const addOccurrence = (occ: Omit<SharedOccurrence, "id">) =>
    setOccurrences((prev) => [
      { id: Date.now().toString(), ...occ },
      ...prev,
    ]);
  const updateOccurrence = (
    id: string,
    updates: Partial<SharedOccurrence>,
  ) =>
    setOccurrences((prev) =>
      prev.map((o) => (o.id === id ? { ...o, ...updates } : o)),
    );
  const deleteOccurrence = (id: string) =>
    setOccurrences((prev) => prev.filter((o) => o.id !== id));

  const addEvent = (
    ev: Omit<
      SharedEvent,
      "id" | "confirmed" | "confirmedVolunteers"
    >,
  ) =>
    setEvents((prev) => [
      ...prev,
      {
        id: Date.now().toString(),
        ...ev,
        confirmed: 0,
        confirmedVolunteers: [],
      },
    ]);
  const updateEvent = (
    id: string,
    updates: Partial<SharedEvent>,
  ) =>
    setEvents((prev) =>
      prev.map((e) => (e.id === id ? { ...e, ...updates } : e)),
    );
  const deleteEvent = (id: string) =>
    setEvents((prev) => prev.filter((e) => e.id !== id));
  const toggleEventAttendance = (
    eventId: string,
    volunteerName: string,
  ) =>
    setEvents((prev) =>
      prev.map((e) => {
        if (e.id !== eventId) return e;
        const isConfirmed =
          e.confirmedVolunteers.includes(volunteerName);
        return {
          ...e,
          confirmedVolunteers: isConfirmed
            ? e.confirmedVolunteers.filter(
                (v) => v !== volunteerName,
              )
            : [...e.confirmedVolunteers, volunteerName],
          confirmed: isConfirmed
            ? e.confirmed - 1
            : e.confirmed + 1,
        };
      }),
    );

  const addTask = (task: Omit<SharedTask, "id">) =>
    setTasks((prev) => [
      { id: Date.now().toString(), ...task },
      ...prev,
    ]);
  const updateTask = (
    id: string,
    updates: Partial<SharedTask>,
  ) =>
    setTasks((prev) =>
      prev.map((t) => (t.id === id ? { ...t, ...updates } : t)),
    );
  const deleteTask = (id: string) =>
    setTasks((prev) => prev.filter((t) => t.id !== id));

  const addInventoryRequest = (
    req: Omit<SharedInventoryRequest, "id">,
  ) =>
    setInventoryRequests((prev) => [
      { id: Date.now().toString(), ...req },
      ...prev,
    ]);
  const updateInventoryRequest = (
    id: string,
    updates: Partial<SharedInventoryRequest>,
  ) =>
    setInventoryRequests((prev) =>
      prev.map((r) => (r.id === id ? { ...r, ...updates } : r)),
    );
  const deleteInventoryRequest = (id: string) =>
    setInventoryRequests((prev) =>
      prev.filter((r) => r.id !== id),
    );

  return (
    <SharedDataContext.Provider
      value={{
        occurrences,
        addOccurrence,
        updateOccurrence,
        deleteOccurrence,
        events,
        addEvent,
        updateEvent,
        deleteEvent,
        toggleEventAttendance,
        tasks,
        addTask,
        updateTask,
        deleteTask,
        inventoryRequests,
        addInventoryRequest,
        updateInventoryRequest,
        deleteInventoryRequest,
      }}
    >
      {children}
    </SharedDataContext.Provider>
  );
}

export function useSharedData() {
  const ctx = useContext(SharedDataContext);
  if (!ctx)
    throw new Error(
      "useSharedData must be used inside SharedDataProvider",
    );
  return ctx;
}
import { useState, ReactNode } from "react";
import { motion, AnimatePresence } from "motion/react";
import {
  LayoutDashboard,
  CheckSquare,
  CalendarDays,
  Package,
  Users,
  Sprout,
  Bell,
  ArrowLeft,
  Download,
  Repeat,
  MoreHorizontal,
  X,
  UserCog,
  MessageSquare,
} from "lucide-react";
import { CoordinatorOverview } from "./CoordinatorOverview";
import { CoordinatorTasks } from "./CoordinatorTasks";
import { CoordinatorEvents } from "./CoordinatorEvents";
import { CoordinatorInventory } from "./CoordinatorInventory";
import { CoordinatorVolunteers } from "./CoordinatorVolunteers";
import { CoordinatorBotanical } from "./CoordinatorBotanical";
import { CoordinatorNotifications } from "./CoordinatorNotifications";
import { CoordinatorRecurring } from "./CoordinatorRecurring";
import { CoordinatorUsers } from "./CoordinatorUsers";
import { Forum } from "../Forum";

type Section =
  | "overview"
  | "tasks"
  | "events"
  | "recurring"
  | "inventory"
  | "volunteers"
  | "botanical"
  | "notifications"
  | "users"
  | "forum";

interface CoordinatorShellProps {
  onNavigateBack: () => void;
  ThemeToggleNode: ReactNode;
  SwitchProfileNode: ReactNode;
}

interface NavItem {
  id: Section;
  label: string;
  icon: ReactNode;
  badge?: number;
}

const allNavItems: NavItem[] = [
  {
    id: "overview",
    label: "Resumo",
    icon: <LayoutDashboard className="w-5 h-5" />,
  },
  {
    id: "tasks",
    label: "Tarefas",
    icon: <CheckSquare className="w-5 h-5" />,
    badge: 3,
  },
  {
    id: "events",
    label: "Eventos",
    icon: <CalendarDays className="w-5 h-5" />,
  },
  {
    id: "forum",
    label: "Chat",
    icon: <MessageSquare className="w-5 h-5" />,
  },
  {
    id: "inventory",
    label: "Inventário",
    icon: <Package className="w-5 h-5" />,
    badge: 2,
  },
  {
    id: "recurring",
    label: "Recorrentes",
    icon: <Repeat className="w-5 h-5" />,
  },
  {
    id: "volunteers",
    label: "Voluntários",
    icon: <Users className="w-5 h-5" />,
  },
  {
    id: "botanical",
    label: "Botânico",
    icon: <Sprout className="w-5 h-5" />,
  },
  {
    id: "notifications",
    label: "Alertas",
    icon: <Bell className="w-5 h-5" />,
    badge: 5,
  },
  {
    id: "users",
    label: "Usuários",
    icon: <UserCog className="w-5 h-5" />,
  },
];

// First 4 appear in mobile bottom nav; rest go into "Mais"
const primaryNav = allNavItems.slice(0, 4);
const secondaryNav = allNavItems.slice(4);

const sectionTitles: Record<
  Section,
  { title: string; subtitle: string }
> = {
  overview: {
    title: "Painel Gerencial",
    subtitle: "Resumo e indicadores da horta",
  },
  tasks: {
    title: "Tarefas da Equipe",
    subtitle: "Acompanhe as atividades em andamento",
  },
  events: {
    title: "Eventos & Mutirões",
    subtitle: "Calendário e gestão de eventos",
  },
  forum: {
    title: "Fórum da Comunidade",
    subtitle: "Chat e comunicação com voluntários",
  },
  recurring: {
    title: "Atividades Recorrentes",
    subtitle: "Irrigação, limpeza, adubação e mais",
  },
  inventory: {
    title: "Inventário",
    subtitle: "Controle de equipamentos e recursos",
  },
  volunteers: {
    title: "Voluntários",
    subtitle: "Histórico e participação da equipe",
  },
  botanical: {
    title: "Fluxo Botânico",
    subtitle: "Ciclo de vida dos canteiros",
  },
  notifications: {
    title: "Notificações",
    subtitle: "Alertas e pendências",
  },
  users: {
    title: "Gerenciar Usuários",
    subtitle: "Criar contas e definir papéis de acesso",
  },
};

export function CoordinatorShell({
  onNavigateBack,
  ThemeToggleNode,
  SwitchProfileNode,
}: CoordinatorShellProps) {
  const [activeSection, setActiveSection] =
    useState<Section>("overview");
  const [showMore, setShowMore] = useState(false);

  const current = sectionTitles[activeSection];
  const isSecondary = secondaryNav.some(
    (i) => i.id === activeSection,
  );
  const totalBadge = secondaryNav.reduce(
    (s, i) => s + (i.badge ?? 0),
    0,
  );

  const navigateTo = (section: Section) => {
    setActiveSection(section);
    setShowMore(false);
  };

  const renderSection = () => {
    switch (activeSection) {
      case "overview":
        return <CoordinatorOverview />;
      case "tasks":
        return <CoordinatorTasks />;
      case "events":
        return <CoordinatorEvents />;
      case "forum":
        return <Forum onNavigateBack={() => {}} isEmbedded />;
      case "recurring":
        return <CoordinatorRecurring />;
      case "inventory":
        return <CoordinatorInventory />;
      case "volunteers":
        return <CoordinatorVolunteers />;
      case "botanical":
        return <CoordinatorBotanical />;
      case "notifications":
        return <CoordinatorNotifications />;
      case "users":
        return <CoordinatorUsers />;
    }
  };

  return (
    <div className="min-h-screen bg-background flex flex-col">
      {/* Top Header */}
      <header className="bg-primary text-primary-foreground px-4 py-3 shadow-sm flex-shrink-0">
        <div className="max-w-7xl mx-auto flex items-center justify-between">
          <div className="flex items-center gap-3">
            <button
              onClick={onNavigateBack}
              className="p-2 hover:bg-white/10 rounded-lg transition-colors"
              aria-label="Voltar"
            >
              <ArrowLeft className="w-5 h-5" />
            </button>
            <div>
              <h1 className="text-lg font-medium leading-tight">
                {current.title}
              </h1>
              <p className="text-xs opacity-80 leading-tight">
                {current.subtitle}
              </p>
            </div>
          </div>
          <div className="flex items-center gap-4">
            <div className="hidden md:flex items-center gap-2">
              {ThemeToggleNode}
              {SwitchProfileNode}
            </div>
            <button className="hidden md:flex items-center gap-2 bg-white/10 hover:bg-white/20 px-3 py-2 rounded-lg transition-colors text-sm">
              <Download className="w-4 h-4" />
              Exportar
            </button>
          </div>
        </div>
      </header>

      <div className="flex flex-1 overflow-hidden">
        {/* Sidebar — desktop only */}
        <nav className="hidden md:flex flex-col w-56 bg-card border-r border-border flex-shrink-0 py-4 overflow-y-auto">
          <div className="px-4 mb-4">
            <p className="text-xs text-muted-foreground uppercase tracking-wider">
              Menu do Coordenador
            </p>
          </div>
          {allNavItems.map((item) => (
            <button
              key={item.id}
              onClick={() => setActiveSection(item.id)}
              className={`flex items-center gap-3 px-4 py-3 mx-2 rounded-lg transition-all text-left ${
                activeSection === item.id
                  ? "bg-primary text-primary-foreground"
                  : "text-muted-foreground hover:bg-accent hover:text-foreground"
              }`}
            >
              {item.icon}
              <span className="text-sm font-medium flex-1">
                {item.label}
              </span>
              {item.badge && (
                <span
                  className={`text-xs px-1.5 py-0.5 rounded-full font-medium ${
                    activeSection === item.id
                      ? "bg-white/20 text-white"
                      : "bg-red-100 text-red-600 dark:bg-red-950 dark:text-red-300"
                  }`}
                >
                  {item.badge}
                </span>
              )}
            </button>
          ))}
        </nav>

        {/* Main content */}
        <main className="flex-1 overflow-y-auto pb-20 md:pb-0">
          <AnimatePresence mode="wait">
            <motion.div
              key={activeSection}
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -8 }}
              transition={{ duration: 0.18 }}
              className="h-full"
            >
              {renderSection()}
            </motion.div>
          </AnimatePresence>
        </main>
      </div>

      {/* "Mais" drawer overlay — mobile */}
      <AnimatePresence>
        {showMore && (
          <motion.div
            key="overlay"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="md:hidden fixed inset-0 bg-black/40 z-40"
            onClick={() => setShowMore(false)}
          />
        )}
        {showMore && (
          <motion.div
            key="mais-menu"
            initial={{ y: "100%" }}
            animate={{ y: 0 }}
            exit={{ y: "100%" }}
            transition={{
              type: "spring",
              damping: 28,
              stiffness: 300,
            }}
            className="md:hidden fixed bottom-16 left-0 right-0 bg-card border-t border-border rounded-t-2xl z-50 p-4 shadow-2xl"
          >
            <div className="flex items-center justify-between mb-4">
              <h3 className="font-medium">Mais opções</h3>
              <div className="flex items-center gap-2">
                <div className="md:hidden flex items-center gap-2 mr-2">
                  {ThemeToggleNode}
                  {SwitchProfileNode}
                </div>
                <button onClick={() => setShowMore(false)}>
                  <X className="w-5 h-5 text-muted-foreground" />
                </button>
              </div>
            </div>
            <div className="grid grid-cols-2 gap-2">
              {secondaryNav.map((item) => (
                <button
                  key={item.id}
                  onClick={() => navigateTo(item.id)}
                  className={`flex items-center gap-3 p-4 rounded-xl transition-colors border ${
                    activeSection === item.id
                      ? "bg-primary text-primary-foreground border-primary"
                      : "bg-muted text-foreground hover:bg-accent border-transparent"
                  }`}
                >
                  {item.icon}
                  <span className="text-sm font-medium">
                    {item.label}
                  </span>
                  {item.badge && (
                    <span className="ml-auto text-xs bg-red-500 text-white px-1.5 py-0.5 rounded-full font-medium">
                      {item.badge}
                    </span>
                  )}
                </button>
              ))}
            </div>
          </motion.div>
        )}
      </AnimatePresence>

      {/* Bottom nav — mobile only (4 primary + Mais) */}
      <nav className="md:hidden fixed bottom-0 left-0 right-0 bg-card border-t border-border z-30">
        <div className="flex justify-around py-2">
          {primaryNav.map((item) => (
            <button
              key={item.id}
              onClick={() => navigateTo(item.id)}
              className={`relative flex flex-col items-center gap-0.5 px-3 py-1.5 rounded-lg transition-colors ${
                activeSection === item.id && !showMore
                  ? "text-primary"
                  : "text-muted-foreground"
              }`}
            >
              {item.icon}
              <span className="text-[10px] leading-tight">
                {item.label}
              </span>
              {item.badge && (
                <span className="absolute -top-0.5 right-0.5 w-4 h-4 bg-red-500 text-white text-[9px] rounded-full flex items-center justify-center font-medium">
                  {item.badge}
                </span>
              )}
            </button>
          ))}
          {/* Mais button */}
          <button
            onClick={() => setShowMore((v) => !v)}
            className={`relative flex flex-col items-center gap-0.5 px-3 py-1.5 rounded-lg transition-colors ${
              showMore || isSecondary
                ? "text-primary"
                : "text-muted-foreground"
            }`}
          >
            <MoreHorizontal className="w-5 h-5" />
            <span className="text-[10px] leading-tight">
              Mais
            </span>
            {totalBadge > 0 && (
              <span className="absolute -top-0.5 right-0.5 w-4 h-4 bg-red-500 text-white text-[9px] rounded-full flex items-center justify-center font-medium">
                {totalBadge}
              </span>
            )}
          </button>
        </div>
      </nav>
    </div>
  );
}
import { useState, ReactNode } from "react";
import { motion, AnimatePresence } from "motion/react";
import {
  Sprout,
  ListTodo,
  MessageSquare,
  Calendar,
  User,
  MoreHorizontal,
  MapPin,
  Package,
  BookOpen,
} from "lucide-react";
import { Dashboard } from "./Dashboard";
import { TaskManagement } from "./TaskManagement";
import { GardenMap } from "./GardenMap";
import { Inventory } from "./Inventory";
import { DiaryForm } from "./DiaryForm";
import { Forum } from "./Forum";
import { VolunteerCalendar } from "./VolunteerCalendar";
import { VolunteerProfile } from "./VolunteerProfile";

type View =
  | "dashboard"
  | "tasks"
  | "map"
  | "inventory"
  | "diary"
  | "forum"
  | "calendar"
  | "profile";

interface VolunteerShellProps {
  onLogout: () => void;
  ThemeToggleNode: ReactNode;
  SwitchProfileNode: ReactNode;
}

export function VolunteerShell({
  onLogout,
  ThemeToggleNode,
  SwitchProfileNode,
}: VolunteerShellProps) {
  const [currentView, setCurrentView] =
    useState<View>("dashboard");
  const [showMore, setShowMore] = useState(false);

  const pageVariants = {
    initial: { opacity: 0, x: 20 },
    animate: { opacity: 1, x: 0 },
    exit: { opacity: 0, x: -20 },
  };
  const pageTransition = {
    type: "tween",
    ease: "easeInOut",
    duration: 0.25,
  };

  const renderView = () => {
    switch (currentView) {
      case "dashboard":
        return (
          <Dashboard
            onNavigateToTasks={() => setCurrentView("tasks")}
            onNavigateToMap={() => setCurrentView("map")}
            onNavigateToInventory={() =>
              setCurrentView("inventory")
            }
            onNavigateToDiary={() => setCurrentView("diary")}
            onNavigateToForum={() => setCurrentView("forum")}
            onNavigateToCalendar={() =>
              setCurrentView("calendar")
            }
            onNavigateToProfile={() =>
              setCurrentView("profile")
            }
            ThemeToggleNode={ThemeToggleNode}
            SwitchProfileNode={SwitchProfileNode}
          />
        );
      case "tasks":
        return (
          <TaskManagement
            onNavigateBack={() => setCurrentView("dashboard")}
          />
        );
      case "map":
        return (
          <GardenMap
            onNavigateBack={() => setCurrentView("dashboard")}
          />
        );
      case "inventory":
        return (
          <Inventory
            onNavigateBack={() => setCurrentView("dashboard")}
          />
        );
      case "diary":
        return (
          <DiaryForm
            onNavigateBack={() => setCurrentView("dashboard")}
          />
        );
      case "forum":
        return (
          <Forum
            onNavigateBack={() => setCurrentView("dashboard")}
            isEmbedded={false}
          />
        );
      case "calendar":
        return (
          <VolunteerCalendar
            onNavigateBack={() => setCurrentView("dashboard")}
          />
        );
      case "profile":
        return (
          <VolunteerProfile
            onNavigateBack={() => setCurrentView("dashboard")}
          />
        );
    }
  };

  return (
    <div className="size-full flex flex-col relative bg-background">
      <div className="flex-1 overflow-auto pb-16 relative">
        <AnimatePresence mode="popLayout">
          <motion.div
            key={currentView}
            initial="initial"
            animate="animate"
            exit="exit"
            variants={pageVariants}
            transition={pageTransition}
            className="min-h-full w-full"
          >
            {renderView()}
          </motion.div>
        </AnimatePresence>
      </div>

      {/* Mais Menu */}
      <AnimatePresence>
        {showMore && (
          <motion.div
            key="overlay"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="fixed inset-0 bg-black/50 z-40"
            onClick={() => setShowMore(false)}
          />
        )}
        {showMore && (
          <motion.div
            key="mais-menu"
            initial={{ opacity: 0, y: 100 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: 100 }}
            className="fixed bottom-[60px] left-0 right-0 bg-card rounded-t-3xl shadow-[0_-10px_40px_rgba(0,0,0,0.1)] z-40 p-6 pb-8"
          >
            <h3 className="text-lg font-semibold mb-4 text-center">
              Mais opções
            </h3>
            <div className="grid grid-cols-3 gap-3">
              {[
                {
                  icon: <MapPin className="w-6 h-6" />,
                  label: "Mapa",
                  action: () => {
                    setCurrentView("map");
                    setShowMore(false);
                  },
                  id: "map",
                },
                {
                  icon: <Package className="w-6 h-6" />,
                  label: "Inventário",
                  action: () => {
                    setCurrentView("inventory");
                    setShowMore(false);
                  },
                  id: "inventory",
                },
                {
                  icon: <BookOpen className="w-6 h-6" />,
                  label: "Diário",
                  action: () => {
                    setCurrentView("diary");
                    setShowMore(false);
                  },
                  id: "diary",
                },
              ].map(({ icon, label, action, id }) => (
                <button
                  key={label}
                  onClick={action}
                  className={`flex flex-col items-center gap-2 p-4 rounded-2xl transition-colors border ${
                    currentView === id
                      ? "bg-primary text-primary-foreground border-primary"
                      : "bg-muted text-foreground hover:bg-accent border-transparent"
                  }`}
                >
                  {icon}
                  <span className="text-xs font-medium">
                    {label}
                  </span>
                </button>
              ))}
            </div>
          </motion.div>
        )}
      </AnimatePresence>

      {/* Bottom Navigation */}
      <nav className="fixed bottom-0 left-0 right-0 bg-card border-t border-border shadow-lg z-50">
        <div className="max-w-4xl mx-auto flex justify-around items-center py-2 px-2">
          {[
            {
              icon: <Sprout className="w-6 h-6" />,
              label: "Início",
              action: () => {
                setCurrentView("dashboard");
                setShowMore(false);
              },
              id: "dashboard",
            },
            {
              icon: <ListTodo className="w-6 h-6" />,
              label: "Tarefas",
              action: () => {
                setCurrentView("tasks");
                setShowMore(false);
              },
              id: "tasks",
            },
            {
              icon: <Calendar className="w-6 h-6" />,
              label: "Agenda",
              action: () => {
                setCurrentView("calendar");
                setShowMore(false);
              },
              id: "calendar",
            },
            {
              icon: <MessageSquare className="w-6 h-6" />,
              label: "Chat",
              action: () => {
                setCurrentView("forum");
                setShowMore(false);
              },
              id: "forum",
            },
            {
              icon: <User className="w-6 h-6" />,
              label: "Perfil",
              action: () => {
                setCurrentView("profile");
                setShowMore(false);
              },
              id: "profile",
            },
          ].map(({ icon, label, action, id }) => {
            const active = currentView === id && !showMore;
            return (
              <button
                key={label}
                onClick={action}
                className={`flex flex-col items-center gap-0.5 px-3 py-1.5 rounded-xl transition-colors min-w-[52px] ${active ? "text-primary" : "text-muted-foreground hover:text-primary"}`}
              >
                {icon}
                <span
                  className={`text-[10px] leading-tight font-medium ${active ? "text-primary" : ""}`}
                >
                  {label}
                </span>
              </button>
            );
          })}
          {/* Mais button */}
          <button
            onClick={() => setShowMore((v) => !v)}
            className={`flex flex-col items-center gap-0.5 px-3 py-1.5 rounded-xl transition-colors min-w-[52px] ${
              showMore ||
              ["map", "inventory", "diary"].includes(
                currentView,
              )
                ? "text-primary"
                : "text-muted-foreground hover:text-primary"
            }`}
          >
            <MoreHorizontal className="w-6 h-6" />
            <span
              className={`text-[10px] leading-tight font-medium ${showMore || ["map", "inventory", "diary"].includes(currentView) ? "text-primary" : ""}`}
            >
              Mais
            </span>
          </button>
        </div>
      </nav>
    </div>
  );
}
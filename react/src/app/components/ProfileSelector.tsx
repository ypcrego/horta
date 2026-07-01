import { motion } from "motion/react";
import {
  Sprout,
  CheckSquare,
  Package,
  MessageCircle,
  Map,
  BookOpen,
  LayoutDashboard,
  Users,
  CalendarDays,
  Bell,
  Repeat,
  ChevronRight,
} from "lucide-react";

type Profile = "volunteer" | "coordinator";

interface ProfileSelectorProps {
  onSelect: (profile: Profile) => void;
}

const volunteerFeatures = [
  {
    icon: <LayoutDashboard className="w-4 h-4" />,
    label: "Painel de atividades do dia",
  },
  {
    icon: <CheckSquare className="w-4 h-4" />,
    label: "Minhas tarefas (Kanban)",
  },
  {
    icon: <Map className="w-4 h-4" />,
    label: "Mapa interativo dos canteiros",
  },
  {
    icon: <Package className="w-4 h-4" />,
    label: "Consulta de inventário",
  },
  {
    icon: <BookOpen className="w-4 h-4" />,
    label: "Diário agrícola",
  },
  {
    icon: <MessageCircle className="w-4 h-4" />,
    label: "Fórum da comunidade",
  },
];

const coordinatorFeatures = [
  {
    icon: <LayoutDashboard className="w-4 h-4" />,
    label: "Painel gerencial com KPIs",
  },
  {
    icon: <CheckSquare className="w-4 h-4" />,
    label: "Gestão de tarefas da equipe",
  },
  {
    icon: <CalendarDays className="w-4 h-4" />,
    label: "Calendário de eventos e mutirões",
  },
  {
    icon: <Package className="w-4 h-4" />,
    label: "Controle de inventário",
  },
  {
    icon: <Users className="w-4 h-4" />,
    label: "Histórico de voluntários",
  },
  {
    icon: <Sprout className="w-4 h-4" />,
    label: "Fluxo botânico da horta",
  },
  {
    icon: <Repeat className="w-4 h-4" />,
    label: "Atividades recorrentes",
  },
  {
    icon: <Bell className="w-4 h-4" />,
    label: "Central de notificações",
  },
];

export function ProfileSelector({
  onSelect,
}: ProfileSelectorProps) {
  return (
    <div className="min-h-screen bg-background flex flex-col items-center justify-center p-4">
      <motion.div
        initial={{ opacity: 0, y: 24 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.4, ease: "easeOut" }}
        className="w-full max-w-3xl"
      >
        {/* Logo / Header */}
        <div className="text-center mb-10">
          <div className="inline-flex items-center justify-center w-16 h-16 bg-primary rounded-2xl mb-4 shadow-lg">
            <Sprout className="w-8 h-8 text-primary-foreground" />
          </div>
          <h1 className="text-2xl font-semibold text-foreground">
            Horta Comunitária
          </h1>
          <p className="text-muted-foreground mt-2">
            Selecione seu perfil de acesso para continuar
          </p>
        </div>

        {/* Profile cards */}
        <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
          {/* Voluntário */}
          <motion.button
            whileHover={{
              y: -4,
              boxShadow: "0 12px 32px rgba(0,0,0,0.12)",
            }}
            whileTap={{ scale: 0.98 }}
            onClick={() => onSelect("volunteer")}
            className="bg-card border-2 border-border hover:border-primary rounded-2xl p-6 text-left transition-colors group flex flex-col"
          >
            <div className="flex items-center justify-between mb-5">
              <div className="w-12 h-12 bg-green-100 dark:bg-green-950 rounded-xl flex items-center justify-center">
                <span className="text-2xl">🌱</span>
              </div>
              <ChevronRight className="w-5 h-5 text-muted-foreground group-hover:text-primary transition-colors" />
            </div>
            <h2 className="text-lg font-semibold mb-1">
              Voluntário
            </h2>
            <p className="text-sm text-muted-foreground mb-5">
              Visão operacional: tarefas do dia, mapa dos
              canteiros e comunicação com a equipe.
            </p>
            <ul className="space-y-2">
              {volunteerFeatures.map((f, i) => (
                <li
                  key={i}
                  className="flex items-center gap-2.5 text-sm text-muted-foreground"
                >
                  <span className="text-primary">{f.icon}</span>
                  {f.label}
                </li>
              ))}
            </ul>
            <div className="mt-auto pt-6 w-full">
              <div className="w-full py-2.5 bg-primary text-primary-foreground rounded-xl text-sm font-medium text-center group-hover:opacity-90 transition-opacity">
                Entrar como Voluntário
              </div>
            </div>
          </motion.button>

          {/* Coordenador */}
          <motion.button
            whileHover={{
              y: -4,
              boxShadow: "0 12px 32px rgba(0,0,0,0.12)",
            }}
            whileTap={{ scale: 0.98 }}
            onClick={() => onSelect("coordinator")}
            className="bg-card border-2 border-border hover:border-[#8b7355] rounded-2xl p-6 text-left transition-colors group flex flex-col"
          >
            <div className="flex items-center justify-between mb-5">
              <div className="w-12 h-12 bg-amber-100 dark:bg-amber-950 rounded-xl flex items-center justify-center">
                <span className="text-2xl">📋</span>
              </div>
              <ChevronRight className="w-5 h-5 text-muted-foreground group-hover:text-[#8b7355] transition-colors" />
            </div>
            <h2 className="text-lg font-semibold mb-1">
              Coordenador
            </h2>
            <p className="text-sm text-muted-foreground mb-5">
              Visão gerencial: dashboards, gestão de equipe,
              inventário, eventos e muito mais.
            </p>
            <ul className="space-y-2">
              {coordinatorFeatures.map((f, i) => (
                <li
                  key={i}
                  className="flex items-center gap-2.5 text-sm text-muted-foreground"
                >
                  <span className="text-[#8b7355]">
                    {f.icon}
                  </span>
                  {f.label}
                </li>
              ))}
            </ul>
            <div className="mt-auto pt-6 w-full">
              <div className="w-full py-2.5 bg-[#8b7355] text-white rounded-xl text-sm font-medium text-center group-hover:opacity-90 transition-opacity">
                Entrar como Coordenador
              </div>
            </div>
          </motion.button>
        </div>

        <p className="text-center text-xs text-muted-foreground mt-8">
          Você pode alternar entre os perfis a qualquer momento
          pela barra de navegação.
        </p>
      </motion.div>
    </div>
  );
}
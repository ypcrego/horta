import { CoordinatorShell } from './coordinator/CoordinatorShell';

interface ManagerDashboardProps {
  onNavigateBack: () => void;
}

export function ManagerDashboard({ onNavigateBack }: ManagerDashboardProps) {
  return <CoordinatorShell onNavigateBack={onNavigateBack} />;
}

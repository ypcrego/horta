import { useState } from 'react';
import { VolunteerShell } from './components/VolunteerShell';
import { CoordinatorShell } from './components/coordinator/CoordinatorShell';
import { ProfileSelector } from './components/ProfileSelector';
import { LoginScreen } from './components/LoginScreen';
import { ThemeProvider } from './components/ThemeProvider';
import { SharedDataProvider } from './store/SharedDataContext';
import { Moon, Sun, ArrowLeftRight } from 'lucide-react';
import { useTheme } from 'next-themes';
import { motion, AnimatePresence } from 'motion/react';

type AppStage = 'login' | 'profile' | 'app';
type Profile = 'volunteer' | 'coordinator';

function AppContent() {
  const [stage, setStage] = useState<AppStage>('login');
  const [profile, setProfile] = useState<Profile | null>(null);
  const { theme, setTheme } = useTheme();

  const pageVariants = { initial: { opacity: 0, x: 20 }, animate: { opacity: 1, x: 0 }, exit: { opacity: 0, x: -20 } };
  const pageTransition = { type: 'tween', ease: 'easeInOut', duration: 0.25 };

  const handleLogin = (_email: string, role: Profile) => {
    setProfile(role);
    setStage('app');
  };

  const handleSelectProfile = (p: Profile) => {
    setProfile(p);
    setStage('app');
  };

  const handleSwitchProfile = () => { setStage('profile'); };
  const handleLogout = () => { setProfile(null); setStage('login'); };

  const ThemeToggle = () => (
    <button onClick={() => setTheme(theme === 'dark' ? 'light' : 'dark')}
      className="p-3 bg-card border border-border rounded-full shadow-lg hover:shadow-xl transition-all hover:scale-110 active:scale-95" title="Alternar tema">
      {theme === 'dark' ? <Sun className="w-5 h-5" /> : <Moon className="w-5 h-5" />}
    </button>
  );

  if (stage === 'login') {
    return (
      <div className="size-full">
        <div className="fixed top-4 right-4 z-50"><ThemeToggle /></div>
        <LoginScreen onLogin={handleLogin} />
      </div>
    );
  }

  if (stage === 'profile') {
    return (
      <div className="size-full">
        <div className="fixed top-4 right-4 z-50 flex gap-2">
          <ThemeToggle />
          <button onClick={handleLogout}
            className="px-3 py-2 bg-card border border-border rounded-full shadow-lg text-sm font-medium hover:shadow-xl transition-all text-muted-foreground hover:text-foreground">
            Sair
          </button>
        </div>
        <ProfileSelector onSelect={handleSelectProfile} />
      </div>
    );
  }

  const ThemeToggleNode = (
    <button onClick={() => setTheme(theme === 'dark' ? 'light' : 'dark')} className="p-2 bg-card border border-border rounded-full shadow-sm text-foreground hover:bg-accent transition-all">
      {theme === 'dark' ? <Moon className="w-5 h-5" /> : <Sun className="w-5 h-5" />}
    </button>
  );

  const SwitchProfileNode = (
    <button onClick={handleSwitchProfile}
      className="flex items-center gap-2 px-3 py-2 bg-secondary text-secondary-foreground rounded-full shadow-sm hover:shadow-md transition-all active:scale-95 text-sm font-medium">
      <ArrowLeftRight className="w-4 h-4" />
      <span className="hidden sm:inline">{profile === 'volunteer' ? 'Voluntário' : 'Coordenador'}</span>
    </button>
  );

  return (
    <div className="size-full relative">
      <AnimatePresence mode="wait">
        {profile === 'volunteer' && (
          <motion.div key="volunteer" initial="initial" animate="animate" exit="exit" variants={pageVariants} transition={pageTransition} className="size-full">
            <VolunteerShell
              onLogout={handleLogout}
              ThemeToggleNode={ThemeToggleNode}
              SwitchProfileNode={SwitchProfileNode}
            />
          </motion.div>
        )}
        {profile === 'coordinator' && (
          <motion.div key="coordinator" initial="initial" animate="animate" exit="exit" variants={pageVariants} transition={pageTransition} className="size-full">
            <CoordinatorShell
              onNavigateBack={handleLogout}
              ThemeToggleNode={ThemeToggleNode}
              SwitchProfileNode={SwitchProfileNode}
            />
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}

export default function App() {
  return (
    <ThemeProvider>
      <SharedDataProvider>
        <AppContent />
      </SharedDataProvider>
    </ThemeProvider>
  );
}

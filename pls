
import React, { useState } from 'react';
import PlantCell from './components/PlantCell';
import Beaker from './components/Beaker';
import { SimulationStatus, SimulationState } from './types';

const App: React.FC = () => {
  const [state, setState] = useState<SimulationState>({
    status: SimulationStatus.IDLE,
    explanation: '',
    isExplaining: false
  });

  const startSimulation = () => {
    setState(prev => ({ ...prev, status: SimulationStatus.PLASMOLYZING }));
    // The visual transition takes 12 seconds
    setTimeout(() => {
        setState(prev => ({ ...prev, status: SimulationStatus.PLASMOLYZED }));
    }, 12000);
  };

  const resetSimulation = () => {
    setState({
      status: SimulationStatus.IDLE,
      explanation: '',
      isExplaining: false
    });
  };

  return (
    <div className="min-h-screen w-full flex flex-col items-center justify-center">
      
      {/* Laboratory Workbench */}
      <div className="flex flex-col items-center">
        <Beaker status={state.status}>
          <PlantCell status={state.status} />
        </Beaker>

        {/* Minimalist Controls - Lego Style Buttons */}
        <div className="mt-12 flex gap-8">
          {state.status === SimulationStatus.IDLE ? (
            <button 
              onClick={startSimulation}
              className="bg-emerald-600 hover:bg-emerald-700 text-white px-14 py-5 rounded-2xl font-bold text-2xl shadow-[0_10px_0_rgb(5,150,105)] active:shadow-none active:translate-y-[10px] transition-all"
            >
              הכנס לתמיסה
            </button>
          ) : (
            <button 
              onClick={resetSimulation}
              className="bg-rose-500 hover:bg-rose-600 text-white px-14 py-5 rounded-2xl font-bold text-2xl shadow-[0_10px_0_rgb(225,29,72)] active:shadow-none active:translate-y-[10px] transition-all"
            >
              התחל מחדש
            </button>
          )}
        </div>
      </div>
    </div>
  );
};

export default App;

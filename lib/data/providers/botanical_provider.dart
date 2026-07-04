import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/plot_cycle.dart';

final botanicalProvider = NotifierProvider<BotanicalNotifier, List<PlotCycle>>(
  () {
    return BotanicalNotifier();
  },
);

class BotanicalNotifier extends Notifier<List<PlotCycle>> {
  @override
  List<PlotCycle> build() {
    return [
      const PlotCycle(
        id: '1',
        gardenId: 'default',
        plot: 'Canteiro 1',
        plant: 'Alface crespa',
        stage: PlotStage.colheita,
        plantedDate: '15/04/2026',
        estimatedHarvest: '15/06/2026',
        progress: 90,
        volunteer: 'Ana Lima',
        notes: 'Pronta para colheita nos próximos dias.',
      ),
      const PlotCycle(
        id: '2',
        gardenId: 'default',
        plot: 'Canteiro 2',
        plant: 'Tomate cereja',
        stage: PlotStage.crescimento,
        plantedDate: '01/05/2026',
        estimatedHarvest: '01/08/2026',
        progress: 55,
        volunteer: 'Carlos Santos',
        notes: 'Flores surgindo. Irrigar com frequência.',
      ),
      const PlotCycle(
        id: '3',
        gardenId: 'default',
        plot: 'Canteiro 3',
        plant: 'Cenoura Nantes',
        stage: PlotStage.plantio,
        plantedDate: '05/06/2026',
        estimatedHarvest: '05/09/2026',
        progress: 10,
        volunteer: 'Pedro Costa',
        notes: 'Semeado recentemente. Acompanhar germinação.',
      ),
      const PlotCycle(
        id: '4',
        gardenId: 'default',
        plot: 'Canteiro 4',
        plant: 'Coentro',
        stage: PlotStage.colheita,
        plantedDate: '10/04/2026',
        estimatedHarvest: '10/06/2026',
        progress: 95,
        volunteer: 'Ana Lima',
        notes: 'Colheita urgente antes do florescimento.',
      ),
      const PlotCycle(
        id: '5',
        gardenId: 'default',
        plot: 'Canteiro 5',
        plant: 'Brócolis',
        stage: PlotStage.crescimento,
        plantedDate: '20/04/2026',
        estimatedHarvest: '20/07/2026',
        progress: 60,
        volunteer: 'Maria Souza',
        notes: 'Desenvolvimento saudável. Monitorar pragas.',
      ),
      const PlotCycle(
        id: '6',
        gardenId: 'default',
        plot: 'Canteiro 6',
        plant: 'Rúcula',
        stage: PlotStage.preparo,
        plantedDate: '—',
        estimatedHarvest: '20/07/2026',
        progress: 5,
        volunteer: 'João Ferreira',
        notes: 'Solo em processo de calagem e adubação.',
      ),
      const PlotCycle(
        id: '7',
        gardenId: 'default',
        plot: 'Canteiro 7',
        plant: 'Couve manteiga',
        stage: PlotStage.crescimento,
        plantedDate: '01/04/2026',
        estimatedHarvest: 'Contínua',
        progress: 70,
        volunteer: 'Carlos Santos',
        notes: 'Colheita folha a folha. Planta perene.',
      ),
      const PlotCycle(
        id: '8',
        gardenId: 'default',
        plot: 'Canteiro 8',
        plant: '(vazio)',
        stage: PlotStage.pousio,
        plantedDate: '—',
        estimatedHarvest: 'Jul 2026',
        progress: 0,
        volunteer: '—',
        notes: 'Aguardando novo ciclo.',
      ),
    ];
  }

  void addCycle(PlotCycle cycle) {
    state = [...state, cycle];
  }

  void updateCycle(PlotCycle updated) {
    state = [
      for (final cycle in state)
        if (cycle.id == updated.id) updated else cycle,
    ];
  }

  void deleteCycle(String id) {
    state = state.where((cycle) => cycle.id != id).toList();
  }
}

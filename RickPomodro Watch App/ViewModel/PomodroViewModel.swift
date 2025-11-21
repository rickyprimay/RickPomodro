//
//  PomodroViewModel.swift
//  RickPomodro
//
//  Created by Ricky Primayuda Putra on 22/11/25.
//

import Foundation
import Combine

class PomodoroViewModel: ObservableObject {
    @Published var stats: PomodoroStats
    @Published var manager: PomodoroManager
    @Published var config: PomodoroConfig

    private var cancellables = Set<AnyCancellable>()

    init() {
        let loadedStats = StatsStorage.shared.load()
        let loadedConfig = ConfigStorage.shared.load()
        
        self.stats = loadedStats
        self.config = loadedConfig
        self.manager = PomodoroManager(config: loadedConfig)

        manager.$phase
            .sink { [weak self] phase in
                if phase == .breakTime {
                    self?.incrementStats()
                }
            }
            .store(in: &cancellables)
    }


    func updateConfig(focus: Int, breakTime: Int) {
        config.focusMinutes = focus
        config.breakMinutes = breakTime
        ConfigStorage.shared.save(config)

        manager.updateConfig(config)
    }

    private func incrementStats() {
        stats.todaySessions += 1
        stats.weekSessions += 1
        StatsStorage.shared.save(stats)
    }
}

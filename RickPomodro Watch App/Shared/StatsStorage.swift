//
//  StatsStorage.swift
//  RickPomodro
//
//  Created by Ricky Primayuda Putra on 22/11/25.
//

import Foundation

class StatsStorage {
    static let shared = StatsStorage()
    
    private let key = "pomodoro_stats"
    
    func load() -> PomodoroStats {
        if let data = UserDefaults.standard.data(forKey: key),
           let stats = try? JSONDecoder().decode(PomodoroStats.self, from: data) {
            return stats
        }
        return PomodoroStats(todaySessions: 0, weekSessions: 0)
    }
    
    func save(_ stats: PomodoroStats) {
        if let data = try? JSONEncoder().encode(stats) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}

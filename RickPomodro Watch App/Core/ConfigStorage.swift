//
//  ConfigStorage.swift
//  RickPomodro
//
//  Created by Ricky Primayuda Putra on 22/11/25.
//

import Foundation

class ConfigStorage {
    static let shared = ConfigStorage()
    private let key = "pomodoro_config"

    func load() -> PomodoroConfig {
        if let data = UserDefaults.standard.data(forKey: key),
           let config = try? JSONDecoder().decode(PomodoroConfig.self, from: data) {
            return config
        }
        return PomodoroConfig(focusMinutes: 25, breakMinutes: 5)
    }

    func save(_ config: PomodoroConfig) {
        if let data = try? JSONEncoder().encode(config) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}

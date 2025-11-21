//
//  PomodroManager.swift
//  RickPomodro
//
//  Created by Ricky Primayuda Putra on 22/11/25.
//

import Foundation
import Combine
import WatchKit

class PomodoroManager: ObservableObject {
    @Published var phase: PomodoroPhase = .focus
    @Published var remainingSeconds: Int
    @Published var isRunning: Bool = false

    private var timer: AnyCancellable?
    private var config: PomodoroConfig

    init(config: PomodoroConfig) {
        self.config = config
        self.remainingSeconds = config.focusMinutes * 60
    }

    func updateConfig(_ config: PomodoroConfig) {
        self.config = config
        if !isRunning {
            remainingSeconds = config.focusMinutes * 60
        }
    }

    func start() {
        isRunning = true
        startTimer()
    }

    func stop() {
        isRunning = false
        timer?.cancel()
    }

    private func startTimer() {
        timer?.cancel()

        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }

                if self.remainingSeconds > 0 {
                    self.remainingSeconds -= 1
                } else {
                    self.switchPhase()
                }
            }
    }

    private func switchPhase() {
        WKInterfaceDevice.current().play(.success)

        if phase == .focus {
            phase = .breakTime
            remainingSeconds = config.breakMinutes * 60
        } else {
            phase = .focus
            remainingSeconds = config.focusMinutes * 60
        }
    }
}

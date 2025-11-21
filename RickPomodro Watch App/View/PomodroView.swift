//
//  PomodroView.swift
//  RickPomodro
//
//  Created by Ricky Primayuda Putra on 22/11/25.
//

import SwiftUI

struct PomodoroView: View {
    @ObservedObject var vm: PomodoroViewModel
    @ObservedObject var manager: PomodoroManager

    init(vm: PomodoroViewModel) {
        self.vm = vm
        self.manager = vm.manager
    }

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .stroke(lineWidth: 10)
                    .opacity(0.2)

                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(
                        style: StrokeStyle(
                            lineWidth: 10,
                            lineCap: .round
                        )
                    )
                    .rotationEffect(.degrees(-90))
                    .animation(.linear, value: progress)

                Text(formatTime(manager.remainingSeconds))
                    .font(.title2)
                    .bold()
            }
            .frame(width: 120, height: 120)

            Text(manager.phase == .focus ? "Fokus" : "Istirahat")
                .font(.headline)

            Button(manager.isRunning ? "Stop" : "Mulai") {
                manager.isRunning ? manager.stop() : manager.start()
            }
            .padding(.vertical, 8)
        }
    }

    private func formatTime(_ seconds: Int) -> String {
        let m = seconds / 60
        let s = seconds % 60
        return String(format: "%02d:%02d", m, s)
    }

    private var progress: CGFloat {
        let total = manager.phase == .focus
            ? vm.config.focusMinutes * 60
            : vm.config.breakMinutes * 60

        guard total > 0 else { return 0 }

        return CGFloat(1 - (Double(manager.remainingSeconds) / Double(total)))
    }
}

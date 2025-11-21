//
//  SettingsView.swift
//  RickPomodro
//
//  Created by Ricky Primayuda Putra on 22/11/25.
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var vm: PomodoroViewModel

    var body: some View {
        VStack(spacing: 10) {
            Text("Durasi")
                .font(.system(size: 14, weight: .semibold))

            Stepper {
                Text("Fokus: \(vm.config.focusMinutes)m")
                    .font(.system(size: 12))
            } onIncrement: {
                changeFocus(by: +1)
            } onDecrement: {
                changeFocus(by: -1)
            }

            Stepper {
                Text("Istirahat: \(vm.config.breakMinutes)m")
                    .font(.system(size: 12))
            } onIncrement: {
                changeBreak(by: +1)
            } onDecrement: {
                changeBreak(by: -1)
            }
        }
        .padding(.horizontal, 4)
    }
}

private extension SettingsView {
    func changeFocus(by value: Int) {
        let newValue = min(max(vm.config.focusMinutes + value, 1), 60)
        vm.updateConfig(focus: newValue, breakTime: vm.config.breakMinutes)
    }

    func changeBreak(by value: Int) {
        let newValue = min(max(vm.config.breakMinutes + value, 1), 30)
        vm.updateConfig(focus: vm.config.focusMinutes, breakTime: newValue)
    }
}

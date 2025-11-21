//
//  StatsView.swift
//  RickPomodro
//
//  Created by Ricky Primayuda Putra on 22/11/25.
//

import SwiftUI

struct StatsView: View {
    @ObservedObject var vm: PomodoroViewModel
    
    var body: some View {
        VStack {
            Text("Statistik")
                .font(.headline)
            
            Text("Hari ini: \(vm.stats.todaySessions) sesi")
            Text("Minggu ini: \(vm.stats.weekSessions) sesi")
        }
    }
}

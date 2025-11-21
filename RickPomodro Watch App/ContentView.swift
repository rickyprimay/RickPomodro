//
//  ContentView.swift
//  RickPomodro Watch App
//
//  Created by Ricky Primayuda Putra on 22/11/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var vm = PomodoroViewModel()
    
    var body: some View {
        TabView {
            PomodoroView(vm: vm)
            StatsView(vm: vm)
            SettingsView(vm: vm)
        }
    }
}


#Preview {
    ContentView()
}

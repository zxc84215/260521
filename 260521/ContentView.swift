//
//  ContentView.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import SwiftUI

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            
            HomeView()
                .tabItem {
                    Label("首頁", systemImage: "house")
                }
            
            AddEventView()
                .tabItem {
                    Label("新增", systemImage: "plus.circle")
                }
            
            HistoryView()
                .tabItem {
                    Label("紀錄", systemImage: "list.bullet")
                }
            
            SettingsView()
                .tabItem {
                    Label("分析", systemImage: "chart.bar")
                }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppData())
}

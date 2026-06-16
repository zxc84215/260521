//
//  HistoryView.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import SwiftUI

struct HistoryView: View {
    
    @EnvironmentObject var data: AppData
    private var customRed: Color { Color(red: 139/255, green: 30/255, blue: 30/255) }
    
    var allEvents: [(workName: String, event: Event)] {
        
        var results: [(workName: String, event: Event)] = []
        
        for work in data.works {
            for event in work.events {
                results.append((work.name, event))
            }
        }
        
        
        return results.sorted { first, second in
            first.event.date > second.event.date
        }
    }
    var body: some View {
        
        NavigationStack {
            ZStack {
                
                Color.black
                    .ignoresSafeArea()
                
                ScrollView {
                    
                    VStack(alignment: .leading, spacing: 24) {
                        
                        // MARK: Header
                        
                        VStack(alignment: .leading, spacing: 70) {
                            
                            Text("")
                                .font(.system(size: 34, weight: .thin))
                                .foregroundColor(.white)
                            
                            Text("歷史紀錄")
                                .font(.largeTitle)
                                .bold()
                                .foregroundColor(.white)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        
                        if allEvents.isEmpty {
                            
                            VStack(spacing: 12) {
                                
                                Image(systemName: "moon.zzz.fill")
                                    .font(.system(size: 40))
                                    .foregroundColor(.white)
                                
                                Text("目前沒有任何崩潰紀錄")
                                    .foregroundColor(.white)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.top, 80)
                        }
                        
                        
                        ForEach(Array(allEvents.enumerated()), id: \.element.event.id) { _, item in
                            
                            HStack(alignment: .top, spacing: 12) {
                                // Left: timeline bar (dot + line)
                                VStack(spacing: 8) {
                                    Circle()
                                        .fill(customRed)
                                        .frame(width: 12, height: 12)

                                    Rectangle()
                                        .fill(Color.white.opacity(0.5))
                                        .frame(width: 2)
                                        .frame(maxHeight: .infinity, alignment: .top)
                                }
                                .frame(width: 20) // narrow fixed column for the timeline

                                // Right: Date above Card (VStack)
                                VStack(alignment: .leading, spacing: 8) {
                                    // Date above the card
                                    Text(
                                        item.event.date.formatted(
                                            date: .abbreviated,
                                            time: .shortened
                                        )
                                    )
                                    .font(.caption2)
                                    .foregroundColor(.white)

                                    // Card
                                    VStack(alignment: .leading, spacing: 15) {
                                        HStack {
                                            Image(systemName: "briefcase.fill")
                                                .foregroundColor(customRed)
                                            Text(item.workName)
                                                .font(.caption)
                                                .foregroundColor(.white)
                                        }

                                        Text(item.event.reason)
                                            .font(.headline)
                                            .foregroundColor(.white)

                                        HStack {
                                            Image(systemName: "flame.fill")
                                                .foregroundColor(customRed)
                                            Text("+\(item.event.stress)")
                                                .font(.subheadline)
                                                .foregroundColor(.white)
                                        }
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 14)
                                    .background(Color.white.opacity(0.12))
                                    .cornerRadius(20)
                                    .overlay(
                                        Image("handdrawnDecoration")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 64, height: 64)
                                            .offset(x: -40)
                                            .opacity(0.9)
                                            .blendMode(.plusLighter),
                                        alignment: .trailing
                                    )
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                    .padding()
                }
            }
            .background(Color.black)
            .ignoresSafeArea()
        }
    }
}

#Preview {
    HistoryView()
        .environmentObject(AppData())
}


//
//  WorkDetailView.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import SwiftUI

struct WorkDetailView: View {
    
    var work: Work
    
    var body: some View {
        
        List {
            
            Section(header: Text(work.name).foregroundColor(.white).textCase(nil)) {
                
                if work.events.isEmpty {
                    Text("尚無事件")
                        .foregroundColor(.gray)
                        .listRowBackground(Color.gray.opacity(0.3))
                } else {
                    
                    ForEach(work.events) { event in
                        
                        VStack(alignment: .leading) {
                            
                            Text(event.reason)
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Text("壓力：\(event.stress)")
                                .font(.subheadline)
                                .foregroundColor(.white)
                            
                            Text(event.date.formatted())
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 8)
                        .listRowBackground(Color.gray.opacity(0.3))
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.black)
        .background(Color.black.ignoresSafeArea())
        .navigationTitle(work.name)
        .tint(.white)
    }
}
#Preview {
    WorkDetailView(
        work: Work(
            name: "打工",
            quitPoints: 50,
            events: [
                Event(reason: "被客人罵", stress: 7, date: Date()),
                Event(reason: "加班", stress: 6, date: Date())
            ]
        )
    )
}


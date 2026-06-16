//
//  HomeView.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import SwiftUI
import SwiftUICharts

struct HomeView: View {
    
    @EnvironmentObject var data: AppData
    @State private var selectedWork: Work? = nil
    @State private var appear = false
    private var customRed: Color { Color(red: 139/255, green: 30/255, blue: 30/255) }
    
    var totalPoints: Int {
        data.works.reduce(0) { $0 + $1.quitPoints }
    }
    
    
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                
                Color.black
                    .ignoresSafeArea()
                
                ScrollView {
                    
                    VStack(spacing: 20) {
                        
                        
                        // MARK: Header
                        
                        VStack(alignment: .leading, spacing: 4) {
                            
                            VStack(alignment: .leading, spacing: 20) {
                                
                                
                                // MARK: 總崩潰值
                                
                                
                                
                                // MARK: 圖表
                                
                                
                                
                                // MARK: 工作狀態
                                
                                Text("離職進度總覽")
                                    .font(.largeTitle)
                                    .bold()
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .foregroundColor(.white)
                                
                                
                                // MARK: 工作卡片
                                
                                ForEach(data.works) { work in
                                    
                                    GeometryReader { cardGeo in
                                        let leftWidth = cardGeo.size.width * (2.0/3.0)
                                        let rightWidth = cardGeo.size.width - leftWidth

                                        HStack(spacing: 0) {
                                            // Left 2/3 content
                                            VStack(alignment: .leading, spacing: 10) {
                                                HStack {
                                                    Image(systemName: "briefcase.fill")
                                                        .foregroundColor(customRed)
                                                    Text(work.name)
                                                        .font(.headline)
                                                        .foregroundColor(.white)
                                                    Spacer()
                                                }

                                                GeometryReader { geo in
                                                    let maxWidth = min(geo.size.width, leftWidth) * (2.0/3.0)
                                                    VStack(alignment: .leading, spacing: 6) {
                                                        ProgressView(
                                                            value: Double(work.quitPoints),
                                                            total: 100
                                                        )
                                                        .tint(customRed)
                                                        .frame(maxWidth: maxWidth, alignment: .leading)
                                                        .animation(
                                                            .easeInOut(duration: 0.5),
                                                            value: work.quitPoints
                                                        )

                                                        Text("\(work.quitPoints) / 100")
                                                            .font(.caption)
                                                            .foregroundColor(.white)
                                                    }
                                                    .frame(maxWidth: .infinity, alignment: .leading)
                                                }
                                                .frame(height: 30)

                                                if let lastEvent = work.events.last {
                                                    Divider()
                                                    Text("最近事件")
                                                        .font(.caption)
                                                        .foregroundColor(.white)
                                                    Text(lastEvent.reason)
                                                        .font(.subheadline)
                                                        .foregroundColor(.white)
                                                }
                                            }
                                            .padding()
                                            .frame(width: leftWidth, alignment: .leading)

                                            // Right 1/3 image
                                            Image(work.imageName)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: rightWidth)
                                                .clipped()
                                        }
                                        .frame(width: cardGeo.size.width, height: max(120, cardGeo.size.height))
                                    }
                                    .frame(height: 140)
                                    .background(Color.white.opacity(0.12))
                                    .cornerRadius(20)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                    .scaleEffect(appear ? 1 : 0.95)
                                    .opacity(appear ? 1 : 0)
                                    .animation(
                                        .spring(
                                            response: 0.5,
                                            dampingFraction: 0.8
                                        ),
                                        value: appear
                                    )
                                    .onTapGesture {
                                        selectedWork = work
                                    }
                                }
                            }
                            .padding()
                        }
                        .onAppear {
                            appear = true
                        }
                        .sheet(item: $selectedWork) { work in
                            WorkDetailView(work: work)
                        }
                    }
                }
            }
        }
    }
    }


#Preview {
    HomeView()
        .environmentObject(AppData())
}


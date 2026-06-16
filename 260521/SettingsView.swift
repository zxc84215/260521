//
//  SettingsView.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import SwiftUI
import SwiftUICharts
import FoundationModels

struct SettingsView: View {
    
    @EnvironmentObject var data: AppData
    
    let model = SystemLanguageModel.default
    
    let session = LanguageModelSession(
        instructions: """
        你是一個職場壓力分析助手。
        請用繁體中文回答。
        請分析職場對話的語氣與壓力程度。
        回答請簡短，不要超過 60 字。
        """
    )
    
    @State private var bossMessage = ""
    @State private var aiReply: String?
    @State private var isLoading = false
    @State private var selectedIndex = 0
    @State private var showAddedAlert = false
    
    private var customRed: Color {
        Color(red: 139/255, green: 30/255, blue: 30/255)
    }
    
    var totalPoints: Int {
        data.works.reduce(0) { $0 + $1.quitPoints }
    }
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 25) {
                        
                        aiSection
                        chartSection
                    }
                    .padding()
                }
            }
            .alert("已加入事件紀錄", isPresented: $showAddedAlert) {
                Button("OK") { }
            }
        }
    }
    
    var aiSection: some View {
        VStack(spacing: 16) {
            
            Text("我今天要辭職")
                .font(.title2)
                .bold()
                .foregroundColor(.white)
            
            Text("AI 辭職分析")
                .font(.largeTitle)
                .bold()
                .foregroundColor(.white)
            
            Image("12")
                .resizable()
                .scaledToFit()
                .frame(height: 180)
                .cornerRadius(16)
            
            Text("輸入一句職場對話，AI 會分析壓力程度")
                .font(.subheadline)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Text("模型狀態：\(modelStatusText)")
                .font(.caption)
                .foregroundColor(.gray)
            
            TextField("例如：共體時艱", text: $bossMessage)
                .padding()
                .background(Color.white.opacity(0.08))
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.horizontal)
            
            Button {
                analyzeWithAI()
            } label: {
                Text(isLoading ? "分析中..." : "開始分析")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(customRed)
                    .cornerRadius(16)
            }
            .disabled(isLoading || bossMessage.isEmpty)
            .padding(.horizontal)
            
            if isLoading {
                ProgressView("AI 分析中")
                    .foregroundColor(.white)
            }
            
            if let aiReply {
                
                Text(aiReply)
                    .foregroundColor(customRed)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white)
                    .cornerRadius(12)
                    .padding(.horizontal)
                    .transition(.opacity)
                
                if !data.works.isEmpty {
                    
                    Text("加入到哪個工作？")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    HStack {
                        ForEach(0..<data.works.count, id: \.self) { i in
                            Button {
                                selectedIndex = i
                            } label: {
                                Text(data.works[i].name)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(
                                        selectedIndex == i
                                        ? customRed
                                        : Color.white.opacity(0.12)
                                    )
                                    .cornerRadius(20)
                            }
                        }
                    }
                    
                    Button {
                        addAIResultToEvent()
                    } label: {
                        Text("把 AI 分析加入事件")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white.opacity(0.12))
                            .cornerRadius(16)
                    }
                    .padding(.horizontal)
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .cornerRadius(20)
    }
    
    var chartSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            Label("壓力統計", systemImage: "chart.bar.fill")
                .font(.headline)
                .foregroundColor(.white)
            
            BarChart()
                .chartData(
                    data.works.map {
                        Double($0.quitPoints) / 100.0
                    }
                )
                .chartStyle(
                    ChartStyle(
                        backgroundColor: .white,
                        foregroundColor: ColorGradient(customRed, .red)
                    )
                )
                .frame(height: 180)
            
            HStack {
                ForEach(data.works) { work in
                    Text(work.name)
                        .font(.caption)
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                }
            }
            
            HStack(spacing: 10) {
                Text("本週總崩潰值")
                    .foregroundColor(.white)
                
                Text("\(totalPoints)")
                    .font(.system(size: 30, weight: .light))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.gray.opacity(0.08))
            .cornerRadius(20)
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
    }
    
    var modelStatusText: String {
        switch model.availability {
        case .available:
            return "可用"
        case .unavailable(.appleIntelligenceNotEnabled):
            return "Apple Intelligence 尚未開啟"
        case .unavailable(.deviceNotEligible):
            return "此裝置不支援 Apple Intelligence"
        case .unavailable(.modelNotReady):
            return "模型尚未準備好"
        case .unavailable:
            return "目前不可用"
        }
    }
    
    func analyzeWithAI() {
        
        isLoading = true
        aiReply = nil
        
        Task {
            do {
                let response = try await session.respond(
                    to: """
                    請分析這句職場對話的語氣和壓力程度：
                    \(bossMessage)
                    
                    請用三行回答：
                    崩潰程度：1 到 10
                    建議增加離職點數：1 到 10
                    AI：
                    """
                )
                
                await MainActor.run {
                    withAnimation {
                        aiReply = response.content
                        isLoading = false
                    }
                }
                
            } catch {
                await MainActor.run {
                    withAnimation {
                        aiReply = fallbackAnalysis(for: bossMessage)
                        isLoading = false
                    }
                }
            }
        }
    }
    // 本機備援分析：當 Foundation Models 暫時無法生成時使用
    
    func fallbackAnalysis(for text: String) -> String {
        if text.contains("共體時艱") {
            return """
            崩潰程度：10 / 10
            
            建議增加離職點數：10
            
            AI：
            「通常只有員工在共體時艱。」
            """
        } else if text.contains("熱情") {
            return """
            崩潰程度：8 / 10
            
            建議增加離職點數：8
            
            AI：
            「熱情不能當薪水。」
            """
        } else if text.contains("責任感") {
            return """
            崩潰程度：9 / 10
            
            建議增加離職點數：9
            
            AI：
            「責任感不是免費加班的理由。」
            """
        } else {
            return """
            崩潰程度：5 / 10
            
            建議增加離職點數：5
            
            AI：
            「目前還沒爆炸，但請持續觀察。」
            """
        }
    }
    
    func addAIResultToEvent() {
        guard let aiReply else { return }
        guard !data.works.isEmpty else { return }
        
        let stress = extractStress(from: aiReply)
        
        let event = Event(
            reason: "AI 分析：" + aiReply,
            stress: stress,
            date: Date()
        )
        
        data.works[selectedIndex].quitPoints += stress
        data.works[selectedIndex].events.append(event)
        
        showAddedAlert = true
    }
    
    func extractStress(from text: String) -> Int {
        if text.contains("10") {
            return 10
        } else if text.contains("9") {
            return 9
        } else if text.contains("8") {
            return 8
        } else if text.contains("7") {
            return 7
        } else {
            return 5
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(AppData())
}

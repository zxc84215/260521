//
//  AddEventView.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import SwiftUI
import TipKit

struct AddEventView: View {
    
    let addEventTip = AddEventTip()
    @EnvironmentObject var data: AppData

    @State private var selectedIndex = 0
    @State private var selectedReason = "奧客"
    @State private var stressLevel = 1.0
    @State private var note = ""
    @State private var newWorkName = ""
    @State private var showAlert = false

    let reasons = ["工作量過大", "同事關係", "主管壓力", "新資不清","工作無趣","通勤問題","受到委屈","其他"]
    // 手繪風格的圖示（會依索引循環使用）
    private let workIcons = [
        "scribble",
        "pencil",
        "pencil.tip",
        "highlighter",
        "paintbrush",
        "paintpalette",
        "lasso",
        "scissors"
    ]

    private var customRed: Color { Color(red: 139/255, green: 30/255, blue: 30/255) }

    var body: some View {

        NavigationStack {
            ZStack {

                Color.black
                    .ignoresSafeArea()

            ScrollView {

                VStack(alignment: .leading, spacing: 24) {

                    Text("新增壓力事件")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)
                    TipView(addEventTip)
                    // MARK: 工作選擇

                    Text("選擇工作")
                        .font(.headline)
                        .foregroundColor(.white)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(0..<data.works.count, id: \.self) { i in
                                Button {
                                    selectedIndex = i
                                } label: {
                                    VStack(spacing: 8) {
                                        let iconName = workIcons.isEmpty ? "scribble" : workIcons[i % workIcons.count]
                                        ZStack {
                                            Circle()
                                                .fill(
                                                    selectedIndex == i
                                                    ? customRed
                                                    : Color.white.opacity(0.15)
                                                )
                                                .frame(width: 64, height: 64)
                                            Image(systemName: iconName)
                                                .font(.system(size: 28, weight: .semibold))
                                                .foregroundColor(.white)
                                        }
                                        Text(data.works[i].name)
                                            .font(.subheadline)
                                            .foregroundColor(.white.opacity(0.5))
                                    }
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 10)
                                    .background(Color.clear)
                                    .cornerRadius(20)
                                }
                            }
                        }
                        .padding(.vertical, 4)
                    }

                    // MARK: 原因

                    Text("壓力來源")
                        .font(.headline)
                        .foregroundColor(.white)

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 12
                    ) {

                        ForEach(reasons, id: \.self) { reason in

                            Button {

                                selectedReason = reason

                            } label: {

                                Text(reason)
                                
                                    .frame(maxWidth: .infinity)
                                    .padding()

                                    .background(
                                        selectedReason == reason
                                        ? customRed
                                        : Color.white.opacity(0.15)
                                    )

                                    .foregroundColor(
                                        selectedReason == reason
                                        ? .white
                                        : .white
                                    )

                                    .cornerRadius(12)
                            }
                        }
                    }

                    // MARK: 崩潰程度

                    VStack(alignment: .leading, spacing: 12) {
                        HStack(alignment: .center, spacing: 12) {
                            Label(
                                "崩潰程度",
                                systemImage: "flame.fill"
                            )
                            .font(.headline)
                            .foregroundColor(.white)

                            Spacer()

                            Text("\(Int(stressLevel))/10")
                                .font(.largeTitle)
                                .bold()
                                .foregroundColor(customRed)
                        }
                        Slider(
                            value: $stressLevel,
                            in: 1...10
                        )
                        .tint(customRed)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.08))
                    .cornerRadius(16)

                    // MARK: 備註

                    ZStack(alignment: .topLeading) {
                        if note.isEmpty {
                            Text("今天發生了什麼...")
                                .foregroundColor(.white.opacity(0.5))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 12)
                        }
                        TextEditor(text: $note)
                            .scrollContentBackground(.hidden)
                            .foregroundColor(.white)
                            .padding(8)
                            .frame(minHeight: 180) // 約原本高度三倍
                            .background(Color.white.opacity(0.12))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }

                    // MARK: 記錄按鈕

                    Button {

                        let event = Event(
                            reason: selectedReason + " " + note,
                            stress: Int(stressLevel),
                            date: Date()
                        )
                        

                        data.works[selectedIndex].quitPoints += Int(stressLevel)
                        data.works[selectedIndex].events.append(event)

                        showAlert = true

                    } label: {

                        Text("記錄今天")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(customRed)
                            .cornerRadius(16)
                    }

                    Divider()
                        .padding(.vertical)

                    // MARK: 新增工作

                    VStack(alignment: .leading, spacing: 12) {
                        Text("新增工作")
                            .font(.headline)
                            .foregroundColor(.white)

                        TextField(
                            "",
                            text: $newWorkName
                        )
                        .textInputAutocapitalization(.none)
                        .disableAutocorrection(true)
                        .font(.title3)
                        .foregroundColor(.white.opacity(1))
                        .padding(.horizontal, 14)
                        .frame(height: 60) // 約原本高度三倍
                        .background(Color.white.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                        Button {
                            guard !newWorkName.isEmpty else { return }

                            let images = [
                                "work1",
                                "work2",
                                "work3",
                                "work4",
                                "work5",
                                "work6"
                            ]

                            let image = images[
                                data.works.count % images.count
                            ]

                            let newWork = Work(
                                name: newWorkName,
                                imageName: image,
                                quitPoints: 0,
                                events: []
                            )

                            data.works.append(newWork)

                            newWorkName = ""

                            selectedIndex = data.works.count - 1
                        } label: {
                            Text("新增工作")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(customRed)
                                .cornerRadius(16)
                        }
                    }
                    .padding(.top, -30)

                }
                .padding()
            }
            .navigationTitle("")
            .alert("已成功加入", isPresented: $showAlert) {

                Button("OK") {
                    
                    selectedReason = "奧客"
                    stressLevel = 5.0
                    note = ""
                }
                }
            }
        }
    }
}

#Preview {
    AddEventView()
        .environmentObject(AppData())
}


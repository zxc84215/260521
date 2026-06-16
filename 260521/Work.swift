//
//  Work.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import Foundation

struct Work: Identifiable, Codable {
    var id: UUID = UUID()
    var name: String

    // 新增
    var imageName: String = "work1"

    var quitPoints: Int = 0
    var events: [Event] = []
}

//
//  Event.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import Foundation

struct Event: Identifiable , Codable {
    var id: UUID = UUID()
    var reason: String
    var stress: Int
    var date: Date = Date()
}

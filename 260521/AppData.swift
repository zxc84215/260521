//
//  AppData.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/5/24.
//

import Foundation
import Combine

class AppData: ObservableObject {

    @Published var works: [Work] = [] {
        didSet {
            saveData()
        }
    }

    init() {
        loadData()
    }

    func saveData() {
        if let encoded = try? JSONEncoder().encode(works) {
            UserDefaults.standard.set(encoded, forKey: "works")
        }
    }

    func loadData() {
        if let data = UserDefaults.standard.data(forKey: "works"),
           let decoded = try? JSONDecoder().decode([Work].self, from: data) {
            works = decoded
        } else {
            works = [
                Work(name: "實習",
                     imageName: "work1", quitPoints: 0),
                Work(name: "家教",
                     imageName: "work2", quitPoints: 0),
                Work(name: "打工",
                     imageName: "work3", quitPoints: 0)
            ]
        }
    }
}

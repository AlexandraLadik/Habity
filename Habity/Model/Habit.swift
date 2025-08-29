//
//  Habit.swift
//  Habity
//
//  Created by Александра Ладик on 05.08.2025.
//

import Foundation
import SwiftData

@Model
class Habit {
    var name: String
    var daysAWeek: [Days]
    var goal: String?
    var habitDescription: String?
    var notification: Bool = true
    var isDone: Bool = false
    
    init(name: String, daysAWeek: [Days], goal: String?, description: String?) {
        self.name = name
        self.daysAWeek = daysAWeek
        self.goal = goal
        self.habitDescription = description
    }
   
}

extension Habit {
    @MainActor
    static var preview: ModelContainer {
        let container = try! ModelContainer(for: Habit.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        container.mainContext.insert(Habit(name: "Meditation", daysAWeek: [], goal: "10 min", description: ""))
        return container
    }
}


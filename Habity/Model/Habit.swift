//
//  Habit.swift
//  Habity
//
//  Created by Александра Ладик on 05.08.2025.
//

import Foundation

class Habit {
    var name: String
    var daysAWeek: Int
    var goal: String?
    var description: String?
    var notification: Bool = true
    
    init(name: String, daysAWeek: Int, goal: String? = nil, description: String? = nil, notification: Bool) {
        self.name = name
        self.daysAWeek = daysAWeek
        self.goal = goal
        self.description = description
        self.notification = notification
    }
   
}


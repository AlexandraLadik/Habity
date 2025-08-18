//
//  NewHabitViewModel.swift
//  Habity
//
//  Created by Александра Ладик on 17.08.2025.
//

import Foundation

@Observable
final class NewHabitViewModel {
    let howOften: [String] = ["every day", "weekly"]
    
    
    func createHabit(name: String, daysAWeek: Int, goal: String?, description: String?, notification: Bool, isDone: Bool) -> Habit {
        let newHabit = Habit(name: name, daysAWeek: daysAWeek, goal: goal, description: description)
       return newHabit
    }

}

//
//  MainViewModel.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import Foundation

@Observable
final class MainViewModel {
    var habits: [Habit]
    var completedHabits: [Habit] {
        habits.filter { $0.isDone }
    }
    
    init(habits: [Habit]) {
        self.habits = habits
    }
}

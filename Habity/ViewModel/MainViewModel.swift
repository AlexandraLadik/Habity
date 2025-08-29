//
//  MainViewModel.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import Foundation


@Observable
final class MainViewModel {
    let dataSource: SwiftDataService
    var habits: [Habit] = []
    var completedHabits: [Habit] { habits.filter { $0.isDone } }
    var uncompletedHabits: [Habit] { habits.filter { !$0.isDone } }
    enum howOften: String, Codable, CaseIterable {
        case everyDay = "Every day"
        case weekly = "Weekly"
    }
    var howOftenPicked = howOften.everyDay
    
    var days: [Days] = Days.days
    var selectedDays: [Days] = []
 
    
    init(dataSource: SwiftDataService) {
        self.dataSource = dataSource
        
        Task { @MainActor in
            self.habits = dataSource.fetchHabits()
                }
    }
    
    @MainActor func createHabit(name: String, daysAWeek: [Days], goal: String?, description: String?, notification: Bool, isDone: Bool) {
        let newHabit = Habit(name: name, daysAWeek: daysAWeek, goal: goal, description: description)
        dataSource.addHabit(newHabit)
        habits = dataSource.fetchHabits()
    }
    @MainActor func deleteHabit(habit: Habit) {
        dataSource.deleteHabit(habit)
    }
    
    func pickDates(howOften: howOften, tappedDays: [Days]) -> [Days] {
        let days = Days.days
        var daysPicked: [Days] = []
        switch howOften {
        case .everyDay:
            daysPicked = days
        case .weekly:
            daysPicked = tappedDays
        }
        return daysPicked
    }

}

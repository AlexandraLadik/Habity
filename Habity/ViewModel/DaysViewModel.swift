//
//  DaysViewModel.swift
//  Habity
//
//  Created by Александра Ладик on 17.08.2025.
//

import SwiftUI

@Observable
final class DaysViewModel {
    var days: [Days]
    
    var hasSelectedDay: Bool {
            days.contains { $0.isSelected }
        }
    
    init() {
        let dayNames = ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"]
     
        self.days = dayNames.enumerated().map { index, name in
            Days(name: name, dayIndex: index, isSelected: false)
        }
    }
    func updateToday() {
            let todayIndex = getTodayIndex()
            days.indices.forEach { index in
                days[index].isToday = (index == todayIndex)
            }
        }
    private func getTodayIndex() -> Int {
            let weekday = Calendar.current.component(.weekday, from: Date())
            return (weekday + 5) % 7 
        }
        
    func selectDay(_ day: Days) {
        days.indices.forEach { days[$0].isSelected = false }
        if let index = days.firstIndex(where: { $0.id == day.id }) {
            days[index].isSelected = true
        }
    }
}

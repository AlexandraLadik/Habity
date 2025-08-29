//
//  Days.swift
//  Habity
//
//  Created by Александра Ладик on 17.08.2025.
//
import SwiftData
import Foundation

    @Model
    class Days {
        var name: String
        var dayIndex: Int
        var isSelected: Bool
        var isToday = false
        
        init(name: String, dayIndex: Int, isSelected: Bool, isToday: Bool = false) {
            self.name = name
            self.dayIndex = dayIndex
            self.isSelected = isSelected
            self.isToday = isToday
        }
        
        static var days: [Days] = [
            Days(name: "Mo", dayIndex: 0, isSelected: false),
            Days(name: "Tu", dayIndex: 1, isSelected: false),
            Days(name: "We", dayIndex: 2, isSelected: false),
            Days(name: "Th", dayIndex: 3, isSelected: false),
            Days(name: "Fr", dayIndex: 4, isSelected: false),
            Days(name: "Sa", dayIndex: 5, isSelected: false),
            Days(name: "Su", dayIndex: 6, isSelected: false),
        ]
    }


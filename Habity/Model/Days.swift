//
//  Days.swift
//  Habity
//
//  Created by Александра Ладик on 17.08.2025.
//

import Foundation

    struct Days: Identifiable {
        let id = UUID()
        let name: String
        let dayIndex: Int
        var isSelected: Bool
        var isToday = false
    }


//
//  SwiftDataService.swift
//  Habity
//
//  Created by Александра Ладик on 27.08.2025.
//

import Foundation
import SwiftData

@MainActor
class SwiftDataService {
    private let modelContainer: ModelContainer
    private let modelContext: ModelContext
    
    @MainActor
    static let shared = SwiftDataService()
    
    private init(inMemory: Bool = false) {
            do {
                self.modelContainer = try ModelContainer(
                    for: Habit.self, Days.self,
                    configurations: ModelConfiguration(isStoredInMemoryOnly: inMemory)
                )
                self.modelContext = modelContainer.mainContext
            } catch {
                fatalError("❌ Не удалось инициализировать ModelContainer: \(error)")
            }
        }
        
        // MARK: - CRUD
        func addHabit(_ habit: Habit) {
        modelContext.insert(habit)
        saveContext()
    }
        func fetchHabits() -> [Habit] {
            do {
        return try modelContext.fetch(FetchDescriptor<Habit>())
            } catch {
        fatalError(error.localizedDescription)
            }
        }
    
        func deleteHabit(_ habit: Habit) {
            modelContext.delete(habit)
            saveContext()
        }
        
        func saveContext() {
            do {
                try modelContext.save()
            } catch {
                print("⚠️ Ошибка сохранения: \(error)")
            }
        }
   
}


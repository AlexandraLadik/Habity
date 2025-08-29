//
//  HabitCell.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import SwiftUI

struct HabitCell: View {
    var habit: Habit
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(habit.name)
                    .font(.nameFont)
                Text("Goal: \(habit.goal ?? "")")
                    .font(.goalFont)
                    .foregroundStyle(habit.isDone ? .black : .gray)
            }
            .padding(.horizontal, 30)
            Spacer()
            Button {
                habit.isDone.toggle()
            } label: {
                Image(systemName: habit.isDone ? "checkmark" : "circle")
                    .tint(.black)
            }
            .padding(.horizontal, 30)
        }
        .frame(height: 69)
        .background(habit.isDone ? .customGreen : .customGreen50)
        .clipShape(.rect(cornerRadius: 70))
    }
}

#Preview {
    HabitCell(habit: .init(name: "Meditation", daysAWeek: [], goal: "10 min", description: ""))
}

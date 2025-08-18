//
//  MainView.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import SwiftUI

struct MainView: View {
    @State var viewModel = MainViewModel(habits: .init())
    @State private var isPresented: Bool = false
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                DaysOfWeek().padding(.vertical, 20)
                HStack {
                    Text("My habits").font(.headerNormal)
                    Spacer()
                    Text("1/3 completed")
                        .font(.goalFont)
                }
                VStack {
                    ForEach(viewModel.habits, id: \.name) { habit in
                        HabitCell(habit: habit)
                    }
                }
                Text("Completed").font(.headerNormal)
                VStack {
                    ForEach(viewModel.completedHabits, id: \.name) { habit in
                        HabitCell(habit: habit)
                    }
                }
                    Spacer()
                }
                .padding()
                .fullScreenCover(isPresented: $isPresented, content: {
                    
                })
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("Habits").font(.headerBig)
                        
                    }
                    ToolbarItem(placement: .topBarLeading) {
                        Button("", systemImage: "gearshape") {
                            
                        }
                        .tint(.black)
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("", systemImage: "plus") {
                            isPresented = true
                        }
                        .tint(.black)
                    }
                }
            }
            
        }
    }


#Preview {
    MainView()
}

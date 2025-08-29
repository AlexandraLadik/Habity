//
//  MainView.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import SwiftUI
import SwiftData

struct MainView: View {
    @State var viewModel = MainViewModel(dataSource: .shared)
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
                
                List{
                    ForEach(viewModel.uncompletedHabits) { habit in
                        HabitCell(habit: habit)
                            .listRowInsets(EdgeInsets())
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    viewModel.deleteHabit(habit: habit)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                }.listStyle(PlainListStyle())
                    .scrollIndicators(.never)
                
            
                if !viewModel.completedHabits.isEmpty {
                    Text("Completed").font(.headerNormal)
                    VStack {
                        ForEach(viewModel.completedHabits) { habit in
                            HabitCell(habit: habit)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    
                }
                }
                .padding()
                .fullScreenCover(isPresented: $isPresented, content: {
                    NewHabitView(viewModel: viewModel)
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
    MainView(viewModel: .init(dataSource: .shared))
}

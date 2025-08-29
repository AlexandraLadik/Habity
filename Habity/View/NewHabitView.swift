//
//  NewHabitView.swift
//  Habity
//
//  Created by Александра Ладик on 17.08.2025.
//

import SwiftUI
import SwiftData

struct NewHabitView: View {
    @State private var isOnNotification: Bool = true
    @State private var picked: String = "Every day"
    @State private var name: String = ""
    @State private var goal: String = ""
    @State private var description: String = ""
    @Environment(\.dismiss) var dismiss
    @State var viewModel: MainViewModel
 
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                TextFieldCustom(placeHolder: "name", textInput: $name)
                TextFieldCustom(placeHolder: "goal", textInput: $goal)
                HStack {
                    Text("How often?").font(.nameFont)
                    Spacer()
                    Picker("Pick", selection: $viewModel.howOftenPicked) {
                        ForEach(MainViewModel.howOften.allCases, id: \.self) { name in
                            Text(name.rawValue).tag(name)
                        }
                    }
            }
            DaysOfWeek()
                TextFieldCustom(placeHolder: "description", textInput: $description)
            HStack {
                Text("Notification?").font(.nameFont)
                Toggle("", isOn: $isOnNotification)
                
            }
                HStack(alignment: .center) {
                    Spacer()
                    Button {
                        viewModel.createHabit(name: name, daysAWeek: Days.days, goal: goal, description: description, notification: isOnNotification, isDone: false)
                        name = ""
                        goal = ""
                        description = ""
                        dismiss()
                    }
                    label: {
                        Text("Save")
                            .font(.nameFont)
                            .tint(.white)
                            .frame(width: 100, height: 40)
                            .background(.customGreen50)
                            .clipShape(RoundedRectangle(cornerRadius: 70))
                    }
                    
                    Spacer()

                }.disabled(name.isEmpty)
            Spacer()
            
        }
        .padding(.horizontal, 12)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("New Habit").font(.headerBig)
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    name = ""
                    goal = ""
                    description = ""
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .tint(.black)
                }

            }
        }
    }
        }
    }


#Preview {
    NewHabitView(viewModel: .init(dataSource: .shared))
        .modelContainer(Habit.preview)
}

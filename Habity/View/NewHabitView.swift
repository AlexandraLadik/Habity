//
//  NewHabitView.swift
//  Habity
//
//  Created by Александра Ладик on 17.08.2025.
//

import SwiftUI

struct NewHabitView: View {
    @State var viewModel = NewHabitViewModel()
    @State private var isOnNotification: Bool = true
    @State private var picked: String = "every day"
    @State private var name: String = ""
    @State private var goal: String = ""
    @State private var description: String = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                TextFieldCustom(placeHolder: "name", textInput: $name)
                TextFieldCustom(placeHolder: "goal", textInput: $goal)
                HStack {
                    Text("How often?").font(.nameFont)
                    Spacer()
                    Picker(picked, selection: $picked) {
                        ForEach(viewModel.howOften, id: \.self) { name in
                            Text(name)
                            .font(.nameFont)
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
                        
                    } label: {
                        Text("Save")
                            .font(.nameFont)
                            .tint(.white)
                            .frame(width: 100, height: 40)
                            .background(.customGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 70))
                    }
                    Spacer()

                }
            Spacer()
            
        }
        .padding(.horizontal, 12)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("New Habit").font(.headerBig)
            }
        }
    }
        }
    }


#Preview {
    NewHabitView()
}

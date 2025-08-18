//
//  DaysOfWeek.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import SwiftUI

struct DaysOfWeek: View {
    @State var viewModel = DaysViewModel()
    var body: some View {
        HStack {
            ForEach(viewModel.days) { day in
                Button {
                    viewModel.selectDay(day)
                } label: {
                    ZStack {
                        Circle()
                            .fill(getColor(for: day))
                            .frame(width: 40, height: 40)
                        Text(day.name)
                            .font(.dayFont)
                            .tint(.black)
                    }
                }
            }
        }
        .onAppear {
                    viewModel.updateToday()
                }
                .onReceive(NotificationCenter.default.publisher(for: UIApplication.significantTimeChangeNotification)) { _ in
                    viewModel.updateToday() 
                }
        
    }
    private func getColor(for day: Days) -> Color {
           if day.isSelected {
               return .customGreen
           } else if day.isToday && !viewModel.hasSelectedDay {
               return .customGreen
           } else {
               return .customGreen50
           }
       }
}

#Preview {
    DaysOfWeek()
}

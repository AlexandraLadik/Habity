//
//  DaysOfWeek.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import SwiftUI

struct DaysOfWeek: View {
    let days: [String] = ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"]
    var body: some View {
        
        HStack {
            ForEach(days, id: \.self) {day in
                Button {
                    
                } label: {
                    ZStack {
                        Circle()
                            .fill(true ? Color.customGreen : Color.customGreen50)
                            .frame(width: 40, height: 40)
                        Text(day)
                            .font(.dayFont)
                            .tint(.black)
                    }
                }
            }
        }
        
    }

}

#Preview {
    DaysOfWeek()
}

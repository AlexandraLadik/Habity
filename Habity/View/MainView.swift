//
//  MainView.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import SwiftUI

struct MainView: View {
    var body: some View {
        NavigationStack {
            VStack {
                
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Habits").font(.headerBig)
                    
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("", systemImage: "gearshape") {
                       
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

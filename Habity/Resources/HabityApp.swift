//
//  HabityApp.swift
//  Habity
//
//  Created by Александра Ладик on 05.08.2025.
//

import SwiftUI

@main
struct HabityApp: App {
    var body: some Scene {
        WindowGroup {
            MainView(viewModel: .init(dataSource: .shared))
        }
        
    }
}

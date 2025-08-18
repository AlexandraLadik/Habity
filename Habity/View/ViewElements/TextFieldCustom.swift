//
//  TextFieldCustom.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import SwiftUI

struct TextFieldCustom: View {
    var placeHolder: String
    @Binding var textInput: String
    var body: some View {
        TextField("", text: $textInput, prompt: Text(placeHolder))
            .padding(30)
            .frame(height: 69)
            .background(.customGreen50)
            .clipShape(.rect(cornerRadius: 70))
    }
}


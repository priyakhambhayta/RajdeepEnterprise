//
//  RETextField.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

struct REHeaderTextField: View {
    let title: String
    @Binding var text: String

    var body: some View {
        
        HStack(alignment:.top, spacing: 18) {
            Text(title)
                .foregroundColor(.gray)
            
            VStack(spacing: 8) {
                TextField("", text: $text)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.characters)
                
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.gray.opacity(0.3))
            }
        }
        .listRowSeparator(.hidden)
    }
}

#Preview {
    REHeaderTextField(title: "Name", text: .constant("test"))
}

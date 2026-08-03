//
//  RETextField.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

struct RETextField: View {
    let title: String
    @Binding var text: String
    var body: some View {
        VStack(alignment:.leading, spacing: 8) {
            Text(title)
                .foregroundColor(.gray)
            TextField("", text: $text)
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.characters)
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.gray.opacity(0.3))
        }
        .listRowSeparator(.hidden)
    }
}

#Preview {
    RETextField(title: "Name", text: .constant(""))
}

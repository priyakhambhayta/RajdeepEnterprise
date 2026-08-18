//
//  RETextField.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

struct RETextField: View {
    let title: String
    let validations: [ValidationRule]?
    @Binding var text: String
    @State var error: String?
    var multilineLimit: Int = 1
    var onValidityChange: ((Bool) -> Void)? = nil
    @State var isPrestine: Bool = true
    
    var body: some View {
        VStack(alignment:.leading, spacing: 8) {
            Text(title)
                .foregroundColor(.gray)
            TextField("", text: $text, axis: .vertical)
                .lineLimit(multilineLimit, reservesSpace: true)
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.characters)
                .onChange(of: text) { oldValue, newValue in
                    guard let validations = validations, !validations.isEmpty else { return }
                    isPrestine = false
                    validate(value: newValue, oldValue: oldValue)
                }
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.gray.opacity(0.3))
            if let error = error {
                Text(error)
                    .foregroundColor(.red)
                    .font(.caption)
            }
        }
        .listRowSeparator(.hidden)
        .onAppear {
            validate(value: text, oldValue: text.isEmpty ? nil : text )
        }
    }
}

extension RETextField {
    private func validate(value: String, oldValue: String?) {
        guard let validations = validations,
              oldValue != nil || !isPrestine  else { return }
        if multilineLimit > 1 {
            applyLineLimit(value)
        }
        for validation in validations {
            let result = validation.validate(value)
            if result != nil {
                error = result
                onValidityChange?(false)
                return
            }
        }
        error = nil
        onValidityChange?(true)
    }
    
    private func applyLineLimit(_ newValue: String) {
        DispatchQueue.main.async {
            let lines = newValue.components(separatedBy: "\n")
            if lines.count > multilineLimit {
                text = lines.prefix(self.multilineLimit).joined(separator: "\n")
            }
        }
    }
}

#Preview {
    RETextField(title: "Name", validations: [], text: .constant(""), onValidityChange: { isValid in
    })
}

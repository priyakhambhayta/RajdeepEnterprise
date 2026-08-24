//
//  OptionalDatePicker.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

// Reusable component
struct OptionalDatePicker: View {
    let title: String
    @Binding var date: Date?
    
    // Internal non-optional date for DatePicker
    @State private var internalDate = Date()
    @State private var isEnabled = false
    
    var body: some View {
        VStack {
            // Toggle to enable/disable date
            Toggle("Enter Date?", isOn: $isEnabled)
                .foregroundColor(.gray)
                .onChange(of: isEnabled) {
                    date = isEnabled ? internalDate : nil
                }
            
            // Show picker only when enabled
            if isEnabled {
                DatePicker(
                    title,
                    selection: $internalDate,
                    displayedComponents: .date
                )
                .foregroundColor(.gray)
                .datePickerStyle(.compact)
                .onChange(of: internalDate) {
                    date = internalDate
                }
            }
        }
        .onAppear {
            // Sync state if date already has a value
            if let existingDate = date {
                internalDate = existingDate
                isEnabled = true
            }
        }
    }
}

#Preview {
    OptionalDatePicker(title: "Test", date: .constant(nil))
}

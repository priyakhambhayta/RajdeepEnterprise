//
//  InvoiceFormView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

struct InvoiceFormView: View {
    @State var numberDate: Date = Date()
    
    var body: some View {
        NavigationStack {
            Form {
                //MARK: Header
                Section {
                    // Customer name
                    TextField("Name", text: .constant(""))
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.characters)
                    
                    TextField("No.", text: .constant(""))
                    DatePicker(
                        "Date",
                        selection: $numberDate,
                        displayedComponents: .date  // .date / .hourAndMinute / [.date, .hourAndMinute]
                    )
                    .datePickerStyle(.compact)      // .compact / .wheel / .graphical / .inline
                    
                    
                    
                }
            }
        }
    }
}

#Preview {
    InvoiceFormView()
}

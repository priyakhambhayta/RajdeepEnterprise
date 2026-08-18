//
//  InvoiceFormView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

struct InvoiceFormView: View {
    @ObservedObject var viewModel: InvoiceViewModel
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    buttonAddCustomer
                    
                    textfieldInvoiceNumber
                    datePickerInvoiceDate
                    
                    textfieldDCNumber
                    datePickerDCNumber
                    
                    
                    textfieldLRNumber
                    datePickerLRNumber
                    
                    textfieldThrough
                    
                    buttonAddPerticulars
                }
            }
        }
    }
}

extension InvoiceFormView {
    private var buttonAddCustomer: some View {
        Button {
            viewModel.nameFieldTapped()
        } label: {
            if let name = viewModel.selectedCustomerName {
                Text(name)
            } else {
                Text("Select Customer")
            }
        }
    }
    
    private var buttonAddPerticulars: some View {
        Button("Add Perticulars") {
            
        }
    }
}

extension InvoiceFormView {
    private var textfieldInvoiceNumber: some View {
        REHeaderTextField(title: "No.", text: .constant(""))
    }
    
    private var textfieldDCNumber: some View {
        REHeaderTextField(title: "D.C. No.", text: .constant("--"))
    }
    
    private var textfieldLRNumber: some View {
        REHeaderTextField(title: "L.R. No.", text: .constant("--"))
    }
    
    private var textfieldThrough: some View {
        RETextField(title: "Through", validations: nil, text: .constant(""))
    }
}

extension InvoiceFormView {
    private var datePickerInvoiceDate: some View {
        DatePicker(
            "Date",
            selection: $viewModel.numberDate,
            displayedComponents: .date
        )
        .foregroundColor(.gray)
        .datePickerStyle(.compact)
    }
    
    private var datePickerDCNumber: some View {
        OptionalDatePicker(title: "Date", date: .constant(nil))
    }
    
    private var datePickerLRNumber: some View {
        OptionalDatePicker(title: "Date", date: .constant(nil))
    }
}
#Preview {
    InvoiceFormView(viewModel: InvoiceViewModel(coordinator: nil))
}

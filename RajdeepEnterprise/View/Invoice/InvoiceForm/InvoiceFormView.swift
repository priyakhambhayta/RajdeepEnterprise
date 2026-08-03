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
                //MARK: Header
                Section {
//                     Customer name
//                                        NavigationLink(destination: AddCustomerView(viewModel: AddCustomerViewModel(selectedCustomer: viewModel.selectedCustomer, onSave: { customer in
//                                            if let selectedCustomer = customer {
//                                                viewModel.setSelected(customer: selectedCustomer)
//                                            }
//                                        }))) {
//                                            if let name =  viewModel.selectedCustomer?.name {
//                                                Text(name)
//                                            } else {
//                                                Text("Select Customer")
//                                            }
//                                        }
                    
                    Button {
                        viewModel.nameFieldTapped()
                    } label: {
                        if let name =  viewModel.selectedCustomer?.name {
                            Text(name)
                        } else {
                            Text("Select Customer")
                        }
                    }

                    REHeaderTextField(title: "No.", text: .constant(""))
                    DatePicker(
                        "Date",
                        selection: $viewModel.numberDate,
                        displayedComponents: .date
                    )
                    .foregroundColor(.gray)
                    .datePickerStyle(.compact)
                    
                    REHeaderTextField(title: "D.C. No.", text: .constant("--"))
                    OptionalDatePicker(title: "Date", date: .constant(nil))
                    
                    REHeaderTextField(title: "L.R. No.", text: .constant("--"))
                    OptionalDatePicker(title: "Date", date: .constant(nil))
                    
                    RETextField(title: "Through", text: .constant(""))
                    Button("Add Perticulars") {
                        
                    }
                }
            }
        }
    }
}

#Preview {
    InvoiceFormView(viewModel: InvoiceViewModel())
}

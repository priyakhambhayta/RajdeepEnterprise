//
//  CustomerFormView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

struct AddCustomerView: View {
    @ObservedObject var viewModel: AddCustomerViewModel
    @State var toolBarButtonText = "Select"
   
    
    var body: some View {
        Form {
            Section {
//                NavigationLink(destination: SearchCustomerView(viewModel: viewModel)) {
//                    nameField
//                } .listRowSeparator(.hidden)
                
                Button(action: viewModel.nameFieldTapped) {
                    RETextField(title: "Name", text: $viewModel.searchNameString)
                        .disabled(!viewModel.isAddCustomerEditable)
                        .allowsHitTesting(viewModel.isAddCustomerEditable)   // let the NavigationLink capture the tap instead
                }
                
                TextField("Enter address", text: $viewModel.address, axis: .vertical)
                    .lineLimit(4, reservesSpace: true)
                    .textFieldStyle(.roundedBorder)
                    .onChange(of: viewModel.address) { oldValue, newValue in
                        let lineCount = newValue.components(separatedBy: "\n").count
                        if lineCount > viewModel.maxLines {
                            // Revert to previous valid state by trimming the extra line
                            DispatchQueue.main.async {
                                let lines = newValue.components(separatedBy: "\n")
                                viewModel.address = lines.prefix(viewModel.maxLines).joined(separator: "\n")
                            }
                        }
                        if let customer = viewModel.selectedCustomer,
                           newValue != customer.address {
                            toolBarButtonText = "Save"
                        } else {
                            toolBarButtonText = "Select"
                        }
                    }
                
                RETextField(title: "GST No", text: $viewModel.gstNumber)
                    .keyboardType(.numberPad)
                    .onChange(of: viewModel.gstNumber) { oldValue, newValue in
                        if newValue.count > viewModel.maxCSTCharacters {
                            DispatchQueue.main.async {
                                viewModel.gstNumber = oldValue
                            }
                        }
                        if let customer = viewModel.selectedCustomer,
                           newValue != customer.gstNumber {
                            toolBarButtonText = "Save"
                        } else {
                            toolBarButtonText = "Select"
                        }
                    }
            }
        }
        .navigationTitle("Customer")
        .toolbar {
//            Button(toolBarButtonText) {
//                viewModel.saveSelectedCustomer()
//                dismiss()
//            }
            Button(toolBarButtonText) {
                viewModel.saveSelectedCustomer()
            }
        }
    }
}

//extension AddCustomerView {
//    private var nameField: some View {
//        RETextField(title: "Name", text: $viewModel.searchNameString)
//            .disabled(!viewModel.isAddCustomerEditable)
//            .allowsHitTesting(viewModel.isAddCustomerEditable)   // let the NavigationLink capture the tap instead
//        
//    }
//}
#Preview {
    @Previewable @State var viewModel = AddCustomerViewModel(
        coordinator: InvoiceCoordinator(),
        selectedCustomer: nil) { _ in }
    AddCustomerView(viewModel: viewModel)
}


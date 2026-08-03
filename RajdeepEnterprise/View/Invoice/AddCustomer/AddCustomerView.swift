//
//  CustomerFormView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

struct AddCustomerView: View {
    @ObservedObject var viewModel: AddCustomerViewModel
    
    var body: some View {
        Form {
            Section {
                nameTextField
                addressTextView
                gstTextField
            }
        }
        .navigationTitle("Customer")
        .toolbar {
            Button(viewModel.toolBarButtonText) {
                Task {
                    await viewModel.saveOrSelectCustomer()
                }
            }
        }
    }
}

extension AddCustomerView {
    private var nameTextField: some View {
        RETextField(title: "Name", text: $viewModel.searchNameString)
            .disabled(!viewModel.isAddCustomerEditable)
            .allowsHitTesting(viewModel.isAddCustomerEditable)
    }
    
    private var addressTextView: some View {
        TextField("Enter address", text: $viewModel.address, axis: .vertical)
            .lineLimit(4, reservesSpace: true)
            .textFieldStyle(.roundedBorder)
            .onChange(of: viewModel.address) { _, newValue in
                viewModel.addressChanged(newValue)
            }
    }
    
    private var gstTextField: some View {
        RETextField(title: "GST No", text: $viewModel.gstNumber)
            .keyboardType(.numberPad)
            .onChange(of: viewModel.gstNumber) { oldValue, newValue in
                viewModel.gstNumberChanged(oldValue: oldValue, newValue: newValue)
            }
    }
}


#Preview {
    @Previewable @State var viewModel = AddCustomerViewModel(
        coordinator: InvoiceCoordinator(),
        selectedCustomer: nil) { _ in }
    AddCustomerView(viewModel: viewModel)
}


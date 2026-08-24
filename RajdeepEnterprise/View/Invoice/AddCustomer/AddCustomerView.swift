//
//  CustomerFormView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI

struct AddCustomerView: View {
    @ObservedObject var viewModel: AddCustomerViewModel
    @FocusState private var focusField: FocusField?
    
    var body: some View {
        Form {
            Section {
                nameTextField
                addressTextView
                gstTextField
                if viewModel.toolbarState == .update {
                    Button {
                        viewModel.undoUpdatedChanges()
                    } label: {
                        HStack {
                            Image(systemName: "arrow.uturn.backward.circle")
                                .foregroundStyle(Color.red)
                            Text("Undo changes")
                                .foregroundStyle(Color.red)
                        }
                    }
                }
            }
        }
        .toast(viewModel.toastManager)
        .navigationTitle("Customer")
        .toolbar {
            Button {
                Task {
                    await viewModel.saveOrSelectCustomer()
                }
            } label: {
                HStack {
                    Image(systemName: viewModel.toolbarState.image)
                        .foregroundStyle(viewModel.isFormValid ? viewModel.toolbarState.imageForeground : Color.gray)
                    Text(viewModel.toolbarState.name)
                }
            }.disabled(!viewModel.isFormValid)
        }
        .onAppear {
            if viewModel.toolbarState == .save {
                focusField = .name
            }
        }
    }
}

extension AddCustomerView {
    private var nameTextField: some View {
        RETextField(title: "Name", validations: FocusField.name.validations, text: $viewModel.selectedCustomer.name, onValidityChange: { isValid in
            viewModel.setValidity(for: .name, isValid: isValid)
        })
        .focused($focusField, equals: .name)
        .disabled(!viewModel.isAddCustomerEditable)
        .allowsHitTesting(viewModel.isAddCustomerEditable)
    }
    
    private var addressTextView: some View {
        RETextField(title: "Address", validations: FocusField.address.validations, text: $viewModel.selectedCustomer.address, multilineLimit: Constants.addressLineLimit,
                        onValidityChange: { isValid in
            viewModel.setValidity(for: .address, isValid: isValid)
        })
        .focused($focusField, equals: .address)
    }
    
    private var gstTextField: some View {
        RETextField(title: "GST No", validations: FocusField.gstNumber.validations, text: $viewModel.selectedCustomer.gstNumber, onValidityChange: { isValid in
            viewModel.setValidity(for: .gstNumber, isValid: isValid)
        })
        .keyboardType(.numberPad)
    }
}


#Preview {
    @Previewable @State var viewModel = AddCustomerViewModel(
        coordinator: InvoiceCoordinator(), customerName: nil) { _ in }
    AddCustomerView(viewModel: viewModel)
}


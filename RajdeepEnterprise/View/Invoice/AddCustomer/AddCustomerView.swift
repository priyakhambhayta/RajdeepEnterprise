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
                    resetButton
                }
            }
        }
        .toast(viewModel.toastManager)
        .navigationTitle("Customer")
        .toolbar {
            toolbarButton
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

extension AddCustomerView {
    private var toolbarButton: some View {
        Button {
            Task { await viewModel.saveOrSelectCustomer() }
        } label: {
            HStack {
                Image(systemName: viewModel.toolbarState.image)
                    .foregroundStyle(viewModel.isFormValid ? viewModel.toolbarState.imageForeground : .gray)
                Text(viewModel.toolbarState.name)
            }
        }
        .disabled(!viewModel.isFormValid)
    }
    
    private var resetButton: some View {
        Button {
            viewModel.resetChanges()
        } label: {
            HStack {
                Image(systemName: "arrow.uturn.backward.circle")
                    .foregroundStyle(Color.red)
                Text("Reset changes")
                    .foregroundStyle(Color.red)
            }
        }
    }
}

#Preview {
    @Previewable @State var viewModel = AddCustomerViewModel(
        coordinator: InvoiceCoordinator(), customerName: nil, toastManager: ToastManager()) { _ in }
    AddCustomerView(viewModel: viewModel)
}


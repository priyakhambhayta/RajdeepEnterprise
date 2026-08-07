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
        .navigationTitle("Customer")
        .toolbar {
            Button {
                Task {
                    await viewModel.saveOrSelectCustomer()
                }
            } label: {
                HStack {
                    Image(systemName: viewModel.toolbarState.image)
                        .foregroundStyle(viewModel.toolbarState.imageForeground)
                    Text(viewModel.toolbarState.name)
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
        coordinator: InvoiceCoordinator(), customerName: nil) { _ in }
    AddCustomerView(viewModel: viewModel)
}


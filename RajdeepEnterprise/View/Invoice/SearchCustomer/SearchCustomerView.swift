//
//  SearchCustomerView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import SwiftUI

struct SearchCustomerView: View {
    @ObservedObject var viewModel: AddCustomerViewModel
    @FocusState private var nameFieldFocused: Bool
    @State private var isSaving = false
    @State private var errorMessage: String?
    
    
    var body: some View {
        Form {
            Section("Customer name") {
                nameSearchField
                
                if !viewModel.searchResults.isEmpty {
                    ForEach(viewModel.searchResults) { customer in
                        Button {
                            nameFieldFocused = false
                            viewModel.select(customer)
                        } label: {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(customer.name)
                                    .foregroundStyle(.primary)
                                Text(customer.address)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                
                if !viewModel.searchNameString.isEmpty,
                   viewModel.searchResults.isEmpty {
                    Button("Add new customer") {
                        viewModel.addNewCustomer()
                    }
                }
            }
        }
    }
}

extension SearchCustomerView {
    private var nameSearchField: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)
            TextField("Start typing to search", text: $viewModel.searchNameString)
                .focused($nameFieldFocused)
                .onChange(of: viewModel.searchNameString) {
                    viewModel.searchName()
                }
        }
    }
}



#Preview {
    @Previewable @State var viewModel = AddCustomerViewModel(selectedCustomer: nil) { _ in }
    SearchCustomerView(viewModel: viewModel)
}

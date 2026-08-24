//
//  SearchCustomerView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import SwiftUI

struct SearchCustomerView: View {
    @ObservedObject var viewModel: SearchCustomerViewModel
    @FocusState private var nameFieldFocused: Bool
    
    var body: some View {
        Form {
            Section("Customer name") {
                nameSearchField
                resultsContent
            }
        }
        .navigationTitle("Search Customer")
        .toolbar {
            Button {
                viewModel.addNewCustomer()
            } label: {
                Image(systemName: "person.badge.plus")
            }
        }
        .onAppear {
            nameFieldFocused = true
        }
        .toast(viewModel.toastManager)
    }
}

private extension SearchCustomerView {
    var nameSearchField: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)
            TextField("Start typing to search", text: $viewModel.searchNameString)
                .focused($nameFieldFocused)
                .onChange(of: viewModel.searchNameString) { _, _ in
                    viewModel.searchName()
                }
        }
    }
}

extension SearchCustomerView {
    @ViewBuilder
    private var resultsContent: some View {
        if viewModel.isSearching {
            ProgressView()
        } else if !viewModel.searchResults.isEmpty {
            ForEach(viewModel.searchResults) { customer in
                CustomerResultRow(customer: customer) {
                    nameFieldFocused = false
                    viewModel.select(customer)
                }
            }
            .onDelete(perform: viewModel.deleteCustomer)
        } else if !viewModel.searchNameString.isEmpty {
            noResultsFound
        }
    }
    
    private var noResultsFound: some View {
            VStack(alignment: .leading, spacing: 8) {
                Text("No matches found")
                    .foregroundStyle(.secondary)
                Button("Add \"\(viewModel.searchNameString)\" as new customer") {
                    viewModel.addNewCustomer()
                }
            }
        }
    
}

// MARK: - Extracted row (reusable, previewable in isolation)
private struct CustomerResultRow: View {
    let customer: Customer
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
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

#Preview {
    @Previewable @State var viewModel = SearchCustomerViewModel(coordinator: nil) { _ in }
    SearchCustomerView(viewModel: viewModel)
}

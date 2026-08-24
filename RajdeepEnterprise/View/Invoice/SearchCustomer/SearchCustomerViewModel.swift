//
//  SearchCustomerViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 03/08/26.
//

import Combine
import Foundation

@MainActor
final class SearchCustomerViewModel: ObservableObject {
    @Published var searchResults: [Customer] = []
    @Published var searchNameString: String = ""
    @Published var isSearching: Bool = false
    
    let toastManager = ToastManager()
    private var searchTask: Task<Void, Never>?
    private weak var coordinator: InvoiceCoordinator?
    private let service = CustomerService()
    private let onSelect: (Customer?) -> Void
    var toolBarButtonText: String = "Add"
    
    init(coordinator: InvoiceCoordinator?, onSelect: @escaping (Customer?) -> Void) {
        self.coordinator = coordinator
        self.onSelect = onSelect
    }
    
    func searchName() {
        searchTask?.cancel()
        
        let trimmed = searchNameString.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else {
            searchResults = []
            isSearching = false
            return
        }
        
        searchTask = Task {
            isSearching = true
            defer { isSearching = false }
            
            try? await Task.sleep(nanoseconds: 300_000_000)
            guard !Task.isCancelled else { return }
            
            let result = await performFirestoreOperation {
                try await service.searchCustomers(prefix: trimmed)
            }
            switch result {
            case .success(let customers):
                searchResults = customers
            case .failure(let error):
                let mappedError = FirestoreOperationError.from(error)
                toastManager.show(mappedError.errorDescription ?? "Search failed", style: .error)
            }
        }
    }
    
    func select(_ customer: Customer) {
        coordinator?.selectedCustomer = customer
        searchNameString = customer.name
        searchResults = []
        coordinator?.push(.addCustomer(searchNameString: nil))
    }
    
    func addNewCustomer() {
        coordinator?.selectedCustomer = nil
        coordinator?.push(.addCustomer(searchNameString: searchNameString))
    }
    
    func deleteCustomer(at offsets: IndexSet) {
        offsets.forEach { index in
            let customer = searchResults[index]
            guard let docId = customer.id else {
                toastManager.show("Customer has no valid ID")
                return
            }
            Task {
                let result = await performFirestoreOperation {
                    try await service.deleteCustomer(id: docId)
                }
                switch result {
                case .success:
                    searchName()
                case .failure(let error):
                    let mappedError = FirestoreOperationError.from(error)
                    toastManager.show(mappedError.errorDescription ?? "Delete failed", style: .error)
                }
            }
        }
    }
}

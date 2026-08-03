//
//  SearchCustomerViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 03/08/26.
//

import Combine
import Foundation

final class SearchCustomerViewModel: ObservableObject {
    @Published var searchResults: [Customer] = []
    @Published var selectedCustomer: Customer? = nil
    @Published var searchNameString: String = ""
    @Published var isSearching: Bool = false
    
    private var searchTask: Task<Void, Never>?
    private weak var coordinator: InvoiceCoordinator?
    private let service = CustomerService()
    private let onSelect: (Customer?) -> Void
    
    init(coordinator: InvoiceCoordinator?, selectedCustomer: Customer?, onSelect: @escaping (Customer?) -> Void) {
        self.coordinator = coordinator
        self.selectedCustomer = selectedCustomer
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

            searchResults = (try? await service.searchCustomers(prefix: trimmed)) ?? []
        }
    }
    
    func select(_ customer: Customer) {
        selectedCustomer = customer
        searchNameString = customer.name
        searchResults = []
        coordinator?.push(.addCustomer(selectedCustomer: selectedCustomer))
    }
    
    func addNewCustomer() {
        selectedCustomer = nil
        coordinator?.push(.addCustomer(selectedCustomer: selectedCustomer))
    }
}

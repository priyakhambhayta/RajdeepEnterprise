//
//  AddCustomerViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import Foundation
import Combine

class AddCustomerViewModel: ObservableObject {
    @Published var searchResults: [Customer] = []
    @Published var selectedCustomer: Customer? = nil
    @Published var isAddCustomerEditable = false
    @Published var searchNameString: String = ""
    @Published var address: String = ""
    @Published var gstNumber: String = ""
    let maxLines: Int = 4
    let maxCSTCharacters: Int = 20
    let onSave: (Customer?) -> Void
    private let service = CustomerService()
    private var searchTask: Task<Void, Never>?
    private weak var coordinator: InvoiceCoordinator?
    
    init(coordinator: InvoiceCoordinator, selectedCustomer: Customer?, onSave: @escaping (Customer?) -> Void) {
        self.coordinator = coordinator
        self.selectedCustomer = selectedCustomer
        self.onSave = onSave
    }
    
    func nameFieldTapped() {
        coordinator?.push(.searchCustomer)
    }

    
    func searchName() {
        searchTask?.cancel()
        searchTask = Task {
            try? await Task.sleep(nanoseconds: 300_000_000) // debounce 300ms
            guard !Task.isCancelled else { return }
            searchResults = (try? await service.searchCustomers(prefix: searchNameString)) ?? []
        }
    }
    
    func select(_ customer: Customer) {
        selectedCustomer = customer
        searchNameString = customer.name
        address = customer.address
        gstNumber = customer.gstNumber
        isAddCustomerEditable = false
        searchResults = []
        coordinator?.pop()
    }
    
    // TODO: Combine `saveSelectedCustomer()` and `save(customerData: Customer) async throws`
    func saveSelectedCustomer() {
        onSave(selectedCustomer)
    }
    
    func save(customerData: Customer) async throws {
//        var customer = selectedCustomer ?? Customer(
//            name: customerData.name,
//            address: customerData.address,
//            gstNumber: customerData.gstNumber
//        )
//        customer.address = address
//        customer.gstNumber = gstNumber
        try await service.saveCustomer(customerData)
        coordinator?.pop()
    }
    
    func addNewCustomer() {
        selectedCustomer = nil
        isAddCustomerEditable = true
        coordinator?.pop()
    }
}

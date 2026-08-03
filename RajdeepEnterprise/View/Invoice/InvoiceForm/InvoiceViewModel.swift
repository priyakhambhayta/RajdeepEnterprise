//
//  InvoiceViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 30/07/26.
//

import Foundation
import Combine

class InvoiceViewModel: ObservableObject {
    @Published var selectedCustomer: Customer?
    @Published var numberDate: Date = Date()
    private weak var coordinator: InvoiceCoordinator?
    
    init(coordinator: InvoiceCoordinator? = nil, selectedCustomer: Customer? = nil) {
        self.selectedCustomer = selectedCustomer
        self.coordinator = coordinator
    }
    
    func setSelected(customer: Customer) {
        selectedCustomer = customer
    }
    
    func nameFieldTapped() {
        coordinator?.push(.searchCustomer(selectedCustomer: selectedCustomer))
    }
}

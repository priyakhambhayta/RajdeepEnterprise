//
//  InvoiceViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 30/07/26.
//

import Foundation
import Combine

class InvoiceViewModel: ObservableObject {
    @Published var numberDate: Date = Date()
    private weak var coordinator: InvoiceCoordinator?
    var selectedCustomerName: String? {
        coordinator?.selectedCustomer?.name
    }
    
    init(coordinator: InvoiceCoordinator?) {
        self.coordinator = coordinator
    }
    
    func nameFieldTapped() {
        coordinator?.push(.searchCustomer)
    }
}

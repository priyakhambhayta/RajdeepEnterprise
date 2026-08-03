//
//  AddCustomerViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import Foundation
import Combine

class AddCustomerViewModel: ObservableObject {
    
    @Published var selectedCustomer: Customer? = nil
    @Published var isAddCustomerEditable = false
    @Published var searchNameString: String = ""
    @Published var address: String = ""
    @Published var gstNumber: String = ""
    private let maxLines: Int = 4
    private let maxGSTCharacters: Int = 20
    private let service = CustomerService()
    private weak var coordinator: InvoiceCoordinator?
    
    let onSave: (Customer?) -> Void
    var toolBarButtonText: String {
        guard let customer = selectedCustomer else { return "Save" }
        let hasChanges = address != customer.address || gstNumber != customer.gstNumber
        return hasChanges ? "Save" : "Select"
    }
    
    init(coordinator: InvoiceCoordinator?, selectedCustomer: Customer?, onSave: @escaping (Customer?) -> Void) {
        self.coordinator = coordinator
        self.selectedCustomer = selectedCustomer
        self.isAddCustomerEditable = selectedCustomer == nil ? true : false
        self.searchNameString = selectedCustomer?.name ?? ""
        self.address = selectedCustomer?.address ?? ""
        self.gstNumber = selectedCustomer?.gstNumber ?? ""
        self.onSave = onSave
    }
    
    func addressChanged(_ newValue: String) {
        let lines = newValue.components(separatedBy: "\n")
        if lines.count > maxLines {
            address = lines.prefix(maxLines).joined(separator: "\n")
        }
    }

    func gstNumberChanged(oldValue: String, newValue: String) {
        if newValue.count > maxGSTCharacters {
            gstNumber = oldValue
        }
    }

    func saveOrSelectCustomer() async {
        if toolBarButtonText == "Save" {
            // update changes to Firestore
            let customerData = Customer(
                name: searchNameString,
                address: address,
                gstNumber: gstNumber
            )
            do {
                try await service.saveCustomer(customerData)
            } catch {
                print(error)
            }
            coordinator?.pop()
        } else {
            // treat as confirming the existing selection
            coordinator?.popToRoot()
        }
    }
}

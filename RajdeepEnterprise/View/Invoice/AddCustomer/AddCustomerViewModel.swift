//
//  AddCustomerViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import Foundation
import Combine

class AddCustomerViewModel: ObservableObject {
    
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
        guard let customer = coordinator?.selectedCustomer else { return "Save" }
        let hasChanges = address != customer.address || gstNumber != customer.gstNumber
        return hasChanges ? "Save" : "Select"
    }
    
    init(coordinator: InvoiceCoordinator?, customerName: String?, onSave: @escaping (Customer?) -> Void) {
        self.coordinator = coordinator
        self.isAddCustomerEditable = coordinator?.selectedCustomer == nil ? true : false
        self.searchNameString = coordinator?.selectedCustomer?.name ?? customerName ?? ""
        self.address = coordinator?.selectedCustomer?.address ?? ""
        self.gstNumber = coordinator?.selectedCustomer?.gstNumber ?? ""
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
            coordinator?.popToRoot()
        } else {
            coordinator?.popToRoot()
        }
    }
}

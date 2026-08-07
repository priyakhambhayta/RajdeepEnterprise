//
//  AddCustomerViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import Foundation
import Combine
import SwiftUI

class AddCustomerViewModel: ObservableObject {
    
    enum ToolBarState {
        case save
        case update
        case select
        
        var name: String {
            switch self {
            case .save: return "Save"
            case .update: return "Update"
            case .select: return "Select"
            }
        }
        
        var image: String {
            switch self {
            case .save: return "square.and.arrow.down.badge.checkmark"
            case .update: return "long.text.page.and.pencil"
            case .select: return "checkmark.circle"
            }
        }
        
        var imageForeground: Color {
            switch self {
            case .save: return Color.green
            case .update: return Color.orange
            case .select: return Color.blue
            }
        }
    }
    
    @Published var isAddCustomerEditable = false
    @Published var searchNameString: String = ""
    @Published var address: String = ""
    @Published var gstNumber: String = ""
    private let maxLines: Int = 4
    private let maxGSTCharacters: Int = 20
    private let service = CustomerService()
    private weak var coordinator: InvoiceCoordinator?
    
    let onSave: (Customer?) -> Void
    var toolbarState: ToolBarState {
        guard let customer = coordinator?.selectedCustomer else { return .save }
        let hasChanges = address != customer.address || gstNumber != customer.gstNumber
        return hasChanges ? .update : .select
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
        switch toolbarState {
        case .save:
            let _ = await saveOrUpdateData()
            coordinator?.popToRoot()
        case .update:
            let updatedCustomer = await saveOrUpdateData()
            coordinator?.selectedCustomer = updatedCustomer
            coordinator?.popToRoot()
        case .select:
            coordinator?.popToRoot()
        }
    }
    
    private func saveOrUpdateData() async -> Customer? {
        let customerData = Customer(
            name: searchNameString,
            address: address,
            gstNumber: gstNumber
        )
        do {
            try await service.saveCustomer(customerData)
            return customerData
        } catch {
            print(error)
            return nil
        }
    }
    
    func undoUpdatedChanges() {
        guard toolbarState == .update else { return }
        searchNameString = coordinator?.selectedCustomer?.name ?? ""
        address = coordinator?.selectedCustomer?.address ?? ""
        gstNumber = coordinator?.selectedCustomer?.gstNumber ?? ""
    }
}

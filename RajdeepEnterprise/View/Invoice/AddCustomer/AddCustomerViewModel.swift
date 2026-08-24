//
//  AddCustomerViewModel.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import Foundation
import Combine
import SwiftUI

enum FocusField: Hashable, CaseIterable {
    case name
    case address
    case gstNumber
    
    var validations: [ValidationRule] {
        switch self {
        case .name:
            return [.required(message: Constants.nameRequiredMessage)]
        case .address:
            return [.required(message: Constants.addressRequiredMessage)]
        case .gstNumber:
            return [
                .required(message: Constants.gstRequiredMessage),
                .requiredLength(Constants.requiredGSTCharacterCount,
                                message: String(format: Constants.gstRequiredLenghtMessage, "\(Constants.requiredGSTCharacterCount)"))
            ]
        }
    }
}

@MainActor
class AddCustomerViewModel: ObservableObject {
    @Published var isAddCustomerEditable = false
    @Published var selectedCustomer: Customer
    @Published var focusFieldData: [FocusFieldData] = FocusField.allCases.map { FocusFieldData(field: $0, isValid: false) }
    private let service = CustomerService()
    private weak var coordinator: InvoiceCoordinator?
    private let onSave: (Customer?) -> Void
    let toastManager = ToastManager()
    var toolbarState: ToolBarState {
        guard let customer = coordinator?.selectedCustomer else { return .save }
        let hasChanges = selectedCustomer.address != customer.address || selectedCustomer.gstNumber != customer.gstNumber
        return hasChanges ? .update : .select
    }
    
    var isFormValid: Bool {
        return focusFieldData.filter({ !$0.isValid }).isEmpty || toolbarState == .select
    }
    
    init(coordinator: InvoiceCoordinator?, customerName: String?, onSave: @escaping (Customer?) -> Void) {
        self.coordinator = coordinator
        self.isAddCustomerEditable = coordinator?.selectedCustomer == nil ? true : false
        if let customer = coordinator?.selectedCustomer {
            self.selectedCustomer = customer
        } else {
            let customer = Customer(name: customerName ?? "", address: "", gstNumber: "", nameLowercase: customerName?.lowercased() ?? "")
            self.selectedCustomer = customer
        }
        self.onSave = onSave
    }
    
    func saveOrSelectCustomer() async {
        switch toolbarState {
        case .save, .update:
            if let customer = await saveOrUpdateData() {
                coordinator?.selectedCustomer = customer
                coordinator?.popToRoot()
            }
        case .select:
            coordinator?.popToRoot()
        }
    }
    
    private func saveOrUpdateData() async -> Customer? {
        var customerData = selectedCustomer
        customerData.nameLowercase = selectedCustomer.name.lowercased()
        
        let result = await performFirestoreOperation {
            try await service.saveCustomer(customerData)
        }
        switch result {
        case .success:
            return customerData
        case .failure(let error):
            let mappedError = FirestoreOperationError.from(error)
            toastManager.show(mappedError.errorDescription ?? "save or update failed", style: .error)
            return nil
        }
    }
    
    func undoUpdatedChanges() {
        guard let customer = coordinator?.selectedCustomer,
              toolbarState == .update else { return }
        selectedCustomer = customer
    }
    
    func setValidity(for field: FocusField, isValid: Bool) {
        focusFieldData = focusFieldData.map { focusFieldInfo in
            if focusFieldInfo.field == field {
                var field = focusFieldInfo
                field.isValid = isValid
                return field
            } else {
                return focusFieldInfo
            }
        }
    }
}

extension AddCustomerViewModel {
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
    
    struct FocusFieldData {
        let field: FocusField
        var isValid: Bool = false
        
        mutating func setValidity(_ isValid: Bool) {
            self.isValid = isValid
        }
    }
}

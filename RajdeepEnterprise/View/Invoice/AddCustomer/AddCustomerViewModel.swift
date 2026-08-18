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

struct FocusFieldInfo {
    let field: FocusField
    var isValid: Bool = false
    
    mutating func setValidity(_ isValid: Bool) {
        self.isValid = isValid
    }
}

class AddCustomerViewModel: ObservableObject {
    @Published var isAddCustomerEditable = false
    @Published var searchNameString: String = ""
    @Published var address: String = ""
    @Published var gstNumber: String = ""
    @Published var focusFieldInfo: [FocusFieldInfo] = FocusField.allCases.map { FocusFieldInfo(field: $0, isValid: false) }
    private let maxLines: Int = 4
    private let service = CustomerService()
    private weak var coordinator: InvoiceCoordinator?
    
    let onSave: (Customer?) -> Void
    var toolbarState: ToolBarState {
        guard let customer = coordinator?.selectedCustomer else { return .save }
        let hasChanges = address != customer.address || gstNumber != customer.gstNumber
        return hasChanges ? .update : .select
    }
    
    var isFormValid: Bool {
        return focusFieldInfo.filter({ !$0.isValid }).isEmpty || toolbarState == .select
    }
    
    init(coordinator: InvoiceCoordinator?, customerName: String?, onSave: @escaping (Customer?) -> Void) {
        self.coordinator = coordinator
        self.isAddCustomerEditable = coordinator?.selectedCustomer == nil ? true : false
        self.searchNameString = coordinator?.selectedCustomer?.name ?? customerName ?? ""
        self.address = coordinator?.selectedCustomer?.address ?? ""
        self.gstNumber = coordinator?.selectedCustomer?.gstNumber ?? ""
        self.onSave = onSave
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
            gstNumber: gstNumber,
            nameLowercase: searchNameString.lowercased()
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
    
    func setValidity(for field: FocusField, isValid: Bool) {
        focusFieldInfo = focusFieldInfo.map { focusFieldInfo in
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
}

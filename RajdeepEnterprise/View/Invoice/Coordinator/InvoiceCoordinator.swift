//
//  InvoiceCoordinator.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 02/08/26.
//

import SwiftUI
import Combine

final class InvoiceCoordinator: Coordinator {
    
    @Published var path = NavigationPath()
    @Published var selectedCustomer: Customer? = nil
    var toastManager = ToastManager()

    typealias Screen = InvoiceTab

    @ViewBuilder
    func view(for tab: InvoiceTab) -> some View {
        switch tab {
        case .invoiceForm:
            InvoiceFormView(
                viewModel: InvoiceViewModel(
                    coordinator: self)
            )
        case .searchCustomer:
            SearchCustomerView(
                viewModel: SearchCustomerViewModel(
                    coordinator: self,
                    onSelect: { [weak self] customer in
                        guard let self = self else { return }
                        self.selectedCustomer = customer
                    }
                )
            )
        case .addCustomer(let customerName):
            AddCustomerView(
                viewModel: AddCustomerViewModel(
                    coordinator: self,
                    customerName: customerName,
                    toastManager: toastManager,
                    onSave: { [weak self] customer in
                        guard let self = self else { return }
                        self.selectedCustomer = customer
                        popToRoot()
                    })
            )
        }
    }
}

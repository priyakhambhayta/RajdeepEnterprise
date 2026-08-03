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

    typealias Screen = InvoiceTab

    @ViewBuilder
    func view(for tab: InvoiceTab) -> some View {
        switch tab {
        case .invoiceForm:
            InvoiceFormView(
                viewModel: InvoiceViewModel(
                    coordinator: self,
                    selectedCustomer: selectedCustomer)
            )
        case .searchCustomer(let selectedCustomer):
            SearchCustomerView(
                viewModel: SearchCustomerViewModel(
                    coordinator: self,
                    selectedCustomer: selectedCustomer,
                    onSelect: { [weak self] customer in
                        guard let self = self else { return }
                        self.selectedCustomer = customer
                    }
                )
            )
        case .addCustomer(let selectedCustomer):
            AddCustomerView(
                viewModel: AddCustomerViewModel(
                    coordinator: self,
                    selectedCustomer: selectedCustomer,
                    onSave: { [weak self] customer in
                        guard let self = self else { return }
                        self.selectedCustomer = customer
                    })
            )
        }
    }
}

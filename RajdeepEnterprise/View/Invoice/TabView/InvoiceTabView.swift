//
//  InvoiceTabView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 02/08/26.
//

import SwiftUI

struct InvoiceTabView: View {
    @StateObject var coordinator = InvoiceCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            InvoiceFormView(viewModel: InvoiceViewModel(coordinator: coordinator, selectedCustomer: nil))
                .navigationDestination(for: InvoiceTab.self) { screen in
                    coordinator.view(for: screen)
                }
        }
    }
}

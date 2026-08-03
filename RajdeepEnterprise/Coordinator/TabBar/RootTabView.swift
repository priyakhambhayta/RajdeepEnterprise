//
//  RootTabView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 02/08/26.
//

import SwiftUI

struct RootTabView: View {
    @StateObject var appCoordinator = AppCoordinator()

    var body: some View {
        TabView(selection: $appCoordinator.selectedTab) {
            InvoiceTabView(coordinator: appCoordinator.invoiceCoordinator)
                .tabItem { Label(AppTab.invoice.title, systemImage: AppTab.invoice.iconName) }
                .tag(AppTab.invoice)

            HistoryTabView(coordinator: appCoordinator.historyCoordinator)
                .tabItem { Label(AppTab.history.title, systemImage: AppTab.history.iconName) }
                .tag(AppTab.history)

        }
        .environmentObject(appCoordinator)
    }
}

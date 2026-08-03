//
//  AppCoordinator.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 02/08/26.
//

import SwiftUI
import Combine

enum AppTab: Hashable {
    case invoice
    case history
    
    var title: String {
        switch self {
            case .invoice: return "Invoice"
            case .history: return "History"
        }
    }
    
    var iconName: String {
        switch self {
            case .invoice: return "text.document"
            case .history: return "clock"
        }
    }
}

final class AppCoordinator: ObservableObject {
    @Published var selectedTab: AppTab = .invoice
    let invoiceCoordinator = InvoiceCoordinator()
    let historyCoordinator = HistoryCoordinator()
}

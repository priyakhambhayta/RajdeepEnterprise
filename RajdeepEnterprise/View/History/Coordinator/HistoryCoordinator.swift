//
//  HistoryCoordinator.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 02/08/26.
//

import SwiftUI
import Combine

final class HistoryCoordinator: Coordinator {
    
    @Published var path = NavigationPath()

    typealias Screen = HistoryTab

    @ViewBuilder
    func view(for tab: HistoryTab) -> some View {
        switch tab {
        case .dashboard:
            EmptyView()//TODO: Change this
        }
    }
}

//
//  HistoryTabView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 02/08/26.
//

import SwiftUI

struct HistoryTabView: View {
    @StateObject var coordinator = HistoryCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {

        }
    }
}

//
//  Coordinator.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 02/08/26.
//

import SwiftUI

// MARK: - Base Coordinator protocol
protocol Coordinator: ObservableObject, Identifiable {
    associatedtype Screen: Hashable
    var path: NavigationPath { get set }

    func push(_ screen: Screen)
    func pop()
    func popToRoot()
}

extension Coordinator {
    func push(_ screen: Screen) { path.append(screen) }
    func pop() { if !path.isEmpty { path.removeLast() } }
    func popToRoot() { path = NavigationPath() }
}

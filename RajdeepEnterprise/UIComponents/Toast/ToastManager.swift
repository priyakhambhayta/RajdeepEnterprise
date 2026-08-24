//
//  ToastManager.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 20/08/26.
//

import SwiftUI
import Combine

@MainActor
final class ToastManager: ObservableObject {
    @Published var currentToast: REToast?

    func show(_ message: String, style: REToast.ToastStyle = .error, duration: TimeInterval = 3) {
        let toast = REToast(message: message, style: style)
        currentToast = toast

        Task {
            try? await Task.sleep(nanoseconds: UInt64(duration * 1_000_000_000))
            if currentToast?.id == toast.id {
                currentToast = nil
            }
        }
    }
}

//
//  REToast.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 20/08/26.
//

import SwiftUI

struct REToast: Identifiable, Equatable {
    let id = UUID()
    let message: String
    let style: ToastStyle

    enum ToastStyle {
        case error
        case success
        case info

        var color: Color {
            switch self {
            case .error: return .red
            case .success: return .green
            case .info: return .blue
            }
        }

        var icon: String {
            switch self {
            case .error: return "exclamationmark.circle.fill"
            case .success: return "checkmark.circle.fill"
            case .info: return "info.circle.fill"
            }
        }
    }
}

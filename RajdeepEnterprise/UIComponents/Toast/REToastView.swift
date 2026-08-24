//
//  REToastView.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 20/08/26.
//

import SwiftUI

struct REToastView: View {
    let toast: REToast

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: toast.style.icon)
                .foregroundColor(toast.style.color)
            Text(toast.message)
                .font(.subheadline)
                .foregroundColor(.primary)
            Spacer()
        }
        .padding(12)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(radius: 4)
        .padding(.horizontal)
        .transition(.move(edge: .top).combined(with: .opacity))
    }
}

// View modifier to attach it anywhere
struct ToastModifier: ViewModifier {
    @ObservedObject var toastManager: ToastManager

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if let toast = toastManager.currentToast {
                    REToastView(toast: toast)
                        .padding(.top, 8)
                        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: toastManager.currentToast)
                }
            }
    }
}

extension View {
    func toast(_ manager: ToastManager) -> some View {
        modifier(ToastModifier(toastManager: manager))
    }
}

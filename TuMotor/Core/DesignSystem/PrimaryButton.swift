//
//  PrimaryButton.swift
//  TuMotor
//
//  Botón primario reutilizable con estado de carga integrado.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    var systemImage: String?
    var isLoading = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Group {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    Label(title, systemImage: systemImage ?? "")
                        .labelStyle(.titleAndIcon)
                }
            }
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
        }
        .background(Theme.indigo, in: RoundedRectangle(cornerRadius: 14))
        .foregroundStyle(.white)
        .disabled(isLoading)
    }
}

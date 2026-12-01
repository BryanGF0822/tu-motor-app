//
//  Card.swift
//  TuMotor
//
//  Contenedor reutilizable: tarjeta con esquinas redondeadas y fondo adaptado
//  a modo claro/oscuro.
//

import SwiftUI

struct Card<Content: View>: View {
    @Environment(\.colorScheme) private var colorScheme
    @ViewBuilder let content: () -> Content

    var body: some View {
        content()
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                colorScheme == .dark ? Color(white: 0.16) : .white,
                in: RoundedRectangle(cornerRadius: 18)
            )
            .shadow(color: .black.opacity(colorScheme == .dark ? 0.0 : 0.08), radius: 8, y: 3)
    }
}

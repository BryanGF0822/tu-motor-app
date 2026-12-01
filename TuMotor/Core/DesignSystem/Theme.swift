//
//  Theme.swift
//  TuMotor
//
//  Paleta de la app: índigo (primario) + menta (secundario/acento positivo).
//  Colores neutros en género, pensados para modo claro y oscuro.
//

import SwiftUI

enum Theme {
    /// Índigo — color primario de la marca.
    static let indigo = Color(red: 0.36, green: 0.34, blue: 0.92)

    /// Menta — aceso secundario, transmite frescura y cuidado.
    static let mint = Color(red: 0.13, green: 0.72, blue: 0.61)

    /// Menta suave para fondos de tarjetas destacadas.
    static let mintSoft = Color(red: 0.80, green: 0.93, blue: 0.89)

    /// Índigo suave para fondos destacados.
    static let indigoSoft = Color(red: 0.88, green: 0.87, blue: 0.99)

    /// Ámbar para avisos (vence pronto).
    static let amber = Color(red: 0.96, green: 0.66, blue: 0.20)

    /// Rojo suave para vencido/crítico.
    static let alertRed = Color(red: 0.86, green: 0.30, blue: 0.32)

    /// Grafito para textos de alto contraste.
    static let graphite = Color(red: 0.16, green: 0.17, blue: 0.22)
}

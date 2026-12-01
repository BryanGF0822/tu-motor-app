//
//  StatusBadge.swift
//  TuMotor
//
//  Badge reutilizable para el semáforo de vencimientos: vigente (menta),
//  por vencer (ámbar) y vencido (rojo).
//

import SwiftUI

enum DocumentStatus {
    case valid
    case expiringSoon
    case expired

    /// Clasifica según los días que faltan para vencer.
    /// - Parameters:
    ///   - daysUntilExpiry: días restantes (negativo = ya venció).
    ///   - warningDays: umbral a partir del cual se considera "por vencer".
    static func from(daysUntilExpiry: Int, warningDays: Int = 30) -> DocumentStatus {
        if daysUntilExpiry < 0 {
            .expired
        } else if daysUntilExpiry <= warningDays {
            .expiringSoon
        } else {
            .valid
        }
    }
}

extension DocumentStatus {
    var title: String {
        switch self {
        case .valid: "Vigente"
        case .expiringSoon: "Por vencer"
        case .expired: "Vencido"
        }
    }

    var color: Color {
        switch self {
        case .valid: Theme.mint
        case .expiringSoon: Theme.amber
        case .expired: Theme.alertRed
        }
    }
}

struct StatusBadge: View {
    let status: DocumentStatus

    var body: some View {
        Text(status.title)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(status.color.opacity(0.18), in: Capsule())
            .foregroundStyle(status.color)
    }
}

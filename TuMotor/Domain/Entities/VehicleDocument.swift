//
//  VehicleDocument.swift
//  TuMotor
//
//  Entidad de dominio: documento asociado a un vehículo o al conductor.
//

import Foundation

struct VehicleDocument: Identifiable, Equatable {
    let id: UUID
    var type: DocumentType
    var documentNumber: String
    var issuedAt: Date?
    var expiresAt: Date?
    /// Nombres de archivo de las fotos (frente/reverso) en Documents.
    var photoFileNames: [String]
    var notes: String

    /// Días que faltan para vencer (negativo = vencido). Nil si no tiene vencimiento.
    var daysUntilExpiry: Int? {
        guard let expiresAt else { return nil }
        return Calendar.current.dateComponents(
            [.day],
            from: Calendar.current.startOfDay(for: .now),
            to: Calendar.current.startOfDay(for: expiresAt)
        ).day
    }

    var status: DocumentStatus? {
        daysUntilExpiry.map { DocumentStatus.from(daysUntilExpiry: $0) }
    }
}

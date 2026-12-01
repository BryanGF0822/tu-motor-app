//
//  VehicleDocumentModel.swift
//  TuMotor
//
//  Modelo de persistencia de un documento asociado a un vehículo
//  (SOAT, tarjeta de propiedad, revisión técnico-mecánica, etc.).
//

import Foundation
import SwiftData

@Model
final class VehicleDocumentModel {
    @Attribute(.unique) var id: UUID
    /// Valor crudo de `DocumentType` (Domain) para no acoplar la capa local al dominio.
    var documentTypeRaw: String
    var documentNumber: String
    var issuedAt: Date?
    var expiresAt: Date?
    /// Nombres de archivo de las fotos guardadas en Documents (frente/reverso).
    var photoFileNames: [String] = []
    var notes: String

    var vehicle: VehicleModel?

    init(
        id: UUID = UUID(),
        documentTypeRaw: String,
        documentNumber: String,
        issuedAt: Date? = nil,
        expiresAt: Date? = nil,
        photoFileNames: [String] = [],
        notes: String = "",
        vehicle: VehicleModel? = nil
    ) {
        self.id = id
        self.documentTypeRaw = documentTypeRaw
        self.documentNumber = documentNumber
        self.issuedAt = issuedAt
        self.expiresAt = expiresAt
        self.photoFileNames = photoFileNames
        self.notes = notes
        self.vehicle = vehicle
    }
}

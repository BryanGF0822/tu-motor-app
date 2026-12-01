//
//  VehicleModel.swift
//  TuMotor
//
//  Modelo de persistencia (SwiftData) de un vehículo. Fuente de verdad offline.
//

import Foundation
import SwiftData

@Model
final class VehicleModel {
    @Attribute(.unique) var id: UUID
    var plate: String
    var brand: String
    var model: String
    var year: Int
    var colorName: String
    var odometerKm: Int
    /// Ciudad usada para calcular el pico y placa.
    var city: String
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \VehicleDocumentModel.vehicle)
    var documents: [VehicleDocumentModel] = []

    @Relationship(deleteRule: .cascade, inverse: \MaintenanceRecordModel.vehicle)
    var maintenanceRecords: [MaintenanceRecordModel] = []

    init(
        id: UUID = UUID(),
        plate: String,
        brand: String,
        model: String,
        year: Int,
        colorName: String,
        odometerKm: Int,
        city: String,
        createdAt: Date = .now
    ) {
        self.id = id
        self.plate = plate
        self.model = model
        self.year = year
        self.colorName = colorName
        self.odometerKm = odometerKm
        self.city = city
        self.createdAt = createdAt
        self.brand = brand
    }
}

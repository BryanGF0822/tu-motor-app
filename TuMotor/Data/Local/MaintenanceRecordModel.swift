//
//  MaintenanceRecordModel.swift
//  TuMotor
//
//  Modelo de persistencia de un registro de mantenimiento o reparación.
//

import Foundation
import SwiftData

@Model
final class MaintenanceRecordModel {
    @Attribute(.unique) var id: UUID
    /// Valor crudo de `MaintenanceType` (Domain).
    var maintenanceTypeRaw: String
    var performedAt: Date
    var odometerKm: Int
    var cost: Double?
    var workshopName: String
    var notes: String
    /// Fecha estimada del próximo servicio (p. ej. próximo cambio de aceite).
    var nextDueDate: Date?
    var nextDueOdometerKm: Int?

    var vehicle: VehicleModel?

    init(
        id: UUID = UUID(),
        maintenanceTypeRaw: String,
        performedAt: Date = .now,
        odometerKm: Int,
        cost: Double? = nil,
        workshopName: String = "",
        notes: String = "",
        nextDueDate: Date? = nil,
        nextDueOdometerKm: Int? = nil,
        vehicle: VehicleModel? = nil
    ) {
        self.id = id
        self.maintenanceTypeRaw = maintenanceTypeRaw
        self.performedAt = performedAt
        self.odometerKm = odometerKm
        self.cost = cost
        self.workshopName = workshopName
        self.notes = notes
        self.nextDueDate = nextDueDate
        self.nextDueOdometerKm = nextDueOdometerKm
        self.vehicle = vehicle
    }
}

//
//  LocalVehicleRepository+Mapping.swift
//  TuMotor
//
//  Helper de contexto y mapeo @Model ⇄ Entity para `LocalVehicleRepository`.
//

import Foundation
import SwiftData

extension LocalVehicleRepository {
    /// Ejecuta un bloque con un `ModelContext` nuevo sobre el contenedor compartido.
    func context<T>(_ body: (ModelContext) throws -> T) async throws -> T {
        let container = modelContainer
        return try body(ModelContext(container))
    }
}

extension VehicleModel {
    convenience init(from vehicle: Vehicle) {
        self.init(
            id: vehicle.id,
            plate: vehicle.plate,
            brand: vehicle.brand,
            model: vehicle.model,
            year: vehicle.year,
            colorName: vehicle.colorName,
            odometerKm: vehicle.odometerKm,
            city: vehicle.city,
            createdAt: vehicle.createdAt
        )
    }

    static func toEntity(_ model: VehicleModel) -> Vehicle {
        Vehicle(
            id: model.id,
            plate: model.plate,
            brand: model.brand,
            model: model.model,
            year: model.year,
            colorName: model.colorName,
            odometerKm: model.odometerKm,
            city: model.city,
            createdAt: model.createdAt
        )
    }
}

extension VehicleDocumentModel {
    convenience init(from document: VehicleDocument, vehicle: VehicleModel?) {
        self.init(
            id: document.id,
            documentTypeRaw: document.type.rawValue,
            documentNumber: document.documentNumber,
            issuedAt: document.issuedAt,
            expiresAt: document.expiresAt,
            photoFileNames: document.photoFileNames,
            notes: document.notes,
            vehicle: vehicle
        )
    }

    static func toEntity(_ model: VehicleDocumentModel) -> VehicleDocument {
        VehicleDocument(
            id: model.id,
            type: DocumentType(rawValue: model.documentTypeRaw) ?? .other,
            documentNumber: model.documentNumber,
            issuedAt: model.issuedAt,
            expiresAt: model.expiresAt,
            photoFileNames: model.photoFileNames,
            notes: model.notes
        )
    }
}

extension MaintenanceRecordModel {
    convenience init(from record: MaintenanceRecord, vehicle: VehicleModel?) {
        self.init(
            id: record.id,
            maintenanceTypeRaw: record.type.rawValue,
            performedAt: record.performedAt,
            odometerKm: record.odometerKm,
            cost: record.cost,
            workshopName: record.workshopName,
            notes: record.notes,
            nextDueDate: record.nextDueDate,
            nextDueOdometerKm: record.nextDueOdometerKm,
            vehicle: vehicle
        )
    }

    static func toEntity(_ model: MaintenanceRecordModel) -> MaintenanceRecord {
        MaintenanceRecord(
            id: model.id,
            type: MaintenanceType(rawValue: model.maintenanceTypeRaw) ?? .other,
            performedAt: model.performedAt,
            odometerKm: model.odometerKm,
            cost: model.cost,
            workshopName: model.workshopName,
            notes: model.notes,
            nextDueDate: model.nextDueDate,
            nextDueOdometerKm: model.nextDueOdometerKm
        )
    }
}

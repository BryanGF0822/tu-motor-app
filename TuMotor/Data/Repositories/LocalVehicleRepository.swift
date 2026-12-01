//
//  LocalVehicleRepository.swift
//  TuMotor
//
//  Implementación local (SwiftData) de `VehicleRepository`.
//  Mapea @Model ⇄ Entity para no exponer modelos de persistencia hacia arriba.
//

import Foundation
import SwiftData

struct LocalVehicleRepository: VehicleRepository {
    let modelContainer: ModelContainer

    func fetchAll() async throws -> [Vehicle] {
        let models = try await context { context in
            try context.fetch(FetchDescriptor<VehicleModel>())
        }
        return models.map(VehicleModel.toEntity)
    }

    func save(_ vehicle: Vehicle) async throws {
        let vehicleID = vehicle.id
        try await context { context in
            if let model = try context.fetch(
                FetchDescriptor<VehicleModel>(predicate: #Predicate { $0.id == vehicleID })
            ).first {
                model.plate = vehicle.plate
                model.brand = vehicle.brand
                model.model = vehicle.model
                model.year = vehicle.year
                model.colorName = vehicle.colorName
                model.odometerKm = vehicle.odometerKm
                model.city = vehicle.city
            } else {
                context.insert(VehicleModel(from: vehicle))
            }
        }
    }

    func delete(id: UUID) async throws {
        try await context { context in
            let model = try context.fetch(
                FetchDescriptor<VehicleModel>(predicate: #Predicate { $0.id == id })
            ).first
            if let model {
                context.delete(model)
            }
        }
    }

    // MARK: Documentos

    func documents(for vehicleID: UUID) async throws -> [VehicleDocument] {
        let models = try await context { context in
            try context.fetch(
                FetchDescriptor<VehicleDocumentModel>(
                    predicate: #Predicate { $0.vehicle?.id == vehicleID }
                )
            )
        }
        return models.map(VehicleDocumentModel.toEntity)
    }

    func save(_ document: VehicleDocument, forVehicleID vehicleID: UUID) async throws {
        let documentID = document.id
        try await context { context in
            let vehicle = try context.fetch(
                FetchDescriptor<VehicleModel>(predicate: #Predicate { $0.id == vehicleID })
            ).first

            if let model = try context.fetch(
                FetchDescriptor<VehicleDocumentModel>(predicate: #Predicate { $0.id == documentID })
            ).first {
                model.documentTypeRaw = document.type.rawValue
                model.documentNumber = document.documentNumber
                model.issuedAt = document.issuedAt
                model.expiresAt = document.expiresAt
                model.photoFileNames = document.photoFileNames
                model.notes = document.notes
            } else {
                context.insert(VehicleDocumentModel(from: document, vehicle: vehicle))
            }
        }
    }

    func deleteDocument(id: UUID) async throws {
        try await context { context in
            let model = try context.fetch(
                FetchDescriptor<VehicleDocumentModel>(predicate: #Predicate { $0.id == id })
            ).first
            if let model {
                context.delete(model)
            }
        }
    }

    // MARK: Mantenimientos

    func maintenanceRecords(forVehicleID vehicleID: UUID) async throws -> [MaintenanceRecord] {
        let models = try await context { context in
            try context.fetch(
                FetchDescriptor<MaintenanceRecordModel>(
                    predicate: #Predicate { $0.vehicle?.id == vehicleID }
                )
            )
        }
        return models.map(MaintenanceRecordModel.toEntity)
    }

    func save(_ record: MaintenanceRecord, forVehicleID vehicleID: UUID) async throws {
        let recordID = record.id
        try await context { context in
            let vehicle = try context.fetch(
                FetchDescriptor<VehicleModel>(predicate: #Predicate { $0.id == vehicleID })
            ).first

            if let model = try context.fetch(
                FetchDescriptor<MaintenanceRecordModel>(predicate: #Predicate { $0.id == recordID })
            ).first {
                model.maintenanceTypeRaw = record.type.rawValue
                model.performedAt = record.performedAt
                model.odometerKm = record.odometerKm
                model.cost = record.cost
                model.workshopName = record.workshopName
                model.notes = record.notes
                model.nextDueDate = record.nextDueDate
                model.nextDueOdometerKm = record.nextDueOdometerKm
            } else {
                context.insert(MaintenanceRecordModel(from: record, vehicle: vehicle))
            }
        }
    }

    func deleteMaintenanceRecord(id: UUID) async throws {
        try await context { context in
            let model = try context.fetch(
                FetchDescriptor<MaintenanceRecordModel>(predicate: #Predicate { $0.id == id })
            ).first
            if let model {
                context.delete(model)
            }
        }
    }
}

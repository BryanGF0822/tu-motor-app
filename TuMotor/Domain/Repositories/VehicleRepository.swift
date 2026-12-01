//
//  VehicleRepository.swift
//  TuMotor
//
//  Contrato de persistencia de vehículos definido por el dominio.
//  La capa Data lo implementa (hoy SwiftData local; mañana sincronizado con Supabase).
//

import Foundation

protocol VehicleRepository: Sendable {
    func fetchAll() async throws -> [Vehicle]
    func save(_ vehicle: Vehicle) async throws
    func delete(id: UUID) async throws

    func documents(for vehicleID: UUID) async throws -> [VehicleDocument]
    func save(_ document: VehicleDocument, forVehicleID vehicleID: UUID) async throws
    func deleteDocument(id: UUID) async throws

    func maintenanceRecords(forVehicleID vehicleID: UUID) async throws -> [MaintenanceRecord]
    func save(_ record: MaintenanceRecord, forVehicleID vehicleID: UUID) async throws
    func deleteMaintenanceRecord(id: UUID) async throws
}

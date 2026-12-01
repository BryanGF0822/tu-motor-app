//
//  VehicleDetailViewModel.swift
//  TuMotor
//
//  Estado del detalle de un vehículo: documentos, mantenimientos y pico y placa.
//

import Foundation
import Observation

@MainActor
@Observable
final class VehicleDetailViewModel {
    let vehicle: Vehicle

    private(set) var documents: [VehicleDocument] = []
    private(set) var records: [MaintenanceRecord] = []
    private(set) var isLoading = false

    private let repository: VehicleRepository
    private let picoYPlaca = PicoYPlacaService()

    init(vehicle: Vehicle, repository: VehicleRepository) {
        self.vehicle = vehicle
        self.repository = repository
    }

    var rule: PicoYPlacaRule? {
        PicoYPlacaRule.presets.first { $0.city == vehicle.city }
    }

    var isRestrictedToday: Bool {
        guard let rule = PicoYPlacaRule.presets.first(where: { $0.city == vehicle.city }) else {
            return false
        }
        return picoYPlaca.isRestricted(vehicle: vehicle, rule: rule)
    }

    var documentsSorted: [VehicleDocument] {
        documents.sorted { ($0.expiresAt ?? .distantFuture) < ($1.expiresAt ?? .distantFuture) }
    }

    var maintenanceRecords: [MaintenanceRecord] {
        records.sorted { $0.performedAt > $1.performedAt }
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        documents = await (try? repository.documents(for: vehicle.id)) ?? []
        records = await (try? repository.maintenanceRecords(forVehicleID: vehicle.id)) ?? []
    }

    func save(document: VehicleDocument) async {
        try? await repository.save(document, forVehicleID: vehicle.id)
        await load()
    }

    func delete(document: VehicleDocument) async {
        try? await repository.deleteDocument(id: document.id)
        await load()
    }

    func save(record: MaintenanceRecord) async {
        try? await repository.save(record, forVehicleID: vehicle.id)
        await load()
    }
}

//
//  MaintenanceRecord.swift
//  TuMotor
//
//  Entidad de dominio: registro de mantenimiento o reparación.
//

import Foundation

struct MaintenanceRecord: Identifiable, Equatable {
    let id: UUID
    var type: MaintenanceType
    var performedAt: Date
    var odometerKm: Int
    var cost: Double?
    var workshopName: String
    var notes: String
    /// Próximo servicio estimado (fecha y/o kilometraje).
    var nextDueDate: Date?
    var nextDueOdometerKm: Int?
}

enum MaintenanceType: String, CaseIterable, Codable {
    case oilChange
    case tires
    case brakes
    case battery
    case alignment
    case generalInspection
    case repair
    case other

    var displayName: String {
        switch self {
        case .oilChange: "Cambio de aceite"
        case .tires: "Llantas"
        case .brakes: "Frenos"
        case .battery: "Batería"
        case .alignment: "Alineación"
        case .generalInspection: "Inspección general"
        case .repair: "Reparación"
        case .other: "Otro"
        }
    }

    var systemImage: String {
        switch self {
        case .oilChange: "drop.fill"
        case .tires: "circle.circle"
        case .brakes: "exclamationmark.brakesignal"
        case .battery: "bolt.batteryblock"
        case .alignment: "arrow.left.and.right"
        case .generalInspection: "checkmark.seal"
        case .repair: "wrench.and.screwdriver"
        case .other: "wrench"
        }
    }
}

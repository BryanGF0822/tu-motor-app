//
//  DocumentType.swift
//  TuMotor
//
//  Tipos de documento vehicular y de conductor que maneja la app.
//

import Foundation

enum DocumentType: String, CaseIterable, Codable {
    case soat
    case technicalInspection
    case propertyCard
    case driversLicense
    case idCard
    case insurance
    case other

    var displayName: String {
        switch self {
        case .soat: "SOAT"
        case .technicalInspection: "Revisión técnico-mecánica"
        case .propertyCard: "Tarjeta de propiedad"
        case .driversLicense: "Licencia de conducción"
        case .idCard: "Cédula / DNI"
        case .insurance: "Seguro"
        case .other: "Otro"
        }
    }

    var systemImage: String {
        switch self {
        case .soat: "shield.checkered"
        case .technicalInspection: "wrench.and.screwdriver"
        case .propertyCard: "doc.text"
        case .driversLicense: "person.text.rectangle"
        case .idCard: "person.crop.rectangle"
        case .insurance: "umbrella"
        case .other: "doc"
        }
    }

    /// Indica si el documento pertenece al vehículo o al conductor.
    var belongsToVehicle: Bool {
        switch self {
        case .driversLicense, .idCard: false
        default: true
        }
    }
}

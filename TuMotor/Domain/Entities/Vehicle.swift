//
//  Vehicle.swift
//  TuMotor
//
//  Entidad de dominio: vehículo del usuario.
//

import Foundation

struct Vehicle: Identifiable, Equatable, Hashable {
    let id: UUID
    var plate: String
    var brand: String
    var model: String
    var year: Int
    var colorName: String
    var odometerKm: Int
    /// Ciudad usada para calcular el pico y placa.
    var city: String
    var createdAt: Date
}

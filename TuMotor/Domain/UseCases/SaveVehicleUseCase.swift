//
//  SaveVehicleUseCase.swift
//  TuMotor
//
//  Crea o actualiza un vehículo.
//

import Foundation

struct SaveVehicleUseCase {
    let repository: VehicleRepository

    func callAsFunction(_ vehicle: Vehicle) async throws {
        try await repository.save(vehicle)
    }
}

//
//  DeleteVehicleUseCase.swift
//  TuMotor
//
//  Elimina un vehículo y (por cascada en persistencia) sus documentos y mantenimientos.
//

import Foundation

struct DeleteVehicleUseCase {
    let repository: VehicleRepository

    func callAsFunction(id: UUID) async throws {
        try await repository.delete(id: id)
    }
}

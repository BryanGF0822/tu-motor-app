//
//  FetchVehiclesUseCase.swift
//  TuMotor
//
//  Lista los vehículos del usuario.
//

import Foundation

struct FetchVehiclesUseCase {
    let repository: VehicleRepository

    func callAsFunction() async throws -> [Vehicle] {
        try await repository.fetchAll()
    }
}

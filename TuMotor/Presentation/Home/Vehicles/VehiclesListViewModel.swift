//
//  VehiclesListViewModel.swift
//  TuMotor
//
//  Estado de la lista de vehículos.
//

import Foundation
import Observation

@MainActor
@Observable
final class VehiclesListViewModel {
    private(set) var vehicles: [Vehicle] = []
    private(set) var isLoading = false
    var errorMessage: String?

    private let fetchVehicles: FetchVehiclesUseCase

    init(repository: VehicleRepository) {
        fetchVehicles = FetchVehiclesUseCase(repository: repository)
    }

    var sortedByPlate: [Vehicle] {
        vehicles.sorted { $0.plate < $1.plate }
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            vehicles = try await fetchVehicles()
            errorMessage = nil
        } catch {
            errorMessage = "No se pudieron cargar los vehículos."
        }
    }
}

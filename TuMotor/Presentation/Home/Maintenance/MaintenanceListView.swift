//
//  MaintenanceListView.swift
//  TuMotor
//
//  Historial de mantenimientos de todos los vehículos, agrupado por vehículo.
//

import SwiftUI

struct MaintenanceListView: View {
    @Environment(AppDependencies.self) private var dependencies
    @State private var vehicles: [Vehicle] = []
    @State private var recordsByVehicle: [UUID: [MaintenanceRecord]] = [:]
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            Group {
                if vehicles.isEmpty {
                    EmptyStateView(
                        systemImage: "wrench.and.screwdriver",
                        title: "Sin mantenimientos",
                        message: "Registra los cambios de aceite, llantas y más desde el detalle de cada vehículo."
                    )
                } else {
                    List {
                        ForEach(vehicles) { vehicle in
                            Section("\(vehicle.brand) \(vehicle.model) · \(vehicle.plate)") {
                                ForEach(recordsByVehicle[vehicle.id] ?? []) { record in
                                    MaintenanceRow(record: record)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Mantenimiento")
            .task { await load() }
        }
    }

    private func load() async {
        let repository = dependencies.vehicleRepository
        do {
            vehicles = try await repository.fetchAll()
            var records: [UUID: [MaintenanceRecord]] = [:]
            for vehicle in vehicles {
                records[vehicle.id] = try await repository.maintenanceRecords(forVehicleID: vehicle.id)
            }
            recordsByVehicle = records
        } catch {
            vehicles = []
        }
    }
}

struct MaintenanceRow: View {
    let record: MaintenanceRecord

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Label(record.type.displayName, systemImage: record.type.systemImage)
                    .font(.headline)
                Spacer()
                Text(record.performedAt.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            HStack {
                Text("\(record.odometerKm) km")
                if let cost = record.cost {
                    Text("· $\(cost.formatted())")
                }
                if !record.workshopName.isEmpty {
                    Text("· \(record.workshopName)")
                }
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            if let nextDueDate = record.nextDueDate {
                Text("Próximo: \(nextDueDate.formatted(date: .abbreviated, time: .omitted))")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.mint)
            }
        }
    }
}

//
//  UpcomingRemindersUseCase.swift
//  TuMotor
//
//  Reúne los próximos vencimientos (documentos y mantenimientos) de todos los vehículos,
//  ordenados por fecha, para el panel de alertas del Home.
//

import Foundation

struct UpcomingItem: Identifiable, Equatable {
    let id: UUID
    let vehicleID: UUID
    let plate: String
    let title: String
    let dueDate: Date
    let status: DocumentStatus
}

struct UpcomingRemindersUseCase {
    let repository: VehicleRepository

    func callAsFunction(warningDays: Int = 30) async throws -> [UpcomingItem] {
        let vehicles = try await repository.fetchAll()
        var items: [UpcomingItem] = []

        for vehicle in vehicles {
            let documents = try await repository.documents(for: vehicle.id)
            for document in documents where document.expiresAt != nil {
                guard let status = document.status, status != .valid else { continue }
                items.append(
                    UpcomingItem(
                        id: document.id,
                        vehicleID: vehicle.id,
                        plate: vehicle.plate,
                        title: document.type.displayName,
                        dueDate: document.expiresAt ?? .now,
                        status: status
                    )
                )
            }

            let records = try await repository.maintenanceRecords(forVehicleID: vehicle.id)
            for record in records {
                guard let nextDueDate = record.nextDueDate, nextDueDate >= .now else { continue }
                let days = Calendar.current.dateComponents(
                    [.day],
                    from: Calendar.current.startOfDay(for: .now),
                    to: Calendar.current.startOfDay(for: nextDueDate)
                ).day ?? 0
                items.append(
                    UpcomingItem(
                        id: record.id,
                        vehicleID: vehicle.id,
                        plate: vehicle.plate,
                        title: record.type.displayName,
                        dueDate: nextDueDate,
                        status: DocumentStatus.from(daysUntilExpiry: days, warningDays: warningDays)
                    )
                )
            }
        }

        return items.sorted { $0.dueDate < $1.dueDate }
    }
}

//
//  VehicleCard.swift
//  TuMotor
//
//  Tarjeta reutilizable que resume un vehículo en la lista.
//

import SwiftUI

struct VehicleCard: View {
    let vehicle: Vehicle

    var body: some View {
        Card {
            HStack(spacing: 14) {
                Image(systemName: "car.fill")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(Theme.indigo, in: RoundedRectangle(cornerRadius: 12))

                VStack(alignment: .leading, spacing: 4) {
                    Text(vehicle.plate)
                        .font(.headline)
                    Text("\(vehicle.brand) \(vehicle.model) · \(String(vehicle.year))")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("\(vehicle.odometerKm) km")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Theme.mint)
                    Text(vehicle.city)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

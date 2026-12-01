//
//  PicoYPlacaService.swift
//  TuMotor
//
//  Calcula si un vehículo tiene restricción de pico y placa en una fecha/hora dada,
//  según la regla precargada de su ciudad.
//

import Foundation

struct PicoYPlacaService {
    /// Evalúa la restricción para un vehículo en una fecha concreta.
    func isRestricted(vehicle: Vehicle, rule: PicoYPlacaRule, at date: Date = .now) -> Bool {
        let calendar = Calendar.current
        let weekday = calendar.component(.weekday, from: date)
        let hour = calendar.component(.hour, from: date)
        let lastDigit = vehicle.plate.last.flatMap(\.wholeNumberValue)

        guard let lastDigit else { return false }
        guard let restrictedDays = rule.restrictedWeekdaysByLastDigit[lastDigit] else { return false }
        guard restrictedDays.contains(weekday) else { return false }
        return rule.restrictedHours.contains(hour)
    }
}

//
//  PicoYPlacaRule.swift
//  TuMotor
//
//  Reglas precargadas de pico y placa por ciudad (Colombia).
//  ⚠️ Las autoridades pueden cambiarlas cada semestre: mantener actualizado.
//

import Foundation

struct PicoYPlacaRule: Equatable {
    let city: String
    /// Último dígito de placa → días de la semana con restricción (1 = domingo … 7 = sábado).
    let restrictedWeekdaysByLastDigit: [Int: Set<Int>]
    /// Horario de restricción, en horas locales.
    let restrictedHours: ClosedRange<Int>
}

extension PicoYPlacaRule {
    /// Reglas precargadas (vigentes a la fecha; verificar antes de confiar en producción).
    static let presets: [PicoYPlacaRule] = [
        PicoYPlacaRule(
            city: "Bogotá",
            restrictedWeekdaysByLastDigit: [
                0: [2], 1: [3], 2: [4], 3: [4], 4: [5],
                5: [5], 6: [6], 7: [1], 8: [1], 9: [2]
            ],
            restrictedHours: 6 ... 20
        ),
        PicoYPlacaRule(
            city: "Medellín",
            restrictedWeekdaysByLastDigit: [
                0: [1], 1: [2], 2: [3], 3: [4], 4: [5],
                5: [1], 6: [2], 7: [3], 8: [4], 9: [5]
            ],
            restrictedHours: 5 ... 21
        ),
        PicoYPlacaRule(
            city: "Cali",
            restrictedWeekdaysByLastDigit: [
                0: [1], 1: [1], 2: [2], 3: [2], 4: [3],
                5: [3], 6: [4], 7: [4], 8: [5], 9: [5]
            ],
            restrictedHours: 6 ... 21
        )
    ]
}

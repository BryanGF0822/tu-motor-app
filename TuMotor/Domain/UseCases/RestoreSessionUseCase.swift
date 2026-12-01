//
//  RestoreSessionUseCase.swift
//  TuMotor
//
//  Recupera la sesión existente al arrancar (hoy siempre nil; con Supabase leerá el Keychain).
//

import Foundation

struct RestoreSessionUseCase {
    let repository: AuthRepository

    func callAsFunction() async -> UserAccount? {
        await repository.currentSession()
    }
}

//
//  SignOutUseCase.swift
//  TuMotor
//

import Foundation

struct SignOutUseCase {
    let repository: AuthRepository

    func callAsFunction() async throws {
        try await repository.signOut()
    }
}

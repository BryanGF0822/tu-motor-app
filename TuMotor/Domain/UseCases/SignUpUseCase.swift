//
//  SignUpUseCase.swift
//  TuMotor
//

import Foundation

struct SignUpUseCase {
    let repository: AuthRepository

    func callAsFunction(email: String, password: String) async throws -> UserAccount {
        try await repository.signUp(email: email, password: password)
    }
}

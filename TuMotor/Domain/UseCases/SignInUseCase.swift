//
//  SignInUseCase.swift
//  TuMotor
//

import Foundation

struct SignInUseCase {
    let repository: AuthRepository

    func callAsFunction(email: String, password: String) async throws -> UserAccount {
        try await repository.signIn(email: email, password: password)
    }
}

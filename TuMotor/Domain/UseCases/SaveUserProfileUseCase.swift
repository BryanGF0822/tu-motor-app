//
//  SaveUserProfileUseCase.swift
//  TuMotor
//
//  Crea o actualiza el perfil del usuario.
//

import Foundation

struct SaveUserProfileUseCase {
    let repository: UserProfileRepository

    func callAsFunction(_ profile: UserProfile) async throws {
        try await repository.save(profile)
    }
}

//
//  FetchUserProfileUseCase.swift
//  TuMotor
//
//  Recupera el perfil de un usuario (nil si nunca se creó).
//

import Foundation

struct FetchUserProfileUseCase {
    let repository: UserProfileRepository

    func callAsFunction(id: String) async throws -> UserProfile? {
        try await repository.fetch(id: id)
    }
}

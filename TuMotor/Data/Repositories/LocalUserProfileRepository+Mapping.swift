//
//  LocalUserProfileRepository+Mapping.swift
//  TuMotor
//
//  Helper de contexto y mapeo @Model ⇄ Entity para `LocalUserProfileRepository`.
//

import Foundation
import SwiftData

extension LocalUserProfileRepository {
    /// Ejecuta un bloque con un `ModelContext` nuevo sobre el contenedor compartido.
    func context<T>(_ body: (ModelContext) throws -> T) async throws -> T {
        let container = modelContainer
        return try body(ModelContext(container))
    }
}

extension UserProfileModel {
    convenience init(from profile: UserProfile) {
        self.init(
            id: profile.id,
            fullName: profile.fullName,
            phone: profile.phone,
            nationalID: profile.nationalID,
            address: profile.address,
            photoFileName: profile.photoFileName,
            updatedAt: profile.updatedAt
        )
    }

    static func toEntity(_ model: UserProfileModel) -> UserProfile {
        UserProfile(
            id: model.id,
            fullName: model.fullName,
            phone: model.phone,
            nationalID: model.nationalID,
            address: model.address,
            photoFileName: model.photoFileName,
            updatedAt: model.updatedAt
        )
    }
}

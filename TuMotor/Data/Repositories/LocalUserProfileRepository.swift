//
//  LocalUserProfileRepository.swift
//  TuMotor
//
//  Implementación local (SwiftData) de `UserProfileRepository`.
//  Mapea @Model ⇄ Entity para no exponer modelos de persistencia hacia arriba.
//

import Foundation
import SwiftData

struct LocalUserProfileRepository: UserProfileRepository {
    let modelContainer: ModelContainer

    func fetch(id: String) async throws -> UserProfile? {
        try await context { context in
            try context.fetch(
                FetchDescriptor<UserProfileModel>(predicate: #Predicate { $0.id == id })
            ).first.map(UserProfileModel.toEntity)
        }
    }

    func save(_ profile: UserProfile) async throws {
        let profileID = profile.id
        try await context { context in
            if let model = try context.fetch(
                FetchDescriptor<UserProfileModel>(predicate: #Predicate { $0.id == profileID })
            ).first {
                model.fullName = profile.fullName
                model.phone = profile.phone
                model.nationalID = profile.nationalID
                model.address = profile.address
                model.photoFileName = profile.photoFileName
                model.updatedAt = profile.updatedAt
            } else {
                context.insert(UserProfileModel(from: profile))
            }
        }
    }
}

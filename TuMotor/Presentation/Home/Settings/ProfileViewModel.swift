//
//  ProfileViewModel.swift
//  TuMotor
//
//  Estado del perfil del usuario: carga, edición y guardado.
//

import Foundation
import Observation
import PhotosUI
import SwiftUI

@MainActor
@Observable
final class ProfileViewModel {
    private(set) var profile: UserProfile?
    var fullName = ""
    var phone = ""
    var nationalID = ""
    var address = ""
    private(set) var isLoading = false
    private(set) var isSaving = false
    var errorMessage: String?

    private let repository: UserProfileRepository
    private let accountID: String
    private let storage = PhotoStorage()

    init(accountID: String, repository: UserProfileRepository) {
        self.accountID = accountID
        self.repository = repository
    }

    /// Carga el perfil existente (o deja los campos vacíos si nunca se creó).
    func load() async {
        do {
            profile = try await FetchUserProfileUseCase(repository: repository)(id: accountID)
            if let profile {
                fullName = profile.fullName
                phone = profile.phone
                nationalID = profile.nationalID
                address = profile.address
            }
        } catch {
            errorMessage = "No se pudo cargar el perfil."
        }
    }

    /// Guarda la foto seleccionada y la asocia al perfil.
    func updatePhoto(from item: PhotosPickerItem) async {
        guard let data = try? await item.loadTransferable(type: Data.self),
              let image = UIImage(data: data)
        else {
            errorMessage = "No se pudo cargar la foto."
            return
        }
        // Borra la foto anterior si existía para no acumular archivos huérfanos.
        if let oldFileName = profile?.photoFileName {
            storage.delete(fileName: oldFileName)
        }
        do {
            let fileName = try storage.save(image)
            var updated = profile ?? UserProfile(id: accountID)
            updated.photoFileName = fileName
            updated.updatedAt = .now
            try await SaveUserProfileUseCase(repository: repository)(updated)
            profile = updated
        } catch {
            errorMessage = "No se pudo guardar la foto."
        }
    }

    /// Guarda los cambios; devuelve true si tuvo éxito.
    func save() async -> Bool {
        let trimmedName = fullName.trimmingCharacters(in: .whitespaces)
        guard !fullName.isEmpty else {
            errorMessage = "El nombre es obligatorio."
            return false
        }

        var profile = profile ?? UserProfile(id: accountID)
        profile.fullName = trimmedName
        profile.phone = phone.trimmingCharacters(in: .whitespaces)
        profile.nationalID = nationalID.trimmingCharacters(in: .whitespaces)
        profile.address = address.trimmingCharacters(in: .whitespaces)
        profile.updatedAt = .now

        do {
            try await SaveUserProfileUseCase(repository: repository)(profile)
            self.profile = profile
            errorMessage = nil
            return true
        } catch {
            errorMessage = "No se pudo guardar el perfil."
            return false
        }
    }
}

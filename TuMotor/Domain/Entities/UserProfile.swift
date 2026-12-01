//
//  UserProfile.swift
//  TuMotor
//
//  Entidad de dominio: datos básicos del usuario (perfil).
//  Vive separada de `UserAccount` (credenciales) para que el perfil
//  pueda crecer sin tocar la autenticación.
//

import Foundation

struct UserProfile: Identifiable, Equatable {
    /// Igual al id de la cuenta (`UserAccount.id`).
    let id: String
    var fullName: String
    var phone: String
    var nationalID: String
    var address: String
    /// Nombre de archivo de la foto de perfil (PhotoStorage); nil si no tiene.
    var photoFileName: String?
    var updatedAt: Date

    init(
        id: String,
        fullName: String = "",
        phone: String = "",
        nationalID: String = "",
        address: String = "",
        photoFileName: String? = nil,
        updatedAt: Date = .now
    ) {
        self.id = id
        self.fullName = fullName
        self.phone = phone
        self.nationalID = nationalID
        self.address = address
        self.photoFileName = photoFileName
        self.updatedAt = updatedAt
    }

    /// Iniciales para el avatar cuando no hay foto.
    var initials: String {
        let words = fullName.split(separator: " ")
        let first = words.first.map(String.init) ?? ""
        let last = words.count > 1 ? String(words.last ?? "") : ""
        let firstLetter = first.first.map(String.init) ?? ""
        let lastLetter = last.first.map(String.init) ?? ""
        return (firstLetter + lastLetter).uppercased()
    }
}

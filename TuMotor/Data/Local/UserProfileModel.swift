//
//  UserProfileModel.swift
//  TuMotor
//
//  Modelo de persistencia (SwiftData) del perfil de usuario.
//

import Foundation
import SwiftData

@Model
final class UserProfileModel {
    /// Igual al id de la cuenta; único por usuario.
    @Attribute(.unique) var id: String
    var fullName: String
    var phone: String
    var nationalID: String
    var address: String
    /// Nombre de archivo de la foto de perfil en PhotoStorage.
    var photoFileName: String?
    var updatedAt: Date

    init(
        id: String,
        fullName: String,
        phone: String,
        nationalID: String,
        address: String,
        photoFileName: String?,
        updatedAt: Date
    ) {
        self.id = id
        self.fullName = fullName
        self.phone = phone
        self.nationalID = nationalID
        self.address = address
        self.photoFileName = photoFileName
        self.updatedAt = updatedAt
    }
}

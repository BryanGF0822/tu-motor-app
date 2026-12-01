//
//  UserProfileRepository.swift
//  TuMotor
//
//  Contrato de persistencia del perfil definido por el dominio.
//  La capa Data lo implementa (hoy SwiftData local; mañana Supabase).
//

import Foundation

protocol UserProfileRepository: Sendable {
    /// Devuelve el perfil del usuario; nil si nunca se creó.
    func fetch(id: String) async throws -> UserProfile?
    /// Crea o actualiza el perfil.
    func save(_ profile: UserProfile) async throws
}

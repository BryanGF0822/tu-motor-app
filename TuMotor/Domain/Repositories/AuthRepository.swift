//
//  AuthRepository.swift
//  TuMotor
//
//  Contrato de autenticación definido por el dominio. La capa Data lo implementa
//  (hoy con un stub en memoria; mañana con Supabase) sin que el dominio lo sepa.
//

import Foundation

protocol AuthRepository: Sendable {
    func currentSession() async -> UserAccount?
    func signIn(email: String, password: String) async throws -> UserAccount
    func signUp(email: String, password: String) async throws -> UserAccount
    func signOut() async throws
}

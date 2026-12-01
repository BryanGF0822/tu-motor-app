//
//  SupabaseAuthRepository.swift
//  TuMotor
//
//  Implementación de `AuthRepository` con Supabase Auth (email + contraseña).
//  La sesión la persiste el SDK en el Keychain y se refresca sola.
//

import Foundation
import Supabase

nonisolated struct SupabaseAuthRepository: AuthRepository {
    private let auth: AuthClient

    init(client: SupabaseClient) {
        auth = client.auth
    }

    func currentSession() async -> UserAccount? {
        do {
            // Valida la sesión guardada y la refresca si caducó.
            return try await Self.account(from: auth.session.user)
        } catch is URLError {
            // Offline-first: sin red, confía en la sesión local; el SDK la refrescará al volver la conexión.
            return auth.currentUser.map(Self.account)
        } catch {
            return nil
        }
    }

    func signIn(email: String, password: String) async throws -> UserAccount {
        do {
            let session = try await auth.signIn(email: Self.normalize(email), password: password)
            return Self.account(from: session.user)
        } catch {
            throw Self.domainError(from: error)
        }
    }

    func signUp(email: String, password: String) async throws -> UserAccount {
        let response: AuthResponse
        do {
            response = try await auth.signUp(email: Self.normalize(email), password: password)
        } catch {
            throw Self.domainError(from: error)
        }
        switch response {
        case let .session(session):
            return Self.account(from: session.user)
        case .user:
            // "Confirm email" activo en Supabase: la cuenta existe pero aún no hay sesión.
            throw AuthError.emailNotConfirmed
        }
    }

    func signOut() async throws {
        do {
            try await auth.signOut()
        } catch {
            throw Self.domainError(from: error)
        }
    }

    // MARK: - Mapeo

    private static func account(from user: User) -> UserAccount {
        UserAccount(
            id: user.id.uuidString,
            email: user.email ?? "",
            displayName: user.userMetadata["display_name"]?.stringValue
        )
    }

    /// GoTrue lo devuelve pero el SDK no lo expone como constante.
    private static let invalidEmailCode = ErrorCode("email_address_invalid")

    private static func normalize(_ email: String) -> String {
        email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    /// Traduce errores del SDK/red a errores de negocio (el dominio no conoce Supabase).
    private static func domainError(from error: any Error) -> AuthError {
        if error is URLError { return .network }
        guard let sdkError = error as? Auth.AuthError else { return .unknown }
        if case .weakPassword = sdkError { return .weakPassword }

        switch sdkError.errorCode {
        case .invalidCredentials: return .invalidCredentials
        case .emailExists, .userAlreadyExists: return .emailAlreadyInUse
        case .weakPassword: return .weakPassword
        case invalidEmailCode, .validationFailed: return .invalidEmail
        case .emailNotConfirmed: return .emailNotConfirmed
        case .overRequestRateLimit, .overEmailSendRateLimit: return .rateLimited
        default: return .unknown
        }
    }
}

//
//  FakeAuthRepository.swift
//  TuMotor
//
//  ⚠️ IMPLEMENTACIÓN TEMPORAL en memoria de `AuthRepository`.
//  Sirve para desarrollar la UI de auth sin backend. Se reemplazará por
//  `SupabaseAuthRepository` (Data/Remote) al integrar Supabase — ver roadmap.
//

import Foundation

actor FakeAuthRepository: AuthRepository {
    private struct StoredUser {
        let account: UserAccount
        let password: String
    }

    private var usersByEmail: [String: StoredUser] = [:]
    private var current: UserAccount?

    /// Latencia artificial para simular la llamada de red y ver los estados de carga.
    private let artificialDelay: Duration = .milliseconds(600)

    func currentSession() async -> UserAccount? {
        current
    }

    func signIn(email: String, password: String) async throws -> UserAccount {
        try await Task.sleep(for: artificialDelay)
        let key = Self.normalize(email)
        guard let stored = usersByEmail[key], stored.password == password else {
            throw AuthError.invalidCredentials
        }
        current = stored.account
        return stored.account
    }

    func signUp(email: String, password: String) async throws -> UserAccount {
        try await Task.sleep(for: artificialDelay)
        let key = Self.normalize(email)
        guard key.contains("@") else { throw AuthError.invalidEmail }
        guard password.count >= 6 else { throw AuthError.weakPassword }
        guard usersByEmail[key] == nil else { throw AuthError.emailAlreadyInUse }

        let account = UserAccount(id: UUID().uuidString, email: key, displayName: nil)
        usersByEmail[key] = StoredUser(account: account, password: password)
        current = account
        return account
    }

    func signOut() async throws {
        current = nil
    }

    private nonisolated static func normalize(_ email: String) -> String {
        email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
}

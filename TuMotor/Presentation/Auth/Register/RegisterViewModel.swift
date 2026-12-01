//
//  RegisterViewModel.swift
//  TuMotor
//

import Foundation
import Observation

@MainActor
@Observable
final class RegisterViewModel {
    var email: String = ""
    var password: String = ""
    var confirmPassword: String = ""
    private(set) var isLoading = false
    var errorMessage: String?

    private let session: SessionManager

    init(session: SessionManager) {
        self.session = session
    }

    var canSubmit: Bool {
        !email.isEmpty && !password.isEmpty && !confirmPassword.isEmpty && !isLoading
    }

    func register() async {
        errorMessage = nil
        guard password == confirmPassword else {
            errorMessage = "Las contraseñas no coinciden."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            try await session.register(email: email, password: password)
        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = AuthError.unknown.errorDescription
        }
    }
}

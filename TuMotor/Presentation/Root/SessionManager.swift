//
//  SessionManager.swift
//  TuMotor
//
//  Estado de sesión a nivel de app. Única fuente de verdad de en qué fase está la app
//  y quién orquesta los casos de uso de autenticación.
//

import Foundation
import Observation

enum AppPhase: Equatable {
    case splash
    case unauthenticated
    case authenticated(UserAccount)
}

@MainActor
@Observable
final class SessionManager {
    private(set) var phase: AppPhase = .splash

    private let restoreSessionUseCase: RestoreSessionUseCase
    private let signInUseCase: SignInUseCase
    private let signUpUseCase: SignUpUseCase
    private let signOutUseCase: SignOutUseCase

    /// Tiempo mínimo que se muestra el splash aunque la comprobación de sesión sea instantánea.
    private let minimumSplashDuration: Duration = .seconds(2)

    init(
        restoreSession: RestoreSessionUseCase,
        signIn: SignInUseCase,
        signUp: SignUpUseCase,
        signOut: SignOutUseCase
    ) {
        restoreSessionUseCase = restoreSession
        signInUseCase = signIn
        signUpUseCase = signUp
        signOutUseCase = signOut
    }

    /// Lo llama el Splash al aparecer: espera un mínimo y restaura la sesión existente (si la hay).
    func bootstrap() async {
        let start = ContinuousClock.now
        let user = await restoreSessionUseCase()

        let elapsed = ContinuousClock.now - start
        let remaining = minimumSplashDuration - elapsed
        if remaining > .zero {
            try? await Task.sleep(for: remaining)
        }

        phase = user.map(AppPhase.authenticated) ?? .unauthenticated
    }

    func signIn(email: String, password: String) async throws {
        let user = try await signInUseCase(email: email, password: password)
        phase = .authenticated(user)
    }

    func register(email: String, password: String) async throws {
        let user = try await signUpUseCase(email: email, password: password)
        phase = .authenticated(user)
    }

    func logOut() async {
        try? await signOutUseCase()
        phase = .unauthenticated
    }
}

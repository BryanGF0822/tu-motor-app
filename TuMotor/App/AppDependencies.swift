//
//  AppDependencies.swift
//  TuMotor
//
//  Composition root: el único lugar donde se eligen las implementaciones concretas.
//  Auth usa Supabase si `App/Secrets.plist` está configurado; si no, cae al
//  `FakeAuthRepository` en memoria. Ni la UI ni el dominio se enteran.
//

import Foundation
import Observation
import OSLog
import Supabase

@MainActor
@Observable
final class AppDependencies {
    let sessionManager: SessionManager
    let vehicleRepository: VehicleRepository
    let userProfileRepository: UserProfileRepository
    /// Cliente compartido de Supabase (nil si no hay secretos). Lo reutilizará el futuro `SyncService`.
    let supabaseClient: SupabaseClient?

    init() {
        let client = Self.makeSupabaseClient()
        supabaseClient = client
        let authRepository: AuthRepository = client.map(SupabaseAuthRepository.init) ?? FakeAuthRepository()
        let container = TuMotorApp.sharedModelContainer
        let vehicles: VehicleRepository = LocalVehicleRepository(modelContainer: container)
        let profiles: UserProfileRepository = LocalUserProfileRepository(modelContainer: container)
        vehicleRepository = vehicles
        userProfileRepository = profiles

        sessionManager = SessionManager(
            restoreSession: RestoreSessionUseCase(repository: authRepository),
            signIn: SignInUseCase(repository: authRepository),
            signUp: SignUpUseCase(repository: authRepository),
            signOut: SignOutUseCase(repository: authRepository)
        )
    }

    private static func makeSupabaseClient() -> SupabaseClient? {
        guard let config = SupabaseConfig.load() else {
            Logger(subsystem: "com.XanderDev.TuMotor", category: "AppDependencies")
                .warning("Secrets.plist ausente o sin rellenar: se usa FakeAuthRepository (auth en memoria).")
            return nil
        }
        return SupabaseClient(
            supabaseURL: config.url,
            supabaseKey: config.publishableKey,
            options: SupabaseClientOptions(auth: .init(emitLocalSessionAsInitialSession: true))
        )
    }
}

//
//  AppDependencies.swift
//  TuMotor
//
//  Composition root: el único lugar donde se eligen las implementaciones concretas.
//  Para integrar Supabase bastará con cambiar `FakeAuthRepository()` por
//  `SupabaseAuthRepository(client:)` aquí; ni la UI ni el dominio se tocan.
//

import Foundation
import Observation

@MainActor
@Observable
final class AppDependencies {
    let sessionManager: SessionManager
    let vehicleRepository: VehicleRepository
    let userProfileRepository: UserProfileRepository

    init() {
        let authRepository: AuthRepository = FakeAuthRepository()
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
}

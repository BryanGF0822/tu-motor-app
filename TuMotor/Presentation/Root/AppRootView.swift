//
//  AppRootView.swift
//  TuMotor
//
//  Conmuta la vista raíz según la fase de sesión: Splash → Auth → Home.
//

import SwiftUI

struct AppRootView: View {
    @Environment(SessionManager.self) private var session
    @Environment(AppDependencies.self) private var dependencies

    var body: some View {
        Group {
            switch session.phase {
            case .splash:
                SplashView()
            case .unauthenticated:
                AuthFlowView(session: session)
            case let .authenticated(user):
                MainTabView(user: user)
            }
        }
        .animation(.default, value: session.phase)
        .task {
            guard case .authenticated = session.phase else { return }
            let scheduler = ReminderNotificationScheduler()
            if await scheduler.requestAuthorization() {
                let upcoming = await (try? UpcomingRemindersUseCase(
                    repository: dependencies.vehicleRepository
                )()) ?? []
                try? await scheduler.schedule(upcoming: upcoming)
            }
        }
    }
}

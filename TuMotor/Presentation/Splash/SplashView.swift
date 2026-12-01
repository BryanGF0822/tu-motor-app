//
//  SplashView.swift
//  TuMotor
//
//  Pantalla de arranque. Muestra el logo mientras `SessionManager.bootstrap()`
//  decide a dónde ir. Logo placeholder: cambiar el `Image` por el logo real.
//

import SwiftUI

struct SplashView: View {
    @Environment(SessionManager.self) private var session

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "car.fill")
                .font(.system(size: 88))
                .foregroundStyle(.tint)
            Text("TuMotor")
                .font(.largeTitle.bold())
        }
        .task {
            await session.bootstrap()
        }
    }
}

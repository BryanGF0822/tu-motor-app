//
//  MainTabView.swift
//  TuMotor
//
//  Contenedor principal autenticado: Mis vehículos, Alertas, Mantenimiento y Ajustes.
//

import SwiftUI

struct MainTabView: View {
    @Environment(SessionManager.self) private var session
    let user: UserAccount

    var body: some View {
        TabView {
            VehiclesListView()
                .tabItem { Label("Vehículos", systemImage: "car.fill") }
            RemindersView()
                .tabItem { Label("Alertas", systemImage: "bell.badge") }
            MaintenanceListView()
                .tabItem { Label("Mantenimiento", systemImage: "wrench.and.screwdriver") }
            SettingsView(user: user)
                .tabItem { Label("Ajustes", systemImage: "gearshape") }
        }
        .tint(Theme.indigo)
    }
}

//
//  TuMotorApp.swift
//  TuMotor
//
//  Created by Bryan Alexander Guapacha Florez on 1/07/26.
//

import SwiftData
import SwiftUI

@main
struct TuMotorApp: App {
    @State private var dependencies = AppDependencies()

    static let sharedModelContainer: ModelContainer = {
        let schema = Schema([
            VehicleModel.self,
            VehicleDocumentModel.self,
            MaintenanceRecordModel.self,
            UserProfileModel.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            AppRootView()
                .environment(dependencies.sessionManager)
                .environment(dependencies)
        }
        .modelContainer(Self.sharedModelContainer)
    }
}

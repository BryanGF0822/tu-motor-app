//
//  RemindersView.swift
//  TuMotor
//
//  Panel de alertas: documentos por vencer/vencidos y mantenimientos próximos.
//

import SwiftUI

struct RemindersView: View {
    @Environment(AppDependencies.self) private var dependencies
    @State private var items: [UpcomingItem] = []
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            Group {
                if items.isEmpty {
                    EmptyStateView(
                        systemImage: "bell.badge",
                        title: "Todo al día",
                        message: "No tienes vencimientos ni mantenimientos próximos. Te avisaremos aquí."
                    )
                } else {
                    List(items) { item in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text(item.title)
                                    .font(.headline)
                                Spacer()
                                StatusBadge(status: item.status)
                            }
                            Text("Placa \(item.plate)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            Text("Vence \(item.dueDate.formatted(date: .abbreviated, time: .omitted))")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Alertas")
            .task {
                items = await (try? UpcomingRemindersUseCase(repository: dependencies.vehicleRepository)()) ?? []
            }
        }
    }
}

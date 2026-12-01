//
//  VehicleDetailView.swift
//  TuMotor
//
//  Detalle de un vehículo: pico y placa del día, documentos y mantenimientos.
//

import SwiftUI

struct VehicleDetailView: View {
    @Environment(AppDependencies.self) private var dependencies
    @State private var viewModel: VehicleDetailViewModel?
    @State private var isShowingAddDocument = false
    @State private var isShowingAddMaintenance = false

    let vehicle: Vehicle

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                picoYPlacaCard
                documentsSection
                maintenanceSection
            }
            .padding()
        }
        .navigationTitle(vehicle.plate)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button {
                        isShowingAddDocument = true
                    } label: {
                        Label("Agregar documento", systemImage: "doc.badge.plus")
                    }
                    Button {
                        isShowingAddMaintenance = true
                    } label: {
                        Label("Registrar mantenimiento", systemImage: "wrench.and.screwdriver")
                    }
                } label: {
                    Image(systemName: "plus.circle")
                }
            }
        }
        .sheet(isPresented: $isShowingAddDocument) {
            AddDocumentView(vehicleID: vehicle.id, repository: dependencies.vehicleRepository) {
                Task { await viewModel?.load() }
            }
        }
        .sheet(isPresented: $isShowingAddMaintenance) {
            AddMaintenanceView(vehicle: vehicle, repository: dependencies.vehicleRepository) {
                Task { await viewModel?.load() }
            }
        }
        .task {
            if viewModel == nil {
                viewModel = VehicleDetailViewModel(vehicle: vehicle, repository: dependencies.vehicleRepository)
            }
            await viewModel?.load()
        }
    }

    private var picoYPlacaCard: some View {
        Card {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Label("Pico y placa hoy", systemImage: "car.2.fill")
                        .font(.subheadline.weight(.semibold))
                    Text(vehicle.city)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                StatusBadge(status: viewModel?.isRestrictedToday == true ? .expired : .valid)
            }
        }
    }

    private var documentsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Documentos")
                .font(.title3.bold())
            ForEach(viewModel?.documentsSorted ?? []) { document in
                DocumentRow(document: document)
            }
        }
    }

    private var maintenanceSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Mantenimientos")
                .font(.headline)
            ForEach(viewModel?.maintenanceRecords ?? []) { record in
                MaintenanceRow(record: record)
            }
        }
    }
}

//
//  VehiclesListView.swift
//  TuMotor
//
//  Lista de vehículos del usuario con estado vacío y acceso al detalle.
//

import SwiftUI

struct VehiclesListView: View {
    @Environment(AppDependencies.self) private var dependencies
    @State private var viewModel: VehiclesListViewModel?
    @State private var isShowingAddVehicle = false

    var body: some View {
        NavigationStack {
            Group {
                if let vehicles = viewModel?.sortedByPlate, !vehicles.isEmpty {
                    vehiclesList(vehicles)
                } else if viewModel?.isLoading == true {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    EmptyStateView(
                        systemImage: "car.front.waves.up",
                        title: "Sin vehículos",
                        message: "Agrega tu primer vehículo para llevar el control de documentos y mantenimientos.",
                        actionTitle: "Agregar vehículo"
                    ) {
                        isShowingAddVehicle = true
                    }
                }
            }
            .navigationTitle("Mis vehículos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingAddVehicle = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isShowingAddVehicle) {
                AddVehicleView(repository: dependencies.vehicleRepository) {
                    Task { await viewModel?.load() }
                }
            }
            .task {
                if viewModel == nil {
                    viewModel = VehiclesListViewModel(repository: dependencies.vehicleRepository)
                }
                await viewModel?.load()
            }
        }
    }

    private func vehiclesList(_ vehicles: [Vehicle]) -> some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(vehicles) { vehicle in
                    NavigationLink(value: vehicle) {
                        VehicleCard(vehicle: vehicle)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .navigationDestination(for: Vehicle.self) { vehicle in
            VehicleDetailView(vehicle: vehicle)
        }
    }
}

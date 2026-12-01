//
//  AddVehicleView.swift
//  TuMotor
//
//  Formulario de alta de vehículo (sheet). Al guardar, notifica con onSaved.
//

import SwiftUI

struct AddVehicleView: View {
    @Environment(\.dismiss) private var dismiss
    let repository: VehicleRepository
    var onSaved: () -> Void

    @State private var plate = ""
    @State private var brand = ""
    @State private var model = ""
    @State private var year = Calendar.current.component(.year, from: .now)
    @State private var colorName = ""
    @State private var odometerKm = 0
    @State private var city = PicoYPlacaRule.presets.first?.city ?? ""

    private var canSave: Bool {
        !plate.trimmingCharacters(in: .whitespaces).isEmpty
            && !brand.trimmingCharacters(in: .whitespaces).isEmpty
            && !model.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Vehículo") {
                    TextField("Placa", text: $plate)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                    TextField("Marca", text: $brand)
                    TextField("Modelo", text: $model)
                    Stepper("Año: \(String(year))", value: $year, in: 1950 ... 2100)
                    TextField("Color", text: $colorName)
                }

                Section("Kilometraje y ciudad") {
                    TextField("Kilometraje actual (km)", value: $odometerKm, format: .number)
                        .keyboardType(.numberPad)
                    Picker("Ciudad (pico y placa)", selection: $city) {
                        ForEach(PicoYPlacaRule.presets, id: \.city) { rule in
                            Text(rule.city).tag(rule.city)
                        }
                    }
                }

                Section {
                    PrimaryButton(title: "Guardar vehículo", systemImage: "checkmark") {
                        Task { await save() }
                    }
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                }
            }
            .navigationTitle("Nuevo vehículo")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
            }
        }
    }

    private func save() async {
        let vehicle = Vehicle(
            id: UUID(),
            plate: plate.trimmingCharacters(in: .whitespaces).uppercased(),
            brand: brand.trimmingCharacters(in: .whitespaces),
            model: model.trimmingCharacters(in: .whitespaces),
            year: year,
            colorName: colorName.trimmingCharacters(in: .whitespaces),
            odometerKm: max(0, odometerKm),
            city: city,
            createdAt: .now
        )
        do {
            try await SaveVehicleUseCase(repository: repository)(vehicle)
            onSaved()
            dismiss()
        } catch {
            // El formulario local no debería fallar; se descarta el sheet igualmente.
            dismiss()
        }
    }
}

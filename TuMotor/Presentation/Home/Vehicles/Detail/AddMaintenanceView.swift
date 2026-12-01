//
//  AddMaintenanceView.swift
//  TuMotor
//
//  Formulario de registro de mantenimiento (aceite, llantas, frenos, etc.).
//

import SwiftUI

struct AddMaintenanceView: View {
    @Environment(\.dismiss) private var dismiss
    let vehicle: Vehicle
    let repository: VehicleRepository
    var onSaved: () -> Void

    @State private var type: MaintenanceType = .oilChange
    @State private var performedAt = Date.now
    @State private var odometerKm = 0
    @State private var costText = ""
    @State private var workshopName = ""
    @State private var notes = ""
    @State private var hasNextDue = false
    @State private var nextDueDate = Calendar.current.date(byAdding: .month, value: 3, to: .now) ?? .now

    var body: some View {
        NavigationStack {
            Form {
                Section("Servicio") {
                    Picker("Tipo", selection: $type) {
                        ForEach(MaintenanceType.allCases, id: \.self) { type in
                            Label(type.displayName, systemImage: type.systemImage).tag(type)
                        }
                    }
                    DatePicker("Fecha", selection: $performedAt, displayedComponents: .date)
                    TextField("Kilometraje (km)", value: $odometerKm, format: .number)
                        .keyboardType(.numberPad)
                    TextField("Costo (opcional)", text: $costText)
                        .keyboardType(.decimalPad)
                    TextField("Taller (opcional)", text: $workshopName)
                }

                Section("Próximo servicio") {
                    Toggle("Programar próximo", isOn: $hasNextDue)
                    if hasNextDue {
                        DatePicker("Fecha estimada", selection: $nextDueDate, displayedComponents: .date)
                    }
                }

                Section {
                    PrimaryButton(title: "Guardar mantenimiento", systemImage: "checkmark") {
                        Task { await save() }
                    }
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                }
            }
            .navigationTitle("Nuevo mantenimiento")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
            }
        }
    }

    private var cost: Double? {
        Double(costText.replacingOccurrences(of: ",", with: "."))
    }

    private func save() async {
        let record = MaintenanceRecord(
            id: UUID(),
            type: type,
            performedAt: performedAt,
            odometerKm: max(0, odometerKm),
            cost: Double(costText.replacingOccurrences(of: ",", with: ".")),
            workshopName: workshopName.trimmingCharacters(in: .whitespaces),
            notes: "",
            nextDueDate: hasNextDue ? nextDueDate : nil,
            nextDueOdometerKm: nil
        )
        try? await repository.save(record, forVehicleID: vehicle.id)
        onSaved()
        dismiss()
    }
}

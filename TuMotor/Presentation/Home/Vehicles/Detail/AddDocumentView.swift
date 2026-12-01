//
//  AddDocumentView.swift
//  TuMotor
//
//  Formulario de alta de documento (SOAT, tarjeta de propiedad, licencia, etc.)
//  con selección de fotos desde la galería.
//

import PhotosUI
import SwiftUI

struct AddDocumentView: View {
    @Environment(\.dismiss) private var dismiss
    let vehicleID: UUID
    let repository: VehicleRepository
    var onSaved: () -> Void

    @State private var type: DocumentType = .soat
    @State private var documentNumber = ""
    @State private var hasExpiry = true
    @State private var expiresAt = Calendar.current.date(byAdding: .year, value: 1, to: .now) ?? .now
    @State private var selectedItems: [PhotosPickerItem] = []
    @State private var isSaving = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Documento") {
                    Picker("Tipo", selection: $type) {
                        ForEach(DocumentType.allCases, id: \.self) { type in
                            Label(type.displayName, systemImage: type.systemImage).tag(type)
                        }
                    }
                    TextField("Número", text: $documentNumber)
                }

                Section("Vencimiento") {
                    Toggle("Tiene fecha de vencimiento", isOn: $hasExpiry)
                    if hasExpiry {
                        DatePicker(
                            "Vence",
                            selection: $expiresAt,
                            displayedComponents: .date
                        )
                    }
                }

                Section("Fotos") {
                    PhotosPicker(
                        selection: $selectedItems,
                        maxSelectionCount: 4,
                        matching: .images
                    ) {
                        Label("Agregar fotos", systemImage: "photo.on.rectangle.angled")
                    }
                }

                Section {
                    PrimaryButton(title: "Guardar documento", systemImage: "checkmark", isLoading: isSaving) {
                        Task { await save() }
                    }
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                }
            }
            .navigationTitle("Nuevo documento")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
            }
        }
    }

    private func save() async {
        isSaving = true
        let storage = PhotoStorage()
        var fileNames: [String] = []
        for item in selectedItems {
            if let data = try? await item.loadTransferable(type: Data.self),
               let image = UIImage(data: data),
               let fileName = try? storage.save(image)
            {
                fileNames.append(fileName)
            }
        }

        let document = VehicleDocument(
            id: UUID(),
            type: type,
            documentNumber: documentNumber.trimmingCharacters(in: .whitespaces),
            issuedAt: nil,
            expiresAt: hasExpiry ? expiresAt : nil,
            photoFileNames: fileNames,
            notes: ""
        )
        try? await repository.save(document, forVehicleID: vehicleID)
        selectedItems = []
        isSaving = false
        onSaved()
        dismiss()
    }
}

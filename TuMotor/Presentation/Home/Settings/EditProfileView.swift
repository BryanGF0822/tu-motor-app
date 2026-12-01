//
//  EditProfileView.swift
//  TuMotor
//
//  Formulario de edición del perfil: foto, nombre, teléfono, cédula y dirección.
//

import PhotosUI
import SwiftUI

struct EditProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: ProfileViewModel
    @State private var selectedPhoto: PhotosPickerItem?

    init(accountID: String, repository: UserProfileRepository) {
        _viewModel = State(initialValue: ProfileViewModel(accountID: accountID, repository: repository))
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack {
                        Spacer()
                        profilePhotoPicker
                    }
                    .listRowBackground(Color.clear)
                }

                Section("Datos personales") {
                    TextField("Nombre completo", text: $viewModel.fullName)
                    TextField("Teléfono", text: $viewModel.phone)
                        .keyboardType(.phonePad)
                    TextField("Cédula / DNI", text: $viewModel.nationalID)
                        .keyboardType(.numberPad)
                    TextField("Dirección", text: $viewModel.address)
                }

                if let errorMessage = viewModel.errorMessage {
                    Section {
                        Text(errorMessage)
                            .font(.footnote)
                            .foregroundStyle(.red)
                    }
                }

                Section {
                    PrimaryButton(
                        title: "Guardar cambios",
                        systemImage: "checkmark",
                        isLoading: viewModel.isLoading
                    ) {
                        Task {
                            if await viewModel.save() {
                                dismiss()
                            }
                        }
                    }
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                }
            }
            .navigationTitle("Mi perfil")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
            }
            .task { await viewModel.load() }
            .onChange(of: selectedPhoto) { _, newValue in
                guard let newValue else { return }
                Task { await viewModel.updatePhoto(from: newValue) }
                selectedPhoto = nil
            }
        }
    }

    /// Iniciales a partir de un nombre escrito en el formulario.
    private func initials(from name: String) -> String {
        let words = name.split(separator: " ").map(String.init)
        let first = words.first?.first.map(String.init) ?? ""
        let last = words.count > 1 ? (words.last?.first.map(String.init) ?? "") : ""
        return (first + last).uppercased()
    }

    /// Avatar con foto, iniciales o placeholder, envuelto en PhotosPicker.
    @MainActor private var profilePhotoPicker: some View {
        let photoImage = viewModel.profile?.photoFileName.flatMap { PhotoStorage().load(fileName: $0) }
        let name = viewModel.fullName
        return PhotosPicker(selection: $selectedPhoto, matching: .images) {
            ZStack {
                if let photoImage {
                    Image(uiImage: photoImage)
                        .resizable()
                        .scaledToFill()
                } else if !name.isEmpty {
                    Text(initials(from: name))
                        .font(.title)
                        .foregroundStyle(.white)
                        .frame(width: 96, height: 96)
                        .background(Theme.indigo, in: Circle())
                } else {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 88))
                        .foregroundStyle(Theme.indigoSoft)
                }
            }
            .frame(width: 96, height: 96)
            .clipShape(Circle())
            .overlay(alignment: .bottomTrailing) {
                Image(systemName: "pencil.circle.fill")
                    .font(.title3)
                    .foregroundStyle(.white, Theme.indigo)
                    .background(Circle().fill(.white))
            }
        }
    }
}

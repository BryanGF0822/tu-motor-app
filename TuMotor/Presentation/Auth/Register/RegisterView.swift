//
//  RegisterView.swift
//  TuMotor
//

import SwiftUI

struct RegisterView: View {
    @State private var viewModel: RegisterViewModel

    init(session: SessionManager) {
        _viewModel = State(initialValue: RegisterViewModel(session: session))
    }

    var body: some View {
        Form {
            Section("Nueva cuenta") {
                TextField("Correo", text: $viewModel.email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                SecureField("Contraseña", text: $viewModel.password)
                    .textContentType(.newPassword)
                SecureField("Repetir contraseña", text: $viewModel.confirmPassword)
                    .textContentType(.newPassword)
            }

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.footnote)
            }

            Section {
                Button {
                    Task { await viewModel.register() }
                } label: {
                    if viewModel.isLoading {
                        ProgressView().frame(maxWidth: .infinity)
                    } else {
                        Text("Crear cuenta").frame(maxWidth: .infinity)
                    }
                }
                .disabled(!viewModel.canSubmit)
            }
        }
        .navigationTitle("Crear cuenta")
    }
}

//
//  LoginView.swift
//  TuMotor
//

import SwiftUI

struct LoginView: View {
    @State private var viewModel: LoginViewModel
    private let session: SessionManager

    init(session: SessionManager) {
        self.session = session
        _viewModel = State(initialValue: LoginViewModel(session: session))
    }

    var body: some View {
        Form {
            Section("Credenciales") {
                TextField("Correo", text: $viewModel.email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                SecureField("Contraseña", text: $viewModel.password)
                    .textContentType(.password)
            }

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.footnote)
            }

            Section {
                Button {
                    Task { await viewModel.signIn() }
                } label: {
                    if viewModel.isLoading {
                        ProgressView().frame(maxWidth: .infinity)
                    } else {
                        Text("Iniciar sesión").frame(maxWidth: .infinity)
                    }
                }
                .disabled(!viewModel.canSubmit)

                NavigationLink("¿No tienes cuenta? Crear una") {
                    RegisterView(session: session)
                }
            }
        }
        .navigationTitle("Iniciar sesión")
    }
}

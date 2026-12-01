//
//  AuthFlowView.swift
//  TuMotor
//
//  Contenedor de navegación del flujo no autenticado: Login (raíz) → Registro.
//

import SwiftUI

struct AuthFlowView: View {
    let session: SessionManager

    var body: some View {
        NavigationStack {
            LoginView(session: session)
        }
    }
}

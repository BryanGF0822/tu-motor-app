//
//  SettingsView.swift
//  TuMotor
//
//  Ajustes: perfil del usuario, cuenta y cierre de sesión. Ampliable
//  (notificaciones, respaldo, etc.).
//

import SwiftUI

struct SettingsView: View {
    @Environment(SessionManager.self) private var session
    @Environment(AppDependencies.self) private var dependencies
    let user: UserAccount

    @State private var profile: UserProfile?
    @State private var isShowingEditProfile = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Button {
                        isShowingEditProfile = true
                    } label: {
                        HStack(spacing: 14) {
                            avatar
                            VStack(alignment: .leading, spacing: 4) {
                                Text(profile?.fullName.isEmpty == false ? profile?
                                    .fullName ?? "" : "Completa tu perfil")
                                    .font(.headline)
                                    .foregroundStyle(.primary)
                                Text(user.email)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundStyle(.tertiary)
                        }
                        .padding(.vertical, 4)
                    }
                }

                Section("Cuenta") {
                    LabeledContent("Correo", value: user.email)
                }

                Section {
                    Button(role: .destructive) {
                        Task { await session.logOut() }
                    } label: {
                        Text("Cerrar sesión")
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .navigationTitle("Ajustes")
            .task { await loadProfile() }
            .sheet(isPresented: $isShowingEditProfile) {
                EditProfileView(accountID: user.id, repository: dependencies.userProfileRepository)
            }
        }
    }

    private var avatar: some View {
        ZStack {
            if let photoFileName = profile?.photoFileName,
               let image = PhotoStorage().load(fileName: photoFileName)
            {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 44))
                    .foregroundStyle(Theme.indigoSoft)
            }
        }
        .frame(width: 48, height: 48)
        .clipShape(Circle())
    }

    private func loadProfile() async {
        do {
            profile = try await FetchUserProfileUseCase(
                repository: dependencies.userProfileRepository
            )(id: user.id)
        } catch {
            profile = nil
        }
    }
}

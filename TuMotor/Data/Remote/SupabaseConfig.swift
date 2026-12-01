//
//  SupabaseConfig.swift
//  TuMotor
//
//  Lee la URL y la clave pública de Supabase desde `App/Secrets.plist` (gitignored).
//  Plantilla en `Config/Secrets.example.plist`. Si falta o tiene placeholders, devuelve nil
//  y el composition root cae al `FakeAuthRepository`.
//

import Foundation

nonisolated struct SupabaseConfig {
    let url: URL
    let publishableKey: String

    private static let fileName = "Secrets"
    private static let urlKey = "SUPABASE_URL"
    private static let publishableKeyKey = "SUPABASE_PUBLISHABLE_KEY"
    private static let placeholderMarkers = ["TU-PROYECTO", "PEGA_AQUI"]

    static func load(from bundle: Bundle = .main) -> SupabaseConfig? {
        guard
            let fileURL = bundle.url(forResource: fileName, withExtension: "plist"),
            let data = try? Data(contentsOf: fileURL),
            let values = try? PropertyListDecoder().decode([String: String].self, from: data),
            let rawURL = values[urlKey], let url = URL(string: rawURL), url.host() != nil,
            let key = values[publishableKeyKey], !key.isEmpty
        else { return nil }

        let isPlaceholder = placeholderMarkers.contains { rawURL.contains($0) || key.contains($0) }
        return isPlaceholder ? nil : SupabaseConfig(url: url, publishableKey: key)
    }
}

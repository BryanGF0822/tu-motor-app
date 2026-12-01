# App

Punto de entrada y composición (composition root).

- **TuMotorApp.swift** — `@main`. Configura el `ModelContainer` de SwiftData y la escena raíz.
- **AppDependencies.swift** — Composition root: crea el `SupabaseClient`, los repositorios, los casos de uso
  y el `SessionManager`. Único sitio donde Data (concreto) se conecta con Domain (abstracto).
- **Secrets.plist** — *gitignored*. URL y clave pública de Supabase (plantilla en `Config/Secrets.example.plist`).

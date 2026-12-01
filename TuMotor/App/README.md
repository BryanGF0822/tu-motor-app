# App

Punto de entrada y composición (composition root).

- **TuMotorApp.swift** — `@main`. Configura el `ModelContainer` de SwiftData y la escena raíz.
- **DIContainer** (pendiente) — Ensambla repositorios + casos de uso y los inyecta a los ViewModels.
  Es el único sitio donde las capas concretas (Data) se conectan con las abstractas (Domain).

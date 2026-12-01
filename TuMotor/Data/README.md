# Data

Implementa los protocolos de repositorio definidos en `Domain/Repositories`.
Traduce entre modelos de persistencia/red y las entidades del dominio.

- **Local/** — Modelos `@Model` de **SwiftData** (fuente de verdad · offline-first).
- **Remote/** — Integración con **Supabase**: `SupabaseConfig` (lee `App/Secrets.plist`) y
  `SupabaseAuthRepository` (Auth email + contraseña). Aquí irán los DTOs `Codable` de la sync.
- **Repositories/** — Implementaciones concretas (`VehicleRepositoryImpl`) que combinan Local + Remote.

## Estrategia de sync (SwiftData como fuente de verdad)

1. La app **siempre** lee y escribe contra SwiftData (Local). La UI nunca espera a la red.
2. Cada repositorio expone datos desde SwiftData y encola cambios pendientes de subir.
3. Un `SyncService` sube cambios locales a Supabase y baja los remotos en segundo plano,
   resolviendo conflictos (p. ej. last-write-wins con `updatedAt`).

Mapea siempre: `SwiftData @Model` ⇄ `Domain.Entity` ⇄ `Supabase DTO`. No filtres modelos de Data hacia el dominio.

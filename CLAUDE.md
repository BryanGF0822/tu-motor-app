# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

# TuMotor

App iOS nativa (SwiftUI). Proyecto personal de Bryan.

## Stack

- **Xcode 26 · Swift 6.2** · deployment target **iOS 26**.
- **SwiftUI** para la UI.
- **SwiftData** para persistencia local (**fuente de verdad · offline-first**).
- **Supabase** como backend (`supabase-swift` 2.x por SPM, producto `Supabase`). Hoy solo **Auth**
  (email + contraseña); la sync de datos está pendiente (ver Roadmap).
- Concurrencia: `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor` y approachable concurrency activados
  (todo es `@MainActor` por defecto salvo lo marcado `nonisolated`, `actor` o `Sendable`).

## Arquitectura: MVVM + Clean Architecture

Flujo de dependencias hacia dentro: `Presentation → Domain ← Data`. El dominio no depende de nada.

```
TuMotor/
├── App/            Entry point (@main) + composition root (AppDependencies).
├── Presentation/   MVVM. Una carpeta por feature: View (SwiftUI) + ViewModel (@Observable @MainActor).
├── Domain/         Swift puro. Entities, Repositories (protocolos), UseCases. No importa SwiftData/SwiftUI/Supabase.
├── Data/           Implementaciones. Local (SwiftData @Model), Remote (Supabase DTOs), Repositories (impls).
└── Core/           Transversal: Extensions, DesignSystem.
```

Cada carpeta tiene un `README.md` con su responsabilidad detallada (excluidos del target vía
`membershipExceptions` en el `.pbxproj` para que no se empaqueten como recursos).

### Reglas de capas
- **View**: solo presentación; habla únicamente con su ViewModel.
- **ViewModel**: `@Observable @MainActor`; guarda estado de formulario e invoca acciones. No importa SwiftData ni Supabase.
- **UseCase**: una acción de negocio (`struct` con `callAsFunction`); recibe repositorios por **protocolo** (DI).
- **Repository**: protocolo en `Domain`, implementación en `Data`. Mapea `@Model` ⇄ `Entity` ⇄ `DTO`.
- El dominio nunca conoce detalles de framework. No filtres `@Model` de SwiftData hacia arriba.

### Cómo se conecta todo (patrón de referencia: el flujo de auth)
La composición y el estado de app se resuelven así — replica este patrón al añadir features:

1. **`App/AppDependencies.swift`** (composition root): único sitio donde se eligen implementaciones
   concretas. Construye el `SupabaseClient` (si hay secretos), los repositorios, los UseCases y el
   `SessionManager`. Si `App/Secrets.plist` falta o tiene placeholders, cae a `FakeAuthRepository`.
2. **`Presentation/Root/SessionManager.swift`** (`@Observable @MainActor`): estado global de sesión con
   una máquina de estados `AppPhase { .splash, .unauthenticated, .authenticated(UserAccount) }`. Orquesta
   los UseCases y expone métodos de intención (`bootstrap`, `signIn`, `register`, `logOut`).
3. **`Presentation/Root/AppRootView.swift`**: hace `switch` sobre `session.phase` para elegir la pantalla raíz.
4. Se inyecta con `.environment(dependencies.sessionManager)` en `TuMotorApp` y se lee con
   `@Environment(SessionManager.self)`. Cuando un ViewModel necesita una dependencia que vive en el
   Environment, el **padre** (que sí tiene acceso) la pasa por el `init` de la vista, que crea el VM con
   `_viewModel = State(initialValue: ...)`.

### Concurrencia (gotcha frecuente)
Por `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor`, dentro de un `actor` los métodos/propiedades `static`
heredan aislamiento `MainActor` y no se pueden llamar desde el contexto del actor (warning ahora, error en
Swift 6). Márcalos `nonisolated` si son puros (ver `Data/Repositories/FakeAuthRepository.swift`).

### Sync (SwiftData como fuente de verdad)
La UI siempre lee/escribe en SwiftData; un `SyncService` (pendiente) sube/baja cambios a Supabase en
segundo plano, con resolución de conflictos (p. ej. last-write-wins por `updatedAt`).

### Secretos de Supabase
- `TuMotor/App/Secrets.plist` (**gitignored**) con `SUPABASE_URL` y `SUPABASE_PUBLISHABLE_KEY`; lo lee
  `Data/Remote/SupabaseConfig`. Al estar en el grupo sincronizado se empaqueta solo.
- Plantilla versionada en `Config/Secrets.example.plist` (fuera del target). En un clon nuevo: copiarla a
  `TuMotor/App/Secrets.plist` y rellenarla.
- Solo la clave **pública** (publishable/anon). Nunca la `secret`/`service_role`: la seguridad de datos
  depende de **RLS** en cada tabla.

## Proyecto Xcode
- Usa **grupos sincronizados con el sistema de archivos** (`PBXFileSystemSynchronizedRootGroup`):
  **crear/mover archivos en disco basta**, no hay que editar el `.pbxproj` para archivos `.swift`.
  Excepción: archivos no-código que no deben empaquetarse (docs, etc.) requieren `membershipExceptions`.
- Bundle ID: `com.XanderDev.TuMotor`.

## Comandos

> **Simulador**: el deployment target es **iOS 26**, así que hay que usar un simulador **iOS 26** (p. ej.
> iPhone 17 Pro). Un iPhone 16 sobre iOS 18 lo rechaza `xcodebuild` ("Unable to find a destination").

Build (sin instalar):
```bash
set -o pipefail
xcodebuild -project TuMotor.xcodeproj -scheme TuMotor \
  -destination 'generic/platform=iOS Simulator' -configuration Debug build 2>&1 | xcbeautify --quiet
```

Tests (todos):
```bash
xcodebuild -project TuMotor.xcodeproj -scheme TuMotor \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' test 2>&1 | xcbeautify
```

Un solo test / clase:
```bash
xcodebuild ... test -only-testing:TuMotorTests/MiClaseDeTest/miMetodoDeTest
```

Ejecutar en el simulador (build → install → launch → captura):
```bash
DEV=$(xcrun simctl list devices booted | grep -oE "[0-9A-F-]{36}" | head -1)   # o arranca uno iOS 26
xcodebuild -project TuMotor.xcodeproj -scheme TuMotor \
  -destination "platform=iOS Simulator,id=$DEV" -configuration Debug \
  -derivedDataPath /tmp/tumotor_dd build 2>&1 | xcbeautify --quiet
xcrun simctl install "$DEV" /tmp/tumotor_dd/Build/Products/Debug-iphonesimulator/TuMotor.app
xcrun simctl launch "$DEV" com.XanderDev.TuMotor
xcrun simctl io "$DEV" screenshot /tmp/shot.png
```

Calidad de código (ejecutar antes de dar por terminado un cambio):
```bash
swiftformat .     # formatea (config en .swiftformat)
swiftlint         # lint (config en .swiftlint.yml)
```

## Convenciones
- Sigue el estilo de `.swiftlint.yml` / `.swiftformat` (indent 4, línea ≤120).
- Evita `force unwrapping` (`!`) — hay regla de lint; usa `guard`/`if let`.
- Entities del dominio son `struct`; modelos de persistencia son `final class @Model`.
- Un tipo por archivo; nombra el archivo como el tipo.

## Roadmap
Hecho:
- **Git** — repo en GitHub (`BryanGF0822/tu-motor-app`), rama `main`. `.gitignore` excluye `xcuserdata`,
  `DerivedData`, `AGENTS.md`, `.claude/settings.local.json` y `TuMotor/App/Secrets.plist`.
- **Supabase Auth** — proyecto `tu-motor` (East US). `SupabaseAuthRepository` en `Data/Remote/` mapea errores
  del SDK a `AuthError`; sesión persistida en Keychain por el SDK; offline usa la sesión local.
- **Datos locales** — `VehicleModel`, `VehicleDocumentModel`, `MaintenanceRecordModel`, `UserProfileModel`
  en SwiftData, con repositorios `Local*Repository`.

Pendiente:
1. **Sync** — `SyncService` offline-first que sube/baja vehículos, documentos y mantenimientos a Supabase.
2. **Tests** — hoy solo existen las plantillas de Xcode.
3. **Antes de publicar** — reactivar *Confirm email* en Supabase (Authentication → Sign In / Providers) y
   añadir el deep link de confirmación; hoy está desactivado para desarrollo.

# Domain

Capa **más interna** de Clean Architecture. No depende de nada (ni SwiftUI, ni SwiftData, ni Supabase).
Es Swift puro y comprobable en aislamiento.

- **Entities/** — Modelos de negocio puros (`struct`). NO son `@Model` de SwiftData ni DTOs de Supabase.
- **Repositories/** — *Protocolos* (interfaces) que define el dominio y que la capa Data implementa.
- **UseCases/** — Reglas de negocio de la app. Un caso de uso = una acción (`AddVehicleUseCase`, etc.).
  Reciben repositorios por protocolo (inyección de dependencias).

Regla de oro: el dominio **no importa** `SwiftData`, `SwiftUI` ni el SDK de Supabase.

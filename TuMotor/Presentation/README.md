# Presentation

Capa de UI con **MVVM**. Una carpeta por feature.

- **View** (`SwiftUI`) — Solo presentación. No conoce SwiftData ni Supabase; habla con su ViewModel.
- **ViewModel** — `@Observable` `@MainActor`. Contiene el estado de la vista e invoca **UseCases** del dominio.
  No importa `SwiftData` ni el SDK de Supabase directamente.

```
Presentation/
  Root/            ← contenedor raíz de navegación
  <Feature>/
    <Feature>View.swift
    <Feature>ViewModel.swift
```

> Nota: `Root/ContentView.swift` es aún la vista de la plantilla (usa `@Query` directamente).
> Se refactorizará a MVVM (View + ViewModel + UseCase) al construir la primera feature real.

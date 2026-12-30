import SwiftUI

/// Punto de entrada de la app.
///
/// Por ahora solo monta la navegación principal. En la Fase 1 aquí se
/// configura Firebase (según `AppEnvironment.current`) y se decide si el
/// usuario ve la bienvenida o entra directo a su Inicio.
@main
struct RepublicFitApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .tint(Theme.accent)
        }
    }
}

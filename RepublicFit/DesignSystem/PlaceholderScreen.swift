import SwiftUI

/// Pantalla temporal para las pestañas que todavía no construimos.
/// Cada fase la va reemplazando por la pantalla real.
struct PlaceholderScreen: View {
    let title: String
    let systemImage: String
    let message: String
    let phase: String

    var body: some View {
        NavigationStack {
            ContentUnavailableView {
                Label(title, systemImage: systemImage)
            } description: {
                Text(message)
            } actions: {
                Text(phase)
                    .font(.rfCaption)
                    .foregroundStyle(Theme.accent)
            }
            .navigationTitle(title)
        }
    }
}

#Preview {
    PlaceholderScreen(
        title: "Tienda",
        systemImage: "bag.fill",
        message: "Aquí va el catálogo.",
        phase: "Fase 2"
    )
}

import SwiftUI

/// Tienda: catálogo, filtros y búsqueda. Se construye en la Fase 2.
struct StoreView: View {
    var body: some View {
        PlaceholderScreen(
            title: "Tienda",
            systemImage: "bag.fill",
            message: "Aquí va el catálogo con filtros por categoría y marca.",
            phase: "Llega en la Fase 2"
        )
    }
}

#Preview {
    StoreView()
}

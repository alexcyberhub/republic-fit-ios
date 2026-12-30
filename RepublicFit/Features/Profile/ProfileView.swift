import SwiftUI

/// Perfil: cuenta, direcciones, pedidos y eliminar cuenta. Se construye en la
/// Fase 1; los pedidos llegan en la Fase 3.
struct ProfileView: View {
    var body: some View {
        PlaceholderScreen(
            title: "Perfil",
            systemImage: "person.crop.circle.fill",
            message: "Aquí van tu cuenta, tus direcciones y tus pedidos.",
            phase: "Llega en la Fase 1"
        )
    }
}

#Preview {
    ProfileView()
}

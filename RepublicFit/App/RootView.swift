import SwiftUI

/// Las cuatro pestañas de la app: Inicio, Tienda, Entrenar y Perfil.
///
/// Usamos el `TabView` estándar del sistema a propósito: en iOS 26 y
/// posteriores toma el material Liquid Glass sin código extra, y en iOS 18
/// se ve con el diseño anterior sin romperse.
struct RootView: View {
    @State private var selection: AppTab = .home

    var body: some View {
        TabView(selection: $selection) {
            Tab("Inicio", systemImage: "house.fill", value: AppTab.home) {
                HomeView()
            }
            Tab("Tienda", systemImage: "bag.fill", value: AppTab.store) {
                StoreView()
            }
            Tab("Entrenar", systemImage: "dumbbell.fill", value: AppTab.training) {
                TrainingView()
            }
            Tab("Perfil", systemImage: "person.crop.circle.fill", value: AppTab.profile) {
                ProfileView()
            }
        }
    }
}

enum AppTab: Hashable {
    case home
    case store
    case training
    case profile
}

#Preview {
    RootView()
        .tint(Theme.accent)
}

import SwiftUI

/// Entrenar: cuestionario, plan recomendado y sesiones. Llega con los planes
/// de rutina, en la primera gran actualización después del lanzamiento.
struct TrainingView: View {
    var body: some View {
        PlaceholderScreen(
            title: "Entrenar",
            systemImage: "dumbbell.fill",
            message: "Aquí vas a encontrar tu plan de rutina según tu nivel.",
            phase: "Llega en la Fase 9"
        )
    }
}

#Preview {
    TrainingView()
}

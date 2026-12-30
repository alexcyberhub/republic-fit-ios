import SwiftUI

/// Inicio. En la Fase 2 se arma con los productos según el objetivo del
/// cliente; por ahora muestra la marca y en qué entorno estás.
struct HomeView: View {
    private let environment = AppEnvironment.current

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Theme.Spacing.l) {
                    VStack(alignment: .leading, spacing: Theme.Spacing.s) {
                        Text("Republic Fit")
                            .font(.rfLargeTitle)
                        Text("Stronger Together")
                            .font(.rfHeadline)
                            .foregroundStyle(Theme.accent)
                    }

                    Text("Aquí vas a ver tus productos y tu plan, armados según tu objetivo.")
                        .font(.rfBody)
                        .foregroundStyle(Theme.textSecondary)

                    Button {
                    } label: {
                        Text("Ver la tienda")
                            .frame(maxWidth: .infinity)
                            .foregroundStyle(Theme.onAccent)
                    }
                    .primaryButton()
                    .disabled(true)

                    if environment.isDev {
                        EnvironmentBadge(environment: environment)
                    }
                }
                .padding(Theme.Spacing.m)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(Theme.background)
        }
    }
}

/// Etiqueta que solo aparece en Dev, para no confundir la app de pruebas
/// con la real.
private struct EnvironmentBadge: View {
    let environment: AppEnvironment

    var body: some View {
        Text("Entorno: \(environment.rawValue.uppercased())")
            .font(.rfCaption.weight(.semibold))
            .padding(.horizontal, Theme.Spacing.s)
            .padding(.vertical, Theme.Spacing.xs)
            .background(Theme.surface, in: Capsule())
    }
}

#Preview {
    HomeView()
        .tint(Theme.accent)
}

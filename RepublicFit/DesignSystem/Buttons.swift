import SwiftUI

/// Botón principal de una pantalla (por ejemplo "Pagar" o "Continuar").
///
/// En iOS 26 y posteriores usa el estilo de vidrio destacado de Apple
/// (`.glassProminent`). En iOS 18 cae a un botón relleno normal. Por eso la
/// app no necesita dibujar efectos de vidrio a mano.
///
/// Uso:
/// ```swift
/// Button("Continuar") { ... }
///     .primaryButton()
/// ```
struct PrimaryButtonModifier: ViewModifier {
    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content
                .buttonStyle(.glassProminent)
                .controlSize(.large)
                .tint(Theme.accent)
        } else {
            content
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .tint(Theme.accent)
        }
    }
}

/// Botón secundario, para la opción discreta junto a la principal
/// (por ejemplo "Explorar primero").
struct SecondaryButtonModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .buttonStyle(.borderless)
            .font(.rfBody)
            .foregroundStyle(Theme.textSecondary)
    }
}

extension View {
    func primaryButton() -> some View {
        modifier(PrimaryButtonModifier())
    }

    func secondaryButton() -> some View {
        modifier(SecondaryButtonModifier())
    }
}

#Preview {
    VStack(spacing: Theme.Spacing.m) {
        Button {
        } label: {
            Text("Continuar")
                .frame(maxWidth: .infinity)
                .foregroundStyle(Theme.onAccent)
        }
        .primaryButton()

        Button("Explorar primero") {}
            .secondaryButton()
    }
    .padding()
}

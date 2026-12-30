import SwiftUI

/// Colores, tipografía y medidas de la marca en un solo lugar.
///
/// Regla de la casa: el verde lima es el único color de acento. Se usa para
/// la acción principal de cada pantalla, los precios y el estado del pedido.
/// Todo lo demás vive en negro, blanco y grises del sistema.
enum Theme {
    // MARK: Colores

    /// Verde lima de la marca. Viene de `AccentColor` en Assets.
    /// Valor provisional #C6FF00: cámbialo ahí por el hex exacto del logo.
    static let accent = Color("AccentColor")

    /// Fondo de la app.
    static let background = Color.black

    /// Fondo de tarjetas y secciones sobre el negro.
    static let surface = Color(white: 0.1)

    /// Texto principal y secundario. Usamos los del sistema para que respeten
    /// el modo de alto contraste y la accesibilidad.
    static let textPrimary = Color.primary
    static let textSecondary = Color.secondary

    /// Texto que va encima del verde lima.
    static let onAccent = Color.black

    // MARK: Medidas

    enum Spacing {
        static let xs: CGFloat = 4
        static let s: CGFloat = 8
        static let m: CGFloat = 16
        static let l: CGFloat = 24
        static let xl: CGFloat = 32
    }

    enum Radius {
        static let card: CGFloat = 20
        static let control: CGFloat = 14
    }
}

// MARK: Tipografía

/// Estilos de texto. Todos salen de los estilos del sistema, así que crecen
/// con Dynamic Type (texto grande en Ajustes) sin hacer nada extra.
/// La tipografía de la marca se agregará solo para títulos.
extension Font {
    static let rfLargeTitle = Font.largeTitle.weight(.bold)
    static let rfTitle = Font.title2.weight(.semibold)
    static let rfHeadline = Font.headline
    static let rfBody = Font.body
    static let rfCaption = Font.caption
    static let rfPrice = Font.title3.weight(.bold).monospacedDigit()
}

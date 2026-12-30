import Foundation

/// El entorno en el que corre la app.
///
/// - `dev`: configuración Debug. Se instala como "RF Dev" con su propio
///   identificador (`mx.com.republicfit.app.dev`) y apunta al proyecto de
///   Firebase de pruebas. Puedes tenerla junto a la app real en el mismo iPhone.
/// - `prod`: configuración Release. Es la que se sube a TestFlight y a la
///   App Store, y apunta al proyecto de Firebase real.
///
/// La bandera `DEV` se define en los ajustes de compilación de Debug
/// (`SWIFT_ACTIVE_COMPILATION_CONDITIONS`), así que no hay que cambiar nada
/// a mano para pasar de un entorno a otro.
enum AppEnvironment: String, Sendable {
    case dev
    case prod

    static let current: AppEnvironment = {
        #if DEV
        return .dev
        #else
        return .prod
        #endif
    }()

    /// Nombre del archivo de configuración de Firebase para este entorno.
    /// Los archivos se agregan en la Fase 0, cuando existan los proyectos
    /// `republicfit-dev` y `republicfit-prod`.
    var firebaseConfigFileName: String {
        switch self {
        case .dev: "GoogleService-Info-Dev"
        case .prod: "GoogleService-Info-Prod"
        }
    }

    var isDev: Bool { self == .dev }
}

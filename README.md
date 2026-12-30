# Republic Fit para iOS

App nativa de Republic Fit: tienda de suplementos, bebidas y ropa, con pagos por Stripe y, después del lanzamiento, planes de rutina por nivel.

El plan completo, por fases, está en el Doc "Plan para construir la app iOS de Republic Fit".

## Cómo abrirla

1. Clona el repo y abre `RepublicFit.xcodeproj` con Xcode 27.
2. En el proyecto, pestaña **Signing & Capabilities**, elige tu equipo en **Team**. Mientras no tengas Apple Developer, sirve tu cuenta de Apple personal.
3. Elige tu iPhone o un simulador y dale **Run** (⌘R).

## Entornos

| Configuración | Se llama en el iPhone | Bundle ID | Firebase |
| --- | --- | --- | --- |
| Debug (Dev) | RF Dev | `mx.com.republicfit.app.dev` | proyecto de pruebas |
| Release (Prod) | Republic Fit | `mx.com.republicfit.app` | proyecto real |

Run usa Debug, así que siempre pruebas contra Dev. Archive (TestFlight y App Store) usa Release. Como tienen distinto Bundle ID, puedes tener las dos apps instaladas al mismo tiempo.

En el código, `AppEnvironment.current` dice en cuál estás.

## Estructura

```
RepublicFit/                 Código de la app (Xcode toma todo lo que esté aquí)
  App/                       Arranque, entorno y las 4 pestañas
  DesignSystem/              Colores, tipografía, botones: la marca en un solo lugar
  Features/                  Una carpeta por parte de la app
    Home/  Store/  Training/  Profile/
  Assets.xcassets            Ícono y color de acento (verde lima)
backend/                     Firebase: reglas de seguridad y Cloud Functions
  firestore.rules            Todo cerrado por ahora; cada fase abre lo suyo
  storage.rules
  functions/                 TypeScript. Aquí vive todo lo que toca dinero o estados
```

Las carpetas dentro de `RepublicFit/` están sincronizadas con Xcode: si agregas un archivo `.swift` en la carpeta, Xcode lo compila sin que tengas que arrastrarlo al proyecto.

## Reglas de la casa

- La app nunca decide un precio, un total ni si algo está pagado. Eso lo hacen las Cloud Functions.
- El verde lima es el único color de acento.
- Componentes estándar de SwiftUI, para que en iOS 26+ tomen Liquid Glass solos.
- Ninguna llave secreta (Stripe, APNs) entra al repo.

## Requisitos

- iOS 18 o posterior, solo iPhone.
- Swift 6 con concurrencia estricta; todo corre en el hilo principal salvo que se diga lo contrario.
- Para el backend: Node 22 y Firebase CLI.

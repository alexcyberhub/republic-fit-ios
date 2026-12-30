/**
 * Cloud Functions de Republic Fit.
 *
 * Aquí vive todo lo que toca dinero, precios o estados de pedido:
 * la app nunca decide eso por su cuenta. Cada fase agrega sus funciones:
 *
 * - Fase 3: crearPedido (valida stock, recalcula precios, genera el código)
 * - Fase 4: crearPago y el webhook de Stripe
 * - Fase 5: avisos a socios y clientes
 * - Fase 9: recomendarPlan y la verificación de compras de Apple
 */
import { setGlobalOptions } from "firebase-functions/v2";
import { initializeApp } from "firebase-admin/app";

initializeApp();

// Límite de instancias por función: frena un gasto inesperado mientras
// crecemos. Se sube cuando el tráfico real lo pida.
setGlobalOptions({ region: "us-central1", maxInstances: 10 });

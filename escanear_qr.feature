Feature: Escanear QR para cerrar intercambio
  Como participante,
  quiero escanear el QR del objeto
  para registrar el traspaso y actualizar la trazabilidad.

  Scenario: Cierre exitoso
    Given que ambos participantes escanearon el QR del objeto
    When ambos confirman el intercambio
    Then se registra el evento y el propietario cambia correctamente

  Scenario: Cancelación de cierre
    Given que uno de los participantes cancela el proceso
    When se intenta finalizar el intercambio
    Then el sistema no registra el cierre y mantiene el estado anterior

  Scenario: Error al escanear QR
    Given que intento escanear en condiciones de baja iluminación
    When el escaneo falla
    Then el sistema muestra opción para ingresar código alfanumérico manualmente

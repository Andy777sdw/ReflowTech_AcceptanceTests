Feature: Varios objetos en un mismo intercambio
  Como usuarios,
  queremos agrupar varios objetos en un solo intercambio,
  para simplificar el cierre y la trazabilidad conjunta de los artículos involucrados.

  Scenario: Cierre con múltiples objetos
    Given que el usuario agregó tres objetos a la misma propuesta de intercambio
    When ambos participantes confirman el cierre mediante QR o código alfanumérico
    Then el sistema registra un único evento de cierre
    And actualiza el estado de los tres objetos a "Intercambiado"
    And el historial del intercambio muestra los tres objetos involucrados

  Scenario: Eliminar objeto de intercambio múltiple
    Given que el usuario agregó cuatro objetos a una propuesta de intercambio
    When decide quitar uno antes de confirmar
    Then el sistema actualiza la propuesta manteniendo solo los tres objetos restantes
    And permite continuar el proceso de intercambio con los objetos seleccionados

  Scenario: Límite de objetos por intercambio
    Given que el usuario intenta agregar más de diez objetos a una misma propuesta
    When supera el límite establecido
    Then el sistema muestra un mensaje de advertencia indicando el máximo permitido
    And sugiere dividir los objetos en múltiples intercambios separados

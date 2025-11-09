Feature: Cierre offline mediante código alfanumérico
  Como participante,
  quiero cerrar el intercambio offline ingresando un código alfanumérico del objeto,
  para poder completar el proceso incluso sin cámara o sin conexión a internet.

  Scenario: Cierre de intercambio offline
    Given que no hay conexión a internet disponible
    When ambos participantes ingresan el código alfanumérico del objeto y confirman el cierre
    Then el sistema registra la acción como pendiente de sincronización
    And el cierre se sincroniza automáticamente una vez que se restablece la conexión

  Scenario: Código incorrecto
    Given que el usuario ingresa un código alfanumérico manualmente
    When el código no coincide con el identificador del objeto
    Then el sistema muestra un mensaje de error
    And se reduce el contador de intentos restantes (máximo de 3 intentos permitidos)

  Scenario: Cola de sincronización múltiple
    Given que el usuario realizó varios cierres de intercambio en modo offline
    When la conexión a internet se restablece
    Then el sistema muestra el progreso de sincronización de cada cierre pendiente
    And actualiza el estado de los intercambios una vez completada la sincronización

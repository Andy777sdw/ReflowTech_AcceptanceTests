Feature: Historial y sugerencias de búsqueda
  Como usuario,
  quiero ver mis búsquedas recientes y recibir sugerencias,
  para repetirlas rápidamente sin tener que escribir nuevamente los filtros.

  Scenario: Repetir búsqueda reciente
    Given que el usuario tiene búsquedas previas registradas, incluyendo "bicicleta"
    When selecciona la sugerencia "bicicleta" en la barra de búsqueda
    Then el sistema aplica los mismos filtros usados en la búsqueda anterior
    And muestra los resultados correspondientes de forma inmediata

  Scenario: Desactivar historial
    Given que el usuario no desea que sus búsquedas sean guardadas
    When desactiva la opción de "Guardar historial de búsqueda" en ajustes
    Then el sistema deja de registrar futuras búsquedas
    And muestra un mensaje de confirmación indicando que el historial está desactivado

  Scenario: Búsqueda por voz
    Given que el usuario activa la opción de búsqueda por voz
    When pronuncia un término de búsqueda
    Then el sistema ejecuta la búsqueda con ese término
    And añade la búsqueda al historial si la función de registro está activa

  Scenario: Borrar historial completo
    Given que el usuario tiene un historial de búsquedas almacenado
    When presiona la opción "Borrar historial"
    Then el sistema elimina todas las búsquedas previas
    And confirma la acción con un mensaje de éxito

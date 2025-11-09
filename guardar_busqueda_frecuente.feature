Feature: Guardar búsquedas frecuentes
  Como usuario,
  quiero guardar mis búsquedas frecuentes,
  para repetirlas fácilmente sin tener que reconfigurar los filtros.

  Scenario: Guardar una búsqueda
    Given que el usuario aplica filtros de búsqueda (categoría, ubicación, radio, etiquetas y ordenamiento)
    When selecciona la opción "Guardar búsqueda" y asigna un nombre
    Then la búsqueda se almacena correctamente en la lista de búsquedas frecuentes
    And los filtros aplicados quedan asociados a esa búsqueda

  Scenario: Acceso a búsqueda guardada
    Given que el usuario tiene al menos una búsqueda guardada en su perfil
    When selecciona una búsqueda de la lista de búsquedas frecuentes
    Then el sistema aplica automáticamente todos los filtros guardados
    And muestra los resultados correspondientes

  Scenario: Límite de búsquedas
    Given que el usuario ya tiene 10 búsquedas guardadas
    When intenta guardar una nueva búsqueda
    Then el sistema muestra un mensaje indicando que alcanzó el límite máximo
    And ofrece eliminar una búsqueda existente antes de guardar la nueva

  Scenario: Sincronización entre dispositivos
    Given que el usuario inició sesión en múltiples dispositivos
    When guarda o elimina una búsqueda frecuente en uno de ellos
    Then los cambios se sincronizan automáticamente en todos los dispositivos asociados

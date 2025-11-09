Feature: Favoritos y listas personalizadas
  Como usuario,
  quiero guardar objetos en Favoritos y organizarlos en listas personalizadas,
  para decidir más adelante cuáles intercambiar o contactar.

  Scenario: Guardar objeto en Favoritos
    Given que el usuario visualiza una publicación en el feed
    When selecciona el botón "Guardar"
    Then el objeto se agrega automáticamente a la lista de Favoritos por defecto
    And el sistema confirma la acción visualmente o mediante un mensaje temporal

  Scenario: Crear lista personalizada
    Given que el usuario accede a la sección de Favoritos
    When selecciona la opción "Crear lista" y asigna un nombre personalizado
    Then el sistema crea una nueva lista
    And el usuario puede añadir objetos guardados a esa lista

  Scenario: Mover o eliminar objetos
    Given que el usuario tiene objetos guardados en distintas listas
    When selecciona un objeto y elige "Mover" o "Eliminar"
    Then el sistema actualiza la lista correspondiente de manera inmediata
    And sincroniza los cambios en tiempo real en todos los dispositivos del usuario

  Scenario: Notificación de cambio de estado
    Given que el usuario tiene un objeto en Favoritos o en una lista personalizada
    When dicho objeto cambia su estado a "Reservado" o "Pausado"
    Then el usuario recibe una notificación automática informando del cambio

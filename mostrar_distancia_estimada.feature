Feature: Mostrar distancia estimada al objeto
  Como usuario,
  quiero ver la distancia estimada entre mi ubicación y el objeto,
  para evaluar la viabilidad del intercambio antes de contactarme con el oferente.

  Scenario: Ver distancia automática
    Given que el usuario tiene activada la ubicación en su dispositivo
    When visualiza las tarjetas de objetos en el feed
    Then el sistema muestra la distancia estimada desde la ubicación actual del usuario
    And la distancia se muestra en kilómetros con precisión de un decimal (por ejemplo, 2.5 km)

  Scenario: Cambiar ubicación manual
    Given que el usuario ingresa una ubicación manual en el buscador
    When actualiza la búsqueda o cambia el punto de referencia
    Then el sistema recalcula las distancias estimadas para cada objeto
    And las muestra actualizadas en las tarjetas correspondientes

  Scenario: Distancia con ubicación denegada
    Given que el usuario denegó los permisos de ubicación
    When intenta ver los objetos sin haber configurado una ubicación manual
    Then la aplicación muestra un mensaje invitando a ingresar una ubicación manualmente o habilitar permisos para ver distancias

Feature: Compartir ubicación en tiempo real
  Como usuario,
  quiero compartir mi ubicación en tiempo real durante el encuentro,
  para mejorar la seguridad y facilitar la coordinación con la otra persona.

  Scenario: Ubicación temporal
    Given que existe una cita de encuentro activa entre los usuarios
    When el usuario selecciona compartir su ubicación por 30 minutos
    Then el otro participante puede ver su desplazamiento en tiempo real en el mapa dentro del chat
    And el sistema detiene la transmisión automáticamente una vez transcurrido el tiempo configurado

  Scenario: Alerta de llegada
    Given que el usuario está compartiendo su ubicación en tiempo real
    When se encuentra a menos de 100 metros del punto de encuentro establecido
    Then el sistema envía una notificación automática al otro usuario indicando su proximidad

  Scenario: Ubicación pausada por batería baja
    Given que la batería del dispositivo está por debajo del 10%
    When el usuario intenta compartir su ubicación
    Then el sistema muestra una alerta sugiriendo pausar o limitar la duración del envío de ubicación
    And el usuario puede decidir continuar o pausar para ahorrar energía

  Scenario: Detener compartición manualmente
    Given que el usuario está compartiendo su ubicación activa
    When presiona el botón “Detener compartición”
    Then el sistema finaliza la transmisión en tiempo real de su ubicación
    And muestra un mensaje confirmando que la ubicación ya no está siendo compartida

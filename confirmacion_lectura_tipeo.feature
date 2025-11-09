Feature: Confirmaciones de lectura y tipeo
  Como usuario,
  quiero ver si el otro leyó el mensaje y si está escribiendo,
  para coordinar de manera más fluida y en tiempo real dentro del chat.

  Scenario: Lectura visible
    Given que el usuario tiene activada la opción de mostrar confirmaciones de lectura
    When el destinatario lee el mensaje enviado
    Then el sistema muestra el doble check marcado como leído
    And el remitente puede ver visualmente que su mensaje fue abierto

  Scenario: Lectura sin notificar
    Given que el usuario desea leer mensajes sin notificar al remitente
    When activa el "modo lectura silenciosa" en la configuración de privacidad
    Then puede abrir los mensajes sin que se actualicen los checks de lectura
    And el remitente no recibe indicación de que el mensaje fue leído

  Scenario: Indicador de escritura activo
    Given que el usuario se encuentra en una conversación activa
    When el otro participante comienza a escribir un mensaje
    Then la aplicación muestra el indicador “escribiendo...” debajo del nombre del contacto
    And el indicador desaparece cuando el otro usuario deja de tipear o envía el mensaje

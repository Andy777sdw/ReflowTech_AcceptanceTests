Feature: Envío de fotos con marca de agua
  Como usuario,
  quiero enviar fotos en el chat con una marca de agua que muestre el ID del objeto o del usuario,
  para desalentar el uso indebido de imágenes dentro de la plataforma.

  Scenario: Foto con marca de agua
    Given que el usuario adjunta una foto en el chat de la aplicación
    When envía la imagen al otro participante
    Then el sistema aplica automáticamente una marca de agua con el ID del objeto o usuario
    And la foto se muestra en miniatura dentro del chat con la marca de agua visible

  Scenario: Posición de marca de agua
    Given que el usuario sube una foto al chat
    When el sistema aplica la marca de agua
    Then la marca aparece en la esquina inferior con transparencia
    And no obstruye el contenido principal de la imagen

  Scenario: Desactivar marca de agua
    Given que el usuario tiene verificación avanzada activa
    When envía fotos a través del chat
    Then puede optar por desactivar la marca de agua para ese envío específico
    And las fotos se envían sin alteración ni identificación visible

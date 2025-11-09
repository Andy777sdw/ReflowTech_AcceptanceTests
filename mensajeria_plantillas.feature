Feature: Mensajeria inapp con plantillas
  Como usuario,
  quiero conversar mediante chat interno con plantillas predefinidas
  para coordinar sin compartir datos personales.

  Scenario: Confirmación con plantilla
    Given que envío una propuesta con plantilla
    When la otra parte acepta
    Then se registra la cita en el historial del chat

  Scenario: Historial de chat eliminado
    Given que eliminé un objeto publicado
    When reviso el historial de chats
    Then puedo ver las conversaciones archivadas relacionadas

  Scenario: Personalizar plantilla
    Given que seleccioné una plantilla de mensaje
    When edito el texto antes de enviarlo
    Then puedo personalizarlo manteniendo la estructura base

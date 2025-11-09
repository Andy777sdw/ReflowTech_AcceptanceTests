Feature: Notificaciones relevantes
  Como usuario,
  quiero recibir notificaciones de mensajes y recordatorios,
  para no perder oportunidades de intercambio.

  Scenario: Recordatorio de cita
    Given que tengo una cita confirmada
    When faltan 2 horas para el encuentro
    Then recibo una notificación con lugar y hora

  Scenario: Silenciar un chat
    Given que silencié un hilo de conversación
    When el otro usuario envía un mensaje
    Then no recibo notificaciones de ese chat

  Scenario: Resumen diario de notificaciones
    Given que activé el modo resumen diario
    When llega la hora configurada
    Then recibo una sola notificación con todas las novedades del día

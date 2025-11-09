Feature: Calificar y reseñar al finalizar 
  Como participante,
  quiero dejar una calificación y reseña tras un intercambio
  para contribuir a la reputación de la comunidad.

  Scenario: Actualiza promedio
    Given que cerré un intercambio
    When otorgo 5 estrellas al otro usuario
    Then se recalcula su promedio visible en el perfil

  Scenario: Reseña con reporte
    Given que tuve un problema durante el intercambio
    When marco la opción “reportar” al calificar
    Then se genera un ticket de moderación

  Scenario: Recordatorio para calificar
    Given que pasaron 24 horas desde el cierre del intercambio
    When aún no he calificado
    Then recibo un recordatorio push para completar la reseña

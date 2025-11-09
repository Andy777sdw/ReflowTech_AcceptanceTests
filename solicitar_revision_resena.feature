Feature: Solicitar revisión de reseña
  Como usuario,
  quiero solicitar la revisión de una reseña injusta,
  para proteger mi reputación en la plataforma.

  Scenario: Acceso al botón de revisión
    Given que el usuario recibe una reseña en su perfil
    When accede a la reseña dentro de los 30 días posteriores a su publicación
    Then ve el botón "Solicitar revisión" activo y disponible para usar

  Scenario: Envío de solicitud de revisión
    Given que el usuario selecciona la opción "Solicitar revisión"
    When completa el campo de justificación con un texto de hasta 500 caracteres
    And envía la solicitud
    Then el sistema registra la solicitud
    And muestra el estado "Pendiente" en el perfil del usuario

  Scenario: Resolución de la revisión
    Given que la solicitud se encuentra en proceso de evaluación
    When el equipo de revisión resuelve el caso en un plazo máximo de 72 horas
    Then el usuario recibe una notificación push o por correo con el resultado
    And el estado de la solicitud cambia a "Resuelta" con resultado "Aprobada" o "Rechazada"

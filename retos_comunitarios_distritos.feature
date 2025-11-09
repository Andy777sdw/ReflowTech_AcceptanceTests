Feature: Retos comunitarios por distrito
  Como usuario,
  quiero participar en retos de trueque por distrito,
  para fomentar la colaboración y ganar recompensas al cumplir metas colectivas.

  Scenario: Participar en reto activo
    Given que existe un reto comunitario activo en el distrito del usuario
    When el usuario realiza un trueque que cumple con los criterios del reto
    Then el sistema suma automáticamente el progreso individual del usuario al total colectivo del distrito
    And actualiza en tiempo real el porcentaje de avance hacia la meta

  Scenario: Obtener recompensa
    Given que el distrito del usuario alcanzó la meta del reto comunitario
    When finaliza el periodo del reto
    Then el usuario recibe automáticamente una recompensa
    And el sistema otorga una insignia o ecopuntos según los criterios definidos

  Scenario: Reto finalizado sin alcanzar meta
    Given que el reto comunitario ha finalizado sin que el distrito alcanzara la meta colectiva
    When el usuario accede a la sección "Comunidad"
    Then el reto se muestra como completado
    And el usuario visualiza su progreso individual registrado
    And el sistema muestra la opción de consultar el siguiente reto disponible

  Scenario: Ver información de retos activos
    Given que el usuario ingresa a la sección "Comunidad"
    When el sistema carga los retos activos del distrito
    Then cada reto muestra sus criterios de participación, meta colectiva, plazo y recompensas disponibles

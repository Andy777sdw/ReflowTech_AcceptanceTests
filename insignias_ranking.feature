Feature: Insignias y ranking por barrio
  Como comunidad,
  queremos insignias y un ranking por barrio,
  para reconocer la participación e impacto de los usuarios.

  Scenario: Obtención de insignia
    Given que alcancé el umbral de puntos requerido
    When se realiza el cálculo semanal
    Then recibo la insignia correspondiente y se muestra en mi perfil

  Scenario: Ocultar del ranking
    Given que desactivé mi visibilidad en los rankings
    When se publica el ranking semanal
    Then mi usuario no aparece públicamente

  Scenario: Descenso en el ranking
    Given que estuve en el top 10 la semana anterior
    When no realizo nuevas actividades
    Then mi posición baja proporcionalmente en el ranking

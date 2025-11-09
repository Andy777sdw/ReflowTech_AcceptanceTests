Feature: Completar perfil de usuario
  Como usuario nuevo
  Quiero completar mi perfil con foto, distrito y bio
  Para generar confianza al intercambiar en mi barrio

  Scenario: Guardado exitoso
    Given que agregué distrito y bio
    When presiono "Guardar"
    Then el perfil se actualiza y el indicador de progreso sube

  Scenario: Validación de distrito
    Given que no seleccioné distrito
    When intento guardar
    Then el sistema muestra validación indicando que el campo es obligatorio

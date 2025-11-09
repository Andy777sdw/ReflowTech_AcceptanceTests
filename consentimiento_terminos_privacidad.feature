Feature: Consentimiento de Términos y Privacidad
  Como usuario,
  quiero aceptar Términos y Política de Privacidad con un check,
  para usar la app conforme a lo estipulado.

  Scenario: Registro sin consentimiento
    Given que no marqué el check de aceptación
    When intento finalizar el registro
    Then recibo validación indicando que debo aceptar los términos

  Scenario: Actualización de términos
    Given que los términos fueron actualizados
    When inicio sesión
    Then debo aceptar la nueva versión antes de continuar usando la app

  Scenario: Consulta de versión aceptada
    Given que deseo verificar los términos que acepté
    When accedo a la sección de mi perfil y selecciono "Ver Términos y Privacidad aceptados"
    Then el sistema muestra la fecha, hora y versión de los documentos que acepté

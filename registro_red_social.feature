Feature: Registro con redes sociales
  Como usuario nuevo,
  quiero registrarme usando Google o Facebook,
  para agilizar el alta sin crear una contraseña nueva.

  Scenario: Alta con Google
    Given que no tengo cuenta
    When elijo “Continuar con Google” y autorizo datos básicos
    Then se crea mi cuenta y quedo autenticado

  Scenario: Autorización cancelada
    Given que inicié registro con Google
    When cancelo la autorización en la ventana de Google
    Then regreso a la pantalla de registro sin crear cuenta

  Scenario: Vincular múltiples redes
    Given que me registré con Google
    When quiero añadir Facebook también
    Then puedo vincular ambas redes a la misma cuenta desde ajustes

Feature: Registro de usuario
  Como persona que quiere intercambiar
  Quiero registrarme con email o teléfono
  Para empezar a publicar y buscar objetos sin fricción

  Scenario: Registro exitoso con OTP
    Given que completé todos los campos válidos
    When presiono "Crear cuenta" e ingreso el OTP recibido
    Then la cuenta queda verificada y se inicia sesión automáticamente

  Scenario: Validación de campos inválidos
    Given que ingresé un email con formato incorrecto
    When intento continuar
    Then el sistema muestra un mensaje de error y el botón permanece deshabilitado

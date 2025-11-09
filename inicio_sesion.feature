Feature: Inicio de sesión
  Como usuario registrado
  Quiero iniciar sesión con mis credenciales
  Para acceder a mis objetos publicados

  Scenario: Inicio de sesión exitoso
    Given que estoy en la pantalla de inicio de sesión
    When ingreso mi correo y contraseña válidos
    Then el sistema me muestra la pantalla principal

  Scenario: Error por credenciales incorrectas
    Given que estoy en la pantalla de inicio de sesión
    When ingreso un correo o contraseña inválidos
    Then el sistema muestra un mensaje "Correo o contraseña incorrectos"
    
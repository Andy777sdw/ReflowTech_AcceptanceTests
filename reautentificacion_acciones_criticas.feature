Feature: Reautenticación para acciones sensibles
  Como usuario,
  quiero que me pidan reautenticación (contraseña o OTP) al realizar acciones críticas,
  para proteger mi cuenta.

  Scenario: Cambiar email
    Given que deseo cambiar mi email
    When ingreso el OTP recibido
    Then el cambio se aplica y queda auditado

  Scenario: Expiración del tiempo de gracia
    Given que me reautenticqué hace más de 10 minutos
    When intento realizar otra acción crítica
    Then el sistema solicita nueva reautenticación

  Scenario: Eliminación de cuenta sin reautenticación previa
    Given que intento eliminar mi cuenta sin haberme reautenticado recientemente
    When selecciono "Eliminar cuenta"
    Then el sistema me solicita ingresar contraseña o código OTP antes de continuar

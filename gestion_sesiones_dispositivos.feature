Feature: Gestión de sesiones y dispositivos
  Como usuario,
  quiero ver y cerrar mis sesiones activas por dispositivo,
  para mantener mi cuenta segura.

  Scenario: Cerrar sesión remota
    Given que tengo una sesión abierta en otro dispositivo
    When presiono “Cerrar”
    Then esa sesión se invalida y recibo confirmación

  Scenario: Sesión no reconocida
    Given que veo una sesión activa que no reconozco
    When la cierro
    Then el sistema me sugiere cambiar la contraseña por seguridad

  Scenario: Límite de dispositivos simultáneos
    Given que tengo 5 dispositivos con sesión activa (límite máximo)
    When inicio sesión en un sexto dispositivo
    Then la sesión más antigua se cierra automáticamente

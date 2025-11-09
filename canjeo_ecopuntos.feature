Feature: Canje de ecopuntos por beneficios
  Como usuario,
  quiero canjear mis ecopuntos por beneficios o recompensas,
  para obtener valor tangible por mis acciones sostenibles dentro de la plataforma.

  Scenario: Canje exitoso
    Given que el usuario tiene suficientes ecopuntos disponibles en su cuenta
    When selecciona un beneficio del catálogo y confirma el canje
    Then el sistema descuenta automáticamente los puntos requeridos del saldo del usuario
    And registra el beneficio obtenido en su historial de canjes dentro del perfil
    And muestra un mensaje de confirmación indicando que el canje fue exitoso y no reversible

  Scenario: Puntos insuficientes
    Given que el usuario intenta canjear un beneficio con costo de 500 puntos
    When su saldo actual es de solo 450 puntos
    Then el sistema muestra un mensaje indicando cuántos puntos faltan para completar el canje
    And sugiere formas o actividades disponibles para ganar más ecopuntos

  Scenario: Beneficio agotado
    Given que un beneficio del catálogo tiene stock limitado
    When el usuario intenta seleccionarlo mientras se encuentra agotado
    Then el sistema notifica que el beneficio ya no está disponible
    And ofrece la opción de unirse a una lista de espera o seleccionar un beneficio alternativo

Feature: Preferencias de privacidad del perfil
  Como usuario,
  quiero controlar qué información de mi perfil es pública,
  para proteger mi privacidad.

  Scenario: Ocultar distrito exacto
    Given que activo “Ocultar distrito exacto”
    When otro usuario visita mi perfil
    Then ve una ubicación general, no precisa

  Scenario: Privacidad por defecto
    Given que soy usuario nuevo
    When completo mi perfil por primera vez
    Then el sistema sugiere configuración de privacidad recomendada

  Scenario: Cambio temporal de privacidad
    Given que tengo la ubicación oculta
    When publico un objeto
    Then puedo hacer excepción y mostrar ubicación solo para esa publicación

Feature: Disponibilidad de horarios de encuentro
  Como usuario,
  quiero definir horarios en los que puedo encontrarme,
  para facilitar la coordinación de intercambios.

  Scenario: Sugerir horario desde disponibilidad
    Given que configuré mis franjas horarias de disponibilidad
    When otro usuario propone una reunión por el chat
    Then el sistema sugiere automáticamente mis franjas horarias configuradas como opciones

  Scenario: Sincronizar con calendario
    Given que otorgué permisos para acceder a mi calendario personal
    When configuro mi disponibilidad dentro de la aplicación
    Then el sistema sugiere franjas libres basadas en los eventos existentes en mi calendario

  Scenario: Disponibilidad inmediata
    Given que estoy libre en este momento
    When marco la opción "Disponible ahora"
    Then mis contactos en conversación activa reciben una notificación indicando mi disponibilidad inmediata

  Scenario: Establecer excepciones
    Given que tengo una disponibilidad general configurada
    When establezco una excepción para un día específico
    Then el sistema registra la excepción y actualiza la sugerencia de franjas solo para ese día

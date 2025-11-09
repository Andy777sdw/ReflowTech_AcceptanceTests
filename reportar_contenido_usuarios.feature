Feature: Reportar objetos o usuarios
  Como usuario,
  quiero reportar contenido o comportamiento indebido
  para mantener la comunidad segura.

  Scenario: Creación de caso
    Given que detecto contenido inapropiado
    When lo reporto seleccionando un motivo
    Then recibo un ID de caso y estado “recibido”

  Scenario: Cierre de caso
    Given que tengo un caso en revisión
    When el equipo aplica una medida
    Then veo el estado “resuelto” con el detalle de la acción

  Scenario: Reporte duplicado
    Given que ya reporté el mismo contenido
    When intento enviarlo nuevamente
    Then el sistema muestra que ya existe un caso abierto con su ID

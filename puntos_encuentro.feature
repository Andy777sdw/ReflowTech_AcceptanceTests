Feature: Puntos de encuentro sugeridos
  Como usuario,
  quiero recibir sugerencias de lugares públicos cercanos
  para reunirme de forma segura durante el trueque.

  Scenario: Compartir punto sugerido
    Given que elegí un punto recomendado
    When lo comparto por chat
    Then ambos usuarios visualizan el detalle y mapa del lugar

  Scenario: Actualizar propuesta de punto
    Given que cambié el punto de encuentro
    When envío la nueva propuesta
    Then la cita refleja el nuevo lugar seleccionado

  Scenario: Punto fuera de horario
    Given que selecciono un lugar con horario restringido
    When propongo una hora fuera de ese rango
    Then el sistema muestra advertencia sobre la disponibilidad

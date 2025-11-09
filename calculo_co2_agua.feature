Feature: Cálculo ambiental por intercambio
  Como usuario,
  quiero ver métricas de CO₂ y agua ahorrada al cerrar un trueque,
  para evidenciar mi impacto ambiental.

  Scenario: Mostrar métricas específicas
    Given que cierro un trueque de ropa
    When finalizo el intercambio
    Then el sistema muestra CO₂ y agua estimados para esa categoría

  Scenario: Categoría sin factor ambiental
    Given que el objeto no tiene factor registrado
    When se cierra el trueque
    Then el sistema muestra “N/D” con una explicación

  Scenario: Comparar con promedio del barrio
    Given que ya cerré un trueque
    When visualizo las métricas ambientales
    Then el sistema muestra comparación con el promedio de mi barrio

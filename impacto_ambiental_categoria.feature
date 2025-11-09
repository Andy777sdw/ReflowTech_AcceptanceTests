Feature: Ver impacto ambiental por categoría
  Como usuario,
  quiero ver el impacto ambiental acumulado por tipo de objeto,
  para entender qué categorías generan más ahorro de CO₂ y agua.

  Scenario: Visualizar impacto por categoría
    Given que el usuario tiene varios intercambios registrados
    When accede al dashboard de impacto ambiental
    Then el sistema muestra una gráfica de barras con el CO₂ y agua ahorrada por cada categoría de objeto
    And cada barra incluye los valores numéricos exactos correspondientes

  Scenario: Cambiar periodo
    Given que el usuario selecciona un periodo de visualización, como "últimos 30 días"
    When el sistema actualiza la vista
    Then la gráfica muestra únicamente los datos del rango seleccionado
    And los valores y etiquetas se actualizan en tiempo real

  Scenario: Comparar categoría específica
    Given que el usuario visualiza la gráfica de impacto ambiental mensual
    When selecciona una categoría específica en la gráfica
    Then el sistema destaca esa categoría
    And muestra un desglose detallado de los objetos intercambiados y su impacto individual

  Scenario: Sin datos disponibles
    Given que el usuario selecciona un rango de fechas sin intercambios registrados
    When la gráfica intenta cargar los datos
    Then el sistema muestra un mensaje indicando que no hay información disponible para ese período

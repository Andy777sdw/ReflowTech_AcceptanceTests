Feature: Búsqueda y filtros
Como buscador, 
Quiero filtrar por categoría, texto y reputación del oferente, 
Para encontrar opciones confiables más rápido. 

  Scenario: Filtrar por reputación mínima
    Given que estoy en Market
    When aplico filtro de reputación mínima "4"
    Then la lista muestra solo oferentes con promedio >= 4

  Scenario: Búsqueda sin resultados
    Given que apliqué filtros muy restrictivos
    When ejecuto la búsqueda
    Then el sistema muestra "Sin resultados, intenta ampliar tus filtros"

Feature: Filtrar por cercanía
Como usuario, 
Quiero ver objetos cercanos a mi barrio, 
Para reducir tiempo y costos de traslado.

  Scenario: Búsqueda por radio con permisos
    Given que concedí permisos de ubicación
    When configuro radio a 3 km y busco objetos
    Then obtengo resultados dentro del radio de 3 km

  Scenario: Ubicación manual si deniegas permisos
    Given que denegué permisos de ubicación
    When ingreso "San Juan de Lurigancho" como referencia y busco
    Then el sistema usa la referencia para calcular cercanía

Scenario: Cambio de radio durante búsqueda 
Given que tengo resultados con radio de 5 km
When cambio el radio a 2 km
Then los resultados se actualizan mostrando solo objetos dentro del nuevo radio. 
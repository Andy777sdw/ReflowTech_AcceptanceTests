Feature: Dashboard personal de impacto
  Como usuario,
  quiero ver mi impacto acumulado y detalles por objeto,
  para seguir mi contribución en el tiempo.

  Scenario: Visualización de indicadores clave (KPIs)
    Given que tengo trueques registrados
    When abro el dashboard
    Then veo los totales de CO₂ ahorrado, agua y objetos reutilizados

  Scenario: Exportar reporte de impacto
    Given que quiero compartir mis métricas
    When exporto el dashboard
    Then descargo un archivo PDF con mis datos y la fecha

  Scenario: Gráfica de evolución temporal
    Given que tengo varios trueques a lo largo de los meses
    When ingreso al dashboard
    Then el sistema muestra la evolución mensual de mi impacto

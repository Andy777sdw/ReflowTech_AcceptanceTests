Feature: Historial visual de trazabilidad
  Como usuario,
  quiero ver una línea de tiempo con todos los traspasos del objeto,
  para conocer su recorrido y evolución a lo largo del tiempo.

  Scenario: Ver timeline
    Given que el objeto tiene varios traspasos registrados (publicaciones, reservas, intercambios)
    When el usuario abre la sección "Historial" del objeto
    Then el sistema muestra una línea de tiempo cronológica con los eventos
    And cada evento incluye la fecha y los usuarios participantes respetando su configuración de privacidad

  Scenario: Filtrar eventos del timeline
    Given que el objeto tiene un historial extenso con múltiples tipos de eventos
    When el usuario aplica un filtro por tipo de evento (por ejemplo, publicaciones o intercambios)
    Then el sistema muestra únicamente los eventos seleccionados en el timeline
    And mantiene el orden cronológico de los resultados

  Scenario: Compartir historial público
    Given que el usuario desea mostrar el recorrido del objeto
    When genera un enlace público del historial visual
    Then el sistema crea una URL compartible accesible sin necesidad de registro
    And otros usuarios pueden visualizar el timeline en modo solo lectura

  Scenario: Exportar historial
    Given que el usuario consulta el historial del objeto
    When selecciona la opción "Exportar historial"
    Then el sistema permite descargar el timeline en formato imagen o PDF

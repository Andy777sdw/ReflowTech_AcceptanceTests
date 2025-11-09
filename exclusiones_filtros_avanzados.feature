Feature: Exclusiones y filtros avanzados
  Como usuario,
  quiero excluir categorías o palabras y establecer rangos (por ejemplo, estado mínimo),
  para refinar los resultados de mis búsquedas y obtener coincidencias más relevantes.

  Scenario: Excluir palabras
    Given que el usuario añade la palabra "niños" en el campo "Excluir palabras"
    When ejecuta la búsqueda
    Then no se muestran resultados que contengan la palabra "niños" en el título o descripción

  Scenario: Combinar múltiples exclusiones
    Given que el usuario añade las palabras "roto" y "defectuoso" en el campo "Excluir palabras"
    When realiza la búsqueda
    Then no aparecen resultados que contengan ninguna de esas palabras

  Scenario: Filtro de estado mínimo aceptado
    Given que el usuario selecciona un estado mínimo aceptado para los objetos (por ejemplo, "Bueno")
    When ejecuta la búsqueda
    Then el sistema muestra únicamente objetos cuyo estado cumpla o supere ese valor

  Scenario: Renombrar preset de filtros
    Given que el usuario tiene un preset guardado de filtros llamado "Electrónica"
    When selecciona la opción para cambiar el nombre
    And edita el campo de texto
    Then el sistema permite modificar el nombre del preset sin alterar la configuración original

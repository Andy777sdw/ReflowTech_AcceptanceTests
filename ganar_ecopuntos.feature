Feature: Ganar ecopuntos por acciones
  Como usuario,
  quiero ganar ecopuntos por publicar, cerrar trueques y calificar
  para motivarme a participar continuamente.

  Scenario: Acumulación de puntos
    Given que publico un nuevo objeto
    When se registra la acción
    Then el sistema otorga los puntos correspondientes según la tabla pública

  Scenario: Puntos por cierre de intercambio
    Given que finalizo un trueque correctamente
    When se confirma el cierre
    Then recibo puntos adicionales y se actualiza mi saldo

  Scenario: Control antifraude
    Given que intento repetir una acción con el mismo objeto
    When el sistema detecta duplicidad
    Then no se otorgan puntos y se muestra advertencia

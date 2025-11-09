Feature: Reimprimir o recuperar QR perdido
  Como oferente,
  quiero volver a obtener el QR de un objeto,
  para usarlo nuevamente en caso de haber extraviado el impreso original.

  Scenario: Reemisión de QR
    Given que el usuario perdió el QR de un objeto publicado
    When selecciona la opción "Reemitir QR" en la ficha del objeto
    Then el sistema genera un nuevo código QR manteniendo el mismo identificador único del objeto
    And el usuario puede descargar el nuevo código desde la aplicación
    And el sistema registra en la auditoría la reemisión realizada

  Scenario: Límite de reemisiones
    Given que el usuario ha reemitido el QR tres veces en el mismo día
    When intenta realizar una cuarta reemisión
    Then el sistema muestra una advertencia de seguridad
    And solicita confirmación manual antes de permitir la nueva descarga

  Scenario: Descargar QR en diferentes formatos
    Given que el usuario necesita volver a descargar el código QR de un objeto
    When selecciona la opción "Descargar QR"
    Then el sistema ofrece los formatos disponibles: PNG, PDF o SVG
    And genera la descarga en el formato elegido por el usuario

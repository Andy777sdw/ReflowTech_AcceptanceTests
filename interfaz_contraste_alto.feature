Feature: Interfaz accesible con contraste alto
  Como usuario con baja visión,
  quiero activar un modo de alto contraste en la aplicación,
  para mejorar la legibilidad de los textos y la visibilidad de los botones.

  Scenario: Activar alto contraste
    Given que el usuario tiene dificultades visuales o prefiere una interfaz más legible
    When activa la opción "Modo alto contraste" en la configuración de accesibilidad
    Then la interfaz cambia inmediatamente a una paleta de colores con fondo oscuro y textos claros
    And todos los elementos interactivos mantienen un contraste visual adecuado

  Scenario: Guardar preferencia
    Given que el usuario activó el modo de alto contraste
    When cierra la aplicación y la vuelve a abrir posteriormente
    Then el sistema mantiene la configuración de alto contraste activa
    And el usuario no necesita reactivar manualmente la opción

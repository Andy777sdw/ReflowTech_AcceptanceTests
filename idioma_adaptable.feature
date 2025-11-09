Feature: Idioma adaptable según preferencia
  Como usuario,
  quiero elegir el idioma de la aplicación,
  para comprender mejor las funciones, textos y mensajes del sistema.

  Scenario: Cambiar idioma a Quechua
    Given que el usuario habla Quechua
    When selecciona el idioma "Quechua" desde la configuración de idioma de la aplicación
    Then toda la interfaz se traduce automáticamente a Quechua
    And los menús, botones y textos reflejan el nuevo idioma sin necesidad de reiniciar la aplicación

  Scenario: Persistencia del idioma
    Given que el usuario cambió el idioma de la aplicación a un idioma distinto al predeterminado
    When cierra y vuelve a abrir la aplicación
    Then el sistema mantiene la preferencia de idioma seleccionada
    And todas las vistas se cargan en el idioma configurado anteriormente

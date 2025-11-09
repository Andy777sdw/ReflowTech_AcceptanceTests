Feature: Accesibilidad para personas con discapacidad visual
  Como usuario con discapacidad visual,
  quiero que la aplicación sea totalmente compatible con lectores de pantalla,
  para poder navegar y utilizar todas sus funciones sin barreras.

  Scenario: Lectura de botones
    Given que el usuario utiliza un lector de pantalla como TalkBack o VoiceOver
    When navega por la interfaz de la aplicación
    Then el sistema proporciona descripciones claras y precisas de cada botón y elemento interactivo
    And las etiquetas ARIA permiten identificar correctamente su función

  Scenario: Navegación por teclado
    Given que el usuario utiliza un teclado externo o asistente de accesibilidad
    When presiona la tecla Tab o realiza gestos de navegación
    Then puede recorrer los elementos de la interfaz en orden lógico
    And todos los controles son accesibles mediante teclado y gestos compatibles

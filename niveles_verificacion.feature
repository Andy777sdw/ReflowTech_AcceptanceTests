Feature: Niveles de verificación (básico y avanzado)
  Como usuario,
  quiero optar por una verificación avanzada (documento + selfie),
  para obtener mayor confianza y una insignia avanzada en mi perfil.

  Scenario: Selección de nivel de verificación
    Given que el usuario accede a la sección de verificación en su perfil
    When visualiza las opciones disponibles
    Then ve dos opciones claras: "Básico (Teléfono)" y "Avanzado (Documento + Selfie)"

  Scenario: Verificación Básica exitosa
    Given que el usuario selecciona la verificación Básica
    When ingresa un número de teléfono válido y confirma el código recibido
    Then el sistema asigna la insignia "Brote Verificado" en un tiempo menor o igual a 5 minutos
    And el usuario recibe una notificación por correo o push al completar la verificación

  Scenario: Verificación Avanzada en proceso
    Given que el usuario selecciona la verificación Avanzada
    When carga un documento válido y una selfie
    Then el sistema muestra el mensaje "Verificación en proceso"
    And asigna la insignia "Raíz Verificada" en un tiempo menor o igual a 24 horas
    And el usuario recibe una notificación por correo o push al completar la verificación

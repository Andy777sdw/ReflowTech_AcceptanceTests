Feature: Verificación de identidad
  Como usuario,
  quiero verificar mi identidad mediante teléfono o documento,
  para obtener la insignia “Verificado” y aumentar mi reputación.

  Scenario: Aprobación de verificación
    Given que subí documentos válidos y mi selfie coincide
    When finaliza la revisión automática o manual
    Then obtengo la insignia "Verificado" visible en mi perfil

  Scenario: Rechazo por documento ilegible
    Given que mi documento no se puede leer correctamente
    When el sistema evalúa mi solicitud
    Then recibo el motivo del rechazo y la opción de reintentar

  Scenario: Foto borrosa de documento
    Given que subí una foto de baja calidad del documento
    When el sistema intenta verificar automáticamente
    Then recibo una notificación solicitando mejor calidad de imagen

Feature: Editar publicación
  Como oferente,
  quiero editar una publicación,
  para corregir algún error de tipeo o actualizar la información de mi artículo.

  Scenario: Edición de publicación activa
    Given que el usuario tiene una publicación activa que no ha sido intercambiada
    When selecciona la opción "Editar" y modifica el título o la descripción
    Then los cambios se reflejan en la publicación en un tiempo menor o igual a 5 segundos
    And el sistema registra en el historial la fecha y los campos modificados

  Scenario: Intento de cambio de categoría
    Given que el usuario intenta modificar la Categoría principal de su publicación
    When presiona el botón "Guardar cambios"
    Then el sistema muestra un mensaje de error indicando que la Categoría principal no es editable

  Scenario: Notificación de cambios
    Given que el usuario edita una publicación existente
    When guarda los cambios realizados
    Then los usuarios que interactuaron previamente con la publicación reciben una notificación de los cambios

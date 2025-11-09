Feature: Etiquetas y campos específicos por categoría
  Como oferente,
  quiero añadir etiquetas y completar campos específicos (como talla o marca),
  para mejorar la búsqueda y clasificación de mis publicaciones.

  Scenario: Agregar etiquetas libres
    Given que el usuario crea una nueva publicación
    When añade hasta 5 etiquetas libres
    Then las etiquetas se guardan correctamente
    And son visibles en la publicación publicada

  Scenario: Campos específicos por categoría
    Given que el usuario selecciona la categoría "Ropa"
    When accede al formulario de publicación
    Then el sistema muestra campos específicos como "Talla" y "Marca"
    And el campo "Talla" presenta opciones predefinidas: S, M, L

  Scenario: Validación de campos
    Given que el usuario intenta guardar una publicación sin completar el campo obligatorio "Talla"
    When presiona el botón "Guardar"
    Then el sistema muestra un mensaje de error indicando que el campo "Talla" es obligatorio

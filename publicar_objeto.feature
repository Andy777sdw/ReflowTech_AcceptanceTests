Feature: Publicar objeto con fotos y categorías 

Como oferente, 
Quiero publicar objetos con fotos, categoría, estado y descripción, 
Para que otros los encuentren y propongan un trueque. 

  Scenario: Publicación exitosa
    Given que estoy autenticado
    And completé los campos obligatorios del formulario de publicación
    And subí al menos una imagen
    When presiono "Publicar"
    Then el sistema muestra "Objeto publicado exitosamente"
    And el objeto aparece en mi lista de publicaciones

Scenario: Validación de estado
Given que omití el estado, 
When intento publicar, 
Then veo la validación y no se publica. 

Scenario: Categoría no seleccionada  
Given que completé nombre y fotos, pero omití la categoría
When intento publicar 
Then veo validación solicitando seleccionar una categoría
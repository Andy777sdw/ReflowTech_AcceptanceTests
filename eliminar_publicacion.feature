Feature: Eliminar publicación de objeto
  Como oferente,
  quiero eliminar una publicación de objeto
  para retirar artículos que ya no deseo intercambiar.

  Scenario: Eliminación exitosa
    Given que el objeto no está reservado ni intercambiado
    When confirmo la acción de eliminar
    Then el objeto desaparece del feed y de mi perfil inmediatamente

  Scenario: Intento de eliminar objeto reservado
    Given que el objeto tiene estado "Reservado"
    When intento eliminarlo
    Then el sistema muestra un mensaje indicando que no puede eliminarse

  Scenario: Eliminación con propuestas pendientes
    Given que tengo propuestas de intercambio activas
    When confirmo la eliminación
    Then el objeto se elimina y se cancelan las propuestas notificando a los interesados

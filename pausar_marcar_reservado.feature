Feature: Pausar o marcar publicación como reservada
  Como oferente,
  quiero pausar o marcar "reservado" el objeto,
  para evitar propuestas mientras coordino un trueque.

  Scenario: Cambio a estado Reservado
    Given que el usuario tiene una publicación activa visible en el feed
    When selecciona la opción "Marcar como Reservado"
    Then la publicación cambia de estado a "Reservado" en un tiempo menor o igual a 3 segundos
    And desaparece del feed general y de los resultados de búsqueda
    And los usuarios que interactuaron con la publicación reciben una notificación del cambio

  Scenario: Publicación pausada
    Given que el usuario selecciona la opción "Pausar" en una publicación activa
    When confirma la acción
    Then la publicación cambia de estado a "Pausado" en un tiempo menor o igual a 3 segundos
    And deja de mostrarse en el feed general y los resultados de búsqueda
    And los usuarios que interactuaron con la publicación reciben una notificación del cambio

  Scenario: Revertir a estado Activo
    Given que la publicación se encuentra en estado "Reservado" o "Pausado"
    When el usuario selecciona la opción "Volver a Activo"
    Then la publicación cambia su estado a "Activo" en un tiempo menor o igual a 3 segundos
    And vuelve a aparecer en el feed general y en los resultados de búsqueda

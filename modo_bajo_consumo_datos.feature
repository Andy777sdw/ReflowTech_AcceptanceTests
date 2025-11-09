Feature: Modo de bajo consumo de datos
  Como usuario con conexión limitada,
  quiero activar un modo de bajo consumo,
  para usar la app sin agotar mi plan de datos.

  Scenario: Activar modo de bajo consumo
    Given que tengo datos móviles limitados
    When activo el modo desde configuración
    Then la app reduce la calidad de imágenes y desactiva animaciones

  Scenario: Persistencia de configuración
    Given que activé el modo de bajo consumo
    When cierro y vuelvo a abrir la app
    Then el modo sigue activo

  Scenario: Cambio de modo durante navegación
    Given que estoy navegando con el modo desactivado
    When lo activo
    Then las imágenes se recargan en baja calidad y la navegación continúa sin interrupciones

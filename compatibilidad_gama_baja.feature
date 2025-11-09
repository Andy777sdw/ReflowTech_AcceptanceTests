Feature: Compatibilidad con dispositivos de gama baja
  Como usuario con un celular de gama baja,
  quiero que la aplicación funcione sin lentitud,
  para disfrutar de una experiencia fluida y estable.

  Scenario: Carga rápida en gama baja
    Given que el usuario utiliza un dispositivo con 2 GB de memoria RAM
    When abre la aplicación desde el inicio
    Then el tiempo de carga inicial no debe superar los 3 segundos
    And la interfaz principal se muestra completamente operativa sin retrasos

  Scenario: Carga diferida de imágenes
    Given que el usuario navega por el feed de publicaciones
    When realiza desplazamiento (scroll) hacia abajo
    Then las imágenes se cargan de forma progresiva mediante carga diferida (lazy loading)
    And el rendimiento general del dispositivo se mantiene estable

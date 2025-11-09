Feature: Generación y uso de QR por objeto
Como oferente,
Quiero que cada publicación tenga un QR único, 
Para rastrear su ciclo de vida y el cierre del intercambio

  Scenario: QR generado al publicar
    Given que publiqué un objeto
    When abro la ficha del objeto
    Then veo un QR único disponible para descargar

  Scenario: QR muestra estado del objeto
    Given que un objeto fue marcado como "intercambiado"
    When escaneo el QR o lo abro en la ficha
    Then el sistema muestra el estado "Intercambiado" y la historia del traspaso

  Scenario: QR no se genera correctamente 
    Given que publiqué un objeto pero el QR falló al generarse
    When accedo a la ficha
    Then veo opción para regenerar el código QR manualmente 
    
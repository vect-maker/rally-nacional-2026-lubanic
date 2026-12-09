#import "report/metadata.typ": (
  event-title,
  organizer,
  edition,
  project-name,
  challenge,
  category,
  institution,
  team-name,
  mentor,
  members,
)
#import "report/theme.typ": apply-report-theme, meta-section, figure-note, palette
#import "report/budget.typ": budget-table, format-cordobas, grand-total
#import "report/canvas.typ": render-canvas-modules, canvas-diagram

#show: apply-report-theme.with(
  title: project-name,
  author: "Equipo " + team-name,
)

// ============================================================================
// ENCABEZADO DEL DOCUMENTO
// ============================================================================
#align(center)[
  #text(weight: "bold", size: 14pt, fill: palette.primary)[
    #event-title \
    #organizer
  ]
]

#v(0.5em)

// ============================================================================
// SECCIONES 1–7: DATOS GENERALES DEL PROYECTO Y EQUIPO
// ============================================================================
#meta-section([Nombre del proyecto:], [#project-name.])
#meta-section([Desafío Seleccionado:], [#challenge.])
#meta-section([Categoría:], [#category])
#meta-section([Universidad o Centro Tecnológico:], [#institution])
#meta-section([Nombre del Equipo:], [#team-name])

= Integrantes del Equipo:

#pad(left: 1.0cm)[
  #list(
    marker: [▪],
    spacing: 0.55em,
    ..members.map(m => [#m.name: #m.degree, #m.center, #m.role.]),
  )
]

#meta-section([Mentor/Tutor:], [#mentor])

// ============================================================================
// SECCIÓN 8: PLANTEAMIENTO DEL PROBLEMA
// ============================================================================
= Planteamiento del problema:

El principal problema en la cadena de valor del café especial de Nicaragua es la asimetría y fragmentación en el levantamiento, gestión y comunicación de datos críticos de origen, perfil organoléptico y procesos de beneficiado entre los productores y los exigentes mercados de especialidad. Esta brecha afecta a pequeños caficultores y cooperativas que no logran capturar mejores márgenes de ganancia ni visibilidad de su marca, y a compradores internacionales que demandan transparencia. Se presenta en un contexto de alta gama donde eventos como la Taza de Excelencia Nicaragua 2026 han establecido precios récord de hasta US\$ 140 por libra con compradores de más de 19 países, demostrando que el valor económico del grano depende directamente de su información verificable. Resolver esto es crucial para respaldar técnicamente la puntuación de calidad SCA y asegurar el acceso a mercados globales regulados por normativas como la europea (EUDR), que exige la geolocalización de parcelas libres de deforestación. Como evidencia, la mayoría de los beneficios locales operan de forma manual y sin instrumentación digital; la falta de registros automatizados en variables biológicas e industriales críticas como el monitoreo de la acidificación en fermentación (pH de 6.0 a un rango final de 4.2-4.5) o el control térmico de secado (máximo de 40 °C en la masa para no dañar el embrión celular) impide certificar científicamente la consistencia del lote, limitando su competitividad y el justo pago al productor.

// ============================================================================
// SECCIÓN 9: PROPUESTA DE VALOR
// ============================================================================
= Propuesta de Valor:

Nuestra propuesta consiste en un Sistema IoT de Monitoreo y Trazabilidad del Café de Especialidad que automatiza la captura de variables críticas mediante dispositivos inteligentes independientes basados en el microcontrolador accesible ESP32. Estos módulos registran la temperatura y pH de fermentación, curvas de secado térmico, peso y humedad final del grano en tiempo real, centralizando la telemetría en un pasaporte digital interactivo y una aplicación móvil de monitoreo en vivo con alertas preventivas. Responde directamente a la fragmentación de la información y pérdida de valor al eliminar la subjetividad en la producción postcosecha. Al digitalizar las curvas biológicas y térmicas, el sistema previene defectos en taza y ayuda a respaldar la consistencia requerida para mantener una alta puntuación de calidad SCA (Specialty Coffee Association).

Los principales usuarios y beneficiarios son los pequeños productores y cooperativas nicaragüenses, además de beneficiadores, exportadores y compradores internacionales. El valor generado radica en asegurar márgenes de ganancia prémium (respaldados en precios récord de hasta US\$ 140 por libra alcanzados en Taza de Excelencia Nicaragua 2026), mitigar pérdidas por sobre-fermentación (pH menor a 4.0) y facilitar los datos e información de respaldo necesarios para verificar el origen y las exigencias de transparencia comercial internacional.

Lo que diferencia a esta solución frente a alternativas existentes es su arquitectura "Offline-First" de bajo costo. Mediante el protocolo Store and Forward y redes inalámbricas locales (Bluetooth BLE y LoRa), permite capturar, resguardar y sincronizar datos precisos directamente en el campo sin depender de conectividad celular activa en zonas montañosas, traduciendo de forma inédita la telemetría física en una métrica predictiva de calidad sensorial en taza.

// ============================================================================
// SECCIÓN 10: CONTRIBUCIÓN INNOVADORA
// ============================================================================
= Contribución Innovadora:

Nuestra propuesta destaca como una solución soberana que empodera al sector cafetalero nicaragüense para gestionar y controlar autónomamente sus propios datos de trazabilidad, eliminando la dependencia de plataformas y licencias extranjeras. La innovación incorpora hardware de bajo costo basado en el microcontrolador ESP32 con sensores industriales de pH, temperatura y humedad, utilizando redes locales LoRa y Bluetooth BLE bajo una arquitectura Offline-First con protocolo Store and Forward. Esto permite digitalizar curvas críticas de fermentación y secado de forma inalterable directamente en fincas montañosas sin cobertura celular.

A diferencia de alternativas internacionales comerciales identificadas como Cropster, o del tradicional registro manual en papel, que exigen costosas suscripciones en divisas y conectividad permanente a la nube, nuestra solución destaca por su accesibilidad económica y adaptabilidad cooperativa. El factor diferenciador definitivo es la incorporación de un algoritmo que traduce la telemetría física en una métrica predictiva de calidad organoléptica bajo estándares SCA. Esto democratiza el acceso tecnológico y garantiza que los pequeños productores retengan la propiedad absoluta de su información, permitiéndoles generar pasaportes digitales independientes y certificar el valor real de su café de especialidad.

// ============================================================================
// SECCIÓN 11: PRESUPUESTO
// ============================================================================
= Presupuesto:

#figure(
  kind: table,
  caption: [Presupuesto estimado de prototipo – Equipo #team-name],
  budget-table(),
)

#figure-note[
  #edition | Trazabilidad de Café Especial Fase de Prototipado Técnico Mínimo Viable (Hardware y Servidor Cloud Integrado en una sola Virtual Machine).
]

// ============================================================================
// SECCIÓN 12: MODELO DE NEGOCIOS CANVAS
// ============================================================================
= Modelo de Negocios CANVAS:

#text(weight: "bold")[Desglose detallado por Módulo:]

#render-canvas-modules()

#v(0.5em)

#figure(
  caption: [Modelo de Negocios CANVA],
  canvas-diagram(),
)

#figure-note[Modelo de Negocio CANVA, realizado por el equipo Luban.]

// ============================================================================
// SECCIÓN 13: PLAN DE IMPLEMENTACIÓN
// ============================================================================
= Plan de Implementación

La propuesta se ejecutará en 6 meses mediante tres etapas: 1) Ensamble de hardware basado en ESP32 y desarrollo del firmware (Meses 1-2); 2) Configuración del servidor integrado en Azure (Frontend, Backend, Base de Datos) y desarrollo de la plataforma generadora de códigos QR para el empaque (Meses 3-4); y 3) Validación piloto y usabilidad en campo (Meses 5-6). Los recursos requeridos son el equipo multidisciplinario #team-name y un presupuesto de #format-cordobas(grand-total) para componentes de hardware y nube. Participarán activamente pequeños/medianos productores, cooperativas socias y catadores Q-Graders. El principal desafío es la exposición de la electrónica a la extrema variabilidad climática de las fincas, lo cual se mitigará encapsulando los circuitos en gabinetes herméticos industriales IP67. La resistencia a la adopción digital se enfrentará mediante un diseño de interfaz móvil intuitivo, enfocado en el escaneo del código QR del empaque, apoyado por capacitaciones directas que garanticen la soberanía técnica de los productores sobre sus datos.

// ============================================================================
// SECCIÓN 14: EVALUACIÓN DE IMPACTO
// ============================================================================
= Evaluación de Impacto:

La propuesta beneficiará directamente a cerca de un centenar y medio de pequeños y medianos caficultores de unas tres cooperativas piloto nicaragüenses, e indirectamente a exportadores, catadores y compradores internacionales, con el potencial de escalar a más de un millar y medio de productores a mediano plazo. El impacto esperado es el empoderamiento tecnológico mediante la soberanía y control de sus datos de origen, fermentación y curvas de secado del grano, respaldando la calidad de taza y permitiendo negociar mejores precios, con un potencial de valorización en el mercado de especialidad de casi ciento cuarenta dólares por libra. El éxito se medirá mediante cuatro indicadores clave: 1) el porcentaje de incremento en el precio promedio de venta del café; 2) el índice de adopción de la plataforma por los productores; 3) el volumen de lotes que demuestran consistencia técnica; y 4) el número de escaneos de los códigos QR dinámicos impresos en el empaque por parte de tostadores globales.

// ============================================================================
// SECCIÓN 15: REFERENCIAS
// ============================================================================
= Referencias

#bibliography("report/references.bib", style: "apa", full: true, title: none)

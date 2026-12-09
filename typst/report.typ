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

El principal problema en la cadena de valor del café especial de Nicaragua es la asimetría y fragmentación en el levantamiento, gestión y comunicación de datos críticos de origen, perfil organoléptico y procesos de beneficiado entre los productores y los exigentes mercados de especialidad. Esta brecha afecta a pequeños caficultores y cooperativas que no logran capturar mejores márgenes de ganancia ni visibilidad de su marca, y a compradores internacionales que demandan transparencia. Se presenta en un contexto de alta gama donde eventos como la Taza de Excelencia Nicaragua 2026 han establecido precios récord de hasta US\$ 140 por libra con compradores de más de 19 países, demostrando que el valor económico del grano depende directamente de su información verificable. Resolver esto es crucial para respaldar técnicamente la puntuación de calidad SCA y asegurar el acceso a mercados globales regulados por normativas como la europea (EUDR), que exige la geolocalización de parcelas libres de deforestación. Como evidencia, la mayoría de los beneficios locales operan de forma manual y sin instrumentación digital; la falta de registros automatizados en variables biológicas e industriales críticas como el monitoreo de la acidificación en fermentación (pH de 6.0 a un rango final de 4.2–4.5, evitando la sobre-fermentación por debajo de 4.0), el control térmico de secado (máximo de 40 °C en la masa para no dañar el embrión celular) y la estabilización de la humedad final del grano (11%–12%) impide certificar científicamente la consistencia del lote, limitando su competitividad y el justo pago al productor.

// ============================================================================
// SECCIÓN 9: PROPUESTA DE VALOR
// ============================================================================
= Propuesta de Valor:

Nuestra propuesta consiste en un Sistema IoT de Monitoreo y Trazabilidad del Café de Especialidad (SITRACAFE) que automatiza la captura de variables críticas mediante 4 nodos inteligentes basados en el microcontrolador accesible ESP32 en gabinetes herméticos IP67. Estos módulos registran la temperatura y pH de fermentación, curvas de secado térmico, peso y humedad final del grano (meta de 11%–12% para empaque en sacos GrainPro de 69 kg), centralizando la telemetría en un ecosistema de software unificado. Responde directamente a la fragmentación de la información y pérdida de valor al eliminar la subjetividad en la producción postcosecha: al digitalizar las curvas biológicas y térmicas, el sistema previene defectos en taza y respalda con evidencia objetiva la consistencia requerida para mantener una alta puntuación de calidad SCA (Specialty Coffee Association).

Los principales usuarios y beneficiarios son los pequeños productores y cooperativas nicaragüenses, además de catadores certificados Q-Graders, instituciones nacionales (CONATRADEC / MIFIC), exportadores y compradores internacionales. El valor generado radica en asegurar márgenes de ganancia prémium (respaldados en precios récord de hasta US\$ 140 por libra alcanzados en Taza de Excelencia Nicaragua 2026), mitigar pérdidas por sobre-fermentación (pH menor a 4.0) y facilitar el respaldo técnico de origen y cumplimiento de exportación (polígonos EUDR libres de deforestación post-2020).

Lo que diferencia a esta solución frente a alternativas existentes es su arquitectura desacoplada en 4 capas y su enfoque "Offline-First" de bajo costo. Los nodos sensores transmiten localmente por Bluetooth Low Energy (BLE) y Wi-Fi local (banda libre ISM de 2.4 GHz, 100% exenta de licencias ante TELCOR) hacia un Colector Local con almacenamiento en memoria no volátil (Flash/MicroSD). El teléfono del productor actúa exclusivamente como un Visor Local de solo lectura con semáforo biológico y térmico en patio (verde en pH 4.2–4.5, amarillo en pH 4.1 y rojo en pH < 4.0), sin asumir la responsabilidad ni el consumo de datos de subir información a la nube. Posteriormente, un Gateway de Enlace con protocolo Store and Forward despacha los lotes de forma asíncrona hacia el servidor en Azure VM (backend en Rust con Axum, mensajería de eventos con NATS cuando se requiere desacoplamiento asíncrono, base de datos PostgreSQL con soporte JSONB y verificación de integridad por lote mediante hash SHA-256). Sobre esta base opera un frontend unificado en Vue 3 con Vite (Multi-Entry) y cliente de escritorio Tauri con cinco vistas especializadas: Visor Local del Productor, Portal de Cooperativa (acopio, validación EUDR e impresión térmica de etiquetas QR), Módulo de Catación Q-Grader (cata a ciegas que aloja el dictamen oficial SCA ≥ 80 sin sustituir al catador), Dashboard Institucional y Pasaporte Digital Público accesible desde cualquier navegador móvil al escanear el código QR del empaque, traduciendo de forma inédita la telemetría física en una métrica predictiva de calidad sensorial en taza.

// ============================================================================
// SECCIÓN 10: CONTRIBUCIÓN INNOVADORA
// ============================================================================
= Contribución Innovadora:

Nuestra propuesta destaca como una solución soberana que empodera al sector cafetalero nicaragüense para gestionar y controlar autónomamente sus propios datos de trazabilidad, eliminando la dependencia de plataformas y licencias extranjeras. La innovación incorpora hardware de bajo costo basado en 4 nodos ESP32 DevKitC alojados en gabinetes herméticos industriales IP67 con aislamiento óptico PC817 y bus industrial RS-485 (MAX485). La instrumentación integra electrodo de pH líquido industrial, sonda impermeable DS18B20, estación agroclimática BME280, sensor capacitivo de humedad de suelo v1.2 y sonda de pH de terreno para finca y fermentación; así como sonda de platino PT100 (MAX31865), termopar Tipo K (MAX31855), sensores SHT31 y DHT22 y celda de carga de 50 kg (HX711) para secado solar, pesaje y bodega. A nivel de comunicaciones, se descartó formalmente el uso de LoRa en bandas sub-GHz —que exigiría trámites de homologación y concesiones ante TELCOR, transceptores externos (SX1276) y torres repetidoras en montaña—, estandarizando la conectividad en las interfaces nativas BLE y Wi-Fi local (2.4 GHz) del ESP32 bajo una arquitectura Offline-First con protocolo Store and Forward. Esto permite digitalizar curvas críticas de fermentación y secado de forma inalterable (hash SHA-256) directamente en fincas montañosas sin cobertura celular.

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
  caption: [Modelo de Negocios CANVAS],
  canvas-diagram(),
)

#figure-note[Modelo de Negocio CANVAS, realizado por el equipo Luban.]

// ============================================================================
// SECCIÓN 13: PLAN DE IMPLEMENTACIÓN
// ============================================================================
= Plan de Implementación

La propuesta se ejecutará en 6 meses mediante tres etapas:

#pad(left: 0.8cm)[
  + *Meses 1–2 (Hardware y Firmware):* Ensamble de los 4 nodos basados en ESP32 con sus sensores industriales en gabinetes herméticos IP67 y desarrollo del firmware en #box[C/C++].
  + *Meses 3–4 (Plataforma Cloud y QR):* Configuración del servidor integrado en Azure VM (instancia B2s) con backend en Rust (Axum), NATS para manejo de eventos cuando sea requerido, base de datos PostgreSQL (modelo relacional + JSONB), frontend unificado en Vue 3 con Vite (Multi-Entry), aplicación de escritorio Tauri para acopio y motor generador de pasaportes con códigos QR dinámicos.
  + *Meses 5–6 (Validación en Campo):* Despliegue piloto y pruebas de usabilidad en campo.
]

Los recursos requeridos son el equipo multidisciplinario #team-name y un presupuesto de #format-cordobas(grand-total) para componentes de hardware y nube. Participarán activamente pequeños/medianos productores, cooperativas socias y catadores Q-Graders. El principal desafío es la exposición de la electrónica a la extrema variabilidad climática de las fincas, lo cual se mitigará encapsulando los circuitos en gabinetes herméticos industriales IP67 con aislamiento eléctrico PC817. La resistencia a la adopción digital se enfrentará mediante una interfaz móvil de solo lectura (Visor Local con semáforo visual) en finca y un acceso universal sin instalación de aplicaciones mediante el escaneo del código QR del empaque, apoyado por capacitaciones directas que garanticen la soberanía técnica de los productores sobre sus datos.

// ============================================================================
// SECCIÓN 14: EVALUACIÓN DE IMPACTO
// ============================================================================
= Evaluación de Impacto:

La propuesta beneficiará directamente a cerca de un centenar y medio de pequeños y medianos caficultores de unas tres cooperativas piloto nicaragüenses, e indirectamente a exportadores, catadores y compradores internacionales, con el potencial de escalar a más de un millar y medio de productores a mediano plazo. El impacto esperado es el empoderamiento tecnológico mediante la soberanía y control de sus datos de origen, fermentación y curvas de secado del grano, respaldando la calidad de taza y permitiendo negociar mejores precios, con un potencial de valorización en el mercado de especialidad de casi ciento cuarenta dólares por libra. El éxito se medirá mediante cuatro indicadores clave:

#pad(left: 0.8cm)[
  + Porcentaje de incremento en el precio promedio de venta del café.
  + Índice de adopción de la plataforma por los productores.
  + Volumen de lotes que demuestran consistencia técnica.
  + Número de escaneos de los códigos QR dinámicos impresos en el empaque por parte de tostadores globales.
]

// ============================================================================
// SECCIÓN 15: REFERENCIAS
// ============================================================================
= Referencias

#bibliography("report/references.bib", style: "apa", full: true, title: none)

// SITRACAFE — Presentación Ejecutiva (Tema Greenhouse · Touying 0.7.4)
// Equipo Lubanic · Centro Tecnológico Taller Luban (INATEC)
// IV Edición del Rally Nacional de Innovación "Nicaragua Innova" 2026

#import "@preview/touying:0.7.4": *
#import "template.typ": *
#import "@preview/codetastic:0.2.2": qrcode

#show: greenhouse-theme.with(
  aspect-ratio: "16-9",
  config-common(breakable: false),
  config-info(
    title: [SITRACAFE],
    subtitle: [Sistema Inteligente de Trazabilidad de Café Especial — IoT Offline-First para calidad SCA y cumplimiento EUDR],
    author: [Equipo Lubanic],
    institution: [Centro Tecnológico Taller Luban (INATEC) · Rally Nicaragua Innova 2026],
    date: datetime(year: 2026, month: 12, day: 8),
  ),
)

#set text(font: "Liberation Sans", size: 16pt)
#show raw: set text(font: ("DejaVu Sans Mono", "Liberation Mono"))

// Datos de demostración para el código QR del micro-lote
#let lote-qr-data = "SITRACAFE - Pasaporte Digital\nLote: #DIP-2026-042\nFinca: El Paraiso (Dipilto, Nueva Segovia)\nVariedad: Geisha | Proceso: Honey\nPuntaje SCA: 88.5 / 100 (Catacion Externa)\npH Fermentacion: 4.3 | Temp Secado Max: 36.8 C\nHumedad Grano: 11.2% | EUDR: Libre Deforestacion\nEquipo: Lubanic (Rally Nicaragua Innova 2026)"

// ═══════════════════════════════════════════
// SLIDE 1: PORTADA
// ═══════════════════════════════════════════
#title-slide()

#speaker-note[
  Bienvenidos al proyecto SITRACAFE del equipo Lubanic, del Centro Tecnológico Taller Luban de INATEC. Presentamos un sistema inteligente de trazabilidad para café especial diseñado para operar sin internet en el campo nicaragüense, transformando la telemetría poscosecha en evidencia verificable de calidad y cumplimiento internacional.
]

// ═══════════════════════════════════════════
// SLIDE 2: SECCIÓN 1 — EL PROBLEMA
// ═══════════════════════════════════════════
= El Problema: Valor Oculto en la Poscosecha

#speaker-note[
  Comencemos analizando por qué pequeños productores y cooperativas pierden valor comercial incluso cuando cosechan café de alta genética.
]

// ═══════════════════════════════════════════
// SLIDE 3: DATOS Y BRECHA TÉCNICA
// ═══════════════════════════════════════════
== Sin datos auditables, el café especial se castiga como genérico

#cols(columns: (1fr, 1.05fr), gutter: 18pt)[
  #stack(spacing: 0.8em,
    growth-stat([Récord Taza de Excelencia 2026], [US\$ 140/lb], trend: [US\$ 14,000/qq · Compradores de 19 países], accent: palette.primary),
    pane-card([¿Qué exige el mercado especializado?], [
      - *Origen trazable:* Finca, altura, variedad y polígono EUDR.
      - *Proceso medible:* Curvas de fermentación y secado.
      - *Respaldo técnico:* Puntaje oficial SCA (≥ 80 pts).
    ], accent: palette.dark),
  )
][
  #bloom-box([La Brecha en Beneficios Locales], [
    - *Registros en papel:* Bitácoras manuales fragmentadas e imposibles de auditar.
    - *Poscosecha a ciegas:* Sin control de pH (4.2–4.5) ni temperatura de secado (< 40 °C).
    - *Pérdida de valor:* Sin evidencia técnica, micro-lotes finos se pagan como café genérico.
  ])
]

#speaker-note[
  En el mercado de especialidad, Nicaragua alcanzó un récord de 140 dólares por libra en la Taza de Excelencia 2026. Sin embargo, los compradores pagan por evidencia científica: mantener el pH entre 4.2 y 4.5, no exceder los 40 grados Celsius en el secado y demostrar cumplimiento EUDR libre de deforestación. Hoy, la falta de instrumentación obliga a muchos productores a vender excelente genética como café genérico.
]

// ═══════════════════════════════════════════
// SLIDE 4: COMPARATIVA COMPETITIVA
// ═══════════════════════════════════════════
== SITRACAFE frente a la bitácora en papel y el software extranjero

#cols(columns: (1fr, 1fr, 1.15fr), gutter: 14pt,
  pane-card([Papel Manual], [
    - *Captura:* Subjetiva y lenta
    - *Conectividad:* No aplica
    - *Costo:* Pérdida de margen
    - *Soberanía:* Datos dispersos
    - *Calidad SCA:* Sin respaldo
  ], accent: palette.iron),
  pane-card([Software Extranjero], [
    - *Captura:* Manual o parcial
    - *Conectividad:* Exige Internet 24/7
    - *Costo:* Licencias USD altas
    - *Soberanía:* Nube foránea
    - *Calidad SCA:* Solo bitácora
  ], accent: palette.accent),
  conservatory-highlight([SITRACAFE (Lubanic)], [
    - *Captura:* Automatizada IoT IP67
    - *Conectividad:* Offline-First real
    - *Costo:* C\$ 26,430 MVP accesible
    - *Soberanía:* 100% del productor
    - *Calidad SCA:* Modelo físico-químico
  ], accent: palette.primary),
)

#speaker-note[
  Al comparar nuestras alternativas, el papel manual no resiste auditorías y las plataformas extranjeras como Cropster exigen conectividad constante y licencias costosas en dólares. SITRACAFE combina instrumentación industrial IP67, operación offline-first, soberanía de datos para la cooperativa y un modelo que relaciona telemetría física-química con la calidad organoléptica SCA.
]

// ═══════════════════════════════════════════
// SLIDE 5: SECCIÓN 2 — INGENIERÍA IOT
// ═══════════════════════════════════════════
= Ingeniería IoT & Red Offline-First

#speaker-note[
  Ahora veamos cómo funciona la arquitectura de hardware y comunicaciones que hace posible esta trazabilidad en condiciones reales de montaña.
]

// ═══════════════════════════════════════════
// SLIDE 6: CADENA DE VALOR
// ═══════════════════════════════════════════
== Cadena de valor trazable de la finca al tostador global

#align(center)[
  #image("assets/value-chain.svg", width: 100%, fit: "contain")
]

#cols(columns: (1fr, 1fr, 1fr), gutter: 14pt,
  pane-card([1. Instrumentación IP67], [
    Sondas industriales en finca, fermentación, secado y bodega resistente a humedad extrema.
  ], accent: palette.primary),
  pane-card([2. Red Offline-First], [
    Captura local sin internet mediante protocolo *Store & Forward* en Colector y Gateway.
  ], accent: palette.dark),
  pane-card([3. Defensa del Precio], [
    Respaldo auditable de proceso, polígono EUDR y catación externa Q-Grader vía QR.
  ], accent: palette.accent),
)

#speaker-note[
  SITRACAFE acompaña el grano desde la finca hasta la exportación. Primero capturamos variables críticas con nodos protegidos IP67; luego resguardamos los datos localmente mediante Store and Forward sin depender de internet continuo; y finalmente traducimos esas curvas en un pasaporte digital que defiende el precio prémium ante tostadores internacionales.
]

// ═══════════════════════════════════════════
// SLIDE 7: ARQUITECTURA HARDWARE + EDGE
// ═══════════════════════════════════════════
== Arquitectura desacoplada: 4 nodos ESP32 IP67 + Store & Forward

#align(center)[
  #image("assets/infra-flow.svg", width: 100%, fit: "contain")
]

#cols(columns: (1fr, 1fr), gutter: 16pt,
  pane-card([4 Nodos de Sensores (ESP32 DevKitC)], [
    - *Finca:* BME280 (clima), humedad de suelo y sonda pH terreno.
    - *Fermentación:* Electrodo pH líquido industrial + DS18B20.
    - *Secado:* Sonda PT100, termopar K, SHT31 y celda de carga 50 kg.
    - *Bodega:* Monitoreo ambiental DHT22 y bus RS-485.
  ], accent: palette.primary),
  pane-card([Desacoplamiento Edge-to-Cloud], [
    - *Cero carga para el productor:* El teléfono nunca sube datos a la nube.
    - *Colector Local:* Persiste las lecturas en memoria no volátil.
    - *Gateway de Enlace:* Sincroniza de forma asíncrona con el servidor (Vue 3, Axum, NATS, PostgreSQL) al detectar señal.
  ], accent: palette.dark),
)

#speaker-note[
  Nuestra arquitectura desacopla la captura en campo de la sincronización en la nube. Cuatro nodos ESP32 con encapsulado IP67 miden clima, pH, temperatura de masa, peso y humedad. Todo se almacena en el Colector Local y el Gateway lo envía de forma asíncrona cuando hay enlace WAN, liberando al caficultor de cualquier tarea técnica de subida.
]

// ═══════════════════════════════════════════
// SLIDE 8: PROPUESTA DE CONECTIVIDAD LOCAL
// ═══════════════════════════════════════════
== Conectividad Rural en Banda Libre 2.4 GHz (BLE + Wi-Fi)

#cols(columns: (1fr, 1fr, 1fr), gutter: 14pt,
  pane-card([Banda Libre 2.4 GHz], [
    Operación en espectro ISM de uso libre, sin torres repetidoras ni infraestructura compleja en montaña.
  ], accent: palette.primary),
  pane-card([Silicio Nativo ESP32], [
    BLE y Wi-Fi integrados de fábrica en el microcontrolador, reduciendo costo y puntos de falla en campo.
  ], accent: palette.dark),
  pane-card([Acceso Directo en Patio], [
    Cualquier smartphone consulta las lecturas del Colector Local en sitio sin depender de cobertura celular.
  ], accent: palette.accent),
)

#propagation-box([Propuesta Store & Forward], [
  Los datos se resguardan localmente en memoria no volátil y el Gateway sincroniza con la nube de forma asíncrona al detectar señal.
], accent: palette.primary, compact: true)

#speaker-note[
  Nuestra propuesta de conectividad estandariza la comunicación en banda libre de 2.4 gigahertz mediante Bluetooth Low Energy y Wi-Fi local nativos en el ESP32. Esto reduce costos de hardware, evita instalar torres repetidoras en montaña y permite que cualquier caficultor consulte su lote directamente desde su teléfono, mientras el Gateway sincroniza en segundo plano cuando hay conexión.
]

// ═══════════════════════════════════════════
// SLIDE 9: SECCIÓN 3 — TRES EXPERIENCIAS
// ═══════════════════════════════════════════
= Tres Experiencias para Tres Realidades

#speaker-note[
  La plataforma adapta su interfaz a cada usuario de la cadena: el productor en el patio, el equipo de acopio en la cooperativa y el comprador internacional.
]

// ═══════════════════════════════════════════
// SLIDE 10: VISOR LOCAL DEL PRODUCTOR
// ═══════════════════════════════════════════
== Visor Local del Productor: monitoreo en patio sin internet

#cols(columns: (1fr, 1.55fr), gutter: 20pt)[
  #align(center)[
    #image("assets/app-visor-mobile.png", height: 11.8cm, fit: "contain")
  ]
][
  #pane-card([Operación Offline en Finca (`/visor`)], [
    - *Conexión directa BLE / Wi-Fi:* Lectura instantánea del Colector Local sin cobertura celular.
    - *Control de fermentación:* Semáforo de acidez en ventana óptima *pH 4.2–4.5*.
    - *Alerta térmica preventiva:* Aviso inmediato antes de superar los *40 °C* en secado.
    - *Transparencia de estado:* Muestra sincronización *Store & Forward* real sin prometer nube falsa.
  ], accent: palette.primary)

  #growth-stat([Rol del Celular], [Solo Lectura], trend: [Cero responsabilidad de subida a la nube], accent: palette.accent, compact: true)
]

#speaker-note[
  El Visor Local del Productor está pensado para usarse en el patio o beneficio húmedo sin internet. Conectado por Bluetooth al Colector Local, el caficultor monitorea en tiempo real el pH de fermentación y la temperatura del secador, recibiendo alertas preventivas antes de dañar el lote, sin asumir ninguna responsabilidad de sincronización hacia la nube.
]

// ═══════════════════════════════════════════
// SLIDE 11: PORTAL DE COOPERATIVA
// ═══════════════════════════════════════════
== Portal de Cooperativa: acopio, EUDR y catación Q-Grader

#cols(columns: (1.55fr, 1fr), gutter: 18pt)[
  #align(center)[
    #image("assets/app-cooperativa-desktop.png", width: 100%, fit: "contain")
  ]
][
  #pane-card([Estación de Acopio (`/cooperativa`)], [
    - *Recepción de micro-lotes:* Auditoría de curvas pH, temperatura y peso desde bodega.
    - *Validación EUDR:* Polígono georreferenciado libre de deforestación post-2020.
    - *Neutralidad Q-Grader:* Aloja puntajes de laboratorios externos certificados (no autoevalúa).
    - *Etiquetado QR:* Generación lista para sacos GrainPro de 69 kg.
  ], accent: palette.dark)
]

#speaker-note[
  En la estación de acopio, el personal de la cooperativa utiliza el Portal de Cooperativa en escritorio para consolidar micro-lotes, validar los polígonos satelitales EUDR y registrar los dictámenes emitidos por catadores Q-Grader externos e independientes. Desde aquí se imprimen las etiquetas QR para los sacos de exportación.
]

// ═══════════════════════════════════════════
// SLIDE 12: PASAPORTE DIGITAL DE LOTE
// ═══════════════════════════════════════════
== Pasaporte Digital de Lote: evidencia directa vía QR

#cols(columns: (0.95fr, 1.35fr, 0.95fr), gutter: 14pt)[
  #align(center)[
    #image("assets/app-pasaporte-mobile.png", height: 11.6cm, fit: "contain")
  ]
][
  #pane-card([Lote Demo `#DIP-2026-042`], [
    - *Origen:* Finca El Paraíso, Dipilto (1,450 msnm).
    - *Perfil:* Geisha Honey · *88.5 pts SCA* (Q-Lab externo).
    - *Telemetría:* pH 4.3 · Secado 36.8 °C · Humedad 11.2%.
    - *Acceso universal:* Web móvil sin instalar aplicaciones.
  ], accent: palette.primary)

  #seed-tag([EUDR Post-2020 Verificado], accent: palette.primary)
][
  #conservatory-highlight([Escanear Pasaporte], [
    #align(center)[
      #qrcode(lote-qr-data, width: 4.3cm)
    ]
    Datos de demostración del lote `#DIP-2026-042`.
  ], accent: palette.accent)
]

#speaker-note[
  Finalmente, el comprador o tostador internacional escanea el código QR del saco o bolsa y abre el Pasaporte Digital de Lote en su navegador, sin instalar ninguna aplicación. En pantalla verifica el origen en Dipilto, la variedad Geisha, el cumplimiento EUDR, las curvas de beneficiado y el puntaje SCA de 88.5 certificado por laboratorio externo.
]

// ═══════════════════════════════════════════
// SLIDE 13: SECCIÓN 4 — VIABILIDAD Y EQUIPO
// ═══════════════════════════════════════════
= Viabilidad, Plan y Equipo

#speaker-note[
  Cerramos nuestra presentación con la viabilidad financiera del prototipo mínimo viable, su modelo de sostenibilidad y el equipo multidisciplinario detrás de SITRACAFE.
]

// ═══════════════════════════════════════════
// SLIDE 14: PRESUPUESTO, CANVAS Y RUTA
// ═══════════════════════════════════════════
== Presupuesto MVP accesible (C\$ 26,430) y ruta de 6 meses

#cols(columns: (1fr, 1fr, 1fr, 1fr), gutter: 12pt,
  growth-stat([Presupuesto MVP], [C\$ 26,430], trend: [Prototipo completo], accent: palette.primary),
  growth-stat([Hardware IP67], [C\$ 14,230], trend: [54% · 4 ESP32 + sondas], accent: palette.dark),
  growth-stat([Cloud y Software], [C\$ 12,200], trend: [46% · Azure 12m + API], accent: palette.accent),
  growth-stat([Escalamiento], [1,500+], trend: [Meta desde 150 pilotos], accent: palette.primary),
)

#cols(columns: (1fr, 1fr), gutter: 16pt,
  pane-card([Sostenibilidad CANVAS (3 Ingresos)], [
    - *Kits IoT de bajo costo* para fincas y beneficios húmedos.
    - *Suscripción accesible* a cooperativas por pasaportes QR ilimitados.
    - *Servicio técnico local* de calibración de sondas ciclo a ciclo.
  ], accent: palette.accent),
  pane-card([Plan de Implementación (6 Meses)], [
    - *Meses 1–2:* Ensamble IP67 y firmware C en ESP32.
    - *Meses 3–4:* Backend Azure, motor QR y portal web.
    - *Meses 5–6:* Piloto en campo con productores y Q-Graders.
  ], accent: palette.primary),
)

#speaker-note[
  El presupuesto total del prototipo mínimo viable es de 26,430 córdobas, dividido en 14,230 para hardware industrial y 12,200 para infraestructura cloud en Azure y desarrollo de software. El modelo CANVAS se sostiene mediante la venta de kits IoT, suscripciones accesibles para cooperativas y mantenimiento técnico local, con un plan de ejecución de seis meses hacia tres cooperativas piloto.
]

// ═══════════════════════════════════════════
// SLIDE 15: EQUIPO MULTIDISCIPLINARIO
// ═══════════════════════════════════════════
== Equipo Lubanic · Centro Tecnológico Taller Luban (INATEC)

#cols(columns: (1fr, 1fr), gutter: 14pt,
  pane-card([Herman José Rodríguez González], [
    - Técnico Superior en Mecatrónica
    - *Rol:* Líder de Proyecto
  ], accent: palette.primary),
  pane-card([Pablo Alejandro Mayorga López], [
    - Técnico Superior en Automatización Eléctrica
    - *Rol:* Investigador
  ], accent: palette.dark),
)

#cols(columns: (1fr, 1fr), gutter: 14pt,
  pane-card([José Daniel Miranda Pérez], [
    - Aplicación de desarrollo con Microcontroladores
    - *Rol:* Multimedia y Firmware
  ], accent: palette.accent),
  pane-card([Mauro Santiago Espinoza Rodríguez], [
    - Técnico Superior en Manufactura Industrial
    - *Rol:* Investigador
  ], accent: palette.primary),
)

#propagation-box([Desafío & Tutoría], [
  *Desafío:* Trazabilidad y comercialización del café especial (Innovación de Procesos u Organizacional) · *Tutoría:* Verónica Josefa Meza Barahona.
], accent: palette.dark, compact: true)

#speaker-note[
  Nuestro equipo multidisciplinario Lubanic del Centro Tecnológico Taller Luban reúne especialidades en mecatrónica, automatización eléctrica, microcontroladores y manufactura industrial.
]

// ═══════════════════════════════════════════
// SLIDE 16: VISTA PREVIA EN LÍNEA (QR)
// ═══════════════════════════════════════════
== Vista Previa Interactiva en Línea

#cols(columns: (1fr, 1.45fr), gutter: 18pt)[
  #conservatory-highlight([Escanear Demo Web], [
    #align(center)[
      #qrcode("https://sitracafe.netlify.app/", width: 5.0cm)
    ]
    #align(center)[
      #link("https://sitracafe.netlify.app/")[`https://sitracafe.netlify.app/`]
    ]
  ], accent: palette.primary)
][
  #pane-card([Explora la interfaz desde tu dispositivo], [
    - *Visor Local (`/visor`):* Telemetría de pH y alertas térmicas.
    - *Cooperativa (`/cooperativa`):* Acopio, EUDR y catación Q.
    - *Pasaporte (`/pasaporte`):* Trazabilidad del lote `#DIP-2026-042`.
  ], accent: palette.dark)

  #terracotta-box([Aviso de Demostración], [
    *Solo vista previa de interfaz:* Esta plataforma web es una demostración interactiva con datos simulados; aún no está implantada en producción con hardware IoT en vivo.
  ])
]

#speaker-note[
  Les invitamos a escanear este código QR para explorar la vista previa interactiva de SITRACAFE en sitracafe.netlify.app. Aclaramos que se trata únicamente de una demostración de la interfaz con datos simulados, ya que el sistema aún no está implantado en producción con sensores en campo.
]

// ═══════════════════════════════════════════
// SLIDE 17: CIERRE
// ═══════════════════════════════════════════
#ending-slide[¡Muchas Gracias!]

#speaker-note[
  Muchas gracias por su atención. Quedamos a su disposición para preguntas y demostración en vivo de SITRACAFE.
]

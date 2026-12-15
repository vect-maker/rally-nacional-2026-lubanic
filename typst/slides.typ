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
    subtitle: [Sistema Inteligente de Trazabilidad de Café Especial — IoT Offline-First para calidad en taza y origen verificable],
    author: [Equipo Lubanic],
    institution: none,
    date: datetime(year: 2026, month: 12, day: 8),
  ),
)

#set text(font: ("Adwaita Sans", "Liberation Sans"), size: 16pt)
#show raw: set text(font: ("JetBrainsMono NF", "DejaVu Sans Mono"))

// ═══════════════════════════════════════════
// SLIDE 1: PORTADA + EQUIPO
// ═══════════════════════════════════════════
#title-slide(
  challenge: [
    *Desafío:* Trazabilidad y comercialización del café especial \
    *Categoría:* Innovación de Procesos u Organizacional
  ],
  team: [
    - *Herman José Rodríguez González*
    - *Pablo Alejandro Mayorga López*
    - *José Daniel Miranda Pérez*
    - *Mauro Santiago Espinoza Rodríguez*
  ],
  mentor: [*Tutoría:* Verónica Josefa Meza Barahona],
)

#speaker-note[
  Bienvenidos al proyecto SITRACAFE del equipo Lubanic. Presentamos un sistema inteligente de trazabilidad para café especial diseñado para operar sin internet en el campo nicaragüense, transformando el cuidado en poscosecha en evidencia verificable de calidad y origen.
]

// ═══════════════════════════════════════════
// SLIDE 2: EL PROBLEMA (CUALITATIVO)
// ═══════════════════════════════════════════
== Sin historia ni evidencia, el café especial pierde su identidad

#cols(columns: (1.05fr, 1fr), gutter: 18pt)[
  #stack(spacing: 0.8em,
    specimen-quote([
      El comprador de especialidad no solo busca un buen grano: busca la historia verificable y el cuidado detrás de cada taza.
    ], attribution: [Mercado Internacional de Café Especial]),
    pane-card([¿Qué valora el mercado especializado?], [
      - *Identidad y origen:* Quién cultivó el lote, en qué territorio y bajo qué prácticas sostenibles.
      - *Cuidado artesanal:* Cómo se protegió el carácter sensorial durante la fermentación y el secado.
      - *Confianza independiente:* Respaldo claro que honra la calidad real en taza.
    ], accent: palette.dark),
  )
][
  #bloom-box([La realidad en beneficios locales], [
    - *Memoria frágil en papel:* Bitácoras manuales fragmentadas que no logran transmitir el esfuerzo del productor.
    - *Decisiones a ciegas:* Cambios sutiles en fermentación o secado que apagan los aromas antes de detectarse.
    - *Talento invisibilizado:* Micro-lotes excepcionales terminan mezclados como café genérico, sin diferenciación ni orgullo de origen.
  ])
]

#speaker-note[
  Nicaragua produce cafés de talla mundial. Sin embargo, en el beneficio local la historia del grano suele perderse en libretas de papel o decisiones tomadas a ciegas. Sin una forma clara y confiable de mostrar cómo se cuidó cada etapa, el talento del caficultor queda invisible y su micro-lote termina tratándose como café genérico.
]

// ═══════════════════════════════════════════
// SLIDE 3: COMPARATIVA COMPETITIVA
// ═══════════════════════════════════════════
== SITRACAFE frente a la bitácora en papel y el software extranjero

#cols(columns: (1fr, 1fr, 1.15fr), gutter: 14pt,
  pane-card([Papel Manual], [
    - *Registro:* Frágil y subjetivo
    - *Acceso en campo:* Sin respaldo digital
    - *Soberanía:* Memoria dispersa
    - *Confianza:* Difícil de verificar
    - *Diferenciación:* El lote se diluye
  ], accent: palette.iron),
  pane-card([Software Extranjero], [
    - *Registro:* Carga manual pesada
    - *Acceso en campo:* Exige internet continuo
    - *Soberanía:* Datos en nube ajena
    - *Adopción:* Costoso y complejo
    - *Enfoque:* Genérico, lejano al patio
  ], accent: palette.accent),
  conservatory-highlight([SITRACAFE (Lubanic)], [
    - *Registro:* Continuo y sin fricción
    - *Acceso en campo:* Offline-First real
    - *Soberanía:* 100% del productor
    - *Adopción:* Apropiado y accesible
    - *Enfoque:* Convierte el cuidado en valor
  ], accent: palette.primary),
)

#speaker-note[
  Al comparar las alternativas disponibles, el papel manual es frágil y no transmite confianza al comprador, mientras que las plataformas extranjeras exigen conectividad permanente, licencias costosas y flujos ajenos al campo nicaragüense. SITRACAFE nace desde la realidad rural: acompaña el oficio sin internet, respeta la soberanía de los datos y traduce el cuidado del proceso en diferenciación comercial.
]

// ═══════════════════════════════════════════
// SLIDE 4: CADENA DE VALOR
// ═══════════════════════════════════════════
== Cadena de valor trazable de la finca al tostador global

#align(center)[
  #image("assets/value-chain.svg", width: 100%, fit: "contain")
]

#cols(columns: (1fr, 1fr, 1fr), gutter: 14pt,
  pane-card([1. Cuidado en Origen], [
    Acompañamiento continuo en finca, fermentación, secado y bodega sin interrumpir el oficio tradicional.
  ], accent: palette.primary),
  pane-card([2. Continuidad Offline-First], [
    Resguardo local seguro en montaña mediante *Store & Forward*, sin exigir internet ni tareas técnicas al productor.
  ], accent: palette.dark),
  pane-card([3. Confianza y Diferenciación], [
    Historia verificable del proceso, origen en finca y catación externa Q-Grader compartida vía QR.
  ], accent: palette.accent),
)

#speaker-note[
  SITRACAFE acompaña el grano desde la finca hasta el tostador. Primero protege cada etapa crítica sin alterar las rutinas del beneficio; luego resguarda la información en campo mediante Store and Forward sin depender de internet; y finalmente convierte ese cuidado en un pasaporte digital que genera confianza ante compradores internacionales.
]

// ═══════════════════════════════════════════
// SLIDE 5: ARQUITECTURA DESACOPLADA
// ═══════════════════════════════════════════
== Arquitectura desacoplada: captura en campo sin carga técnica

#align(center)[
  #image("assets/infra-flow.svg", width: 100%, fit: "contain")
]

#cols(columns: (1fr, 1fr), gutter: 16pt,
  pane-card([Sensores pensados para el beneficio real], [
    - *Finca:* Clima y humedad del suelo que definen el carácter del terroir.
    - *Fermentación:* Evolución de acidez y temperatura para preservar notas limpias.
    - *Secado:* Estabilidad térmica y avance del grano sin dañar sus aromas.
    - *Bodega:* Resguardo ambiental para conservar la calidad hasta exportar.
  ], accent: palette.primary),
  pane-card([Simplicidad para el productor], [
    - *Cero carga operativa:* El teléfono solo observa; nunca asume subidas a la nube.
    - *Colector Local:* Resguarda cada lectura de forma segura en el beneficio.
    - *Gateway de Enlace:* Sincroniza en segundo plano al recuperar señal, sin intervención humana.
  ], accent: palette.dark),
)

#speaker-note[
  Nuestra arquitectura separa el trabajo de campo de la sincronización en la nube. Cuatro puntos de monitoreo protegidos contra humedad acompañan la finca, la fermentación, el secado y la bodega. Todo queda guardado localmente y el Gateway lo sincroniza en segundo plano cuando hay conexión, liberando al caficultor de cualquier complicación técnica.
]

// ═══════════════════════════════════════════
// SLIDE 6: CONECTIVIDAD RURAL LOCAL
// ═══════════════════════════════════════════
== Conectividad Rural Local: autonomía en la montaña

#cols(columns: (1fr, 1fr, 1fr), gutter: 14pt,
  pane-card([Autonomía en Finca], [
    Comunicación directa dentro del beneficio, sin depender de torres repetidoras ni infraestructura compleja en montaña.
  ], accent: palette.primary),
  pane-card([Tecnología Apropiada], [
    Conectividad local integrada en un solo módulo accesible, reduciendo costos de mantenimiento y puntos de falla.
  ], accent: palette.dark),
  pane-card([Acceso Directo en Patio], [
    Cualquier teléfono cercano consulta el estado del lote en sitio, incluso en zonas sin cobertura celular.
  ], accent: palette.accent),
)

#propagation-box([Enfoque Store & Forward], [
  La información permanece segura en el beneficio y viaja a la nube de forma transparente apenas el Gateway detecta conectividad.
], accent: palette.primary, compact: true)

#speaker-note[
  Nuestra propuesta de conectividad prioriza la autonomía rural: los nodos conversan localmente dentro de la finca sin necesitar torres ni cobertura celular. Cualquier productor puede consultar su lote en el patio desde su teléfono, mientras el sistema sincroniza hacia la nube únicamente cuando existe enlace disponible.
]

// ═══════════════════════════════════════════
// SLIDE 6: VISOR LOCAL DEL PRODUCTOR
// ═══════════════════════════════════════════
== Visor Local del Productor: tranquilidad en el patio sin internet

#cols(columns: (1fr, 1.55fr), gutter: 20pt)[
  #align(center)[
    #image("assets/app-visor-mobile.png", height: 11.8cm, fit: "contain")
  ]
][
  #pane-card([Acompañamiento en Finca (`/visor`)], [
    - *Lectura cercana sin señal:* Consulta directa junto al tanque o patio de secado, sin depender de cobertura.
    - *Guía clara en fermentación:* Semáforo intuitivo que respalda la decisión del punto óptimo de lavado.
    - *Cuidado preventivo del secado:* Aviso temprano antes de que el exceso de calor afecte el perfil de taza.
    - *Cero estrés tecnológico:* Muestra el respaldo local real sin exigir internet ni subidas manuales.
  ], accent: palette.primary)

  #fern-card([Enfoque Humano], [
    La tecnología acompaña el criterio y la experiencia del productor sin complicar su jornada diaria.
  ], accent: palette.accent)
]

#speaker-note[
  El Visor Local del Productor está diseñado para brindar tranquilidad en el patio o beneficio húmedo. Sin necesidad de internet, el caficultor observa señales claras sobre la fermentación y el secado para tomar decisiones oportunas a tiempo, protegiendo su cosecha sin cargar con tareas técnicas.
]

// ═══════════════════════════════════════════
// SLIDE 7: PORTAL DE COOPERATIVA
// ═══════════════════════════════════════════
== Portal de Cooperativa: transparencia, origen y catación neutral

#cols(columns: (1.55fr, 1fr), gutter: 18pt)[
  #align(center)[
    #image("assets/app-cooperativa-desktop.png", width: 100%, fit: "contain")
  ]
][
  #pane-card([Gestión Justa en Acopio (`/cooperativa`)], [
    - *Reconocimiento por micro-lote:* Cada familia conserva la identidad y el mérito de su propio café.
    - *Certeza de origen:* Parcelas georreferenciadas con manejo sostenible para mercados exigentes.
    - *Ética y neutralidad:* Aloja dictámenes de catadores externos Q-Grader, sin autoevaluar la calidad.
    - *Identidad lista para exportar:* Etiquetas QR que vinculan cada saco con su historia real.
  ], accent: palette.dark)
]

#speaker-note[
  En el centro de acopio, el Portal de Cooperativa fortalece la confianza organizacional: permite que cada familia productora conserve el mérito de su micro-lote, valida el origen georreferenciado de la finca y registra dictámenes independientes de catadores Q-Grader antes de emitir las etiquetas QR de exportación.
]

// ═══════════════════════════════════════════
// SLIDE 8: PASAPORTE DIGITAL DE LOTE
// ═══════════════════════════════════════════
== Pasaporte Digital de Lote: la historia del café en un QR

#cols(columns: (1fr, 1.55fr), gutter: 20pt)[
  #align(center)[
    #image("assets/app-pasaporte-mobile.png", height: 11.8cm, fit: "contain")
  ]
][
  #pane-card([Lote Demo `#DIP-2026-042`], [
    - *Origen con rostro:* Finca El Paraíso, Dipilto — café de altura cultivado con manejo sostenible.
    - *Identidad sensorial:* Variedad Geisha Honey con perfil floral respaldado por laboratorio Q-Lab externo.
    - *Proceso transparente:* Recorrido verificable de fermentación cuidadosa, secado lento y reposo en bodega.
    - *Acceso universal:* El comprador explora la historia desde su navegador, sin instalar aplicaciones.
  ], accent: palette.primary)

  #seed-tag([Origen Georreferenciado · Lote Verificado], accent: palette.primary)
]

#speaker-note[
  Finalmente, el comprador o tostador escanea el código QR del saco y descubre el Pasaporte Digital de Lote. Más allá de cifras aisladas, encuentra una historia viva y verificable: el territorio en Dipilto, la variedad Geisha Honey, el cuidado en el beneficiado, el respaldo de origen y la validación independiente del catador.
]

// ═══════════════════════════════════════════
// SLIDE 9: CIERRE + QR MOCK PAGE
// ═══════════════════════════════════════════
== ¡Muchas Gracias! · Explora la Vista Previa en Línea

#cols(columns: (1fr, 1.45fr), gutter: 18pt)[
  #conservatory-highlight([Escanear Demo Web], [
    #align(center)[
      #box(fill: white, radius: 6pt, inset: 10pt)[
        #qrcode("https://sitracafe.netlify.app/", width: 4.8cm)
      ]
    ]
    #align(center)[
      #link("https://sitracafe.netlify.app/")[#text(fill: palette.crema, `https://sitracafe.netlify.app/`)]
    ]
  ], accent: palette.accent)
][
  #pane-card([Explora la interfaz desde tu dispositivo], [
    - *Visor Local (`/visor`):* Acompañamiento en patio sin internet.
    - *Cooperativa (`/cooperativa`):* Acopio, origen y catación Q.
    - *Pasaporte (`/pasaporte`):* Historia del lote `#DIP-2026-042`.
  ], accent: palette.dark)

  #terracotta-box([Aviso de Demostración], [
    *Solo vista previa de interfaz:* Esta plataforma web es una demostración interactiva con datos simulados; aún no está implantada en producción con hardware IoT en vivo.
  ])
]

#speaker-note[
  Muchas gracias por su atención. Les invitamos a escanear este código QR para explorar la vista previa interactiva de SITRACAFE en sitracafe.netlify.app. Aclaramos que se trata de una demostración de interfaz con datos simulados mientras avanzamos hacia la validación con sensores en campo. Quedamos a su disposición para preguntas.
]

// Business Model Canvas modules data, prose renderer, and native Typst diagram

#let canvas-modules = (
  (
    title: "1. Socios Clave",
    items: (
      [*Pequeños y medianos productores de café especial y cooperativas locales:* Socios esenciales que adoptan la tecnología directamente en sus fincas para dar valor de origen a sus cosechas.],
      [*CONATRADEC y Sistema Nacional de Producción, Consumo y Comercio:* Aliados institucionales idóneos para validar la relevancia de los datos país y facilitar el contacto con mercados exportadores.],
      [*Laboratorios de Catación y Catadores Certificados (Q-Graders):* Profesionales que aportan los datos de calidad en taza (perfil sensorial) para ser ingresados en la plataforma y asociarse al historial del lote.],
      [*Proveedores locales de componentes electrónicos:* Para el suministro fluido y a bajo costo de microcontroladores ESP32 y sensores ambientales e industriales.],
    ),
  ),
  (
    title: "2. Actividades Clave",
    items: (
      [*Desarrollo de Hardware y Programación del Firmware:* Ensamble de los dispositivos de monitoreo y programación en C del microcontrolador ESP32 para realizar la lectura de datos físicos (temperatura, pH, peso y humedad).],
      [*Administración de Infraestructura Cloud:* Despliegue y mantenimiento de la base de datos en el servidor virtual de Azure para el almacenamiento seguro, centralización e integridad del historial de datos recopilados.],
      [*Generación de Pasaportes Digitales basados en QR:* Desarrollo de la plataforma web/móvil encargada de consolidar los datos históricos recopilados y transformarlos en códigos QR dinámicos listos para imprimirse e integrarse en el empaque.],
    ),
  ),
  (
    title: "3. Recursos Clave",
    items: (
      [*Equipo de Ingeniería Multidisciplinario (Lubanic):* Capacidad técnica colectiva del equipo en las áreas de robótica, electrónica, ciencia de datos y redes para desarrollar y dar soporte a la plataforma.],
      [*Infraestructura de Hardware de Bajo Costo:* Microcontroladores unificados ESP32, sensores físicos/químicos (pH, temperatura, humedad y peso) y materiales de fabricación accesibles.],
      [*Plataforma Web y Servidor Cloud (Azure VM):* Infraestructura en la nube encargada de procesar las consultas, almacenar los registros históricos de trazabilidad y servir la información al escanear los empaques.],
    ),
  ),
  (
    title: "4. Propuesta de Valor",
    items: (
      [*Soberanía Tecnológica y Control de Datos Propio:* Una solución soberana e independiente que permite a los pequeños y medianos productores gestionar y controlar de forma autónoma su propio historial de datos de trazabilidad, sin depender de costosos softwares extranjeros o licencias comerciales restrictivas.],
      [*Sistema Especializado de Trazabilidad Física y Química:* Plataforma enfocada puramente en registrar, recopilar y transparentar la historia técnica del café de especialidad mediante datos físicos (curvas de secado, peso, humedad) y químicos (pH y temperatura de fermentación), eliminando la subjetividad de la cadena postcosecha.],
      [*Respaldar la Calidad con Información de Origen:* Datos inalterables que sirven como soporte para que el productor demuestre de forma científica el cuidado técnico detrás de su café, ayudándole a justificar precios premium (de hasta US\$ 140 por libra en mercados especiales).],
    ),
  ),
  (
    title: "5. Relaciones con Clientes/Beneficiarios",
    items: (
      [*Transparencia Técnica Directa:* Creación de un vínculo de confianza absoluta entre el productor nacional y los compradores internacionales basado en el acceso a datos crudos, verídicos e inalterables.],
      [*Soporte Técnico de Alta Accesibilidad:* Relación cercana de asistencia técnica para la resolución de dudas sobre el funcionamiento de la plataforma y el mantenimiento básico de los sensores basados en tecnología abierta y económica.],
    ),
  ),
  (
    title: "6. Canales",
    items: (
      [*Códigos QR Físicos en el Empaque:* El canal directo, más importante y accesible del sistema. Se coloca físicamente en el empaque (sacos o bolsas) de café de exportación, permitiendo que cualquier tostador o comprador en el mundo acceda instantáneamente al historial de trazabilidad al escanearlo.],
      [*Aplicación Web y Móvil Lubanic:* El canal digital mediante el cual los pequeños y medianos productores visualizan el historial de datos recopilados por sus dispositivos y administran la información de sus lotes.],
      [*Cooperativas Cafetaleras Federadas:* Canal de distribución colectiva para presentar los dispositivos y facilitar la adopción masiva entre sus pequeños productores asociados.],
    ),
  ),
  (
    title: "7. Segmentos de Clientes/Beneficiarios",
    items: (
      [*Pequeños y Medianos Productores de Café de Especialidad en Nicaragua:* Caficultores enfocados en micro-lotes de alta calidad que necesitan herramientas accesibles para registrar y defender el valor real y el origen de su producto.],
      [*Exportadores y Cooperativas de Comercialización:* Entidades que consolidan café de múltiples fincas y requieren una herramienta digital sólida para organizar y transparentar la procedencia de cada lote comercializado.],
      [*Compradores y Tostadores Internacionales de Especialidad:* Clientes finales que exigen transparencia absoluta, consistencia y datos objetivos para respaldar sus adquisiciones en mercados de alta gama.],
    ),
  ),
  (
    title: "8. Estructura de Costos",
    items: (
      [*Componentes de Hardware y Materiales de Ensamble:* Costo unitario de los microcontroladores ESP32, sensores de medición física/química, gabinetes IP67 de protección y elementos de soldadura.],
      [*Infraestructura Digital en la Nube:* Costos de hosting mensual del servidor virtual de Azure para el almacenamiento del backend y bases de datos históricas de trazabilidad.],
      [*Costos de Ingeniería y Desarrollo del Proyecto:* Horas de desarrollo técnico invertidas por el equipo de ingeniería en la programación del firmware del ESP32, base de datos y diseño del pasaporte QR.],
    ),
  ),
  (
    title: "9. Fuentes de Ingresos",
    items: (
      [*Venta de Dispositivos de Captura de Datos:* Comercialización directa de los módulos de hardware basados en ESP32 con sus respectivos sensores a precios de bajo costo, diseñados a la medida de pequeños y medianos productores.],
      [*Planes de Suscripción para Trazabilidad en la Nube:* Tarifas accesibles para cooperativas o exportadores medianos por el almacenamiento de datos a largo plazo y la generación dinámica de pasaportes QR ilimitados para sus empaques.],
      [*Servicio de Soporte y Calibración de Sensores:* Contratación opcional de mantenimiento local para asegurar que los electrodos de pH y sensores de temperatura mantengan mediciones precisas ciclo tras ciclo.],
    ),
  ),
)

#let render-canvas-modules() = {
  for mod in canvas-modules {
    heading(level: 2, numbering: none, outlined: false)[#mod.title]
    pad(left: 0.6cm)[
      #list(marker: [•], spacing: 0.5em, ..mod.items)
    ]
  }
}

// ============================================================================
// DIAGRAMA NATIVO DEL MODELO DE NEGOCIOS CANVAS (ARQUITECTURA EN 4 BANDAS)
// ============================================================================
#let canvas-diagram() = {
  let c-bg = rgb("#f4f6f8")
  let c-border = rgb("#d5dde5")
  let c-navy = rgb("#1f4e78")
  let c-navy-soft = rgb("#e6eef6")
  let c-green = rgb("#15803d")
  let c-green-soft = rgb("#dcfce7")
  let c-green-tint = rgb("#f0fdf4")
  let c-green-border = rgb("#86efac")
  let c-amber = rgb("#b45309")
  let c-amber-soft = rgb("#fef3c7")
  let c-amber-tint = rgb("#fffbeb")
  let c-amber-border = rgb("#fde68a")
  let c-ink = rgb("#1e293b")
  let c-muted = rgb("#475569")

  let pill(label, fg: c-green, bg: c-green-soft) = box(
    fill: bg,
    radius: 3pt,
    inset: (x: 4.5pt, y: 2pt),
    text(size: 6.5pt, weight: "bold", fill: fg)[#label],
  )

  let item-card(title, desc, fill: rgb("#f8fafc"), stroke-col: c-border, inline: false) = block(
    width: 100%,
    fill: fill,
    stroke: 0.5pt + stroke-col,
    radius: 3pt,
    inset: (x: 4.5pt, y: 2.4pt),
  )[
    #set align(left)
    #set par(justify: false, leading: 0.32em)
    #if inline [
      #text(size: 6.2pt, weight: "bold", fill: c-ink)[#title]
      #h(2pt)
      #text(size: 5.9pt, fill: c-muted)[#desc]
    ] else [
      #text(size: 6.5pt, weight: "bold", fill: c-ink)[#title] \
      #v(0.08em)
      #text(size: 5.9pt, fill: c-muted)[#desc]
    ]
  ]

  let module-card(
    num,
    title,
    tag,
    items,
    fill: white,
    stroke-col: c-border,
    badge-fg: c-navy,
    badge-bg: c-navy-soft,
    item-fill: rgb("#f8fafc"),
    item-stroke: c-border,
    inline: false,
  ) = block(
    width: 100%,
    fill: fill,
    stroke: 0.65pt + stroke-col,
    radius: 4.5pt,
    inset: 4.5pt,
  )[
    #set align(left)
    #grid(
      columns: (auto, 1fr, auto),
      column-gutter: 4pt,
      align: (left + horizon, left + horizon, right + horizon),
      pill(num, fg: badge-fg, bg: badge-bg),
      text(size: 6.8pt, weight: "bold", fill: c-ink)[#title],
      text(size: 5.3pt, weight: "semibold", fill: c-muted)[#tag],
    )
    #v(2.5pt)
    #stack(
      dir: ttb,
      spacing: 2.4pt,
      ..items.map(it => item-card(it.title, it.desc, fill: item-fill, stroke-col: item-stroke, inline: inline)),
    )
  ]

  let band-label(title) = text(
    size: 6.3pt,
    weight: "bold",
    fill: c-muted,
    tracking: 0.5pt,
  )[#upper(title)]

  set align(left)
  set text(font: "Liberation Sans", fill: c-ink)
  set par(justify: false)

  block(
    width: 100%,
    fill: c-bg,
    stroke: 0.8pt + c-border,
    radius: 6pt,
    inset: 6.5pt,
    breakable: false,
  )[
    // Cabecera
    #grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      [
        #text(size: 10pt, weight: "bold", fill: c-navy)[MODELO DE NEGOCIOS CANVAS]
        #h(6pt)
        #pill("PROYECTO LUBANIC", fg: c-green, bg: c-green-soft) \
        #v(0.15em)
        #text(size: 7.2pt, fill: c-muted)[
          Sistema Inteligente de Trazabilidad Física y Química para Café Especial con Pasaporte Digital QR
        ]
      ],
      text(size: 6.5pt, weight: "semibold", fill: c-muted)[SITRACAFE · Nicaragua Innova 2026],
    )

    #v(4pt)
    #line(length: 100%, stroke: 0.6pt + c-border)
    #v(3.5pt)

    // Banda 1: Infraestructura y Alianzas (01 - 03)
    #band-label("I. Infraestructura, Alianzas y Operación")
    #v(2pt)
    #grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 6pt,
      module-card("01", "SOCIOS CLAVE", "RED", (
        (title: "Productores y Cooperativas", desc: "Adopción directa en fincas para validar cosechas."),
        (title: "CONATRADEC & MIFIC", desc: "Validación institucional para apertura a mercados."),
        (title: "Laboratorios y Q-Graders", desc: "Perfiles sensoriales certificados en el historial."),
        (title: "Proveedores Electrónicos", desc: "Suministro local de ESP32 y sondas a bajo costo."),
      )),
      module-card("02", "ACTIVIDADES CLAVE", "OPERACIÓN", (
        (title: "Hardware & Firmware", desc: "Ensamble y programación en C para pH, temp y humedad."),
        (title: "Infraestructura Cloud", desc: "Base de datos en Azure VM e integridad del historial."),
        (title: "Pasaportes QR Dinámicos", desc: "Consolidación de curvas y códigos QR en empaque."),
      )),
      module-card("03", "RECURSOS CLAVE", "ACTIVOS", (
        (title: "Equipo Lubanic", desc: "Ingeniería en robótica, electrónica, datos y redes."),
        (title: "Hardware Abierto", desc: "Nodos ESP32 y sensores industriales modulares."),
        (title: "Plataforma & Azure VM", desc: "Backend API y servidor web para consulta instantánea."),
      )),
    )

    #v(3.5pt)

    // Banda 2: Propuesta de Valor (Hero central - 04)
    #band-label("II. Núcleo Diferencial")
    #v(2pt)
    #block(
      width: 100%,
      fill: c-green-tint,
      stroke: 1.1pt + c-green,
      radius: 4.5pt,
      inset: 5.5pt,
    )[
      #grid(
        columns: (auto, 1fr, auto),
        column-gutter: 4.5pt,
        align: (left + horizon, left + horizon, right + horizon),
        pill("04", fg: c-green, bg: c-green-soft),
        text(size: 7.4pt, weight: "bold", fill: c-green)[PROPUESTA DE VALOR],
        text(size: 5.6pt, weight: "semibold", fill: c-green)[DIFERENCIAL],
      )
      #v(3.5pt)
      #grid(
        columns: (1fr, 1fr, 1fr),
        column-gutter: 6pt,
        item-card(
          "Soberanía Tecnológica",
          "Control autónomo del historial de trazabilidad sin suscripciones ni licencias extranjeras.",
          fill: white,
          stroke-col: c-green-border,
        ),
        item-card(
          "Trazabilidad Físico-Química",
          "Registro objetivo de curvas de secado, peso, humedad, pH y temperatura de fermentación.",
          fill: white,
          stroke-col: c-green-border,
        ),
        item-card(
          "Respaldo de Precios Premium",
          "Evidencia científica de origen y calidad en taza (hasta US$ 140/lb en Taza de Excelencia).",
          fill: white,
          stroke-col: c-green-border,
        ),
      )
    ]

    #v(3.5pt)

    // Banda 3: Mercado, Canales y Relaciones (05 - 07)
    #band-label("III. Mercado, Entrega y Relaciones")
    #v(2pt)
    #grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 6pt,
      module-card("05", "RELACIONES", "CONFIANZA", (
        (title: "Transparencia Técnica Directa", desc: "Confianza entre productor y comprador con datos auditables."),
        (title: "Soporte Técnico Accesible", desc: "Asistencia cercana y mantenimiento de sensores abiertos."),
      )),
      module-card("06", "CANALES", "ACCESO", (
        (title: "Códigos QR en Empaque", desc: "Acceso instantáneo al escanear sacos o bolsas de exportación."),
        (title: "App Web y Móvil Lubanic", desc: "Monitoreo en vivo y gestión de lotes para productores."),
        (title: "Cooperativas Federadas", desc: "Despliegue colectivo y adopción regional en fincas."),
      )),
      module-card("07", "SEGMENTOS", "MERCADO", (
        (title: "Productores Micro-Lotes", desc: "Pequeños y medianos caficultores de especialidad."),
        (title: "Exportadores y Cooperativas", desc: "Consolidadores que certifican procedencia por lote."),
        (title: "Tostadores Internacionales", desc: "Compradores que exigen consistencia y trazabilidad."),
      )),
    )

    #v(3.5pt)

    // Banda 4: Sostenibilidad Financiera (08 - 09)
    #band-label("IV. Estructura Financiera")
    #v(2pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 6pt,
      module-card(
        "08",
        "ESTRUCTURA DE COSTOS",
        "EGRESOS",
        (
          (title: "Hardware y Ensamble:", desc: "ESP32, sondas pH/temperatura, gabinetes IP67 y soldadura."),
          (title: "Infraestructura Cloud:", desc: "Hosting mensual Azure VM para backend y base de datos."),
          (title: "Ingeniería y Desarrollo:", desc: "Firmware en C, API y plataforma de pasaportes QR."),
        ),
        badge-fg: c-amber,
        badge-bg: c-amber-soft,
        item-fill: c-amber-tint,
        item-stroke: c-amber-border,
        inline: true,
      ),
      module-card(
        "09",
        "FUENTES DE INGRESOS",
        "RETORNOS",
        (
          (title: "Venta de Dispositivos IoT:", desc: "Módulos ESP32 con sensores a bajo costo para productores."),
          (title: "Planes de Suscripción Cloud:", desc: "Almacenamiento histórico y pasaportes QR ilimitados."),
          (title: "Soporte y Calibración:", desc: "Mantenimiento preventivo y ajuste de electrodos/sondas."),
        ),
        badge-fg: c-green,
        badge-bg: c-green-soft,
        item-fill: c-green-tint,
        item-stroke: c-green-border,
        inline: true,
      ),
    )
  ]
}

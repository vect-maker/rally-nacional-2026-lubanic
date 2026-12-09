// Data-driven prototype budget table for SITRACAFE

#import "theme.typ": palette

#let format-cordobas(amount) = {
  let s = str(int(amount))
  let chars = s.clusters()
  let n = chars.len()
  let out = ()
  for (i, ch) in chars.enumerate() {
    let rem = n - i
    if i > 0 and calc.rem(rem, 3) == 0 {
      out.push(",")
    }
    out.push(ch)
  }
  "C$" + out.join()
}

#let hardware-items = (
  (desc: "Microcontrolador ESP32 DevKitC con Wi-Fi/Bluetooth", unit: "Unidad", qty: 4, price: 250),
  (desc: "Sensor Agroclimático BME280 (Finca - Clima y Suelo)", unit: "Unidad", qty: 1, price: 180),
  (desc: "Sensor de Humedad de Suelo Capacitivo v1.2 (Finca)", unit: "Unidad", qty: 1, price: 150),
  (desc: "Sonda de pH de Terreno con Módulo de Lectura (Finca)", unit: "Unidad", qty: 1, price: 450),
  (desc: "Sensor de Temperatura DS18B20 (Fermentación - Sonda Impermeable)", unit: "Unidad", qty: 1, price: 120),
  (desc: "Electrodo de pH Líquido Industrial + Amplificador (Fermentación)", unit: "Unidad", qty: 1, price: 1500),
  (desc: "Sensor de Humedad y Temperatura SHT31 (Secadora)", unit: "Unidad", qty: 1, price: 180),
  (desc: "Sonda de Platino PT100 + Convertidor SPI MAX31865 (Secadora)", unit: "Unidad", qty: 1, price: 600),
  (desc: "Termopar Tipo K + Convertidor SPI MAX31855 (Secadora)", unit: "Unidad", qty: 1, price: 250),
  (desc: "Celda de Carga (50 kg) + Amplificador HX711 (Secadora)", unit: "Unidad", qty: 1, price: 350),
  (desc: "Sensor Ambiental de Bodegas de Almacenamiento DHT22", unit: "Unidad", qty: 1, price: 150),
  (desc: "Gabinetes Industriales Herméticos con Protección IP67", unit: "Unidad", qty: 4, price: 200),
  (desc: "Tarjetas de Baquelita Perforadas para Prototipado", unit: "Unidad", qty: 4, price: 100),
  (desc: "Cables de Conexión y Jumpers (Macho-Hembra / Macho-Macho)", unit: "Lote", qty: 1, price: 150),
  (desc: "Zócalos Hembra de Conexión para ESP32 (Bases)", unit: "Paquete", qty: 1, price: 50),
  (desc: "Reguladores de Tensión LM2596 / AMS1117 (Arranque y Control)", unit: "Unidad", qty: 4, price: 80),
  (desc: "Optoacopladores PC817 para Aislamiento Eléctrico", unit: "Lote", qty: 1, price: 30),
  (desc: "Transceptores RS-485 MAX485 para Bus Industrial", unit: "Unidad", qty: 2, price: 100),
  (desc: "Material de Soldadura (Bobina de Estaño + Pasta de Flux)", unit: "Kit", qty: 1, price: 250),
  (desc: "Estación de Soldadura Regulable (Uso de Equipo)", unit: "Unidad", qty: 1, price: 1500),
  (desc: "Mecanizado CNC para Placas de Circuito Impreso (PCB)", unit: "Servicio", qty: 1, price: 600),
  (desc: "Mano de Obra - Ensamble y Calibración de Hardware (Lubanic)", unit: "Lump-sum", qty: 1, price: 5000),
)

#let software-items = (
  (desc: "Servidor Virtual Azure VM Integrado (Alojamiento Temporal de Frontend, Backend y BD en Instancia B2s)", unit: "Mes", qty: 12, price: 600),
  (desc: "Mano de Obra - Desarrollo de Plataforma Software, API y Base de Datos (Lubanic)", unit: "Lump-sum", qty: 1, price: 5000),
)

#let sum-items(items) = items.map(it => it.qty * it.price).sum()

#let hardware-subtotal = sum-items(hardware-items)
#let software-subtotal = sum-items(software-items)
#let grand-total = hardware-subtotal + software-subtotal

#let budget-table() = {
  set text(font: "Liberation Sans", size: 9.2pt)
  set par(justify: false, leading: 0.45em)

  let hw-sub-row = 2 + hardware-items.len()
  let sw-hdr-row = hw-sub-row + 1
  let sw-sub-row = sw-hdr-row + 1 + software-items.len()
  let total-row = sw-sub-row + 1

  let item-cells(items) = {
    items.map(it => (
      [#it.desc],
      [#it.unit],
      [#it.qty],
      [#format-cordobas(it.price)],
      [#format-cordobas(it.qty * it.price)],
    )).flatten()
  }

  table(
    columns: (3.2fr, 1.05fr, 0.8fr, 1.05fr, 1.05fr),
    align: (left + horizon, center + horizon, center + horizon, right + horizon, right + horizon),
    inset: (x: 6pt, y: 4.3pt),
    stroke: 0.5pt + palette.border,
    fill: (col, row) => {
      if row == 0 or row == total-row { palette.primary }
      else if row == 1 or row == sw-hdr-row { palette.secondary }
      else if row == hw-sub-row or row == sw-sub-row { palette.subtotal }
      else if col == 0 { white }
      else if col == 1 { palette.surface-1 }
      else if col == 2 { palette.surface-2 }
      else if col == 3 { palette.surface-3 }
      else { palette.surface-green }
    },
    table.header(
      text(fill: white, weight: "bold")[Descripción del Ítem],
      text(fill: white, weight: "bold")[Unidad de Medida],
      text(fill: white, weight: "bold")[Cantidad],
      text(fill: white, weight: "bold")[Precio Unitario (C\$)],
      text(fill: white, weight: "bold")[Precio Total (C\$)],
    ),
    table.cell(colspan: 5, align: left)[
      #text(fill: white, weight: "bold")[1. HARDWARE (DISPOSITIVOS, SENSORES Y ENSAMBLE)]
    ],
    ..item-cells(hardware-items),
    table.cell(colspan: 4, align: left)[#text(weight: "bold")[Subtotal - 1. Hardware]],
    [#text(weight: "bold")[#format-cordobas(hardware-subtotal)]],
    table.cell(colspan: 5, align: left)[
      #text(fill: white, weight: "bold")[2. SOFTWARE Y CLOUD (PLATAFORMA E INFRAESTRUCTURA INTEGRADA)]
    ],
    ..item-cells(software-items),
    table.cell(colspan: 4, align: left)[#text(weight: "bold")[Subtotal - 2. Software y Cloud]],
    [#text(weight: "bold")[#format-cordobas(software-subtotal)]],
    table.cell(colspan: 4, align: left)[#text(fill: white, weight: "bold")[TOTAL GENERAL ESTIMADO DE PROTOTIPO (C\$)]],
    [#text(fill: white, weight: "bold")[#format-cordobas(grand-total)]],
  )
}

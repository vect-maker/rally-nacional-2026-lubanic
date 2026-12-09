export interface LotTelemetry {
  ph: number
  phStatus: string
  maxTempC: number
  humidityPct: number
  telemetryStatus: string
  collectorId: string
  hashShort: string
}

export interface LotRecord {
  id: string
  producer: string
  farm: string
  region: string
  variety: string
  process: string
  altitudeMsnm: number
  weightLabel: string
  packaging: string
  eudrStatus: 'Post-2020' | 'Verificado'
  eudrCoordinates: string
  scaScore: number | null
  scaLab: string | null
  tastingNotes: string[]
  qrReady: boolean
  telemetry: LotTelemetry
}

export const MOCK_LOTS: LotRecord[] = [
  {
    id: '#DIP-2026-042',
    producer: 'Mateo Gutiérrez',
    farm: 'Finca El Paraíso',
    region: 'Dipilto, Nueva Segovia, Nicaragua',
    variety: 'Geisha',
    process: 'Honey',
    altitudeMsnm: 1450,
    weightLabel: '15 Quintales Oro',
    packaging: 'Saco GrainPro 69kg · Serie Exportación',
    eudrStatus: 'Post-2020',
    eudrCoordinates: '13.728° N, 86.612° W',
    scaScore: 88.5,
    scaLab: 'Laboratorio Q-Grader Certificado No. 4921',
    tastingNotes: ['Jazmín', 'Acidez cítrica brillante', 'Durazno', 'Cuerpo meloso'],
    qrReady: true,
    telemetry: {
      ph: 4.3,
      phStatus: 'Óptimo',
      maxTempC: 36.8,
      humidityPct: 11.2,
      telemetryStatus: 'Curva Óptima',
      collectorId: 'Colector Local #04',
      hashShort: '0x9f3b...d28a',
    },
  },
  {
    id: '#DIP-2026-039',
    producer: 'Elena Ramos',
    farm: 'Finca Las Brisas',
    region: 'Dipilto, Nueva Segovia, Nicaragua',
    variety: 'Maracaturra',
    process: 'Lavado',
    altitudeMsnm: 1380,
    weightLabel: '12 Quintales Oro',
    packaging: 'Saco GrainPro 69kg · Serie Exportación',
    eudrStatus: 'Verificado',
    eudrCoordinates: '13.719° N, 86.598° W',
    scaScore: null,
    scaLab: null,
    tastingNotes: ['Cítricos', 'Panela', 'Caramelo'],
    qrReady: false,
    telemetry: {
      ph: 4.35,
      phStatus: 'Estable',
      maxTempC: 36.5,
      humidityPct: 11.8,
      telemetryStatus: 'Estable',
      collectorId: 'Colector Local #02',
      hashShort: '0x4a1c...81e2',
    },
  },
  {
    id: '#DIP-2026-038',
    producer: 'Marcos Valle',
    farm: 'Finca Buena Vista',
    region: 'Dipilto, Nueva Segovia, Nicaragua',
    variety: 'Pacamara',
    process: 'Natural',
    altitudeMsnm: 1450,
    weightLabel: '18 Quintales Oro',
    packaging: 'Saco GrainPro 69kg · Serie Exportación',
    eudrStatus: 'Verificado',
    eudrCoordinates: '13.735° N, 86.621° W',
    scaScore: 87.75,
    scaLab: 'Laboratorio Q-Grader Certificado No. 4921',
    tastingNotes: ['Frutos rojos', 'Chocolate oscuro', 'Miel'],
    qrReady: true,
    telemetry: {
      ph: 4.41,
      phStatus: 'Estable',
      maxTempC: 38.0,
      humidityPct: 11.5,
      telemetryStatus: 'Estable',
      collectorId: 'Colector Local #01',
      hashShort: '0x7d2e...b14f',
    },
  },
]

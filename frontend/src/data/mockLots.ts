export interface LotTelemetry {
  ph: number
  phStatus: string
  maxTempC: number
  humidityPct: number
  telemetryStatus: string
  collectorId: string
  hashShort: string
  phSeries: number[]
  tempSeries: number[]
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
  eudrCenter: [number, number]
  eudrPolygon: [number, number][]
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
    eudrCenter: [-86.612, 13.728],
    eudrPolygon: [
      [-86.6152, 13.7296],
      [-86.6104, 13.7305],
      [-86.6088, 13.7274],
      [-86.6115, 13.7258],
      [-86.6148, 13.7271],
      [-86.6152, 13.7296],
    ],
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
      phSeries: [5.8, 5.4, 5.1, 4.9, 4.6, 4.4, 4.3],
      tempSeries: [21.2, 22.8, 26.4, 31.5, 34.9, 36.8, 35.4],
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
    eudrCenter: [-86.598, 13.719],
    eudrPolygon: [
      [-86.6008, 13.7209],
      [-86.5961, 13.7212],
      [-86.5952, 13.7181],
      [-86.5984, 13.7169],
      [-86.6011, 13.7186],
      [-86.6008, 13.7209],
    ],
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
      phSeries: [5.7, 5.3, 5.0, 4.8, 4.55, 4.42, 4.35],
      tempSeries: [20.9, 22.4, 25.8, 30.2, 34.1, 36.5, 35.1],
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
    eudrCenter: [-86.621, 13.735],
    eudrPolygon: [
      [-86.6242, 13.7368],
      [-86.6194, 13.7374],
      [-86.6181, 13.7341],
      [-86.6212, 13.7327],
      [-86.6239, 13.7343],
      [-86.6242, 13.7368],
    ],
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
      phSeries: [5.9, 5.5, 5.2, 4.95, 4.7, 4.52, 4.41],
      tempSeries: [21.6, 23.5, 27.9, 32.8, 36.2, 38.0, 36.6],
    },
  },
]

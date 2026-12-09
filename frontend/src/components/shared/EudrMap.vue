<script setup lang="ts">
import { onBeforeUnmount, onMounted, ref, watch } from 'vue'
import { Map, Marker, NavigationControl, setWorkerUrl, type GeoJSONSource } from 'maplibre-gl'
import maplibreWorkerUrl from 'maplibre-gl/dist/maplibre-gl-worker.mjs?url'
import 'maplibre-gl/dist/maplibre-gl.css'

const props = withDefaults(
  defineProps<{
    center: [number, number]
    polygon: [number, number][]
    farmName: string
    coordinatesLabel: string
    heightClass?: string
    interactive?: boolean
  }>(),
  {
    heightClass: 'h-48',
    interactive: true,
  },
)

const containerRef = ref<HTMLElement | null>(null)
const mapError = ref(false)
let map: Map | null = null
let marker: Marker | null = null

function buildParcelGeoJson() {
  return {
    type: 'FeatureCollection' as const,
    features: [
      {
        type: 'Feature' as const,
        properties: { name: props.farmName },
        geometry: {
          type: 'Polygon' as const,
          coordinates: [props.polygon],
        },
      },
    ],
  }
}

function buildContextGeoJson() {
  // Subtle highland ridge & Dipilto reserve context contours (offline-safe vector layer)
  return {
    type: 'FeatureCollection' as const,
    features: [
      {
        type: 'Feature' as const,
        properties: { kind: 'reserve' },
        geometry: {
          type: 'Polygon' as const,
          coordinates: [
            [
              [-86.645, 13.75],
              [-86.575, 13.75],
              [-86.575, 13.70],
              [-86.645, 13.70],
              [-86.645, 13.75],
            ],
          ],
        },
      },
      {
        type: 'Feature' as const,
        properties: { kind: 'ridge' },
        geometry: {
          type: 'LineString' as const,
          coordinates: [
            [-86.64, 13.742],
            [-86.62, 13.733],
            [-86.605, 13.726],
            [-86.582, 13.712],
          ],
        },
      },
      {
        type: 'Feature' as const,
        properties: { kind: 'ridge' },
        geometry: {
          type: 'LineString' as const,
          coordinates: [
            [-86.638, 13.715],
            [-86.615, 13.722],
            [-86.592, 13.736],
          ],
        },
      },
    ],
  }
}

onMounted(() => {
  if (!containerRef.value) return
  try {
    setWorkerUrl(maplibreWorkerUrl)
    map = new Map({
      container: containerRef.value,
      center: props.center,
      zoom: 14.3,
      interactive: props.interactive,
      attributionControl: false,
      style: {
        version: 8,
        sources: {
          context: {
            type: 'geojson',
            data: buildContextGeoJson(),
          },
          parcel: {
            type: 'geojson',
            data: buildParcelGeoJson(),
          },
        },
        layers: [
          {
            id: 'parchment-bg',
            type: 'background',
            paint: {
              'background-color': '#f2ede9',
            },
          },
          {
            id: 'dipilto-reserve-wash',
            type: 'fill',
            source: 'context',
            filter: ['==', ['get', 'kind'], 'reserve'],
            paint: {
              'fill-color': '#b2eebc',
              'fill-opacity': 0.22,
            },
          },
          {
            id: 'dipilto-ridges',
            type: 'line',
            source: 'context',
            filter: ['==', ['get', 'kind'], 'ridge'],
            paint: {
              'line-color': '#af8d71',
              'line-width': 1.5,
              'line-dasharray': [4, 3],
              'line-opacity': 0.55,
            },
          },
          {
            id: 'eudr-parcel-fill',
            type: 'fill',
            source: 'parcel',
            paint: {
              'fill-color': '#326942',
              'fill-opacity': 0.3,
            },
          },
          {
            id: 'eudr-parcel-outline',
            type: 'line',
            source: 'parcel',
            paint: {
              'line-color': '#18512c',
              'line-width': 2.5,
            },
          },
        ],
      },
    })

    if (props.interactive) {
      map.addControl(new NavigationControl({ showCompass: false }), 'top-right')
    }

    map.on('error', () => {
      mapError.value = true
    })

    const el = document.createElement('div')
    el.className = 'h-3.5 w-3.5 rounded-full border-2 border-[#fef8f4] bg-[#261302] shadow-md'
    marker = new Marker({ element: el }).setLngLat(props.center).addTo(map)
  } catch {
    mapError.value = true
  }
})

watch(
  () => [props.center, props.polygon] as const,
  ([newCenter]) => {
    if (!map) return
    const src = map.getSource('parcel') as GeoJSONSource | undefined
    if (src) {
      src.setData(buildParcelGeoJson())
    }
    marker?.setLngLat(newCenter)
    map.flyTo({ center: newCenter, zoom: 14.3, duration: 500 })
  },
)

onBeforeUnmount(() => {
  marker?.remove()
  map?.remove()
  map = null
})
</script>

<template>
  <div class="relative w-full overflow-hidden rounded-lg border border-outline-variant/60 bg-surface-container" :class="heightClass">
    <div v-if="!mapError" ref="containerRef" class="h-full w-full"></div>
    <div v-else class="relative flex h-full w-full items-center justify-center bg-secondary-container/25">
      <svg class="h-full w-full" viewBox="0 0 320 120" preserveAspectRatio="none" aria-hidden="true">
        <path d="M0 90 Q80 50 160 72 T320 42 L320 120 L0 120 Z" fill="#99d4a4" fill-opacity="0.3" />
        <polygon
          points="95,22 190,16 232,56 178,88 82,74"
          fill="#326942"
          fill-opacity="0.26"
          stroke="#18512c"
          stroke-width="2"
          stroke-dasharray="4 2"
        />
      </svg>
    </div>

    <div class="pointer-events-none absolute bottom-2 left-2 z-10 flex items-center gap-1.5 rounded bg-primary-container/90 px-2.5 py-1 font-mono text-[10px] font-semibold text-surface shadow-xs">
      <span class="material-symbols-outlined text-[13px] text-tertiary-fixed">pin_drop</span>
      <span>{{ farmName }} · {{ coordinatesLabel }}</span>
    </div>
  </div>
</template>

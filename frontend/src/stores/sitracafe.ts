import { computed, ref } from 'vue'
import { defineStore } from 'pinia'
import { MOCK_LOTS, type LotRecord } from '@/data/mockLots'

export const useSitracafeStore = defineStore('sitracafe', () => {
  const lots = ref<LotRecord[]>(MOCK_LOTS)
  const selectedLotId = ref<string>(MOCK_LOTS[0]!.id)

  const selectedLot = computed<LotRecord>(
    () => lots.value.find((l) => l.id === selectedLotId.value) ?? lots.value[0]!,
  )

  // Visor Local simulation state
  const isWanOnline = ref(false)
  const bufferedReadings = ref(1840)
  const pendingSyncCount = ref(42)
  const lastSyncLabel = ref('Hace 2 h 15 min (último enlace WAN)')
  const thermalAlertSimulated = ref(false)
  const simulatedPhOffset = ref(0)

  const activePh = computed(() => {
    const base = selectedLot.value.telemetry.ph
    return Math.round((base + simulatedPhOffset.value) * 100) / 100
  })

  const activeDryerTempC = computed(() => {
    if (thermalAlertSimulated.value) return 41.6
    return selectedLot.value.telemetry.maxTempC - 1.4
  })

  const activeMoisturePct = computed(() => {
    return Math.round((selectedLot.value.telemetry.humidityPct + 1.8) * 10) / 10
  })

  function selectLot(id: string) {
    selectedLotId.value = id
    simulatedPhOffset.value = 0
  }

  function captureLocalReading() {
    bufferedReadings.value += 1
    pendingSyncCount.value += 1
    const delta = (Math.random() - 0.5) * 0.06
    simulatedPhOffset.value = Math.max(-0.2, Math.min(0.2, simulatedPhOffset.value + delta))
  }

  function toggleWanConnection() {
    isWanOnline.value = !isWanOnline.value
  }

  function dispatchStoreAndForward() {
    if (!isWanOnline.value || pendingSyncCount.value === 0) return
    pendingSyncCount.value = 0
    lastSyncLabel.value = 'Sincronizado ahora mismo (Store & Forward)'
  }

  function toggleThermalAlert() {
    thermalAlertSimulated.value = !thermalAlertSimulated.value
  }

  return {
    lots,
    selectedLotId,
    selectedLot,
    isWanOnline,
    bufferedReadings,
    pendingSyncCount,
    lastSyncLabel,
    thermalAlertSimulated,
    activePh,
    activeDryerTempC,
    activeMoisturePct,
    selectLot,
    captureLocalReading,
    toggleWanConnection,
    dispatchStoreAndForward,
    toggleThermalAlert,
  }
})
